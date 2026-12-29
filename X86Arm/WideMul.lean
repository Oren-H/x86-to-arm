import X86Arm.MulDiv

/-!
# Products of twice the width: `imul` with one operand, and the 32-bit `mul`

The product of `rax` and the operand goes to `rdx:rax`. For 64 bits AArch64 has an instruction for each half; for 32 bits
one 64-bit product of the extended operands holds both.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-- An instruction that puts `lo` into `rax` and `hi` into `rdx`, sets `cf` and `of` to `c` and leaves the other flags
open. -/
theorem wide_sim {w : Width} {op : XOp w} {x : RegOrMem w} {f live : Live} {l : Loc} {k : List M} {lo hi : BitVec 64}
    {c : Bool} (hc : live.cf = false) (ho : live.of = false) (h1 : fetch lab TS x = some l) {s : XData} {a : AState}
    (hr : Rel f s a) (hx : XRuns A lab Rd Wr op s)
    (next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → Effects) (jmp : Int64 → XData → Effects),
      AllP Rd Wr Ex post (Operation.interp op p s next jmp) → RmRd A Rd s x ∧
        ∀ y, AllP Rd Wr Ex post (next { s with
          regs := (s.regs.set64 .rax lo).set64 .rdx hi, status := openSt y c c }))
    (code : ∀ a1 : AState, (∀ q, (a1.reg (gpr q)).setWidth w.bits = s.regs.get (.low q w)) → Base TS l.reg →
      (a1.reg l.reg).setWidth w.bits = rmVal A s x →
      ∃ b, Steps A Rd Wr k a1 b ∧ Keep (gpr .rax :: gpr .rdx :: scr) a1 b ∧ b.reg (gpr .rax) = lo ∧ b.reg (gpr .rdx) = hi) :
    Sim A lab Rd Wr live op (l.code ++ k) s a := by
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨q1, _⟩ := next hL _ _ _ _ _ _ _ hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr q1 (by simp)
  have hr1 := hr.keep (k3.mono (by simp)) k4
  obtain ⟨b, i1, i2, i3, i4⟩ := code a1 (fun q => hr1.get q w) k5 k2
  exact ⟨_, b, k1.append i1, reg_rel2 hr (r := .rax) (q := .rdx) (by decide) ((k3.mono (by simp)).trans i2) i3 i4
    (frel_open hc ho b.fl c c), fun hL Rd Wr Ex post p nx jmp h => (next hL _ _ _ _ _ _ _ h).2 _⟩

/-! ## The code -/

/-- Both halves of a 64-bit product in `TD`. -/
theorem halves_steps (a : AState) {n m : BitVec 64} (hn : a.reg TD = n) (hm : a.reg TS = m) :
    ∃ b, Steps A Rd Wr [.alu .mul .W64 TD (.reg TD) (.reg TS), .lsri .W64 (gpr .rdx) (.reg TD) 32,
        .alu .orr .W32 (gpr .rax) .XZR (.reg TD)] a b ∧ Keep (gpr .rax :: gpr .rdx :: scr) a b ∧
      b.reg (gpr .rax) = ((n * m).setWidth 32).setWidth 64 ∧ b.reg (gpr .rdx) = ((n * m) >>> 32) := by
  subst hn hm
  have e1 : (M.alu .mul .W64 TD (.reg TD) (.reg TS)).exec A a = a.set TD (a.reg TD * a.reg TS) := by
    show a.set TD _ = _
    simp [Alu.eval, AState.gw]
  have e2 (a : AState) : (M.lsri .W64 (gpr .rdx) (.reg TD) 32).exec A a = a.set (gpr .rdx) (a.reg TD >>> 32) := by
    show a.set _ _ = _
    simp [AState.gw]
    rfl
  have e3 (a : AState) : (M.alu .orr .W32 (gpr .rax) .XZR (.reg TD)).exec A a =
      a.set (gpr .rax) (((a.reg TD).setWidth 32).setWidth 64) := by
    show a.set _ _ = _
    simp [Alu.eval, AState.gw]
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
  · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
  simp only [e1, e2, e3, set_same, set_other _ _ (show TD ≠ gpr .rdx by decide),
    set_other _ _ (show gpr .rdx ≠ gpr .rax by decide)]
  trivial

theorem ofInt_low32 (v : Int) : (BitVec.ofInt 64 v).setWidth 32 = BitVec.ofInt 32 v := by
  apply BitVec.eq_of_toNat_eq
  simp only [BitVec.toNat_setWidth, BitVec.toNat_ofInt]
  omega

theorem up32 (x : BitVec 64) : x >>> 32 = (x.extractLsb' 32 32).setWidth 64 := by bits

theorem ofInt_low64 (v : Int) : (BitVec.ofInt 128 v).setWidth 64 = BitVec.ofInt 64 v := by
  apply BitVec.eq_of_toNat_eq
  simp only [BitVec.toNat_setWidth, BitVec.toNat_ofInt]
  omega

/-! ## `imul` -/

/-- The product of two signed numbers, with all its bits. -/
def sprod {w : Width} (u v : w.type) : BitVec (w.bits * 2) := BitVec.ofInt (w.bits * 2) (u.toInt * v.toInt)

theorem imul1_sim {w : Width} {x : RegOrMem w} {f live : Live} {l : Loc} {k} (hc : live.cf = false) (ho : live.of = false)
    (h1 : fetch lab TS x = some l) (hk : imulCode w (.reg l.reg) = some k) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (.imul1 x) s) : Sim A lab Rd Wr live (.imul1 x) (l.code ++ k) s a := by
  have hs := fetch_ok h1
  cases w
  · cases hk
  · cases hk
  · cases hk
    let u : BitVec 32 := s.regs.get (.low .rax .W32)
    let v : BitVec 32 := rmVal A s x
    let c := u.toInt * v.toInt != (BitVec.ofInt 32 (u.toInt * v.toInt)).toInt
    refine wide_sim (c := c) (lo := (BitVec.ofInt 32 (u.toInt * v.toInt)).setWidth 64)
      (hi := ((BitVec.ofInt 64 (u.toInt * v.toInt)).extractLsb' 32 32).setWidth 64) hc ho h1 hr hx ?_ ?_
    · intro L hL Rd Wr Ex post p next jmp h
      simp only [Operation.interp, allP_rm hL hs, allP_undef] at h
      refine ⟨h.1, fun y => ?_⟩
      have h := h.2 y.n y.z false false
      rw [← ofInt_low32]
      refine cast (congrArg (fun r => AllP Rd Wr Ex post (next { s with regs := r, status := openSt y c c })) ?_) h
      show (s.regs.set64 .rax (((BitVec.ofInt 64 (u.toInt * v.toInt)).take 32).setWidth 64)).set64 .rdx
        ((((BitVec.ofInt 64 (u.toInt * v.toInt)).drop 32).setWidth 32).setWidth 64) = _
      rw [take_eq]
      congr 2
    · intro a1 g hb hv
      have e1 : (M.sxtw TS (.reg l.reg)).exec A a1 = a1.set TS (v.signExtend 64) :=
        congrArg (fun y : BitVec 32 => a1.set TS (y.signExtend 64)) hv
      have e2 : (M.sxtw TD (.reg (gpr .rax))).exec A (a1.set TS (v.signExtend 64)) =
          (a1.set TS (v.signExtend 64)).set TD (u.signExtend 64) := by
        show (a1.set TS _).set TD (((((a1.set TS _).reg (gpr .rax))).setWidth 32).signExtend 64) = _
        rw [set_other _ _ (by decide)]
        exact congrArg (fun y : BitVec 32 => (a1.set TS _).set TD (y.signExtend 64)) (g .rax)
      obtain ⟨b, i1, i2, i3, i4⟩ := halves_steps (A := A) (Rd := Rd) (Wr := Wr)
        ((a1.set TS (v.signExtend 64)).set TD (u.signExtend 64)) (set_same ..)
        ((set_other _ _ (by decide)).trans (set_same ..))
      have e : u.signExtend 64 * v.signExtend 64 = BitVec.ofInt 64 (u.toInt * v.toInt) := (BitVec.ofInt_mul ..).symm
      rw [e] at i3 i4
      refine ⟨b, steps_exec rfl (steps_exec rfl (by rw [e1, e2]; exact i1)),
        ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans i2, ?_, ?_⟩
      · rw [i3, ofInt_low32]
      · rw [i4, up32]
  · cases hk
    let u : BitVec 64 := s.regs.get (.low .rax .W64)
    let v : BitVec 64 := rmVal A s x
    let c := u.toInt * v.toInt != (BitVec.ofInt 64 (u.toInt * v.toInt)).toInt
    refine wide_sim (c := c) (lo := BitVec.ofInt 64 (u.toInt * v.toInt))
      (hi := (BitVec.ofInt 128 (u.toInt * v.toInt)).extractLsb' 64 64) hc ho h1 hr hx ?_ ?_
    · intro L hL Rd Wr Ex post p next jmp h
      simp only [Operation.interp, allP_rm hL hs, allP_undef] at h
      refine ⟨h.1, fun y => ?_⟩
      have h := h.2 y.n y.z false false
      rw [← ofInt_low64]
      refine cast (congrArg (fun r => AllP Rd Wr Ex post (next { s with regs := r, status := openSt y c c })) ?_) h
      show (s.regs.set64 .rax ((BitVec.ofInt 128 (u.toInt * v.toInt)).take 64)).set64 .rdx
        (((BitVec.ofInt 128 (u.toInt * v.toInt)).drop 64).setWidth 64) = _
      rw [take_eq]
      exact congrArg _ (BitVec.setWidth_eq _)
    · intro a1 g hb hv
      have n1 : l.reg ≠ TD := base_ne hb (by simp) (by decide)
      have hv : a1.reg l.reg = v := (BitVec.setWidth_eq _).symm.trans hv
      have hu : a1.reg (gpr .rax) = u := (BitVec.setWidth_eq _).symm.trans (g .rax)
      have e1 : (M.alu .mul .W64 TD (.reg (gpr .rax)) (.reg l.reg)).exec A a1 = a1.set TD (u * v) := by
        show a1.set TD _ = _
        simp [Alu.eval, AState.gw, hu, hv]
      have e2 : (M.smulh (gpr .rdx) (.reg (gpr .rax)) (.reg l.reg)).exec A (a1.set TD (u * v)) =
          (a1.set TD (u * v)).set (gpr .rdx) ((BitVec.ofInt 128 (u.toInt * v.toInt)).extractLsb' 64 64) := by
        show (a1.set TD _).set _ _ = _
        rw [get_reg, get_reg, set_other _ _ n1, set_other _ _ (by decide), hu, hv]
      have e3 (b : AState) : (M.alu .orr .W64 (gpr .rax) .XZR (.reg TD)).exec A b = b.set (gpr .rax) (b.reg TD) := by
        show b.set _ _ = _
        simp [Alu.eval, AState.gw]
      refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
      · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
      rw [e1, e2, e3]
      constructor
      · rw [set_same, set_other _ _ (by decide), set_same, BitVec.ofInt_mul, BitVec.ofInt_toInt, BitVec.ofInt_toInt]
      · rw [set_other _ _ (by decide), set_same]

/-! ## `mul` -/

theorem mul32_sim {x : RegOrMem .W32} {f live : Live} {l : Loc} (hc : live.cf = false) (ho : live.of = false)
    (h1 : fetch lab TS x = some l) {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.mul x) s) :
    Sim A lab Rd Wr live (.mul x) (l.code ++ [.alu .orr .W32 TS .XZR (.reg l.reg),
        .alu .orr .W32 TD .XZR (.reg (gpr .rax)), .alu .mul .W64 TD (.reg TD) (.reg TS),
        .lsri .W64 (gpr .rdx) (.reg TD) 32, .alu .orr .W32 (gpr .rax) .XZR (.reg TD)]) s a := by
  have hs := fetch_ok h1
  let u : BitVec 32 := s.regs.get (.low .rax .W32)
  let v : BitVec 32 := rmVal A s x
  let c := (u * v).unsigned != u.unsigned * v.unsigned
  refine wide_sim (c := c) (lo := (u * v).setWidth 64)
    (hi := (BitVec.ofInt 32 ((u.unsigned * v.unsigned) >>> 32)).setWidth 64) hc ho h1 hr hx ?_ ?_
  · intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_rm hL hs, allP_undef] at h
    exact ⟨h.1, fun y => h.2 y.n y.z false false⟩
  · intro a1 g hb hv
    have mv (d n : XReg) (a : AState) :
        (M.alu .orr .W32 d .XZR (.reg n)).exec A a = a.set d (((a.reg n).setWidth 32).setWidth 64) := by
      show a.set d _ = _
      simp [Alu.eval, AState.gw]
    have hv : (a1.reg l.reg).setWidth 32 = v := hv
    have hu : (a1.reg (gpr .rax)).setWidth 32 = u := g .rax
    have e1 : (M.alu .orr .W32 TS .XZR (.reg l.reg)).exec A a1 = a1.set TS (v.setWidth 64) := by rw [mv, hv]
    have e2 : (M.alu .orr .W32 TD .XZR (.reg (gpr .rax))).exec A (a1.set TS (v.setWidth 64)) =
        (a1.set TS (v.setWidth 64)).set TD (u.setWidth 64) := by
      rw [mv, set_other _ _ (by decide), hu]
    obtain ⟨b, i1, i2, i3, i4⟩ := halves_steps (A := A) (Rd := Rd) (Wr := Wr)
      ((a1.set TS (v.setWidth 64)).set TD (u.setWidth 64)) (set_same ..) ((set_other _ _ (by decide)).trans (set_same ..))
    refine ⟨b, steps_exec rfl (steps_exec rfl (by rw [e1, e2]; exact i1)),
      ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans i2, i3.trans ?_, i4.trans ?_⟩
    · refine congrArg (BitVec.setWidth 64) ?_
      apply BitVec.eq_of_toNat_eq
      simp [BitVec.toNat_mul]
    · have h : u.unsigned * v.unsigned = ((u.toNat * v.toNat : Nat) : Int) := by simp [BitVec.unsigned]
      rw [h, show ((u.toNat * v.toNat : Nat) : Int) >>> 32 = ((u.toNat * v.toNat) >>> 32 : Nat) from rfl,
        BitVec.ofInt_natCast]
      have h1 : u.toNat * v.toNat < 2 ^ 64 := by
        have := Nat.mul_lt_mul'' u.isLt v.isLt; omega
      apply BitVec.eq_of_toNat_eq
      simp only [BitVec.toNat_ushiftRight, BitVec.toNat_mul, BitVec.toNat_setWidth, BitVec.toNat_ofNat,
        Nat.shiftRight_eq_div_pow]
      rw [Nat.mod_eq_of_lt (a := u.toNat) (by have := u.isLt; omega),
        Nat.mod_eq_of_lt (a := v.toNat) (by have := v.isLt; omega), Nat.mod_eq_of_lt h1]
      omega

end X86Arm
