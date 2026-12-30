import X86Arm.Translate
import Kraken.AArch64.Print

/-!
# The instructions for floating point and vectors as text

How they are read from x86-64 assembly and printed as AArch64 assembly. Like `Main.lean`, **this is trusted**. A line that
is not known here goes on to Kraken's parser, which knows none of these instructions, so it ends as an error.
-/

namespace X86Arm

open Kraken.AArch64 (RegWidth XReg XRegOrXzr)
open Kraken.X64 (Reg64 AddrExpr)

/-- What a line of the input is: a directive, or the text of an instruction for Kraken's parser and what to make of the
result. -/
inductive Item
  | dir (d : XDir)
  | ins (s : String) (f : Kraken.X64.Directive → Option XDir)

/-- An instruction as it is. -/
def Item.plain (s : String) : Item := .ins s fun
  | .instr i => some (.instr (.base i))
  | _ => none

/-! ## Reading -/

inductive Arg
  | xmm (x : Xmm)
  | gpr (w : RegWidth) (r : Reg64)
  | imm (n : Nat)
  | mem (s : String)

def gprs : List (String × RegWidth × Reg64) :=
  [("rax", .W64, .rax), ("rbx", .W64, .rbx), ("rcx", .W64, .rcx), ("rdx", .W64, .rdx), ("rsi", .W64, .rsi), ("rdi", .W64, .rdi),
   ("rbp", .W64, .rbp), ("rsp", .W64, .rsp), ("r8", .W64, .r8), ("r9", .W64, .r9), ("r10", .W64, .r10), ("r11", .W64, .r11),
   ("r12", .W64, .r12), ("r13", .W64, .r13), ("r14", .W64, .r14), ("r15", .W64, .r15),
   ("eax", .W32, .rax), ("ebx", .W32, .rbx), ("ecx", .W32, .rcx), ("edx", .W32, .rdx), ("esi", .W32, .rsi), ("edi", .W32, .rdi),
   ("ebp", .W32, .rbp), ("esp", .W32, .rsp), ("r8d", .W32, .r8), ("r9d", .W32, .r9), ("r10d", .W32, .r10), ("r11d", .W32, .r11),
   ("r12d", .W32, .r12), ("r13d", .W32, .r13), ("r14d", .W32, .r14), ("r15d", .W32, .r15)]

def xmms : List (String × Xmm) := (List.finRange 16).map fun i => (s!"xmm{i.val}", i)

/-- A number of the assembler. -/
def number (s : String) : Option Int :=
  let (neg, s) := if s.startsWith "-" then (true, (s.drop 1).toString) else (false, s)
  let (base, ds) := if s.startsWith "0x" then (16, (s.drop 2).toString.toLower.toList) else (10, s.toList)
  -- a leading 0 is an octal number for the assembler
  if ds.isEmpty || (base == 10 && ds.length > 1 && ds.head? == some '0') then none else
  (ds.foldlM (init := (0 : Nat)) fun (n : Nat) (c : Char) =>
    if c.isDigit then some (base * n + (c.toNat - '0'.toNat))
    else if base == 16 && 'a' ≤ c && c ≤ 'f' then some (base * n + (c.toNat - 'a'.toNat + 10)) else none).map
    fun n => if neg then -(n : Int) else n

def arg (s : String) : Option Arg :=
  let name := (s.drop 1).toString
  if s.startsWith "%" then
    match xmms.lookup name, gprs.lookup name with
    | some x, _ => some (.xmm x)
    | _, some (w, r) => some (.gpr w r)
    | _, _ => none
  else if s.startsWith "$" then do
    let n ← number name
    if 0 ≤ n then some (.imm n.toNat) else none
  else if s.isEmpty then none else some (.mem s)

/-- The operands: commas inside of parentheses are part of one. -/
def args (s : String) : List String := Id.run do
  let mut out : List String := []
  let mut now := ""
  let mut depth := 0
  for c in s.toList do
    if c == ',' && depth == 0 then
      out := out ++ [now.trimAscii.toString]; now := ""
    else
      if c == '(' then depth := depth + 1
      if c == ')' then depth := depth - 1
      now := now.push c
  return out ++ [now.trimAscii.toString]

def fp (i : XFp) : Option Item := some (.dir (.instr (.fp i)))

/-- With the address that `s` is: Kraken's parser reads it as the operand of a `leaq`. -/
def withAddr (s : String) (k : AddrExpr → XFp) : Option Item := some (.ins s!"leaq {s}, %rax" fun
  | .instr (.regular .W64 .W64 (.lea _ a)) => some (.instr (.fp (k a)))
  | _ => none)

def withSrc (a : Arg) (k : VSrc → XFp) : Option Item :=
  match a with
  | .xmm x => fp (k (.reg x))
  | .mem s => withAddr s fun a => k (.mem a)
  | _ => none

/-- `ss`, `sd`, `ps`, `pd`: the numbers, and whether the instruction is about all of them. -/
def precs : List (String × Prec × Bool) := [("ss", .s, false), ("sd", .d, false), ("ps", .s, true), ("pd", .d, true)]

/-- In the order of their numbers in `cmpsd $n`. -/
def preds : List (String × Pred) :=
  [("eq", .eq), ("lt", .lt), ("le", .le), ("unord", .unord), ("neq", .neq), ("nlt", .nlt), ("nle", .nle), ("ord", .ord)]

/-- The operations with a source and a destination, by their names. -/
def twoOperands : List (String × (Xmm → VSrc → XFp)) :=
  (precs.flatMap fun (e, p, full) =>
    [("add" ++ e, .bin (.arith .add) p full), ("sub" ++ e, .bin (.arith .sub) p full), ("mul" ++ e, .bin (.arith .mul) p full),
     ("div" ++ e, .bin (.arith .div) p full), ("min" ++ e, .bin .min p full), ("max" ++ e, .bin .max p full),
     ("sqrt" ++ e, .sqrt p full)] ++
    preds.map fun (n, c) => ("cmp" ++ n ++ e, .bin (.cmp c) p full)) ++
  [("andps", .logic .and), ("andpd", .logic .and), ("pand", .logic .and),
   ("andnps", .logic .bic), ("andnpd", .logic .bic), ("pandn", .logic .bic),
   ("orps", .logic .orr), ("orpd", .logic .orr), ("por", .logic .orr),
   ("xorps", .logic .eor), ("xorpd", .logic .eor), ("pxor", .logic .eor),
   ("ucomiss", .comi .s), ("comiss", .comi .s), ("ucomisd", .comi .d), ("comisd", .comi .d),
   ("cvtss2sd", .convert .s), ("cvtsd2ss", .convert .d),
   ("unpcklps", .sel ⟨some 0, some 4, some 1, some 5⟩ .b16 true), ("punpckldq", .sel ⟨some 0, some 4, some 1, some 5⟩ .b16 true),
   ("unpckhps", .sel ⟨some 2, some 6, some 3, some 7⟩ .b16 true), ("punpckhdq", .sel ⟨some 2, some 6, some 3, some 7⟩ .b16 true),
   ("unpcklpd", .sel ⟨some 0, some 1, some 4, some 5⟩ .b16 true), ("punpcklqdq", .sel ⟨some 0, some 1, some 4, some 5⟩ .b16 true),
   ("unpckhpd", .sel ⟨some 2, some 3, some 6, some 7⟩ .b16 true), ("punpckhqdq", .sel ⟨some 2, some 3, some 6, some 7⟩ .b16 true)]

/-- Moves of a whole register: does the address have to be aligned? -/
def wholeMoves : List (String × Bool) :=
  [("movaps", true), ("movapd", true), ("movdqa", true), ("movups", false), ("movupd", false), ("movdqu", false)]

/-- The part of the source `imm` picks as its `i`th choice from the four numbers at `at_`. -/
def pick (imm i at_ : Nat) : Option (Fin 8) := some (Fin.ofNat 8 (at_ + imm / 4 ^ i % 4))

/-- The integer of the conversions: the letter at the end of the name, if there is one, has to fit the register. -/
def intWidth (letter : String) (a : Arg) : Option RegWidth :=
  match letter, a with
  | "", .gpr w _ | "l", .gpr w@.W32 _ | "q", .gpr w@.W64 _ => some w
  | "l", .mem _ => some .W32
  | "q", .mem _ => some .W64
  | _, _ => none

/-! ### Vectors of integers -/

/-- The sizes by the letters at the ends of names. -/
def sizes : List (String × ESize) := [("b", .b), ("w", .h), ("d", .s), ("q", .d)]

/-- The operations on vectors of integers with a source and a destination. -/
def intOperands : List (String × XInt) :=
  let of (names : String) (op : IBin) (es : List (String × ESize)) : List (String × XInt) :=
    (names.splitOn " ").flatMap fun n => es.map fun (l, e) => (n ++ l, .bin op e)
  of "padd" .add sizes ++ of "psub" .sub sizes ++
  of "padds" .addS (sizes.take 2) ++ of "paddus" .addU (sizes.take 2) ++ of "psubs" .subS (sizes.take 2) ++ of "psubus" .subU (sizes.take 2) ++
  of "pcmpeq" .eq (sizes.take 3) ++ of "pcmpgt" .gt (sizes.take 3) ++ of "pavg" .avg (sizes.take 2) ++
  [("pmullw", .bin .mul .h), ("pminub", .bin .minU .b), ("pmaxub", .bin .maxU .b), ("pminsw", .bin .minS .h), ("pmaxsw", .bin .maxS .h),
   ("pmulhw", .mulHigh true), ("pmulhuw", .mulHigh false), ("pmuludq", .mulEven), ("pmaddwd", .mulAdd), ("psadbw", .sad),
   ("psllw", .shift .left .h), ("pslld", .shift .left .s), ("psllq", .shift .left .d),
   ("psrlw", .shift .right .h), ("psrld", .shift .right .s), ("psrlq", .shift .right .d),
   ("psraw", .shift .sright .h), ("psrad", .shift .sright .s),
   ("punpcklbw", .unpack false .b), ("punpcklwd", .unpack false .h), ("punpckhbw", .unpack true .b), ("punpckhwd", .unpack true .h),
   ("packsswb", .pack true .h), ("packssdw", .pack true .s), ("packuswb", .pack false .h),
   ("cvtdq2ps", .ofInts .s), ("cvtdq2pd", .ofInts .d),
   ("cvttps2dq", .toInts .s .zero), ("cvtps2dq", .toInts .s .near), ("cvttpd2dq", .toInts .d .zero), ("cvtpd2dq", .toInts .d .near),
   ("cvtps2pd", .convert .s), ("cvtpd2ps", .convert .d)]

/-- An instruction on vectors of integers, or a conversion of a vector. -/
def intItem (w : String) (as : List Arg) : Option Item :=
  match w, as with
  | "pmovmskb", [.xmm x, .gpr _ r] => fp (.bytes r x)
  | "pinsrw", [.imm n, a, .xmm d] =>
    if h : n < 8 then
      match a with
      | .gpr .W32 r => fp (.insw ⟨n, h⟩ d (.reg (.low r .W16)))
      | .mem a => withAddr a fun a => .insw ⟨n, h⟩ d (.mem a)
      | _ => none
    else none
  | "pextrw", [.imm n, .xmm x, .gpr _ r] => if h : n < 8 then fp (.extw ⟨n, h⟩ r x) else none
  | "pslldq", [.imm n, .xmm d] => if n < 256 then fp (.vshift (.bytes true (.ofNat 8 n)) d) else none
  | "psrldq", [.imm n, .xmm d] => if n < 256 then fp (.vshift (.bytes false (.ofNat 8 n)) d) else none
  | w, [.imm n, a, .xmm d] =>
    let at_ (i : Nat) : Fin 4 := .ofNat 4 (n / 4 ^ i)
    if n < 256 ∧ (w = "pshuflw" ∨ w = "pshufhw") then
      withSrc a fun s => .vint (.shufWords (w = "pshufhw") (at_ 0) (at_ 1) (at_ 2) (at_ 3)) d s
    else none
  | w, [a, .xmm d] =>
    match intOperands.lookup w, a with
    | some (.shift op e), .imm n => if n < 256 then fp (.vshift (.elems op e (.ofNat 8 n)) d) else none
    | some op, a => withSrc a (.vint op d)
    | none, _ => none
  | _, _ => none

/-- An instruction with an `xmm` register, if it is one of these. -/
def floatItem (l : String) : Option Item := do
  let w := (l.splitOn " ").headD ""
  let as ← (args (l.drop w.length).toString).mapM arg
  if let some i := intItem w as then return i
  let fromInt := [("cvtsi2ss", Prec.s), ("cvtsi2sd", .d)].find? fun x => w.startsWith x.1
  let toInt := [("cvttss2si", Prec.s, Rnd.zero), ("cvttsd2si", .d, .zero), ("cvtss2si", .s, .near), ("cvtsd2si", .d, .near)].find?
    fun x => w.startsWith x.1
  match w, as with
  | "movss", [.xmm x, .xmm d] => fp (.sel ⟨some 4, some 1, some 2, some 3⟩ .b4 false d (.reg x))
  | "movsd", [.xmm x, .xmm d] => fp (.sel ⟨some 4, some 5, some 2, some 3⟩ .b8 false d (.reg x))
  | "movq", [.xmm x, .xmm d] => fp (.sel ⟨some 4, some 5, none, none⟩ .b8 false d (.reg x))
  -- a load has zeros above what it reads
  | "movss", [.mem a, .xmm d] | "movd", [.mem a, .xmm d] => withAddr a fun a => .sel .src .b4 false d (.mem a)
  | "movsd", [.mem a, .xmm d] | "movq", [.mem a, .xmm d] => withAddr a fun a => .sel .src .b8 false d (.mem a)
  | "movss", [.xmm x, .mem a] | "movd", [.xmm x, .mem a] => withAddr a fun a => .store .b4 false false a x
  | "movsd", [.xmm x, .mem a] | "movq", [.xmm x, .mem a] | "movlpd", [.xmm x, .mem a] | "movlps", [.xmm x, .mem a] =>
    withAddr a fun a => .store .b8 false false a x
  | "movhpd", [.xmm x, .mem a] | "movhps", [.xmm x, .mem a] => withAddr a fun a => .store .b8 false true a x
  | "movlpd", [.mem a, .xmm d] | "movlps", [.mem a, .xmm d] =>
    withAddr a fun a => .sel ⟨some 4, some 5, some 2, some 3⟩ .b8 false d (.mem a)
  | "movhpd", [.mem a, .xmm d] | "movhps", [.mem a, .xmm d] =>
    withAddr a fun a => .sel ⟨some 0, some 1, some 4, some 5⟩ .b8 false d (.mem a)
  | "movhlps", [.xmm x, .xmm d] => fp (.sel ⟨some 6, some 7, some 2, some 3⟩ .b16 false d (.reg x))
  | "movlhps", [.xmm x, .xmm d] => fp (.sel ⟨some 0, some 1, some 4, some 5⟩ .b16 false d (.reg x))
  | "movd", [.gpr .W32 r, .xmm d] => fp (.ofGpr .W32 d r)
  | "movq", [.gpr .W64 r, .xmm d] => fp (.ofGpr .W64 d r)
  | "movd", [.xmm x, .gpr .W32 r] => fp (.toGpr .W32 r x)
  | "movq", [.xmm x, .gpr .W64 r] => fp (.toGpr .W64 r x)
  | "movmskps", [.xmm x, .gpr _ r] => fp (.signs .s r x)
  | "movmskpd", [.xmm x, .gpr _ r] => fp (.signs .d r x)
  | "shufps", [.imm n, a, .xmm d] =>
    if n < 256 then withSrc a (.sel ⟨pick n 0 0, pick n 1 0, pick n 2 4, pick n 3 4⟩ .b16 true d) else none
  | "pshufd", [.imm n, a, .xmm d] =>
    if n < 256 then withSrc a (.sel ⟨pick n 0 4, pick n 1 4, pick n 2 4, pick n 3 4⟩ .b16 true d) else none
  | "shufpd", [.imm n, a, .xmm d] =>
    if n < 4 then
      let x := 2 * (n % 2); let y := 4 + 2 * (n / 2)
      withSrc a (.sel ⟨some (.ofNat 8 x), some (.ofNat 8 (x + 1)), some (.ofNat 8 y), some (.ofNat 8 (y + 1))⟩ .b16 true d)
    else none
  | w, [.imm n, a, .xmm d] =>
    let (_, c) ← preds[n]?
    let (_, p, full) ← precs.find? fun (e, _) => w == "cmp" ++ e
    withSrc a (.bin (.cmp c) p full d)
  | w, [a, b] =>
    match twoOperands.lookup w, wholeMoves.lookup w, a, b with
    | some k, _, a, .xmm d => withSrc a (k d)
    | _, some al, a, .xmm d => withSrc a (.sel .src .b16 al d)
    | _, some al, .xmm x, .mem a => withAddr a fun a => .store .b16 al false a x
    | _, _, a, .xmm d =>
      let (n, p) ← fromInt
      match ← intWidth (w.drop n.length).toString a, a with
      | .W32, .gpr _ r => fp (.ofInt p (w := .W32) d (.reg (.low r .W32)))
      | .W64, .gpr _ r => fp (.ofInt p (w := .W64) d (.reg (.low r .W64)))
      | .W32, .mem a => withAddr a fun a => .ofInt p (w := .W32) d (.mem a)
      | .W64, .mem a => withAddr a fun a => .ofInt p (w := .W64) d (.mem a)
      | _, _ => none
    | _, _, a, .gpr _ r =>
      let (n, p, rnd) ← toInt
      let iw ← intWidth (w.drop n.length).toString b
      withSrc a (.toInt p rnd iw r)
    | _, _, _, _ => none
  | _, _ => none

/-! ## Printing -/

def VReg.num : VReg → Nat
  | .x i => i.val
  | .t i => 16 + i.val

/-- The register as one number. -/
def VReg.one (p : Prec) (r : VReg) : String := (match p with | .s => "s" | .d => "d") ++ toString r.num
/-- As a vector of numbers. -/
def VReg.all (p : Prec) (r : VReg) : String := s!"v{r.num}." ++ (match p with | .s => "4s" | .d => "2d")
def VReg.lane (p : Prec) (r : VReg) (i : Nat) : String := s!"v{r.num}." ++ (match p with | .s => "s" | .d => "d") ++ s!"[{i}]"
def ESize.letter : ESize → String
  | .b => "b" | .h => "h" | .s => "s" | .d => "d"
/-- As a vector of integers. -/
def VReg.elems (e : ESize) (r : VReg) : String := s!"v{r.num}.{e.count}{e.letter}"
/-- Its lower half. -/
def VReg.elemsLow (e : ESize) (r : VReg) : String := s!"v{r.num}.{e.count / 2}{e.letter}"
def VReg.elem (e : ESize) (r : VReg) (i : Nat) : String := s!"v{r.num}.{e.letter}[{i}]"
def VReg.bytes (r : VReg) : String := s!"v{r.num}.16b"

def showGpr (w : RegWidth) : XRegOrXzr → String
  | .reg r => Kraken.AArch64.Print.xreg w r
  | .XZR => match w with | .W32 => "wzr" | .W64 => "xzr"

def Prec.gpr : Prec → RegWidth
  | .s => .W32 | .d => .W64

def ESize.gpr : ESize → RegWidth
  | .d => .W64 | _ => .W32

def showTwo (d a b : VReg) : VBin → String
  | .each op e =>
    let n := match op with
      | .add => "add" | .sub => "sub" | .addS => "sqadd" | .addU => "uqadd" | .subS => "sqsub" | .subU => "uqsub" | .mul => "mul"
      | .eq => "cmeq" | .gt => "cmgt" | .minU => "umin" | .maxU => "umax" | .minS => "smin" | .maxS => "smax" | .avg => "urhadd"
    all n e
  | .shift signed e => all (if signed then "sshl" else "ushl") e
  | .zip hi e => all (if hi then "zip2" else "zip1") e
  | .uzp odd e => all (if odd then "uzp2" else "uzp1") e
  | .mull signed hi e =>
    let n := if signed then "smull" else "umull"
    if hi then s!"{n}2 {d.elems e.twice}, {a.elems e}, {b.elems e}" else s!"{n} {d.elems e.twice}, {a.elemsLow e}, {b.elemsLow e}"
  | .addp e => all "addp" e
  | .uabd e => all "uabd" e
  | .ext k => s!"ext {d.bytes}, {a.bytes}, {b.bytes}, #{k.val}"
where
  all (n : String) (e : ESize) : String := s!"{n} {d.elems e}, {a.elems e}, {b.elems e}"

def showOne (d a : VReg) : VUn → String
  | .shift op e k => s!"{match op with | .left => "shl" | .right => "ushr" | .sright => "sshr"} {d.elems e}, {a.elems e}, #{k}"
  | .uqshl e k => s!"uqshl {d.elems e}, {a.elems e}, #{k}"
  | .dup e => s!"dup {d.elems e}, {a.elem e 0}"
  | .neg e => s!"neg {d.elems e}, {a.elems e}"
  | .xtn signed hi e =>
    let n := if signed then "sqxtn" else "sqxtun"
    if hi then s!"{n}2 {d.elems e.half}, {a.elems e}" else s!"{n} {d.elemsLow e.half}, {a.elems e}"
  | .uaddlp e => s!"uaddlp {d.elems e.twice}, {a.elems e}"
  | .ins e i j => s!"mov {d.elem e i}, {a.elem e j}"
  | .sxtl => s!"sxtl {d.elems .d}, {a.elemsLow .s}"
  | .scvtf p => s!"scvtf {d.all p}, {a.all p}"
  | .toInt p r signed =>
    let n := "fcvt" ++ (match r with | .zero => "z" | .near => "n") ++ (if signed then "s" else "u")
    s!"{n} {d.all p}, {a.all p}"
  | .fcvt .s => s!"fcvtl {d.elems .d}, {a.elemsLow .s}"
  | .fcvt .d => s!"fcvtn {d.elemsLow .s}, {a.elems .d}"

def showV : V → String
  | .ld n d b o => access "ld" n d b o
  | .st n x b o => access "st" n x b o
  | .mov d a => s!"mov {d.bytes}, {a.bytes}"
  | .ins p d i a j => s!"mov {d.lane p i}, {a.lane p j}"
  | .umov p d a i => s!"umov {showGpr p.gpr (.reg d)}, {a.lane p i}"
  | .fmov p d a => s!"fmov {d.one p}, {showGpr p.gpr a}"
  | .bin op p full d a b =>
    let n := match op with | .add => "fadd" | .sub => "fsub" | .mul => "fmul" | .div => "fdiv"
    s!"{n} {num p full d}, {num p full a}, {num p full b}"
  | .sqrt p full d a => s!"fsqrt {num p full d}, {num p full a}"
  | .cm c p d a b =>
    let n := match c with | .eq => "fcmeq" | .ge => "fcmge" | .gt => "fcmgt"
    s!"{n} {d.all p}, {a.all p}, {b.all p}"
  | .logic op d a b =>
    let n := match op with | .and => "and" | .bic => "bic" | .orr => "orr" | .eor => "eor"
    s!"{n} {d.bytes}, {a.bytes}, {b.bytes}"
  | .not d a => s!"mvn {d.bytes}, {a.bytes}"
  | .bsl d a b => s!"bsl {d.bytes}, {a.bytes}, {b.bytes}"
  | .shl p d a k => s!"shl {d.all p}, {a.all p}, #{k.val}"
  | .cmp p a b => s!"fcmp {a.one p}, {b.one p}"
  | .ccmp p a b => s!"fccmp {a.one p}, {b.one p}, #5, vc"
  | .scvtf p w d a => s!"scvtf {d.one p}, {showGpr w a}"
  | .toInt p r signed w d a =>
    let n := "fcvt" ++ (match r with | .zero => "z" | .near => "n") ++ (if signed then "s" else "u")
    s!"{n} {showGpr w (.reg d)}, {a.one p}"
  | .fcvt p d a => s!"fcvt {d.one p.other}, {a.one p}"
  | .two op d a b => showTwo d a b op
  | .one op d a => showOne d a op
  | .insr e d i a => s!"mov {d.elem e i}, {showGpr e.gpr a}"
  | .umove e d a i => s!"umov {showGpr e.gpr (.reg d)}, {a.elem e i}"
where
  num (p : Prec) (full : Bool) (r : VReg) : String := if full then r.all p else r.one p
  access (n : String) (m : MSize) (r : VReg) (b : XReg) (o : Off) : String :=
    let reg := (match m with | .b4 => "s" | .b8 => "d" | .b16 => "q") ++ toString r.num
    let base := showGpr .W64 (.reg b)
    match o with
    | .scaled i => s!"{n}r {reg}, [{base}, #{i.toNat * m.bytes}]"
    | .unscaled i => s!"{n}ur {reg}, [{base}, #{i.toInt}]"

end X86Arm
