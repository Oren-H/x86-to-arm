import X86Arm.Op

/-!
# What the operations on integers leave alone

No operation of Kraken's on integers writes a vector register, and those in `keepsStatus` write no flag (`op_quiet`). On
AArch64 the same holds for the flags of a list of instructions (`steps_flags`).
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects MachineData undefined)

attribute [local instance] addr64

/-- `next`, but only from states with the vector registers of `s`, and with its flags if `k`. -/
def quiet_ (k : Bool) (s : XData) (next : XData → Effects) (s' : XData) : Effects :=
  if s'.zmms = s.zmms ∧ (k = false ∨ s'.status = s.status) then next s' else .unimplemented ""

section
variable {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop} {post : Kraken.X64.MachineState → Prop}

theorem allP_quiet {k s next s'} (h : AllP Rd Wr Ex post (quiet_ k s next s')) :
    (s'.zmms = s.zmms ∧ (k = true → s'.status = s.status)) ∧ AllP Rd Wr Ex post (next s') := by
  unfold quiet_ at h
  split at h
  · rename_i h1; exact ⟨⟨h1.1, fun hk => h1.2.resolve_left (by simp [hk])⟩, h⟩
  · cases h

theorem quiet_intro {k s} {next : XData → Effects} {s'} (h1 : s'.zmms = s.zmms) (h2 : k = false ∨ s'.status = s.status)
    (h : AllP Rd Wr Ex post (next s')) : AllP Rd Wr Ex post (quiet_ k s next s') := by
  unfold quiet_; rw [if_pos ⟨h1, h2⟩]; exact h

theorem load_mono {s : XData} {a w r r'} (H : ∀ v, AllP Rd Wr Ex post (r v s) → AllP Rd Wr Ex post (r' v s))
    (h : AllP Rd Wr Ex post (s.load a w r)) : AllP Rd Wr Ex post (s.load a w r') := by
  unfold MachineData.load at *
  rw [allP_read] at *
  refine ⟨h.1, ?_⟩
  have h := h.2
  split at h
  · exact H _ h
  · cases h

theorem store_mono {s : XData} {a w} {v : Width.type w} {n n'}
    (H : ∀ s', s'.zmms = s.zmms → s'.status = s.status → AllP Rd Wr Ex post (n s') → AllP Rd Wr Ex post (n' s'))
    (h : AllP Rd Wr Ex post (s.store a v n)) : AllP Rd Wr Ex post (s.store a v n') := by
  unfold MachineData.store at *
  rw [allP_write] at *
  refine ⟨h.1, ?_⟩
  have h := h.2
  split at h
  · exact H _ rfl rfl h
  · cases h

theorem rmw_mono {s : XData} {a w op} {r r' : Width.type w → XData → Effects}
    (H : ∀ v s', s'.zmms = s.zmms → s'.status = s.status → AllP Rd Wr Ex post (r v s') → AllP Rd Wr Ex post (r' v s'))
    (h : AllP Rd Wr Ex post (s.rmw a w op r)) : AllP Rd Wr Ex post (s.rmw a w op r') := by
  unfold MachineData.rmw Kraken.Effects.rmw at *
  simp only [allP_read, allP_write] at *
  refine ⟨h.1, h.2.1, ?_⟩
  have h := h.2.2
  split at h
  · split at h
    · exact H _ _ rfl rfl h
    · exact H _ _ rfl rfl h
  · cases h

variable [Labels]

theorem rm_mono {s : XData} {w} {o : RegOrMem w} {p r r'} (H : ∀ v, AllP Rd Wr Ex post (r v s) → AllP Rd Wr Ex post (r' v s))
    (h : AllP Rd Wr Ex post (o.interp s p r)) : AllP Rd Wr Ex post (o.interp s p r') := by
  cases o with
  | reg => exact H _ h
  | mem => exact load_mono H h

theorem operand_mono {s : XData} {w} {o : Operand w} {p r r'} (H : ∀ v, AllP Rd Wr Ex post (r v s) → AllP Rd Wr Ex post (r' v s))
    (h : AllP Rd Wr Ex post (o.interp s p r)) : AllP Rd Wr Ex post (o.interp s p r') := by
  cases o with
  | regOrMem => exact rm_mono H h
  | imm => exact H _ h

theorem set_mono {s : XData} {w} {d : RegOrMem w} {v p n n'}
    (H : ∀ s', s'.zmms = s.zmms → s'.status = s.status → AllP Rd Wr Ex post (n s') → AllP Rd Wr Ex post (n' s'))
    (h : AllP Rd Wr Ex post (s.set d v p n)) : AllP Rd Wr Ex post (s.set d v p n') := by
  cases d with
  | reg => exact H _ rfl rfl h
  | mem => exact store_mono H h

omit [Labels] in
theorem undef_mono {α} [Kraken.NondetSupportingType α] {r r' : α → Effects}
    (H : ∀ v, AllP Rd Wr Ex post (r v) → AllP Rd Wr Ex post (r' v))
    (h : AllP Rd Wr Ex post (undefined r)) : AllP Rd Wr Ex post (undefined r') := fun v => H v (h v)

omit [Labels] in
theorem ite_mono {c : Prop} [Decidable c] {x x' y y' : Effects}
    (H : c → AllP Rd Wr Ex post x → AllP Rd Wr Ex post x') (H' : ¬ c → AllP Rd Wr Ex post y → AllP Rd Wr Ex post y')
    (h : AllP Rd Wr Ex post (if c then x else y)) : AllP Rd Wr Ex post (if c then x' else y') := by
  split
  · rename_i hc; rw [if_pos hc] at h; exact H hc h
  · rename_i hc; rw [if_neg hc] at h; exact H' hc h

omit [Labels] in
theorem stepString_zmms (s : XData) (r n) : (s.stepString r n).zmms = s.zmms := by
  simp only [MachineData.stepString]

omit [Labels] in
theorem stepString_status (s : XData) (r n) : (s.stepString r n).status = s.status := by
  simp only [MachineData.stepString]

omit [Labels] in
theorem repeat_mono {step : XData → (XData → Effects) → Effects}
    (hs : ∀ (s : XData) (n n' : XData → Effects),
      (∀ s', s'.zmms = s.zmms → s'.status = s.status → AllP Rd Wr Ex post (n s') → AllP Rd Wr Ex post (n' s')) →
      AllP Rd Wr Ex post (step s n) → AllP Rd Wr Ex post (step s n')) {c : Nat} {s : XData} {n n' : XData → Effects}
    (H : ∀ s', s'.zmms = s.zmms → s'.status = s.status → AllP Rd Wr Ex post (n s') → AllP Rd Wr Ex post (n' s'))
    (h : AllP Rd Wr Ex post (MachineData.repeatString step c s n)) : AllP Rd Wr Ex post (MachineData.repeatString step c s n') := by
  induction c generalizing s with
  | zero => exact H s rfl rfl h
  | succ c ih =>
    rw [MachineData.repeatString] at h ⊢
    refine hs _ _ _ (fun s' h1 h2 h => ?_) h
    have k1 : (s'.stepString .rcx (-1)).zmms = s.zmms := (stepString_zmms ..).trans h1
    have k2 : (s'.stepString .rcx (-1)).status = s.status := (stepString_status ..).trans h2
    exact ih (fun s'' h3 h4 => H s'' (h3.trans k1) (h4.trans k2)) h

macro "quiet_step" : tactic => `(tactic| first
  | (refine rm_mono fun _ => ?_)
  | (refine operand_mono fun _ => ?_)
  | (refine set_mono fun _ hz hs => ?_)
  | (refine store_mono fun _ hz hs => ?_)
  | (refine load_mono fun _ => ?_)
  | (refine undef_mono fun _ => ?_)
  | (refine ite_mono (fun _ => ?_) (fun _ => ?_))
  | exact id
  | (refine quiet_intro ?_ ?_ <;> first | assumption | rfl | exact .inl rfl | exact .inr rfl | exact .inr ‹_› | (simp_all; done) | (split <;> rfl)))

set_option maxHeartbeats 4000000 in
/-- **Every operation ends with the vector registers it began with, and those of `keepsStatus` with the flags.** -/
theorem op_quiet {w : Width} (op : XOp w) {s : XData} {p next jmp}
    (h : AllP Rd Wr Ex post (op.interp p s next jmp)) :
    AllP Rd Wr Ex post (op.interp p s (quiet_ (keepsStatus op) s next) jmp) := by
  revert h
  cases op <;> simp only [Operation.interp, keepsStatus]
  case movs =>
    refine ite_mono (fun _ => ite_mono (fun _ => ?_) fun _ => ?_) fun _ => ?_
    · refine undef_mono fun b => quiet_intro ?_ (.inr ?_) <;> cases b <;> simp [stepString_zmms, stepString_status]
    · refine repeat_mono (by intro s n n' H; exact load_mono fun v => store_mono fun s' h1 h2 => H _ h1 h2) fun s' h1 h2 => ?_
      exact quiet_intro h1 (.inr h2)
    · repeat quiet_step
  case stos =>
    refine ite_mono (fun _ => ite_mono (fun _ => ?_) fun _ => ?_) fun _ => ?_
    · refine undef_mono fun b => quiet_intro ?_ (.inr ?_) <;> cases b <;> simp [stepString_zmms, stepString_status]
    · refine repeat_mono (by intro s n n' H; exact store_mono fun s' h1 h2 => H _ h1 h2) fun s' h1 h2 => ?_
      exact quiet_intro h1 (.inr h2)
    · repeat quiet_step
  case bswap => cases w <;> repeat quiet_step
  case xchg o _ =>
    cases o <;> dsimp only
    · repeat quiet_step
    · refine rmw_mono fun _ s' h1 h2 => ?_
      exact quiet_intro h1 (.inr h2)
  case bt o _ => cases o <;> simp only [MachineData.bitTest] <;> repeat quiet_step
  case bts o _ => cases o <;> simp only [MachineData.bitTest] <;> repeat quiet_step
  case btr o _ => cases o <;> simp only [MachineData.bitTest] <;> repeat quiet_step
  case btc o _ => cases o <;> simp only [MachineData.bitTest] <;> repeat quiet_step
  all_goals repeat quiet_step

omit [Labels] in
/-- No flag of AArch64 changes in such a list. -/
theorem steps_flags {A : String → Int64} {c : List M} (hc : c.all M.keepsFlags = true) {a b : AState}
    (h : Steps A Rd Wr c a b) : b.fl = a.fl := by
  induction c generalizing a with
  | nil => cases h; rfl
  | cons m c ih =>
    obtain ⟨x, h1, h2⟩ := h
    simp only [List.all_cons, Bool.and_eq_true] at hc
    refine (ih hc.2 h2).trans ?_
    have h0 := hc.1
    clear ih h2 hc
    cases m
    case ld => obtain ⟨_, _, _, rfl⟩ := h1; rfl
    case st => obtain ⟨_, _, rfl⟩ := h1; rfl
    case push => obtain ⟨_, _, rfl⟩ := h1; rfl
    case pop => obtain ⟨_, _, _, rfl⟩ := h1; rfl
    all_goals first | (cases h0; done) | (cases h1; rfl)

end
end X86Arm
