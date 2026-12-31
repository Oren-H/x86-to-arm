import X86Arm.Indirect
import X86Arm.Loop

/-!
# The translated program

**The main theorem** is `translate_sound`. Take any placement of the translated program in memory with instructions of
four bytes. There are two placements of the x86-64 program, with the same addresses for the labels without live flags
and the same data in memory, such that: if the x86-64 program, started at such a label, reaches `post1` in the first
placement and `post2` in the second, on every path, without a fault and with every access inside `Rd` and `Wr`, then the
AArch64 program, started there from a state with the same registers and memory, reaches a state that belongs to an x86-64
state with `post1` or `post2`, on every path, without a fault and with every access inside `Rd` and `Wr`; and it runs
nothing but its own instructions.
-/

namespace X86Arm

open Kraken (Directive Program Layout WellFormedLayout Sized Label Labels label! ZeroSizePrefix)

section
variable {L : LabelLive} {p : List (Live × XDir)} {bs : List (List ADir)}
variable [l : WellFormedLayout (Instr := AIns) (Const := Kraken.AArch64.ConstExpr) bs.flatten]
variable {Rd Wr : Nat → Prop} {Ex1 Ex2 : Std.Rco Int64 → Prop} {mid1 mid2 : Kraken.X64.MachineState → Prop}
variable {l1 l2 : Labels}

/-- **One directive of positive size.** -/
theorem dir_next (h4 : Four bs.flatten) (h : trBlocks L p = some bs)
    (hl : LabAt L p bs l1 l2 (arm bs).toExecutable.labels) {m : Nat} {d : XDir} (hd : (prog p)[m]? = some d)
    (hlab : ∀ n, d ≠ .label n) (hne : ax p bs 1 m ≠ ax p bs 1 (m + 1))
    (hbytes : ∀ b, d = .byteArray b → b.size ≠ 0) (hword : ∀ n e, d = .word n e → n ≠ 0)
    {s : XData} {t : VData} (hr : RelV (liveAt p m) s t)
    (x1 : One l1 Rd Wr Ex1 mid1 d (ax p bs 1 m) (ax p bs 1 (m + 1)) s)
    (x2 : One l2 Rd Wr Ex2 mid2 d (ax p bs 2 m) (ax p bs 2 (m + 1)) s) :
    Next Rd Wr p bs mid1 mid2 t (aa bs m) := by
  obtain ⟨f, hk⟩ := prog_get hd
  have hlt := (List.getElem?_eq_some_iff.mp hk).1
  rw [liveAt_get hk] at hr
  obtain ⟨b, hb, ht⟩ := (trBlocks_get h).2 m f d hk
  unfold trDir at ht
  split at ht
  · exact absurd rfl (hlab _)
  · rename_i c
    have : c.isEmpty = false := by simpa [ByteArray.isEmpty] using hbytes _ rfl
    simp [One, dirInterp, this, AllP] at x1
  · rename_i n e
    have : (n == 0) = false := by simpa using hword _ _ rfl
    simp [One, dirInterp, this, AllP] at x1
  · split at ht
    · rename_i a h1
      have : (ax p bs 1 m == ax p bs 1 (m + 1)) = false := by simpa using hne
      simp [One, dirInterp, h1.1, this, AllP] at x1
    · cases ht
  · split at ht
    · split at ht
      · rename_i u c t' hc hn
        split at ht
        · rename_i h1
          cases ht
          simp only [Bool.and_eq_true] at h1
          exact jcc_next hl hlt hc hn h1.1.1 h1.1.2 h1.2 hb hr x1 x2
        · cases ht
      · cases ht
    · split at ht
      · rename_i t' hn
        split at ht
        · rename_i h1; cases ht; exact jmp_next hl hn h1 hb hr x1 x2
        · cases ht
      · cases ht
    · split at ht
      · rename_i t' hn
        split at ht
        · rename_i h1; cases ht; exact call_next hl h4 hlt hn h1.1 h1.2 hb hr x1 x2
        · cases ht
      · cases ht
    · exact jumpInd_next hl ht hb hr x1 x2
    · exact jumpInd_next hl ht hb hr x1 x2
    · exact callInd_next hl h4 ht hb hr x1 x2
    · exact callInd_next hl h4 ht hb hr x1 x2
    · split at ht
      · rename_i h1; cases ht; exact rep_next h4 (movs_round _) rfl hlt h1 hb rfl hr (fun p next jmp => movs_eq hr.rel.df p next jmp) x1 x2
      · cases ht
    · split at ht
      · rename_i h1; cases ht; exact rep_next h4 (stos_round _) rfl hlt h1 hb rfl hr (fun p next jmp => stos_eq hr.rel.df p next jmp) x1 x2
      · cases ht
    · cases ht; exact ret_next hb hr x1 x2
    · simp only [Option.bind_eq_some_iff] at ht
      obtain ⟨c, h1, ht⟩ := ht
      split at ht
      · cases ht
      · rename_i h2
        cases ht
        simp only [Bool.or_eq_true, not_or, Bool.not_eq_true', Bool.not_eq_true, Bool.not_eq_false] at h2
        exact op_next hl hlt hb h1 h2.2 hr x1 x2
  · simp only [Option.bind_eq_some_iff] at ht
    obtain ⟨c, h1, ht⟩ := ht
    split at ht
    · cases ht
    · cases ht
      exact fp_next hl hlt hb h1 hr x1 x2
  · simp only [Option.bind_eq_some_iff] at ht
    obtain ⟨c, h1, ht⟩ := ht
    split at ht
    · cases ht
    · cases ht
      exact atomic_next hl hlt hb h1 hr x1 x2
  · cases ht

/-- **States that belong together**: the x86-64 state has `post1` and is in the run `E2`, or has `post2` and is in the
run `E1`. -/
def Match (p : List (Live × XDir)) (bs : List (List ADir))
    [WellFormedLayout (Instr := AIns) (Const := Kraken.AArch64.ConstExpr) bs.flatten]
    (post1 post2 E1 E2 : Kraken.X64.MachineState → Prop) (t : Kraken.MachineState VData) : Prop :=
  ∃ g s v1 v2, At p bs g v1 v2 t.pc ∧ RelV g s t.data ∧
    (post1 ⟨s, v1⟩ ∧ E2 ⟨s, v2⟩ ∨ post2 ⟨s, v2⟩ ∧ E1 ⟨s, v1⟩)

theorem ax_inj (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none) {c c' : Nat} (hc : c ≤ 2)
    (hc' : c' ≤ 2) {j k : Nat} (hj : j ≤ p.length) (hk : k ≤ p.length) (e : ax p bs c j = ax p bs c' k) :
    pos p bs c j = pos p bs c' k := by
  have b1 : pos p bs c j < 2 ^ 64 := by
    rw [← place_before h4 h h0 hc hj]
    letI := placeWf h4 h h0 c hc
    exact Program.sizeBefore_lt (prog p) j
  have b2 : pos p bs c' k < 2 ^ 64 := by
    rw [← place_before h4 h h0 hc' hk]
    letI := placeWf h4 h h0 c' hc'
    exact Program.sizeBefore_lt (prog p) k
  unfold ax at e
  generalize pos p bs c j = x at *
  generalize pos p bs c' k = y at *
  grind

/-- **One step of both runs**: the address of one of them has nothing to run, or both steps mean one on AArch64. -/
theorem step_next (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none)
    {s : XData} {v1 v2 v3 : Int64} (h1 : letI := placeWf h4 h h0 1 (by omega);
      stepX Rd Wr Ex1 (prog p).toExecutable ⟨s, v1⟩ mid1)
    (h2 : letI := placeWf h4 h h0 2 (by omega); stepX Rd Wr Ex2 (prog p).toExecutable ⟨s, v2⟩ mid2)
    {g : Live} {t : VData} (ha : At p bs g v1 v2 v3) (hr : RelV g s t) :
    (letI := placeWf h4 h h0 1 (by omega); ZeroSizePrefix ((prog p).toExecutable.directivesAtAddress v1) []) ∨
    (letI := placeWf h4 h h0 2 (by omega); ZeroSizePrefix ((prog p).toExecutable.directivesAtAddress v2) []) ∨
    Next Rd Wr p bs mid1 mid2 t v3 := by
  rcases (letI := placeWf h4 h h0 1 (by omega); dirs_at (prog p) v1) with hs | ⟨m, d, hm, zm, em⟩
  · exact .inl hs
  rcases (letI := placeWf h4 h h0 2 (by omega); dirs_at (prog p) v2) with hs | ⟨n, d', hn, zn, en⟩
  · exact .inr (.inl hs)
  refine .inr (.inr ?_)
  obtain ⟨f, km⟩ := prog_get hm
  obtain ⟨f', kn⟩ := prog_get hn
  have lm := (List.getElem?_eq_some_iff.mp km).1
  have ln := (List.getElem?_eq_some_iff.mp kn).1
  have em' := (ax_eq h4 h h0 (c := 1) (by omega) (Nat.le_of_lt lm)).symm.trans em
  have en' := (ax_eq h4 h h0 (c := 2) (by omega) (Nat.le_of_lt ln)).symm.trans en
  have zm' : pos p bs 1 m < pos p bs 1 (m + 1) := by
    rw [place_size h4 h (by omega) km]; exact Nat.lt_add_of_pos_right zm
  have zn' : pos p bs 2 n < pos p bs 2 (n + 1) := by
    rw [place_size h4 h (by omega) kn]; exact Nat.lt_add_of_pos_right zn
  have key : m = n ∧ g = liveAt p m ∧ v3 = aa bs m := by
    have ha' := ha
    generalize v1 = w at ha' em'
    cases ha' with
    | dir k hk =>
      obtain ⟨a1, a2, a3⟩ := same_sized h4 h hk lm ln
        (ax_inj h4 h h0 (by omega) (by omega) hk (Nat.le_of_lt lm) em'.symm) zm'
        (ax_inj h4 h h0 (by omega) (by omega) hk (Nat.le_of_lt ln) en'.symm) zn'
      exact ⟨a1, a3.symm, by unfold aa; rw [a2]⟩
    | any =>
      obtain ⟨a1, a2⟩ := meet_sized h4 h lm ln zm' zn'
        (ax_inj h4 h h0 (by omega) (by omega) (Nat.le_of_lt lm) (Nat.le_of_lt ln) (em'.trans en'.symm))
      exact ⟨a1, a2.symm, by rw [← em', ax_clean a2]⟩
  obtain ⟨rfl, rfl, rfl⟩ := key
  have hdd : d' = d := Option.some.inj (hn.symm.trans hm)
  subst hdd
  subst em
  subst en
  have x1 := (letI := placeWf h4 h h0 1 (by omega); stepX_at hm zm h1)
  have x2 := (letI := placeWf h4 h h0 2 (by omega); stepX_at hm zn h2)
  have q1 := ax_eq h4 h h0 (c := 1) (by omega) (Nat.le_of_lt lm)
  have q2 := ax_eq h4 h h0 (c := 2) (by omega) (Nat.le_of_lt lm)
  have q1' := ax_eq h4 h h0 (c := 1) (by omega) (k := m + 1) lm
  have q2' := ax_eq h4 h h0 (c := 2) (by omega) (k := m + 1) lm
  rw [q1, q1'] at x1
  rw [q2, q2'] at x2
  have sz : ∀ e, (prog p)[m]? = some e → (∀ n, e ≠ .label n) ∧ (∀ b, e = .byteArray b → b.size ≠ 0) ∧
      (∀ n c, e = .word n c → n ≠ 0) := by
    intro e he
    unfold Layout.size at zm
    rw [he] at zm
    refine ⟨?_, ?_, ?_⟩
    · rintro n rfl; exact Nat.lt_irrefl _ zm
    · rintro b rfl; exact Nat.ne_of_gt zm
    · rintro n c rfl; exact Nat.ne_of_gt zm
  obtain ⟨s1, s2, s3⟩ := sz _ hm
  exact dir_next h4 h (fun n f hn => label_at h4 h h0 hn) hm s1
    (fun e => Nat.ne_of_lt zm' (ax_inj h4 h h0 (by omega) (by omega) (Nat.le_of_lt lm) lm e)) s2 s3 hr x1 x2

/-- **The runs.** -/
theorem runs (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none)
    {post1 post2 : Kraken.X64.MachineState → Prop} {x : Kraken.X64.MachineState}
    (r1 : letI := placeWf h4 h h0 1 (by omega); Eventually (stepX Rd Wr Ex1 (prog p).toExecutable) post1 x)
    {v2 v3 : Int64} (r2 : letI := placeWf h4 h h0 2 (by omega);
      Eventually (stepX Rd Wr Ex2 (prog p).toExecutable) post2 ⟨x.data, v2⟩)
    {g : Live} {t : VData} (ha : At p bs g x.pc v2 v3) (hr : RelV g x.data t) :
    RunA Rd Wr bs (Match p bs post1 post2
      (letI := placeWf h4 h h0 1 (by omega); Eventually (stepX Rd Wr Ex1 (prog p).toExecutable) post1)
      (letI := placeWf h4 h h0 2 (by omega); Eventually (stepX Rd Wr Ex2 (prog p).toExecutable) post2)) ⟨t, v3⟩ := by
  induction r1 generalizing v2 v3 g t with
  | done x hp => exact .done _ ⟨g, x.data, x.pc, v2, ha, hr, .inl ⟨hp, r2⟩⟩
  | step x mid1 h1 h1' ih =>
    have r2' := r2
    cases r2 with
    | done _ hp => exact .done _ ⟨g, x.data, x.pc, v2, ha, hr, .inr ⟨hp, .step _ _ h1 h1'⟩⟩
    | step _ mid2 h2 h2' =>
      rcases step_next h4 h h0 (s := x.data) (v1 := x.pc) h1 h2 ha hr with hs | hs |
        ⟨g', s', t', w1, w2, w3, b1, b2, b3, b4, b5⟩
      · exact .done _ ⟨g, x.data, x.pc, v2, ha, hr, .inl
          ⟨(letI := placeWf h4 h h0 1 (by omega); stuck_post hs (.step _ _ h1 h1')), r2'⟩⟩
      · exact .done _ ⟨g, x.data, x.pc, v2, ha, hr, .inr
          ⟨(letI := placeWf h4 h h0 2 (by omega); stuck_post hs r2'), .step _ _ h1 h1'⟩⟩
      · exact b5 _ (ih _ b3 (h2' _ b4) b1 b2)

end

/-! ## The main theorem -/

/-- The AArch64 state `t` belongs to the x86-64 state `s`, with `v1` and `v2` as its program counters in the two
placements, and `s` has `post1` or `post2`: the registers, the memory and the flags in `g` agree, and the program
counters agree or, where a flag is live, lie inside the program. -/
structure Shows (q : AProg) [Layout q] (post1 post2 : Kraken.X64.MachineState → Prop) (t : Kraken.MachineState VData)
    (g : Live) (s : XData) (v1 v2 : Int64) : Prop where
  rel : RelV g s t.data
  post : post1 ⟨s, v1⟩ ∨ post2 ⟨s, v2⟩
  pc : v1 = t.pc ∧ v2 = t.pc ∨ g ≠ .none ∧ Inside q v1 ∧ Inside q v2 ∧ Inside q t.pc

section
variable {L : LabelLive} {p : List (Live × XDir)} {bs : List (List ADir)}
variable [l : WellFormedLayout (Instr := AIns) (Const := Kraken.AArch64.ConstExpr) bs.flatten]

omit l in
theorem block_first {L : LabelLive} {f f' : Live} {i} {b : List ADir} (h : trDir L f f' (.instr i) = some b) :
    ∃ x, b[0]? = some (.instr x) := by
  cases trDir_shape h with
  | instr h0 hi =>
    obtain ⟨y, hy⟩ : ∃ y, b[0]? = some y := ⟨_, List.getElem?_eq_getElem (List.length_pos_iff.mpr h0)⟩
    obtain ⟨x, rfl⟩ := hi y (List.mem_of_getElem? hy)
    exact ⟨x, hy⟩

/-- Where a flag is live, an instruction follows. -/
theorem live_instr (h4 : Four bs.flatten) (h : trBlocks L p = some bs) {k : Nat} (hk : k ≤ p.length)
    (hf : liveAt p k ≠ .none) : ∃ i x, (arm bs)[i]? = some (.instr x) ∧ (arm bs).toExecutable.sizeBefore i = off bs k := by
  obtain ⟨n, hn⟩ : ∃ n, p.length - k = n := ⟨_, rfl⟩
  induction n generalizing k with
  | zero => exact absurd (liveAt_end (by omega)) hf
  | succ n ih =>
    obtain ⟨⟨f, d⟩, hx⟩ : ∃ x, p[k]? = some x := ⟨_, List.getElem?_eq_getElem (by omega)⟩
    rcases off_succ h4 h hx with ⟨i, n, rfl, _, _⟩ | ⟨n, _, h1, e⟩ | ⟨h1, _⟩
    · obtain ⟨b, hb, ht⟩ := (trBlocks_get h).2 k f _ hx
      obtain ⟨x, hx⟩ := block_first ht
      exact ⟨_, x, flatten_get hb hx, rfl⟩
    · obtain ⟨i, x, h2, h3⟩ := ih (k := k + 1) (by omega) (by rw [← h1, ← liveAt_get hx]; exact hf) (by omega)
      exact ⟨i, x, h2, h3.trans e⟩
    · exact absurd ((liveAt_get hx).trans h1) hf

theorem live_inside (h4 : Four bs.flatten) (h : trBlocks L p = some bs) {k : Nat} (hk : k ≤ p.length)
    (hf : liveAt p k ≠ .none) :
    Inside (arm bs) (ax p bs 1 k) ∧ Inside (arm bs) (ax p bs 2 k) ∧ Inside (arm bs) (aa bs k) := by
  obtain ⟨i, x, hx, e⟩ := live_instr h4 h hk hf
  have hz : l.size i = 4 := by unfold Layout.size; rw [hx]; exact h4 _ _ hx
  have key (n : Nat) (hn : n < 4) : Inside (arm bs) (l.start + .ofNat (off bs k + n)) := by
    refine ⟨i, n, fun a f h => (nomatch hx.symm.trans h), by omega, ?_⟩
    show _ = l.start + .ofNat ((arm bs).toExecutable.sizeBefore i) + .ofNat n
    rw [e]
    apply Int64.toBitVec_inj.mp
    simp [BitVec.add_assoc]
  refine ⟨?_, ?_, key 0 (by omega)⟩ <;> simp only [ax, pos, shift, hf, ite_false] <;> exact key _ (by omega)

theorem Match.shows (h4 : Four bs.flatten) (h : trBlocks L p = some bs) {post1 post2 E1 E2 t}
    (hm : Match p bs post1 post2 E1 E2 t) : ∃ g s v1 v2, Shows (arm bs) post1 post2 t g s v1 v2 := by
  obtain ⟨d, v⟩ := t
  obtain ⟨g, s, v1, v2, ha, hr, hp⟩ := hm
  refine ⟨g, s, v1, v2, hr, hp.imp And.left And.left, ?_⟩
  dsimp only at ha ⊢
  cases ha with
  | any => exact .inl ⟨rfl, rfl⟩
  | dir k hk =>
    by_cases hf : liveAt p k = .none
    · exact .inl ⟨ax_clean hf, ax_clean hf⟩
    · exact .inr ⟨hf, live_inside h4 h hk hf⟩

/-- **From an address outside of the AArch64 program the x86-64 program gets nowhere**: nothing of it starts there, or a
gap between two sections, where a step would be a fault. -/
theorem outside_step (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none) {c : Nat}
    (hc : c ≤ 2) {ra : Int64} (ho : ¬ Inside (arm bs) ra) {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {s : XData}
    {post : Kraken.X64.MachineState → Prop} (hs : letI := placeWf h4 h h0 c hc;
      stepX Rd Wr Ex (prog p).toExecutable ⟨s, ra⟩ post) : post ⟨s, ra⟩ := by
  letI := placeWf h4 h h0 c hc
  rcases dirs_at (prog p) ra with hz | ⟨m, d, hm, zm, em⟩
  · exact stepX_stuck hz hs
  exfalso
  obtain ⟨f, km⟩ := prog_get hm
  have lm := (List.getElem?_eq_some_iff.mp km).1
  have em' := (ax_eq h4 h h0 (c := c) hc (Nat.le_of_lt lm)).symm.trans em
  by_cases hf : liveAt p m = .none
  · obtain ⟨b, hb, ht⟩ := (trBlocks_get h).2 m f d km
    -- the first directive of the block is at the same address
    have key {y : ADir} (hy : b[0]? = some y) (hn : ∀ a f, y ≠ .align a f)
        (hz : 0 < l.size (idx bs m)) : False := by
      have hq := flatten_get hb hy
      refine ho ⟨idx bs m, 0, fun a f h => hn a f (Option.some.inj (hq.symm.trans h)), hz, ?_⟩
      rw [← em', ax_clean hf]
      show aa bs m = aa bs m + 0
      simp
    have sz {y : ADir} (hy : b[0]? = some y) : (arm bs)[idx bs m]? = some y := flatten_get hb hy
    unfold Layout.size at zm
    rw [hm] at zm
    generalize hs' : trDir_shape ht = sh
    clear hs'
    cases sh with
    | instr h0 hi =>
      obtain ⟨x, hx⟩ := block_first ht
      refine key hx (by simp) ?_
      unfold Layout.size
      rw [sz hx]
      exact l.instrSize_pos _
    | label => exact Nat.lt_irrefl _ zm
    | bytes =>
      refine key rfl (by simp) ?_
      unfold Layout.size
      rw [sz rfl]; exact zm
    | word =>
      refine key rfl (by simp) ?_
      unfold Layout.size
      rw [sz rfl]; exact zm
    | align h1 h2 =>
      have hz : 0 < (place p bs c).size m := by unfold Layout.size; rw [hm]; exact zm
      have hs := stepX_at hm hz (em ▸ hs)
      have hne : (prog p).toExecutable.addrOf m ≠ (prog p).toExecutable.addrOf (m + 1) := by
        rw [ax_eq h4 h h0 hc (Nat.le_of_lt lm), ax_eq h4 h h0 hc (k := m + 1) lm]
        intro e
        have e1 := ax_inj h4 h h0 hc hc (j := m) (k := m + 1) (Nat.le_of_lt lm) lm e
        have e2 := place_size h4 h hc km
        omega
      unfold trDir at ht
      split at ht <;> simp_all [dirInterp, AllP]
  · have hi := live_inside h4 h (Nat.le_of_lt lm) hf
    rcases show c = 0 ∨ c = 1 ∨ c = 2 by omega with rfl | rfl | rfl
    · exact ho (em' ▸ by
        have : ax p bs 0 m = aa bs m := by unfold ax aa pos shift; simp
        rw [this]; exact hi.2.2)
    · exact ho (em' ▸ hi.1)
    · exact ho (em' ▸ hi.2.1)

/-- **Both runs return, or neither**: a return address outside the program is the end of both. -/
theorem runs_return (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none)
    {Rd Wr : Nat → Prop} {Ex1 Ex2 : Std.Rco Int64 → Prop} {Q1 Q2 : XData → Prop} {ra : Int64}
    (ho : ¬ Inside (arm bs) ra) {s : XData} {v1 v2 v3 : Int64}
    (r1 : letI := placeWf h4 h h0 1 (by omega);
      Eventually (stepX Rd Wr Ex1 (prog p).toExecutable) (fun x => x.pc = ra ∧ Q1 x.data) ⟨s, v1⟩)
    (r2 : letI := placeWf h4 h h0 2 (by omega);
      Eventually (stepX Rd Wr Ex2 (prog p).toExecutable) (fun x => x.pc = ra ∧ Q2 x.data) ⟨s, v2⟩)
    {g : Live} {t : VData} (ha : At p bs g v1 v2 v3) (hr : RelV g s t) :
    RunA Rd Wr bs (fun t' => t'.pc = ra ∧ ∃ s', RelV .none s' t'.data ∧ Q1 s' ∧ Q2 s') ⟨t, v3⟩ := by
  refine eventually_weaken _ _ _ _ ?_ (runs h4 h h0 r1 r2 ha hr)
  intro t' hm
  obtain ⟨g', s', w1, w2, ha', hr', hp'⟩ := hm
  have key : (w1 = ra ∨ w2 = ra) → w1 = ra ∧ w2 = ra ∧ t'.pc = ra := by
    intro hw
    obtain ⟨d, v⟩ := t'
    dsimp only at ha' ⊢
    cases ha' with
    | any => rcases hw with rfl | rfl <;> exact ⟨rfl, rfl, rfl⟩
    | dir k hk =>
      by_cases hf : liveAt p k = .none
      · rw [ax_clean hf, ax_clean hf] at *
        rcases hw with rfl | rfl <;> exact ⟨rfl, rfl, rfl⟩
      · obtain ⟨i1, i2, _⟩ := live_inside h4 h hk hf
        exact absurd (hw.elim (fun e => e ▸ i1) (fun e => e ▸ i2)) ho
  have stay (c : Nat) (hc : c ≤ 2) {Ex} {post : Kraken.X64.MachineState → Prop}
      (e : letI := placeWf h4 h h0 c hc; Eventually (stepX Rd Wr Ex (prog p).toExecutable) post ⟨s', ra⟩) : post ⟨s', ra⟩ :=
    @stay_post _ _ _ (letI := placeWf h4 h h0 c hc; (prog p).toExecutable) s' ra
      (fun _ hs => outside_step h4 h h0 hc ho hs) post e
  rcases hp' with ⟨⟨e, q1⟩, e2⟩ | ⟨⟨e, q2⟩, e1⟩
  · obtain ⟨_, k2, k3⟩ := key (.inl e)
    subst k2
    exact ⟨k3, s', hr'.weaken (sub_none _), q1,
      (stay 2 (by omega) e2).2⟩
  · obtain ⟨k1, _, k3⟩ := key (.inr e)
    subst k1
    exact ⟨k3, s', hr'.weaken (sub_none _),
      (stay 1 (by omega) e1).2, q2⟩

end

/-- **The translation is correct.** `P1` and `P2` are two placements of the x86-64 program. -/
theorem translate_sound {L : LabelLive} {p : List (Live × XDir)} {q : AProg} (h : translate L p = some q)
    [l : WellFormedLayout q] (h4 : Four q) :
    ∃ P1 P2 : WellFormedLayout (prog p),
      -- a label without live flags has the same address in all three placements
      (∀ n, L n = some .none →
        @Labels.label! (letI := P1; (prog p).toExecutable.labels) n = @Labels.label! q.toExecutable.labels n ∧
        @Labels.label! (letI := P2; (prog p).toExecutable.labels) n = @Labels.label! q.toExecutable.labels n) ∧
      -- the data of the x86-64 program is in memory wherever that of the AArch64 program is
      (∀ m, DataA q m → (letI := P1; DataX (prog p) m) ∧ (letI := P2; DataX (prog p) m)) ∧
      ∀ (Rd Wr : Nat → Prop) (Ex1 Ex2 : Std.Rco Int64 → Prop) (post1 post2 : Kraken.X64.MachineState → Prop)
        (n : Label) (s : XData) (t : VData), L n = some .none → RelV .none s t →
        (letI := P1; Eventually (stepX Rd Wr Ex1 (prog p).toExecutable) post1
          ⟨s, @Labels.label! (prog p).toExecutable.labels n⟩) →
        (letI := P2; Eventually (stepX Rd Wr Ex2 (prog p).toExecutable) post2
          ⟨s, @Labels.label! (prog p).toExecutable.labels n⟩) →
        Eventually (stepA Rd Wr (ExecIn q) q.toExecutable) (fun t' => ∃ g s' v1 v2, Shows q post1 post2 t' g s' v1 v2)
          ⟨t, @Labels.label! q.toExecutable.labels n⟩ := by
  unfold translate at h
  split at h
  · rename_i h0
    obtain ⟨bs, hbs, rfl⟩ := Option.map_eq_some_iff.mp h
    have hl := fun n hn => LabAt.clean (fun n f hn => label_at h4 hbs h0 hn) (n := n) hn
    refine ⟨placeWf h4 hbs h0 1 (by omega), placeWf h4 hbs h0 2 (by omega), hl, fun m hm =>
      ⟨data_place h4 hbs h0 _ (fun n hn => (hl n hn).1) hm, data_place h4 hbs h0 _ (fun n hn => (hl n hn).2) hm⟩, ?_⟩
    intro Rd Wr Ex1 Ex2 post1 post2 n s t hn hr r1 r2
    obtain ⟨g, hg, ha⟩ := label_at h4 hbs h0 hn
    have : g = .none := by simpa using hg
    subst this
    exact eventually_trans _ _ _ _ (runs h4 hbs h0 r1 r2 ha hr) fun _ hm => .done _ (hm.shows h4 hbs)
  · cases h

/-- Placements as the theorem asks for them exist: every instruction takes four bytes, and an `.align` takes `al`. -/
@[instance_reducible]
def fourLayout (q : AProg) (start : Int64) (al : Nat → Nat) (hl : (Program.labels q).Nodup)
    (hs : @Program.size _ _ q { start := start, instrSize := fun _ => 4, instrSize_pos := by simp, alignSize := al } <
      2 ^ 64) : WellFormedLayout q :=
  { start := start, instrSize := fun _ => 4, instrSize_pos := by simp, alignSize := al, no_overflow := hs,
    unique_labels := hl }

theorem fourLayout_four (q : AProg) (start al hl hs) : @Four q (fourLayout q start al hl hs).toLayout := fun _ _ _ => rfl

/-- **A call that returns.** If the x86-64 program, started at the label `n` in either placement, gets to `ra`, which
is no address inside the AArch64 program, with `Q` of its registers and memory, then so does the AArch64 program. -/
theorem translate_returns {L : LabelLive} {p : List (Live × XDir)} {q : AProg} (h : translate L p = some q)
    [l : WellFormedLayout q] (h4 : Four q) :
    ∃ P1 P2 : WellFormedLayout (prog p),
      (∀ n, L n = some .none →
        @Labels.label! (letI := P1; (prog p).toExecutable.labels) n = @Labels.label! q.toExecutable.labels n ∧
        @Labels.label! (letI := P2; (prog p).toExecutable.labels) n = @Labels.label! q.toExecutable.labels n) ∧
      -- the data of the x86-64 program is in memory wherever that of the AArch64 program is
      (∀ m, DataA q m → (letI := P1; DataX (prog p) m) ∧ (letI := P2; DataX (prog p) m)) ∧
      ∀ (Rd Wr : Nat → Prop) (Ex1 Ex2 : Std.Rco Int64 → Prop) (Q : XData → Prop) (ra : Int64) (n : Label) (s : XData)
        (t : VData), L n = some .none → RelV .none s t → ¬ Inside q ra →
        (letI := P1; Eventually (stepX Rd Wr Ex1 (prog p).toExecutable) (fun s' => s'.pc = ra ∧ Q s'.data)
          ⟨s, @Labels.label! (prog p).toExecutable.labels n⟩) →
        (letI := P2; Eventually (stepX Rd Wr Ex2 (prog p).toExecutable) (fun s' => s'.pc = ra ∧ Q s'.data)
          ⟨s, @Labels.label! (prog p).toExecutable.labels n⟩) →
        Eventually (stepA Rd Wr (ExecIn q) q.toExecutable)
          (fun t' => t'.pc = ra ∧ ∃ s', RelV .none s' t'.data ∧ Q s')
          ⟨t, @Labels.label! q.toExecutable.labels n⟩ := by
  obtain ⟨P1, P2, hl, hd, hs⟩ := translate_sound h h4
  refine ⟨P1, P2, hl, hd, fun Rd Wr Ex1 Ex2 Q ra n s t hn hr ho r1 r2 =>
    eventually_trans _ _ _ _ (hs Rd Wr Ex1 Ex2 _ _ n s t hn hr r1 r2) ?_⟩
  rintro t' ⟨g, s', v1, v2, hr, hp, hpc⟩
  refine .done _ ⟨?_, s', hr.weaken (sub_none g), hp.elim And.right And.right⟩
  rcases hpc with ⟨e1, e2⟩ | ⟨_, i1, i2, _⟩
  · exact hp.elim (fun h => e1.symm.trans h.1) (fun h => e2.symm.trans h.1)
  · exact absurd (hp.elim (fun h => h.1 ▸ i1) (fun h => h.1 ▸ i2)) ho

end X86Arm
