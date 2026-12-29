import X86Arm.Ops2
import X86Arm.Moves

/-!
# Rotations: `rol`, `ror` and `rorx`

AArch64 rotates 32 and 64 bits, to the right only. A rotation to the left by `n` is one to the right by the width less
`n`. For 8 and 16 bits the code first fills 32 bits with copies of the operand (`copies`).
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## Bits of a rotated number -/

theorem ror_bit {n : Nat} (x : BitVec n) (k : Nat) {i : Nat} (hi : i < n) :
    (x.rotateRight k).getLsbD i = x.getLsbD ((i + k) % n) := by
  have hk := Nat.mod_lt k (show 0 < n by omega)
  rw [BitVec.getLsbD_rotateRight, Nat.add_mod, Nat.mod_eq_of_lt hi]
  generalize k % n = m at *
  split
  · rw [Nat.mod_eq_of_lt (by omega), Nat.add_comm]
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    simp only [hi, decide_true, Bool.true_and]
    congr 1; omega

theorem rol_ror {n : Nat} (x : BitVec n) (k : Nat) : x.rotateLeft k = x.rotateRight (n - k % n) := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hk := Nat.mod_lt k (show 0 < n by omega)
  rw [ror_bit x _ hi, BitVec.getLsbD_rotateLeft]
  generalize k % n = m at *
  split
  · rw [Nat.mod_eq_of_lt (by omega)]; congr 1; omega
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
    simp only [hi, decide_true, Bool.true_and]
    congr 1; omega

/-- `X` is made of copies of `x`. -/
def Copies {n N : Nat} (x : BitVec n) (X : BitVec N) : Prop := ∀ j, j < N → X.getLsbD j = x.getLsbD (j % n)

/-- A rotation of all copies rotates each one. -/
theorem copies_ror {n N : Nat} (hd : n ∣ N) (hN : 0 < N) {x : BitVec n} {X : BitVec N} (h : Copies x X) {k m : Nat}
    (hk : k % n = m % n) : (X.rotateRight k).setWidth n = x.rotateRight m := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hle := Nat.le_of_dvd hN hd
  rw [BitVec.getLsbD_setWidth, ror_bit X k (by omega), ror_bit x m hi, h _ (Nat.mod_lt _ hN), Nat.mod_mod_of_dvd _ hd,
    Nat.add_mod i k, hk, ← Nat.add_mod]
  simp [hi]

theorem copies_self {n : Nat} (x : BitVec n) : Copies x x := fun j hj => by rw [Nat.mod_eq_of_lt hj]

/-- Two copies from one, by a shift to the left and a `bfi`: the low `n` bits of `X`, and the same again above them. -/
theorem copies_two {n : Nat} (hn : n = 8 ∨ n = 16) (X : BitVec 64) {half : Bool} (hh : half = decide (n = 16)) {j : Nat}
    (hj : j < 2 * n) : ((((X.setWidth 32 <<< n).setWidth 64) &&& ~~~lowBits half) ||| (X &&& lowBits half)).getLsbD j =
      X.getLsbD (j % n) := by
  subst hh
  rcases hn with rfl | rfl
  · show (((X.setWidth 32 <<< 8).setWidth 64 &&& ~~~0xff#64) ||| (X &&& 0xff#64)).getLsbD j = _
    simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not, BitVec.getLsbD_setWidth,
      BitVec.getLsbD_shiftLeft, m8]
    by_cases h : j < 8
    · simp [h, Nat.mod_eq_of_lt h]
    · simp [h, show j < 64 by omega, show j < 32 by omega, show j - 8 < 32 by omega, show j % 8 = j - 8 by omega]
  · show (((X.setWidth 32 <<< 16).setWidth 64 &&& ~~~0xffff#64) ||| (X &&& 0xffff#64)).getLsbD j = _
    simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not, BitVec.getLsbD_setWidth,
      BitVec.getLsbD_shiftLeft, m16]
    by_cases h : j < 16
    · simp [h, Nat.mod_eq_of_lt h]
    · simp [h, show j < 64 by omega, show j < 32 by omega, show j - 16 < 32 by omega, show j % 16 = j - 16 by omega]

/-- **The code of `copies` makes copies of the operand**, and touches no flag. -/
theorem copies_steps (w : Width) {y : XRegOrXzr} (hy : Opnd y) {a : AState} {x : w.type}
    (hx : (a.get y).setWidth w.bits = x) :
    ∃ b, Steps A Rd Wr (copies w y).1 a b ∧ Keep [T1, T2] a b ∧ b.fl = a.fl ∧
      Copies (n := w.bits) x (b.gw (rw w) (copies w y).2) := by
  subst hx
  cases w
  · refine ⟨_, ⟨_, rfl, _, rfl, _, rfl, _, rfl, rfl⟩, ?_, rfl, ?_⟩
    · exact (((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
        (Keep.set _ _ _ (by simp))
    · intro j hj
      have hj : j < 32 := hj
      simp only [copies, AState.gw, M.exec, get_reg, set_same, set_other _ _ (show T2 ≠ T1 by decide),
        get_other _ _ hy.2, BitVec.getLsbD_setWidth]
      refine (congrArg (_ && ·) (copies_two (n := 16) (.inr rfl) _ (half := true) rfl (by omega))).trans ?_
      refine (congrArg (_ && ·) (copies_two (n := 8) (.inl rfl) _ (half := false) rfl (by omega))).trans ?_
      show (decide (j < 32) && _) = (decide (j % 8 < 8) && _)
      simp [hj, Nat.mod_lt, show j % 16 % 8 = j % 8 by omega]
  · refine ⟨_, ⟨_, rfl, _, rfl, rfl⟩, (Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp)), rfl, ?_⟩
    intro j hj
    have hj : j < 32 := hj
    simp only [copies, AState.gw, M.exec, get_reg, set_same, get_other _ _ hy.1, BitVec.getLsbD_setWidth]
    refine (congrArg (_ && ·) (copies_two (n := 16) (.inr rfl) _ (half := true) rfl (by omega))).trans ?_
    show (decide (j < 32) && _) = (decide (j % 16 < 16) && _)
    simp [hj, Nat.mod_lt]
  · exact ⟨a, rfl, Keep.refl .., rfl, copies_self _⟩
  · exact ⟨a, rfl, Keep.refl .., rfl, copies_self _⟩

/-! ## The x86-64 side -/

def rotOp (left : Bool) {w : Width} (d : RegOrMem w) (c : ShiftCountExpr) : XOp w :=
  if left then .rol d c else .ror d c

def rotVal (left : Bool) {n : Nat} (x : BitVec n) (k : Nat) : BitVec n :=
  if left then x.rotateLeft k else x.rotateRight k

/-- The flags after a rotation, with `false` for an overflow flag that is open. A count of 0 leaves all of them, any other
one all but `cf` and `of`. -/
def rotSt (left : Bool) {n : Nat} (a : BitVec n) (k : Nat) (old : Kraken.X64.StatusFlags) : Kraken.X64.StatusFlags :=
  if k = 0 then old else
  let v := rotVal left a k
  { old with cf := if left then v.getLsbD 0 else v.msb, of := if k == 1 then v.msb != a.msb else false }

theorem rot_un (left : Bool) {w : Width} {d : RegOrMem w} {c : ShiftCountExpr} (hd : RmOk lab d) (hc : CntOk c)
    (s : XData) : Un A lab (rotOp left d c) d s (rotVal left (rmVal A s d) (cnt s w c))
      (rotSt left (rmVal A s d) (cnt s w c) s.status) := by
  intro L hL Rd Wr Ex post p next jmp h
  cases left
  all_goals
    simp only [rotOp, if_true, if_false, Bool.false_eq_true, Operation.interp, allP_rm hL hd, cnt_eq hc] at h
    generalize cnt s w c = k at *
    obtain ⟨q1, h⟩ := h
    split at h
    · rename_i hk
      have hk : k = 0 := by simpa using hk
      subst hk
      rw [allP_set hL hd] at h
      refine ⟨q1, h.1, ?_⟩
      have e (left : Bool) : rotVal left (rmVal A s d) 0 = rmVal A s d := by
        apply BitVec.eq_of_getLsbD_eq
        intro i hi
        cases left <;> simp [rotVal, BitVec.getLsbD_rotateLeft, BitVec.getLsbD_rotateRight, hi]
      rw [e]
      simpa [rotSt] using h.2
    · rename_i hk
      have hk : k ≠ 0 := by simpa using hk
      simp only [rotVal, rotSt, if_neg hk]
      by_cases h2 : (k == 1) = true
      all_goals
        simp only [h2, if_true, if_false, allP_undef, allP_set hL hd, rmWr_status, Bool.false_eq_true] at h ⊢
        first
        | exact ⟨q1, h.1, h.2⟩
        | exact ⟨q1, (h false).1, (h false).2⟩

/-- `zf` and `sf` stay as they were. -/
theorem rot_frel (left : Bool) {f live : Live} (hc : live.cf = false) (ho : live.of = false) (hl : live.sub f = true)
    {n : Nat} (a : BitVec n) (k : Nat) {x y} (h : FRel f x y) : FRel live (rotSt left a k x) y := by
  have h := h.sub hl
  refine ⟨fun h' => by simp [hc] at h', fun h' => ?_, fun h' => ?_, fun h' => by simp [ho] at h'⟩
  · rw [h.z h']; unfold rotSt; split <;> rfl
  · rw [h.n h']; unfold rotSt; split <;> rfl

/-! ## The amount of the rotation -/

theorem cnt_cl (s : XData) (w : Width) : cnt s w .cl = (s.regs.get64 .rcx).toNat % (rw w).bits := by
  cases w <;> first | exact take8_and31 _ | exact take8_and63 _

theorem cnt_imm (s : XData) (w : Width) (v : Int64) :
    cnt s w (.imm8 (.int64 v)) = v.toBitVec.toNat % (rw w).bits := by
  cases w <;> first | exact take8_and31 _ | exact take8_and63 _

theorem bits_dvd (w : Width) : w.bits ∣ (rw w).bits := by cases w <;> decide
theorem rw_pos (w : RegWidth) : 0 < w.bits := by cases w <;> decide

/-- The value of a rotation, from a rotation to the right of the copies. -/
theorem rot_val (left : Bool) (w : Width) {x : w.type} {X : BitVec (rw w).bits} (h : Copies (n := w.bits) x X) {n k : Nat}
    (hk : k % w.bits = (if left then w.bits - n % w.bits else n) % w.bits) :
    (X.rotateRight k).setWidth w.bits = rotVal left (n := w.bits) x n := by
  cases left
  · exact copies_ror (bits_dvd w) (rw_pos _) h hk
  · exact (copies_ror (bits_dvd w) (rw_pos _) h hk).trans (rol_ror _ _).symm

theorem rotRight_mod (left : Bool) (w : Width) (n : Nat) : (rotRight left (rw w) n).val % w.bits =
    (if left then w.bits - n % (rw w).bits % w.bits else n % (rw w).bits) % w.bits := by
  cases left <;> cases w <;>
    simp only [rotRight, rw, Width.bits, RegWidth.bits, MemWidth.bits, if_true, if_false, Bool.false_eq_true] <;> omega

/-- `- n` as a count in a register. -/
theorem neg_mod (w : Width) (c : BitVec 64) :
    (((0#32 - c.setWidth 32).setWidth 64).setWidth (rw w).bits).toNat % (rw w).bits % w.bits =
      (w.bits - c.toNat % (rw w).bits % w.bits) % w.bits := by
  have := c.isLt
  cases w <;>
    simp only [rw, Width.bits, RegWidth.bits, MemWidth.bits, BitVec.toNat_setWidth, BitVec.toNat_sub,
      BitVec.toNat_ofNat] <;> omega

theorem res_of {w : Width} {v : BitVec (rw w).bits} {x : w.type} (h : v.setWidth w.bits = x) :
    Res w x (v.setWidth 64) := by
  subst h
  cases w
  · show (v.setWidth 64).setWidth 8 = v.setWidth 8
    exact BitVec.setWidth_setWidth_of_le _ (by decide)
  · show (v.setWidth 64).setWidth 16 = v.setWidth 16
    exact BitVec.setWidth_setWidth_of_le _ (by decide)
  · show v.setWidth 64 = (v.setWidth 32).setWidth 64
    exact congrArg (BitVec.setWidth 64) (BitVec.setWidth_eq v).symm
  · show v.setWidth 64 = (v.setWidth 64).setWidth 64
    rw [BitVec.setWidth_eq (v.setWidth 64)]

/-! ## The simulations -/

theorem rotCode_ok {left w f live c x a k} (h : rotCode left w f live c x a = some k) :
    CntOk c ∧ live.cf = false ∧ live.of = false ∧ live.sub f = true := by
  unfold rotCode at h
  split at h
  · cases h
  rename_i hg
  simp only [Bool.or_eq_true, Bool.not_eq_true', not_or, Bool.not_eq_false, Bool.not_eq_true] at hg
  refine ⟨?_, hg.1.1, hg.1.2, hg.2⟩
  dsimp only at h
  split at h
  · trivial
  · trivial
  · cases h

/-- **`rotCode` computes the rotation**, and leaves `zf` and `sf` as they were. -/
theorem rotCode_comp {left : Bool} {w : Width} {f live : Live} {c : ShiftCountExpr} {d r : XReg} {k : List M}
    (h : rotCode left w f live c d (.reg r) = some k) (ho : Opnd (.reg r)) {s : XData} {b : AState} (hb : Rel f s b)
    {x : w.type} (hv : (b.reg r).setWidth w.bits = x) :
    Comp A Rd Wr k d (rotVal left (n := w.bits) x (cnt s w c)) live
      (rotSt left (n := w.bits) x (cnt s w c) s.status) b := by
  obtain ⟨_, h1, h2, h3⟩ := rotCode_ok h
  unfold rotCode at h
  split at h
  · cases h
  obtain ⟨b1, i1, i2, i3, i4⟩ := copies_steps (A := A) (Rd := Rd) (Wr := Wr) w (y := .reg r) ho hv
  have hf : FRel f s.status b1.fl := i3 ▸ hb.fl
  have hcx : b1.reg (gpr .rcx) = s.regs.get64 .rcx := (i2.reg _ (by simp [gpr])).trans (hb.reg .rcx)
  dsimp only at h
  split at h
  · split at h
    · rename_i hl
      subst hl
      cases h
      have hy : (copies w (.reg r)).2 ≠ .reg T2 := by
        cases w <;> first | exact ho.2 | (show XRegOrXzr.reg T1 ≠ .reg T2; decide)
      refine ⟨_, i1.append ⟨_, rfl, _, rfl, rfl⟩, ?_,
        ((i2.mono (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)),
        rot_frel _ h1 h2 h3 _ _ hf⟩
      rw [M.exec, set_same]
      refine res_of (rot_val true w (n := cnt s w .cl) ?_ ?_)
      · simp only [AState.gw, M.exec, get_other _ _ hy]; exact i4
      · rw [cnt_cl, ← hcx]
        refine Eq.trans ?_ (neg_mod w _)
        simp only [AState.gw, M.exec, get_reg, set_same, Alu.eval, get_xzr]
        rfl
    · rename_i hl
      have hl : left = false := by simpa using hl
      subst hl
      cases h
      refine ⟨_, i1.append (steps_one _ rfl), ?_, (i2.mono (by simp)).trans (Keep.set _ _ _ (by simp)),
        rot_frel _ h1 h2 h3 _ _ hf⟩
      rw [M.exec, set_same]
      refine res_of (rot_val false w (n := cnt s w .cl) i4 ?_)
      rw [cnt_cl, ← hcx]
      generalize hc : b1.reg (gpr .rcx) = c
      simp only [AState.gw, get_reg, hc]
      have := c.isLt
      cases w <;> simp only [rw, Width.bits, RegWidth.bits, MemWidth.bits, BitVec.toNat_setWidth, if_false,
        Bool.false_eq_true] <;> omega
  · rename_i v
    cases h
    refine ⟨_, i1.append (steps_one _ rfl), ?_, (i2.mono (by simp)).trans (Keep.set _ _ _ (by simp)),
      rot_frel _ h1 h2 h3 _ _ hf⟩
    rw [M.exec, set_same]
    refine res_of (rot_val left w (n := cnt s w _) i4 ?_)
    rw [cnt_imm]; exact rotRight_mod left w _
  · cases h

/-- `rol` and `ror`. -/
theorem rot_sim (left : Bool) {w : Width} {d : RegOrMem w} {c : ShiftCountExpr} {f live : Live} {k}
    (h : unary lab d (rotCode left w f live c) = some k) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (rotOp left d c) s) : Sim A lab Rd Wr live (rotOp left d c) k s a := by
  obtain ⟨_, _, h'⟩ := unary_some h
  exact unary_sim h hr hx (rot_un left (unary_ok h) (rotCode_ok h').1 s) fun k r b hk hb ho hv =>
    rotCode_comp hk ho hb hv

/-- `rorx`, which changes no flag. -/
theorem rorx_sim {w : Width} {r : Reg64} {x : RegOrMem w} {v : Int64} {f live : Live} {l : Loc}
    (hl : live.sub f = true) (hw : isWide w = true) (h1 : fetch lab TS x = some l) {s : XData} {a : AState}
    (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.rorx (.low r w) x (.int64 v)) s) :
    Sim A lab Rd Wr live (.rorx (.low r w) x (.int64 v))
      (l.code ++ [.rori (rw w) (gpr r) (.reg l.reg) (rotRight false (rw w) v.toBitVec.toNat)]) s a := by
  have hs := fetch_ok h1
  have next : XNext A lab (.rorx (.low r w) x (.int64 v)) s (rmSet A { s with status := s.status } (.reg (.low r w))
      (rotVal false (n := w.bits) (rmVal A s x) (cnt s w (.imm8 (.int64 v))))) := by
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_rm hL hs] at h
    cases w <;> exact h.2
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  refine reg_sim hr hw (k1.append (steps_one _ rfl)) ((k3.mono (by simp)).trans (Keep.set _ _ _ (by simp)))
    ?_ (k4 ▸ hr.fl.sub hl :) next
  refine (set_same ..).trans ?_
  have hc : Copies (n := w.bits) (rmVal A s x) (a1.gw (rw w) (.reg l.reg)) := by
    rw [← k2]; cases w <;> first | (cases hw; done) | exact copies_self _
  have := res_of (rot_val false w (n := cnt s w (.imm8 (.int64 v))) hc ((rotRight_mod false w _).trans (by rw [cnt_imm])))
  rw [Res, if_pos hw] at this
  exact this

end X86Arm
