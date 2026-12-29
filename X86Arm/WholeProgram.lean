import X86Arm.Program

/-!
# The theorem about what the command line runs

`x86arm` (`Main.lean`) reads assembly files, finds the live flags with `analyse`, which nobody has to trust, and runs
`translateProgram`. `translateProgram_returns` is the theorem about its answer, without a side condition on the
annotation: a wrong one is refused.
-/

namespace X86Arm

open Kraken (Program Layout WellFormedLayout Label Labels label!)

/-- Each directive with the flags that are live before it. -/
def annotate (live : Nat → Live) : List XDir → Nat → List (Live × XDir)
  | [], _ => []
  | d :: ds, k => (live k, d) :: annotate live ds (k + 1)

theorem annotate_snd (live : Nat → Live) (ds : List XDir) (k : Nat) : (annotate live ds k).map Prod.snd = ds := by
  induction ds generalizing k with
  | nil => rfl
  | cons d ds ih => simp [annotate, ih]

/-- **The AArch64 program of the x86-64 program `p`**, which may be called at the labels `entries`: there no flag may be
live. `live` and `L` are the live flags at each directive and at each label. -/
def translateProgram (live : Nat → Live) (L : LabelLive) (entries : List Label) (p : XProg) : Option AProg :=
  if entries.all fun n => L n = some .none then translate L (annotate live p 0) else none

/-- **A call of the translated program does what the call of the x86-64 program does.** Let `q` lie anywhere in memory,
with four bytes for each instruction. Then there are two placements of `p` such that, for every entry `n`: if `p`, called
at `n` in either placement, gets to the return address `ra` with `Q` of its registers and memory, on every path, without
a fault and with no access of memory outside `Rd` and `Wr`, then so does `q`, called at `n` with the same registers and
memory (`Rel`), and it runs nothing but its own instructions.

The memory is one for both. The data of `p`, for which a proof about `p` will ask, is in it when the data of `q` is: a
table of differences of labels holds the same numbers in both (`DataX`, `DataA` in `X86Arm/Indirect.lean`). -/
theorem translateProgram_returns {live : Nat → Live} {L : LabelLive} {entries : List Label} {p : XProg} {q : AProg}
    (h : translateProgram live L entries p = some q) [l : WellFormedLayout q] (h4 : Four q) :
    ∃ P1 P2 : WellFormedLayout p, (∀ m, DataA q m → (letI := P1; DataX p m) ∧ (letI := P2; DataX p m)) ∧ ∀ n ∈ entries,
      ∀ (Rd Wr : Nat → Prop) (Ex1 Ex2 : Std.Rco Int64 → Prop) (Q : XData → Prop) (ra : Int64) (s : XData) (t : AData),
        Rel .none s (abs t) → ¬ Inside q ra →
        (letI := P1; Eventually (stepX Rd Wr Ex1 p.toExecutable) (fun s' => s'.pc = ra ∧ Q s'.data)
          ⟨s, @Labels.label! p.toExecutable.labels n⟩) →
        (letI := P2; Eventually (stepX Rd Wr Ex2 p.toExecutable) (fun s' => s'.pc = ra ∧ Q s'.data)
          ⟨s, @Labels.label! p.toExecutable.labels n⟩) →
        Eventually (stepA Rd Wr (ExecIn q) q.toExecutable)
          (fun t' => t'.pc = ra ∧ ∃ s', Rel .none s' (abs t'.data) ∧ Q s')
          ⟨t, @Labels.label! q.toExecutable.labels n⟩ := by
  unfold translateProgram at h
  split at h
  · rename_i he
    have hp : prog (annotate live p 0) = p := annotate_snd live p 0
    generalize annotate live p 0 = a at h hp
    subst hp
    obtain ⟨P1, P2, _, hd, hr⟩ := translate_returns h h4
    refine ⟨P1, P2, hd, fun n hn Rd Wr Ex1 Ex2 Q ra s t => ?_⟩
    exact hr Rd Wr Ex1 Ex2 Q ra n s t (by simpa using List.all_eq_true.mp he n hn)
  · cases h

#print axioms translate_sound
#print axioms translate_returns
#print axioms translateProgram_returns

end X86Arm
