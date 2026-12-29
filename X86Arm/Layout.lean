import X86Arm.Run

/-!
# The AArch64 program in memory
-/

namespace X86Arm

open Kraken (Program Layout)

variable (q : AProg)

/-- Every instruction has four bytes. -/
def Four [l : Layout q] : Prop := ∀ (i : Nat) (x : AInstr), q[i]? = some (.instr x) → l.instrSize i = 4

/-- The addresses of the program `q`'s bytes: of its instructions and its data. What an `.align` skips does not count. The
program has one between its sections, and there the linker may put other code, such as the caller's. -/
def Inside [l : Layout q] (v : Int64) : Prop :=
  ∃ (i n : Nat), (∀ a f, q[i]? ≠ some (.align a f)) ∧ n < l.size i ∧ v = q.toExecutable.addrOf i + .ofNat n

end X86Arm
