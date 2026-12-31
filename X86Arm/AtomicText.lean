import X86Arm.FloatText

/-!
# The atomic instructions as text

How they are read from x86-64 assembly and printed as AArch64 assembly. Like `Main.lean`, **this is trusted**. Kraken's
parser reads the operands: it knows neither `lock` nor `xadd` and `cmpxchg`.
-/

namespace X86Arm

open Kraken.AArch64 (RegWidth MemWidth)

/-- A `lock` instruction, or one that is locked without it. -/
def atomicItem (l : String) : Option Item :=
  let word (l : String) : String × String :=
    let w := (l.splitOn " ").headD ""
    (w, (l.drop w.length).trimAscii.toString)
  -- `mov` has the same operands and suffixes
  let asMov (name : String) (i : (w : Kraken.X64.Width) → Kraken.X64.AddrExpr → Kraken.X64.Reg w → XAtomic) : Option Item :=
    let (w, rest) := word (word l).2
    let suffix := (w.drop name.length).toString
    if w.startsWith name && ["", "b", "w", "l", "q"].contains suffix then
      some (.ins s!"mov{suffix} {rest}" fun
        | .instr (.regular .W64 w (.mov (.mem a) (.regOrMem (.reg r)))) => some (.instr (.atomic (i w a r)))
        | _ => none)
    else none
  if l == "mfence" then some (.dir (.instr (.atomic .mfence))) else
  -- `xchg` with memory is locked always; without memory it is an instruction like others
  if (word l).1.startsWith "xchg" then
    some (.ins l fun
      | .instr (.regular .W64 w (.xchg (.mem a) r)) => some (.instr (.atomic (.locked (w := w) (.xchg (.mem a) r))))
      | .instr i => some (.instr (.base i))
      | _ => none)
  else if (word l).1 == "lock" then
    asMov "xadd" .xadd <|> asMov "cmpxchg" .cmpxchg <|>
    some (.ins (word l).2 fun
      | .instr (.regular .W64 _ op) => if (lockAddr op).isSome then some (.instr (.atomic (.locked op))) else none
      | _ => none)
  else none

def showAmo (i : Amo) : String :=
  let suffix : MemWidth → String | .W8 => "b" | .W16 => "h" | _ => ""
  let reg : MemWidth → RegWidth | .W64 => .W64 | _ => .W32
  match i with
  | .ld op w s t b =>
    let n := match op with | .add => "ldadd" | .clr => "ldclr" | .set => "ldset" | .eor => "ldeor" | .swp => "swp"
    s!"{n}al{suffix w} {showGpr (reg w) s}, {showGpr (reg w) (.reg t)}, [{showGpr .W64 (.reg b)}]"
  | .cas w s t b => s!"casal{suffix w} {showGpr (reg w) (.reg s)}, {showGpr (reg w) t}, [{showGpr .W64 (.reg b)}]"
  | .dmb => "dmb ish"

/-- Does it need ARMv8.1? -/
def Amo.lse : Amo → Bool
  | .dmb => false
  | _ => true

end X86Arm
