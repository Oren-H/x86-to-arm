import X86Arm.FloatSound
import X86Arm.Fetch

/-!
# The code for floating point: what the pieces do

`run` is what a list of instructions without an access to memory does. There is one theorem for each piece of code that
`trFp` puts together: which registers it writes, and what is in them.
-/

namespace X86Arm

open Kraken.AArch64 (XReg XRegOrXzr RegWidth)

variable {A : String → Int64} {Rd Wr : Nat → Prop} {p : Prec}

/-! ## Running it -/

def V.exec (t : VState) (i : V) : VState := t.write (i.res t.a.get t.a.fl t.v)

def I.exec (A : String → Int64) (t : VState) : I → VState
  | .m i => ⟨i.exec A t.a, t.v⟩
  | .v i => i.exec t
  | .a _ => t

/-- No access to memory. -/
def I.plain : I → Bool
  | .m i => i.isAlu
  | .v (.ld ..) | .v (.st ..) | .a _ => false
  | _ => true

def run (A : String → Int64) (c : List I) (t : VState) : VState := c.foldl (I.exec A) t

theorem run_steps' {c : List I} (hc : c.all I.plain = true) (t : VState) : ISteps A Rd Wr c t (run A c t) := by
  induction c generalizing t with
  | nil => rfl
  | cons i c ih =>
    rw [List.all_cons, Bool.and_eq_true] at hc
    refine ⟨_, ?_, ih hc.2 _⟩
    cases i with
    | m m => cases m <;> first | exact ⟨rfl, rfl⟩ | cases hc.1
    | v i => cases i <;> first | rfl | cases hc.1
    | a i => cases hc.1

def vrun (c : List V) (t : VState) : VState := c.foldl V.exec t

theorem run_v (c : List V) (t : VState) : run A (c.map I.v) t = vrun c t := by
  simp only [run, vrun, List.foldl_map]; rfl

theorem vrun_append (c d : List V) (t : VState) : vrun (c ++ d) t = vrun d (vrun c t) := List.foldl_append

theorem vrun_cons (i : V) (c : List V) (t : VState) : vrun (i :: c) t = vrun c (i.exec t) := rfl
theorem vrun_nil (t : VState) : vrun [] t = t := rfl

/-- Only the vector registers in `S` change. -/
structure VKeep (S : List VReg) (t t' : VState) : Prop where
  a : t'.a = t.a
  v : ∀ r, r ∉ S → t'.v r = t.v r

theorem VKeep.trans {S} {t u w : VState} (h : VKeep S t u) (h' : VKeep S u w) : VKeep S t w :=
  ⟨h'.a.trans h.a, fun r hr => (h'.v r hr).trans (h.v r hr)⟩

theorem VKeep.mono {S S'} {t u : VState} (h : VKeep S t u) (hs : ∀ r ∈ S, r ∈ S') : VKeep S' t u :=
  ⟨h.a, fun r hr => h.v r fun h' => hr (hs r h')⟩

theorem VKeep.refl (S) (t : VState) : VKeep S t t := ⟨rfl, fun _ _ => rfl⟩

theorem VKeep.write {S} (t : VState) {d v} (hd : d ∈ S) : VKeep S t (t.write (.vec d v)) :=
  ⟨rfl, fun r hr => if_neg (show ¬ r = d from fun e => hr (e ▸ hd))⟩

@[simp] theorem write_same (t : VState) (d v) : (t.write (.vec d v)).v d = v := if_pos rfl
theorem write_other (t : VState) {d r : VReg} (v) (h : r ≠ d) : (t.write (.vec d v)).v r = t.v r := if_neg h
@[simp] theorem write_a (t : VState) (d v) : (t.write (.vec d v)).a = t.a := rfl

/-- The vector register that an instruction writes. -/
def V.dst : V → Option VReg
  | .mov d _ | .ins _ d .. | .fmov _ d _ | .bin _ _ _ d .. | .sqrt _ _ d _ | .cm _ _ d .. | .logic _ d .. | .not d _
  | .bsl d .. | .shl _ d .. | .scvtf _ _ d _ | .fcvt _ d _ | .two _ d .. | .one _ d _ | .insr _ d .. => some d
  | _ => none

theorem vkeep {S : List VReg} (c : List V) (h : ∀ i ∈ c, ∃ d, i.dst = some d ∧ d ∈ S) (t : VState) :
    VKeep S t (vrun c t) := by
  induction c generalizing t with
  | nil => exact .refl _ _
  | cons i c ih =>
    refine VKeep.trans ?_ (ih (fun j hj => h j (.tail _ hj)) _)
    obtain ⟨d, hd, hs⟩ := h i (.head _)
    cases i <;> cases hd <;> exact VKeep.write t hs

/-! ## The sign of a new NaN -/

theorem top_lt (p : Prec) : (0 : Nat) < p.count := by cases p <;> decide

theorem lane_shl (v : BitVec 128) (k : Nat) {i} (hi : i < p.count) :
    lane p (ofLanes p fun i => lane p v i <<< k) i = lane p v i <<< k := lane_ofLanes p _ hi

theorem ne12 : V1 ≠ V2 := by decide
theorem ne13 : V1 ≠ V3 := by decide
theorem ne23 : V2 ≠ V3 := by decide

theorem nanSign_run (p : Prec) (a : VReg) (t : VState) :
    VKeep [V1, V2, V3] t (vrun (nanSign p V2 V2 a) t) ∧ ∀ i, i < p.count →
      lane p ((vrun (nanSign p V2 V2 a) t).v V2) i = lane p (t.v V2) i |||
        (mask p (!isNaN (lane p (t.v a) i) && isNaN (lane p (t.v V2) i)) <<< (top p).val) := by
  refine ⟨?_, fun i hi => ?_⟩
  · exact vkeep _ (by simp [nanSign, V.dst]) t
  · simp only [nanSign, vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ne12.symm, write_other _ _ ne13,
      write_other _ _ ne23, Logic.eval, lane_or, lane_ofLanes p _ hi, Cmp.eval, feq_self]
    rw [lane_and, lane_not _ hi, lane_ofLanes p _ hi, lane_ofLanes p _ hi, mask_not, mask_and, Bool.not_not]

/-! ## Arithmetic -/

/-- A register that the code does not write. -/
def Src (r : VReg) : Prop := (∃ i, r = .x i) ∨ r = VS

theorem Src.ne1 {r} (h : Src r) : r ≠ V1 := by rcases h with ⟨_, rfl⟩ | rfl <;> simp
theorem Src.ne2 {r} (h : Src r) : r ≠ V2 := by rcases h with ⟨_, rfl⟩ | rfl <;> simp
theorem Src.ne3 {r} (h : Src r) : r ≠ V3 := by rcases h with ⟨_, rfl⟩ | rfl <;> simp
theorem Src.x (i) : Src (.x i) := .inl ⟨i, rfl⟩

theorem lane_fill {full : Bool} {f : Nat → BitVec p.bits} {i} (hi : i < p.count) (h : full = true ∨ i = 0) :
    lane p (fill p full f) i = f i := by
  rw [fill, lane_merge hi, if_pos (by simpa using h)]

theorem lane_bsl (m x y : BitVec 128) {i} (hi : i < p.count) {b : Bool} (h : lane p m i = mask p b) :
    lane p ((m &&& x) ||| (~~~m &&& y)) i = if b then lane p x i else lane p y i := by
  rw [lane_or, lane_and, lane_and, lane_not _ hi, h, mask_sel]

theorem arith_run (op : FBin) (p : Prec) (full : Bool) (a b : VReg) (ha : Src a) (hb : Src b) (t : VState) :
    VKeep [V1, V2, V3] t (vrun (arithCode op p full a b) t) ∧ ∀ i, i < p.count → full = true ∨ i = 0 →
      lane p ((vrun (arithCode op p full a b) t).v V2) i = op.x86 (lane p (t.v a) i) (lane p (t.v b) i) := by
  rw [arithCode, vrun_append]
  generalize hu : vrun [.cm .eq p V1 a a, .bsl V1 b a, .bin op p full V2 a V1] t = u
  have k : VKeep [V1, V2, V3] t u := by
    subst hu
    exact vkeep _ (by simp [V.dst]) t
  obtain ⟨h1, h2⟩ := nanSign_run p V1 u
  refine ⟨k.trans h1, fun i hi hf => ?_⟩
  have e1 : lane p (u.v V1) i = if isNaN (lane p (t.v a) i) then lane p (t.v a) i else lane p (t.v b) i := by
    subst hu
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ne12, write_other _ _ ha.ne1,
      write_other _ _ hb.ne1]
    rw [lane_bsl _ _ _ hi (lane_ofLanes p _ hi)]
    simp only [Cmp.eval, feq_self]
    cases isNaN (lane p (t.v a) i) <;> rfl
  have e2 : lane p (u.v V2) i = op.arm (lane p (t.v a) i) (lane p (u.v V1) i) := by
    subst hu
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ne12, write_other _ _ ha.ne1]
    exact lane_fill hi hf
  rw [h2 i hi, e2, e1]
  exact arith_eq op _ _

theorem sqrt_run (p : Prec) (full : Bool) (a : VReg) (ha : Src a) (t : VState) :
    VKeep [V1, V2, V3] t (vrun (.sqrt p full V2 a :: nanSign p V2 V2 a) t) ∧ ∀ i, i < p.count → full = true ∨ i = 0 →
      lane p ((vrun (.sqrt p full V2 a :: nanSign p V2 V2 a) t).v V2) i = sqrtX86 (lane p (t.v a) i) := by
  rw [vrun_cons]
  obtain ⟨h1, h2⟩ := nanSign_run p a (V.exec t (.sqrt p full V2 a))
  refine ⟨VKeep.trans (VKeep.write _ (by simp)) h1, fun i hi hf => ?_⟩
  rw [h2 i hi]
  simp only [V.exec, V.res, write_same, write_other _ _ ha.ne2]
  rw [lane_fill hi hf]
  exact sqrt_eq _

theorem choose_run (p : Prec) (x y a b : VReg) (ha : Src a) (hb : Src b) (t : VState) :
    VKeep [V1, V2, V3] t (vrun [.cm .gt p V1 x y, .bsl V1 a b] t) ∧ ∀ i, i < p.count →
      lane p ((vrun [.cm .gt p V1 x y, .bsl V1 a b] t).v V1) i =
        if flt (lane p (t.v y) i) (lane p (t.v x) i) then lane p (t.v a) i else lane p (t.v b) i := by
  refine ⟨VKeep.trans (VKeep.write _ (by simp)) (VKeep.write _ (by simp)), fun i hi => ?_⟩
  simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ha.ne1, write_other _ _ hb.ne1]
  exact lane_bsl _ _ _ hi (lane_ofLanes p _ hi)

theorem cm_lane (c : Cmp) (p : Prec) (d a b : VReg) (t : VState) {i} (hi : i < p.count) :
    lane p ((V.exec t (.cm c p d a b)).v d) i = mask p (c.eval (lane p (t.v a) i) (lane p (t.v b) i)) :=
  (congrArg (lane p · i) (write_same ..)).trans (lane_ofLanes p _ hi)

theorem not_lane {c : List V} {t : VState} {i : Nat} (hi : i < p.count) {b : Bool} (h : lane p ((vrun c t).v V1) i = mask p b) :
    lane p ((vrun (c ++ [.not V1 V1]) t).v V1) i = mask p !b := by
  rw [vrun_append]
  refine (congrArg (lane p · i) (write_same ..)).trans ?_
  rw [lane_not _ hi, h, mask_not]

theorem ord_lane (p : Prec) (a b : VReg) (ha : Src a) (hb : Src b) (t : VState) {i} (hi : i < p.count) :
    lane p ((vrun [.cm .eq p V1 a a, .cm .eq p V2 b b, .logic .and V1 V1 V2] t).v V1) i =
      mask p !unordered (lane p (t.v a) i) (lane p (t.v b) i) := by
  refine (congrArg (lane p · i) (write_same ..)).trans ?_
  refine (lane_and _ _ i).trans ?_
  rw [show (V.exec (V.exec t (.cm .eq p V1 a a)) (.cm .eq p V2 b b)).v V1 = (V.exec t (.cm .eq p V1 a a)).v V1 from
    write_other _ _ ne12, cm_lane _ _ _ _ _ _ hi, cm_lane _ _ _ _ _ _ hi,
    show (V.exec t (.cm .eq p V1 a a)).v b = t.v b from write_other _ _ hb.ne1, mask_and]
  simp only [Cmp.eval, feq_self, unordered, Bool.not_or]

theorem pred_run (p : Prec) (a b : VReg) (ha : Src a) (hb : Src b) (c : Pred) (t : VState) :
    VKeep [V1, V2, V3] t (vrun (predCode p a b c) t) ∧ ∀ i, i < p.count →
      lane p ((vrun (predCode p a b c) t).v V1) i = mask p (c.eval (lane p (t.v a) i) (lane p (t.v b) i)) := by
  refine ⟨?_, fun i hi => ?_⟩
  · exact vkeep _ (by cases c <;> simp [predCode, V.dst]) t
  · cases c with
    | eq => exact cm_lane .eq p V1 a b t hi
    | lt => exact cm_lane .gt p V1 b a t hi
    | le => exact cm_lane .ge p V1 b a t hi
    | neq => exact not_lane (c := [.cm .eq p V1 a b]) hi (cm_lane .eq p V1 a b t hi)
    | nlt => exact not_lane (c := [.cm .gt p V1 b a]) hi (cm_lane .gt p V1 b a t hi)
    | nle => exact not_lane (c := [.cm .ge p V1 b a]) hi (cm_lane .ge p V1 b a t hi)
    | ord => exact ord_lane p a b ha hb t hi
    | unord =>
      refine (not_lane (c := [.cm .eq p V1 a a, .cm .eq p V2 b b, .logic .and V1 V1 V2]) hi (ord_lane p a b ha hb t hi)).trans ?_
      rw [Bool.not_not]; rfl

/-- The last part of an operation: its result goes to the destination. -/
theorem back_run (p : Prec) (full : Bool) (d r : VReg) (hr : r ≠ d) (t : VState) (f : Nat → BitVec p.bits)
    (h : ∀ i, i < p.count → full = true ∨ i = 0 → lane p (t.v r) i = f i) :
    VKeep [d] t (vrun (vecBack p full d r) t) ∧ (vrun (vecBack p full d r) t).v d = merge p full (t.v d) f := by
  unfold vecBack
  cases full
  · refine ⟨VKeep.write _ (by simp), ?_⟩
    simp only [Bool.false_eq_true, if_false, vrun_cons, vrun_nil, V.exec, V.res, write_same]
    refine ofLanes_congr fun i hi => ?_
    by_cases h0 : i = 0
    · subst h0; simp [h 0 hi (.inr rfl)]
    · simp [h0]
  · refine ⟨VKeep.write _ (by simp), ?_⟩
    simp only [if_true, vrun_cons, vrun_nil, V.exec, V.res, write_same]
    exact lane_ext p fun i hi => by rw [lane_merge hi, h i hi (.inl rfl)]; simp

/-! ## Moves and shuffles -/

theorem lane_half (v : BitVec 128) (k : Nat) : lane .s v k = (lane .d v (k / 2)).extractLsb' (32 * (k % 2)) 32 := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  have hj : j < 32 := hj
  have e : k * 32 + j = k / 2 * 64 + (32 * (k % 2) + j) := by omega
  have h : 32 * (k % 2) + j < 64 := by omega
  rw [lane_bit .s _ _ _ hj, BitVec.getLsbD_extractLsb', lane_bit .d _ _ _ h, decide_eq_true hj, Bool.true_and]
  exact congrArg _ e

theorem ins_words (v w : BitVec 128) (i j : Fin 2) {k : Nat} (hk : k < 4) :
    lane .s (ofLanes .d fun q => if q = i.val then lane .d w j else lane .d v q) k =
      if k / 2 = i.val then lane .s w (2 * j.val + k % 2) else lane .s v k := by
  rw [lane_half, lane_ofLanes .d _ (show k / 2 < 2 by omega)]
  split
  · rw [lane_half w, show (2 * j.val + k % 2) / 2 = j.val by omega, show (2 * j.val + k % 2) % 2 = k % 2 by omega]
  · rw [lane_half v]

theorem selWord_run (x y : VReg) (hx : Src x) (hy : Src y) (i : Fin 4) (g : Option (Fin 8)) (t : VState) :
    VKeep [V1, V3] t (vrun (selWord V1 x y i g) t) ∧ ∀ k, k < 4 →
      lane .s ((vrun (selWord V1 x y i g) t).v V1) k = if k = i.val then Sel.word (t.v x) (t.v y) g else lane .s (t.v V1) k := by
  unfold selWord
  cases g with
  | none =>
    refine ⟨VKeep.trans (VKeep.write _ (by simp)) (VKeep.write _ (by simp)), fun k hk => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ne13]
    rw [lane_ofLanes .s _ hk]
    split
    · show lane .s (((0#64).setWidth 32).setWidth 128) 0 = 0#32
      decide
    · rfl
  | some j =>
    dsimp only
    split
    · rename_i h
      refine ⟨VKeep.write _ (by simp), fun k hk => ?_⟩
      simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
      rw [lane_ofLanes .s _ hk, Sel.word, if_pos h]
    · rename_i h
      refine ⟨VKeep.write _ (by simp), fun k hk => ?_⟩
      simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
      rw [lane_ofLanes .s _ hk, Sel.word, if_neg h]

theorem selPair_run (x y : VReg) (hx : Src x) (hy : Src y) (i : Fin 2) (a b : Option (Fin 8)) (t : VState) :
    VKeep [V1, V3] t (vrun (selPair V1 x y i a b) t) ∧ ∀ k, k < 4 →
      lane .s ((vrun (selPair V1 x y i a b) t).v V1) k =
        if k / 2 = i.val then Sel.word (t.v x) (t.v y) (if k % 2 = 0 then a else b) else lane .s (t.v V1) k := by
  have one (z : VReg) (j : Fin 2) (g h : Fin 8) (e : ∀ m, m < 2 → lane .s (t.v z) (2 * j.val + m) =
      Sel.word (t.v x) (t.v y) (some (if m = 0 then g else h))) (ha : a = some g) (hb : b = some h) :
      VKeep [V1, V3] t (vrun [.ins .d V1 i z j] t) ∧ ∀ k, k < 4 → lane .s ((vrun [.ins .d V1 i z j] t).v V1) k =
        if k / 2 = i.val then Sel.word (t.v x) (t.v y) (if k % 2 = 0 then a else b) else lane .s (t.v V1) k := by
    refine ⟨VKeep.write _ (by simp), fun k hk => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    rw [ins_words _ _ _ _ hk, e _ (by omega), ha, hb]
    split
    · split <;> rfl
    · rfl
  have two : ∀ m, m < 2 → m = 0 ∨ m = 1 := by omega
  unfold selPair
  split
  · rename_i h; exact one x 0 0 1 (fun m hm => by rcases two m hm with rfl | rfl <;> rfl) h.1 h.2
  split
  · rename_i h; exact one x 1 2 3 (fun m hm => by rcases two m hm with rfl | rfl <;> rfl) h.1 h.2
  split
  · rename_i h; exact one y 0 4 5 (fun m hm => by rcases two m hm with rfl | rfl <;> rfl) h.1 h.2
  split
  · rename_i h; exact one y 1 6 7 (fun m hm => by rcases two m hm with rfl | rfl <;> rfl) h.1 h.2
  split
  · rename_i h
    refine ⟨VKeep.trans (VKeep.write _ (by simp)) (VKeep.write _ (by simp)), fun k hk => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same, write_other _ _ ne13]
    rw [ins_words _ _ _ _ hk, h.1, h.2]
    split
    · have : k % 2 = 0 ∨ k % 2 = 1 := by omega
      rcases this with e | e <;> (rw [e]; show lane .s (((0#64).setWidth 64).setWidth 128) _ = 0#32; decide)
    · rfl
  · rw [vrun_append]
    obtain ⟨h1, h2⟩ := selWord_run x y hx hy ⟨2 * i.val, by omega⟩ a t
    obtain ⟨h3, h4⟩ := selWord_run x y hx hy ⟨2 * i.val + 1, by omega⟩ b (vrun (selWord V1 x y ⟨2 * i.val, by omega⟩ a) t)
    refine ⟨h1.trans h3, fun k hk => ?_⟩
    rw [h4 k hk, h2 k hk, h1.v x (by simp [hx.ne1, hx.ne3]), h1.v y (by simp [hy.ne1, hy.ne3])]
    dsimp only
    by_cases e : k / 2 = i.val
    · rw [if_pos e]
      by_cases e' : k % 2 = 0
      · rw [if_neg (by omega), if_pos (by omega), if_pos e']
      · rw [if_pos (by omega), if_neg e']
    · rw [if_neg e, if_neg (by omega), if_neg (by omega)]

theorem src_eval (x y : BitVec 128) : Sel.src.eval x y = y := by
  refine lane_ext .s fun i hi => ?_
  have hi : i < 4 := hi
  rw [Sel.eval, lane_ofLanes .s _ hi]
  have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> rfl

theorem sel_run (f : Sel) (d y : VReg) (hd : Src d) (hy : Src y) (t : VState) :
    VKeep [V1, V2, V3, d] t (vrun (selCode f d y) t) ∧ (vrun (selCode f d y) t).v d = f.eval (t.v d) (t.v y) := by
  have four : ∀ i, i < 4 → i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  unfold selCode
  split
  · rename_i h; subst h
    refine ⟨VKeep.write _ (by simp), ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    exact (src_eval ..).symm
  split
  · rename_i h; subst h
    refine ⟨VKeep.write _ (by simp), lane_ext .s fun i hi => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    rw [ins_words _ _ _ _ hi, Sel.eval, lane_ofLanes .s _ hi]
    rcases four i hi with rfl | rfl | rfl | rfl <;> rfl
  split
  · rename_i h; subst h
    refine ⟨VKeep.write _ (by simp), lane_ext .s fun i hi => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    rw [ins_words _ _ _ _ hi, Sel.eval, lane_ofLanes .s _ hi]
    rcases four i hi with rfl | rfl | rfl | rfl <;> rfl
  split
  · rename_i h; subst h
    refine ⟨VKeep.write _ (by simp), lane_ext .s fun i hi => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    rw [lane_ofLanes .s _ hi, Sel.eval, lane_ofLanes .s _ hi]
    rcases four i hi with rfl | rfl | rfl | rfl <;> rfl
  · rw [vrun_append, vrun_append]
    obtain ⟨h1, h2⟩ := selPair_run d y hd hy 0 f.a f.b t
    generalize vrun (selPair V1 d y 0 f.a f.b) t = u at h1 h2
    obtain ⟨h3, h4⟩ := selPair_run d y hd hy 1 f.c f.d u
    generalize vrun (selPair V1 d y 1 f.c f.d) u = w at h3 h4
    refine ⟨((h1.trans h3).mono (by simp)).trans (VKeep.write _ (by simp)), lane_ext .s fun i hi => ?_⟩
    simp only [vrun_cons, vrun_nil, V.exec, V.res, write_same]
    rw [h4 i hi, h2 i hi, h1.v d (by simp [hd.ne1, hd.ne3]), h1.v y (by simp [hy.ne1, hy.ne3]), Sel.eval,
      lane_ofLanes .s _ hi]
    rcases four i hi with rfl | rfl | rfl | rfl <;> rfl

end X86Arm
