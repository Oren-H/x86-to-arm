import X86Arm.WholeProgram

/-!
# Programs that call a library

`translateProgram_returns` ends where a program leaves its own code. Here a program may call functions that are not part
of it, such as those of the C library. A call of one is a single step on both sides: `Lib` says what the x86-64 library
does, and `Lib.Implemented`, **an assumption**, that the AArch64 library behind its adapters does the same.
`translateProgram_returns_lib` is the theorem.

`W` is the world outside of registers and memory, for example what has been printed so far. The theorem says that both
programs leave the same one.
-/

namespace X86Arm

open Kraken (Program Layout WellFormedLayout Label Labels label! ZeroSizePrefix)

/-- An x86-64 library, by the addresses at which its functions are called. -/
structure Lib (W : Type) where
  /-- Here a function of the library starts. -/
  entry : Int64 → Prop
  /-- What the function there needs of the registers, the memory and the world, not to go wrong. -/
  pre : Int64 → XData → W → Prop
  /-- What it may lead to: registers, memory, the address where the program goes on, and the world. Where the library
  promises nothing, such as in the registers that it does not keep, there are many answers; after `exit` there may be
  none. -/
  res : Int64 → XData → W → Kraken.X64.MachineState → W → Prop

variable {W : Type}

/-- One step of an x86-64 program with a library. -/
def stepXL (lib : Lib W) (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop) (e : Kraken.X64.Executable)
    (x : Kraken.X64.MachineState × W) (post : Kraken.X64.MachineState × W → Prop) : Prop :=
  (lib.entry x.1.pc ∧ lib.pre x.1.pc x.1.data x.2 ∧
    ∀ y w, lib.res x.1.pc x.1.data x.2 y w → post (y, w)) ∨
  (¬ lib.entry x.1.pc ∧ stepX Rd Wr Ex e x.1 fun y => post (y, x.2))

/-- An AArch64 library: a call from this state leads, on every path, to a state with that property. -/
abbrev LibA (W : Type) := Kraken.AArch64.MachineState × W → (Kraken.AArch64.MachineState × W → Prop) → Prop

/-- One step of an AArch64 program with a library that is called at the addresses `entry`. -/
def stepAL (entry : Int64 → Prop) (A : LibA W) (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
    (e : Kraken.AArch64.Executable) (x : Kraken.AArch64.MachineState × W)
    (post : Kraken.AArch64.MachineState × W → Prop) : Prop :=
  (entry x.1.pc ∧ A x post) ∨ (¬ entry x.1.pc ∧ stepA Rd Wr Ex e x.1 fun y => post (y, x.2))

/-- **What is assumed of the AArch64 library and its adapters.** Called with the registers and the memory of an x86-64
state in which the x86-64 function may be called, it ends with the registers and the memory of a state in which the
x86-64 function may end, goes on at the same address, and leaves the same world. -/
def Lib.Implemented (lib : Lib W) (A : LibA W) : Prop :=
  ∀ (v : Int64) (s : XData) (t : AData) (w : W) (post : Kraken.AArch64.MachineState × W → Prop),
    lib.entry v → lib.pre v s w → Rel .none s (abs t) →
    (∀ y w' t', lib.res v s w y w' → Rel .none y.data (abs t'.data) → t'.pc = y.pc → post (t', w')) → A (⟨t, v⟩, w) post

/-! ## Steps without the library -/

theorem stepA_stuck {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {q : AProg} [l : WellFormedLayout q] {t : AData}
    {v : Int64} (h : ZeroSizePrefix (q.toExecutable.directivesAtAddress v) []) {post}
    (hs : stepA Rd Wr Ex q.toExecutable ⟨t, v⟩ post) : post ⟨t, v⟩ := by
  unfold stepA Kraken.AArch64.Executable.step at hs
  dsimp only at hs
  rw [Kraken.AArch64.Directives.interp_directivesAtAddress_of_zeroSizePrefix h] at hs
  exact hs

/-- No `.align 0`, which may take room and not be a fault. -/
def NoZeroAlign (q : AProg) : Prop := ∀ (i a : Nat) (f : Option Nat), q[i]? = some (.align a f) → (a == 0) = false

/-- From an address outside of the program it gets nowhere. -/
theorem stepA_outside {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {q : AProg} [l : WellFormedLayout q] {t : AData}
    {v : Int64} (hq : NoZeroAlign q) (ho : ¬ Inside q v) {post}
    (hs : stepA Rd Wr Ex q.toExecutable ⟨t, v⟩ post) : post ⟨t, v⟩ := by
  rcases dirs_at q v with hz | ⟨m, d, hm, zm, em⟩
  · exact stepA_stuck hz hs
  exfalso
  by_cases hd : ∃ a f, d = .align a f
  · obtain ⟨a, f, rfl⟩ := hd
    subst em
    unfold stepA Kraken.AArch64.Executable.step at hs
    dsimp only at hs
    rw [Kraken.AArch64.Directives.interp_directivesAtAddress_of_zeroSizePrefix
      (Program.directivesAtAddress_addrOf q hm zm)] at hs
    have hc : q.toExecutable.program[m]? = some {directive := .align a f, size := l.size m} := by
      rw [Layout.apply_getElem?, hm]; rfl
    have hne : (q.toExecutable.addrOf m == q.toExecutable.addrOf m + .ofNat (l.size m)) = false := by
      have h1 := size_eq q hm
      have h2 := Program.sizeBefore_lt q (m + 1)
      have h1 : Kraken.Executable.sizeBefore (Program.toExecutable q) (m + 1) =
        Kraken.Executable.sizeBefore (Program.toExecutable q) m + l.size m := h1
      generalize l.size m = x at *
      generalize q.toExecutable.addrOf m = y at *
      have : x < 2 ^ 64 := by omega
      simp only [beq_eq_false_iff_ne]
      grind
    simp only [Kraken.AArch64.Directives.interp, Kraken.AArch64.Directive.interp, hq m a f hm] at hs
    rw [hne] at hs
    cases f <;> simp [AllP] at hs
  · refine ho ⟨m, 0, fun a f h => hd ⟨a, f, Option.some.inj (hm.symm.trans h)⟩, zm, ?_⟩
    rw [← em]
    show _ = _ + (0 : Int64)
    simp

theorem noZeroAlign {L : LabelLive} {p : List (Live × XDir)} {bs : List (List ADir)} (h : trBlocks L p = some bs) :
    NoZeroAlign bs.flatten := by
  intro i a f hi
  obtain ⟨b, hb, hx⟩ := List.mem_flatten.mp (List.mem_of_getElem? hi)
  obtain ⟨k, hk⟩ := List.mem_iff_getElem?.mp hb
  have hlt := (List.getElem?_eq_some_iff.mp hk).1
  rw [(trBlocks_get h).1] at hlt
  obtain ⟨b', hb', ht⟩ := (trBlocks_get h).2 k _ _ (List.getElem?_eq_getElem hlt)
  cases hk.symm.trans hb'
  generalize p[k].2 = d at ht
  cases trDir_shape ht with
  | instr _ hi => obtain ⟨y, hy⟩ := hi _ hx; cases hy
  | align =>
    simp only [List.mem_singleton] at hx
    cases hx
    unfold trDir at ht
    split at ht <;> simp_all
  | _ => simp at hx

/-- A run of the AArch64 program's own steps is one of the program with the library. -/
theorem lift_run {entry : Int64 → Prop} {A : LibA W} {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {q : AProg}
    [l : WellFormedLayout q] (hq : NoZeroAlign q) (he : ∀ v, entry v → ¬ Inside q v)
    {P : Kraken.AArch64.MachineState → Prop}
    {t : Kraken.AArch64.MachineState} (w : W) (h : Eventually (stepA Rd Wr Ex q.toExecutable) P t) :
    Eventually (stepAL entry A Rd Wr Ex q.toExecutable) (fun x => P x.1 ∧ x.2 = w) (t, w) := by
  induction h with
  | done _ h => exact .done _ ⟨h, rfl⟩
  | step t mid h _ ih =>
    by_cases hv : entry t.pc
    · exact ih t (stepA_outside hq (he _ hv) h)
    · refine .step _ (fun x => mid x.1 ∧ x.2 = w) (.inr ⟨hv, ?_⟩) ?_
      · simpa using h
      · rintro ⟨y, _⟩ ⟨hy, rfl⟩; exact ih y hy

theorem stay_post_lib {lib : Lib W} {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {e : Kraken.X64.Executable}
    {s : XData} {v : Int64} {w : W} (h : ∀ post, stepX Rd Wr Ex e ⟨s, v⟩ post → post ⟨s, v⟩) (hv : ¬ lib.entry v) {post}
    (hs : Eventually (stepXL lib Rd Wr Ex e) post (⟨s, v⟩, w)) : post (⟨s, v⟩, w) := by
  generalize hx : ((⟨s, v⟩, w) : Kraken.X64.MachineState × W) = x at hs
  induction hs with
  | done _ h => exact h
  | step y mid hm _ ih =>
    subst hx
    rcases hm with ⟨he, _⟩ | ⟨_, hm⟩
    · exact absurd he hv
    · exact ih _ (h _ hm) rfl

/-! ## The runs -/

section
variable {L : LabelLive} {p : List (Live × XDir)} {bs : List (List ADir)}
variable [l : WellFormedLayout (Instr := AInstr) (Const := Kraken.AArch64.ConstExpr) bs.flatten]
variable {Rd Wr : Nat → Prop} {Ex1 Ex2 : Std.Rco Int64 → Prop}

/-- An address outside of the program is the same one in all three runs. -/
theorem At.outside (h4 : Four bs.flatten) (h : trBlocks L p = some bs) {O : Int64 → Prop}
    (ho : ∀ v, O v → ¬ Inside (arm bs) v) {g : Live} {v1 v2 v3 : Int64} (ha : At p bs g v1 v2 v3)
    (hv : O v1 ∨ O v2 ∨ O v3) : v1 = v3 ∧ v2 = v3 := by
  cases ha with
  | any => exact ⟨rfl, rfl⟩
  | dir k hk =>
    by_cases hf : liveAt p k = .none
    · exact ⟨ax_clean hf, ax_clean hf⟩
    · obtain ⟨i1, i2, i3⟩ := live_inside h4 h hk hf
      rcases hv with hv | hv | hv
      · exact absurd i1 (ho _ hv)
      · exact absurd i2 (ho _ hv)
      · exact absurd i3 (ho _ hv)

/-- **Both runs return, or neither.** -/
theorem runs_return_lib (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none)
    {lib : Lib W} {A : LibA W} (hA : lib.Implemented A) (he : ∀ v, lib.entry v → ¬ Inside (arm bs) v)
    {Q : XData → W → Prop} {ra : Int64} (ho : ¬ Inside (arm bs) ra) (hra : ¬ lib.entry ra)
    {x : Kraken.X64.MachineState × W}
    (r1 : letI := placeWf h4 h h0 1 (by omega);
      Eventually (stepXL lib Rd Wr Ex1 (prog p).toExecutable) (fun x => x.1.pc = ra ∧ Q x.1.data x.2) x)
    {v2 v3 : Int64} (r2 : letI := placeWf h4 h h0 2 (by omega);
      Eventually (stepXL lib Rd Wr Ex2 (prog p).toExecutable) (fun x => x.1.pc = ra ∧ Q x.1.data x.2) (⟨x.1.data, v2⟩, x.2))
    {g : Live} {t : AData} (ha : At p bs g x.1.pc v2 v3) (hr : Rel g x.1.data (abs t)) :
    Eventually (stepAL lib.entry A Rd Wr (ExecIn (arm bs)) (arm bs).toExecutable)
      (fun x' => x'.1.pc = ra ∧ ∃ s', Rel .none s' (abs x'.1.data) ∧ Q s' x'.2) (⟨t, v3⟩, x.2) := by
  -- where one run is at the return address, so are the others
  have fin {s : XData} {w : W} {v1 v2 v3 : Int64} {g : Live} {t : AData} (ha : At p bs g v1 v2 v3) (hr : Rel g s (abs t))
      (hv : v1 = ra ∨ v2 = ra) (hq : Q s w) :
      Eventually (stepAL lib.entry A Rd Wr (ExecIn (arm bs)) (arm bs).toExecutable)
        (fun x' => x'.1.pc = ra ∧ ∃ s', Rel .none s' (abs x'.1.data) ∧ Q s' x'.2) (⟨t, v3⟩, w) := by
    obtain ⟨e1, e2⟩ := ha.outside h4 h (O := (· = ra)) (by rintro _ rfl; exact ho) (hv.imp_right .inl)
    exact .done _ ⟨by rcases hv with rfl | rfl <;> simp [e1, e2], s, hr.weaken (sub_none _), hq⟩
  induction r1 generalizing v2 v3 g t with
  | done x hp => exact fin ha hr (.inl hp.1) hp.2
  | step x mid1 h1 h1' ih =>
    have r2' := r2
    cases r2 with
    | done _ hp => exact fin ha hr (.inr hp.1) hp.2
    | step _ mid2 h2 h2' =>
      by_cases hv : lib.entry x.1.pc ∨ lib.entry v2 ∨ lib.entry v3
      · -- a call of the library, in all three runs
        obtain ⟨e1, e2⟩ := ha.outside h4 h he hv
        obtain ⟨⟨s, v⟩, w⟩ := x
        dsimp only at e1 e2 h1 h2 h1' h2' hv hr ih ⊢
        subst e1 e2
        have hv : lib.entry v2 := by simpa using hv
        obtain ⟨_, p1, m1⟩ := h1.resolve_right fun h => h.1 hv
        obtain ⟨_, _, m2⟩ := h2.resolve_right fun h => h.1 hv
        refine .step _ _ (.inl ⟨hv, hA v2 s t w _ hv p1 (hr.weaken (sub_none _)) ?_⟩) fun _ h => h
        rintro ⟨y, vy⟩ w' ⟨t', v'⟩ hy hr' rfl
        exact ih _ (m1 _ _ hy) (h2' _ (m2 _ _ hy)) (.any _) hr'
      · simp only [not_or] at hv
        obtain ⟨n1, n2, n3⟩ := hv
        obtain ⟨_, x1⟩ := h1.resolve_left fun h => n1 h.1
        obtain ⟨_, x2⟩ := h2.resolve_left fun h => n2 h.1
        rcases step_next h4 h h0 (s := x.1.data) (v1 := x.1.pc) x1 x2 ha hr with hs | hs |
          ⟨g', s', t', w1, w2, w3, b1, b2, b3, b4, b5⟩
        · have := (letI := placeWf h4 h h0 1 (by omega); stay_post_lib (fun _ => stepX_stuck hs) n1 (.step _ _ h1 h1'))
          exact fin ha hr (.inl this.1) this.2
        · have := (letI := placeWf h4 h h0 2 (by omega); stay_post_lib (fun _ => stepX_stuck hs) n2 r2')
          exact fin ha hr (.inr this.1) this.2
        · refine eventually_trans _ _ _ _ (lift_run (noZeroAlign h) he x.2 (b5 (· = ⟨t', w3⟩) (.done _ rfl))) ?_
          rintro ⟨_, _⟩ ⟨rfl, rfl⟩
          exact ih _ b3 (h2' _ b4) b1 b2

end

/-- **`translateProgram_returns` for programs that call a library.** Two premises are new. The functions of the library
lie outside of the program, and `ra` is none of them. And the AArch64 library does what the x86-64 library does
(`Lib.Implemented`): that is assumed, not proved.

A label that `p` calls and does not define stands for an address of which nothing is known, the same one on both sides
(`Kraken.unresolvedLabel`). A proof about `p` says with `lib` what is there. -/
theorem translateProgram_returns_lib {live : Nat → Live} {L : LabelLive} {entries : List Label} {p : XProg} {q : AProg}
    (h : translateProgram live L entries p = some q) [l : WellFormedLayout q] (h4 : Four q) :
    ∃ P1 P2 : WellFormedLayout p, (∀ m, DataA q m → (letI := P1; DataX p m) ∧ (letI := P2; DataX p m)) ∧
      ∀ (W : Type) (lib : Lib W) (A : LibA W), lib.Implemented A → (∀ v, lib.entry v → ¬ Inside q v) → ∀ n ∈ entries,
      ∀ (Rd Wr : Nat → Prop) (Ex1 Ex2 : Std.Rco Int64 → Prop) (Q : XData → W → Prop) (ra : Int64) (s : XData) (t : AData)
        (w : W), Rel .none s (abs t) → ¬ Inside q ra → ¬ lib.entry ra →
        (letI := P1; Eventually (stepXL lib Rd Wr Ex1 p.toExecutable) (fun x => x.1.pc = ra ∧ Q x.1.data x.2)
          (⟨s, @Labels.label! p.toExecutable.labels n⟩, w)) →
        (letI := P2; Eventually (stepXL lib Rd Wr Ex2 p.toExecutable) (fun x => x.1.pc = ra ∧ Q x.1.data x.2)
          (⟨s, @Labels.label! p.toExecutable.labels n⟩, w)) →
        Eventually (stepAL lib.entry A Rd Wr (ExecIn q) q.toExecutable)
          (fun x => x.1.pc = ra ∧ ∃ s', Rel .none s' (abs x.1.data) ∧ Q s' x.2)
          (⟨t, @Labels.label! q.toExecutable.labels n⟩, w) := by
  unfold translateProgram at h
  split at h
  · rename_i he
    have hp : prog (annotate live p 0) = p := annotate_snd live p 0
    generalize annotate live p 0 = a at h hp
    subst hp
    unfold translate at h
    split at h
    · rename_i h0
      obtain ⟨bs, hbs, rfl⟩ := Option.map_eq_some_iff.mp h
      have hl := fun n hn => LabAt.clean (fun n f hn => label_at h4 hbs h0 hn) (n := n) hn
      refine ⟨placeWf h4 hbs h0 1 (by omega), placeWf h4 hbs h0 2 (by omega), fun m hm =>
        ⟨data_place h4 hbs h0 _ (fun n hn => (hl n hn).1) hm, data_place h4 hbs h0 _ (fun n hn => (hl n hn).2) hm⟩, ?_⟩
      intro W lib A hA hent n hn Rd Wr Ex1 Ex2 Q ra s t w hr ho hra r1 r2
      obtain ⟨g, hg, ha⟩ := label_at h4 hbs h0 (n := n) (f := .none) (by simpa using List.all_eq_true.mp he n hn)
      have : g = .none := by simpa using hg
      subst this
      exact runs_return_lib h4 hbs h0 hA hent ho hra r1 r2 ha hr
    · cases h
  · cases h

#print axioms translateProgram_returns_lib

end X86Arm
