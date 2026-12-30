import X86Arm.Vec
import X86Arm.Translate

/-!
# The two kinds of floating-point arithmetic, number by number

What the code for an operation makes of the numbers of a vector is what x86-64 makes of them: the two differ in the NaNs
(`arith_eq`, `sqrt_eq`) and in the conversion to an integer (`toInt_eq`), and nowhere else.
-/

namespace X86Arm

variable {p : Prec}

/-! ## Vectors -/

theorem lane_ofLanes (p : Prec) (f : Nat → BitVec p.bits) {i : Nat} (hi : i < p.count) : lane p (ofLanes p f) i = f i := by
  cases p
  · have hi : i < 4 := hi
    have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
    rcases this with rfl | rfl | rfl | rfl <;>
      (apply BitVec.eq_of_getLsbD_eq; intro j hj
       have hj : j < 32 := hj
       simp only [lane, ofLanes, BitVec.getLsbD_extractLsb', BitVec.getLsbD_append])
    · simp [hj]
    · have : ¬ (32 + j < 32) := by omega
      simp [hj, this]
    · have h1 : ¬ (2 * Prec.s.bits + j < Prec.s.bits) := by show ¬ (2 * 32 + j < 32); omega
      have h2 : ¬ (2 * Prec.s.bits + j - Prec.s.bits < Prec.s.bits) := by show ¬ (2 * 32 + j - 32 < 32); omega
      have h3 : 2 * Prec.s.bits + j - Prec.s.bits - Prec.s.bits = j := by show 2 * 32 + j - 32 - 32 = j; omega
      simp [hj, h1, h2, h3]
    · have h1 : ¬ (3 * Prec.s.bits + j < Prec.s.bits) := by show ¬ (3 * 32 + j < 32); omega
      have h2 : ¬ (3 * Prec.s.bits + j - Prec.s.bits < Prec.s.bits) := by show ¬ (3 * 32 + j - 32 < 32); omega
      have h3 : ¬ (3 * Prec.s.bits + j - Prec.s.bits - Prec.s.bits < Prec.s.bits) := by
        show ¬ (3 * 32 + j - 32 - 32 < 32); omega
      have h4 : 3 * Prec.s.bits + j - Prec.s.bits - Prec.s.bits - Prec.s.bits = j := by
        show 3 * 32 + j - 32 - 32 - 32 = j; omega
      simp [hj, h1, h2, h3, h4]
  · have hi : i < 2 := hi
    have : i = 0 ∨ i = 1 := by omega
    rcases this with rfl | rfl <;>
      (apply BitVec.eq_of_getLsbD_eq; intro j hj
       have hj : j < 64 := hj
       simp only [lane, ofLanes, BitVec.getLsbD_extractLsb', BitVec.getLsbD_append])
    · simp [hj]
    · have : ¬ (64 + j < 64) := by omega
      simp [hj, this]

/-- Bit `i` of a vector is a bit of one of its numbers. -/
theorem lane_bit (p : Prec) (v : BitVec 128) (i j : Nat) (hj : j < p.bits) :
    (lane p v i).getLsbD j = v.getLsbD (i * p.bits + j) := by
  simp [lane, BitVec.getLsbD_extractLsb', hj]

theorem lane_ext (p : Prec) {v w : BitVec 128} (h : ∀ i, i < p.count → lane p v i = lane p w i) : v = w := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have hb : 0 < p.bits := by cases p <;> decide
  have h1 : j / p.bits < p.count := by
    cases p
    · show j / 32 < 4; omega
    · show j / 64 < 2; omega
  have h2 := congrArg (BitVec.getLsbD · (j % p.bits)) (h _ h1)
  simp only [lane_bit p _ _ _ (Nat.mod_lt _ hb)] at h2
  rwa [Nat.div_add_mod'] at h2

theorem ofLanes_congr {f g : Nat → BitVec p.bits} (h : ∀ i, i < p.count → f i = g i) : ofLanes p f = ofLanes p g :=
  lane_ext p fun i hi => by rw [lane_ofLanes p f hi, lane_ofLanes p g hi, h i hi]

theorem ofLanes_lane (v : BitVec 128) : ofLanes p (lane p v) = v := lane_ext p fun i hi => lane_ofLanes p _ hi

theorem lane_and (v w : BitVec 128) (i) : lane p (v &&& w) i = lane p v i &&& lane p w i := by
  apply BitVec.eq_of_getLsbD_eq; intro j hj; simp [lane_bit p _ _ _ hj]
theorem lane_or (v w : BitVec 128) (i) : lane p (v ||| w) i = lane p v i ||| lane p w i := by
  apply BitVec.eq_of_getLsbD_eq; intro j hj; simp [lane_bit p _ _ _ hj]
theorem lane_not (v : BitVec 128) {i} (hi : i < p.count) : lane p (~~~v) i = ~~~lane p v i := by
  apply BitVec.eq_of_getLsbD_eq; intro j hj
  have : i * p.bits + j < 128 := by
    cases p
    · have h1 : i < 4 := hi; have h2 : j < 32 := hj; show i * 32 + j < 128; omega
    · have h1 : i < 2 := hi; have h2 : j < 64 := hj; show i * 64 + j < 128; omega
  rw [lane_bit p _ _ _ hj, BitVec.getLsbD_not, BitVec.getLsbD_not, lane_bit p _ _ _ hj]
  simp only [hj, this]

theorem lane_merge {full : Bool} {d : BitVec 128} {f : Nat → BitVec p.bits} {i} (hi : i < p.count) :
    lane p (merge p full d f) i = if full || i = 0 then f i else lane p d i := lane_ofLanes p _ hi

theorem mask_not (b : Bool) : ~~~mask p b = mask p !b := by cases b <;> simp [mask]
theorem mask_and (a b : Bool) : mask p a &&& mask p b = mask p (a && b) := by cases a <;> cases b <;> simp [mask]
theorem mask_sel (b : Bool) (x y : BitVec p.bits) : (mask p b &&& x) ||| (~~~mask p b &&& y) = if b then x else y := by
  cases b <;> simp [mask]

/-! ## NaNs -/

theorem feq_self (x : BitVec p.bits) : feq x x = !isNaN x := by simp [feq]

theorem lowBit_mag (x : BitVec p.bits) : mag (x ||| p.quietBit) = mag x ||| p.quietBit.toNat := by
  cases p <;> simp only [mag, Prec.quietBit, BitVec.toNat_or]
  · exact Nat.or_mod_two_pow (a := x.toNat) (b := 0x400000) (n := 31)
  · exact Nat.or_mod_two_pow (a := x.toNat) (b := 0x8000000000000) (n := 63)

theorem isNaN_quiet {x : BitVec p.bits} (h : isNaN x = true) : isNaN (quiet x) = true := by
  simp only [isNaN, decide_eq_true_eq] at h ⊢
  rw [quiet, lowBit_mag]
  exact Nat.lt_of_lt_of_le h Nat.left_le_or

theorem quiet_quiet {x : BitVec p.bits} (h : isNaN x = true) (hs : isSNaN x = false) : quiet x = x := by
  simp only [isSNaN, h, Bool.true_and, beq_eq_false_iff_ne, ne_eq] at hs
  have key (k : Nat) (n : Nat) (hk : k < n) (x : BitVec n) (h : x &&& BitVec.twoPow n k ≠ 0) : x ||| BitVec.twoPow n k = x := by
    have hb : x.getLsbD k = true := by
      apply Classical.byContradiction
      intro hb
      apply h
      apply BitVec.eq_of_getLsbD_eq
      intro j hj
      simp only [BitVec.getLsbD_and, BitVec.getLsbD_twoPow]
      by_cases e : k = j
      · subst e; simp [hb]
      · simp [e]
    apply BitVec.eq_of_getLsbD_eq
    intro j hj
    simp only [BitVec.getLsbD_or, BitVec.getLsbD_twoPow]
    by_cases e : k = j
    · subst e; simp [hb]
    · simp [e]
  cases p
  · exact key 22 32 (by omega) x hs
  · exact key 51 64 (by omega) x hs

theorem isNaN_nanA (p : Prec) : isNaN p.nanA = true := by cases p <;> decide
theorem isNaN_nanX (p : Prec) : isNaN p.nanX = true := by cases p <;> decide
theorem nan_sign (p : Prec) : p.nanA ||| (BitVec.allOnes p.bits <<< (top p).val) = p.nanX := by cases p <;> decide

/-- `r` with the sign of a NaN that the operation made. -/
theorem sign_fix {ok : Bool} {r : BitVec p.bits} (h : ok = true → isNaN r = true → r = p.nanA) :
    r ||| (mask p (ok && isNaN r) <<< (top p).val) = if ok && isNaN r then p.nanX else r := by
  cases hk : ok && isNaN r
  · simp [mask]
  · simp only [Bool.and_eq_true] at hk
    rw [h hk.1 hk.2]
    simp only [mask, if_true]
    exact nan_sign p

theorem isNaN_orNaN {n v : BitVec p.bits} (hn : isNaN n = true) : isNaN (orNaN n v) = isNaN v := by
  unfold orNaN
  split
  · rename_i h; rw [hn, h]
  · rfl

/-- **The arithmetic**: with the first operand twice where it is a NaN, and the sign for a new NaN, AArch64 has the result
of x86-64. -/
theorem arith_eq (op : FBin) (a b : BitVec p.bits) :
    let b' := if isNaN a then a else b
    let r := op.arm a b'
    r ||| (mask p (!isNaN b' && isNaN r) <<< (top p).val) = op.x86 a b := by
  dsimp only
  cases ha : isNaN a with
  | true =>
    have h1 : op.arm a a = quiet a := by
      unfold FBin.arm
      cases hs : isSNaN a
      · simp [ha, quiet_quiet ha hs]
      · simp
    simp [ha, mask, FBin.x86, h1]
  | false =>
    have hs : isSNaN a = false := by simp [isSNaN, ha]
    simp only [Bool.false_eq_true, if_false]
    cases hb : isNaN b with
    | true =>
      have h1 : op.arm a b = quiet b := by
        unfold FBin.arm
        cases hs' : isSNaN b
        · simp [hs, ha, hb, quiet_quiet hb hs']
        · simp [hs]
      simp [mask, FBin.x86, ha, hb, h1]
    | false =>
      have hs' : isSNaN b = false := by simp [isSNaN, hb]
      have h1 : op.arm a b = orNaN p.nanA (op.val a b) := by simp [FBin.arm, hs, hs', ha, hb]
      have h2 : op.x86 a b = orNaN p.nanX (op.val a b) := by simp [FBin.x86, ha, hb]
      rw [h1, h2]
      refine (sign_fix (ok := !false) fun _ hn => ?_).trans ?_
      · rw [isNaN_orNaN (isNaN_nanA p)] at hn; simp [orNaN, hn]
      · rw [isNaN_orNaN (isNaN_nanA p)]
        cases hv : isNaN (op.val a b) <;> simp [orNaN, hv]

theorem sqrt_eq (a : BitVec p.bits) :
    sqrtArm a ||| (mask p (!isNaN a && isNaN (sqrtArm a)) <<< (top p).val) = sqrtX86 a := by
  cases ha : isNaN a with
  | true => simp [mask, sqrtArm, sqrtX86, ha]
  | false =>
    have h1 : sqrtArm a = orNaN p.nanA (sqrtVal a) := by simp [sqrtArm, ha]
    have h2 : sqrtX86 a = orNaN p.nanX (sqrtVal a) := by simp [sqrtX86, ha]
    rw [h1, h2]
    refine (sign_fix (ok := !false) fun _ hn => ?_).trans ?_
    · rw [isNaN_orNaN (isNaN_nanA p)] at hn; simp [orNaN, hn]
    · rw [isNaN_orNaN (isNaN_nanA p)]
      cases hv : isNaN (sqrtVal a) <;> simp [orNaN, hv]

/-! ## To an integer -/

theorem whole_nan (r : Rnd) (x : BitVec p.bits) (h : isNaN x = true) : Whole.of r x = .nan := by simp [Whole.of, h]

theorem shift_top {n : Nat} (hn : n = 32 ∨ n = 64) (u : Int) (h0 : 0 ≤ u) (h1 : u < 2 ^ n) :
    BitVec.ofInt n u >>> (n - 1) = if u < 2 ^ (n - 1) then 0#n else 1#n := by
  obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le h0
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_ushiftRight, BitVec.ofInt_natCast, BitVec.toNat_ofNat, Nat.shiftRight_eq_div_pow]
  rcases hn with rfl | rfl
  · split <;> simp <;> omega
  · split <;> simp <;> omega

/-- **The two saturated results together** are the one of x86-64. -/
theorem sat_eq {n : Nat} (hn : n = 32 ∨ n = 64) (x : Whole) (hx : x ≠ .nan) :
    x.arm n true + x.arm n false >>> (n - 1) = x.x86 n := by
  have key (s u : Int) (h0 : 0 ≤ u) (h1 : u < 2 ^ n) : BitVec.ofInt n s + BitVec.ofInt n u >>> (n - 1) =
      if u < 2 ^ (n - 1) then BitVec.ofInt n s else BitVec.ofInt n (s + 1) := by
    rw [shift_top hn u h0 h1]
    split
    · simp
    · rw [BitVec.ofInt_add]; rfl
  have hmin : BitVec.ofInt n (-2 ^ (n - 1)) = BitVec.intMin n := by rcases hn with rfl | rfl <;> decide
  have hmin' : BitVec.ofInt n (2 ^ (n - 1)) = BitVec.intMin n := by rcases hn with rfl | rfl <;> decide
  have hp : (2 : Int) ^ n = 2 * 2 ^ (n - 1) := by rcases hn with rfl | rfl <;> decide
  have hq : (0 : Int) < 2 ^ (n - 1) := by rcases hn with rfl | rfl <;> decide
  unfold Whole.arm Whole.x86
  cases x with
  | nan => exact absurd rfl hx
  | inf neg =>
    cases neg <;> simp only [if_true, Bool.false_eq_true, if_false]
    · rw [key _ _ (by omega) (by omega), if_neg (by omega), Int.sub_add_cancel, hmin']
    · rw [key _ _ (by omega) (by omega), if_pos (by omega), hmin]
  | int i =>
    simp only [if_true, Bool.false_eq_true, if_false]
    generalize (2 : Int) ^ (n - 1) = m at *
    rw [hp]
    by_cases h1 : i < -m
    · rw [if_pos h1, if_pos (by omega : i < 0), key _ _ (by omega) (by omega), if_pos (by omega), hmin, if_neg (by omega)]
    by_cases h2 : m - 1 < i
    · rw [if_neg h1, if_pos h2, if_neg (by omega : ¬ i < 0), if_neg (by omega : ¬ (-m ≤ i ∧ i < m))]
      split
      · rw [key _ _ (by omega) (by omega), if_neg (by omega), Int.sub_add_cancel, hmin']
      · rw [key _ _ (by omega) (by omega), if_neg (by omega), Int.sub_add_cancel, hmin']
    · rw [if_neg h1, if_neg h2, if_pos (by omega : -m ≤ i ∧ i < m)]
      by_cases h3 : i < 0
      · rw [if_pos h3, key _ _ (by omega) (by omega), if_pos (by omega)]
      · rw [if_neg h3, if_neg (by omega), key _ _ (by omega) (by omega), if_pos (by omega)]

/-- Lean's model has a NaN for the same bits as `isNaN`. -/
theorem unpack_nan (x : BitVec p.bits) (h : unpack x = .notANumber) : isNaN x = true := by
  have key (spec : Float.Model.Format) (y : BitVec spec.numBits) (h : Float.Model.UnpackedFloat.unpack spec y = .notANumber) :
      Float.Model.UnpackedFloat.unpackExponent y = -1#_ ∧ Float.Model.UnpackedFloat.unpackMantissa y ≠ 0#_ := by
    unfold Float.Model.UnpackedFloat.unpack at h
    dsimp only at h
    split at h
    · split at h
      · cases h
      · exact ⟨‹_›, ‹_›⟩
    · split at h
      · split at h <;> cases h
      · cases h
  cases p
  · obtain ⟨h1, h2⟩ := key .binary32 x h
    have h1 : x.toNat >>> 23 % 2 ^ 8 = 255 := congrArg BitVec.toNat h1
    have h2 : x.toNat >>> 0 % 2 ^ 23 ≠ 0 := fun e => h2 (BitVec.eq_of_toNat_eq e)
    rw [Nat.shiftRight_eq_div_pow] at h1 h2
    show decide (0x7f800000 < x.toNat % 2 ^ 31) = true
    rw [decide_eq_true_eq]
    omega
  · obtain ⟨h1, h2⟩ := key .binary64 x h
    have h1 : x.toNat >>> 52 % 2 ^ 11 = 2047 := congrArg BitVec.toNat h1
    have h2 : x.toNat >>> 0 % 2 ^ 52 ≠ 0 := fun e => h2 (BitVec.eq_of_toNat_eq e)
    rw [Nat.shiftRight_eq_div_pow] at h1 h2
    show decide (0x7ff0000000000000 < x.toNat % 2 ^ 63) = true
    rw [decide_eq_true_eq]
    omega

theorem whole_num (r : Rnd) (x : BitVec p.bits) (h : isNaN x = false) : Whole.of r x ≠ .nan := by
  unfold Whole.of
  rw [if_neg (by simp [h])]
  split
  · rename_i e; rw [unpack_nan x e] at h; cases h
  all_goals simp

/-- For a NaN both are 0. -/
theorem sat_nan (n : Nat) (signed : Bool) : Whole.arm n signed .nan = 0 := by simp [Whole.arm]

end X86Arm
