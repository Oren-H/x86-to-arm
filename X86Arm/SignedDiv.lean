import X86Arm.MulDiv

/-!
# Signed division, and the sign extensions in front of it

`idivCode` is right (`idiv_sim`). So is what the command line reads for `cltd` and `cqto`, which Kraken does not have
(`cltd_exact`, `cqto_exact`).
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## Signs -/

/-- 0 or -1. -/
def signMask (s : Bool) : BitVec 64 := if s then -1 else 0

theorem asr63 (x : BitVec 64) : x.sshiftRight 63 = signMask x.msb := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have h0 : x.msb = x.getLsbD 63 := by simp [BitVec.msb_eq_getLsbD_last]
  rw [BitVec.getLsbD_sshiftRight, signMask, h0]
  rcases Nat.eq_zero_or_pos i with rfl | h
  · cases x.getLsbD 63 <;> simp
  · rw [ite_eq_right (by omega), ← h0, decide_eq_false (by omega)]
    cases x.msb
    · simp
    · simp only [ite_true]
      rw [show (-1 : BitVec 64) = BitVec.allOnes 64 from rfl, BitVec.getLsbD_allOnes]
      simpa using hi

theorem signMask_xor (s t : Bool) : signMask s ^^^ signMask t = signMask (s != t) := by cases s <;> cases t <;> rfl

theorem neg_signMask (x : BitVec 64) (s : Bool) : (x ^^^ signMask s) - signMask s = if s then -x else x := by
  cases s
  · simp [signMask]
  · rw [signMask, ite_eq_left rfl, ite_eq_left rfl, show (-1 : BitVec 64) = BitVec.allOnes 64 from rfl, BitVec.xor_allOnes,
      BitVec.neg_eq_not_add, BitVec.sub_eq_add_neg]
    rfl

theorem abs64 (y : BitVec 64) : ((y ^^^ signMask y.msb) - signMask y.msb).toNat = y.toInt.natAbs := by
  rw [neg_signMask, BitVec.toInt_eq_msb_cond]
  have := y.isLt
  have := BitVec.msb_eq_decide y
  cases h : y.msb
  · simp
  · rw [h] at this
    have := of_decide_eq_true this.symm
    simp only [ite_true, BitVec.toNat_neg]
    omega

/-- The absolute value of a number of 128 bits, with the borrow of the low half. -/
theorem abs128 (hi lo : BitVec 64) :
    let m := signMask hi.msb
    let l := lo ^^^ m
    let h := hi ^^^ m
    (h + ~~~m + BitVec.ofNat 64 (!l.ult m).toNat).toNat * 2 ^ 64 + (l - m).toNat =
      (hi.toInt * 2 ^ 64 + lo.toNat).natAbs := by
  intro m l h
  have h1 := hi.isLt
  have h2 := lo.isLt
  have h3 := BitVec.msb_eq_decide hi
  rw [BitVec.toInt_eq_msb_cond]
  cases h4 : hi.msb
  · have em : m = 0#64 := by show signMask hi.msb = _; rw [h4]; rfl
    have el : l = lo := by show lo ^^^ m = _; rw [em]; simp
    have eh : h = hi := by show hi ^^^ m = _; rw [em]; simp
    rw [em, el, eh]
    have : hi + ~~~0#64 + BitVec.ofNat 64 (!lo.ult 0#64).toNat = hi := by
      rw [show (!lo.ult 0#64) = true by simp [BitVec.ult], BitVec.add_assoc,
        show ~~~0#64 + BitVec.ofNat 64 true.toNat = 0#64 from rfl, BitVec.add_zero]
    rw [this]
    simp
    omega
  · have em : m = BitVec.allOnes 64 := by show signMask hi.msb = _; rw [h4]; rfl
    have el : l = ~~~lo := by show lo ^^^ m = _; rw [em, BitVec.xor_allOnes]
    have eh : h = ~~~hi := by show hi ^^^ m = _; rw [em, BitVec.xor_allOnes]
    rw [h4] at h3
    have h3 := of_decide_eq_true h3.symm
    have e0 : ~~~(BitVec.allOnes 64) = 0#64 := by decide
    rw [em, el, eh, e0, BitVec.add_zero]
    have c : (!(~~~lo).ult (BitVec.allOnes 64)) = decide (lo.toNat = 0) := by
      rw [BitVec.ult, Bool.eq_iff_iff]
      simp only [BitVec.toNat_not, BitVec.toNat_allOnes, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq]
      omega
    rw [c]
    simp only [ite_true, BitVec.toNat_add, BitVec.toNat_sub, BitVec.toNat_not, BitVec.toNat_allOnes, BitVec.toNat_ofNat]
    by_cases h5 : lo.toNat = 0
    · simp only [h5, decide_true, Bool.toNat_true]; omega
    · simp only [h5, decide_false, Bool.toNat_false]; omega

/-- The quotient and the remainder from those of the absolute values. -/
theorem tdiv_tmod_abs (n b : Int) :
    n.tdiv b = (if (decide (n < 0) != decide (b < 0)) = true then -((n.natAbs / b.natAbs : Nat) : Int)
      else ((n.natAbs / b.natAbs : Nat) : Int)) ∧
    n.tmod b = (if decide (n < 0) = true then -((n.natAbs % b.natAbs : Nat) : Int)
      else ((n.natAbs % b.natAbs : Nat) : Int)) := by
  have hd (N B : Nat) : (N : Int).tdiv B = (N / B : Nat) := rfl
  have hm (N B : Nat) : (N : Int).tmod B = (N % B : Nat) := rfl
  have h1 : n = if n < 0 then -(n.natAbs : Int) else n.natAbs := by split <;> omega
  have h2 : b = if b < 0 then -(b.natAbs : Int) else b.natAbs := by split <;> omega
  generalize n.natAbs = N at *
  generalize b.natAbs = B at *
  by_cases c1 : n < 0 <;> by_cases c2 : b < 0 <;> simp only [c1, c2, ite_true, ite_false] at h1 h2 ⊢ <;> subst h1 h2 <;>
    simp only [Int.neg_tdiv, Int.tdiv_neg, Int.neg_tmod, Int.tmod_neg, hd, hm, Int.neg_neg] <;> exact ⟨rfl, rfl⟩

theorem neg_nat (k : Nat) (s : Bool) :
    (if s = true then -BitVec.ofNat 64 k else BitVec.ofNat 64 k) =
      BitVec.ofInt 64 (if s = true then -(k : Int) else k) := by
  cases s <;> simp [BitVec.ofInt_neg]

theorem msb_neg (y : BitVec 64) : y.msb = decide (y.toInt < 0) := by
  rw [BitVec.msb_eq_decide, decide_eq_decide, BitVec.toInt_neg_iff]; omega

/-! ## `idiv` -/

/-- The number that `idiv` divides. -/
def idvd (s : XData) (w : Width) : Int :=
  (s.regs.get (.low .rdx w)).toInt * 2 ^ w.bits + (s.regs.get (.low .rax w)).toNat

theorem exec_asr63 (d n : XReg) (b : AState) :
    (M.asri .W64 d (.reg n) 63).exec A b = b.set d (signMask (b.reg n).msb) := by
  rw [← asr63]
  show b.set d _ = _
  simp [AState.gw]
  rfl

theorem exec_eor (d n m : XReg) (b : AState) :
    (M.alu .eor .W64 d (.reg n) (.reg m)).exec A b = b.set d (b.reg n ^^^ b.reg m) := by
  show b.set d _ = _
  simp [Alu.eval, AState.gw]

theorem exec_sub (d n m : XReg) (b : AState) :
    (M.alu .sub .W64 d (.reg n) (.reg m)).exec A b = b.set d (b.reg n - b.reg m) := by
  show b.set d _ = _
  simp [Alu.eval, AState.gw]

theorem exec_sbcs (d : XReg) (n m : XRegOrXzr) (b : AState) :
    (M.sbcs .W64 (.reg d) n m).exec A b = (b.flags (sbcFlags (b.get n) (b.get m) b.fl.c)).set d
      (b.get n + ~~~b.get m + BitVec.ofNat 64 b.fl.c.toNat) := by
  show (b.flags _).set d _ = _
  simp only [AState.gw]
  rw [show (b.get n).setWidth RegWidth.W64.bits = b.get n from BitVec.setWidth_eq _,
    show (b.get m).setWidth RegWidth.W64.bits = b.get m from BitVec.setWidth_eq _]
  refine congrArg _ ((BitVec.setWidth_eq _).trans ?_)
  show b.get n - b.get m - BitVec.ofNat 64 (!b.fl.c).toNat = _
  rw [BitVec.sub_eq_add_neg (b.get n), BitVec.neg_eq_not_add]
  generalize ~~~b.get m = y
  cases b.fl.c
  · show b.get n + (y + 1#64) - 1#64 = b.get n + y + 0#64
    rw [← BitVec.add_assoc, BitVec.add_sub_cancel, BitVec.add_zero]
  · show b.get n + (y + 1#64) - 0#64 = b.get n + y + 1#64
    rw [← BitVec.add_assoc, BitVec.sub_zero]

/-- The absolute values, and the sign of the quotient in `rax`. -/
theorem idiv64_abs {b : XReg} (hb : b ≠ TS ∧ b ≠ TD ∧ b ≠ T1 ∧ b ≠ T2) (a : AState) :
    let n := (a.reg (gpr .rdx)).toInt * 2 ^ 64 + (a.reg (gpr .rax)).toNat
    ∃ a', Steps A Rd Wr [.asri .W64 T1 (.reg (gpr .rdx)) 63, .asri .W64 T2 (.reg b) 63,
        .alu .eor .W64 TS (.reg (gpr .rax)) (.reg T1), .alu .eor .W64 TD (.reg (gpr .rdx)) (.reg T1),
        .subs .W64 (.reg TS) (.reg TS) (.reg T1), .sbcs .W64 (.reg TD) (.reg TD) (.reg T1),
        .alu .eor .W64 TA (.reg b) (.reg T2), .alu .sub .W64 TA (.reg TA) (.reg T2),
        .alu .eor .W64 (gpr .rax) (.reg T1) (.reg T2)] a a' ∧ Keep (gpr .rax :: scr) a a' ∧
      (a'.reg TD).toNat * 2 ^ 64 + (a'.reg TS).toNat = n.natAbs ∧
      (a'.reg TA).toNat = (a.reg b).toInt.natAbs ∧
      a'.reg (gpr .rax) = signMask ((a.reg (gpr .rdx)).msb != (a.reg b).msb) := by
  intro n
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl
    (steps_exec rfl (steps_exec rfl (steps_one _ rfl)))))))), ?_⟩
  have e1 := abs128 (a.reg (gpr .rdx)) (a.reg (gpr .rax))
  have e2 := abs64 (a.reg b)
  simp only [exec_asr63, exec_eor, exec_sub, exec_subs, exec_sbcs, get_reg, set_same, flags_reg, flags_fl, set_fl,
    set_other _ _ hb.1, set_other _ _ hb.2.1, set_other _ _ hb.2.2.1, set_other _ _ hb.2.2.2,
    set_other _ _ (show TS ≠ TD by decide), set_other _ _ (show TD ≠ TS by decide),
    set_other _ _ (show T1 ≠ T2 by decide), set_other _ _ (show T1 ≠ TS by decide), set_other _ _ (show T1 ≠ TD by decide),
    set_other _ _ (show T1 ≠ TA by decide), set_other _ _ (show T2 ≠ TS by decide), set_other _ _ (show T2 ≠ TD by decide),
    set_other _ _ (show T2 ≠ TA by decide), set_other _ _ (show TS ≠ TA by decide), set_other _ _ (show TD ≠ TA by decide),
    set_other _ _ (show TS ≠ gpr .rax by decide), set_other _ _ (show TD ≠ gpr .rax by decide),
    set_other _ _ (show TA ≠ gpr .rax by decide), set_other _ _ (show gpr .rax ≠ T1 by decide),
    set_other _ _ (show gpr .rax ≠ T2 by decide), set_other _ _ (show gpr .rdx ≠ T1 by decide),
    set_other _ _ (show gpr .rdx ≠ T2 by decide), set_other _ _ (show gpr .rdx ≠ TS by decide), subFl]
  refine ⟨?_, e1, e2, signMask_xor _ _⟩
  exact ((((((((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
    (Keep.set _ _ _ (by simp))).trans ((Keep.flags ..).trans (Keep.set _ _ _ (by simp)))).trans
    ((Keep.flags ..).trans (Keep.set _ _ _ (by simp)))).trans (Keep.set _ _ _ (by simp))).trans
    (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))

theorem idiv64_code {b : XReg} (hb : b ≠ TS ∧ b ≠ TD ∧ b ≠ T1 ∧ b ≠ T2) {a : AState} {c}
    (hc : idivCode .W64 (.reg b) = some c) :
    let n := (a.reg (gpr .rdx)).toInt * 2 ^ 64 + (a.reg (gpr .rax)).toNat
    (a.reg b).toInt ≠ 0 → (BitVec.ofInt 64 (n.tdiv (a.reg b).toInt)).toInt = n.tdiv (a.reg b).toInt →
    ∃ a', Steps A Rd Wr c a a' ∧ Keep (gpr .rax :: gpr .rdx :: scr) a a' ∧
      a'.reg (gpr .rax) = BitVec.ofInt 64 (n.tdiv (a.reg b).toInt) ∧
      a'.reg (gpr .rdx) = BitVec.ofInt 64 (n.tmod (a.reg b).toInt) := by
  intro n h0 hq
  cases hc
  obtain ⟨a1, i1, i2, i3, i4, i5⟩ := idiv64_abs (A := A) (Rd := Rd) (Wr := Wr) hb a
  have hn : n.natAbs = (a1.reg TD).toNat * 2 ^ 64 + (a1.reg TS).toNat := i3.symm
  obtain ⟨s1, s2⟩ := tdiv_tmod_abs n (a.reg b).toInt
  have ms : (a.reg (gpr .rdx)).msb = decide (n < 0) := by
    rw [msb_neg, decide_eq_decide]
    have := (a.reg (gpr .rax)).isLt
    omega
  rw [msb_neg (a.reg b), ms] at i5
  -- the quotient fits, so the high half is below the divisor
  have lt : (a1.reg TD).toNat < (a1.reg TA).toNat := by
    rw [i4]
    have hp : 0 < (a.reg b).toInt.natAbs := by omega
    have b1 := BitVec.toInt_lt (x := BitVec.ofInt 64 (n.tdiv (a.reg b).toInt))
    have b2 := BitVec.le_toInt (x := BitVec.ofInt 64 (n.tdiv (a.reg b).toInt))
    rw [hq, s1] at b1 b2
    have : n.natAbs / (a.reg b).toInt.natAbs < 2 ^ 64 := by
      generalize n.natAbs / (a.reg b).toInt.natAbs = q at *
      generalize (decide (n < 0) != decide ((a.reg b).toInt < 0)) = z at b1 b2
      cases z <;> simp only [ite_true, ite_false, Bool.false_eq_true] at b1 b2 <;> omega
    rw [Nat.div_lt_iff_lt_mul hp, hn] at this
    omega
  obtain ⟨a2, j1, j2, j3, q, j4, j5, j6⟩ := divSteps_steps (A := A) (Rd := Rd) (Wr := Wr) (b := TA) (by decide) 64
    (by omega) lt
  have hq2 : (a2.reg TS).toNat = q := by rw [j6]; omega
  have hd := (Nat.div_mod_unique (Nat.zero_lt_of_lt j3)).mpr
    ⟨show (a2.reg TD).toNat + (a1.reg TA).toNat * q = n.natAbs by
      rw [hn, Nat.mul_comm (a1.reg TA).toNat q]
      simp only [Nat.sub_self, Nat.pow_zero, Nat.div_one] at j5
      omega, j3⟩
  rw [i4] at hd
  have r1 : a2.reg (gpr .rax) = signMask (decide (n < 0) != decide ((a.reg b).toInt < 0)) :=
    (j2.reg _ (by simp [gpr])).trans i5
  have r2 : (a2.reg (gpr .rdx)).msb = decide (n < 0) := by rw [j2.reg _ (by simp [gpr]), i2.reg _ (by simp [gpr]), ms]
  have r3 : a2.reg TS = BitVec.ofNat 64 (n.natAbs / (a.reg b).toInt.natAbs) := by rw [hd.1, ← hq2]; simp
  have r4 : a2.reg TD = BitVec.ofNat 64 (n.natAbs % (a.reg b).toInt.natAbs) := by rw [hd.2]; simp
  refine ⟨_, (i1.append j1).append (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl))))),
    ?_, ?_⟩
  · refine ((i2.mono (by simp)).trans (j2.mono (by simp))).trans ?_
    exact (((((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
      (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)))
  simp only [exec_asr63, exec_eor, exec_sub, set_same,
    set_other _ _ (show TS ≠ T1 by decide), set_other _ _ (show TD ≠ T1 by decide), set_other _ _ (show TD ≠ TS by decide),
    set_other _ _ (show T1 ≠ TS by decide), set_other _ _ (show T1 ≠ TD by decide),
    set_other _ _ (show TD ≠ gpr .rax by decide), set_other _ _ (show T1 ≠ gpr .rax by decide),
    set_other _ _ (show gpr .rax ≠ T1 by decide), set_other _ _ (show gpr .rax ≠ TS by decide),
    set_other _ _ (show gpr .rax ≠ TD by decide), set_other _ _ (show gpr .rax ≠ gpr .rdx by decide)]
  rw [r1, r2, r3, r4, neg_signMask, neg_signMask, neg_nat, neg_nat, s1, s2]
  exact ⟨rfl, rfl⟩

theorem idiv32_code {b : XReg} (hb : b ≠ TS ∧ b ≠ TD ∧ b ≠ T1 ∧ b ≠ T2) {a : AState} {c}
    (hc : idivCode .W32 (.reg b) = some c) :
    let n := ((a.reg (gpr .rdx)).setWidth 32).toInt * 2 ^ 32 + ((a.reg (gpr .rax)).setWidth 32).toNat
    ∃ a', Steps A Rd Wr c a a' ∧ Keep (gpr .rax :: gpr .rdx :: scr) a a' ∧
      a'.reg (gpr .rax) = (BitVec.ofInt 32 (n.tdiv ((a.reg b).setWidth 32).toInt)).setWidth 64 ∧
      a'.reg (gpr .rdx) = (BitVec.ofInt 32 (n.tmod ((a.reg b).setWidth 32).toInt)).setWidth 64 := by
  intro n
  cases hc
  have mv (d n : XReg) (a : AState) :
      (M.alu .orr .W32 d .XZR (.reg n)).exec A a = a.set d (((a.reg n).setWidth 32).setWidth 64) := by
    show a.set d _ = _
    simp [Alu.eval, AState.gw]
  have e1 (a : AState) : (M.lsli .W64 TS (.reg (gpr .rdx)) 32).exec A a = a.set TS ((a.reg (gpr .rdx)) <<< 32) := by
    show a.set TS _ = _
    simp [AState.gw]
    rfl
  have e2 (a : AState) : (M.alu .orr .W64 TS (.reg TS) (.reg TD)).exec A a = a.set TS (a.reg TS ||| a.reg TD) := by
    show a.set TS _ = _
    simp [Alu.eval, AState.gw]
  have e3 (a : AState) : (M.alu .sdiv .W64 T1 (.reg TS) (.reg TD)).exec A a = a.set T1 ((a.reg TS).sdiv (a.reg TD)) := by
    show a.set T1 _ = _
    simp [Alu.eval, AState.gw]
  have e4 (a : AState) : (M.msub .W32 (gpr .rdx) (.reg T1) (.reg TD) (.reg TS)).exec A a =
      a.set (gpr .rdx) (((a.reg TS).setWidth 32 - (a.reg T1).setWidth 32 * (a.reg TD).setWidth 32).setWidth 64) := rfl
  have e5 (a : AState) : (M.sxtw TD (.reg b)).exec A a = a.set TD (((a.reg b).setWidth 32).signExtend 64) := rfl
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl
    (steps_one _ rfl)))))), ?_, ?_⟩
  · exact (((((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
      (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
      ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp)))
  simp only [mv, e1, e2, e3, e4, e5, set_same, set_other _ _ hb.1, set_other _ _ hb.2.1,
    set_other _ _ (show TS ≠ TD by decide), set_other _ _ (show TS ≠ T1 by decide),
    set_other _ _ (show TD ≠ T1 by decide),
    set_other _ _ (show gpr .rax ≠ TS by decide), set_other _ _ (show T1 ≠ gpr .rdx by decide),
    set_other _ _ (show gpr .rdx ≠ gpr .rax by decide)]
  have hn : a.reg (gpr .rdx) <<< 32 ||| ((a.reg (gpr .rax)).setWidth 32).setWidth 64 = BitVec.ofInt 64 n := by
    show _ = BitVec.ofInt 64 (((a.reg (gpr .rdx)).setWidth 32).toInt * 2 ^ 32 + ((a.reg (gpr .rax)).setWidth 32).toNat)
    generalize a.reg (gpr .rdx) = x
    generalize a.reg (gpr .rax) = y
    have : x <<< 32 ||| (y.setWidth 32).setWidth 64 = x.setWidth 32 ++ y.setWidth 32 := by bits
    rw [this]
    generalize x.setWidth 32 = x
    generalize y.setWidth 32 = y
    apply BitVec.eq_of_toInt_eq
    have h1 : (x ++ y : BitVec 64).toNat = x.toNat * 2 ^ 32 + y.toNat := by
      rw [BitVec.toNat_append, Nat.shiftLeft_eq, Nat.or_comm, ← Nat.shiftLeft_eq, Nat.or_comm,
        Nat.shiftLeft_add_eq_or_of_lt (BitVec.isLt _)]
    have h2 := x.isLt
    have h3 := y.isLt
    rw [BitVec.toInt_ofInt, BitVec.toInt_eq_toNat_bmod, h1, BitVec.toInt_eq_toNat_cond]
    simp only [Int.bmod_def]
    split <;> omega
  have hr : -(2 ^ 63 : Int) ≤ n ∧ n < 2 ^ 63 := by
    have h1 := BitVec.toInt_lt (x := (a.reg (gpr .rdx)).setWidth 32)
    have h2 := BitVec.le_toInt (x := (a.reg (gpr .rdx)).setWidth 32)
    have h3 := ((a.reg (gpr .rax)).setWidth 32).isLt
    omega
  rw [hn]
  clear_value n
  generalize (a.reg b).setWidth 32 = y
  have k1 (m : Int) : (BitVec.ofInt 64 m).setWidth 32 = BitVec.ofInt 32 m := by
    apply BitVec.eq_of_toNat_eq
    simp only [BitVec.toNat_setWidth, BitVec.toNat_ofInt]
    omega
  have k2 : (y.signExtend 64).setWidth 32 = y := by
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp [BitVec.getLsbD_signExtend, hi]
    omega
  have hq : (BitVec.ofInt 64 n).sdiv (y.signExtend 64) = BitVec.ofInt 64 (n.tdiv y.toInt) := by
    apply BitVec.eq_of_toInt_eq
    rw [BitVec.toInt_sdiv, BitVec.toInt_ofInt, BitVec.toInt_ofInt, BitVec.toInt_signExtend_of_le (by omega)]
    rw [show n.bmod (2 ^ 64) = n by rw [Int.bmod_def]; split <;> omega]
  rw [hq, k1]
  refine ⟨rfl, congrArg (BitVec.setWidth 64) ?_⟩
  show ((BitVec.ofInt 64 n).setWidth 32 - BitVec.ofInt 32 (n.tdiv y.toInt) * (y.signExtend 64).setWidth 32 : BitVec 32) =
    BitVec.ofInt 32 (n.tmod y.toInt)
  rw [k1, k2, Int.tmod_def, Int.sub_eq_add_neg, BitVec.ofInt_add, BitVec.ofInt_neg, BitVec.ofInt_mul,
    BitVec.ofInt_toInt, BitVec.sub_eq_add_neg, BitVec.mul_comm]

theorem idiv_next [L : Labels] (hL : Agree A lab L) {Rd Wr Ex post} {w : Width} (hw : isWide w = true) {x : RegOrMem w}
    (hs : RmOk lab x) {s : XData} {p nx jmp} (h : AllP Rd Wr Ex post (Operation.interp (.idiv x) p s nx jmp)) :
    RmRd A Rd s x ∧ (rmVal A s x).toInt ≠ 0 ∧
    (BitVec.ofInt w.bits ((idvd s w).tdiv (rmVal A s x).toInt)).toInt = (idvd s w).tdiv (rmVal A s x).toInt ∧
    ∀ st, AllP Rd Wr Ex post (nx { s with
      regs := (s.regs.set64 .rax ((BitVec.ofInt w.bits ((idvd s w).tdiv (rmVal A s x).toInt)).setWidth 64)).set64 .rdx
        ((BitVec.ofInt w.bits ((idvd s w).tmod (rmVal A s x).toInt)).setWidth 64), status := st }) := by
  simp only [Operation.interp, allP_rm hL hs] at h
  refine ⟨h.1, ?_⟩
  replace h := h.2
  have e0 (v : w.type) : v.toInt = 0 → v = 0 := fun e => BitVec.eq_of_toInt_eq (by simpa using e)
  have e0 := e0 (rmVal A s x)
  cases w
  · cases hw
  · cases hw
  · have hn : idvd s .W32 =
        (s.regs.get (.low .rdx .W32)).toInt * 2 ^ Width.W32.bits + (s.regs.get (.low .rax .W32)).toNat := rfl
    simp only at h
    rw [← hn] at h
    generalize idvd s .W32 = n at *
    generalize rmVal A s x = y at *
    generalize n.tdiv y.toInt = q at *
    generalize n.tmod y.toInt = m at *
    clear hn
    split at h
    · exact h.elim
    rename_i h1
    simp only [Bool.or_eq_true, not_or, beq_iff_eq, bne_iff_ne, ne_eq, Decidable.not_not] at h1
    refine ⟨fun h => h1.1 (e0 h), h1.2, fun st => ?_⟩
    have h := h st
    simp only [setw32] at h
    exact h
  · have hn : idvd s .W64 =
        (s.regs.get (.low .rdx .W64)).toInt * 2 ^ Width.W64.bits + (s.regs.get (.low .rax .W64)).toNat := rfl
    simp only at h
    rw [← hn] at h
    generalize idvd s .W64 = n at *
    generalize rmVal A s x = y at *
    generalize n.tdiv y.toInt = q at *
    generalize n.tmod y.toInt = m at *
    clear hn
    split at h
    · exact h.elim
    rename_i h1
    simp only [Bool.or_eq_true, not_or, beq_iff_eq, bne_iff_ne, ne_eq, Decidable.not_not] at h1
    refine ⟨fun h => h1.1 (e0 h), h1.2, fun st => ?_⟩
    have h := h st
    simp only [setw64] at h
    exact h

theorem idiv_sim {w : Width} {x : RegOrMem w} {f live : Live} {c1 b c} (hl : live = .none)
    (h1 : divisor lab x = some (c1, b)) (hc : idivCode w (.reg b) = some c)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.idiv x) s) :
    Sim A lab Rd Wr live (.idiv x) (c1 ++ c) s a := by
  have hw : isWide w = true := by cases w <;> first | rfl | cases hc
  have hs := divisor_ok h1
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨hrd, h0, hq, _⟩ := idiv_next hL hw hs hx
  obtain ⟨a1, k1, k2, k3, hb⟩ := divisor_steps (Wr := Wr) h1 hr hrd
  have g (q : Reg64) : (a1.reg (gpr q)).setWidth w.bits = s.regs.get (.low q w) :=
    (congrArg _ (k3.reg _ (gpr_scr q))).trans (hr.get q w)
  have fin : ∃ b, Steps A Rd Wr c a1 b ∧ Keep (gpr .rax :: gpr .rdx :: scr) a1 b ∧
      b.reg (gpr .rax) = (BitVec.ofInt w.bits ((idvd s w).tdiv (rmVal A s x).toInt)).setWidth 64 ∧
      b.reg (gpr .rdx) = (BitVec.ofInt w.bits ((idvd s w).tmod (rmVal A s x).toInt)).setWidth 64 := by
    cases w
    · cases hw
    · cases hw
    · have k2 : (a1.reg b).setWidth 32 = rmVal A s x := k2
      have := idiv32_code (A := A) (Rd := Rd) (Wr := Wr) hb (a := a1) hc
      rw [k2, show (a1.reg (gpr .rdx)).setWidth 32 = _ from g .rdx,
        show (a1.reg (gpr .rax)).setWidth 32 = _ from g .rax] at this
      exact this
    · have g (q : Reg64) : a1.reg (gpr q) = s.regs.get (.low q .W64) := (BitVec.setWidth_eq _).symm.trans (g q)
      have k2 : a1.reg b = rmVal A s x := (BitVec.setWidth_eq _).symm.trans k2
      have := idiv64_code (A := A) (Rd := Rd) (Wr := Wr) hb (a := a1) hc
      rw [k2, g, g] at this
      obtain ⟨b, i1, i2, i3, i4⟩ := this h0 hq
      refine ⟨b, i1, i2, i3.trans (BitVec.setWidth_eq _).symm, i4.trans (BitVec.setWidth_eq _).symm⟩
  obtain ⟨b, i1, i2, i3, i4⟩ := fin
  exact ⟨_, b, k1.append i1, reg_rel2 hr (r := .rax) (q := .rdx) (by decide) ((k3.mono (by simp)).trans i2) i3 i4
    (live_none hl s.status _), fun hL Rd Wr Ex post p nx jmp hx => (idiv_next hL hw hs hx).2.2.2 _⟩

/-! ## `cltd` and `cqto`

Kraken has no operation for them. These instructions do the same and, as they do, change no flag. A shift would be
shorter but changes the flags. -/

/-- What `cltd` does: `edx` becomes the sign of `eax`, 32 times. -/
def cltd : List ((w : Width) × XOp w) :=
  [⟨.W64, .movsx (w' := .W32) (.reg (.low .rdx .W64)) (.reg (.low .rax .W32))⟩,  -- the sign in the upper four bytes
    ⟨.W64, .bswap (.low .rdx .W64)⟩,                                               -- now in the lower four
    ⟨.W32, .mov (.reg (.low .rdx .W32)) (.regOrMem (.reg (.low .rdx .W32)))⟩]

/-- What `cqto` does: `rdx` becomes the sign of `rax`, 64 times. -/
def cqto : List ((w : Width) × XOp w) :=
  [⟨.W64, .mov (.reg (.low .rdx .W64)) (.regOrMem (.reg (.low .rax .W64)))⟩,
    ⟨.W64, .bswap (.low .rdx .W64)⟩, ⟨.W32, .bswap (.low .rdx .W32)⟩,              -- the upper half of rax
    ⟨.W64, .movsx (w' := .W32) (.reg (.low .rdx .W64)) (.reg (.low .rdx .W32))⟩,  -- the sign in the upper four bytes
    ⟨.W64, .bswap (.low .rdx .W64)⟩,                                               -- now in the lower four
    ⟨.W64, .movsx (w' := .W32) (.reg (.low .rdx .W64)) (.reg (.low .rdx .W32))⟩]

/-- They as directives. -/
def opDirs (ops : List ((w : Width) × XOp w)) : List XDir := ops.map fun o => .instr (.base (.regular .W64 o.1 o.2))

/-- One operation after the other, each at a place of its own. A jump would count as a fault. -/
def runOps [Labels] (p : Nat → Std.Rco Int64) : List ((w : Width) × XOp w) → XData → (XData → Effects) → Effects
  | [], s, next => next s
  | o :: os, s, next => o.2.interp (p os.length) s (fun s => runOps p os s next) fun _ _ => .divide_error

theorem set_twice (s : Kraken.X64.Reg64s) (r : Reg64) (u v : BitVec 64) : (s.set64 r u).set64 r v = s.set64 r v := by
  cases r <;> rfl

/-- `rdx := f rdx` or `f rax`, and nothing else. -/
theorem run_movslq [Labels] (q : Reg64) (s : XData) (p next jmp) :
    Operation.interp (.movsx (w := .W64) (w' := .W32) (.reg (.low .rdx .W64)) (.reg (.low q .W32))) p s next jmp =
      next { s with regs := s.regs.set64 .rdx (((s.regs.get64 q).setWidth 32).signExtend 64) } := by
  show next _ = _
  rw [get_low]; rfl

theorem run_bswap64 [Labels] (s : XData) (p next jmp) :
    Operation.interp (.bswap (.low .rdx .W64)) p s next jmp =
      next { s with regs := s.regs.set64 .rdx (revBytes .W64 (s.regs.get64 .rdx)) } := by
  rw [show s.regs.get64 .rdx = s.regs.get (.low .rdx .W64) from ((get_low ..).trans (BitVec.setWidth_eq _)).symm]
  refine congrArg (fun v => next (s.setReg (.low .rdx .W64) v)) (?_ : BitVec.setWidth 64 (revBytes .W64 _) = _)
  exact BitVec.setWidth_eq _

theorem run_bswap32 [Labels] (s : XData) (p next jmp) :
    Operation.interp (.bswap (.low .rdx .W32)) p s next jmp =
      next { s with regs := s.regs.set64 .rdx ((revBytes .W32 ((s.regs.get64 .rdx).setWidth 32)).setWidth 64) } := by
  rw [← get_low s.regs .rdx .W32]
  refine congrArg (fun v => next (s.setReg (.low .rdx .W32) v)) (?_ : BitVec.setWidth 32 (revBytes .W32 _) = _)
  exact BitVec.setWidth_eq _

theorem run_mov64 [Labels] (s : XData) (p next jmp) :
    Operation.interp (.mov (.reg (.low .rdx .W64)) (.regOrMem (.reg (.low .rax .W64)))) p s next jmp =
      next { s with regs := s.regs.set64 .rdx (s.regs.get64 .rax) } := by
  show next _ = _
  rw [get_low]
  exact congrArg (fun v => next { s with regs := s.regs.set64 .rdx v }) (BitVec.setWidth_eq _)

theorem run_mov32 [Labels] (s : XData) (p next jmp) :
    Operation.interp (.mov (.reg (.low .rdx .W32)) (.regOrMem (.reg (.low .rdx .W32)))) p s next jmp =
      next { s with regs := s.regs.set64 .rdx (((s.regs.get64 .rdx).setWidth 32).setWidth 64) } := by
  show next _ = _
  rw [get_low]; rfl

/-- The upper half of a number, sign-extended and turned around, has nothing but the sign in its lower half. -/
theorem revBytes_sign (x : BitVec 32) :
    (revBytes .W64 (x.signExtend 64)).setWidth 32 = if x.msb then BitVec.allOnes 32 else 0#32 := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have h : (if x.msb then BitVec.allOnes 32 else 0#32).getLsbD i = x.msb := by
    cases x.msb
    · simp
    · rw [ite_eq_left rfl, BitVec.getLsbD_allOnes]; exact decide_eq_true hi
  rw [h]
  clear h
  generalize hm : x.msb = m
  simp only [revBytes, BitVec.getLsbD_append, BitVec.getLsbD_extractLsb', BitVec.getLsbD_setWidth,
    BitVec.getLsbD_signExtend, hm]
  have hj := Nat.lt_trans hi (show 32 < 64 by decide)
  revert hi
  revert i hj
  apply all64
  simp

theorem revBytes_upper (x : BitVec 64) : revBytes .W32 ((revBytes .W64 x).setWidth 32) = x.extractLsb' 32 32 := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [revBytes, BitVec.getLsbD_append, BitVec.getLsbD_extractLsb', BitVec.getLsbD_setWidth]
  have hj := Nat.lt_trans hi (show 32 < 64 by decide)
  revert hi
  revert i hj
  apply all64
  simp

/-- **`cltd` as the processor does it**, whatever comes after: `edx` changes, and so the upper half of `rdx` becomes 0,
and nothing else does. -/
theorem cltd_exact [Labels] (p : Nat → Std.Rco Int64) (s : XData) (next : XData → Effects) :
    runOps p cltd s next = next (s.setReg (.low .rdx .W32)
      (if (s.regs.get (.low .rax .W32)).msb then BitVec.allOnes 32 else 0#32)) := by
  simp only [runOps, cltd, run_movslq, run_bswap64, run_mov32, xget_set, ite_true, set_twice, revBytes_sign, get_low]
  rfl

/-- **`cqto` as the processor does it**, whatever comes after: `rdx` changes and nothing else. -/
theorem cqto_exact [Labels] (p : Nat → Std.Rco Int64) (s : XData) (next : XData → Effects) :
    runOps p cqto s next = next (s.setReg (.low .rdx .W64)
      (if (s.regs.get (.low .rax .W64)).msb then BitVec.allOnes 64 else 0#64)) := by
  simp only [runOps, cqto, run_movslq, run_bswap64, run_bswap32, run_mov64, xget_set, ite_true, set_twice, get_low]
  have e (y : BitVec 32) : (y.setWidth 64).setWidth 32 = y := by simp
  have m (x : BitVec 64) : (x.extractLsb' 32 32).msb = x.msb := by
    simp [BitVec.msb_eq_getLsbD_last]
  rw [e, revBytes_upper, revBytes_sign, m, show ((s.regs.get64 .rax).setWidth Width.W64.bits) = s.regs.get64 .rax from
    BitVec.setWidth_eq _]
  cases (s.regs.get64 .rax).msb <;> rfl

#print axioms cltd_exact
#print axioms cqto_exact

end X86Arm
