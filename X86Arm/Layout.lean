import X86Arm.Run

/-!
# The AArch64 program in memory
-/

namespace X86Arm

open Kraken (Program Layout)

variable (q : AProg)

/-- Every instruction has four bytes. -/
def Four [l : Layout q] : Prop := ∀ (i : Nat) (x : AInstr), q[i]? = some (.instr x) → l.instrSize i = 4

/-- The addresses of the program `q`'s bytes. -/
def Inside [l : Layout q] (v : Int64) : Prop := ∃ n : Nat, n < Program.size q ∧ v = l.start + .ofNat n

end X86Arm
