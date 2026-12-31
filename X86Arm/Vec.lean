import X86Arm.AtomicSound
import X86Arm.Machine

/-!
# The instructions for the vector registers, step by step

What `X86Arm/MicroSound.lean` is for the instructions `M`: `V.Step` says what one of `V` does over registers as a function,
and `V.sound` proves it from the semantics in `X86Arm/Machine.lean`. `I` is an instruction of either kind.
-/

namespace X86Arm

open Kraken (Labels label! Effects)
open Kraken.AArch64 (XReg XRegOrXzr)

/-- `AState` and the vector registers. -/
structure VState where
  a : AState
  v : VReg → BitVec 128

def absV (t : VData) : VState := ⟨abs t.cpu, t.vec⟩

def VState.write (t : VState) : VRes → VState
  | .vec d v => { t with v := fun r => if r = d then v else t.v r }
  | .gpr d v => { t with a := t.a.set d v }
  | .flags f => { t with a := t.a.flags f }

/-- **What an instruction does**: the states before and after, and that its access lies where it may. -/
def V.Step (Rd Wr : Nat → Prop) (i : V) (t t' : VState) : Prop :=
  match i with
  | .ld n d b o =>
    let ad := t.a.reg b + o.vec n
    BytesIn Rd ad (UInt64.ofNat n.bytes) ∧
      ∃ i, Mem.loadInt t.a.mem ad n.bytes = some i ∧ t' = t.write (.vec d (vecOf n.bytes i))
  | .st n x b o =>
    let ad := t.a.reg b + o.vec n
    BytesIn Wr ad (UInt64.ofNat n.bytes) ∧ (Mem.loadInt t.a.mem ad n.bytes).isSome ∧
      t' = { t with a := { t.a with mem := Mem.storeInt t.a.mem ad n.bytes (vecTo n.bytes (t.v x)) } }
  | i => t' = t.write (i.res t.a.get t.a.fl t.v)

def I.Step (A : String → Int64) (Rd Wr : Nat → Prop) (i : I) (t t' : VState) : Prop :=
  match i with
  | .m i => i.Step A Rd Wr t.a t'.a ∧ t'.v = t.v
  | .v i => i.Step Rd Wr t t'
  | .a i => i.Step Rd Wr t.a t'.a ∧ t'.v = t.v

/-- A list of instructions, one after the other. -/
def ISteps (A : String → Int64) (Rd Wr : Nat → Prop) : List I → VState → VState → Prop
  | [], t, t' => t' = t
  | i :: is, t, t' => ∃ b, i.Step A Rd Wr t b ∧ ISteps A Rd Wr is b t'

theorem ISteps.append {A Rd Wr} {c d : List I} {a b e : VState} (h : ISteps A Rd Wr c a b) (h' : ISteps A Rd Wr d b e) :
    ISteps A Rd Wr (c ++ d) a e := by
  induction c generalizing a with
  | nil => cases h; exact h'
  | cons m c ih =>
    obtain ⟨x, h1, h2⟩ := h
    exact ⟨x, h1, ih h2⟩

theorem steps_lift {A Rd Wr} {c : List M} {a b : AState} (h : Steps A Rd Wr c a b) (v : VReg → BitVec 128) :
    ISteps A Rd Wr (c.map I.m) ⟨a, v⟩ ⟨b, v⟩ := by
  induction c generalizing a with
  | nil => cases h; rfl
  | cons m c ih =>
    obtain ⟨x, h1, h2⟩ := h
    exact ⟨⟨x, v⟩, ⟨h1, rfl⟩, ih h2⟩

/-! ## From the semantics -/

section
variable {Rd Wr : Nat → Prop} {Ex : Std.Rco Int64 → Prop}

theorem allP_lift {post : Kraken.MachineState VData → Prop} {v : VReg → BitVec 128}
    {e : Effects Kraken.AArch64.MachineData} :
    AllP Rd Wr Ex post (lift v e) ↔ AllP Rd Wr Ex (fun u => post ⟨⟨u.data, v⟩, u.pc⟩) e := by
  induction e with
  | undefined ret ih => exact ⟨fun h a => (ih a).mp (h a), fun h a => (ih a).mpr (h a)⟩
  | require_read_access _ _ ih => exact and_congr_right fun _ => ih ()
  | require_write_access _ _ ih => exact and_congr_right fun _ => ih ()
  | require_exec_access _ _ ih => exact and_congr_right fun _ => ih ()
  | _ => exact Iff.rfl

theorem absV_write (t : VData) (r : VRes) : absV (t.write r) = (absV t).write r := by
  cases r with
  | vec => rfl
  | flags => rfl
  | gpr d v =>
    have h : abs { t.cpu with regs := t.cpu.regs.setXReg d v } = (abs t.cpu).set d v := by
      simp [abs, AState.set, getX_setX]
    exact congrArg (VState.mk · t.vec) h

theorem res_abs (t : VData) (i : V) : i.res t.cpu.regs.getRegOrZr64 t.cpu.status t.vec = i.res (absV t).a.get (absV t).a.fl (absV t).v := by
  rw [show t.cpu.regs.getRegOrZr64 = (absV t).a.get from funext fun r => (abs_get t.cpu r).symm]
  rfl

theorem V.sound (i : V) (t : VData) (b : VState) (h : i.Step Rd Wr (absV t) b) :
    ∃ t', absV t' = b ∧ ∀ (next : VData → Effects VData) Ex post,
      AllP Rd Wr Ex post (next t') → AllP Rd Wr Ex post (i.interp t next) := by
  cases i
  case ld n d x o =>
    obtain ⟨h1, i, h2, rfl⟩ := h
    refine ⟨_, absV_write t _, fun next Ex post hp => ?_⟩
    have h2 : Mem.loadInt t.cpu.dmem ((t.cpu.regs.getXReg x).toBitVec + o.vec n) n.bytes = some i := h2
    simp only [V.interp, allP_read, h2]
    exact ⟨h1, hp⟩
  case st n x y o =>
    obtain ⟨h1, h2, rfl⟩ := h
    obtain ⟨i, h2⟩ := Option.isSome_iff_exists.mp h2
    have h2 : Mem.loadInt t.cpu.dmem ((t.cpu.regs.getXReg y).toBitVec + o.vec n) n.bytes = some i := h2
    refine ⟨{ t with cpu := { t.cpu with
        dmem := Mem.storeInt t.cpu.dmem ((t.cpu.regs.getXReg y).toBitVec + o.vec n) n.bytes (vecTo n.bytes (t.vec x)) } },
      rfl, fun next Ex post hp => ?_⟩
    simp only [V.interp, allP_write, h2]
    exact ⟨h1, hp⟩
  all_goals
    cases h
    refine ⟨_, absV_write t _, fun next Ex post hp => ?_⟩
    rw [← res_abs] at hp
    exact hp

theorem ins_sound [Labels] {A : String → Int64} (i : I) (hA : ∀ l, label! l = A l) (t : VData) (b : VState)
    (h : i.Step A Rd Wr (absV t) b) : ∃ t', absV t' = b ∧ ∀ (p : Std.Rco Int64) Ex post, Ex p →
      AllP Rd Wr Ex post (.done ⟨t', p.upper⟩) → AllP Rd Wr Ex post (i.ins.interp t p) := by
  cases i with
  | m m =>
    obtain ⟨h1, h2⟩ := h
    obtain ⟨u, h3, r⟩ := M.sound m (fun l _ => hA l) t.cpu b.a h1
    refine ⟨⟨u, t.vec⟩, ?_, fun p Ex post hx hp => allP_lift.mpr (r _ _ _ _ _ hx hp)⟩
    cases b; cases h2; cases h3; rfl
  | v v =>
    obtain ⟨t', h1, r⟩ := V.sound v t b h
    exact ⟨t', h1, fun p Ex post hx hp => ⟨hx, r _ _ _ hp⟩⟩
  | a i =>
    obtain ⟨h1, h2⟩ := h
    obtain ⟨u, h3, r⟩ := Amo.sound i t.cpu b.a h1
    refine ⟨⟨u, t.vec⟩, ?_, fun p Ex post hx hp => ⟨hx, allP_lift.mpr (r _ _ _ hp)⟩⟩
    cases b; cases h2; cases h3; rfl

end

end X86Arm
