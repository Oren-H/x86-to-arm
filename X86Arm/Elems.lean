import X86Arm.Float

/-!
# Vectors of integers

What the instructions of SSE2 for vectors of integers compute, and those of AArch64 that the translator emits for them. Like
`X86Arm/Float.lean` this is our own semantics and **it is trusted**; `tests/float_model.py` compares it with processors.

Most operations are on each element alone and mean the same on both machines, so there is one definition for both.
-/

namespace X86Arm

/-- The size of an element: 8, 16, 32 or 64 bits. -/
inductive ESize | b | h | s | d
  deriving DecidableEq, Repr

namespace ESize

@[reducible] def bits : ESize → Nat
  | .b => 8 | .h => 16 | .s => 32 | .d => 64

/-- How many of them a vector register holds. -/
@[reducible] def count : ESize → Nat
  | .b => 16 | .h => 8 | .s => 4 | .d => 2

/-- Twice the size. There is none for 64 bits. -/
@[reducible] def twice : ESize → ESize
  | .b => .h | .h => .s | .s => .d | .d => .d

/-- Half the size. There is none for 8 bits. -/
@[reducible] def half : ESize → ESize
  | .b => .b | .h => .b | .s => .h | .d => .s

end ESize

/-- The first `n` of these numbers of `w` bits, the first in the lowest bits. -/
def cat {w : Nat} : Nat → (Nat → BitVec w) → BitVec 128
  | 0, _ => 0
  | n + 1, f => cat n f ||| (f n).setWidth 128 <<< (n * w)

/-- The element `i` of a vector, from the low end. -/
def elem (e : ESize) (v : BitVec 128) (i : Nat) : BitVec e.bits := v.extractLsb' (i * e.bits) e.bits

/-- The vector of these elements. -/
def ofElems (e : ESize) (f : Nat → BitVec e.bits) : BitVec 128 := cat e.count f

/-! ## One element -/

/-- The nearest number that `n` bits hold with a sign. -/
def satS (n : Nat) (i : Int) : BitVec n :=
  .ofInt n (if i < -2 ^ (n - 1) then -2 ^ (n - 1) else if 2 ^ (n - 1) - 1 < i then 2 ^ (n - 1) - 1 else i)

/-- The nearest number that `n` bits hold without a sign. -/
def satU (n : Nat) (i : Int) : BitVec n := .ofInt n (if i < 0 then 0 else if 2 ^ n - 1 < i then 2 ^ n - 1 else i)

/-- The operations on each pair of elements that mean the same on both machines. -/
inductive IBin
  | add | sub
  /-- with the nearest number for a result that does not fit, with a sign or without -/
  | addS | addU | subS | subU
  /-- the low half of the product -/
  | mul
  /-- ones for true; `gt` is with signs -/
  | eq | gt
  | minU | maxU | minS | maxS
  /-- the mean without a sign, rounded up -/
  | avg
  deriving DecidableEq, Repr

def IBin.eval {n : Nat} (a b : BitVec n) : IBin → BitVec n
  | .add => a + b
  | .sub => a - b
  | .addS => satS n (a.toInt + b.toInt)
  | .addU => satU n (a.toNat + b.toNat)
  | .subS => satS n (a.toInt - b.toInt)
  | .subU => satU n (a.toNat - b.toNat)
  | .mul => a * b
  | .eq => if a = b then .allOnes n else 0
  | .gt => if b.toInt < a.toInt then .allOnes n else 0
  | .minU => if a.toNat < b.toNat then a else b
  | .maxU => if a.toNat < b.toNat then b else a
  | .minS => if a.toInt < b.toInt then a else b
  | .maxS => if a.toInt < b.toInt then b else a
  | .avg => .ofNat n ((a.toNat + b.toNat + 1) / 2)

/-- Does AArch64 have it for this size? -/
def IBin.has (e : ESize) : IBin → Bool
  | .mul | .minU | .maxU | .minS | .maxS | .avg => e ≠ .d
  | _ => true

inductive Shift
  | left
  /-- zeros come in -/
  | right
  /-- copies of the sign come in -/
  | sright
  deriving DecidableEq, Repr

/-- A shift by any count: one that is too large leaves zeros, or the sign alone. -/
def Shift.eval {n : Nat} (a : BitVec n) (k : Nat) : Shift → BitVec n
  | .left => if k < n then a <<< k else 0
  | .right => if k < n then a >>> k else 0
  | .sright => a.sshiftRight (min k n)

/-- The product in `m` bits. -/
def prod (signed : Bool) {n : Nat} (m : Nat) (a b : BitVec n) : BitVec m :=
  if signed then a.signExtend m * b.signExtend m else a.setWidth m * b.setWidth m

def absDiff {n : Nat} (a b : BitVec n) : BitVec n := if a.toNat < b.toNat then b - a else a - b

/-- The nearest number of `m` bits, with a sign or without, for one with a sign. -/
def narrow (signed : Bool) {n : Nat} (m : Nat) (a : BitVec n) : BitVec m := if signed then satS m a.toInt else satU m a.toInt

/-! ## Vectors -/

def each (e : ESize) (f : BitVec e.bits → BitVec e.bits → BitVec e.bits) (x y : BitVec 128) : BitVec 128 :=
  ofElems e fun i => f (elem e x i) (elem e y i)

/-- The elements of the lower or upper halves of `x` and `y` in turn: `punpck`, and `zip1` and `zip2`. -/
def interleave (hi : Bool) (e : ESize) (x y : BitVec 128) : BitVec 128 :=
  ofElems e fun i => elem e (if i % 2 = 0 then x else y) (i / 2 + if hi then e.count / 2 else 0)

/-! ### x86-64 -/

/-- The instructions that compute a vector from the destination `x` and a source `y`. -/
inductive XInt
  | bin (op : IBin) (e : ESize)
  /-- `pmulhw`, `pmulhuw`: the high halves of the products -/
  | mulHigh (signed : Bool)
  /-- `pmuludq`: the products in 64 bits of the elements 0 and 2 -/
  | mulEven
  /-- `pmaddwd`: products in 32 bits, two of them added -/
  | mulAdd
  /-- `psadbw`: of each half, the sum of the differences of its bytes -/
  | sad
  /-- by the low 64 bits of the source -/
  | shift (op : Shift) (e : ESize)
  | unpack (hi : Bool) (e : ESize)
  /-- `packsswb`, `packssdw`, `packuswb`: the elements of `x` and of `y` in half their size -/
  | pack (signed : Bool) (e : ESize)
  /-- `pshuflw`, `pshufhw`: the low or the high four of 16 bits from where these numbers say -/
  | shufWords (hi : Bool) (a b c d : Fin 4)
  /-- `cvtdq2ps`, `cvtdq2pd` -/
  | ofInts (p : Prec)
  /-- `cvttps2dq` and `cvtps2dq`, `cvttpd2dq` and `cvtpd2dq` -/
  | toInts (p : Prec) (r : Rnd)
  /-- `cvtps2pd`, `cvtpd2ps`: from `p` to the other precision -/
  | convert (p : Prec)
  deriving DecidableEq, Repr

/-- Does the instruction read only 8 bytes of a source in memory? -/
def XInt.isHalf : XInt → Bool
  | .ofInts .d | .convert .s => true
  | _ => false

def XInt.eval (x y : BitVec 128) : XInt → BitVec 128
  | .bin op e => each e (fun a b => op.eval a b) x y
  | .mulHigh signed => ofElems .h fun i => (prod signed 32 (elem .h x i) (elem .h y i)).extractLsb' 16 16
  | .mulEven => ofElems .d fun i => prod false 64 (elem .s x (2 * i)) (elem .s y (2 * i))
  | .mulAdd => ofElems .s fun i =>
      prod true 32 (elem .h x (2 * i)) (elem .h y (2 * i)) + prod true 32 (elem .h x (2 * i + 1)) (elem .h y (2 * i + 1))
  | .sad => ofElems .d fun i =>
      .ofNat 64 ((List.range 8).map fun j => (absDiff (elem .b x (8 * i + j)) (elem .b y (8 * i + j))).toNat).sum
  | .shift op e => ofElems e fun i => op.eval (elem e x i) (elem .d y 0).toNat
  | .unpack hi e => interleave hi e x y
  | .pack signed e => ofElems e.half fun i =>
      narrow signed e.half.bits (if i < e.count then elem e x i else elem e y (i - e.count))
  | .shufWords hi a b c d => ofElems .h fun i =>
      let k := if hi then 4 else 0
      if i = k then elem .h y (k + a) else if i = k + 1 then elem .h y (k + b)
      else if i = k + 2 then elem .h y (k + c) else if i = k + 3 then elem .h y (k + d) else elem .h y i
  | .ofInts p => ofLanes p fun i => ofInt p (elem .s y i).toInt
  | .toInts p r => ofElems .s fun i => if i < p.count then (Whole.of r (lane p y i)).x86 32 else 0
  | .convert p => ofLanes p.other fun i => if i < p.count then X86Arm.convert (lane p y i) else 0

/-- Shifts by a number in the instruction. -/
inductive XShift
  | elems (op : Shift) (e : ESize) (n : BitVec 8)
  /-- `pslldq`, `psrldq`: the whole register by `n` bytes -/
  | bytes (left : Bool) (n : BitVec 8)
  deriving DecidableEq, Repr

def XShift.eval (x : BitVec 128) : XShift → BitVec 128
  | .elems op e n => ofElems e fun i => op.eval (elem e x i) n.toNat
  | .bytes left n => Shift.eval x (8 * n.toNat) (if left then .left else .right)

/-- `pmovmskb`: the signs of the 16 bytes. -/
def byteSigns (v : BitVec 128) : BitVec 64 := (cat 16 fun i => BitVec.ofBool (elem .b v i).msb).setWidth 64

/-- `pinsrw`, and `mov d.e[i], w0`: another element `i`. -/
def setElem (e : ESize) (v : BitVec 128) (i : Nat) (x : BitVec e.bits) : BitVec 128 :=
  ofElems e fun k => if k = i then x else elem e v k

/-! ### AArch64 -/

/-- The instructions with two sources. -/
inductive VBin
  | each (op : IBin) (e : ESize)
  /-- `sshl`, `ushl`: by the last byte of each element, to the right if that is negative -/
  | shift (signed : Bool) (e : ESize)
  /-- `zip1`, `zip2` -/
  | zip (hi : Bool) (e : ESize)
  /-- `uzp1`, `uzp2`: the elements with an even number, or an odd one -/
  | uzp (odd : Bool) (e : ESize)
  /-- `smull`, `umull`, and `smull2`, `umull2` for the upper halves, of elements of the size `e` -/
  | mull (signed hi : Bool) (e : ESize)
  | addp (e : ESize)
  | uabd (e : ESize)
  /-- 16 bytes of the two, from the byte `k` on -/
  | ext (k : Fin 16)
  deriving DecidableEq, Repr

/-- The instructions with one source. -/
inductive VUn
  /-- `shl`, `ushr`, `sshr` -/
  | shift (op : Shift) (e : ESize) (k : Nat)
  /-- `uqshl`: with the largest number for a result that does not fit -/
  | uqshl (e : ESize) (k : Nat)
  /-- `dup d.e, a.e[0]` -/
  | dup (e : ESize)
  | neg (e : ESize)
  /-- `sqxtn`, `sqxtun`, and with `hi` `sqxtn2`, `sqxtun2`, which keep the lower half of `d`; from elements of the size `e` -/
  | xtn (signed hi : Bool) (e : ESize)
  /-- `uaddlp`: the sums of two neighbours of the size `e` -/
  | uaddlp (e : ESize)
  /-- `mov d.e[i], a.e[j]` -/
  | ins (e : ESize) (i j : Fin e.count)
  /-- `sxtl d.2d, a.2s` -/
  | sxtl
  /-- `scvtf` of all elements -/
  | scvtf (p : Prec)
  /-- `fcvtzs`, `fcvtzu`, `fcvtns`, `fcvtnu` of all numbers to integers of the same size -/
  | toInt (p : Prec) (r : Rnd) (signed : Bool)
  /-- `fcvtl`, `fcvtn` -/
  | fcvt (p : Prec)
  deriving DecidableEq, Repr

/-- The element `i` of the row that `a` and `b` make with every second element, `k` places after it. -/
def everySecond (e : ESize) (a b : BitVec 128) (i k : Nat) : BitVec e.bits :=
  if i < e.count / 2 then elem e a (2 * i + k) else elem e b (2 * (i - e.count / 2) + k)

def VBin.eval (a b : BitVec 128) : VBin → BitVec 128
  | .each op e => X86Arm.each e (fun x y => op.eval x y) a b
  | .shift signed e => ofElems e fun i =>
      let k := ((elem e b i).setWidth 8).toInt
      if 0 ≤ k then Shift.eval (elem e a i) k.toNat .left
      else Shift.eval (elem e a i) (-k).toNat (if signed then .sright else .right)
  | .zip hi e => interleave hi e a b
  | .uzp odd e => ofElems e fun i => everySecond e a b i (if odd then 1 else 0)
  | .mull signed hi e => ofElems e.twice fun i =>
      let j := if hi then i + e.twice.count else i
      prod signed e.twice.bits (elem e a j) (elem e b j)
  | .addp e => ofElems e fun i => everySecond e a b i 0 + everySecond e a b i 1
  | .uabd e => X86Arm.each e absDiff a b
  | .ext k => ((b ++ a) >>> (8 * k.val)).setWidth 128

/-- `d` is the destination before the instruction. -/
def VUn.eval (d a : BitVec 128) : VUn → BitVec 128
  | .shift op e k => ofElems e fun i => op.eval (elem e a i) k
  | .uqshl e k => ofElems e fun i => satU e.bits ((elem e a i).toNat * 2 ^ k)
  | .dup e => ofElems e fun _ => elem e a 0
  | .neg e => ofElems e fun i => -elem e a i
  | .xtn signed hi e => ofElems e.half fun i =>
      if hi then if i < e.count then elem e.half d i else narrow signed e.half.bits (elem e a (i - e.count))
      else if i < e.count then narrow signed e.half.bits (elem e a i) else 0
  | .uaddlp e => ofElems e.twice fun i =>
      (elem e a (2 * i)).setWidth e.twice.bits + (elem e a (2 * i + 1)).setWidth e.twice.bits
  | .ins e i j => setElem e d i (elem e a j)
  | .sxtl => ofElems .d fun i => (elem .s a i).signExtend 64
  | .scvtf p => ofLanes p fun i => ofInt p (lane p a i).toInt
  | .toInt p r signed => ofLanes p fun i => (Whole.of r (lane p a i)).arm p.bits signed
  | .fcvt p => ofLanes p.other fun i => if i < p.count then X86Arm.convert (lane p a i) else 0

end X86Arm
