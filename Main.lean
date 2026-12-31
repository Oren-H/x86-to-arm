import X86Arm.Annotate
import X86Arm.FloatText
import X86Arm.AtomicText
import X86Arm.Library
import X86Arm.CLibrary
import Kraken.X64.Parser
import Kraken.X64.LabelSet
import Kraken.AArch64.Print

/-!
# `x86arm`: translate x86-64 assembly files to AArch64

    x86arm FILE.s ... [-o OUT.s]

reads the files (GNU syntax, AT&T operands) as ONE program, where a label without `.globl` belongs to its file, runs
`translateProgram` on it and prints the answer as assembly text for the GNU assembler. The labels that a `.globl` names
are the entries of `translateProgram_returns` (`X86Arm/WholeProgram.lean`).

The program of that theorem is the code of all files, then `.rodata`, `.data` and `.bss`, with an `.align` between each
two, for which a placement may take any size. Two things are left out of it: alignments inside the code, which only move
it, and symbol types and sizes.

A label that no file defines has to be one of the C library (`X86Arm/CLibrary.lean`). The program with the labels `x86.puts`
and so on, which nobody defines there, is the one of `translateProgram_returns_lib` (`X86Arm/Library.lean`). The adapters
that are printed under these labels belong to what is assumed there of the library.

Reading, printing and this whole file are outside the theorem. The live flags that `analyse` finds are not: they are an
annotation that `translateProgram` checks.
-/

open X86Arm

/-- A line of the input, for messages. -/
structure Src where
  file : String
  line : Nat
  text : String

def Src.fail {α} (s : Src) (m : String) : IO α := throw (.userError s!"{s.file}:{s.line}: {m}: {s.text}")

/-- The four sections, in the order in which the program has them. -/
inductive Sec | text | rodata | data | bss
  deriving DecidableEq, Inhabited

structure Input where
  text : Array (Src × Item) := #[]
  rodata : Array (Src × Item) := #[]
  data : Array (Src × Item) := #[]
  bss : Array (Src × Item) := #[]
  /-- What `.comm` defines. As with the GNU linker, it comes after the whole `.bss`. -/
  common : Array (Src × Item) := #[]
  /-- What the `.globl`s name, each with its file. -/
  globals : Array (String × String) := #[]

def Input.push (i : Input) (x : Src × Item) : Sec → Input
  | .text => { i with text := i.text.push x }
  | .rodata => { i with rodata := i.rodata.push x }
  | .data => { i with data := i.data.push x }
  | .bss => { i with bss := i.bss.push x }

/-! ## Reading -/

/-- The line without its comment. A `#` inside a string is none. -/
def uncomment (l : String) : String := Id.run do
  let mut out := ""
  let mut quoted := false
  let mut escaped := false
  for c in l.toList do
    if c == '#' && !quoted then break
    if escaped then escaped := false
    else if c == '\\' then escaped := true
    else if c == '"' then quoted := !quoted
    out := out.push (if c == '\t' then ' ' else c)
  return out.trimAscii.toString

/-- The bytes of a string constant. An escape that is not known is an error. -/
def stringBytes (s : String) : Option ByteArray :=
  let rec go : List Char → ByteArray → Option ByteArray
    | ['"'], out => some out
    | '\\' :: a :: rest, out =>
      match a with
      | 'n' => go rest (out.push 10) | 't' => go rest (out.push 9) | 'r' => go rest (out.push 13)
      | 'b' => go rest (out.push 8) | 'f' => go rest (out.push 12)
      | '\\' => go rest (out.push 92) | '"' => go rest (out.push 34)
      | a =>
        -- up to three octal digits
        let oct (c : Char) : Option Nat := if '0' ≤ c && c ≤ '7' then some (c.toNat - '0'.toNat) else none
        match oct a, rest with
        | some x, b :: c :: rest' =>
          match oct b, oct c with
          | some y, some z => if 64 * x + 8 * y + z < 256 then go rest' (out.push (64 * x + 8 * y + z).toUInt8) else none
          | some y, none => go (c :: rest') (out.push (8 * x + y).toUInt8)
          | none, _ => go (b :: c :: rest') (out.push x.toUInt8)
        | some x, rest => go rest (out.push x.toUInt8)
        | none, _ => none
    | '"' :: _, _ | [], _ => none
    | c :: rest, out => go rest (out ++ c.toString.toUTF8)
  match s.toList with
  | '"' :: rest => go rest .empty
  | _ => none

/-- The bytes of a data word. -/
def wordSize : String → Option Nat
  | ".quad" | ".8byte" => some 8
  | ".long" | ".int" | ".4byte" => some 4
  | ".short" | ".value" | ".word" | ".2byte" => some 2
  | ".byte" => some 1
  | _ => none

/-- May be the name of a label. `.` alone is the place itself, and a digit starts a number or a local label. -/
def isLabel (s : String) : Bool :=
  s != "" && s != "." && !(s.front.isDigit) && s.all fun c => c.isAlphanum || c == '_' || c == '.' || c == '$'

/-- `a-b` for two labels. -/
def difference (x : String) : Option Kraken.X64.ConstExpr :=
  match (x.splitOn "-").map (·.trimAscii.toString) with
  | [a, b] => if isLabel a && isLabel b then some (.sub (.label a) (.label b)) else none
  | _ => none

/-- The address of a label: `t`, `t+8`, `t-8` or `8+t`. -/
def address (x : String) : Option Kraken.X64.ConstExpr :=
  let at_ (t n : String) (sign : Int) : Option Kraken.X64.ConstExpr := do
    let d ← number n
    if isLabel t && d.natAbs < 2 ^ 31 then some (.add (.label t) (.int64 (.ofInt (sign * d)))) else none
  if isLabel x then some (.label x) else
  match (x.splitOn "+").map (·.trimAscii.toString), (x.splitOn "-").map (·.trimAscii.toString) with
  | [a, b], _ => if isLabel a then at_ a b 1 else at_ b a 1
  | _, [a, b] => at_ a b (-1)
  | _, _ => none

/-- gcc's `8+t(%rip)` as `t+8(%rip)`, the only order that Kraken's parser knows. -/
def labelFirst (l : String) : String :=
  match l.splitOn "(%rip)" with
  | [a, b] =>
    let e := ((a.splitToList fun c => c == ' ' || c == ',' || c == '*').getLast?).getD ""
    match e.splitOn "+" with
    | [n, t] =>
      match number n with
      | some n =>
        if isLabel t && n.natAbs < 2 ^ 31 then
          s!"{(a.dropEnd e.length).toString}{t}{if n < 0 then "-" else "+"}{n.natAbs}(%rip){b}"
        else l
      | none => l
    | _ => l
  | _ => l

/-- The global offset table holds the address of a symbol: to load it from there is to take the address, which `leaq` does
without a table. -/
def withoutTable (l : String) : String :=
  match l.splitOn "@GOTPCREL(%rip)" with
  | [a, b] =>
    let l := (a.splitToList fun c => c == ' ' || c == '*').getLast?.getD ""
    let w := ((a.splitOn " ").headD "")
    let between := ((a.drop w.length).toString.dropEnd l.length).trimAscii.toString
    if isLabel l && w == "movq" && between == "" && b.startsWith "," then s!"leaq {l}(%rip){b}"
    else if isLabel l && (w == "call" || w == "jmp") && between == "*" && b == "" then s!"{w} {l}" else a ++ "@GOTPCREL(%rip)" ++ b
  | _ => l

/-- The instruction as Kraken's parser wants it. It has no `*` before the target of an indirect jump or call. Without
it, `jmp *f` would become `jmp f`, so the `*` goes only where a register or a memory operand with one follows. `notrack`
is about Intel's shadow stack and does not change where the jump goes. `rep bsf` has the bytes of `tzcnt`; gcc writes it
where a source of 0, for which older processors do a `bsf`, does not matter. -/
def instruction (l : String) : Option String :=
  let l := labelFirst (withoutTable (l.replace "@PLT" ""))
  if l.contains '@' then none else
  -- other names of three moves
  if l == "cltq" then some "movslq %eax, %rax" else
  if l == "cwtl" then some "movswl %ax, %eax" else
  if l == "cbtw" then some "movsbw %al, %ax" else
  let word (l : String) : String × String :=
    let w := (l.splitOn " ").headD ""
    (w, (l.drop w.length).trimAscii.toString)
  if (word l).1 == "rep" && (word (word l).2).1 == "bsfq" then some s!"tzcntq {(word (word l).2).2}" else
  if (word l).1 == "rep" && (word (word l).2).1 == "bsfl" then some s!"tzcntl {(word (word l).2).2}" else
  let notrack := (word l).1 == "notrack"
  let (w, rest) := if notrack then word (word l).2 else word l
  if !rest.startsWith "*" then (if notrack then none else some l) else
  let t := (rest.drop 1).trimAscii.toString
  if ["jmp", "jmpq", "call", "callq"].contains w && (t.startsWith "%" || t.endsWith ")") then some s!"{w} {t}" else none

/-- The section of that name. `none`: notes for the linker and the debugger. -/
def section? (s : Src) (name : String) : IO (Option Sec) := do
  let is (n : String) := name == n || name.startsWith (n ++ ".")
  if is ".text" then return some .text
  if is ".rodata" then return some .rodata
  if is ".data" then return some .data
  if is ".bss" then return some .bss
  if is ".note" || is ".comment" then return none
  s.fail "this section is not known"

/-- The parts of a line: its labels, and what follows them. -/
partial def splitLabels (l : String) (labels : List String := []) : List String × String :=
  match l.splitOn ":" with
  | a :: b :: rest =>
    if !a.isEmpty && a.all fun c => c.isAlphanum || c == '_' || c == '.' || c == '$' then
      splitLabels ((":".intercalate (b :: rest)).trimAscii.toString) (labels ++ [a])
    else (labels, l)
  | _ => (labels, l)

/-- `.set .LC1,.LC0+4`: gcc writes this for a constant that is a part of another one. The name of the first and the
address that it stands for. Any other `.set` is an error. -/
def constantName (s : Src) (args : List String) : IO (String × String) := do
  let [a, b] := args | s.fail "not supported"
  let target := match b.splitOn "+" with
    | [t] => isLabel t
    | [t, k] => isLabel t && k.isNat
    | _ => false
  if a.startsWith ".LC" && isLabel a && target then return (a, b) else s.fail "not supported"

/-- An instruction with the addresses that these names stand for, in the one form that gcc uses. Any other use of such a
name is an error later, as no label has it. -/
def withConstants (names : List (String × String)) (l : String) : String :=
  names.foldl (init := l) fun l (a, b) =>
    (l.replace s!" {a}(%rip)" s!" {b}(%rip)").replace s!",{a}(%rip)" s!",{b}(%rip)"

def readFile (file : String) (init : Input) : IO Input := do
  let mut out := init
  let mut sec := some Sec.text
  let mut n := 0
  let mut locals : Array String := #[]
  let mut commons : Array String := #[]
  let mut names : List (String × String) := []
  let lines ← IO.FS.lines file
  for raw in lines, k in [1:lines.size + 1] do
    let l := uncomment raw
    if l.startsWith ".set " then
      let s : Src := ⟨file, k, l⟩
      let x ← constantName s ((l.drop 5).toString.splitOn "," |>.map (·.trimAscii.toString))
      if (names.lookup x.1).isSome then s.fail "this name is defined twice"
      names := x :: names
  for raw in lines do
    n := n + 1
    let line := uncomment raw
    let s : Src := ⟨file, n, line⟩
    let (labels, l) := splitLabels line
    if labels.any fun x => (names.lookup x).isSome then s.fail "this name is defined twice"
    match sec with
    | some k => for x in labels do out := out.push (s, .dir (.label x)) k
    -- a use of it would mean the label of another file
    | none => if labels.any isLabel then s.fail "a label in a section that is left out"
    if l.isEmpty then continue
    let w := (l.splitOn " ").headD ""
    let rest := (l.drop w.length).trimAscii.toString
    let args := (rest.splitOn ",").map (·.trimAscii.toString)
    if !w.startsWith "." then
      let l := if names.isEmpty then l else withConstants names l
      match sec with
      -- Kraken does not have `cwtd`, `cltd` and `cqto`: `cwtd_exact`, `cltd_exact` and `cqto_exact` are about what stands for them here
      | some .text =>
        if l == "cltd" then out := { out with text := out.text ++ (opDirs cltd).toArray.map fun d => (s, .dir d) }
        else if l == "cwtd" then out := { out with text := out.text ++ (opDirs cwtd).toArray.map fun d => (s, .dir d) }
        else if l == "cqto" then out := { out with text := out.text ++ (opDirs cqto).toArray.map fun d => (s, .dir d) }
        else if l == "leave" then
          out := { out with text := out.text ++ #["movq %rbp, %rsp", "popq %rbp"].map fun i => (s, .plain i) }
        -- a fault, as a jump to a function of the library that never returns (`udf` in `CLibrary.adapters`)
        else if l == "ud2" then
          let target := Kraken.X64.ConstExpr.sub (.label (CLibrary.label "ud2")) .after_current_instruction
          out := out.push (s, .dir (.instr (.base (.regular .W64 .W64 (.jmp (.rel target)))))) .text
        else match floatItem l <|> atomicItem l with
          | some (.ins t f) =>
            if t.contains '@' then s.fail "this address is not supported"
            out := out.push (s, .ins (labelFirst t) f) .text
          | some i => out := out.push (s, i) .text
          | none =>
            let some i := instruction l | s.fail "this jump or call is not supported"
            out := out.push (s, .plain i) .text
      | _ => s.fail "an instruction outside .text"
      continue
    -- `.hidden` and the others say how the dynamic linker may see a label, which does not change the program
    if [".file", ".ident", ".type", ".size", ".hidden", ".internal", ".protected"].contains w || w.startsWith ".cfi_" then
      continue
    if w == ".globl" || w == ".global" then
      out := { out with globals := out.globals ++ args.toArray.map (file, ·) }
      continue
    if [".text", ".data", ".bss"].contains w && rest.isEmpty then sec ← section? s w; continue
    if w == ".section" then sec ← section? s (args.headD ""); continue
    if w == ".local" then
      if args.any commons.contains then s.fail "this has to come before the .comm"
      locals := locals ++ args.toArray
      continue
    -- zeros under a name, which belongs to the file only after a `.local`
    if w == ".comm" then
      let [x, z, a] := args | s.fail "not supported without a size and an alignment"
      let (some (.ofNat z), some (.ofNat a)) := (number z, number a) | s.fail "not a number"
      if !isLabel x || z == 0 || a == 0 || a > 65536 then s.fail "not supported"
      if !locals.contains x then out := { out with globals := out.globals.push (file, x) }
      commons := commons.push x
      let ds : List XDir := [.align a none, .label x, .byteArray ⟨Array.replicate z 0⟩]
      out := { out with common := out.common ++ ds.toArray.map fun d => (s, .dir d) }
      continue
    if w == ".set" && labels.isEmpty then continue   -- done above
    if [".lcomm", ".weak", ".set", ".equ"].contains w then s.fail "not supported"
    let some k := sec | continue
    if [".align", ".balign", ".p2align"].contains w then
      let some (.ofNat a) := number (args.headD "") | s.fail "not a number"
      if w == ".p2align" && a > 16 then s.fail "this alignment is not supported"
      let a := if w == ".p2align" then 2 ^ a else a
      if a == 0 || a > 65536 then s.fail "this alignment is not supported"
      if k != .text then out := out.push (s, .dir (.align a none)) k
      continue
    if k == .text then s.fail "not supported in the code"
    if let some b := wordSize w then
      for x in args do
        if let some e := difference x <|> address x then
          out := out.push (s, .dir (.word b e)) k
          continue
        let some v := number x | s.fail "a data word has to be a number, the address of a label or the difference of two"
        unless -(2 ^ (8 * b - 1) : Int) ≤ v && v < 2 ^ (8 * b) do s.fail "the number is too large"
        out := out.push (s, .dir (.word b (.int64 (.ofInt v)))) k
    else if [".zero", ".skip", ".space"].contains w then
      let [some (.ofNat z)] := args.map number | s.fail "not a number"
      out := out.push (s, .dir (.byteArray ⟨Array.replicate z 0⟩)) k
    else if [".string", ".asciz", ".ascii"].contains w then
      let some b := stringBytes rest | s.fail "this string is not supported"
      out := out.push (s, .dir (.byteArray (if w == ".ascii" then b else b.push 0))) k
    else s.fail "not supported"
  return out

/-- Kraken's parser on the instructions, in parts: its recursion is as deep as its text is long. -/
def parse (items : Array (Src × Item)) : IO (Array (Src × XDir)) := do
  let ins := items.filterMap fun (s, i) => match i with | .ins t _ => some (s, t) | .dir _ => none
  let mut ds : Array Kraken.X64.Directive := #[]
  for k in [0:(ins.size + 999) / 1000] do
    let part := ins.extract (1000 * k) (1000 * (k + 1))
    let r ← (Kraken.X64.Parser.parse ("\n".intercalate (part.map (·.2)).toList)).toBaseIO
    match r with
    | .ok p => if p.length == part.size then ds := ds ++ p.toArray; continue
    | .error _ => pure ()
    -- which line is it?
    for (s, t) in part do
      match ← (Kraken.X64.Parser.parse t).toBaseIO with
      | .ok [d] => ds := ds.push d
      | _ => s.fail "this instruction is not known"
  let mut out := #[]
  let mut k := 0
  for (s, i) in items do
    match i with
    | .dir d => out := out.push (s, d)
    | .ins _ f =>
      let some d := ds[k]? | s.fail "lost by the parser"
      let some d := f d | s.fail "this instruction is not known"
      out := out.push (s, d)
      k := k + 1
  return out

/-- The labels that a directive uses. -/
def usedLabels : XDir → List String
  | .instr (.base i) => i.usedLabels
  | .instr (.fp i) =>
    match i with
    | .sel _ _ _ _ o | .logic _ _ o | .bin _ _ _ _ o | .sqrt _ _ _ o | .comi _ _ o | .convert _ _ o | .toInt _ _ _ _ o |
        .vint _ _ o =>
      match o with
      | .reg _ => []
      | .mem a => a.usedLabels
    | .store _ _ _ a _ => a.usedLabels
    | .ofInt _ _ o => o.usedLabels
    | .insw _ _ o => o.usedLabels
    | .ofGpr .. | .toGpr .. | .signs .. | .vshift .. | .extw .. | .bytes .. => []
  | .instr (.atomic i) =>
    match i with
    | .locked op => op.usedLabels
    | .xadd _ a _ | .cmpxchg _ a _ => a.usedLabels
    | .mfence => []
  | .word _ e => e.usedLabels
  | _ => []

/-! ## The labels of several files

The translator wants every label once, but two files may both have a `.L2` or a `static` function `f`. For the GNU tools
a label without `.globl` belongs to its file. So where files share a name, each of them that has no `.globl` for it gets
a new name for its own label; every other label keeps its name. -/

/-- A label: its file, whether that file has a `.globl` for it, and its name in the program. -/
structure Def where
  file : String
  global : Bool
  name : String

/-- The name of `main` in the translation. C has no names with a dot. -/
def mainLabel : String := CLibrary.label "main"

/-- Is that a name of the C library? -/
def inLibrary (l : String) : Bool := CLibrary.adapters.contains l || CLibrary.variables.contains l

/-- The labels that the files define, by the names that they have there. -/
abbrev Defs := Std.HashMap String (List Def)

def definitions (globals : Array (String × String)) (ds : Array (Src × XDir)) : IO Defs := do
  let globl : Std.HashSet (String × String) := .ofArray globals
  let mut defs : Defs := {}
  let mut taken : Std.HashSet String := .ofArray (globals.map (·.2))
  for (s, d) in ds do
    for l in usedLabels d do taken := taken.insert l
    if let .label l := d then
      let g := globl.contains (s.file, l)
      let others := defs.getD l []
      if g && inLibrary l then
        s.fail "the C library has this name, and would call this one as if it were AArch64 code; choose another"
      if CLibrary.adapters.contains (l.drop (CLibrary.label "").length).toString && l.startsWith (CLibrary.label "") then
        s.fail "this name is taken"
      -- a name that starts with a digit cannot get a new one here
      if others.any (fun o => o.file == s.file || (o.global && g)) || (!others.isEmpty && !isLabel l) then
        s.fail "this label is defined twice"
      defs := defs.insert l (others ++ [⟨s.file, g, l⟩])
      taken := taken.insert l
  -- the C library calls `main`, but not as translated code wants it: `runtime/x86_start.c` does
  defs := defs.alter "main" fun o => o.map fun o => o.map fun o => if o.global then { o with name := mainLabel } else o
  for (s, d) in ds do
    if let .label l := d then
      let same := defs.getD l []
      if same.length > 1 && !globl.contains (s.file, l) then
        let mut k := same.findIdx (·.file == s.file) + 1
        while taken.contains s!"{l}.{k}" do k := k + 1
        let new := s!"{l}.{k}"
        taken := taken.insert new
        defs := defs.insert l (same.map fun o => if o.file == s.file then { o with name := new } else o)
  return defs

/-- The label that `l` means in the file of `s`: the one of that file, else the one with `.globl`, else the only one.
The GNU linker would refuse the last. -/
def meant (defs : Defs) (s : Src) (l : String) : IO String := do
  let same := defs.getD l []
  if let some d := same.find? (·.file == s.file) then return d.name
  if let some d := same.find? (·.global) then return d.name
  match same with
  | [d] => return d.name
  | [] =>
    if CLibrary.adapters.contains l then return CLibrary.label l
    if l == CLibrary.label "ud2" then return l   -- what `ud2` was read as
    if CLibrary.variables.contains l then return l
    s.fail s!"the label {l} is not defined in these files, and not known as one of the C library"
  | _ => s.fail s!"several other files define {l}, and none has a .globl for it"

section
open Kraken.X64

def renameConst (r : String → String) : ConstExpr → ConstExpr
  | .label l => .label (r l)
  | .add a b => .add (renameConst r a) (renameConst r b)
  | .sub a b => .sub (renameConst r a) (renameConst r b)
  | c => c

def renameAddr (r : String → String) (a : AddrExpr) : AddrExpr := { a with disp := renameConst r a.disp }

def renameRm {w : Width} (r : String → String) : RegOrMem w → RegOrMem w
  | .mem a => .mem (renameAddr r a)
  | x => x

def renameOperand {w : Width} (r : String → String) : Operand w → Operand w
  | .regOrMem x => .regOrMem (renameRm r x)
  | .imm c => .imm (renameConst r c)

/-- The labels of an operation. One that is not here keeps them, and `bindLabels` finds that out. -/
def renameOp {w : Width} (r : String → String) : Operation w → Operation w
  | .jcc c l => .jcc c (r l)
  | .jmp (.rel c) => .jmp (.rel (renameConst r c))
  | .jmp (.mem a) => .jmp (.mem (renameAddr r a))
  | .call (.rel c) => .call (.rel (renameConst r c))
  | .call (.mem a) => .call (.mem (renameAddr r a))
  | .lea d a => .lea d (renameAddr r a)
  | .prefetch h a => .prefetch h (renameAddr r a)
  | .mov d x => .mov (renameRm r d) (renameOperand r x)
  | .movzx d x => .movzx (renameRm r d) (renameRm r x)
  | .movsx d x => .movsx (renameRm r d) (renameRm r x)
  | .cmovcc c d x => .cmovcc c d (renameRm r x)
  | .setcc c d => .setcc c (renameRm r d)
  | .push x => .push (renameOperand r x)
  | .add d x => .add (renameRm r d) (renameOperand r x)
  | .adc d x => .adc (renameRm r d) (renameOperand r x)
  | .sub d x => .sub (renameRm r d) (renameOperand r x)
  | .sbb d x => .sbb (renameRm r d) (renameOperand r x)
  | .and d x => .and (renameRm r d) (renameOperand r x)
  | .or d x => .or (renameRm r d) (renameOperand r x)
  | .xor d x => .xor (renameRm r d) (renameOperand r x)
  | .cmp d x => .cmp (renameRm r d) (renameOperand r x)
  | .test d x => .test (renameRm r d) (renameOperand r x)
  | .xchg d q => .xchg (renameRm r d) q
  | .bts d x => .bts (renameRm r d) (renameOperand r x)
  | .btr d x => .btr (renameRm r d) (renameOperand r x)
  | .btc d x => .btc (renameRm r d) (renameOperand r x)
  | .inc d => .inc (renameRm r d)
  | .dec d => .dec (renameRm r d)
  | .neg d => .neg (renameRm r d)
  | .not d => .not (renameRm r d)
  | .shl d c => .shl (renameRm r d) c
  | .shr d c => .shr (renameRm r d) c
  | .sar d c => .sar (renameRm r d) c
  | .rol d c => .rol (renameRm r d) c
  | .ror d c => .ror (renameRm r d) c
  | .rorx d x c => .rorx d (renameRm r x) c
  | .imul d x y => .imul (d.map (renameRm r)) (renameRm r x) (renameOperand r y)
  | .imul1 x => .imul1 (renameRm r x)
  | .mul x => .mul (renameRm r x)
  | .div x => .div (renameRm r x)
  | .idiv x => .idiv (renameRm r x)
  | .bsr d x => .bsr d (renameRm r x)
  | .bsf d x => .bsf d (renameRm r x)
  | .tzcnt d x => .tzcnt d (renameRm r x)
  | o => o

/-- The same for the instructions on vector registers. -/
def renameFp (r : String → String) : XFp → XFp
  | .sel f n al d o => .sel f n al d (src o)
  | .store n al hi a x => .store n al hi (renameAddr r a) x
  | .logic op d o => .logic op d (src o)
  | .bin op p full d o => .bin op p full d (src o)
  | .sqrt p full d o => .sqrt p full d (src o)
  | .comi p a o => .comi p a (src o)
  | .convert p d o => .convert p d (src o)
  | .ofInt p d o => .ofInt p d (renameRm r o)
  | .toInt p k w d o => .toInt p k w d (src o)
  | .vint op d o => .vint op d (src o)
  | .insw i d o => .insw i d (renameRm r o)
  | i@(.ofGpr ..) | i@(.toGpr ..) | i@(.signs ..) | i@(.vshift ..) | i@(.extw ..) | i@(.bytes ..) => i
where
  src : VSrc → VSrc
    | .mem a => .mem (renameAddr r a)
    | x => x

def renameAtomic (r : String → String) : XAtomic → XAtomic
  | .locked op => .locked (renameOp r op)
  | .xadd w a q => .xadd w (renameAddr r a) q
  | .cmpxchg w a q => .cmpxchg w (renameAddr r a) q
  | .mfence => .mfence

def renameDir (r : String → String) : XDir → XDir
  | .instr (.base (.regular a w o)) => .instr (.base (.regular a w (renameOp r o)))
  | .instr (.fp i) => .instr (.fp (renameFp r i))
  | .instr (.atomic i) => .instr (.atomic (renameAtomic r i))
  | .word b c => .word b (renameConst r c)
  | d => d
end

/-- Does the directive call the function `f`, jump to it or take its address, and nothing else with it? -/
def takesFunction (f : String) : XDir → Bool
  | .instr (.base (.regular _ _ op)) =>
    match op with
    | .call (.rel (.sub (.label l) .after_current_instruction)) | .jmp (.rel (.sub (.label l) .after_current_instruction))
    | .jcc _ l => l == f
    | .lea _ a => a.base == some .rip && a.idx.isNone && a.disp == .sub (.label f) .after_current_instruction
    | _ => false
  | .word 8 (.label l) => l == f
  | _ => false

/-- The directive with the labels that it means. After a renaming, all its labels have to be the new ones, and the way
back has to lead to the original. -/
def bindLabels (defs : Defs) : Src × XDir → IO (Src × XDir)
  | (s, .label l) => return (s, .label (← meant defs s l))
  | (s, d) => do
    let old := usedLabels d
    let new ← old.mapM (meant defs s)
    if new == old then return (s, d)
    let change (a b : List String) (l : String) := ((a.zip b).lookup l).getD l
    let d' := renameDir (change old new) d
    if usedLabels d' != new || renameDir (change new old) d' != d then s.fail "a label cannot be renamed here"
    for (l, n) in old.zip new do
      if !defs.contains l && n != l && !takesFunction n d' then s.fail s!"{l} is a function, and this is no call of it"
    return (s, d')

/-! ## Printing -/

/-- A distance from the instruction itself. The assembler would read `#12` as an absolute address. -/
def away (d : Int64) : String := if d < 0 then s!".-{d.toInt.natAbs}" else s!".+{d}"

def showDir : ADir → String
  | .instr (.base ⟨.W64, .ADR r (.int64 d)⟩) => s!"    adr {Kraken.AArch64.Print.regOrZr r}, {away d}"
  | .instr (.base ⟨.W64, .CBZ r (.int64 d)⟩) => s!"    cbz {Kraken.AArch64.Print.regOrZr r}, {away d}"
  | .instr (.base ⟨.W64, .CBNZ r (.int64 d)⟩) => s!"    cbnz {Kraken.AArch64.Print.regOrZr r}, {away d}"
  | .label l => s!"{l}:"
  | .align a none => s!"    .balign {a}"
  | .byteArray b => if b.data.all (· == 0) then s!"    .zero {b.size}" else "    " ++ toString (.byteArray b : Kraken.AArch64.Directive)
  | .instr (.base i) => "    " ++ toString i
  | .instr (.vec i) => "    " ++ showV i
  | .instr (.atomic i) => "    " ++ showAmo i
  | .word b e => base (.word b e)
  | .align a f => base (.align a f)
  | .nop b => base (.nop b)
  | .nops b => base (.nops b)
where
  base (d : Kraken.AArch64.Directive) : String := "    " ++ toString d

def showPart (head : Array String) (kind : String) (globals : Array String) (ds : List ADir) : Array String :=
  ds.foldl (init := head) fun out d =>
    match d with
    | .label l => (if globals.contains l then out ++ #[s!"    .globl {l}", s!"    .type {l}, %{kind}"] else out).push (showDir d)
    | d => out.push (showDir d)

/-! ## The program -/

def translateFiles (files : List String) : IO (Array String) := do
  let mut input : Input := {}
  for f in files do input ← readFile f input
  let gap : Src × XDir := (⟨"", 0, ""⟩, .align 4096 none)
  let code ← parse input.text
  let data ← [input.rodata, input.data, input.bss ++ input.common].mapM parse
  let defs ← definitions input.globals (data.foldl (· ++ ·) code)
  let code ← code.mapM (bindLabels defs)
  let data ← data.mapM (·.mapM (bindLabels defs))
  let globals := input.globals.map fun (_, l) => if l == "main" then mainLabel else l
  let all := data.foldl (init := code) fun p d => (p.push gap) ++ d
  let p := all.map (·.2)
  let definedLabels : Std.HashSet String := .ofArray (p.filterMap fun d => match d with | .label l => some l | _ => none)
  -- what the library defines: no flag is live there
  let outside := (Std.HashSet.ofArray (p.flatMap fun d => (usedLabels d).toArray)).toArray.filter fun l =>
    !(definedLabels.contains l)
  let functions := CLibrary.adapters.toArray.filter fun (n, _) => outside.contains (CLibrary.label n)
  let (live, labels) := analyse p (.ofList (outside.toList.map (·, .none)))
  let L : LabelLive := (labels[·]?)
  let entries := code.toList.filterMap fun (_, d) => match d with
    | .label l => if globals.contains l then some l else none
    | _ => none
  match translateProgram (fun i => (live[i]?).getD .none) L entries p.toList with
  | none =>
    for l in entries do
      if L l != some .none then throw (.userError s!"{l}: a flag is used that the caller would have to set")
    for i in [0:p.size] do
      if (trDir L live[i]! ((live[i + 1]?).getD .none) p[i]!).isNone then
        if let some (s, _) := all[i]? then s.fail "this is not translated"
    throw (.userError "not translated")
  | some q =>
    -- a directive of data stays one directive, so the parts are found from the end
    let [ro, da, bs] := data.map Array.size | throw (.userError "not three parts")
    let q := q.toArray
    let e3 := q.size - bs; let e2 := e3 - 1 - da; let e1 := e2 - 1 - ro
    let part a b := (q.extract a b).toList
    IO.eprintln s!"{p.size - 3} directives became {q.size - 3}; {entries.length} entries"
    let lse := q.any fun d => match d with | .instr (.atomic i) => i.lse | _ => false
    let mut out := (if lse then #["    .arch_extension lse"] else #[]) ++ #["    .text"]
    for (n, code) in functions.qsort (·.1 < ·.1) do
      let l := CLibrary.label n
      out := out ++ #[s!"    .type {l}, %function", s!"{l}:"] ++ (code.map ("    " ++ ·)).toArray
    out := out ++ showPart #[] "function" globals (part 0 (e1 - 1))
    if ro > 0 then out := out ++ showPart #["    .section .rodata"] "object" globals (part e1 (e2 - 1))
    if da > 0 then out := out ++ showPart #["    .data"] "object" globals (part e2 (e3 - 1))
    if bs > 0 then out := out ++ showPart #["    .bss"] "object" globals (part e3 q.size)
    return out.push "    .section .note.GNU-stack,\"\",%progbits"

def main (args : List String) : IO UInt32 := do
  let (files, out) := match args.span (· != "-o") with
    | (a, ["-o", o]) => (a, some o)
    | (a, "-o" :: o :: b) => (a ++ b, some o)
    | (a, _) => (a, none)
  if files.isEmpty || files.any (·.startsWith "-") || (out.isNone && args.contains "-o") then
    IO.eprintln "usage: x86arm FILE.s ... [-o OUT.s]"
    return 2
  try
    let text := "\n".intercalate (← translateFiles files).toList ++ "\n"
    match out with
    | some o => IO.FS.writeFile o text
    | none => IO.print text
    return 0
  catch e =>
    IO.eprintln s!"x86arm: {e}"
    return 1
