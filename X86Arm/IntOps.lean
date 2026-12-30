import X86Arm.FloatOps
import X86Arm.ElemSound

/-!
# The instructions on vectors of integers

`int_run`: what the code for each of them leaves in the vector registers. `trFp_sim`: the code that `trFp` gives does what
the instruction does, for all instructions on vector registers.
-/

namespace X86Arm

open Kraken (Labels label! Effects)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth)
open Kraken.X64 (Reg64 Width AddrExpr RegOrMem)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop} {p : Prec}

/-! ## Conversions -/

theorem ofInts_d (x y a b : BitVec 128) :
    VUn.eval b (VUn.eval a y .sxtl) (.scvtf .d) = XInt.eval x y (.ofInts .d) := by
  simp only [VUn.eval, XInt.eval]
  refine ofLanes_congr fun i hi => ?_
  rw [lane_d, elem_ofElems (e := .d) _ hi, BitVec.toInt_signExtend_of_le (by decide)]

theorem toInts_s (r : Rnd) (x y a b c : BitVec 128) :
    let n := ofLanes .s fun i => lane .s (~~~(ofLanes .s fun i => mask .s (Cmp.eval (lane .s y i) (lane .s y i) .eq))) i <<< 31
    let u := VUn.eval b (VUn.eval a y (.toInt .s r false)) (.shift .right .s 31)
    VBin.eval (VBin.eval (VUn.eval c y (.toInt .s r true)) u (.each .add .s)) n (.each .add .s) = XInt.eval x y (.toInts .s r) := by
  refine elem_ext (e := .s) fun i hi => ?_
  have hp : i < Prec.s.count := hi
  simp only [VBin.eval, VUn.eval, XInt.eval, each, IBin.eval]
  rw [elem_ofElems _ hi, elem_ofElems _ hi, elem_ofElems _ hi, elem_ofElems _ hi, ← lane_s, ← lane_s, ← lane_s,
    lane_ofLanes .s _ hp, lane_ofLanes .s _ hp, lane_ofLanes .s _ hp, lane_not _ hp, lane_ofLanes .s _ hp, if_pos hp, mask_not]
  simp only [Cmp.eval, feq_self, Bool.not_not]
  rw [← toInt_eq r .W32 (lane .s y i), sw_sw (by decide)]
  rfl

/-- A number of 64 bits is one of 32 if a shift there and back does not change it. -/
theorem fits_iff (s : BitVec 64) : ((s <<< 32).sshiftRight 32 = s) ↔ (-2 ^ 31 ≤ s.toInt ∧ s.toInt < 2 ^ 31) := by
  rw [← BitVec.toInt_inj, BitVec.toInt_sshiftRight, Int.shiftRight_eq_div_pow, BitVec.toInt_shiftLeft, Nat.shiftLeft_eq]
  have := s.isLt
  rw [BitVec.toInt_eq_toNat_cond, Int.bmod_def]
  split <;> split <;> omega

theorem fit_eq (w : Whole) (hw : w ≠ .nan) :
    (if (w.arm 64 true <<< 32).sshiftRight 32 = w.arm 64 true then (w.arm 64 true).setWidth 32 else BitVec.intMin 32) = w.x86 32 := by
  have key (i j : Int) (h1 : -2 ^ 63 ≤ i) (h2 : i < 2 ^ 63) (h : (-2 ^ 31 ≤ i ∧ i < 2 ^ 31) ∨ (-2 ^ 31 ≤ j ∧ j < 2 ^ 31) → i = j) :
      (if ((BitVec.ofInt 64 i) <<< 32).sshiftRight 32 = BitVec.ofInt 64 i then (BitVec.ofInt 64 i).setWidth 32 else BitVec.intMin 32) =
        if -2 ^ 31 ≤ j ∧ j < 2 ^ 31 then BitVec.ofInt 32 j else BitVec.intMin 32 := by
    have e : (BitVec.ofInt 64 i).toInt = i := by rw [BitVec.toInt_ofInt, Int.bmod_def]; split <;> omega
    by_cases hi : -2 ^ 31 ≤ i ∧ i < 2 ^ 31
    · rw [if_pos ((fits_iff _).mpr (by rw [e]; exact hi)), ← h (.inl hi), if_pos hi]
      apply BitVec.eq_of_toNat_eq
      rw [BitVec.toNat_setWidth, BitVec.toNat_ofInt, BitVec.toNat_ofInt]
      omega
    · rw [if_neg fun h' => hi (by rw [← e]; exact (fits_iff _).mp h'), if_neg fun h' => hi (by rw [h (.inr h')]; exact h')]
  cases w with
  | nan => exact absurd rfl hw
  | inf neg => cases neg <;> decide
  | int i =>
    refine key _ i ?_ ?_ ?_
    all_goals
      simp only [if_true]
      split
      · omega
      · split <;> omega

/-- One of the two numbers. -/
theorem fit_number (r : Rnd) (x : BitVec 64) :
    let s := (Whole.of (p := .d) r x).arm 64 true
    let ok := mask .d (decide ((s <<< 32).sshiftRight 32 = s) && !isNaN (p := .d) x)
    ((s &&& ok) ||| (~~~ok <<< 31)).setWidth 32 = (Whole.of (p := .d) r x).x86 32 := by
  intro s ok
  cases hn : isNaN (p := .d) x with
  | true =>
    have : ok = 0#64 := by simp [ok, hn, mask]
    rw [this, whole_nan (p := .d) r x hn]
    simp only [BitVec.and_zero, BitVec.zero_or]; decide
  | false =>
    rw [← fit_eq _ (whole_num (p := .d) r x hn)]
    show _ = if (s <<< 32).sshiftRight 32 = s then s.setWidth 32 else BitVec.intMin 32
    by_cases hz : (s <<< 32).sshiftRight 32 = s
    · have : ok = BitVec.allOnes 64 := by simp only [ok, hn, hz, mask]; rfl
      rw [this, if_pos hz, BitVec.and_allOnes]; simp
    · have : ok = 0#64 := by simp only [ok, hz, mask]; rfl
      rw [this, if_neg hz]
      simp only [BitVec.and_zero, BitVec.zero_or]; decide

theorem round_trip (z : BitVec 64) :
    IBin.eval (Shift.eval (Shift.eval z 32 .left) 32 .sright) z .eq = mask .d (decide ((z <<< 32).sshiftRight 32 = z)) := by
  simp only [IBin.eval, Shift.eval, mask, show 32 < 64 by decide, if_true, Nat.min_eq_left (show 32 ≤ 64 by decide), decide_eq_true_eq]

theorem toInts_d (r : Rnd) (x y a b c e : BitVec 128) :
    let s := VUn.eval a y (.toInt .d r true)
    let ok := VBin.eval (VUn.eval c (VUn.eval b s (.shift .left .d 32)) (.shift .sright .d 32)) s (.each .eq .d) &&&
      ofLanes .d fun i => mask .d (Cmp.eval (lane .d y i) (lane .d y i) .eq)
    VBin.eval ((s &&& ok) ||| VUn.eval e (~~~ok) (.shift .left .d 31)) 0#128 (.uzp false .s) = XInt.eval x y (.toInts .d r) := by
  intro s ok
  have es (i : Nat) (h : i < 2) : lane .d s i = (Whole.of r (lane .d y i)).arm 64 true := by
    simp only [s, VUn.eval]
    exact lane_ofLanes .d _ h
  have eo (i : Nat) (h : i < 2) : lane .d ok i =
      mask .d (decide (((lane .d s i) <<< 32).sshiftRight 32 = lane .d s i) && !isNaN (lane .d y i)) := by
    have h' : i < ESize.d.count := h
    simp only [ok]
    rw [lane_and, lane_ofLanes .d _ h, Cmp.eval, feq_self, ← mask_and]
    refine congrArg (· &&& _) ?_
    simp only [lane_d, VBin.eval, VUn.eval, each]
    rw [elem_ofElems _ h', elem_ofElems _ h', elem_ofElems _ h']
    exact round_trip _
  generalize ok = ok at eo ⊢
  generalize s = s at es eo ⊢
  refine elem_ext (e := .s) fun i hi => ?_
  have hi : i < 4 := hi
  simp only [VBin.eval, XInt.eval, everySecond, Bool.false_eq_true, if_false]
  rw [elem_ofElems (e := .s) _ hi, elem_ofElems (e := .s) _ hi]
  by_cases h : i < 2
  · simp only [show i < ESize.s.count / 2 from h, show i < Prec.d.count from h, if_true, Nat.add_zero]
    refine (elem_low .d (by decide) _ i).trans ?_
    have en : lane .d (VUn.eval e (~~~ok) (.shift .left .d 31)) i = ~~~lane .d ok i <<< 31 := by
      simp only [VUn.eval, lane_d]
      rw [elem_ofElems (e := .d) _ h, ← lane_d, lane_not _ h]; rfl
    rw [← lane_d, lane_or, lane_and, en, eo i h, es i h]
    exact fit_number r _
  · simp only [show ¬ i < ESize.s.count / 2 from h, show ¬ i < Prec.d.count from h, if_false]
    exact elem_zero ..

/-! ## Shuffles and shifts of the whole register -/

theorem shufWords_eq (hi : Bool) (a b c d : Fin 4) (x y : BitVec 128) :
    let k := if hi then 4 else 0
    let v1 := setElem .h y k (elem .h y (k + a))
    let v2 := setElem .h v1 (k + 1) (elem .h y (k + b))
    let v3 := setElem .h v2 (k + 2) (elem .h y (k + c))
    setElem .h v3 (k + 3) (elem .h y (k + d)) = XInt.eval x y (.shufWords hi a b c d) := by
  intro k v1 v2 v3
  refine elem_ext (e := .h) fun i h => ?_
  simp only [XInt.eval, v3, v2, v1]
  rw [elem_setElem _ _ _ h, elem_setElem _ _ _ h, elem_setElem _ _ _ h, elem_setElem _ _ _ h, elem_ofElems _ h]
  change _ = if i = k then elem .h y (k + a) else if i = k + 1 then elem .h y (k + b)
      else if i = k + 2 then elem .h y (k + c) else if i = k + 3 then elem .h y (k + d) else elem .h y i
  clear v3 v2 v1
  generalize k = k
  by_cases h0 : i = k
  · simp [h0]
  by_cases h1 : i = k + 1
  · simp [h1]
  by_cases h2 : i = k + 2
  · simp [h2]
  simp only [h0, h1, h2, if_false]

theorem bytes_left (x : BitVec 128) (n : Nat) (h : n < 16) (h0 : n ≠ 0) :
    ((x ++ 0#128) >>> (8 * (16 - n))).setWidth 128 = Shift.eval x (8 * n) .left := by
  rw [Shift.eval, if_pos (by omega)]
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  rw [BitVec.getLsbD_setWidth, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_append, BitVec.getLsbD_shiftLeft]
  by_cases hc : j < 8 * n
  · simp [hc, hj, show 8 * (16 - n) + j < 128 by omega]
  · simp [hc, hj, show ¬ 8 * (16 - n) + j < 128 by omega, show 8 * (16 - n) + j - 128 = j - 8 * n by omega]

theorem bytes_right (x : BitVec 128) (n : Nat) (h : n < 16) :
    ((0#128 ++ x) >>> (8 * n)).setWidth 128 = Shift.eval x (8 * n) .right := by
  rw [Shift.eval, if_pos (by omega)]
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  rw [BitVec.getLsbD_setWidth, BitVec.getLsbD_ushiftRight, BitVec.getLsbD_append, BitVec.getLsbD_ushiftRight]
  by_cases hc : 8 * n + j < 128
  · simp [hc, hj]
  · simp [hc, hj, BitVec.getLsbD_of_ge x (8 * n + j) (by omega)]

/-! ## The code -/

-- without the option the kernel unfolds the vectors, and does not come to an end
theorem count_run (e : ESize) (y : VReg) (t : VState) :
    VKeep [V1] t (vrun (countCode e y) t) ∧ (vrun (countCode e y) t).v V1 = countOf e (t.v y) (t.v V1) := by
  refine ⟨vkeep _ (by simp [countCode, V.dst]) t, ?_⟩
  simp -implicitDefEqProofs only [countCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, countOf]

theorem shift_run (op : Shift) (e : ESize) (d y : VReg) (hd : Src d) (t : VState) :
    (vrun (intCode d y (.shift op e)) t).v d = XInt.eval (t.v d) (t.v y) (.shift op e) := by
  obtain ⟨k, h⟩ := count_run e y t
  have hv := k.v d (by simp [hd.ne1])
  have w1 (t : VState) (v) : (t.write (.vec V1 v)).v d = t.v d := write_other _ _ hd.ne1
  rw [← shiftBy_eq op e _ _ (t.v V1), ← h, ← hv]
  cases op <;> rw [intCode, vrun_append] <;> generalize vrun (countCode e y) t = u
  · simp -implicitDefEqProofs only [vrun_cons, vrun_nil, V.exec, V.res, write_same, if_true]; rfl
  · simp -implicitDefEqProofs only [vrun_cons, vrun_nil, V.exec, V.res, write_same, w1, reduceCtorEq, if_false]; rfl
  · simp -implicitDefEqProofs only [vrun_cons, vrun_nil, V.exec, V.res, write_same, w1, reduceCtorEq, if_false]; rfl

theorem int_run (op : XInt) (d y : VReg) (hd : Src d) (hy : Src y) (ok : op.ok = true) (t : VState) :
    VKeep [d, V1, V2, V3] t (vrun (intCode d y op) t) ∧ (vrun (intCode d y op) t).v d = op.eval (t.v d) (t.v y) := by
  have w1 (t : VState) (v) : (t.write (.vec V1 v)).v d = t.v d := write_other _ _ hd.ne1
  have w2 (t : VState) (v) : (t.write (.vec V2 v)).v d = t.v d := write_other _ _ hd.ne2
  have w3 (t : VState) (v) : (t.write (.vec V3 v)).v d = t.v d := write_other _ _ hd.ne3
  have y1 (t : VState) (v) : (t.write (.vec V1 v)).v y = t.v y := write_other _ _ hy.ne1
  have y2 (t : VState) (v) : (t.write (.vec V2 v)).v y = t.v y := write_other _ _ hy.ne2
  have y3 (t : VState) (v) : (t.write (.vec V3 v)).v y = t.v y := write_other _ _ hy.ne3
  have v12 (t : VState) (v) : (t.write (.vec V2 v)).v V1 = t.v V1 := write_other _ _ ne12
  have v13 (t : VState) (v) : (t.write (.vec V3 v)).v V1 = t.v V1 := write_other _ _ ne13
  have v23 (t : VState) (v) : (t.write (.vec V3 v)).v V2 = t.v V2 := write_other _ _ ne23
  have v21 (t : VState) (v) : (t.write (.vec V1 v)).v V2 = t.v V2 := write_other _ _ ne12.symm
  have z (t : VState) : ((t.a.get .XZR).setWidth Prec.d.bits).setWidth 128 = 0#128 := zeros_eq
  refine ⟨vkeep _ ?_ t, ?_⟩
  · cases op with
    | shift op e => cases op <;> simp [intCode, countCode, V.dst]
    | ofInts p => cases p <;> simp [intCode, V.dst]
    | toInts p r => cases p <;> simp [intCode, fitCode, V.dst]
    | _ => simp [intCode, V.dst]
  · cases op with
    | shift op e =>
      exact shift_run op e d y hd t
    | ofInts p =>
      cases p <;> simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same]
      · rfl
      · exact ofInts_d (t.v d) _ _ _
    | toInts p r =>
      cases p <;> simp -implicitDefEqProofs only [intCode, fitCode, List.cons_append, List.nil_append, vrun_cons, vrun_nil, V.exec, V.res, write_same, w1, w2, w3, y1, y2, y3,
        v12, v13, v23, v21, z, Logic.eval]
      · exact toInts_s r _ _ _ _ _
      · exact toInts_d r _ _ _ _ _ _
    | pack signed e =>
      have he : e = .h ∨ e = .s := by simpa [XInt.ok] using ok
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, y1]
      exact pack_eq signed e he _ _ _
    | shufWords hi a b c e =>
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, y1, VUn.eval]
      have h := shufWords_eq hi a b c e (t.v d) (t.v y)
      cases hi <;> simp only [Bool.false_eq_true, if_false, if_true, Nat.zero_add] at h ⊢ <;> exact h
    | bin | unpack | convert => simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same]; rfl
    | mulHigh signed =>
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, w1, y1, v12]
      exact mulHigh_eq signed _ _
    | mulEven =>
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, y1, v12]
      exact mulEven_eq _ _
    | mulAdd =>
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, w1, y1, v12]
      exact mulAdd_eq _ _
    | sad =>
      simp -implicitDefEqProofs only [intCode, vrun_cons, vrun_nil, V.exec, V.res, write_same]
      exact sad_eq (t.v d) (t.v y) _ _ _

theorem vint_sim {f live : Live} {op d o} {c} (h : trFp lab f live (.vint op d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.vint op d o) s) : FSim A lab Rd Wr live (.vint op d o) c s b := by
  unfold trFp at h
  dsimp only at h
  split at h
  · cases h
  rename_i ok
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  refine vec_sim (res := fun s y => op.eval (xmm s d) y) (fun _ _ _ => rfl) h1 hl _ ?_ hr hx fun hy t ht => ?_
  · cases op with
    | shift op e => cases op <;> simp [Writes, intCode, countCode, V.dst]
    | ofInts p => cases p <;> simp [Writes, intCode, V.dst]
    | toInts p r => cases p <;> simp [Writes, intCode, fitCode, V.dst]
    | _ => simp [Writes, intCode, V.dst]
  · rw [← ht]
    exact int_run op (.x d) y (.x d) hy (by simpa using ok) t

/-! ## Shifts by a number in the instruction -/

theorem vshift_run (op : XShift) (d : VReg) (hd : Src d) (t : VState) :
    VKeep [d, V1] t (vrun (vshiftCode d op) t) ∧ (vrun (vshiftCode d op) t).v d = op.eval (t.v d) := by
  have w1 (t : VState) (v) : (t.write (.vec V1 v)).v d = t.v d := write_other _ _ hd.ne1
  have z : ((t.a.get .XZR).setWidth Prec.d.bits).setWidth 128 = 0#128 := zeros_eq
  cases op with
  | elems op e n =>
    have right (hop : op ≠ .left) : let c := if n = 0 then [V.mov d d] else [.one (.shift op e (min n.toNat e.bits)) d d]
        VKeep [d, V1] t (vrun c t) ∧ (vrun c t).v d = XShift.eval (t.v d) (.elems op e n) := by
      dsimp only
      split
      · rename_i h
        refine ⟨VKeep.write _ (by simp), (write_same ..).trans ?_⟩
        subst h
        exact ((ofElems_congr fun i _ => shift_zero e.pos _ op).trans (ofElems_elem _)).symm
      · refine ⟨VKeep.write _ (by simp), (write_same ..).trans (ofElems_congr fun i _ => ?_)⟩
        by_cases h : n.toNat ≤ e.bits
        · rw [Nat.min_eq_left h]
        · exact shift_large _ op (by omega) (by omega)
    cases op with
    | left =>
      simp only [vshiftCode]
      split
      · exact ⟨VKeep.write _ (by simp), write_same ..⟩
      · rename_i h
        exact ⟨VKeep.write _ (by simp), (write_same ..).trans (z.trans (left_large e _ h).symm)⟩
    | right => exact right (by simp)
    | sright => exact right (by simp)
  | bytes left n =>
    simp only [vshiftCode]
    split
    · rename_i h
      split
      · rename_i h0
        refine ⟨VKeep.write _ (by simp), (write_same ..).trans ?_⟩
        rw [XShift.eval, h0]
        exact (shift_zero (by decide) _ _).symm
      · rename_i h0
        cases left
        · refine ⟨(VKeep.write _ (by simp)).trans (VKeep.write _ (by simp)), (write_same ..).trans ?_⟩
          simp only [V.exec, V.res, write_same, w1]
          rw [z]; exact bytes_right _ _ h
        · refine ⟨(VKeep.write _ (by simp)).trans (VKeep.write _ (by simp)), (write_same ..).trans ?_⟩
          simp only [V.exec, V.res, write_same, w1]
          rw [z]; exact bytes_left _ _ h h0
    · rename_i h
      refine ⟨VKeep.write _ (by simp), (write_same ..).trans (z.trans ?_)⟩
      rw [XShift.eval]
      cases left <;> exact (if_neg (by omega)).symm

theorem vshift_sim {f live : Live} {op d} {c} (h : trFp lab f live (.vshift op d) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.vshift op d) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  cases h
  obtain ⟨k1, k2⟩ := vshift_run op (.x d) (.x d) b
  refine ⟨_, _, run_vsteps _ ?_ b, (hr.setXmm (by simp) k1 (by rw [k2, hr.vec])).weaken hl, fun hL Rd Wr Ex post q next h => h⟩
  cases op with
  | elems op e n => cases op <;> simp only [vshiftCode] <;> split <;> simp [Writes, V.dst]
  | bytes left n =>
    simp only [vshiftCode]
    repeat (split; try simp [Writes, V.dst])
    all_goals simp [Writes, V.dst]

/-! ## One element, and the signs -/

theorem insw_sim {f live : Live} {i d} {o : RegOrMem .W16} {c} (h : trFp lab f live (.insw i d o) = some c) {s b}
    (hr : RelF f s b) (hx : FRuns A lab Rd Wr (.insw i d o) s) : FSim A lab Rd Wr live (.insw i d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨l, h1, rfl⟩ := Option.map_eq_some_iff.mp h
  have ok := fetch_ok h1
  have key [L : Labels] (hL : Agree A lab L) {Rd Wr Ex post q next} (hx : AllP Rd Wr Ex post (XFp.interp (.insw i d o) s q next)) :=
    (allP_rm hL ok s q (fun v s => next (X86Arm.setXmm s d (setElem .h (xmm s d) i v)))).mp hx
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, k4, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr.rel (key hL hx).1 (by simp)
  have r1 : RelF f s ⟨a1, b.v⟩ := ⟨hr.rel.keep (k3.mono (by simp)) k4, hr.vec, fun hv => (congrArg (·.v) k4).trans (hr.pf hv)⟩
  refine ⟨_, _, (steps_lift k1 b.v).append ⟨_, rfl, rfl⟩,
    (r1.setXmm (S := []) (by simp) (VKeep.write _ (by simp)) ((write_same ..).trans ?_)).weaken hl, fun hL Rd Wr Ex post q next h => (key hL h).2⟩
  dsimp only
  rw [hr.vec, ← k2]; rfl

theorem extw_sim {f live : Live} {i d x} {c} (h : trFp lab f live (.extw i d x) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.extw i d x) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  cases h
  refine ⟨_, _, ⟨_, rfl, rfl⟩, RelF.weaken (f := f) (hr.setGpr (fun _ => rfl) rfl rfl
    (fun q hq => set_other _ _ fun e => hq (gpr_inj.mp e)) ((set_same ..).trans ?_)) hl, fun hL Rd Wr Ex post q next h => h⟩
  rw [hr.vec, BitVec.setWidth_eq]

/-- Each half with a copy `k` places to the right of itself. -/
theorem gather_bit (e : ESize) (v w : BitVec 128) (k : Nat) (hk : k < e.bits) {j : Nat} (hj : j < 128) :
    (v ||| VUn.eval w v (.shift .right e k)).getLsbD j = (v.getLsbD j || (decide (j % e.bits + k < e.bits) && v.getLsbD (j + k))) := by
  rw [BitVec.getLsbD_or]
  refine congrArg _ ?_
  simp only [VUn.eval, Shift.eval, if_pos hk]
  rw [ofElems_bit _ hj, BitVec.getLsbD_ushiftRight]
  by_cases h : j % e.bits + k < e.bits
  · rw [elem_bit _ _ _ (by omega), decide_eq_true h, Bool.true_and]
    congr 1
    have := Nat.div_add_mod' j e.bits
    omega
  · rw [BitVec.getLsbD_of_ge _ _ (by omega)]; simp [h]

theorem gather_run (x : VReg) (hx : Src x) (t : VState) :
    VKeep [V1, V2] t (vrun (gatherCode x) t) ∧ ∀ i, i < 16 →
      ((vrun (gatherCode x) t).v V1).getLsbD (i / 8 * 64 + i % 8) = (elem .b (t.v x) i).msb := by
  refine ⟨vkeep _ (by simp [gatherCode, V.dst]) t, fun i hi => ?_⟩
  have v12 (t : VState) (v) : (t.write (.vec V2 v)).v V1 = t.v V1 := write_other _ _ ne12
  simp only [gatherCode, vrun_cons, vrun_nil, V.exec, V.res, write_same, v12, Logic.eval]
  generalize t.v x = v
  have h0 (w : BitVec 128) {j : Nat} (hj : j < 128) : (VUn.eval w v (.shift .right .b 7)).getLsbD j = (decide (j % 8 = 0) && v.getLsbD (j + 7)) := by
    simp only [VUn.eval, Shift.eval, show (7 : Nat) < ESize.b.bits by decide, if_true]
    rw [ofElems_bit _ hj, BitVec.getLsbD_ushiftRight]
    simp only [ESize.bits]
    by_cases h : j % 8 = 0
    · rw [elem_bit _ _ _ (by simp only [ESize.bits]; omega), decide_eq_true h, Bool.true_and]
      congr 1; simp only [ESize.bits]; omega
    · rw [BitVec.getLsbD_of_ge _ _ (show 8 ≤ 7 + j % 8 by omega)]; simp [h]
  have hm : (elem .b v i).msb = v.getLsbD (i * 8 + 7) := by
    rw [BitVec.msb_eq_getLsbD_last, elem_bit _ _ _ (by decide)]
    rfl
  rw [hm]
  have all : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨
    i = 14 ∨ i = 15 := by omega
  generalize t.v V1 = w
  have g (e : ESize) (v w : BitVec 128) (k j : Nat) (hk : k < e.bits) (hj : j < 128) := gather_bit e v w k hk hj
  rcases all with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    (simp (discharger := decide) only [g, h0]; simp [ESize.bits])

theorem bytes_sim {f live : Live} {d x} {c} (h : trFp lab f live (.bytes d x) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.bytes d x) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  cases h
  obtain ⟨k1, k2⟩ := gather_run (.x x) (.x x) b
  refine ⟨_, _, (run_vsteps _ (by simp [Writes, gatherCode, V.dst]) b).append (run_steps' rfl _), RelF.weaken (f := f) ?_ hl,
    fun hL Rd Wr Ex post q next h => h⟩
  generalize vrun (gatherCode (.x x)) b = u at k1 k2
  have n1 : T1 ≠ TS := by decide
  have n2 : TS ≠ T1 := by decide
  refine hr.setGpr (fun i => k1.v _ (by simp)) (congrArg (·.fl) k1.a) (congrArg (·.mem) k1.a) (fun q hq => ?_) ?_
  · refine (set_other _ _ fun e => hq (gpr_inj.mp e)).trans ?_
    refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
    rw [k1.a]
  · refine (set_same ..).trans ?_
    simp only [I.exec, V.exec, V.res, VState.write, M.exec, get_reg, set_same, set_other _ _ n1, set_other _ _ n2, gw64,
      BitVec.setWidth_eq]
    rw [hr.vec] at k2
    show (elem .b (u.v V1) 0).setWidth 64 ||| (elem .b (u.v V1) 8).setWidth 64 <<< 8 = byteSigns (xmm s x)
    apply BitVec.eq_of_getLsbD_eq
    intro j hj
    rw [byteSigns, BitVec.getLsbD_or, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_setWidth, BitVec.getLsbD_setWidth,
      BitVec.getLsbD_setWidth, getLsbD_cat, Nat.div_one, Nat.mod_one]
    by_cases h1 : j < 8
    · have := k2 j (by omega)
      rw [show j / 8 * 64 + j % 8 = 0 * 8 + j by omega, ← elem_bit (e := .b) _ _ _ h1] at this
      simp [← this, h1, hj, show j < 16 by omega, show j < 128 by omega]
    · by_cases h2 : j < 16
      · have := k2 j h2
        rw [show j / 8 * 64 + j % 8 = 8 * 8 + (j - 8) by omega, ← elem_bit (e := .b) _ _ _ (show j - 8 < 8 by omega)] at this
        simp [← this, h1, h2, hj, BitVec.getLsbD_of_ge (elem .b (u.v V1) 0) j (by simp only [ESize.bits]; omega), show j < 128 by omega, show j - 8 < 64 by omega]
      · simp [h1, h2, hj, BitVec.getLsbD_of_ge (elem .b (u.v V1) 0) j (by simp only [ESize.bits]; omega),
          BitVec.getLsbD_of_ge (elem .b (u.v V1) 8) (j - 8) (by simp only [ESize.bits]; omega)]

/-- **The simulation of an instruction on vector registers.** -/
theorem trFp_sim {f live : Live} (i : XFp) {c} (h : trFp lab f live i = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr i s) : FSim A lab Rd Wr live i c s b := by
  cases i with
  | sel => exact sel_sim h hr hx
  | store => exact store_sim h hr hx
  | logic => exact logic_sim h hr hx
  | bin => exact bin_sim h hr hx
  | sqrt => exact sqrt_sim h hr hx
  | comi => exact comi_sim h hr hx
  | convert => exact convert_sim h hr hx
  | ofInt => exact ofInt_sim h hr hx
  | toInt => exact toInt_sim h hr hx
  | ofGpr => exact ofGpr_sim h hr
  | toGpr => exact toGpr_sim h hr
  | signs => exact signs_sim h hr
  | vint => exact vint_sim h hr hx
  | vshift => exact vshift_sim h hr
  | insw => exact insw_sim h hr hx
  | extw => exact extw_sim h hr
  | bytes => exact bytes_sim h hr

end X86Arm
