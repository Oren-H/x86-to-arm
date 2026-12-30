import X86Arm.FloatCode

/-!
# The instructions for floating point

`trFp_sim`: the code that `trFp` gives does what the instruction does.
-/

namespace X86Arm

open Kraken (Labels label! Effects)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth)
open Kraken.X64 (Reg64 Width AddrExpr RegOrMem RegMm RegZmms)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop} {p : Prec}

/-! ## The registers of x86-64 -/

theorem get512_set (s : RegZmms) (r q : RegMm) (v) : (s.set512 r v).get512 q = if q = r then v else s.get512 q := by
  split
  · rename_i h; subst h; cases q <;> rfl
  · rename_i h
    cases r <;> cases q <;> first | rfl | exact absurd rfl h

theorem mm_inj : ∀ x y : Xmm, x.mm = y.mm → x = y := by decide

theorem take_replaceLow (a : BitVec 512) (v : BitVec 128) : (a.replaceLow v).setWidth 128 = v := by
  apply BitVec.eq_of_getLsbD_eq
  intro j hj
  unfold BitVec.replaceLow
  rw [BitVec.getLsbD_setWidth, BitVec.getLsbD_setWidth]
  rw [show (a.drop 128).append v = a.drop 128 ++ v from rfl, BitVec.getLsbD_append]
  simp [hj, show j < 512 by omega]

theorem xmm_set (s : XData) (d i : Xmm) (v : BitVec 128) : xmm (setXmm s d v) i = if i = d then v else xmm s i := by
  show ((s.zmms.set512 d.mm _).get512 i.mm).setWidth 128 = _
  rw [get512_set]
  by_cases h : i = d
  · rw [if_pos h, if_pos (congrArg _ h)]
    exact take_replaceLow _ _
  · rw [if_neg h, if_neg fun e => h (mm_inj _ _ e)]
    rfl

/-! ## The relation -/

/-- `RelV` over registers as functions. -/
structure RelF (f : Live) (s : XData) (b : VState) : Prop where
  rel : Rel f s b.a
  vec : ∀ i, b.v (.x i) = xmm s i
  pf : PfRel f s.status b.a.fl

theorem RelF.weaken {f g : Live} {s : XData} {t : VState} (h : RelF f s t) (hg : g.sub f = true) : RelF g s t :=
  ⟨⟨h.rel.reg, h.rel.mem, h.rel.fl.sub hg, h.rel.df⟩, h.vec, h.pf.sub hg⟩

/-- A result in a vector register. -/
theorem RelF.setXmm {f s b b'} (h : RelF f s b) {S : List VReg} (hs : ∀ i, .x i ∉ S) {d : Xmm} {v : BitVec 128}
    (k : VKeep (.x d :: S) b b') (hd : b'.v (.x d) = v) : RelF f (setXmm s d v) b' := by
  refine ⟨?_, fun i => ?_, ?_⟩
  · rw [k.a]; exact ⟨h.rel.reg, h.rel.mem, h.rel.fl, h.rel.df⟩
  · rw [xmm_set]
    split
    · rename_i e; rw [e, hd]
    · rename_i e
      rw [k.v _ (by simp only [List.mem_cons, not_or]; exact ⟨fun e' => e (by cases e'; rfl), hs i⟩), h.vec]
  · rw [k.a]; exact h.pf

/-- A result in a general register. -/
theorem RelF.setGpr {f s b b'} (h : RelF f s b) {w : RegWidth} {d : Reg64} {v : BitVec w.bits}
    (hv : ∀ i, b'.v (.x i) = b.v (.x i)) (hf : b'.a.fl = b.a.fl) (hm : b'.a.mem = b.a.mem)
    (hr : ∀ q, q ≠ d → b'.a.reg (gpr q) = b.a.reg (gpr q)) (hd : b'.a.reg (gpr d) = v.setWidth 64) :
    RelF f (setGpr s w d v) b' := by
  refine ⟨⟨fun q => ?_, hm.trans h.rel.mem, hf ▸ h.rel.fl, h.rel.df⟩, fun i => (hv i).trans (h.vec i), hf ▸ h.pf⟩
  show _ = (s.regs.set64 d _).get64 q
  rw [xget_set]
  split
  · rename_i e; rw [e, hd]
  · rename_i e; rw [hr q e, h.rel.reg]

/-! ## Memory operands -/

theorem vecOffset_val {n : MSize} {d : BitVec 64} {o : Off} (h : vecOffset n d = some o) : o.vec n = d := by
  unfold vecOffset at h
  dsimp only at h
  split at h
  · rename_i h'
    cases h
    simp only [Off.vec]
    apply BitVec.eq_of_toNat_eq
    have := d.isLt
    rw [BitVec.toNat_ofNat, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (a := _ / _) h'.1, h'.2, Nat.mod_eq_of_lt this]
  split at h
  · rename_i h'
    cases h
    simp only [Off.vec]
    exact sext9 h'.1 h'.2
  · cases h

theorem vecAddr_steps {n : MSize} {m : AddrExpr} {c b o} (h : vecAddr lab n m = some (c, b, o))
    {rs : Kraken.X64.Reg64s} {a : AState} (hr : ∀ r, a.reg (gpr r) = rs.get64 r) :
    ∃ a', Steps A Rd Wr c a a' ∧ a'.reg b + o.vec n = ea A rs m ∧ Keep [TA, T2] a a' ∧ a'.fl = a.fl := by
  unfold vecAddr at h
  split at h
  · rename_i c' b' d he
    obtain ⟨a1, h1, h2, h3, h4, h5⟩ := addrBase_steps (A := A) (Rd := Rd) (Wr := Wr) he hr
    split at h
    · rename_i o' ho
      cases h
      exact ⟨a1, h1, by rw [vecOffset_val ho]; exact h2, h3.mono (by simp), h4⟩
    · cases h
      obtain ⟨a2, k1, k2, k3, k4⟩ :=
        addConst_steps (A := A) (Rd := Rd) (Wr := Wr) TA b' d a1 (base_ne h5 (by simp) (by decide)) (by decide)
      exact ⟨a2, h1.append k1, by simp [Off.vec, k2, h2], (h3.mono (by simp)).trans k3, k4.trans h4⟩
  · cases h

theorem vecAddr_ok {n : MSize} {m : AddrExpr} {r} (h : vecAddr lab n m = some r) : AddrOk lab m := by
  unfold vecAddr at h
  split at h
  · rename_i he; exact ⟨_, _, he⟩
  · cases h

/-- The translator accepts this operand. -/
def VSrc.Ok (lab : String → Bool) : VSrc → Prop
  | .reg _ => True
  | .mem a => AddrOk lab a

/-- It can be read. -/
def VSrc.Load (A : String → Int64) (Rd : Nat → Prop) (n : MSize) (s : XData) : VSrc → Prop
  | .reg _ => True
  | .mem a => BytesIn Rd (ea A s.regs a) (UInt64.ofNat n.bytes) ∧ (Mem.loadInt s.dmem (ea A s.regs a) n.bytes).isSome

/-- Its value. -/
def VSrc.val (A : String → Int64) (n : MSize) (s : XData) : VSrc → BitVec 128
  | .reg x => xmm s x
  | .mem a => vecOf n.bytes ((Mem.loadInt s.dmem (ea A s.regs a) n.bytes).getD 0)

theorem allP_vread [L : Labels] (hL : Agree A lab L) {o : VSrc} (ho : o.Ok lab) {n al s} {q : Std.Rco Int64}
    {next : BitVec 128 → XEffects} {Ex post} (h : AllP Rd Wr Ex post (o.read n al s q next)) :
    o.Load A Rd n s ∧ AllP Rd Wr Ex post (next (o.val A n s)) := by
  cases o with
  | reg x => exact ⟨trivial, h⟩
  | mem a =>
    simp only [VSrc.read, ea_eq hL ho] at h
    split at h
    · cases h
    · rw [allP_read] at h
      obtain ⟨h1, h2⟩ := h
      simp only [VSrc.Load, VSrc.val]
      split at h2
      · rename_i i hi
        exact ⟨⟨h1, by rw [hi]; rfl⟩, by rw [hi]; exact h2⟩
      · cases h2

theorem vecSrc_ok {n : MSize} {o : VSrc} {r} (h : vecSrc lab n o = some r) : o.Ok lab := by
  unfold vecSrc at h
  split at h
  · trivial
  · split at h
    · rename_i he; exact vecAddr_ok he
    · cases h

theorem vecSrc_steps {n : MSize} {o : VSrc} {c y} (h : vecSrc lab n o = some (c, y)) {f s} {b : VState}
    (hr : RelF f s b) (ho : o.Load A Rd n s) :
    ∃ b', ISteps A Rd Wr c b b' ∧ RelF f s b' ∧ b'.v y = o.val A n s ∧ Src y := by
  unfold vecSrc at h
  split at h
  · cases h
    exact ⟨b, rfl, hr, hr.vec _, .x _⟩
  · split at h
    · rename_i a _ c' r off he
      cases h
      obtain ⟨a1, h1, h2, h3, h4⟩ := vecAddr_steps (A := A) (Rd := Rd) (Wr := Wr) he hr.rel.reg
      obtain ⟨h5, h6⟩ := ho
      obtain ⟨i, hi⟩ := Option.isSome_iff_exists.mp h6
      refine ⟨VState.write ⟨a1, b.v⟩ (.vec VS (vecOf n.bytes i)), (steps_lift h1 b.v).append ⟨_, ⟨?_, i, ?_, rfl⟩, rfl⟩, ?_, ?_, .inr rfl⟩
      · dsimp only; rw [h2]; exact h5
      · dsimp only; rw [h2, h3.mem, hr.rel.mem]; exact hi
      · exact ⟨hr.rel.keep (h3.mono (by simp)) h4, fun i => (write_other _ _ (by simp)).trans (hr.vec i),
          fun hv => (congrArg (·.v) h4).trans (hr.pf hv)⟩
      · rw [write_same, VSrc.val, hi]; rfl
    · cases h

/-! ## The simulation -/

/-- On x86-64 the instruction goes on with the state `s'`. -/
def FNext (A : String → Int64) (lab : String → Bool) (i : XFp) (s s' : XData) : Prop :=
  ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
    (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
    AllP Rd Wr Ex post (i.interp s p next) → AllP Rd Wr Ex post (next s')

/-- The instruction runs from `s` without a fault. -/
def FRuns (A : String → Int64) (lab : String → Bool) (Rd Wr : Nat → Prop) (i : XFp) (s : XData) : Prop :=
  ∃ (L : Labels) (_ : Agree A lab L) (Ex : Std.Rco Int64 → Prop) (post : Kraken.X64.MachineState → Prop)
    (p : Std.Rco Int64) (next : XData → XEffects), AllP Rd Wr Ex post (i.interp s p next)

def FSim (A : String → Int64) (lab : String → Bool) (Rd Wr : Nat → Prop) (live : Live) (i : XFp) (c : List I)
    (s : XData) (b : VState) : Prop :=
  ∃ s' b', ISteps A Rd Wr c b b' ∧ RelF live s' b' ∧ FNext A lab i s s'

theorem fkeep_some {live f : Live} {c : Option (List I)} {c'} (h : trFp.keep f live c = some c') :
    live.sub f = true ∧ c = some c' := by
  unfold trFp.keep at h
  split at h
  · exact ⟨‹_›, h⟩
  · cases h

theorem src_map {n : MSize} {o : VSrc} {g : List I × VReg → List I} {c} (h : (vecSrc lab n o).map g = some c) :
    ∃ c' y, vecSrc lab n o = some (c', y) ∧ g (c', y) = c := by
  obtain ⟨⟨c', y⟩, h1, h2⟩ := Option.map_eq_some_iff.mp h
  exact ⟨c', y, h1, h2⟩

/-- Instructions that write vector registers alone. -/
def Writes (c : List V) : Prop := ∀ i ∈ c, ∃ d, i.dst = some d

theorem v_plain (c : List V) (h : Writes c) : (c.map I.v).all I.plain = true := by
  rw [List.all_eq_true]
  intro x hx
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hx
  obtain ⟨d, hd⟩ := h i hi
  cases i <;> first | rfl | cases hd

theorem run_vsteps (c : List V) (h : Writes c) (t : VState) : ISteps A Rd Wr (c.map I.v) t (vrun c t) := by
  rw [← run_v (A := A)]; exact run_steps' (v_plain c h) t

/-- An instruction that computes a vector from a source operand. -/
theorem vec_sim {i : XFp} {n : MSize} {al : Bool} {d : Xmm} {o : VSrc} {res : XData → BitVec 128 → BitVec 128}
    (hi : ∀ [Labels] (s : XData) (p : Std.Rco Int64) (next : XData → XEffects),
      i.interp s p next = o.read n al s p fun y => next (setXmm s d (res s y)))
    {f live : Live} {c' : List I} {y : VReg} (hc : vecSrc lab n o = some (c', y)) (hl : live.sub f = true) (code : List V)
    (hp : Writes code)
    {s : XData} {b : VState} (hr : RelF f s b) (hx : FRuns A lab Rd Wr i s)
    (hk : Src y → ∀ t : VState, t.v (.x d) = xmm s d → VKeep [.x d, V1, V2, V3] t (vrun code t) ∧ (vrun code t).v (.x d) = res s (t.v y)) :
    FSim A lab Rd Wr live i (c' ++ code.map I.v) s b := by
  have ok := vecSrc_ok hc
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  rw [hi] at hx
  obtain ⟨hrd, _⟩ := allP_vread hL ok hx
  obtain ⟨b1, h1, h2, h3, h4⟩ := vecSrc_steps (Wr := Wr) hc hr hrd
  obtain ⟨k1, k2⟩ := hk h4 b1 (h2.vec d)
  refine ⟨setXmm s d (res s (o.val A n s)), _, h1.append (run_vsteps code hp b1),
    (h2.setXmm (by simp) k1 (by rw [k2, h3])).weaken hl, fun hL Rd Wr Ex post q next h => ?_⟩
  rw [hi] at h
  exact (allP_vread hL ok h).2

theorem back_dst (p full d r) : Writes (vecBack p full d r) := by
  unfold Writes vecBack; split <;> simp [V.dst]
theorem nan_dst (p d r a) : Writes (nanSign p d r a) := by simp [Writes, nanSign, V.dst]

theorem dst_append {c d : List V} (h : Writes c) (h' : Writes d) : Writes (c ++ d) := fun i hi => (List.mem_append.mp hi).elim (h i) (h' i)

/-- Code with its result in `r`, and then the last part. -/
theorem back_after {full : Bool} {d : Xmm} {r : VReg} (hr : r ≠ .x d) {code : List V} {t : VState} {f : Nat → BitVec p.bits}
    (h : VKeep [V1, V2, V3] t (vrun code t) ∧ ∀ i, i < p.count → full = true ∨ i = 0 → lane p ((vrun code t).v r) i = f i) :
    VKeep [.x d, V1, V2, V3] t (vrun (code ++ vecBack p full (.x d) r) t) ∧
      (vrun (code ++ vecBack p full (.x d) r) t).v (.x d) = merge p full (t.v (.x d)) f := by
  rw [vrun_append]
  obtain ⟨k1, k2⟩ := back_run p full (.x d) r hr (vrun code t) f h.2
  exact ⟨(h.1.mono (by simp +contextual)).trans (k1.mono (by simp)), by rw [k2, h.1.v _ (by simp)]⟩

theorem sel_dst (g : Sel) (d y : VReg) : Writes (selCode g d y) := by
  have w (x y i g) : Writes (selWord V1 x y i g) := by
    unfold Writes selWord; split
    · simp [V.dst]
    · split <;> simp [V.dst]
  have q (x y i a b) : Writes (selPair V1 x y i a b) := by
    unfold selPair
    repeat (split; · simp [Writes, V.dst])
    exact dst_append (w _ _ _ _) (w _ _ _ _)
  unfold selCode
  repeat (split; · simp [Writes, V.dst])
  exact dst_append (dst_append (q _ _ _ _ _) (q _ _ _ _ _)) (by simp [Writes, V.dst])

theorem logic_sim {f live : Live} {op d o} {c} (h : trFp lab f live (.logic op d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.logic op d o) s) : FSim A lab Rd Wr live (.logic op d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  refine vec_sim (res := fun s y => if op = .bic then op.eval y (xmm s d) else op.eval (xmm s d) y) (fun _ _ _ => rfl) h1 hl
    [if op = .bic then .logic .bic (.x d) y (.x d) else .logic op (.x d) (.x d) y] ?_ hr hx fun hy t ht => ?_
  · split <;> simp [Writes, V.dst]
  · split
    · rename_i e; subst e
      exact ⟨VKeep.write _ (by simp), by rw [← ht]; exact write_same ..⟩
    · exact ⟨VKeep.write _ (by simp), by rw [← ht]; exact write_same ..⟩

theorem bin_sim {f live : Live} {op p full d o} {c} (h : trFp lab f live (.bin op p full d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.bin op p full d o) s) : FSim A lab Rd Wr live (.bin op p full d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  refine vec_sim (res := fun s y => merge p full (xmm s d) fun i => op.eval (lane p (xmm s d) i) (lane p y i)) (fun _ _ _ => rfl)
    h1 hl _ ?_ hr hx fun hy t ht => ?_
  · cases op with
    | arith op => exact dst_append (dst_append (by simp [Writes, V.dst]) (nan_dst _ _ _ _)) (back_dst _ _ _ _)
    | cmp c => exact dst_append (by cases c <;> simp [Writes, predCode, V.dst]) (back_dst _ _ _ _)
    | _ => exact dst_append (by simp [Writes, V.dst]) (back_dst _ _ _ _)
  · rw [← ht]
    cases op with
    | arith op => exact back_after (by simp) (arith_run op p full (.x d) y (.x d) hy t)
    | cmp c =>
      obtain ⟨k1, k2⟩ := pred_run p (.x d) y (.x d) hy c t
      exact back_after (by simp) ⟨k1, fun i hi _ => k2 i hi⟩
    | min =>
      obtain ⟨k1, k2⟩ := choose_run p y (.x d) (.x d) y (.x d) hy t
      exact back_after (by simp) ⟨k1, fun i hi _ => k2 i hi⟩
    | max =>
      obtain ⟨k1, k2⟩ := choose_run p (.x d) y (.x d) y (.x d) hy t
      exact back_after (by simp) ⟨k1, fun i hi _ => k2 i hi⟩

theorem sqrt_sim {f live : Live} {p full d o} {c} (h : trFp lab f live (.sqrt p full d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.sqrt p full d o) s) : FSim A lab Rd Wr live (.sqrt p full d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  refine vec_sim (res := fun s y => merge p full (xmm s d) fun i => sqrtX86 (lane p y i)) (fun _ _ _ => rfl)
    h1 hl _ ?_ hr hx fun hy t ht => ?_
  · exact dst_append (c := .sqrt p full V2 y :: nanSign p V2 V2 y) (by simp [Writes, nanSign, V.dst]) (back_dst _ _ _ _)
  · rw [← ht]
    exact back_after (code := .sqrt p full V2 y :: nanSign p V2 V2 y) (by simp) (sqrt_run p full y hy t)

theorem convert_sim {f live : Live} {p d o} {c} (h : trFp lab f live (.convert p d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.convert p d o) s) : FSim A lab Rd Wr live (.convert p d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  refine vec_sim (res := fun s y => merge p.other false (xmm s d) fun _ => convert (lane p y 0)) (fun _ _ _ => rfl)
    h1 hl (.fcvt p V1 y :: vecBack p.other false (.x d) V1) ?_ hr hx fun hy t ht => ?_
  · exact dst_append (c := [.fcvt p V1 y]) (by simp [Writes, V.dst]) (back_dst _ _ _ _)
  · rw [← ht]
    refine back_after (code := [.fcvt p V1 y]) (by simp) ⟨VKeep.write _ (by simp), fun i hi h0 => ?_⟩
    exact (congrArg (lane _ · i) (write_same ..)).trans (lane_fill hi h0)

theorem sel_sim {f live : Live} {g n al d o} {c} (h : trFp lab f live (.sel g n al d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.sel g n al d o) s) : FSim A lab Rd Wr live (.sel g n al d o) c s b := by
  have gen {c' y} (h1 : vecSrc lab n o = some (c', y)) (hl : live.sub f = true) :
      FSim A lab Rd Wr live (.sel g n al d o) (c' ++ (selCode g (.x d) y).map I.v) s b :=
    vec_sim (res := fun s y => g.eval (xmm s d) y) (fun _ _ _ => rfl) h1 hl _ (sel_dst _ _ _) hr hx fun hy t ht => by
      obtain ⟨k1, k2⟩ := sel_run g (.x d) y (.x d) hy t
      exact ⟨k1.mono (by simp), by rw [k2, ht]⟩
  cases o with
  | reg x =>
    obtain ⟨hl, h⟩ := fkeep_some h
    cases h
    exact gen (c' := []) rfl hl
  | mem a =>
    unfold trFp at h
    dsimp only at h
    split at h
    · rename_i hg; subst hg
      obtain ⟨hl, h⟩ := fkeep_some h
      obtain ⟨⟨c', r, off⟩, he, rfl⟩ := Option.map_eq_some_iff.mp h
      have ok : VSrc.Ok lab (.mem a) := vecAddr_ok he
      obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
      obtain ⟨⟨h5, h6⟩, _⟩ := allP_vread hL ok (n := n) (al := al)
        (next := fun y => next (setXmm s d (Sel.src.eval (xmm s d) y))) hx
      obtain ⟨a1, h1, h2, h3, h4⟩ := vecAddr_steps (A := A) (Rd := Rd) (Wr := Wr) he hr.rel.reg
      obtain ⟨i, hi⟩ := Option.isSome_iff_exists.mp h6
      have r1 : RelF f s ⟨a1, b.v⟩ := ⟨hr.rel.keep (h3.mono (by simp)) h4, hr.vec,
        fun hv => (congrArg (·.v) h4).trans (hr.pf hv)⟩
      refine ⟨setXmm s d (vecOf n.bytes i), VState.write ⟨a1, b.v⟩ (.vec (.x d) (vecOf n.bytes i)),
        (steps_lift h1 b.v).append ⟨_, ⟨?_, i, ?_, rfl⟩, rfl⟩,
        (r1.setXmm (S := []) (by simp) (VKeep.write _ (by simp)) (write_same ..)).weaken hl, fun hL Rd Wr Ex post q next h => ?_⟩
      · dsimp only; rw [h2]; exact h5
      · dsimp only; rw [h2, h3.mem, hr.rel.mem]; exact hi
      · have := (allP_vread hL ok (n := n) (al := al)
          (next := fun y => next (setXmm s d (Sel.src.eval (xmm s d) y))) h).2
        rw [src_eval, VSrc.val, hi] at this
        exact this
    · obtain ⟨hl, h⟩ := fkeep_some h
      obtain ⟨c', y, h1, rfl⟩ := src_map h
      exact gen h1 hl

/-! ## Stores -/

theorem vecTo_high {n : MSize} (hn : n ≠ .b16) (v w : BitVec 128) :
    vecTo n.bytes (ofLanes .d fun k => if k = 0 then lane .d v 1 else lane .d w k) = vecTo n.bytes (v >>> 64) := by
  unfold vecTo
  refine congrArg _ (BitVec.eq_of_getLsbD_eq fun j hj => ?_)
  have hj : j < 64 := by cases n <;> simp only [MSize.bytes] at hj <;> first | omega | exact absurd rfl hn
  rw [BitVec.getLsbD_setWidth, BitVec.getLsbD_setWidth]
  have e : ∀ x : BitVec 128, x.getLsbD j = (lane .d x 0).getLsbD j := fun x => by
    rw [lane_bit .d _ _ _ hj, Nat.zero_mul, Nat.zero_add]
  rw [e, lane_ofLanes .d _ (by decide), if_pos rfl, lane_bit .d _ _ _ hj, BitVec.getLsbD_ushiftRight]
  rw [show 1 * Prec.d.bits + j = 64 + j from by show 1 * 64 + j = _; omega]

/-- The state after a store of the low bytes of `v`. -/
def storeX (A : String → Int64) (s : XData) (n : MSize) (a : AddrExpr) (v : BitVec 128) : XData :=
  { s with dmem := Mem.storeInt s.dmem (ea A s.regs a) n.bytes (vecTo n.bytes v) }

theorem store_sim {f live : Live} {n al hi a x} {c} (h : trFp lab f live (.store n al hi a x) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.store n al hi a x) s) : FSim A lab Rd Wr live (.store n al hi a x) c s b := by
  unfold trFp at h
  dsimp only at h
  split at h
  · cases h
  rename_i hn
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨⟨c', r, off⟩, he, rfl⟩ := Option.map_eq_some_iff.mp h
  have ok : AddrOk lab a := vecAddr_ok he
  have key [L : Labels] (hL : Agree A lab L) {Rd Wr Ex post q next} (hx : AllP Rd Wr Ex post (XFp.interp (.store n al hi a x) s q next)) :
      BytesIn Wr (ea A s.regs a) (UInt64.ofNat n.bytes) ∧ (Mem.loadInt s.dmem (ea A s.regs a) n.bytes).isSome ∧
        AllP Rd Wr Ex post (next (storeX A s n a (if hi then xmm s x >>> 64 else xmm s x))) := by
    simp only [XFp.interp, ea_eq hL ok] at hx
    split at hx
    · cases hx
    · rw [allP_write] at hx
      obtain ⟨h1, h2⟩ := hx
      split at h2
      · rename_i i hi; exact ⟨h1, by rw [hi]; rfl, h2⟩
      · cases h2
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  obtain ⟨h5, h6, _⟩ := key hL hx
  obtain ⟨a1, h1, h2, h3, h4⟩ := vecAddr_steps (A := A) (Rd := Rd) (Wr := Wr) he hr.rel.reg
  have r1 : RelF f s ⟨a1, b.v⟩ := ⟨hr.rel.keep (h3.mono (by simp)) h4, hr.vec, fun hv => (congrArg (·.v) h4).trans (hr.pf hv)⟩
  have hm : a1.mem = s.dmem := h3.mem.trans hr.rel.mem
  have fin (v' : VReg → BitVec 128) (y : VReg) (hv : ∀ i, v' (.x i) = b.v (.x i))
      (e : vecTo n.bytes (v' y) = vecTo n.bytes (if hi then xmm s x >>> 64 else xmm s x)) :
      ∃ b', I.Step A Rd Wr (.v (.st n y r off)) ⟨a1, v'⟩ b' ∧ RelF live (storeX A s n a (if hi then xmm s x >>> 64 else xmm s x)) b' := by
    refine ⟨_, ⟨?_, ?_, rfl⟩, ?_⟩
    · dsimp only; rw [h2]; exact h5
    · dsimp only; rw [h2, hm]; exact h6
    · refine ⟨⟨r1.rel.reg, ?_, r1.rel.fl.sub hl, r1.rel.df⟩, fun i => (hv i).trans (r1.vec i), r1.pf.sub hl⟩
      show Mem.storeInt a1.mem (a1.reg r + off.vec n) n.bytes (vecTo n.bytes (v' y)) = _
      rw [h2, hm, e]; rfl
  cases hi with
  | false =>
    obtain ⟨b', k1, k2⟩ := fin b.v (.x x) (fun _ => rfl) (by rw [hr.vec]; rfl)
    exact ⟨_, b', (steps_lift h1 b.v).append ⟨_, k1, rfl⟩, k2, fun hL Rd Wr Ex post q next h => (key hL h).2.2⟩
  | true =>
    obtain ⟨b', k1, k2⟩ := fin (V.exec ⟨a1, b.v⟩ (.ins .d V1 0 (.x x) 1)).v V1 (fun i => write_other _ _ (by simp)) (by
      refine (congrArg (vecTo n.bytes) (write_same ..)).trans ?_
      refine (vecTo_high (fun e => hn ⟨rfl, e⟩) _ _).trans ?_
      dsimp only; rw [hr.vec]; rfl)
    exact ⟨_, b', (steps_lift h1 b.v).append ⟨_, rfl, _, k1, rfl⟩, k2, fun hL Rd Wr Ex post q next h => (key hL h).2.2⟩

/-! ## Comparisons with flags -/

theorem comi_flags {p : Prec} (x y : BitVec p.bits) {live : Live} (hs : (live.sf || live.of) = false) :
    let u := fcmpFlags x y
    let v := if u.v then (⟨false, true, false, true⟩ : Kraken.AArch64.StatusFlags) else fcmpFlags x y
    FRel live (comiFlags x y) v ∧ PfRel live (comiFlags x y) v := by
  simp only [Bool.or_eq_false_iff] at hs
  have h1 : feq x y = true → flt x y = false := by
    simp only [feq, flt, Bool.and_eq_true, Bool.and_eq_false_iff, beq_iff_eq, decide_eq_false_iff_not]
    intro h; right; omega
  dsimp only
  unfold fcmpFlags comiFlags
  cases hu : unordered x y <;> cases he : feq x y <;> cases hl : flt x y <;>
    simp_all <;> exact ⟨⟨by simp, by simp, by simp [hs], by simp [hs]⟩, by simp [PfRel]⟩

theorem comi_sim {f live : Live} {p a o} {c} (h : trFp lab f live (.comi p a o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.comi p a o) s) : FSim A lab Rd Wr live (.comi p a o) c s b := by
  unfold trFp at h
  dsimp only at h
  split at h
  · cases h
  rename_i hs
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  have ok := vecSrc_ok h1
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  obtain ⟨hrd, _⟩ := allP_vread hL ok (n := opSize p false) (al := false)
    (next := fun y => next { s with status := comiFlags (lane p (xmm s a) 0) (lane p y 0) }) hx
  obtain ⟨b1, k1, k2, k3, k4⟩ := vecSrc_steps (Wr := Wr) h1 hr hrd
  refine ⟨{ s with status := comiFlags (lane p (xmm s a) 0) (lane p (o.val A (opSize p false) s) 0) }, _,
    k1.append ⟨_, rfl, _, rfl, rfl⟩, ?_, fun hL Rd Wr Ex post q next h => (allP_vread hL ok (n := opSize p false) (al := false)
      (next := fun y => next { s with status := comiFlags (lane p (xmm s a) 0) (lane p y 0) }) h).2⟩
  obtain ⟨e1, e2⟩ := comi_flags (lane p (xmm s a) 0) (lane p (o.val A (opSize p false) s) 0) (live := live) (by simpa using hs)
  rw [← k3, ← k2.vec a] at e1 e2 ⊢
  exact ⟨⟨k2.rel.reg, k2.rel.mem, e1, k2.rel.df⟩, k2.vec, e2⟩

/-! ## General registers -/

theorem sw_sw {n : Nat} (hn : n ≤ 64) (v : BitVec n) : (v.setWidth 64).setWidth n = v := by
  apply BitVec.eq_of_toNat_eq
  have := v.isLt
  have : 2 ^ n ≤ 2 ^ 64 := Nat.pow_le_pow_right (by decide) hn
  simp only [BitVec.toNat_setWidth]
  rw [Nat.mod_eq_of_lt (a := v.toNat) (by omega), Nat.mod_eq_of_lt (by omega)]

theorem w_le (w : RegWidth) : w.bits ≤ 64 := by cases w <;> decide

theorem scr_ne {q : Reg64} {r : XReg} (h : r ∈ scr) : gpr q ≠ r := fun e => gpr_scr q (e ▸ h)

/-- The value in the register at the end. -/
theorem toInt_eq (r : Rnd) (w : RegWidth) (x : BitVec p.bits) :
    let k := w.bits - 1
    (Whole.of r x).arm w.bits true + (Whole.of r x).arm w.bits false >>> k +
        ((mask p (isNaN x)).setWidth 64).setWidth w.bits <<< k = (Whole.of r x).x86 w.bits := by
  dsimp only
  have hw : w.bits = 32 ∨ w.bits = 64 := by cases w <;> simp
  cases h : isNaN x with
  | true =>
    rw [whole_nan r x h, sat_nan, sat_nan]
    cases p <;> cases w <;> decide
  | false =>
    rw [sat_eq hw _ (whole_num r x h)]
    simp [mask]

theorem toInt_run (r : Rnd) (w : RegWidth) (d : Reg64) (y : VReg) (hy : Src y) (t : VState) :
    let t' := run A (toIntCode p r w (gpr d) y) t
    (∀ i, t'.v (.x i) = t.v (.x i)) ∧ t'.a.fl = t.a.fl ∧ t'.a.mem = t.a.mem ∧
      (∀ q, q ≠ d → t'.a.reg (gpr q) = t.a.reg (gpr q)) ∧
      t'.a.reg (gpr d) = ((Whole.of r (lane p (t.v y) 0)).x86 w.bits).setWidth 64 := by
  let u : VReg → BitVec 128 := (vrun [.cm .eq p V1 y y, .not V1 V1] t).v
  let a1 := t.a.set T2 ((lane p (u V1) 0).setWidth 64)
  let a2 := a1.set TS (((Whole.of r (lane p (u y) 0)).arm w.bits true).setWidth 64)
  let a3 := a2.set T1 (((Whole.of r (lane p (u y) 0)).arm w.bits false).setWidth 64)
  let a4 := a3.set T1 ((a3.gw w (.reg T1) >>> (w.bits - 1)).setWidth 64)
  let a5 := a4.set T2 ((a4.gw w (.reg T2) <<< (w.bits - 1)).setWidth 64)
  let a6 := a5.set TS ((a5.gw w (.reg TS) + a5.gw w (.reg T1)).setWidth 64)
  let a7 := a6.set (gpr d) ((a6.gw w (.reg TS) + a6.gw w (.reg T2)).setWidth 64)
  have e : run A (toIntCode p r w (gpr d) y) t = ⟨a7, u⟩ := rfl
  have uy : u y = t.v y := (write_other _ _ hy.ne1).trans (write_other _ _ hy.ne1)
  have um : lane p (u V1) 0 = mask p (isNaN (lane p (t.v y) 0)) :=
    (not_lane (c := [.cm .eq p V1 y y]) (top_lt p) (cm_lane .eq p V1 y y t (top_lt p))).trans (by
      rw [Cmp.eval, feq_self, Bool.not_not])
  dsimp only
  rw [e]
  refine ⟨fun i => ?_, rfl, rfl, fun q hq => ?_, ?_⟩
  · have h := (vkeep (S := [V1]) [.cm .eq p V1 y y, .not V1 V1] (by simp [V.dst]) t).v (.x i) (by simp)
    exact h
  · refine (set_other _ _ fun e => hq (gpr_inj.mp e)).trans ?_
    refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := T2) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
    refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
    exact set_other _ _ (scr_ne (r := T2) (by simp))
  · refine (set_same ..).trans (congrArg _ ?_)
    have n1 : T2 ≠ TS := by decide
    have n2 : T2 ≠ T1 := by decide
    have n3 : TS ≠ T1 := by decide
    have n4 : T1 ≠ T2 := by decide
    have n5 : TS ≠ T2 := by decide
    simp only [a6, a5, a4, a3, a2, a1, AState.gw, get_reg, set_same, set_other _ _ n1, set_other _ _ n2, set_other _ _ n3,
      set_other _ _ n4, set_other _ _ n5, sw_sw (w_le w), uy, um]
    exact toInt_eq r w _

theorem toInt_sim {f live : Live} {p r w d o} {c} (h : trFp lab f live (.toInt p r w d o) = some c) {s b} (hr : RelF f s b)
    (hx : FRuns A lab Rd Wr (.toInt p r w d o) s) : FSim A lab Rd Wr live (.toInt p r w d o) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨c', y, h1, rfl⟩ := src_map h
  have ok := vecSrc_ok h1
  have key [L : Labels] (hL : Agree A lab L) {Rd Wr Ex post q next} (hx : AllP Rd Wr Ex post (XFp.interp (.toInt p r w d o) s q next)) :=
    allP_vread hL ok (n := opSize p false) (al := false)
      (next := fun y => next (X86Arm.setGpr s w d ((Whole.of r (lane p y 0)).x86 w.bits))) hx
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  obtain ⟨b1, k1, k2, k3, k4⟩ := vecSrc_steps (Wr := Wr) h1 hr (key hL hx).1
  obtain ⟨e1, e2, e3, e4, e5⟩ := toInt_run (A := A) (p := p) r w d y k4 b1
  exact ⟨_, _, k1.append (run_steps' (by cases w <;> rfl) b1), (k2.setGpr e1 e2 e3 e4 (by rw [e5, k3])).weaken hl,
    fun hL Rd Wr Ex post q next h => (key hL h).2⟩

theorem ofInt_sim {f live : Live} {p : Prec} {w : Width} {d} {o : RegOrMem w} {c} (h : trFp lab f live (.ofInt p d o) = some c) {s b}
    (hr : RelF f s b) (hx : FRuns A lab Rd Wr (.ofInt p d o) s) : FSim A lab Rd Wr live (.ofInt p d o) c s b := by
  unfold trFp at h
  dsimp only at h
  split at h
  · cases h
  rename_i hw
  obtain ⟨hl, h⟩ := fkeep_some h
  obtain ⟨l, h1, rfl⟩ := Option.map_eq_some_iff.mp h
  have ok := fetch_ok h1
  have key [L : Labels] (hL : Agree A lab L) {Rd Wr Ex post q next} (hx : AllP Rd Wr Ex post (XFp.interp (.ofInt p d o) s q next)) :=
    (allP_rm hL ok s q (fun v s => next (X86Arm.setXmm s d (merge p false (xmm s d) fun _ => X86Arm.ofInt p v.toInt)))).mp hx
  obtain ⟨L, hL, Ex, post, q, next, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, k4, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr.rel (key hL hx).1 (by simp)
  have r1 : RelF f s ⟨a1, b.v⟩ := ⟨hr.rel.keep (k3.mono (by simp)) k4, hr.vec, fun hv => (congrArg (·.v) k4).trans (hr.pf hv)⟩
  have e : ((a1.reg l.reg).setWidth (rw w).bits).toInt = (rmVal A s o).toInt := by
    rw [← k2]; cases w <;> first | rfl | exact absurd rfl hw
  obtain ⟨j1, j2⟩ := back_after (p := p) (full := false) (d := d) (r := V1) (by simp) (code := [.scvtf p (rw w) V1 (.reg l.reg)])
    (t := ⟨a1, b.v⟩) (f := fun _ => ofInt p (rmVal A s o).toInt) ⟨VKeep.write _ (by simp), fun i hi h0 => by
      refine (congrArg (lane _ · i) (write_same ..)).trans ((lane_fill hi h0).trans ?_)
      exact congrArg _ e⟩
  exact ⟨_, _, (steps_lift k1 b.v).append (run_vsteps (.scvtf p (rw w) V1 (.reg l.reg) :: vecBack p false (.x d) V1)
      (dst_append (c := [.scvtf p (rw w) V1 (.reg l.reg)]) (by simp [Writes, V.dst]) (back_dst _ _ _ _)) _),
    (r1.setXmm (by simp) j1 (j2.trans (by dsimp only; rw [hr.vec]))).weaken hl, fun hL Rd Wr Ex post q next h => (key hL h).2⟩

theorem ofGpr_sim {f live : Live} {w d x} {c} (h : trFp lab f live (.ofGpr w d x) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.ofGpr w d x) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  cases h
  refine ⟨_, _, ⟨_, rfl, rfl⟩, (hr.setXmm (S := []) (d := d) (v := ((s.regs.get64 x).setWidth w.bits).setWidth 128) (by simp) (VKeep.write _ (by simp)) ?_).weaken hl,
    fun hL Rd Wr Ex post q next h => h⟩
  refine (write_same ..).trans ?_
  show (((b.a.reg (gpr x)).setWidth _).setWidth 128) = _
  rw [hr.rel.reg]
  cases w <;> rfl

theorem toGpr_sim {f live : Live} {w d x} {c} (h : trFp lab f live (.toGpr w d x) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.toGpr w d x) c s b := by
  obtain ⟨hl, h⟩ := fkeep_some h
  cases h
  have g (v : BitVec w.bits) (hv : v = (xmm s x).setWidth w.bits) :
      RelF live (X86Arm.setGpr s w d ((xmm s x).setWidth w.bits)) ⟨b.a.set (gpr d) (v.setWidth 64), b.v⟩ :=
    RelF.weaken (f := f) (hv ▸ hr.setGpr (b' := ⟨b.a.set (gpr d) (v.setWidth 64), b.v⟩) (fun _ => rfl) rfl rfl
      (fun q hq => set_other _ _ fun e => hq (gpr_inj.mp e)) (set_same ..)) hl
  cases w with
  | W32 => exact ⟨_, _, ⟨_, rfl, rfl⟩, g (lane .s (b.v (.x x)) 0) (by rw [hr.vec]; rfl), fun hL Rd Wr Ex post q next h => h⟩
  | W64 => exact ⟨_, _, ⟨_, rfl, rfl⟩, g (lane .d (b.v (.x x)) 0) (by rw [hr.vec]; rfl), fun hL Rd Wr Ex post q next h => h⟩

theorem bit63 (x : BitVec 64) : x >>> 63 = (BitVec.ofBool x.msb).setWidth 64 := by
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, BitVec.msb_eq_decide]
  have := x.isLt
  by_cases h : 2 ^ 63 ≤ x.toNat
  · simp only [Nat.reduceSub, h, decide_true]; show _ = 1; omega
  · simp only [Nat.reduceSub, h, decide_false]; show _ = 0; omega

theorem bit31 (x : BitVec 32) : x.setWidth 64 >>> 31 = (BitVec.ofBool x.msb).setWidth 64 := by
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow, BitVec.msb_eq_decide, BitVec.toNat_setWidth]
  have := x.isLt
  rw [Nat.mod_eq_of_lt (by omega)]
  by_cases h : 2 ^ 31 ≤ x.toNat
  · simp only [Nat.reduceSub, h, decide_true]; show _ = 1; omega
  · simp only [Nat.reduceSub, h, decide_false]; show _ = 0; omega

theorem signs_sim {f live : Live} {p d x} {c} (h : trFp lab f live (.signs p d x) = some c) {s b} (hr : RelF f s b) :
    FSim A lab Rd Wr live (.signs p d x) c s b := by
  have n1 : T1 ≠ TS := by decide
  have n2 : TS ≠ T1 := by decide
  have n3 : T2 ≠ TS := by decide
  have n4 : T2 ≠ T1 := by decide
  have n5 : T1 ≠ T2 := by decide
  have n6 : TS ≠ T2 := by decide
  have n7 : TD ≠ TS := by decide
  have n8 : TD ≠ T1 := by decide
  have n9 : TD ≠ T2 := by decide
  have m1 : TS ≠ TD := by decide
  have m2 : T1 ≠ TD := by decide
  have m3 : T2 ≠ TD := by decide
  cases p with
  | d =>
    obtain ⟨hl, h⟩ := fkeep_some h
    cases h
    refine ⟨_, _, run_steps' rfl b, RelF.weaken (f := f) ?_ hl, fun hL Rd Wr Ex post q next h => h⟩
    refine hr.setGpr (fun _ => rfl) rfl rfl (fun q hq => ?_) ?_
    · refine (set_other _ _ fun e => hq (gpr_inj.mp e)).trans ?_
      refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
      exact set_other _ _ (scr_ne (r := TS) (by simp))
    · refine (set_same ..).trans ?_
      simp only [I.exec, V.exec, V.res, VState.write, M.exec, get_reg, set_same, set_other _ _ n1, set_other _ _ n2, gw64,
        BitVec.setWidth_eq, hr.vec]
      show (lane .d (xmm s x) 0).setWidth 64 >>> 63 + ((lane .d (xmm s x) 1).setWidth 64 >>> 63) <<< 1 = _
      rw [BitVec.setWidth_eq, BitVec.setWidth_eq, bit63, bit63]
      simp
  | s =>
    obtain ⟨hl, h⟩ := fkeep_some h
    cases h
    refine ⟨_, _, run_steps' rfl b, RelF.weaken (f := f) ?_ hl, fun hL Rd Wr Ex post q next h => h⟩
    refine hr.setGpr (fun _ => rfl) rfl rfl (fun q hq => ?_) ?_
    · refine (set_other _ _ fun e => hq (gpr_inj.mp e)).trans ?_
      refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := TD) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := T2) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := TS) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := TD) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := T2) (by simp))).trans ?_
      refine (set_other _ _ (scr_ne (r := T1) (by simp))).trans ?_
      exact set_other _ _ (scr_ne (r := TS) (by simp))
    · refine (set_same ..).trans ?_
      simp only [I.exec, V.exec, V.res, VState.write, M.exec, get_reg, set_same, set_other _ _ n1, set_other _ _ n2,
        set_other _ _ n3, set_other _ _ n4, set_other _ _ n5, set_other _ _ n6, set_other _ _ n7, set_other _ _ n8,
        set_other _ _ n9, set_other _ _ m1, set_other _ _ m2, set_other _ _ m3, gw64, BitVec.setWidth_eq, hr.vec]
      show (lane .s (xmm s x) 0).setWidth 64 >>> 31 + ((lane .s (xmm s x) 1).setWidth 64 >>> 31) <<< 1 +
        ((lane .s (xmm s x) 2).setWidth 64 >>> 31) <<< 2 + ((lane .s (xmm s x) 3).setWidth 64 >>> 31) <<< 3 = _
      rw [bit31, bit31, bit31, bit31]
      simp

/-- **The simulation of an instruction for floating point.** -/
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

end X86Arm
