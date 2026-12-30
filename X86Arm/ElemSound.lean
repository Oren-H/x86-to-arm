import X86Arm.Elems
import X86Arm.FloatSound

/-!
# Vectors of integers, element by element

An element of a vector made of elements is that element (`elem_ofElems`), and what the pieces of code for x86-64's
instructions compute, as equations between vectors.
-/

namespace X86Arm

variable {e : ESize}

/-! ## Elements -/

theorem getLsbD_cat {w : Nat} (n : Nat) (f : Nat → BitVec w) (j : Nat) :
    (cat n f).getLsbD j = (decide (j < n * w) && (decide (j < 128) && (f (j / w)).getLsbD (j % w))) := by
  induction n with
  | zero => simp [cat]
  | succ n ih =>
    rw [cat, BitVec.getLsbD_or, ih, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_setWidth, Nat.succ_mul]
    by_cases h1 : j < n * w
    · simp [h1, show j < n * w + w by omega]
    · by_cases h2 : j < n * w + w
      · have h3 : j / w = n := by
          rw [Nat.div_eq_iff (by omega)]
          exact ⟨by omega, by omega⟩
        have h4 : j % w = j - n * w := by
          have := Nat.div_add_mod j w
          rw [h3, Nat.mul_comm] at this
          omega
        by_cases h5 : j < 128
        · simp [h1, h2, h3, h4, h5, show j - n * w < 128 by omega]
        · simp [h5]
      · simp only [h1, h2, decide_false, Bool.false_and, Bool.false_or]
        rw [BitVec.getLsbD_of_ge (f n) _ (by omega)]
        simp

theorem ESize.pos (e : ESize) : 0 < e.bits := by cases e <;> decide
theorem ESize.all (e : ESize) : e.count * e.bits = 128 := by cases e <;> rfl

theorem elem_bit (v : BitVec 128) (i j : Nat) (hj : j < e.bits) :
    (elem e v i).getLsbD j = v.getLsbD (i * e.bits + j) := by
  simp [elem, hj]

theorem index_lt {i j : Nat} (hi : i < e.count) (hj : j < e.bits) : i * e.bits + j < 128 := by
  have h := e.all
  have : (i + 1) * e.bits ≤ e.count * e.bits := Nat.mul_le_mul_right _ hi
  rw [Nat.succ_mul] at this
  omega

theorem ofElems_bit (f : Nat → BitVec e.bits) {j : Nat} (hj : j < 128) :
    (ofElems e f).getLsbD j = (f (j / e.bits)).getLsbD (j % e.bits) := by
  rw [ofElems, getLsbD_cat, e.all]; simp [hj]

theorem elem_ofElems (f : Nat → BitVec e.bits) {i : Nat} (hi : i < e.count) : elem e (ofElems e f) i = f i := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  rw [elem_bit _ _ _ hj, ofElems_bit _ (index_lt hi hj), Nat.mul_comm i, Nat.mul_add_div e.pos, Nat.mul_add_mod,
    Nat.div_eq_of_lt hj, Nat.mod_eq_of_lt hj, Nat.add_zero]

theorem elem_ext {v w : BitVec 128} (h : ∀ i, i < e.count → elem e v i = elem e w i) : v = w := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have h1 : j / e.bits < e.count := by rw [Nat.div_lt_iff_lt_mul e.pos, e.all]; exact hj
  have h2 := congrArg (BitVec.getLsbD · (j % e.bits)) (h _ h1)
  simp only [elem_bit _ _ _ (Nat.mod_lt _ e.pos)] at h2
  rwa [Nat.div_add_mod'] at h2

theorem ofElems_congr {f g : Nat → BitVec e.bits} (h : ∀ i, i < e.count → f i = g i) : ofElems e f = ofElems e g :=
  elem_ext fun i hi => by rw [elem_ofElems f hi, elem_ofElems g hi, h i hi]

theorem ofElems_elem (v : BitVec 128) : ofElems e (elem e v) = v := elem_ext fun _ hi => elem_ofElems _ hi

theorem lane_s (v : BitVec 128) (i : Nat) : lane .s v i = elem .s v i := rfl
theorem lane_d (v : BitVec 128) (i : Nat) : lane .d v i = elem .d v i := rfl

/-- The lower half of an element. -/
theorem elem_low (e : ESize) (h : e ≠ .b) (v : BitVec 128) (i : Nat) :
    elem e.half v (2 * i) = (elem e v i).setWidth e.half.bits := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have h1 : e.bits = 2 * e.half.bits := by cases e <;> first | rfl | exact absurd rfl h
  rw [elem_bit _ _ _ hj, BitVec.getLsbD_setWidth, elem_bit _ _ _ (by omega), h1, decide_eq_true hj, Bool.true_and]
  congr 1
  rw [Nat.mul_comm 2 i, Nat.mul_assoc]

/-- The upper half. -/
theorem elem_high (e : ESize) (h : e ≠ .b) (v : BitVec 128) (i : Nat) :
    elem e.half v (2 * i + 1) = (elem e v i).extractLsb' e.half.bits e.half.bits := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have h1 : e.bits = 2 * e.half.bits := by cases e <;> first | rfl | exact absurd rfl h
  rw [elem_bit _ _ _ hj, BitVec.getLsbD_extractLsb', elem_bit _ _ _ (by omega), h1, decide_eq_true hj, Bool.true_and]
  congr 1
  rw [Nat.add_mul, Nat.mul_comm 2 i, Nat.mul_assoc]
  omega

/-- The lowest element of the lowest 64 bits. -/
theorem elem_first (v : BitVec 128) : elem e v 0 = (elem .d v 0).setWidth e.bits := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have : j < 64 := by cases e <;> simp only [ESize.bits] at hj <;> omega
  rw [elem_bit _ _ _ hj, BitVec.getLsbD_setWidth, elem_bit _ _ _ this, decide_eq_true hj]
  simp

theorem elem_zero (e : ESize) (i : Nat) : elem e 0 i = 0 := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  rw [elem_bit _ _ _ hj]; simp

theorem zeros_eq : ((0#64).setWidth 64).setWidth 128 = 0#128 := by decide

/-! ## Shifts -/

theorem shift_zero {n : Nat} (hn : 0 < n) (a : BitVec n) (op : Shift) : op.eval a 0 = a := by
  cases op <;> simp [Shift.eval, hn]

/-- Counts from the width on do the same. -/
theorem shift_large {n : Nat} (a : BitVec n) (op : Shift) {k m : Nat} (hk : n ≤ k) (hm : n ≤ m) :
    op.eval a k = op.eval a m := by
  cases op <;> simp [Shift.eval, Nat.not_lt.mpr hk, Nat.not_lt.mpr hm, Nat.min_eq_right hk, Nat.min_eq_right hm]

theorem left_large (e : ESize) (x : BitVec 128) {k : Nat} (hk : ¬ k < e.bits) :
    (ofElems e fun i => Shift.eval (elem e x i) k .left) = 0 :=
  elem_ext fun i hi => by rw [elem_ofElems _ hi, elem_zero]; exact if_neg hk

/-- The count of `sshl` and `ushl` for one of x86-64: 127 stands for all from there on. -/
theorem count_eq (c : BitVec 64) :
    ((satU 64 (c.toNat * 2 ^ 57 : Nat)) >>> 57 : BitVec 64) = BitVec.ofNat 64 (min c.toNat 127) := by
  have := c.isLt
  unfold satU
  apply BitVec.eq_of_toNat_eq
  rw [if_neg (by omega), BitVec.toNat_ushiftRight, BitVec.toNat_ofNat, Nat.shiftRight_eq_div_pow, BitVec.toNat_ofInt]
  split <;> omega

theorem count_byte (e : ESize) (m : Nat) (hm : m ≤ 127) :
    (((BitVec.ofNat 64 m).setWidth e.bits).setWidth 8).toInt = m ∧
      ((-(BitVec.ofNat 64 m).setWidth e.bits).setWidth 8).toInt = -m := by
  have h : ∀ m : Fin 128, (((BitVec.ofNat 64 m.val).setWidth e.bits).setWidth 8).toInt = m.val ∧
      ((-(BitVec.ofNat 64 m.val).setWidth e.bits).setWidth 8).toInt = -m.val := by cases e <;> decide
  exact h ⟨m, by omega⟩

theorem shift_min (e : ESize) (op : Shift) (a : BitVec e.bits) (c : Nat) : op.eval a (min c 127) = op.eval a c := by
  by_cases h : c ≤ 127
  · rw [Nat.min_eq_left h]
  · have : e.bits ≤ 127 := by cases e <;> decide
    exact shift_large a op (by omega) (by omega)

/-! ## Pieces of code -/

theorem mulHigh_eq (signed : Bool) (x y : BitVec 128) :
    VBin.eval (VBin.eval x y (.mull signed false .h)) (VBin.eval x y (.mull signed true .h)) (.uzp true .h) =
      XInt.eval x y (.mulHigh signed) := by
  refine elem_ext (e := .h) fun i hi => ?_
  have hi : i < 8 := hi
  simp only [VBin.eval, XInt.eval, everySecond, if_true]
  rw [elem_ofElems _ hi, elem_ofElems _ hi]
  split
  · rename_i h
    have h : i < 4 := h
    rw [elem_high .s (by decide), elem_ofElems (e := .s) _ h]; rfl
  · rename_i h
    have h : ¬ i < 4 := h
    rw [elem_high .s (by decide), elem_ofElems (e := .s) _ (show i - 8 / 2 < 4 by omega)]
    simp only [if_true, show i - 8 / 2 + ESize.s.count = i from by show i - 4 + 4 = i; omega]

theorem mulEven_eq (x y : BitVec 128) :
    VBin.eval (VBin.eval x x (.uzp false .s)) (VBin.eval y y (.uzp false .s)) (.mull false false .s) = XInt.eval x y .mulEven := by
  refine elem_ext (e := .d) fun i hi => ?_
  have hi : i < 2 := hi
  simp only [VBin.eval, XInt.eval, Bool.false_eq_true, if_false]
  rw [elem_ofElems (e := .d) _ hi, elem_ofElems (e := .d) _ hi, elem_ofElems (e := .s) _ (show i < 4 by omega),
    elem_ofElems (e := .s) _ (show i < 4 by omega), everySecond, everySecond]
  simp only [show i < ESize.s.count / 2 from hi, if_true]
  rfl

theorem mulAdd_eq (x y : BitVec 128) :
    VBin.eval (VBin.eval x y (.mull true false .h)) (VBin.eval x y (.mull true true .h)) (.addp .s) = XInt.eval x y .mulAdd := by
  refine elem_ext (e := .s) fun i hi => ?_
  have hi : i < 4 := hi
  simp only [VBin.eval, XInt.eval, everySecond, Bool.false_eq_true, if_false, if_true]
  rw [elem_ofElems (e := .s) _ hi, elem_ofElems (e := .s) _ hi]
  split
  · rename_i h
    have h : i < 2 := h
    rw [elem_ofElems (e := .s) _ (show 2 * i + 0 < 4 by omega), elem_ofElems (e := .s) _ (show 2 * i + 1 < 4 by omega)]; rfl
  · rename_i h
    have h : ¬ i < 2 := h
    rw [elem_ofElems (e := .s) _ (show 2 * (i - 4 / 2) + 0 < 4 by omega),
      elem_ofElems (e := .s) _ (show 2 * (i - 4 / 2) + 1 < 4 by omega)]
    simp only [show 2 * (i - 4 / 2) + 0 + ESize.s.count = 2 * i from by show 2 * (i - 2) + 0 + 4 = _; omega,
      show 2 * (i - 4 / 2) + 1 + ESize.s.count = 2 * i + 1 from by show 2 * (i - 2) + 1 + 4 = _; omega]

theorem sad_eq (x y a b c : BitVec 128) :
    VUn.eval c (VUn.eval b (VUn.eval a (VBin.eval x y (.uabd .b)) (.uaddlp .b)) (.uaddlp .h)) (.uaddlp .s) = XInt.eval x y .sad := by
  refine elem_ext (e := .d) fun i hi => ?_
  have hi : i < 2 := hi
  simp only [VBin.eval, VUn.eval, XInt.eval, each]
  rw [elem_ofElems (e := .d) _ hi, elem_ofElems (e := .d) _ hi]
  have s (v : BitVec 128) (k : Nat) (hk : k < 4) : elem .s (ofElems .s fun i =>
      (elem .h (ofElems .h fun i => (elem .b v (2 * i)).setWidth 16 + (elem .b v (2 * i + 1)).setWidth 16) (2 * i)).setWidth 32 +
      (elem .h (ofElems .h fun i => (elem .b v (2 * i)).setWidth 16 + (elem .b v (2 * i + 1)).setWidth 16) (2 * i + 1)).setWidth 32) k =
      BitVec.ofNat 32 ((elem .b v (4 * k)).toNat + (elem .b v (4 * k + 1)).toNat + (elem .b v (4 * k + 2)).toNat + (elem .b v (4 * k + 3)).toNat) := by
    rw [elem_ofElems (e := .s) _ hk, elem_ofElems (e := .h) _ (show 2 * k < 8 by omega), elem_ofElems (e := .h) _ (show 2 * k + 1 < 8 by omega),
      show 2 * (2 * k) = 4 * k by omega, show 2 * (2 * k + 1) = 4 * k + 2 by omega]
    generalize elem .b v (4 * k) = a, elem .b v (4 * k + 1) = b, elem .b v (4 * k + 2) = c, elem .b v (4 * k + 2 + 1) = d
    have := a.isLt; have := b.isLt; have := c.isLt; have := d.isLt
    simp only [ESize.bits] at *
    apply BitVec.eq_of_toNat_eq
    simp only [BitVec.toNat_add, BitVec.toNat_setWidth, BitVec.toNat_ofNat]
    omega
  refine Eq.trans (congr (congrArg (· + ·) (congrArg (BitVec.setWidth 64) (s _ (2 * i) (by omega))))
    (congrArg (BitVec.setWidth 64) (s _ (2 * i + 1) (by omega)))) ?_
  have b (j : Nat) (hj : j < 16) := elem_ofElems (e := .b) (fun i => absDiff (elem .b x i) (elem .b y i)) hj
  rw [b _ (by omega), b _ (by omega), b _ (by omega), b _ (by omega), b _ (by omega), b _ (by omega), b _ (by omega), b _ (by omega)]
  simp only [show 4 * (2 * i) = 8 * i by omega, show 4 * (2 * i + 1) = 8 * i + 4 by omega, Nat.add_assoc, Nat.reduceAdd]
  simp only [List.range, List.range.loop, List.map, List.sum_cons, List.sum_nil, Nat.add_zero]
  generalize absDiff (elem .b x (8 * i)) _ = a0, absDiff (elem .b x (8 * i + 1)) _ = a1, absDiff (elem .b x (8 * i + 2)) _ = a2,
    absDiff (elem .b x (8 * i + 3)) _ = a3, absDiff (elem .b x (8 * i + 4)) _ = a4, absDiff (elem .b x (8 * i + 5)) _ = a5,
    absDiff (elem .b x (8 * i + 6)) _ = a6, absDiff (elem .b x (8 * i + 7)) _ = a7
  have := a0.isLt; have := a1.isLt; have := a2.isLt; have := a3.isLt; have := a4.isLt; have := a5.isLt; have := a6.isLt; have := a7.isLt
  simp only [ESize.bits] at *
  apply BitVec.eq_of_toNat_eq
  simp only [BitVec.toNat_add, BitVec.toNat_setWidth, BitVec.toNat_ofNat]
  omega

theorem pack_eq (signed : Bool) (e : ESize) (he : e = .h ∨ e = .s) (x y v : BitVec 128) :
    VUn.eval (VUn.eval v x (.xtn signed false e)) y (.xtn signed true e) = XInt.eval x y (.pack signed e) := by
  have hc : e.count < e.half.count := by rcases he with rfl | rfl <;> decide
  simp only [VUn.eval, XInt.eval, if_true, Bool.false_eq_true, if_false]
  refine ofElems_congr fun i hi => ?_
  split
  · rename_i h
    rw [elem_ofElems _ hi, if_pos h]
  · rfl

/-- What `countCode` leaves in its register, which held `v`. -/
def countOf (e : ESize) (y v : BitVec 128) : BitVec 128 :=
  let a := VUn.eval v y (.uqshl .d 57)
  let b := VUn.eval a a (.shift .right .d 57)
  VUn.eval b b (.dup e)

theorem count_elem (e : ESize) (y v : BitVec 128) {i : Nat} (hi : i < e.count) :
    elem e (countOf e y v) i = (BitVec.ofNat 64 (min (elem .d y 0).toNat 127)).setWidth e.bits := by
  simp only [countOf, VUn.eval]
  rw [elem_ofElems _ hi, elem_first, elem_ofElems (e := .d) _ (by decide), elem_ofElems (e := .d) _ (by decide)]
  refine congrArg _ ?_
  rw [← count_eq]; rfl

theorem shiftBy_eq (op : Shift) (e : ESize) (x y v : BitVec 128) :
    VBin.eval x (if op = .left then countOf e y v else VUn.eval (countOf e y v) (countOf e y v) (.neg e)) (.shift (op = .sright) e) =
      XInt.eval x y (.shift op e) := by
  have hc : ∀ i, i < e.count → elem e (countOf e y v) i = _ := fun i hi => count_elem e y v hi
  generalize countOf e y v = c at hc ⊢
  have hm : min (elem .d y 0).toNat 127 ≤ 127 := Nat.min_le_right _ _
  simp only [VBin.eval, XInt.eval]
  refine ofElems_congr fun i hi => ?_
  rw [← shift_min e op]
  obtain ⟨h1, h2⟩ := count_byte e _ hm
  generalize min (elem .d y 0).toNat 127 = m at *
  have neg (op : Shift) : (if (0 : Int) ≤ -(m : Int) then Shift.eval (elem e x i) (-(m : Int)).toNat .left
      else Shift.eval (elem e x i) (- -(m : Int)).toNat op) = op.eval (elem e x i) m := by
    split
    · have : m = 0 := by omega
      subst this
      exact (shift_zero e.pos _ .left).trans (shift_zero e.pos _ op).symm
    · rw [Int.neg_neg]; rfl
  cases op with
  | left => simp only [if_true]; rw [hc i hi, h1, if_pos (by omega)]; rfl
  | right =>
    simp only [reduceCtorEq, if_false, VUn.eval, decide_false, Bool.false_eq_true]
    rw [elem_ofElems _ hi, hc i hi, h2]; exact neg .right
  | sright =>
    simp only [reduceCtorEq, if_false, VUn.eval, decide_true, if_true]
    rw [elem_ofElems _ hi, hc i hi, h2]; exact neg .sright

theorem elem_setElem (v : BitVec 128) (i : Nat) (x : BitVec e.bits) {k : Nat} (hk : k < e.count) :
    elem e (setElem e v i x) k = if k = i then x else elem e v k := elem_ofElems _ hk

end X86Arm
