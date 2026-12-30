import Init.Data.Float.Model

/-!
# Floating-point numbers as bits

Kraken has no semantics of scalar floating-point instructions, so this one is our own, and **it is trusted**: no theorem
says that it is what a processor does. `tests/float_model.py` compares it with one, for both instruction sets.

The values of the operations are those of Lean's model of IEEE 754 (`Float.Model`), rounded to nearest, ties to even: what
both processors do unless a program changes it. That model has one NaN. The bits of a NaN are where the two instruction
sets differ, so here they are written out for each.
-/

namespace X86Arm

open Float.Model (Format UnpackedFloat)

/-- `float` or `double`. -/
inductive Prec | s | d
  deriving DecidableEq, Repr

namespace Prec

@[reducible] def bits : Prec → Nat
  | .s => 32 | .d => 64

/-- How many of them a vector register holds. -/
@[reducible] def count : Prec → Nat
  | .s => 4 | .d => 2

/-- The bits of a number without its sign, for `inf`: what is above is a NaN. -/
def inf : Prec → Nat
  | .s => 0x7f800000 | .d => 0x7ff0000000000000

/-- The bit that makes a NaN a quiet one. -/
def quietBit : (p : Prec) → BitVec p.bits
  | .s => 0x400000#32 | .d => 0x8000000000000#64

/-- The NaN of an invalid operation, such as `0 / 0`, on x86-64: its sign is set. -/
def nanX : (p : Prec) → BitVec p.bits
  | .s => 0xffc00000#32 | .d => 0xfff8000000000000#64

/-- The one on AArch64. -/
def nanA : (p : Prec) → BitVec p.bits
  | .s => 0x7fc00000#32 | .d => 0x7ff8000000000000#64

def fmt : Prec → Format
  | .s => .binary32 | .d => .binary64

end Prec

variable {p : Prec}

def unpack : {p : Prec} → BitVec p.bits → UnpackedFloat
  | .s, x => UnpackedFloat.unpack .binary32 x
  | .d, x => UnpackedFloat.unpack .binary64 x

def pack : (p : Prec) → UnpackedFloat → BitVec p.bits
  | .s, x => UnpackedFloat.pack .binary32 x
  | .d, x => UnpackedFloat.pack .binary64 x

/-! ## Comparisons -/

/-- The number without its sign, as the integer of its bits: this keeps the order. -/
def mag (x : BitVec p.bits) : Nat := x.toNat % 2 ^ (p.bits - 1)

def isNaN (x : BitVec p.bits) : Bool := p.inf < mag x

/-- A NaN that signals. -/
def isSNaN (x : BitVec p.bits) : Bool := isNaN x && x &&& p.quietBit == 0

def quiet (x : BitVec p.bits) : BitVec p.bits := x ||| p.quietBit

/-- An integer with the order of the numbers; both zeros are 0. -/
def key (x : BitVec p.bits) : Int := if x.msb then -(mag x : Int) else mag x

def feq (a b : BitVec p.bits) : Bool := !isNaN a && !isNaN b && key a == key b
def flt (a b : BitVec p.bits) : Bool := !isNaN a && !isNaN b && decide (key a < key b)
def fle (a b : BitVec p.bits) : Bool := !isNaN a && !isNaN b && decide (key a ≤ key b)
def unordered (a b : BitVec p.bits) : Bool := isNaN a || isNaN b

/-! ## Arithmetic -/

inductive FBin | add | sub | mul | div
  deriving DecidableEq, Repr

/-- The rounded value; of a NaN only that it is one. -/
def FBin.val (op : FBin) (a b : BitVec p.bits) : BitVec p.bits :=
  pack p (match op with
    | .add => (unpack a).add p.fmt (unpack b)
    | .sub => (unpack a).sub p.fmt (unpack b)
    | .mul => (unpack a).mul p.fmt (unpack b)
    | .div => (unpack a).div p.fmt (unpack b))

def sqrtVal (a : BitVec p.bits) : BitVec p.bits := pack p ((unpack a).sqrt p.fmt)

/-- `v`, or `nan` where it is a NaN. -/
def orNaN (nan v : BitVec p.bits) : BitVec p.bits := if isNaN v then nan else v

/-- On x86-64 the first operand that is a NaN is the result. -/
def FBin.x86 (op : FBin) (a b : BitVec p.bits) : BitVec p.bits :=
  if isNaN a then quiet a else if isNaN b then quiet b else orNaN p.nanX (op.val a b)

/-- On AArch64 one that signals comes first. -/
def FBin.arm (op : FBin) (a b : BitVec p.bits) : BitVec p.bits :=
  if isSNaN a then quiet a else if isSNaN b then quiet b else if isNaN a then a else if isNaN b then b else
  orNaN p.nanA (op.val a b)

def sqrtX86 (a : BitVec p.bits) : BitVec p.bits := if isNaN a then quiet a else orNaN p.nanX (sqrtVal a)
def sqrtArm (a : BitVec p.bits) : BitVec p.bits := if isNaN a then quiet a else orNaN p.nanA (sqrtVal a)

/-! ## Conversions -/

/-- A signed integer as a floating-point number: the same on both. -/
def ofInt (p : Prec) (i : Int) : BitVec p.bits := pack p (.ofInt p.fmt i)

/-- The other precision. -/
@[reducible] def Prec.other : Prec → Prec
  | .s => .d | .d => .s

/-- The same number in the other precision; a NaN keeps its sign and its upper bits, and becomes quiet. The same on both. -/
def convert : {p : Prec} → BitVec p.bits → BitVec p.other.bits
  | .s, x =>
    if isNaN (p := .s) x then quiet (p := .d) (x.extractLsb' 31 1 ++ 0x7ff#11 ++ x.extractLsb' 0 23 ++ 0#29)
    else other .d (unpack (p := .s) x)
  | .d, x =>
    if isNaN (p := .d) x then quiet (p := .s) (x.extractLsb' 63 1 ++ 0xff#8 ++ x.extractLsb' 29 23)
    else other .s (unpack (p := .d) x)
where
  other (q : Prec) : UnpackedFloat → BitVec q.bits
    | .finite s m e _ => pack q (.round q.fmt s m e)
    | x => pack q x

/-- How to make an integer of a number. -/
inductive Rnd
  /-- toward zero -/
  | zero
  /-- to the nearest, ties to even -/
  | near
  deriving DecidableEq, Repr

/-- `m * 2 ^ e` as an integer. -/
def Rnd.nat (r : Rnd) (m : Nat) (e : Int) : Nat :=
  if 0 ≤ e then m * 2 ^ e.toNat else
  let d := 2 ^ (-e).toNat
  match r with
  | .zero => m / d
  | .near => if 2 * (m % d) < d then m / d else if 2 * (m % d) > d then m / d + 1 else m / d + m / d % 2

/-- A number as an integer without a bound. -/
inductive Whole
  | nan
  | inf (neg : Bool)
  | int (i : Int)

def Whole.of (r : Rnd) (x : BitVec p.bits) : Whole :=
  if isNaN x then .nan else
  match unpack x with
  | .notANumber => .nan
  | .infinity s => .inf (s matches .negative)
  | .zero _ => .int 0
  | .finite .positive m e _ => .int (r.nat m e)
  | .finite .negative m e _ => .int (-(r.nat m e : Int))

/-- The signed integer of `n` bits on x86-64: the smallest one for all that does not fit. -/
def Whole.x86 (n : Nat) : Whole → BitVec n
  | .int i => if -2 ^ (n - 1) ≤ i ∧ i < 2 ^ (n - 1) then .ofInt n i else .intMin n
  | _ => .intMin n

/-- On AArch64: 0 for a NaN, and the nearest one for a number that does not fit. -/
def Whole.arm (n : Nat) (signed : Bool) (x : Whole) : BitVec n :=
  let lo : Int := if signed then -2 ^ (n - 1) else 0
  let hi : Int := if signed then 2 ^ (n - 1) - 1 else 2 ^ n - 1
  .ofInt n (match x with
    | .nan => 0
    | .inf neg => if neg then lo else hi
    | .int i => if i < lo then lo else if hi < i then hi else i)

/-! ## Vectors -/

/-- The number `i` of a vector, from the low end. -/
def lane (p : Prec) (v : BitVec 128) (i : Nat) : BitVec p.bits := v.extractLsb' (i * p.bits) p.bits

/-- The vector of these numbers. -/
def ofLanes : (p : Prec) → (Nat → BitVec p.bits) → BitVec 128
  | .s, f => f 3 ++ f 2 ++ f 1 ++ f 0
  | .d, f => f 1 ++ f 0

/-- All ones for true, as a comparison of vectors gives it. -/
def mask (p : Prec) (b : Bool) : BitVec p.bits := if b then .allOnes _ else 0

end X86Arm
