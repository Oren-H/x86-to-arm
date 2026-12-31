import X86Arm.Machine

/-!
# The translator

One x86-64 directive becomes a list of AArch64 directives. An instruction form that is not in the list below makes the
translator answer `none`: it never guesses.

* **Registers.** `gpr` gives each x86-64 register its own X register. `rsp` is a general register, not `SP`: the
  processor checks the alignment of `SP`. `X16`, `X17` and `X19` to `X21` are scratch.
* **Flags.** Where a flag is live, `N = sf`, `Z = zf`, `V = of` and `C = not cf`: a compare gives exactly this. Which
  flags are live where is an annotation of the program (`Live`), found by code that is not trusted and checked here.
-/

namespace X86Arm

open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand ShiftCountExpr)

abbrev XOp := Kraken.X64.Operation

/-! ## Registers -/

/-- The X register that holds an x86-64 register. -/
def gpr : Reg64 → XReg
  | .rax => .X0 | .rcx => .X1 | .rdx => .X2 | .rbx => .X3
  | .rsp => .X4 | .rbp => .X5 | .rsi => .X6 | .rdi => .X7
  | .r8 => .X8 | .r9 => .X9 | .r10 => .X10 | .r11 => .X11
  | .r12 => .X12 | .r13 => .X13 | .r14 => .X14 | .r15 => .X15

/-- Scratch: an address. -/
abbrev TA : XReg := .X16
/-- Scratch: the source operand. -/
abbrev TS : XReg := .X17
/-- Scratch: the destination operand and the result. -/
abbrev TD : XReg := .X19
abbrev T1 : XReg := .X20
abbrev T2 : XReg := .X21

/-! ## Flags -/

/-- The flags that are live at a place. -/
structure Live where
  cf : Bool := false
  zf : Bool := false
  sf : Bool := false
  of : Bool := false
  /-- The parity flag: that of the low 8 bits of an integer result (`trPar`). After a comparison of floating-point numbers
  it says that one of them is a NaN. -/
  pf : Bool := false
  deriving DecidableEq, Repr, Inhabited

def Live.none : Live := {}
def Live.sub (a b : Live) : Bool := (!a.cf || b.cf) && (!a.zf || b.zf) && (!a.sf || b.sf) && (!a.of || b.of) &&
  (!a.pf || b.pf)
def Live.union (a b : Live) : Live := ⟨a.cf || b.cf, a.zf || b.zf, a.sf || b.sf, a.of || b.of, a.pf || b.pf⟩

/-- The flags a condition reads, and the AArch64 condition with the same value. `V` is also
where the parity flag is, if that one is live: then `of` is not. -/
def cond : Kraken.X64.CondCode → Option (Live × Kraken.AArch64.CondCode)
  | .o => some ({ of := true }, .VS) | .no => some ({ of := true }, .VC)
  | .c => some ({ cf := true }, .CC) | .nc => some ({ cf := true }, .CS)
  | .z => some ({ zf := true }, .EQ) | .nz => some ({ zf := true }, .NE)
  | .be => some ({ cf := true, zf := true }, .LS) | .a => some ({ cf := true, zf := true }, .HI)
  | .s => some ({ sf := true }, .MI) | .ns => some ({ sf := true }, .PL)
  | .l => some ({ sf := true, of := true }, .LT) | .ge => some ({ sf := true, of := true }, .GE)
  | .le => some ({ sf := true, of := true, zf := true }, .LE)
  | .g => some ({ sf := true, of := true, zf := true }, .GT)
  | .p => some ({ pf := true }, .VS) | .np => some ({ pf := true }, .VC)

/-! ## Constants and addresses -/

def chunk (v : BitVec 64) (k : Fin 4) : BitVec 16 := v.extractLsb' (16 * k.val) 16

/-- `d := v`. -/
def loadImm (d : XReg) (v : BitVec 64) : List M :=
  if chunk v 3 = 0xffff#16 then
    M.movn d (~~~chunk v 0) 0 ::
      ([1, 2, 3].filterMap fun k => if chunk v k = 0xffff#16 then none else some (M.movk d (chunk v k) k))
  else
    M.movz d (chunk v 0) 0 ::
      ([1, 2, 3].filterMap fun k => if chunk v k = 0#16 then none else some (M.movk d (chunk v k) k))

/-- `d := n + v`; `T2` is used when `v` is large. -/
def addConst (d n : XReg) (v : BitVec 64) : List M :=
  if v = 0 then [.alu .orr .W64 d .XZR (.reg n)]
  else if v.toNat < 4096 then [.addi d n (v.setWidth 12) false]
  else if (-v).toNat < 4096 then [.subi d n ((-v).setWidth 12) false]
  else if v.toNat < 2 ^ 24 then [.addi d n ((v >>> 12).setWidth 12) true, .addi d d (v.setWidth 12) false]
  else loadImm T2 v ++ [.alu .add .W64 d (.reg n) (.reg T2)]

def scaleOf : Width → Fin 4
  | .W8 => 0 | .W16 => 1 | .W32 => 2 | .W64 => 3

/-- An address as a register and a constant; the code may write `t`. `lab` says which labels may be used as an
address. -/
def addrBase (lab : String → Bool) (t : XReg) (a : AddrExpr) : Option (List M × XReg × BitVec 64) :=
  match a with
  | ⟨some (.reg b), none, .int64 d⟩ => some ([], gpr b, d.toBitVec)
  | ⟨some (.reg b), some ⟨i, c⟩, .int64 d⟩ => some ([.addlsl t (.reg (gpr b)) (.reg (gpr i)) (scaleOf c)], t, d.toBitVec)
  | ⟨none, some ⟨i, c⟩, .int64 d⟩ => some ([.addlsl t .XZR (.reg (gpr i)) (scaleOf c)], t, d.toBitVec)
  -- a number alone: gcc writes `movl $0, 0` where it has proved that a null pointer is used
  | ⟨none, none, .int64 d⟩ => some (loadImm t d.toBitVec, t, 0)
  | ⟨some .rip, none, .sub (.label l) .after_current_instruction⟩ =>
    if lab l then some ([.adrp t l, .addlo t t l], t, 0) else none
  | ⟨some .rip, none, .sub (.add (.label l) (.int64 d)) .after_current_instruction⟩ =>
    if lab l then some ([.adrp t l, .addlo t t l], t, d.toBitVec) else none
  | ⟨some .rip, none, .sub (.sub (.label l) (.int64 d)) .after_current_instruction⟩ =>
    if lab l then some ([.adrp t l, .addlo t t l], t, -d.toBitVec) else none
  | _ => none

/-- `t := ` the address. -/
def addrReg (lab : String → Bool) (t : XReg) (a : AddrExpr) : Option (List M) :=
  match addrBase lab t a with
  | some (c, b, d) => some (c ++ addConst t b d)
  | none => none

def memW : Width → MemWidth
  | .W8 => .W8 | .W16 => .W16 | .W32 => .W32 | .W64 => .W64

/-- The offset `d` as a field of the instruction, if it has one. -/
def offset (w : Width) (d : BitVec 64) : Option Off :=
  let i := d.toNat / w.bytes
  if i < 4096 ∧ i * w.bytes = d.toNat then some (.scaled (BitVec.ofNat 12 i))
  else if -256 ≤ d.toInt ∧ d.toInt < 256 then some (.unscaled (d.setWidth 9))
  else none

/-- An address for a load or a store of the width `w`. -/
def addrMem (lab : String → Bool) (w : Width) (a : AddrExpr) : Option (List M × XReg × Off) :=
  match addrBase lab TA a with
  | some (c, b, d) =>
    match offset w d with
    | some o => some (c, b, o)
    | none => some (c ++ addConst TA b d, TA, .scaled 0)
  | none => none

/-! ## Operands -/

/-- The width of the registers that an operation of the width `w` uses. -/
def rw : Width → RegWidth
  | .W64 => .W64 | _ => .W32

def isWide : Width → Bool
  | .W32 | .W64 => true | _ => false

/-- Where a register or memory operand is after the code: its register, and for a memory operand its address. The low
bits of the register are the operand; the other bits are open. -/
structure Loc where
  code : List M
  reg : XReg
  mem : Option (XReg × Off)

def fetch (lab : String → Bool) (t : XReg) {w : Width} : RegOrMem w → Option Loc
  | .reg (.low r _) => some ⟨[], gpr r, none⟩
  -- `ah` to `dh`
  | .reg r => some ⟨[.lsri .W64 t (.reg (gpr r.base)) 8], t, none⟩
  | .mem a =>
    match addrMem lab w a with
    | some (c, b, o) => some ⟨c ++ [.ld (memW w) t b o], t, some (b, o)⟩
    | none => none

/-- A source operand: the code and the register. -/
def fetchSrc (lab : String → Bool) {w : Width} : Operand w → Option (List M × XRegOrXzr)
  | .regOrMem o => (fetch lab TS o).map fun l => (l.code, .reg l.reg)
  | .imm (.int64 v) => if v = 0 then some ([], .XZR) else some (loadImm TS v.toBitVec, .reg TS)
  | .imm _ => none

/-- Where the result of an operation goes: into the register itself for 32 and 64 bits, else into scratch. -/
def resReg {w : Width} : RegOrMem w → XReg
  | .reg (.low r _) => if isWide w then gpr r else TD
  | _ => TD

/-- From `resReg` to the destination; `m` is the address that `fetch` found. -/
def writeBack {w : Width} (d : RegOrMem w) (m : Option (XReg × Off)) : Option (List M) :=
  match d, m with
  | .reg (.low r _), _ =>
    match w with
    | .W8 => some [.bfi (gpr r) (.reg TD) false]
    | .W16 => some [.bfi (gpr r) (.reg TD) true]
    | _ => some []
  | .reg r, _ => some [.bfh (gpr r.base) (.reg TD)]
  | .mem _, some (b, o) => some [.st (memW w) (.reg TD) b o]
  | _, _ => none

/-! ## Flags after an operation -/

/-- `8`- and `16`-bit values move to the top of 32 bits, where a 32-bit operation gives their flags. -/
def up : Width → Fin 32
  | .W8 => 24 | .W16 => 16 | _ => 0

/-- The flags of a result, with `cf = of = false`: a comparison with 0. -/
def flagsOf (w : Width) (r : XReg) : List M :=
  if isWide w then [.subsi (rw w) .XZR r 0] else [.lsli .W32 T1 (.reg r) (up w), .subsi .W32 .XZR T1 0]

/-- After an addition `C` is the carry; `cf` needs its negation. Only `cf` is right after this. -/
def flipC : List M := [.csetn T1 .CS, .subsi .W64 .XZR T1 1]

/-- What `flipC` can do: `cf` alone. -/
def Live.addOk (l : Live) : Bool := !l.cf || (!l.zf && !l.sf && !l.of)

/-! ## The operations -/

inductive Bin | add | sub | and | or | xor
  deriving DecidableEq, Repr

def Bin.alu : Bin → Alu
  | .add => .add | .sub => .sub | .and => .and | .or => .orr | .xor => .eor

/-- `d := b op a` with the flags that are live. `d` may be `a` or `b`. -/
def binCode (op : Bin) (w : Width) (live : Live) (d : XReg) (b a : XRegOrXzr) : Option (List M) :=
  match op with
  | .add =>
    if !live.addOk then none else
    let flip := if live.cf then flipC else []
    if isWide w then some (.adds (rw w) (.reg d) b a :: flip)
    else if live = .none then some [.alu .add .W32 d b a]
    else some (.lsli .W32 T1 b (up w) :: .lsli .W32 T2 a (up w) :: .adds .W32 .XZR (.reg T1) (.reg T2) ::
      (flip ++ [.alu .add .W32 d b a]))
  | .sub =>
    if isWide w then some [.subs (rw w) (.reg d) b a]
    else if live = .none then some [.alu .sub .W32 d b a]
    else some [.lsli .W32 T1 b (up w), .lsli .W32 T2 a (up w), .subs .W32 .XZR (.reg T1) (.reg T2),
      .alu .sub .W32 d b a]
  | op =>
    if live = .none then some [.alu op.alu (rw w) d b a]
    else some (.alu op.alu (rw w) d b a :: flagsOf w d)

def binary (lab : String → Bool) (op : Bin) {w : Width} (live : Live) (d : RegOrMem w) (s : Operand w) :
    Option (List M) := do
  let l ← fetch lab TD d
  let (c, a) ← fetchSrc lab s
  let k ← binCode op w live (resReg d) (.reg l.reg) a
  let e ← writeBack d l.mem
  some (c ++ l.code ++ k ++ e)

def cmpCode (w : Width) (a b : XRegOrXzr) : List M :=
  if isWide w then [.subs (rw w) .XZR a b]
  else [.lsli .W32 T1 a (up w), .lsli .W32 T2 b (up w), .subs .W32 .XZR (.reg T1) (.reg T2)]

def testCode (w : Width) (live : Live) (a b : XRegOrXzr) : List M :=
  if isWide w && !live.cf then [.ands (rw w) .XZR a b]
  else .alu .and (rw w) TD a b :: flagsOf w TD

/-- An operation with one operand. -/
def unary (lab : String → Bool) {w : Width} (d : RegOrMem w) (k : XReg → XRegOrXzr → Option (List M)) :
    Option (List M) := do
  let l ← fetch lab TD d
  let c ← k (resReg d) (.reg l.reg)
  let e ← writeBack d l.mem
  some (l.code ++ c ++ e)

/-! ## 8 and 16 bits with a carry, or with the flags of `inc`, `dec` and `neg`

The operands go to the top of 32 bits, where AArch64 sets the flags as x86-64 does, and the result comes back down. After a
borrow the bits below the result are ones, so that the zero flag is not right there. -/

/-- `d := b - a`, with the borrow of the carry flag. -/
def sbbNarrow (w : Width) (d : XReg) (b a : XRegOrXzr) : List M :=
  [.lsli .W32 T1 b (up w), .lsli .W32 T2 a (up w), .sbcs .W32 (.reg T1) (.reg T1) (.reg T2), .lsri .W32 d (.reg T1) (up w)]

/-- `T2 := ~a` and `b - T2`, with a borrow where there is no carry; the carry flag is then the one of x86-64. -/
def adcNarrow (w : Width) (live : Live) (d : XReg) (b a : XRegOrXzr) : List M :=
  flipC ++ (loadImm T2 (-1) ++ (.alu .eor .W32 T2 a (.reg T2) :: sbbNarrow w d b (.reg T2))) ++
    (if live.cf then flipC else [])

/-- `d := a + 1` or `a - 1`; the carry flag is not the one of x86-64. -/
def stepNarrow (op : Bin) (w : Width) (d : XReg) (a : XRegOrXzr) : List M :=
  [.lsli .W32 T1 a (up w), .movz T2 1 0, .lsli .W32 T2 (.reg T2) (up w),
    (if op = .add then .adds .W32 (.reg T1) (.reg T1) (.reg T2) else .subs .W32 (.reg T1) (.reg T1) (.reg T2)),
    .lsri .W32 d (.reg T1) (up w)]

def negNarrow (w : Width) (d : XReg) (a : XRegOrXzr) : List M :=
  [.lsli .W32 T1 a (up w), .subs .W32 (.reg T1) .XZR (.reg T1), .lsri .W32 d (.reg T1) (up w)]

/-- `xchg` of two registers of 8 or 16 bits. -/
def xchgNarrow (lab : String → Bool) {w : Width} (r q : Reg w) : Option (List M) := do
  let x ← fetch lab TS (.reg r)
  let y ← fetch lab TD (.reg q)
  let e1 ← writeBack (.reg r) none
  let e2 ← writeBack (.reg q) none
  some (x.code ++ [.alu .orr .W64 TS .XZR (.reg x.reg)] ++ y.code ++ [.alu .orr .W64 TD .XZR (.reg y.reg)] ++ e1 ++
    [.alu .orr .W64 TD .XZR (.reg TS)] ++ e2)

inductive Sh | shl | shr | sar
  deriving DecidableEq, Repr

def Sh.imm (op : Sh) (w : RegWidth) (d : XReg) (a : XRegOrXzr) (k : Fin w.bits) : M :=
  match op with | .shl => .lsli w d a k | .shr => .lsri w d a k | .sar => .asri w d a k

/-- A shift of a 32- or 64-bit value by a constant that is not 0, or by `cl` where no flag is live. -/
def shiftCode (op : Sh) (w : Width) (live : Live) (c : ShiftCountExpr) (d : XReg) (a : XRegOrXzr) : Option (List M) :=
  if !isWide w || live.cf || live.of then none else
  match c with
  | .cl =>
    if live ≠ .none then none else
    some [.alu (match op with | .shl => .lslv | .shr => .lsrv | .sar => .asrv) (rw w) d a (.reg (gpr .rcx))]
  | .imm8 (.int64 v) =>
    let n := v.toBitVec.toNat
    if h : 0 < n ∧ n < (rw w).bits then
      some (op.imm (rw w) d a ⟨n, h.2⟩ :: if live = .none then [] else flagsOf w d)
    else none
  | _ => none

/-- Is it 16 bits, not 8? -/
def half : Width → Bool
  | .W16 => true | _ => false

/-- `T1` := an 8- or 16-bit value, extended to 32 bits: with its sign for `sar`, else with zeros. -/
def extend (op : Sh) (w : Width) (a : XRegOrXzr) : M :=
  match op with | .sar => .sxt .W32 T1 a (half w) | _ => .uxt T1 a (half w)

/-- A shift of an 8- or 16-bit value: one of its extension. For these widths too a count goes up to 31. -/
def narrowShift (op : Sh) (w : Width) (live : Live) (c : ShiftCountExpr) (d : XReg) (a : XRegOrXzr) : Option (List M) :=
  if isWide w || live.cf || live.of then none else
  match c with
  | .cl =>
    if live ≠ .none then none else
    some [extend op w a,
      .alu (match op with | .shl => .lslv | .shr => .lsrv | .sar => .asrv) .W32 d (.reg T1) (.reg (gpr .rcx))]
  | .imm8 (.int64 v) =>
    let n := v.toBitVec.toNat
    if h : 0 < n ∧ n < 32 then
      some (extend op w a :: op.imm .W32 d (.reg T1) ⟨n, h.2⟩ :: if live = .none then [] else flagsOf w d)
    else none
  | _ => none

/-- A register whose 32 or 64 bits are copies of the low bits of `a`, side by side: `T1` for 8 and 16 bits. A rotation
of it rotates every copy. -/
def copies (w : Width) (a : XRegOrXzr) : List M × XRegOrXzr :=
  match w with
  | .W8 => ([.lsli .W32 T2 a 8, .bfi T2 a false, .lsli .W32 T1 (.reg T2) 16, .bfi T1 (.reg T2) true], .reg T1)
  | .W16 => ([.lsli .W32 T1 a 16, .bfi T1 a true], .reg T1)
  | _ => ([], a)

/-- The rotation to the right that a rotation by `n` is. -/
def rotRight (left : Bool) (w : RegWidth) (n : Nat) : Fin w.bits :=
  ⟨(if left then w.bits - n % w.bits else n) % w.bits, Nat.mod_lt _ (by cases w <;> decide)⟩

/-- A rotation by a constant or by `cl`. No instruction here touches a flag, so `zf` and `sf` stay, as in x86-64. `cf`
and `of` must not be live after it. -/
def rotCode (left : Bool) (w : Width) (f live : Live) (c : ShiftCountExpr) (d : XReg) (a : XRegOrXzr) :
    Option (List M) :=
  if live.cf || live.of || !live.sub f then none else
  let (k, x) := copies w a
  match c with
  | .cl =>
    if left then some (k ++ [.alu .sub .W32 T2 .XZR (.reg (gpr .rcx)), .alu .rorv (rw w) d x (.reg T2)])
    else some (k ++ [.alu .rorv (rw w) d x (.reg (gpr .rcx))])
  | .imm8 (.int64 v) => some (k ++ [.rori (rw w) d x (rotRight left (rw w) v.toBitVec.toNat)])
  | _ => none

/-- `x := a + 1` or `a - 1` for 64 bits, where `cf` stays as it was and is live after. For the other flags `x` is added
to `-C` and `C`: that gives `x` again, and `C` as the carry. -/
def stepKeepC (op : Alu) (live : Live) (x : XReg) (a : XRegOrXzr) : Option (List M) :=
  if live.of then none else
  some ([.movz T1 1 0, .alu op .W64 x a (.reg T1)] ++
    if live.zf || live.sf then [.csetn T1 .CS, .subi T1 T1 1 false, .adcs .W64 .XZR (.reg x) (.reg T1)] else [])

/-- An operation that writes one bit of a register. -/
inductive BitOp | set | reset | flip
  deriving DecidableEq, Repr

/-- `bt` of a 32- or 64-bit register: `C` becomes the negation of the bit `i` of `a`, the other flags are open. The bit
goes to the top of `T1`, with zeros below it, and `0 - T1` borrows if it is 1. -/
def bitTest (w : Width) (a i : XRegOrXzr) : List M :=
  [.alu .lsrv (rw w) T1 a i, .lsli (rw w) T1 (.reg T1) ⟨(rw w).bits - 1, by cases w <;> decide⟩,
    .subs (rw w) .XZR .XZR (.reg T1)]

/-- `d := d` with its bit `i` set, cleared or flipped. -/
def bitWrite (op : BitOp) (w : Width) (d : XReg) (i : XRegOrXzr) : List M :=
  [.movz T2 1 0, .alu .lslv (rw w) T2 (.reg T2) i] ++ match op with
    | .set => [.alu .orr (rw w) d (.reg d) (.reg T2)]
    | .reset => [.alu .orr (rw w) d (.reg d) (.reg T2), .alu .eor (rw w) d (.reg d) (.reg T2)]
    | .flip => [.alu .eor (rw w) d (.reg d) (.reg T2)]

/-- One bit of a long division of `TD:TS` by `b`, where `TD < b`: the next bit of the quotient comes into `TS`. -/
def divStep (b : XRegOrXzr) : List M :=
  [.adds .W64 (.reg TS) (.reg TS) (.reg TS), .adcs .W64 (.reg TD) (.reg TD) (.reg TD), .csetn T1 .CC,
    .subs .W64 (.reg T2) (.reg TD) b, .sbcs .W64 .XZR (.reg T1) .XZR,
    .csel .W64 TD (.reg T2) (.reg TD) .CS, .adcs .W64 (.reg TS) (.reg TS) .XZR]

def divSteps (b : XRegOrXzr) : Nat → List M
  | 0 => []
  | n + 1 => divStep b ++ divSteps b n

/-- The division of `rdx:rax`. AArch64 has none of a value of 128 bits by one of 64, so that one goes bit by bit. -/
def divCode (w : Width) (b : XRegOrXzr) : Option (List M) :=
  let ax := XRegOrXzr.reg (gpr .rax)
  let dx := XRegOrXzr.reg (gpr .rdx)
  match w with
  | .W64 => some ([.alu .orr .W64 TS .XZR ax, .alu .orr .W64 TD .XZR dx] ++ divSteps b 64 ++
      [.alu .orr .W64 (gpr .rax) .XZR (.reg TS), .alu .orr .W64 (gpr .rdx) .XZR (.reg TD)])
  | .W32 => some [.lsli .W64 TS dx 32, .alu .orr .W32 TD .XZR ax, .alu .orr .W64 TS (.reg TS) (.reg TD),
      .alu .orr .W32 TD .XZR b, .alu .udiv .W64 T1 (.reg TS) (.reg TD),
      .msub .W32 (gpr .rdx) (.reg T1) (.reg TD) (.reg TS), .alu .orr .W32 (gpr .rax) .XZR (.reg T1)]
  | _ => none

/-- The signed division of `rdx:rax`. For 64 bits: the absolute values, the unsigned division, then the signs. A mask is
0 or -1, by the sign of a number, and `(x ^ mask) - mask` is `x` or `-x`. The mask of the quotient waits in `rax`, that
of the remainder is the one of the dividend. -/
def idivCode (w : Width) (b : XRegOrXzr) : Option (List M) :=
  let ax := XRegOrXzr.reg (gpr .rax)
  let dx := XRegOrXzr.reg (gpr .rdx)
  match w with
  | .W64 => some ([.asri .W64 T1 dx 63, .asri .W64 T2 b 63,
      .alu .eor .W64 TS ax (.reg T1), .alu .eor .W64 TD dx (.reg T1),
      .subs .W64 (.reg TS) (.reg TS) (.reg T1), .sbcs .W64 (.reg TD) (.reg TD) (.reg T1),
      .alu .eor .W64 TA b (.reg T2), .alu .sub .W64 TA (.reg TA) (.reg T2),
      .alu .eor .W64 (gpr .rax) (.reg T1) (.reg T2)] ++
      divSteps (.reg TA) 64 ++
      [.asri .W64 T1 dx 63, .alu .eor .W64 TS (.reg TS) ax, .alu .sub .W64 (gpr .rax) (.reg TS) ax,
      .alu .eor .W64 TD (.reg TD) (.reg T1), .alu .sub .W64 (gpr .rdx) (.reg TD) (.reg T1)])
  | .W32 => some [.lsli .W64 TS dx 32, .alu .orr .W32 TD .XZR ax, .alu .orr .W64 TS (.reg TS) (.reg TD),
      .sxtw TD b, .alu .sdiv .W64 T1 (.reg TS) (.reg TD),
      .msub .W32 (gpr .rdx) (.reg T1) (.reg TD) (.reg TS), .alu .orr .W32 (gpr .rax) .XZR (.reg T1)]
  | _ => none

/-- The division of `ax` (8 bits) or of `dx:ax` (16 bits), as one of 32 bits: all numbers fit. Then the quotient goes to
`al` and the remainder to `ah`, or to `ax` and `dx`. -/
def smallDiv (signed : Bool) (w : Width) (b : XRegOrXzr) : List M :=
  let ax := XRegOrXzr.reg (gpr .rax)
  let ext (d : XReg) (a : XRegOrXzr) (half : Bool) : M := if signed then .sxt .W32 d a half else .uxt d a half
  (if w = .W8 then [ext TS ax true] else [.lsli .W32 TS (.reg (gpr .rdx)) 16, .bfi TS ax true]) ++
  [ext TD b (w = .W16), .alu (if signed then .sdiv else .udiv) .W32 T1 (.reg TS) (.reg TD),
    .msub .W32 TD (.reg T1) (.reg TD) (.reg TS)] ++
  (if w = .W8 then [.bfi (gpr .rax) (.reg T1) false, .bfh (gpr .rax) (.reg TD)]
    else [.bfi (gpr .rax) (.reg T1) true, .bfi (gpr .rdx) (.reg TD) true])

/-- After a product of numbers without a sign, with its upper half in `rdx`: `cf` and `of` say that this is not 0. The number
in `T1` is 0 or the smallest one with a sign, and only `0 - T1` with the latter has a borrow and an overflow. -/
def mulFlags (live : Live) : List M :=
  if live.cf || live.of then [.subs .W64 .XZR (.reg (gpr .rdx)) .XZR, .csetn T1 .EQ, .lsli .W64 T1 (.reg T1) 63,
    .subs .W64 .XZR .XZR (.reg T1)]
  else []

/-- The product of `al` and the low 8 bits of `b`, in `ax`. -/
def mulByte (signed : Bool) (b : XRegOrXzr) : List M :=
  let ext (d : XReg) (a : XRegOrXzr) : M := if signed then .sxt .W32 d a false else .uxt d a false
  [ext TS b, ext TD (.reg (gpr .rax)), .alu .mul .W32 TD (.reg TD) (.reg TS), .bfi (gpr .rax) (.reg TD) true]

/-- The product of `rax` and `b`, both signed, in `rdx:rax`. For 32 bits it is one product of 64 bits, for 8 bits it goes
to `ax`. -/
def imulCode (w : Width) (b : XRegOrXzr) : Option (List M) :=
  let ax := XRegOrXzr.reg (gpr .rax)
  match w with
  | .W64 => some [.alu .mul .W64 TD ax b, .smulh (gpr .rdx) ax b, .alu .orr .W64 (gpr .rax) .XZR (.reg TD)]
  | .W32 => some [.sxtw TS b, .sxtw TD ax, .alu .mul .W64 TD (.reg TD) (.reg TS), .lsri .W64 (gpr .rdx) (.reg TD) 32,
      .alu .orr .W32 (gpr .rax) .XZR (.reg TD)]
  | .W8 => some (mulByte true b)
  | .W16 => none

/-- `movs` and `stos` once. The direction flag is clear, so the pointers go up. -/
def movsCode (w : Width) : List M :=
  [.ld (memW w) TD (gpr .rsi) (.scaled 0), .st (memW w) (.reg TD) (gpr .rdi) (.scaled 0),
    .addi (gpr .rsi) (gpr .rsi) (BitVec.ofNat 12 w.bytes) false, .addi (gpr .rdi) (gpr .rdi) (BitVec.ofNat 12 w.bytes) false]
def stosCode (w : Width) : List M :=
  [.st (memW w) (.reg (gpr .rax)) (gpr .rdi) (.scaled 0),
    .addi (gpr .rdi) (gpr .rdi) (BitVec.ofNat 12 w.bytes) false]

/-- The code and the register of a divisor: its own, or `TA`, which the divisions leave alone. -/
def divisor (lab : String → Bool) {w : Width} : RegOrMem w → Option (List M × XReg)
  | .reg (.low r _) => some ([], gpr r)
  | s => (fetch lab TS s).map fun l => (l.code ++ [.alu .orr .W64 TA .XZR (.reg l.reg)], TA)

/-- A move to a register. -/
def movReg (lab : String → Bool) {w : Width} (r : Reg w) (s : Operand w) : Option (List M) :=
  match r, s with
  | .low r _, .imm (.int64 v) =>
    if isWide w then some (loadImm (gpr r) ((v.toBitVec.setWidth w.bits).setWidth 64)) else movAny (.low r w) s
  | r, s => movAny r s
where
  movAny (r : Reg w) (s : Operand w) : Option (List M) := do
    let (c, a) ← fetchSrc lab s
    let e ← writeBack (.reg r) none
    some (c ++ [.alu .orr (rw w) (resReg (.reg r)) .XZR a] ++ e)

/-- An operation with no effect on memory or control flow, other than a load and a store of its operands. `f` holds the
flags that are live before it, `live` those that are live after it. -/
def trOp (lab : String → Bool) (f live : Live) {w : Width} : XOp w → Option (List M)
  -- moves: no flag changes
  | .mov (.reg r) s => keep (movReg lab r s)
  | .mov (.mem d) s => keep do
    let (c, a) ← fetchSrc lab s
    let (e, b, o) ← addrMem lab w d
    match s with
    | .regOrMem (.mem _) => none
    | _ => some (c ++ e ++ [.st (memW w) a b o])
  | .movzx (w' := w') (.reg (.low r _)) s => keep do
    let l ← fetch lab TS s
    if !isWide w then (match w, w' with
      | .W16, .W8 => some (l.code ++ [.uxt TD (.reg l.reg) false, .bfi (gpr r) (.reg TD) true])
      | _, _ => none) else
    match w' with
    | .W8 => some (l.code ++ [.uxt (gpr r) (.reg l.reg) false])
    | .W16 => some (l.code ++ [.uxt (gpr r) (.reg l.reg) true])
    | _ => none
  | .movsx (w' := w') (.reg (.low r _)) s => keep do
    let l ← fetch lab TS s
    match w, w' with
    | .W64, .W32 => some (l.code ++ [.sxtw (gpr r) (.reg l.reg)])
    | .W32, .W8 | .W64, .W8 => some (l.code ++ [.sxt (rw w) (gpr r) (.reg l.reg) false])
    | .W32, .W16 | .W64, .W16 => some (l.code ++ [.sxt (rw w) (gpr r) (.reg l.reg) true])
    | .W16, .W8 => some (l.code ++ [.sxt .W32 TD (.reg l.reg) false, .bfi (gpr r) (.reg TD) true])
    | _, _ => none
  | .lea (.low r _) a => keep do
    match w with
    | .W64 => addrReg lab (gpr r) a
    | .W32 => some ((← addrReg lab TA a) ++ [.alu .orr .W32 (gpr r) .XZR (.reg TA)])
    | _ => none
  | .push s => keep do
    let (c, a) ← fetchSrc lab s
    match w with
    | .W64 =>
      if a = .reg (gpr .rsp) then none else some (c ++ [.push a (gpr .rsp)])
    | _ => none
  | .pop (.reg (.low r _)) => keep <|
    match w with
    | .W64 => if r = .rsp then none else some [.pop (gpr r) (gpr .rsp)]
    | _ => none
  | .xchg (.reg r) q => keep <|
    if !isWide w then xchgNarrow lab r q else
    match w, r, q with
    | .W64, .low r _, .low q _ => some [.alu .orr .W64 TD .XZR (.reg (gpr r)), .alu .orr .W64 (gpr r) .XZR (.reg (gpr q)),
        .alu .orr .W64 (gpr q) .XZR (.reg TD)]
    | .W32, .low r _, .low q _ => some [.alu .orr .W32 TD .XZR (.reg (gpr r)), .alu .orr .W32 (gpr r) .XZR (.reg (gpr q)),
        .alu .orr .W32 (gpr q) .XZR (.reg TD)]
    | _, _, _ => none
  | .bswap (.low r _) => keep (if isWide w then some [.rev (rw w) (gpr r) (.reg (gpr r))] else none)
  | .not d => keep (unary lab d fun x a => some (loadImm T1 (-1) ++ [.alu .eor (rw w) x a (.reg T1)]))
  | .setcc cc d => do
    let (u, c) ← cond cc
    if u.sub f && live.sub f then
      match w, d with
      | .W8, .reg r => (writeBack (.reg r) none).map (.csetn TD c.invert :: ·)
      | .W8, .mem a => (addrMem lab .W8 a).map fun (e, b, o) => .csetn TS c.invert :: e ++ [.st (memW .W8) (.reg TS) b o]
      | _, _ => none
    else none
  | .cmovcc cc (.low r _) s => do
    let (u, c) ← cond cc
    if u.sub f && live.sub f && isWide w then
      let l ← fetch lab TS s
      some (l.code ++ [.csel (rw w) (gpr r) (.reg l.reg) (.reg (gpr r)) c])
    else none
  | .nop => keep (some [.nop])
  | .prefetch _ _ => keep (some [.nop])
  -- arithmetic
  | .add d s => binary lab .add live d s
  | .sub d s => binary lab .sub live d s
  | .and d s => binary lab .and live d s
  | .or d s => binary lab .or live d s
  | .xor d s => binary lab .xor live d s
  | .cmp a b => do
    let l ← fetch lab TD a
    let (c, r) ← fetchSrc lab b
    some (c ++ l.code ++ cmpCode w (.reg l.reg) r)
  | .test a b => do
    let l ← fetch lab TD a
    let (c, r) ← fetchSrc lab b
    some (c ++ l.code ++ testCode w live (.reg l.reg) r)
  | .adc d s => do
    if !f.cf || !live.addOk then none else
    let l ← fetch lab TD d
    let (c, a) ← fetchSrc lab s
    let e ← writeBack d l.mem
    if !isWide w then
      if live.zf then none else some (c ++ l.code ++ adcNarrow w live (resReg d) (.reg l.reg) a ++ e)
    else
    some (c ++ l.code ++ flipC ++ [.adcs (rw w) (.reg (resReg d)) (.reg l.reg) a] ++
      (if live.cf then flipC else []) ++ e)
  | .sbb d s => do
    if !f.cf then none else
    let l ← fetch lab TD d
    let (c, a) ← fetchSrc lab s
    let e ← writeBack d l.mem
    if !isWide w then
      if live.zf then none else some (c ++ l.code ++ sbbNarrow w (resReg d) (.reg l.reg) a ++ e)
    else
    some (c ++ l.code ++ [.sbcs (rw w) (.reg (resReg d)) (.reg l.reg) a] ++ e)
  | .inc d =>
    if live.cf then (if w = .W64 && f.cf then unary lab d (stepKeepC .add live) else none)
    else if !isWide w then unary lab d fun x a => some (stepNarrow .add w x a)
    else unary lab d fun x a => some [.movz T1 1 0, .adds (rw w) (.reg x) a (.reg T1)]
  | .dec d =>
    if live.cf then (if w = .W64 && f.cf then unary lab d (stepKeepC .sub live) else none)
    else if !isWide w then unary lab d fun x a => some (stepNarrow .sub w x a)
    else unary lab d fun x a => some [.movz T1 1 0, .subs (rw w) (.reg x) a (.reg T1)]
  | .neg d => if !isWide w then unary lab d fun x a => some (negNarrow w x a) else unary lab d fun x a => some [.subs (rw w) (.reg x) .XZR a]
  | .shl d c => unary lab d (if isWide w then shiftCode .shl w live c else narrowShift .shl w live c)
  | .shr d c => unary lab d (if isWide w then shiftCode .shr w live c else narrowShift .shr w live c)
  | .sar d c => unary lab d (if isWide w then shiftCode .sar w live c else narrowShift .sar w live c)
  | .rol d c => unary lab d (rotCode true w f live c)
  | .ror d c => unary lab d (rotCode false w f live c)
  | .rorx (.low r _) s (.int64 v) => keep do
    let l ← fetch lab TS s
    if isWide w then some (l.code ++ [.rori (rw w) (gpr r) (.reg l.reg) (rotRight false (rw w) v.toBitVec.toNat)])
    else none
  -- the flags of these are open, or not needed here
  | .imul d a b => do
    if live.cf || live.of then none else
    let l ← fetch lab TD a
    let (c, r) ← fetchSrc lab b
    match d.getD a with
    | .reg (.low x _) =>
      if isWide w then some (c ++ l.code ++ [.alu .mul (rw w) (gpr x) (.reg l.reg) r]) else
      some (c ++ l.code ++ [.alu .mul .W32 TD (.reg l.reg) r, .bfi (gpr x) (.reg TD) (half w)])
    | _ => none
  | .mul s => do
    match w with
    | .W64 =>
      let l ← fetch lab TS s
      some (l.code ++ [.alu .mul .W64 TD (.reg (gpr .rax)) (.reg l.reg),
        .umulh (gpr .rdx) (.reg (gpr .rax)) (.reg l.reg), .alu .orr .W64 (gpr .rax) .XZR (.reg TD)] ++ mulFlags live)
    | .W32 =>
      let l ← fetch lab TS s
      some (l.code ++ [.alu .orr .W32 TS .XZR (.reg l.reg), .alu .orr .W32 TD .XZR (.reg (gpr .rax)),
        .alu .mul .W64 TD (.reg TD) (.reg TS), .lsri .W64 (gpr .rdx) (.reg TD) 32,
        .alu .orr .W32 (gpr .rax) .XZR (.reg TD)] ++ mulFlags live)
    | .W8 =>
      if live.cf || live.of then none else
      let l ← fetch lab TS s
      some (l.code ++ mulByte false (.reg l.reg))
    | .W16 => none
  | .imul1 s => do
    if live.cf || live.of then none else
    let l ← fetch lab TS s
    some (l.code ++ (← imulCode w (.reg l.reg)))
  | .div s => do
    if live ≠ .none then none else
    let (c, b) ← divisor lab s
    if !isWide w then some (c ++ smallDiv false w (.reg b)) else
    some (c ++ (← divCode w (.reg b)))
  | .idiv s => do
    if live ≠ .none then none else
    let (c, b) ← divisor lab s
    if !isWide w then some (c ++ smallDiv true w (.reg b)) else
    some (c ++ (← idivCode w (.reg b)))
  | .bsr (.low r _) s => do
    if live.cf || live.of || live.sf || !isWide w then none else
    let l ← fetch lab TS s
    -- `31 - clz` or `63 - clz`; a source of 0 leaves the destination
    some (l.code ++ [.alu .orr (rw w) TS .XZR (.reg l.reg), .clz (rw w) TD (.reg TS),
      .movz T1 (BitVec.ofNat 16 (w.bits - 1)) 0, .alu .sub (rw w) TD (.reg T1) (.reg TD),
      .subsi (rw w) .XZR TS 0, .csel .W64 (gpr r) (.reg (gpr r)) (.reg TD) .EQ])
  | .bsf (.low r _) s => do
    if live.cf || live.of || live.sf || !isWide w then none else
    let l ← fetch lab TS s
    -- a source of 0 leaves the destination
    some (l.code ++ [.alu .orr (rw w) TS .XZR (.reg l.reg), .rbit (rw w) TD (.reg TS), .clz (rw w) TD (.reg TD),
      .subsi (rw w) .XZR TS 0, .csel .W64 (gpr r) (.reg (gpr r)) (.reg TD) .EQ])
  | .tzcnt (.low r _) s => do
    if live ≠ .none || !isWide w then none else
    let l ← fetch lab TS s
    some (l.code ++ [.rbit (rw w) TD (.reg l.reg), .clz (rw w) (gpr r) (.reg TD)])
  | .movs false => keep (some (movsCode w))
  | .stos false => keep (some (stosCode w))
  -- it is clear already
  | .cld => keep (some [.nop])
  -- one bit of a register; in memory the bit may lie outside the operand, so that is not here
  | .bt (.reg (.low r _)) i => do
    if live.zf || live.sf || live.of || !isWide w then none else
    let (c, x) ← fetchSrc lab i
    some (c ++ bitTest w (.reg (gpr r)) x)
  | .bts (.reg (.low r _)) i => bitWr .set r i
  | .btr (.reg (.low r _)) i => bitWr .reset r i
  | .btc (.reg (.low r _)) i => bitWr .flip r i
  | _ => none
where
  bitWr (op : BitOp) (r : Reg64) (i : Operand w) : Option (List M) := do
    if live ≠ .none || !isWide w then none else
    let (c, x) ← fetchSrc lab i
    some (c ++ bitWrite op w (gpr r) x)
  /-- No flag changes: what is live after is live before. -/
  keep (c : Option (List M)) : Option (List M) := if live.sub f then c else none

/-! ## The parity flag of an integer

AArch64 has none, so code computes it where it is live, into `V`. That code writes the other flags, and it takes the byte
from where the operation has left its result. -/

/-- `V := ` ones are even in number among the low 8 bits of `r`; the other flags are open. The bit `i` of `0x9669` says that
of the 4 bits of `i`. As in `bitTest` the bit goes to the top of a register, and `0 - T2` overflows if it is 1. -/
def parityCode (r : XReg) : List M :=
  [.lsri .W64 T1 (.reg r) 4, .alu .eor .W64 T1 (.reg T1) (.reg r), .lsli .W64 T1 (.reg T1) 60, .lsri .W64 T1 (.reg T1) 60,
    .movz T2 0x9669 0, .alu .lsrv .W64 T2 (.reg T2) (.reg T1), .lsli .W64 T2 (.reg T2) 63, .subs .W64 .XZR .XZR (.reg T2)]

/-- By how much x86-64 shifts. -/
def shiftCount (w : Width) (v : Int64) : Nat := (v.toBitVec.setWidth 8).toNat &&& match w with | .W64 => 0x3f | _ => 0x1f

/-- The register with the result of an operation that sets the parity flag by it. A shift by 0 leaves the flags alone. -/
def parityReg {w : Width} : XOp w → Option (Reg w)
  | .add (.reg r) _ | .sub (.reg r) _ | .adc (.reg r) _ | .sbb (.reg r) _ | .and (.reg r) _ | .or (.reg r) _ |
    .xor (.reg r) _ | .inc (.reg r) | .dec (.reg r) | .neg (.reg r) => some r
  | .shl (.reg r) (.imm8 (.int64 v)) | .shr (.reg r) (.imm8 (.int64 v)) | .sar (.reg r) (.imm8 (.int64 v)) =>
    if shiftCount w v = 0 then none else some r
  | _ => none

/-- `cmp` or `test`, whose result goes to scratch for its parity. -/
def parityCmp (lab : String → Bool) (op : Bin) {w : Width} (a : RegOrMem w) (b : Operand w) : Option (List M) := do
  let l ← fetch lab TD a
  let (c, x) ← fetchSrc lab b
  let k ← binCode op w .none TD (.reg l.reg) x
  some (c ++ l.code ++ k ++ parityCode TD)

/-- An operation that sets the parity flag, where that is the only live flag after it. -/
def trPar (lab : String → Bool) (f live : Live) {w : Width} (op : XOp w) : Option (List M) :=
  if live ≠ { pf := true } then none else
  match op with
  | .cmp a b => parityCmp lab .sub a b
  | .test a b => parityCmp lab .and a b
  | op => do
    let r ← parityReg op
    let c ← trOp lab f .none op
    let l ← fetch lab TD (.reg r)
    some (c ++ l.code ++ parityCode l.reg)

/-! ## Floating point and vectors

`xmm0` to `xmm15` are `v0` to `v15`, and `v16` to `v31` are scratch. No code here writes a flag but that of a comparison. -/

/-- Scratch: the source operand. -/
abbrev VS : VReg := .t 0
abbrev V1 : VReg := .t 1
abbrev V2 : VReg := .t 2
abbrev V3 : VReg := .t 3

/-- The offset `d` as a field of a load or a store of `n` bytes, if it has one. -/
def vecOffset (n : MSize) (d : BitVec 64) : Option Off :=
  let i := d.toNat / n.bytes
  if i < 4096 ∧ i * n.bytes = d.toNat then some (.scaled (BitVec.ofNat 12 i))
  else if -256 ≤ d.toInt ∧ d.toInt < 256 then some (.unscaled (d.setWidth 9))
  else none

/-- An address for a load or a store of `n` bytes. -/
def vecAddr (lab : String → Bool) (n : MSize) (a : AddrExpr) : Option (List M × XReg × Off) :=
  match addrBase lab TA a with
  | some (c, b, d) =>
    match vecOffset n d with
    | some o => some (c, b, o)
    | none => some (c ++ addConst TA b d, TA, .scaled 0)
  | none => none

/-- A source operand: the code and the register. A processor of x86-64 may ask for an aligned address, AArch64 does not. -/
def vecSrc (lab : String → Bool) (n : MSize) : VSrc → Option (List I × VReg)
  | .reg x => some ([], .x x)
  | .mem a =>
    match vecAddr lab n a with
    | some (c, b, o) => some (c.map I.m ++ [.v (.ld n VS b o)], VS)
    | none => none

/-- The last bit of a number, which is its sign. -/
def top : (p : Prec) → Fin p.bits
  | .s => 31 | .d => 63

/-- The result `r` of an operation on all numbers or on the lowest goes to `d`. -/
def vecBack (p : Prec) (full : Bool) (d r : VReg) : List V :=
  if full then [.mov d r] else [.ins p d ⟨0, by cases p <;> decide⟩ r ⟨0, by cases p <;> decide⟩]

/-- The sign of `r` where it is a NaN and `a` is none: there x86-64 has the NaN with a sign, and AArch64 without. -/
def nanSign (p : Prec) (d r a : VReg) : List V :=
  [.cm .eq p V1 a a, .cm .eq p V3 r r, .logic .bic V1 V1 V3, .shl p V1 V1 (top p), .logic .orr d r V1]

/-- `V2 := a op b`. The instruction of AArch64 sees `a` twice where that is a NaN: of two NaNs it would take the one that
signals, and x86-64 takes the first. -/
def arithCode (op : FBin) (p : Prec) (full : Bool) (a b : VReg) : List V :=
  [.cm .eq p V1 a a, .bsl V1 b a, .bin op p full V2 a V1] ++ nanSign p V2 V2 V1

/-- `V1 := ` ones where the comparison of `a` with `b` is true. -/
def predCode (p : Prec) (a b : VReg) : Pred → List V
  | .eq => [.cm .eq p V1 a b] | .lt => [.cm .gt p V1 b a] | .le => [.cm .ge p V1 b a]
  | .neq => [.cm .eq p V1 a b, .not V1 V1] | .nlt => [.cm .gt p V1 b a, .not V1 V1]
  | .nle => [.cm .ge p V1 b a, .not V1 V1]
  | .ord => [.cm .eq p V1 a a, .cm .eq p V2 b b, .logic .and V1 V1 V2]
  | .unord => [.cm .eq p V1 a a, .cm .eq p V2 b b, .logic .and V1 V1 V2, .not V1 V1]

/-- `d` with the 32 bits at `i` from where `s` says; `x` and `y` are the two operands. -/
def selWord (d x y : VReg) (i : Fin 4) : Option (Fin 8) → List V
  | none => [.fmov .s V3 .XZR, .ins .s d i V3 0]
  | some j => if h : j.val < 4 then [.ins .s d i x ⟨j.val, h⟩] else [.ins .s d i y ⟨j.val - 4, show j.val - 4 < 4 by omega⟩]

/-- `d` with 64 bits at `i`: with one instruction if they lie together. -/
def selPair (d x y : VReg) (i : Fin 2) (a b : Option (Fin 8)) : List V :=
  if a = some 0 ∧ b = some 1 then [.ins .d d i x 0] else if a = some 2 ∧ b = some 3 then [.ins .d d i x 1]
  else if a = some 4 ∧ b = some 5 then [.ins .d d i y 0] else if a = some 6 ∧ b = some 7 then [.ins .d d i y 1]
  else if a = none ∧ b = none then [.fmov .d V3 .XZR, .ins .d d i V3 0]
  else selWord d x y ⟨2 * i.val, by omega⟩ a ++ selWord d x y ⟨2 * i.val + 1, by omega⟩ b

/-- `d := ` the selection `f` of `d` and `y`. -/
def selCode (f : Sel) (d y : VReg) : List V :=
  if f = .src then [.mov d y]
  else if f = ⟨some 4, some 5, some 2, some 3⟩ then [.ins .d d 0 y 0]
  else if f = ⟨some 0, some 1, some 4, some 5⟩ then [.ins .d d 1 y 0]
  else if f = ⟨some 4, some 1, some 2, some 3⟩ then [.ins .s d 0 y 0]
  else selPair V1 d y 0 f.a f.b ++ selPair V1 d y 1 f.c f.d ++ [.mov d V1]

/-- `d := ` the number `y` as an integer of the width `w`. AArch64 has 0 for a NaN and the nearest integer for a number
that does not fit; x86-64 has the smallest integer for all of them. As an unsigned integer, the number has the upper bit
just if it is too large: adding that bit to the largest signed integer gives the smallest one. For a NaN it is added. -/
def toIntCode (p : Prec) (r : Rnd) (w : RegWidth) (d : XReg) (y : VReg) : List I :=
  let k : Fin w.bits := ⟨w.bits - 1, by cases w <;> decide⟩
  [.v (.cm .eq p V1 y y), .v (.not V1 V1), .v (.umov p T2 V1 ⟨0, by cases p <;> decide⟩), .v (.toInt p r true w TS y),
    .v (.toInt p r false w T1 y), .m (.lsri w T1 (.reg T1) k), .m (.lsli w T2 (.reg T2) k),
    .m (.alu .add w TS (.reg TS) (.reg T1)), .m (.alu .add w d (.reg TS) (.reg T2))]

/-! ### Vectors of integers -/

/-- `V1 := ` the count `y`, and 127 for a larger one, in each element. -/
def countCode (e : ESize) (y : VReg) : List V :=
  [.one (.uqshl .d 57) V1 y, .one (.shift .right .d 57) V1 V1, .one (.dup e) V1 V1]

/-- `V1 := ` a number of 64 bits for each `double` in `y`, `V2 := ` ones where it fits into 32 bits and is an answer. -/
def fitCode (r : Rnd) (y : VReg) : List V :=
  [.one (.toInt .d r true) V1 y, .one (.shift .left .d 32) V2 V1, .one (.shift .sright .d 32) V2 V2,
    .two (.each .eq .d) V2 V2 V1, .cm .eq .d V3 y y, .logic .and V2 V2 V3]

/-- `d := d op y`. The last instruction is the only one that writes `d`, which may be `y`. -/
def intCode (d y : VReg) : XInt → List V
  | .bin op e => [.two (.each op e) d d y]
  | .mulHigh signed => [.two (.mull signed false .h) V1 d y, .two (.mull signed true .h) V2 d y, .two (.uzp true .h) d V1 V2]
  | .mulEven => [.two (.uzp false .s) V1 d d, .two (.uzp false .s) V2 y y, .two (.mull false false .s) d V1 V2]
  | .mulAdd => [.two (.mull true false .h) V1 d y, .two (.mull true true .h) V2 d y, .two (.addp .s) d V1 V2]
  | .sad => [.two (.uabd .b) V1 d y, .one (.uaddlp .b) V1 V1, .one (.uaddlp .h) V1 V1, .one (.uaddlp .s) d V1]
  | .shift .left e => countCode e y ++ [.two (.shift false e) d d V1]
  | .shift .right e => countCode e y ++ [.one (.neg e) V1 V1, .two (.shift false e) d d V1]
  | .shift .sright e => countCode e y ++ [.one (.neg e) V1 V1, .two (.shift true e) d d V1]
  | .unpack hi e => [.two (.zip hi e) d d y]
  | .pack signed e => [.one (.xtn signed false e) V1 d, .one (.xtn signed true e) V1 y, .mov d V1]
  | .shufWords hi a b c e =>
    let at_ (i : Fin 4) : Fin 8 := if hi then ⟨4 + i.val, by omega⟩ else ⟨i.val, by omega⟩
    [.mov V1 y, .one (.ins .h (at_ 0) (at_ a)) V1 y, .one (.ins .h (at_ 1) (at_ b)) V1 y,
      .one (.ins .h (at_ 2) (at_ c)) V1 y, .one (.ins .h (at_ 3) (at_ e)) V1 y, .mov d V1]
  | .ofInts .s => [.one (.scvtf .s) d y]
  | .ofInts .d => [.one .sxtl V1 y, .one (.scvtf .d) d V1]
  -- as in `toIntCode`
  | .toInts .s r => [.cm .eq .s V1 y y, .not V1 V1, .shl .s V1 V1 31, .one (.toInt .s r false) V2 y,
      .one (.shift .right .s 31) V2 V2, .one (.toInt .s r true) V3 y, .two (.each .add .s) V2 V3 V2, .two (.each .add .s) d V2 V1]
  -- the smallest number of 32 bits where there is no answer
  | .toInts .d r => fitCode r y ++ [.logic .and V1 V1 V2, .not V2 V2, .one (.shift .left .d 31) V2 V2, .logic .orr V1 V1 V2,
      .fmov .d V2 .XZR, .two (.uzp false .s) d V1 V2]
  | .convert p => [.one (.fcvt p) d y]

/-- AArch64 has these instructions. -/
def XInt.ok : XInt → Bool
  | .bin op e => op.has e
  | .pack _ e => e = .h || e = .s
  | _ => true

def vshiftCode (d : VReg) : XShift → List V
  | .elems .left e n => if n.toNat < e.bits then [.one (.shift .left e n.toNat) d d] else [.fmov .d d .XZR]
  -- to the right the largest count is the width, and the smallest 1
  | .elems op e n => if n = 0 then [.mov d d] else [.one (.shift op e (min n.toNat e.bits)) d d]
  | .bytes left n =>
    if h : n.toNat < 16 then
      if h0 : n.toNat = 0 then [.mov d d]
      else if left then [.fmov .d V1 .XZR, .two (.ext ⟨16 - n.toNat, by omega⟩) d V1 d]
      else [.fmov .d V1 .XZR, .two (.ext ⟨n.toNat, h⟩) d d V1]
    else [.fmov .d d .XZR]

/-- `V1 := ` in the lowest 8 bits of each half the signs of the 8 bytes of that half of `x`. The bits above are open. -/
def gatherCode (x : VReg) : List V :=
  [.one (.shift .right .b 7) V1 x, .one (.shift .right .h 7) V2 V1, .logic .orr V1 V1 V2,
    .one (.shift .right .s 14) V2 V1, .logic .orr V1 V1 V2, .one (.shift .right .d 28) V2 V1, .logic .orr V1 V1 V2]

/-- **One instruction for floating point or for vectors.** -/
def trFp (lab : String → Bool) (f live : Live) (i : XFp) : Option (List I) :=
  match i with
  | .sel g n _ d (.mem a) =>
    -- a plain load goes into the register itself
    if g = .src then keep ((vecAddr lab n a).map fun (c, b, o) => c.map I.m ++ [.v (.ld n (.x d) b o)])
    else keep ((vecSrc lab n (.mem a)).map fun (c, y) => c ++ (selCode g (.x d) y).map I.v)
  | .sel g _ _ d (.reg x) => keep (some ((selCode g (.x d) (.x x)).map I.v))
  | .store n _ hi a x =>
    if hi ∧ n = .b16 then none else
    keep ((vecAddr lab n a).map fun (c, b, o) =>
      c.map I.m ++ (if hi then [.v (.ins .d V1 0 (.x x) 1), .v (.st n V1 b o)] else [.v (.st n (.x x) b o)]))
  | .logic op d o =>
    keep ((vecSrc lab .b16 o).map fun (c, y) =>
      c ++ [.v (if op = .bic then .logic .bic (.x d) y (.x d) else .logic op (.x d) (.x d) y)])
  | .bin op p full d o =>
    keep ((vecSrc lab (opSize p full) o).map fun (c, y) => c ++ (match op with
      | .arith op => arithCode op p full (.x d) y ++ vecBack p full (.x d) V2
      | .min => [V.cm .gt p V1 y (.x d), .bsl V1 (.x d) y] ++ vecBack p full (.x d) V1
      | .max => [V.cm .gt p V1 (.x d) y, .bsl V1 (.x d) y] ++ vecBack p full (.x d) V1
      | .cmp q => predCode p (.x d) y q ++ vecBack p full (.x d) V1).map I.v)
  | .sqrt p full d o =>
    keep ((vecSrc lab (opSize p full) o).map fun (c, y) =>
      c ++ (.sqrt p full V2 y :: nanSign p V2 V2 y ++ vecBack p full (.x d) V2).map I.v)
  | .comi p a o =>
    if live.sf || live.of then none else
    (vecSrc lab (opSize p false) o).map fun (c, y) => c ++ [.v (.cmp p (.x a) y), .v (.ccmp p (.x a) y)]
  | .convert p d o =>
    keep ((vecSrc lab (opSize p false) o).map fun (c, y) => c ++ (.fcvt p V1 y :: vecBack p.other false (.x d) V1).map I.v)
  | .ofInt (w := w) p d o =>
    if !isWide w then none else
    keep ((fetch lab TS o).map fun l =>
      l.code.map I.m ++ (.scvtf p (rw w) V1 (.reg l.reg) :: vecBack p false (.x d) V1).map I.v)
  | .toInt p r w d o =>
    keep ((vecSrc lab (opSize p false) o).map fun (c, y) => c ++ toIntCode p r w (gpr d) y)
  | .ofGpr w d x => keep (some [.v (.fmov (match w with | .W32 => .s | .W64 => .d) (.x d) (.reg (gpr x)))])
  | .toGpr w d x =>
    keep (some [.v (match w with | .W32 => .umov .s (gpr d) (.x x) 0 | .W64 => .umov .d (gpr d) (.x x) 0)])
  | .signs .d d x =>
    keep (some [.v (.umov .d TS (.x x) 0), .v (.umov .d T1 (.x x) 1), .m (.lsri .W64 TS (.reg TS) 63),
      .m (.lsri .W64 T1 (.reg T1) 63), .m (.addlsl (gpr d) (.reg TS) (.reg T1) 1)])
  | .signs .s d x =>
    keep (some [.v (.umov .s TS (.x x) 0), .v (.umov .s T1 (.x x) 1), .v (.umov .s T2 (.x x) 2), .v (.umov .s TD (.x x) 3),
      .m (.lsri .W64 TS (.reg TS) 31), .m (.lsri .W64 T1 (.reg T1) 31), .m (.lsri .W64 T2 (.reg T2) 31),
      .m (.lsri .W64 TD (.reg TD) 31), .m (.addlsl TS (.reg TS) (.reg T1) 1), .m (.addlsl TS (.reg TS) (.reg T2) 2),
      .m (.addlsl (gpr d) (.reg TS) (.reg TD) 3)])
  | .vint op d o =>
    if !op.ok then none else keep ((vecSrc lab op.size o).map fun (c, y) => c ++ (intCode (.x d) y op).map I.v)
  | .vshift op d => keep (some ((vshiftCode (.x d) op).map I.v))
  | .insw i d o => keep ((fetch lab TS o).map fun l => l.code.map I.m ++ [.v (.insr .h (.x d) i (.reg l.reg))])
  | .extw i d x => keep (some [.v (.umove .h (gpr d) (.x x) i)])
  | .bytes d x =>
    keep (some ((gatherCode (.x x)).map I.v ++ [.v (.umove .b TS V1 0), .v (.umove .b T1 V1 8), .m (.lsli .W64 T1 (.reg T1) 8),
      .m (.alu .orr .W64 (gpr d) (.reg TS) (.reg T1))]))
where
  /-- No flag changes: what is live after is live before. -/
  keep (c : Option (List I)) : Option (List I) := if live.sub f then c else none

/-! ## Atomic instructions

Each is one instruction of ARMv8.1, so that a handler of a signal sees memory before or after it, as on x86-64. A loop with
`ldaxr` and `stlxr` would do on ARMv8.0, but it needs an assumption that it ends: see `ATOMICS.md`. -/

/-- `x` for `ldaddal`, `ldclral` and so on: AArch64 adds `-x` to subtract it, and clears the bits that are not to stay. -/
def amoArg (op : Bin) (w : Width) (x : XRegOrXzr) : List M × AmoOp × XRegOrXzr :=
  match op with
  | .add => ([], .add, x)
  | .sub => ([M.alu .sub (rw w) T1 .XZR x], .add, .reg T1)
  | .and => (loadImm T1 (-1) ++ [M.alu .eor .W64 T1 (.reg T1) x], .clr, .reg T1)
  | .or => ([], .set, x)
  | .xor => ([], .eor, x)

/-- `lock op` of memory and `x`, which the code `c` brings. The old value goes to `TA`. -/
def lockBin (lab : String → Bool) (op : Bin) (w : Width) (a : AddrExpr) (c : List M) (x : XRegOrXzr) : Option (List I) :=
  (addrReg lab TA a).map fun e =>
    let (k, o, y) := amoArg op w x
    (c ++ e ++ k).map I.m ++ [.a (.ld o (memW w) y TA TA)]

/-- The flags of the operation, from the old value. -/
def lockFlags (op : Bin) (w : Width) (live : Live) (x : XRegOrXzr) : Option (List I) :=
  if live = .none then some [] else (binCode op w live TD (.reg TA) x).map (·.map I.m)

/-- `r := TA` -/
def fromTA {w : Width} (r : Reg w) : Option (List I) :=
  (writeBack (.reg r) none).map fun e => (M.alu .orr (rw w) (resReg (.reg r)) .XZR (.reg TA) :: e).map I.m

/-- After `casal` and a comparison of `rax` with the old value in `TD`: that goes to `rax`, but if they are equal, `rax`
stays whole. -/
def casBack : Width → List M
  | .W8 => [.bfi (gpr .rax) (.reg TD) false]
  | .W16 => [.bfi (gpr .rax) (.reg TD) true]
  | _ => [.csel .W64 (gpr .rax) (.reg (gpr .rax)) (.reg TD) .EQ]

def BitOp.amo : BitOp → AmoOp
  | .set => .set | .reset => .clr | .flip => .eor

/-- `lock bts` and its kin: the bit `k` of memory, whose old value is the carry. -/
def lockBit (lab : String → Bool) (op : BitOp) (w : Width) (live : Live) (a : AddrExpr) (v : Int64) : Option (List I) :=
  if live.zf || live.sf || live.of || w = .W8 then none else do
  let k := (v.toBitVec.setWidth w.bits).toNat % w.bits
  let e ← addrReg lab TA a
  some ((loadImm TS (1 <<< k) ++ e).map I.m ++
    [.a (.ld op.amo (memW w) (.reg TS) TA TA)] ++
    (loadImm TS (BitVec.ofNat 64 k) ++ bitTest w (.reg TA) (.reg TS)).map I.m)

/-- **One atomic instruction.** The parity flag is refused after all of them. -/
def trAtomic (lab : String → Bool) (f live : Live) (i : XAtomic) : Option (List I) :=
  if live.pf then none else
  match i with
  | .locked (w := w) op =>
    match op with
    | .add (.mem a) s => bin .add w a s
    | .sub (.mem a) s => bin .sub w a s
    | .and (.mem a) s => bin .and w a s
    | .or (.mem a) s => bin .or w a s
    | .xor (.mem a) s => bin .xor w a s
    | .inc (.mem a) => if live.cf then none else bin .add w a (.imm (.int64 1))
    | .dec (.mem a) => if live.cf then none else bin .sub w a (.imm (.int64 1))
    | .not (.mem a) => if live.sub f then lockBin lab .xor w a (loadImm TS (-1)) (.reg TS) else none
    | .xchg (.mem a) r => if live.sub f then do
        let (c, x) ← fetchSrc lab (.regOrMem (.reg r))
        let e ← addrReg lab TA a
        some ((c ++ e).map I.m ++ [.a (.ld .swp (memW w) x TA TA)] ++ (← fromTA r)) else none
    | .bts (.mem a) (.imm (.int64 k)) => lockBit lab .set w live a k
    | .btr (.mem a) (.imm (.int64 k)) => lockBit lab .reset w live a k
    | .btc (.mem a) (.imm (.int64 k)) => lockBit lab .flip w live a k
    | _ => none
  | .xadd w a r => do
    let (c, x) ← fetchSrc lab (.regOrMem (.reg r))
    some ((← lockBin lab .add w a c x) ++ (← lockFlags .add w live x) ++ (← fromTA r))
  | .cmpxchg w a r => do
    let (c, x) ← fetchSrc lab (.regOrMem (.reg r))
    let e ← addrReg lab TA a
    some ((c ++ e ++ [M.alu .orr .W64 TD .XZR (.reg (gpr .rax))]).map I.m ++ [.a (.cas (memW w) TD x TA)] ++
      (cmpCode w (.reg (gpr .rax)) (.reg TD) ++ casBack w).map I.m)
  | .mfence => if live.sub f then some [.a .dmb] else none
where
  bin (op : Bin) (w : Width) (a : AddrExpr) : Operand w → Option (List I)
    -- no instruction has two operands in memory
    | .regOrMem (.mem _) => none
    | s => do
      let (c, x) ← fetchSrc lab s
      some ((← lockBin lab op w a c x) ++ (← lockFlags op w live x))

/-! ## Directives -/

/-- The live flags at each label. -/
abbrev LabelLive := String → Option Live

/-- A number in the data, the address of a label, with or without an offset, or the difference of two labels. These have
the same addresses on both sides only where no flag is live. -/
def trConst (L : LabelLive) : Kraken.X64.ConstExpr → Option Kraken.AArch64.ConstExpr
  | .int64 i => some (.int64 i)
  | .sub (.label a) (.label b) =>
    if L a = some .none ∧ L b = some .none then some (.sub (.label a) (.label b)) else none
  | .label a => if L a = some .none then some (.label a) else none
  | .add (.label a) (.int64 d) => if L a = some .none then some (.add (.label a) (.int64 d)) else none
  | _ => none

/-- What a data word of this size may hold: an address needs all 8 bytes, and a difference of labels in less than 4 could
be too large in the AArch64 code. -/
def wordOk (n : Nat) : Kraken.X64.ConstExpr → Bool
  | .int64 _ => true
  | .sub .. => n == 4 || n == 8
  | _ => n == 8

def ins (o : Kraken.AArch64.Operation .W64) : ADir := .instr (.base ⟨.W64, o⟩)

/-- A jump to the address in a register or in memory. As after a `ret`, no flag is kept. -/
def jumpInd (lab : String → Bool) (o : RegOrMem .W64) : Option (List ADir) :=
  (fetch lab TS o).map fun l => l.code.map (fun m => .instr (.base m.arm)) ++ [ins (.BR (xr _ l.reg))]

/-- A call of it. The target is read before `rsp` changes, so it may not be in `rsp` itself. -/
def callInd (lab : String → Bool) (live : Live) (o : RegOrMem .W64) : Option (List ADir) :=
  match fetch lab TS o with
  | some l =>
    if l.reg ≠ gpr .rsp ∧ live = .none then
      some (l.code.map (fun m => .instr (.base m.arm)) ++
        [ins (.ADR (xr _ .X30) (.int64 12)), .instr (.base (M.push (.reg .X30) (gpr .rsp)).arm), ins (.BLR (xr _ l.reg))])
    else none
  | none => none

/-- `rep`: `c` as often as `rcx` says, which counts down to 0. The jumps go by the distance: over the loop if the count
is 0, and back to the start of `c`. -/
def repeated (c : List M) : List ADir :=
  ins (.CBZ (xr _ (gpr .rcx)) (.int64 (.ofNat (4 * (c.length + 3))))) ::
    ((c ++ [M.subi (gpr .rcx) (gpr .rcx) 1 false]).map (fun m => .instr (.base m.arm)) ++
      [ins (.CBNZ (xr _ (gpr .rcx)) (.int64 (-.ofNat (4 * (c.length + 1)))))])

/-- The operations after which every flag of x86-64 is what it was, for `pfOk`. -/
def keepsStatus {w : Width} : XOp w → Bool
  | .mov .. | .movsx .. | .movzx .. | .push .. | .pop .. | .setcc .. | .cmovcc .. | .lea .. | .not .. | .xchg .. |
    .bswap .. | .rorx .. | .movs .. | .stos .. | .cld | .nop | .prefetch .. => true
  | _ => false

/-- No flag of AArch64 is written. -/
def M.keepsFlags : M → Bool
  | .adds .. | .subs .. | .subsi .. | .ands .. | .adcs .. | .sbcs .. => false
  | _ => true

/-- After an operation that keeps the flags, the parity flag is live only if it was before, and nobody touched it. -/
def pfOk {w : Width} (f live : Live) (op : XOp w) (c : List M) : Bool :=
  !live.pf || f.pf && keepsStatus op && c.all M.keepsFlags

/-- An operation on integers. -/
def trInt (lab : String → Bool) (f live : Live) {w : Width} (op : XOp w) : Option (List M) :=
  if live.pf && !keepsStatus op then trPar lab f live op
  else (trOp lab f live op).bind fun c => if pfOk f live op c then some c else none

/-- One directive. `f` holds the flags that are live before it, `live` those that are live after it. -/
def trDir (L : LabelLive) (f live : Live) (d : XDir) : Option (List ADir) :=
  match d with
  | .label l => if L l = some f ∧ live = f then some [.label l] else none
  | .byteArray b => if f = .none ∧ live = .none then some [.byteArray b] else none
  | .word n e => if f = .none ∧ live = .none ∧ wordOk n e then (trConst L e).map fun e => [.word n e] else none
  | .align a none => if (a == 0) = false ∧ f = .none ∧ live = .none then some [.align a none] else none
  | .instr (.base (.regular .W64 w op)) =>
    match op with
    | .jcc cc l =>
      match cond cc, L l with
      | some (u, c), some t => if u.sub f && t.sub f && live.sub f then some [ins (.B_cond c (.label l))] else none
      | _, _ => none
    | .jmp (.rel (.sub (.label l) .after_current_instruction)) =>
      match L l with
      | some t => if t.sub f then some [ins (.B (.label l))] else none
      | none => none
    | .call (.rel (.sub (.label l) .after_current_instruction)) =>
      -- the return address is the end of this block, two instructions after the `str`
      match L l with
      | some t =>
        if t.sub f ∧ live = .none then
          some [ins (.ADR (xr _ .X30) (.int64 12)), .instr (.base (M.push (.reg .X30) (gpr .rsp)).arm), ins (.BL (.label l))]
        else none
      | none => none
    | .jmp (.reg r) => jumpInd (fun l => L l = some .none) (.reg r)
    | .jmp (.mem a) => jumpInd (fun l => L l = some .none) (.mem a)
    | .call (.reg r) => callInd (fun l => L l = some .none) live (.reg r)
    | .call (.mem a) => callInd (fun l => L l = some .none) live (.mem a)
    | .movs true => if live.sub f then some (repeated (movsCode w)) else none
    | .stos true => if live.sub f then some (repeated (stosCode w)) else none
    | .ret => some [.instr (.base (M.pop .X30 (gpr .rsp)).arm), ins (.RET (xr _ .X30))]
    | op => (trInt (fun l => L l = some .none) f live op).bind fun c =>
      if c.isEmpty then none else some (c.map fun m => .instr (.base m.arm))
  | .instr (.fp i) => (trFp (fun l => L l = some .none) f live i).bind fun c =>
    if c.isEmpty then none else some (c.map fun m => .instr m.ins)
  | .instr (.atomic i) => (trAtomic (fun l => L l = some .none) f live i).bind fun c =>
    if c.isEmpty then none else some (c.map fun m => .instr m.ins)
  | _ => none

/-- The live flags at the start of an annotated program; none at its end. -/
def headLive : List (Live × XDir) → Live
  | [] => .none
  | (f, _) :: _ => f

/-- The blocks of the translated program, one for each directive. -/
def trBlocks (L : LabelLive) : List (Live × XDir) → Option (List (List ADir))
  | [] => some []
  | (f, d) :: rest =>
    match trDir L f (headLive rest) d, trBlocks L rest with
    | some b, some bs => some (b :: bs)
    | _, _ => none

/-- **The translator**: the AArch64 program of an annotated x86-64 program. -/
def translate (L : LabelLive) (p : List (Live × XDir)) : Option AProg :=
  if headLive p = .none then (trBlocks L p).map List.flatten else none

end X86Arm
