import X86Arm.SignedDiv

/-!
# Division of 8 and of 16 bits

`smallDiv` is right (`sdiv_sim`, `sidiv_sim`): `divb`, `idivb`, `divw` and `idivw` as one division of 32 bits. The x86-64
processor faults where the quotient does not fit into 8 or 16 bits, so that the theorem needs nothing there.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## The numbers -/

theorem udiv_small {N D : BitVec 32} {n d k : Nat} (hN : N.toNat = n) (hD : D.toNat = d) :
    (N / D).setWidth k = BitVec.ofNat k (n / d) ∧ (N - N / D * D).setWidth k = BitVec.ofNat k (n % d) := by
  have e : N - N / D * D = N % D := by
    have : N = N / D * D + N % D := by
      apply BitVec.eq_of_toNat_eq
      have h1 := Nat.div_add_mod' N.toNat D.toNat
      have h2 := N.isLt
      have h3 : N.toNat / D.toNat * D.toNat ≤ N.toNat := Nat.div_mul_le_self ..
      rw [BitVec.toNat_add, BitVec.toNat_mul, BitVec.toNat_udiv, BitVec.toNat_umod, Nat.mod_eq_of_lt (by omega : _ * _ < _), h1,
        Nat.mod_eq_of_lt h2]
    generalize N / D * D = q at *
    generalize N % D = r at *
    rw [this, BitVec.add_comm, BitVec.add_sub_cancel]
  rw [e]
  constructor <;> apply BitVec.eq_of_toNat_eq
  · rw [BitVec.toNat_setWidth, BitVec.toNat_udiv, BitVec.toNat_ofNat, hN, hD]
  · rw [BitVec.toNat_setWidth, BitVec.toNat_umod, BitVec.toNat_ofNat, hN, hD]

theorem ofInt_short {k : Nat} (hk : k = 8 ∨ k = 16) (m : Int) : (BitVec.ofInt 32 m).setWidth k = BitVec.ofInt k m := by
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_setWidth, BitVec.toNat_ofInt, BitVec.toNat_ofInt]
  rcases hk with rfl | rfl <;> omega

theorem sdiv_small {N D : BitVec 32} {n d : Int} {k : Nat} (hN : N.toInt = n) (hD : D.toInt = d) (hk : k = 8 ∨ k = 16) :
    (N.sdiv D).setWidth k = BitVec.ofInt k (n.tdiv d) ∧ (N - N.sdiv D * D).setWidth k = BitVec.ofInt k (n.tmod d) := by
  have e : N.sdiv D = BitVec.ofInt 32 (n.tdiv d) := by
    apply BitVec.eq_of_toInt_eq
    rw [BitVec.toInt_sdiv, BitVec.toInt_ofInt, hN, hD]
  have hN' : N = BitVec.ofInt 32 n := by rw [← hN, BitVec.ofInt_toInt]
  have hD' : D = BitVec.ofInt 32 d := by rw [← hD, BitVec.ofInt_toInt]
  have e2 : N - N.sdiv D * D = BitVec.ofInt 32 (n.tmod d) := by
    rw [e, Int.tmod_def, Int.sub_eq_add_neg, BitVec.ofInt_add, BitVec.ofInt_neg, BitVec.ofInt_mul, ← hN', ← hD',
      BitVec.sub_eq_add_neg, BitVec.mul_comm]
  rw [e2, e]
  exact ⟨ofInt_short hk _, ofInt_short hk _⟩

theorem append16 (x y : BitVec 16) : (x ++ y : BitVec 32).toNat = x.toNat * 2 ^ 16 + y.toNat ∧
    (x ++ y : BitVec 32).toInt = x.toInt * 2 ^ 16 + y.toNat := by
  have h1 : (x ++ y : BitVec 32).toNat = x.toNat * 2 ^ 16 + y.toNat := by
    rw [BitVec.toNat_append, Nat.shiftLeft_eq, Nat.or_comm, ← Nat.shiftLeft_eq, Nat.or_comm,
      Nat.shiftLeft_add_eq_or_of_lt (BitVec.isLt _)]
  have h2 := x.isLt
  have h3 := y.isLt
  refine ⟨h1, ?_⟩
  rw [BitVec.toInt_eq_toNat_cond, h1, BitVec.toInt_eq_toNat_cond]
  split <;> split <;> omega

/-! ## The code -/

/-- To 32 bits, with the sign or with zeros. -/
def ext32 (signed : Bool) {n : Nat} (x : BitVec n) : BitVec 32 := if signed then x.signExtend 32 else x.setWidth 32

/-- The number that a small division divides. -/
def snum (signed : Bool) (w : Width) (s : Kraken.X64.Reg64s) : BitVec 32 :=
  if w = .W8 then ext32 signed ((s.get64 .rax).setWidth 16)
  else ((s.get64 .rdx).setWidth 16 ++ (s.get64 .rax).setWidth 16 : BitVec 32)

def squo (signed : Bool) (N D : BitVec 32) : BitVec 32 := if signed then N.sdiv D else N / D

/-- The registers after a small division. -/
def sregs (s : Kraken.X64.Reg64s) : {w : Width} → (q r : BitVec w.bits) → Kraken.X64.Reg64s
  | .W8, q, r => (s.set64 .rax ((s.get64 .rax).replaceLow (r ++ q : BitVec 16))).set64 .rdx (s.get64 .rdx)
  | .W16, q, r => (s.set64 .rax ((s.get64 .rax).replaceLow q)).set64 .rdx ((s.get64 .rdx).replaceLow r)
  | _, _, _ => s

theorem small_sim (signed : Bool) {w : Width} (hw : isWide w = false) {op : XOp w} {x : RegOrMem w} {f live : Live} {c1 b}
    (hl : live = .none) (h1 : divisor lab x = some (c1, b)) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr op s) {q r : BitVec w.bits}
    (hq : (squo signed (snum signed w s.regs) (ext32 signed (rmVal A s x))).setWidth w.bits = q)
    (hm : (snum signed w s.regs - squo signed (snum signed w s.regs) (ext32 signed (rmVal A s x)) *
      ext32 signed (rmVal A s x)).setWidth w.bits = r)
    (next : ∀ {L : Labels}, Agree A lab L → ∀ {Rd Wr Ex post p nx jmp},
      AllP Rd Wr Ex post (Operation.interp op p s nx jmp) → RmRd A Rd s x ∧
        ∀ st, AllP Rd Wr Ex post (nx { s with regs := sregs s.regs q r, status := st })) :
    Sim A lab Rd Wr live op (c1 ++ smallDiv signed w (.reg b)) s a := by
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, hb⟩ := divisor_steps (Wr := Wr) h1 hr (next hL hx).1
  have g (q : Reg64) : a1.reg (gpr q) = s.regs.get64 q := (k3.reg _ (gpr_scr q)).trans (hr.reg q)
  let ext (d : XReg) (n : XRegOrXzr) (half : Bool) : M := if signed then .sxt .W32 d n half else .uxt d n half
  have xa (d : XReg) (n : XReg) (half) : (ext d (.reg n) half).isAlu = true := by cases signed <;> rfl
  have x8 (d : XReg) (n : XReg) (t : AState) :
      (ext d (.reg n) false).exec A t = t.set d ((ext32 signed ((t.reg n).setWidth 8)).setWidth 64) := by
    cases signed
    · show t.set d (t.reg n &&& 0xff#64) = t.set d ((((t.reg n).setWidth 8).setWidth 32).setWidth 64)
      generalize t.reg n = y
      refine congrArg _ ?_
      bits
    · rfl
  have x16 (d : XReg) (n : XReg) (t : AState) :
      (ext d (.reg n) true).exec A t = t.set d ((ext32 signed ((t.reg n).setWidth 16)).setWidth 64) := by
    cases signed
    · show t.set d (t.reg n &&& 0xffff#64) = t.set d ((((t.reg n).setWidth 16).setWidth 32).setWidth 64)
      generalize t.reg n = y
      refine congrArg _ ?_
      bits
    · rfl
  -- the number to divide
  have load : ∃ a2, Steps A Rd Wr (if w = .W8 then [ext TS (.reg (gpr .rax)) true] else
      [.lsli .W32 TS (.reg (gpr .rdx)) 16, .bfi TS (.reg (gpr .rax)) true]) a1 a2 ∧ Keep [TS] a1 a2 ∧
      a2.reg TS = (snum signed w s.regs).setWidth 64 := by
    cases w
    · refine ⟨_, steps_one _ (xa ..), ?_, ?_⟩
      · rw [x16]; exact Keep.set _ _ _ (by simp)
      · rw [x16, set_same, g]; rfl
    · refine ⟨_, steps_exec rfl (steps_one _ rfl), (Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp)), ?_⟩
      refine (set_same ..).trans ?_
      have e : (M.lsli .W32 TS (.reg (gpr .rdx)) 16).exec A a1 =
          a1.set TS ((((s.regs.get64 .rdx).setWidth 32 <<< 16 : BitVec 32)).setWidth 64) := by
        rw [← g]; rfl
      rw [e, set_same, get_reg, set_other _ _ (by decide), g]
      show _ = ((s.regs.get64 .rdx).setWidth 16 ++ (s.regs.get64 .rax).setWidth 16 : BitVec 32).setWidth 64
      generalize s.regs.get64 .rdx = x
      generalize s.regs.get64 .rax = y
      show _ &&& ~~~0xffff#64 ||| y &&& 0xffff#64 = _
      bits
    · cases hw
    · cases hw
  obtain ⟨a2, i1, i2, i3⟩ := load
  -- the divisor
  have den : (ext TD (.reg b) (w = .W16)).exec A a2 = a2.set TD ((ext32 signed (rmVal A s x)).setWidth 64) := by
    have hb2 : a2.reg b = a1.reg b := i2.reg _ (by simp [hb.1])
    cases w
    · refine (x8 ..).trans ?_
      rw [hb2, ← k2]
    · refine (x16 ..).trans ?_
      rw [hb2, ← k2]
    · cases hw
    · cases hw
  generalize snum signed w s.regs = N at *
  generalize ext32 signed (rmVal A s x) = D at *
  let a3 := (ext TD (.reg b) (w = .W16)).exec A a2
  let a4 := (M.alu (if signed then .sdiv else .udiv) .W32 T1 (.reg TS) (.reg TD)).exec A a3
  let a5 := (M.msub .W32 TD (.reg T1) (.reg TD) (.reg TS)).exec A a4
  have e3 : a3 = a2.set TD (D.setWidth 64) := den
  have e4 : a4 = a3.set T1 ((squo signed N D).setWidth 64) := by
    show a3.set T1 _ = _
    refine congrArg _ ?_
    have h1 : (a3.reg TS).setWidth 32 = N := by rw [e3, set_other _ _ (by decide), i3]; simp
    have h2 : (a3.reg TD).setWidth 32 = D := by rw [e3, set_same]; simp
    show (Alu.eval _ ((a3.reg TS).setWidth 32) ((a3.reg TD).setWidth 32)).setWidth 64 = _
    rw [h1, h2]
    cases signed <;> rfl
  have e5 : a5 = a4.set TD ((N - squo signed N D * D).setWidth 64) := by
    show a4.set TD (((a4.reg TS).setWidth 32 - (a4.reg T1).setWidth 32 * (a4.reg TD).setWidth 32).setWidth 64) = _
    rw [e4, set_same, set_other _ _ (show TS ≠ T1 by decide), set_other _ _ (show TD ≠ T1 by decide), e3, set_same,
      set_other _ _ (show TS ≠ TD by decide), i3]
    simp
  have h5 : Keep scr a1 a5 := by
    rw [e5, e4, e3]
    exact (((i2.mono (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
      (Keep.set _ _ _ (by simp))
  have hT1 : (a5.reg T1).setWidth w.bits = q := by
    rw [e5, set_other _ _ (by decide), e4, set_same, ← hq]
    exact BitVec.setWidth_setWidth_of_le _ (by cases w <;> first | decide | cases hw)
  have hTD : (a5.reg TD).setWidth w.bits = r := by
    rw [e5, set_same, ← hm]
    exact BitVec.setWidth_setWidth_of_le _ (by cases w <;> first | decide | cases hw)
  have g5 (q : Reg64) : a5.reg (gpr q) = s.regs.get64 q := (h5.reg _ (gpr_scr q)).trans (g q)
  have mid : Steps A Rd Wr [ext TD (.reg b) (w = .W16), .alu (if signed then .sdiv else .udiv) .W32 T1 (.reg TS) (.reg TD),
      .msub .W32 TD (.reg T1) (.reg TD) (.reg TS)] a2 a5 :=
    steps_exec (xa ..) (steps_exec rfl (steps_one _ rfl))
  -- the results
  have last : ∃ a6, Steps A Rd Wr (if w = .W8 then [.bfi (gpr .rax) (.reg T1) false, .bfh (gpr .rax) (.reg TD)]
      else [.bfi (gpr .rax) (.reg T1) true, .bfi (gpr .rdx) (.reg TD) true]) a5 a6 ∧
      ∀ st, Rel live { s with regs := sregs s.regs q r, status := st } a6 := by
    have hk := (k3.mono (S' := scr) (by simp)).trans h5
    generalize ht : a5.reg T1 = t at hT1
    cases w
    · refine ⟨_, steps_exec rfl (steps_one _ rfl), fun st => reg_rel2 hr (r := .rax) (q := .rdx) (by decide)
        (((hk.mono (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))) ?_ ?_ (live_none hl _ _)⟩
      · refine (set_same ..).trans ?_
        have e : (M.bfi (gpr .rax) (.reg T1) false).exec A a5 =
            a5.set (gpr .rax) (s.regs.get64 .rax &&& ~~~0xff#64 ||| t &&& 0xff#64) := by rw [← g5, ← ht]; rfl
        rw [e, set_same, get_reg, set_other _ _ (show TD ≠ gpr .rax by decide), replaceLow16, ← hT1, ← hTD]
        generalize s.regs.get64 .rax = x
        generalize a5.reg TD = y
        show ((x &&& ~~~0xff#64 ||| t &&& 0xff#64) &&& ~~~(0xff#64 <<< 8)) ||| ((y &&& 0xff#64) <<< 8) =
          (x &&& ~~~0xffff#64) ||| (y.setWidth 8 ++ t.setWidth 8 : BitVec 16).setWidth 64
        bits
      · exact (set_other _ _ (by decide)).trans ((set_other _ _ (by decide)).trans (g5 _))
    · refine ⟨_, steps_exec rfl (steps_one _ rfl), fun st => reg_rel2 hr (r := .rax) (q := .rdx) (by decide)
        (((hk.mono (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))) ?_ ?_ (live_none hl _ _)⟩
      · refine (set_other _ _ (by decide)).trans ((set_same ..).trans ?_)
        rw [g5, get_reg, ht, replaceLow16, ← hT1]
        generalize s.regs.get64 .rax = x
        show x &&& ~~~0xffff#64 ||| t &&& 0xffff#64 = _
        bits
      · refine (set_same ..).trans ?_
        have e : (M.bfi (gpr .rax) (.reg T1) true).exec A a5 =
            a5.set (gpr .rax) (a5.reg (gpr .rax) &&& ~~~0xffff#64 ||| a5.reg T1 &&& 0xffff#64) := rfl
        rw [e, set_other _ _ (show gpr .rdx ≠ gpr .rax by decide), get_reg, set_other _ _ (show TD ≠ gpr .rax by decide), g5,
          replaceLow16, ← hTD]
        generalize s.regs.get64 .rdx = x
        generalize a5.reg TD = y
        show x &&& ~~~0xffff#64 ||| y &&& 0xffff#64 = _
        bits
    · cases hw
    · cases hw
  obtain ⟨a6, j1, j2⟩ := last
  exact ⟨_, a6, k1.append ((i1.append mid).append j1), j2 s.status, fun hL Rd Wr Ex post p nx jmp hx => (next hL hx).2 _⟩

theorem sdivb_sim {x : RegOrMem .W8} {f live : Live} {c1 b} (hl : live = .none) (h1 : divisor lab x = some (c1, b))
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.div x) s) :
    Sim A lab Rd Wr live (.div x) (c1 ++ smallDiv false .W8 (.reg b)) s a := by
  have hs := divisor_ok h1
  let v : BitVec 8 := rmVal A s x
  let u : BitVec 16 := (s.regs.get64 .rax).setWidth 16
  have hu : (s.regs.get (.low .rax .W16)) = u := get_low ..
  have h := udiv_small (N := u.setWidth 32) (D := v.setWidth 32) (n := u.toNat) (d := v.toNat) (k := 8)
    (BitVec.toNat_setWidth_of_le (by decide)) (BitVec.toNat_setWidth_of_le (by decide))
  refine small_sim false rfl hl h1 hr hx h.1 h.2 ?_
  intro L hL Rd Wr Ex post p nx jmp h
  simp only [Operation.interp, allP_rm hL hs, hu] at h
  refine ⟨h.1, ?_⟩
  replace h := h.2
  split at h
  · exact h.elim
  · exact h

theorem sidivb_sim {x : RegOrMem .W8} {f live : Live} {c1 b} (hl : live = .none) (h1 : divisor lab x = some (c1, b))
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.idiv x) s) :
    Sim A lab Rd Wr live (.idiv x) (c1 ++ smallDiv true .W8 (.reg b)) s a := by
  have hs := divisor_ok h1
  let v : BitVec 8 := rmVal A s x
  let u : BitVec 16 := (s.regs.get64 .rax).setWidth 16
  have hu : (s.regs.get (.low .rax .W16)) = u := get_low ..
  have h := sdiv_small (N := u.signExtend 32) (D := v.signExtend 32) (n := u.toInt) (d := v.toInt) (k := 8)
    (BitVec.toInt_signExtend_of_le (by decide)) (BitVec.toInt_signExtend_of_le (by decide)) (.inl rfl)
  refine small_sim true rfl hl h1 hr hx h.1 h.2 ?_
  intro L hL Rd Wr Ex post p nx jmp h
  simp only [Operation.interp, allP_rm hL hs, hu] at h
  refine ⟨h.1, ?_⟩
  replace h := h.2
  split at h
  · exact h.elim
  · exact h

theorem sdivw_sim {x : RegOrMem .W16} {f live : Live} {c1 b} (hl : live = .none) (h1 : divisor lab x = some (c1, b))
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.div x) s) :
    Sim A lab Rd Wr live (.div x) (c1 ++ smallDiv false .W16 (.reg b)) s a := by
  have hs := divisor_ok h1
  let v : BitVec 16 := rmVal A s x
  let u : BitVec 16 := (s.regs.get64 .rax).setWidth 16
  let t : BitVec 16 := (s.regs.get64 .rdx).setWidth 16
  have hu : (s.regs.get (.low .rax .W16)) = u := get_low ..
  have ht : (s.regs.get (.low .rdx .W16)) = t := get_low ..
  have h := udiv_small (N := t ++ u) (D := v.setWidth 32) (d := v.toNat) (k := 16) (append16 t u).1
    (BitVec.toNat_setWidth_of_le (by decide))
  refine small_sim false rfl hl h1 hr hx h.1 h.2 ?_
  intro L hL Rd Wr Ex post p nx jmp h
  simp only [Operation.interp, allP_rm hL hs, hu, ht] at h
  refine ⟨h.1, ?_⟩
  replace h := h.2
  split at h
  · exact h.elim
  · exact h

theorem sidivw_sim {x : RegOrMem .W16} {f live : Live} {c1 b} (hl : live = .none) (h1 : divisor lab x = some (c1, b))
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.idiv x) s) :
    Sim A lab Rd Wr live (.idiv x) (c1 ++ smallDiv true .W16 (.reg b)) s a := by
  have hs := divisor_ok h1
  let v : BitVec 16 := rmVal A s x
  let u : BitVec 16 := (s.regs.get64 .rax).setWidth 16
  let t : BitVec 16 := (s.regs.get64 .rdx).setWidth 16
  have hu : (s.regs.get (.low .rax .W16)) = u := get_low ..
  have ht : (s.regs.get (.low .rdx .W16)) = t := get_low ..
  have h := sdiv_small (N := t ++ u) (D := v.signExtend 32) (d := v.toInt) (k := 16) (append16 t u).2
    (BitVec.toInt_signExtend_of_le (by decide)) (.inr rfl)
  refine small_sim true rfl hl h1 hr hx h.1 h.2 ?_
  intro L hL Rd Wr Ex post p nx jmp h
  simp only [Operation.interp, allP_rm hL hs, hu, ht] at h
  refine ⟨h.1, ?_⟩
  replace h := h.2
  split at h
  · exact h.elim
  · exact h

theorem sdiv_sim {w : Width} (hw : isWide w = false) {x : RegOrMem w} {f live : Live} {c1 b} (hl : live = .none)
    (h1 : divisor lab x = some (c1, b)) {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.div x) s) :
    Sim A lab Rd Wr live (.div x) (c1 ++ smallDiv false w (.reg b)) s a := by
  cases w
  · exact sdivb_sim hl h1 hr hx
  · exact sdivw_sim hl h1 hr hx
  · cases hw
  · cases hw

theorem sidiv_sim {w : Width} (hw : isWide w = false) {x : RegOrMem w} {f live : Live} {c1 b} (hl : live = .none)
    (h1 : divisor lab x = some (c1, b)) {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.idiv x) s) :
    Sim A lab Rd Wr live (.idiv x) (c1 ++ smallDiv true w (.reg b)) s a := by
  cases w
  · exact sidivb_sim hl h1 hr hx
  · exact sidivw_sim hl h1 hr hx
  · cases hw
  · cases hw

/-! ## `cwtd` -/

/-- What `cwtd` does: `dx` becomes the sign of `ax`, 16 times. -/
def cwtd : List ((w : Width) × XOp w) :=
  [⟨.W16, .movsx (w' := .W8) (.reg (.low .rdx .W16)) (.reg .ah)⟩,           -- the sign in the upper byte
    ⟨.W8, .mov (.reg (.low .rdx .W8)) (.regOrMem (.reg .dh))⟩]               -- and in the lower one

theorem signs16 (x y : BitVec 64) :
    (x.replaceLow (((y >>> 8).setWidth 8).signExtend 16)).replaceLow
      (((x.replaceLow (((y >>> 8).setWidth 8).signExtend 16)) >>> 8).setWidth 8) =
    x.replaceLow (if (y.setWidth 16).msb then BitVec.allOnes 16 else 0#16) := by
  have hm : ((y >>> 8).setWidth 8).msb = (y.setWidth 16).msb := by simp [BitVec.msb_eq_getLsbD_last]
  have h (i : Nat) : (((y >>> 8).setWidth 8).signExtend 16).getLsbD i =
      (decide (i < 16) && if i < 8 then y.getLsbD (8 + i) else (y.setWidth 16).msb) := by
    rw [BitVec.getLsbD_signExtend, hm]; simp; grind
  have h15 : (y.setWidth 16).msb = y.getLsbD 15 := by simp [BitVec.msb_eq_getLsbD_last]
  have h2 (i : Nat) : (if (y.setWidth 16).msb = true then BitVec.allOnes 16 else 0#16).getLsbD i =
      (decide (i < 16) && (y.setWidth 16).msb) := by
    generalize (y.setWidth 16).msb = m
    cases m
    · simp
    · show (BitVec.allOnes 16).getLsbD i = _
      rw [BitVec.getLsbD_allOnes, Bool.and_true]
  generalize ((y >>> 8).setWidth 8).signExtend 16 = z at *
  generalize (if (y.setWidth 16).msb = true then BitVec.allOnes 16 else 0#16) = o at *
  simp only [replaceLow8, replaceLow16]
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  simp only [BitVec.getLsbD_and, BitVec.getLsbD_or, BitVec.getLsbD_not, BitVec.getLsbD_setWidth, BitVec.getLsbD_ushiftRight,
    m8, m16, h, h2, h15]
  grind

/-- **`cwtd` as the processor does it**, whatever comes after: `dx` changes and nothing else. -/
theorem cwtd_exact [Labels] (p : Nat → Std.Rco Int64) (s : XData) (next : XData → Effects) :
    runOps p cwtd s next = next (s.setReg (.low .rdx .W16)
      (if (s.regs.get (.low .rax .W16)).msb then BitVec.allOnes 16 else 0#16)) := by
  have hi (q : Kraken.X64.Reg64s) {r : Reg .W8} (h : ∀ x, r ≠ .low x .W8) : q.get r = (q.get64 r.base >>> 8).setWidth 8 :=
    (get_high q h _ rfl).symm
  let s1 : XData := s.setReg (.low .rdx .W16) ((s.regs.get .ah).signExtend 16)
  show next (s1.setReg (.low .rdx .W8) (s1.regs.get .dh)) = _
  have e1 : s1.regs = s.regs.set64 .rdx ((s.regs.get64 .rdx).replaceLow ((s.regs.get .ah).signExtend 16)) := rfl
  have e2 : s1.regs.get64 .rdx = (s.regs.get64 .rdx).replaceLow ((s.regs.get .ah).signExtend 16) := by rw [e1, xget_set, if_pos rfl]
  rw [hi _ (by simp), get_low]
  let v := (s1.regs.get64 .rdx).replaceLow ((s1.regs.get64 .rdx >>> 8).setWidth 8)
  show next { s with regs := s1.regs.set64 .rdx v } = _
  simp only [v]
  rw [e2, e1, set_twice, hi _ (by simp)]
  exact congrArg (fun v => next { s with regs := s.regs.set64 .rdx v }) (signs16 _ _)

#print axioms cwtd_exact

end X86Arm
