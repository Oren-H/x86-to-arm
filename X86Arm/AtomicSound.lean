import X86Arm.MicroSound
import X86Arm.Atomic

/-!
# The atomic instructions, step by step

`Amo.Step` is for the instructions of `Amo` what `M.Step` is for those of `M`, and `Amo.sound` proves it from the semantics
in `X86Arm/Atomic.lean`.
-/

namespace X86Arm

open Kraken (Effects)
open Kraken.AArch64 (XReg XRegOrXzr MemWidth)

/-- The state after a change of memory at `b`, where `old` is. -/
def amoSet (w : MemWidth) (b d : XReg) (f : BitVec w.bits → Option (BitVec w.bits)) (a : AState) (old : BitVec w.bits) :
    AState :=
  { a with mem := match f old with
      | some v => Mem.storeInt a.mem (a.reg b) w.bytes v.toInt
      | none => a.mem }.set d (old.setWidth 64)

def amoStep (Rd Wr : Nat → Prop) (w : MemWidth) (b d : XReg) (f : BitVec w.bits → Option (BitVec w.bits))
    (a a' : AState) : Prop :=
  (a.reg b).toNat % w.bytes = 0 ∧ BytesIn Rd (a.reg b) (UInt64.ofNat w.bytes) ∧
    BytesIn Wr (a.reg b) (UInt64.ofNat w.bytes) ∧
    ∃ i, Mem.loadInt a.mem (a.reg b) w.bytes = some i ∧ a' = amoSet w b d f a (BitVec.ofInt w.bits i)

def Amo.Step (Rd Wr : Nat → Prop) (i : Amo) (a a' : AState) : Prop :=
  match i with
  | .ld op w s d b => amoStep Rd Wr w b d (fun old => some (op.eval old ((a.get s).setWidth _))) a a'
  | .cas w s r b => amoStep Rd Wr w b s (fun old =>
      if (a.reg s).setWidth _ = old then some ((a.get r).setWidth _) else none) a a'
  | .dmb => a' = a

variable {Rd Wr : Nat → Prop}

theorem amo_sound {w : MemWidth} {b d : XReg} {f : BitVec w.bits → Option (BitVec w.bits)}
    {t : Kraken.AArch64.MachineData} {a' : AState} (h : amoStep Rd Wr w b d f (abs t) a') :
    ∃ t', abs t' = a' ∧ ∀ (next : Kraken.AArch64.MachineData → Kraken.AArch64.Effects) Ex post,
      AllP Rd Wr Ex post (next t') → AllP Rd Wr Ex post (amo w b d f t next) := by
  obtain ⟨h0, h1, h2, i, h3, rfl⟩ := h
  have h0 : (t.regs.getXReg b).toBitVec.toNat % w.bytes = 0 := h0
  have h3 : Mem.loadInt t.dmem (t.regs.getXReg b).toBitVec w.bytes = some i := h3
  have set (m : DataMem) (v : BitVec 64) : abs { t with dmem := m, regs := t.regs.setXReg d v } =
      { abs t with mem := m }.set d v := by simp [abs, AState.set, getX_setX]
  refine ⟨_, set _ _, fun next Ex post hp => ?_⟩
  unfold amo
  simp only [h0, bne_self_eq_false, Bool.false_eq_true, if_false, Effects.rmw, allP_read, allP_write, h3]
  refine ⟨h1, h2, ?_⟩
  split <;> rename_i he <;> rw [he] at hp <;> exact hp

theorem Amo.sound (i : Amo) (t : Kraken.AArch64.MachineData) (a' : AState) (h : i.Step Rd Wr (abs t) a') :
    ∃ t', abs t' = a' ∧ ∀ (next : Kraken.AArch64.MachineData → Kraken.AArch64.Effects) Ex post,
      AllP Rd Wr Ex post (next t') → AllP Rd Wr Ex post (i.interp t next) := by
  cases i with
  | ld op w s d b => simp only [Amo.Step, abs_get] at h; exact amo_sound h
  | cas w s r b => simp only [Amo.Step, abs_get] at h; exact amo_sound h
  | dmb => cases h; exact ⟨t, rfl, fun _ _ _ hp => hp⟩

end X86Arm
