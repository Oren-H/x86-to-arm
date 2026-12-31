import X86Arm.Elems
import X86Arm.Atomic

/-!
# The two machines with vector registers

Kraken's instructions, and those here for the vector registers: `XInstr` for x86-64 and `AIns` for AArch64. For an
instruction of Kraken's, a step is Kraken's step. The rest of this file is **our own semantics and is trusted**, like
`X86Arm/Float.lean` and `X86Arm/Elems.lean`.

On x86-64 the registers are those of Kraken's `MachineData`, which has them. On AArch64 it has none, so `VData` adds them.
-/

namespace X86Arm

open Kraken (Labels label! require_access Effects Sized)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth StatusFlags CondCode)
open Kraken.X64 (Reg64 Width AddrExpr RegOrMem)

/-- How much a load or a store of a vector register moves. -/
inductive MSize | b4 | b8 | b16
  deriving DecidableEq, Repr

def MSize.bytes : MSize → Nat
  | .b4 => 4 | .b8 => 8 | .b16 => 16

/-- The number of `n` bytes in memory as a vector: zeros above it. -/
def vecOf (n : Nat) (i : Int) : BitVec 128 := (BitVec.ofInt (8 * n) i).setWidth 128
/-- The number to store for the low `n` bytes of a vector. -/
def vecTo (n : Nat) (v : BitVec 128) : Int := (v.setWidth (8 * n)).toInt

inductive Logic | and | bic | orr | eor
  deriving DecidableEq, Repr

/-! ## x86-64 -/

abbrev XData := Kraken.X64.MachineData
abbrev Xmm := Fin 16

def Xmm.mm (x : Xmm) : Kraken.X64.RegMm := match x.val with
  | 0 => .mm0 | 1 => .mm1 | 2 => .mm2 | 3 => .mm3 | 4 => .mm4 | 5 => .mm5 | 6 => .mm6 | 7 => .mm7
  | 8 => .mm8 | 9 => .mm9 | 10 => .mm10 | 11 => .mm11 | 12 => .mm12 | 13 => .mm13 | 14 => .mm14 | _ => .mm15

/-- The register `xmm0` to `xmm15`. -/
def xmm (s : XData) (x : Xmm) : BitVec 128 := s.zmms.get (.xmm x.mm)

/-- A write to it as instructions without the prefix `v` do it: the bits above stay. -/
def setXmm (s : XData) (x : Xmm) (v : BitVec 128) : XData := { s with zmms := s.zmms.setLegacy (.xmm x.mm) v }

/-- A source operand. -/
inductive VSrc
  | reg (x : Xmm)
  | mem (a : AddrExpr)
  deriving DecidableEq, Repr

/-- The results of a comparison that `cmpps` and its kind have. -/
inductive Pred | eq | lt | le | unord | neq | nlt | nle | ord
  deriving DecidableEq, Repr

def Pred.eval {p : Prec} (a b : BitVec p.bits) : Pred → Bool
  | .eq => feq a b | .lt => flt a b | .le => fle a b | .unord => unordered a b
  | .neq => !feq a b | .nlt => !flt a b | .nle => !fle a b | .ord => !unordered a b

/-- The operations with two operands on numbers. -/
inductive XBin
  | arith (op : FBin)
  /-- The second operand, unless the first is less; for `max`, unless it is greater. -/
  | min | max
  | cmp (c : Pred)
  deriving DecidableEq, Repr

def XBin.eval {p : Prec} (a b : BitVec p.bits) : XBin → BitVec p.bits
  | .arith op => op.x86 a b
  | .min => if flt a b then a else b
  | .max => if flt b a then a else b
  | .cmp c => mask p (c.eval a b)

/-- Which 32 bits go where: for each of the four places a number below 4, in the destination, or from 4 on, in the source,
or zeros. -/
structure Sel where
  a : Option (Fin 8)
  b : Option (Fin 8)
  c : Option (Fin 8)
  d : Option (Fin 8)
  deriving DecidableEq, Repr

def Sel.get (f : Sel) : Nat → Option (Fin 8)
  | 0 => f.a | 1 => f.b | 2 => f.c | _ => f.d

/-- The source itself. -/
def Sel.src : Sel := ⟨some 4, some 5, some 6, some 7⟩

def Sel.word (x y : BitVec 128) : Option (Fin 8) → BitVec 32
  | none => 0
  | some i => if i.val < 4 then lane .s x i.val else lane .s y (i.val - 4)

def Sel.eval (f : Sel) (x y : BitVec 128) : BitVec 128 := ofLanes .s fun i => Sel.word x y (f.get i)

/-- The instructions of SSE and SSE2 that the translator knows. `full` says that an operation is on all numbers of the
register and not on the lowest only. `al` says that an address has to be a multiple of 16. -/
inductive XFp
  /-- Every move, load and shuffle: the source has `n` bytes if it is in memory. -/
  | sel (f : Sel) (n : MSize) (al : Bool) (d : Xmm) (s : VSrc)
  /-- The low `n` bytes to memory, or the high 8. -/
  | store (n : MSize) (al hi : Bool) (a : AddrExpr) (s : Xmm)
  | logic (op : Logic) (d : Xmm) (s : VSrc)
  | bin (op : XBin) (p : Prec) (full : Bool) (d : Xmm) (s : VSrc)
  | sqrt (p : Prec) (full : Bool) (d : Xmm) (s : VSrc)
  /-- `ucomiss`, `ucomisd`, `comiss`, `comisd` -/
  | comi (p : Prec) (a : Xmm) (b : VSrc)
  /-- to the other precision, from `p` -/
  | convert (p : Prec) (d : Xmm) (s : VSrc)
  | ofInt (p : Prec) {w : Width} (d : Xmm) (s : RegOrMem w)
  | toInt (p : Prec) (r : Rnd) (w : RegWidth) (d : Reg64) (s : VSrc)
  /-- `movd` and `movq` from and to a general register -/
  | ofGpr (w : RegWidth) (d : Xmm) (s : Reg64)
  | toGpr (w : RegWidth) (d : Reg64) (s : Xmm)
  /-- `movmskps`, `movmskpd` -/
  | signs (p : Prec) (d : Reg64) (s : Xmm)
  /-- on vectors of integers: `d` from `d` and a source -/
  | vint (op : XInt) (d : Xmm) (s : VSrc)
  | vshift (op : XShift) (d : Xmm)
  /-- `pinsrw` -/
  | insw (i : Fin 8) (d : Xmm) (s : RegOrMem .W16)
  /-- `pextrw` -/
  | extw (i : Fin 8) (d : Reg64) (s : Xmm)
  /-- `pmovmskb` -/
  | bytes (d : Reg64) (s : Xmm)
  deriving DecidableEq, Repr

abbrev XEffects := Kraken.X64.Effects

/-- Reads a source of `n` bytes, with zeros above. -/
def VSrc.read [Labels] (o : VSrc) (n : MSize) (al : Bool) (s : XData) (p : Std.Rco Int64) (next : BitVec 128 → XEffects) :
    XEffects :=
  letI : Kraken.X64.AddressSize := ⟨.W64⟩
  match o with
  | .reg x => next (xmm s x)
  | .mem a =>
    let ad := (a.interp s.regs p).zeroExtend 64
    if al && ad.toNat % n.bytes != 0 then .gp_unaligned ad n.bytes else
    require_access .require_read_access ad (UInt64.ofNat n.bytes) fun _ =>
      match Mem.loadInt s.dmem ad n.bytes with
      | some i => next (vecOf n.bytes i)
      | none => .unimplemented "a load of a vector register from outside the memory"

/-- Numbers of the result where the operation acts, and those of `d` elsewhere. -/
def merge (p : Prec) (full : Bool) (d : BitVec 128) (f : Nat → BitVec p.bits) : BitVec 128 :=
  ofLanes p fun i => if full || i = 0 then f i else lane p d i

/-- The size of the memory operand of such an operation. -/
def opSize (p : Prec) (full : Bool) : MSize := if full then .b16 else match p with | .s => .b4 | .d => .b8

/-- The size of a source in memory. -/
def XInt.size (op : XInt) : MSize := if op.isHalf then .b8 else .b16

def Logic.eval (x y : BitVec 128) : Logic → BitVec 128
  | .and => x &&& y | .bic => x &&& ~~~y | .orr => x ||| y | .eor => x ^^^ y

/-- The flags of `ucomisd`. -/
def comiFlags {p : Prec} (a b : BitVec p.bits) : Kraken.X64.StatusFlags :=
  let un := unordered a b
  { zf := un || feq a b, pf := un, cf := un || flt a b, of := false, sf := false, af := false }

/-- A write to a general register, with zeros above the low 32 bits. -/
def setGpr (s : XData) (w : RegWidth) (d : Reg64) (v : BitVec w.bits) : XData :=
  { s with regs := s.regs.set64 d (v.setWidth 64) }

/-- What the instruction does, for a processor that rounds to nearest, keeps denormal numbers and has no trap for an
invalid operation: the state in which a program starts. The flags of such events in `MXCSR` are not here. -/
def XFp.interp [Labels] (i : XFp) (s : XData) (p : Std.Rco Int64) (next : XData → XEffects) : XEffects :=
  letI : Kraken.X64.AddressSize := ⟨.W64⟩
  match i with
  | .sel f n al d o => o.read n al s p fun y => next (setXmm s d (f.eval (xmm s d) y))
  | .store n al hi a x =>
    let ad := (a.interp s.regs p).zeroExtend 64
    if al && ad.toNat % n.bytes != 0 then .gp_unaligned ad n.bytes else
    require_access .require_write_access ad (UInt64.ofNat n.bytes) fun _ =>
      match Mem.loadInt s.dmem ad n.bytes with
      | some _ => next { s with dmem := Mem.storeInt s.dmem ad n.bytes (vecTo n.bytes (if hi then xmm s x >>> 64 else xmm s x)) }
      | none => .unimplemented "a store of a vector register outside the memory"
  | .logic op d o => o.read .b16 true s p fun y =>
      -- `andnps` complements its first operand
      next (setXmm s d (if op = .bic then op.eval y (xmm s d) else op.eval (xmm s d) y))
  | .bin op q full d o => o.read (opSize q full) full s p fun y =>
      next (setXmm s d (merge q full (xmm s d) fun i => op.eval (lane q (xmm s d) i) (lane q y i)))
  | .sqrt q full d o => o.read (opSize q full) full s p fun y =>
      next (setXmm s d (merge q full (xmm s d) fun i => sqrtX86 (lane q y i)))
  | .comi q a o => o.read (opSize q false) false s p fun y =>
      next { s with status := comiFlags (lane q (xmm s a) 0) (lane q y 0) }
  | .convert q d o => o.read (opSize q false) false s p fun y =>
      next (setXmm s d (merge q.other false (xmm s d) fun _ => X86Arm.convert (lane q y 0)))
  | .ofInt q d o => o.interp s p fun v s =>
      next (setXmm s d (merge q false (xmm s d) fun _ => X86Arm.ofInt q v.toInt))
  | .toInt q r w d o => o.read (opSize q false) false s p fun y =>
      next (setGpr s w d ((Whole.of r (lane q y 0)).x86 w.bits))
  | .ofGpr w d x => next (setXmm s d (((s.regs.get64 x).setWidth w.bits).setWidth 128))
  | .toGpr w d x => next (setGpr s w d ((xmm s x).setWidth w.bits))
  | .signs q d x =>
    let bit (i : Nat) : BitVec 64 := (BitVec.ofBool (lane q (xmm s x) i).msb).setWidth 64 <<< i
    next (setGpr s .W64 d (match q with | .s => bit 0 + bit 1 + bit 2 + bit 3 | .d => bit 0 + bit 1))
  | .vint op d o => o.read op.size (!op.isHalf) s p fun y => next (setXmm s d (op.eval (xmm s d) y))
  | .vshift op d => next (setXmm s d (op.eval (xmm s d)))
  | .insw i d o => o.interp s p fun v s => next (setXmm s d (setElem .h (xmm s d) i v))
  | .extw i d x => next (setGpr s .W64 d ((elem .h (xmm s x) i).setWidth 64))
  | .bytes d x => next (setGpr s .W64 d (byteSigns (xmm s x)))

/-- An instruction of Kraken's or one from here. -/
inductive XInstr
  | base (i : Kraken.X64.Instr)
  | fp (i : XFp)
  | atomic (i : XAtomic)
  deriving DecidableEq

abbrev XDir := Kraken.Directive XInstr Kraken.X64.ConstExpr
abbrev XProg := Kraken.Program XInstr Kraken.X64.ConstExpr

/-- The state after the instruction, which lies at `p`. -/
def XInstr.interp [Labels] (i : XInstr) (s : XData) (p : Std.Rco Int64) : XEffects :=
  match i with
  | .base i => i.interp s p (fun s => .done ⟨s, p.upper⟩) (fun a s => .done ⟨s, a⟩)
  | .fp i => .require_exec_access p fun _ => i.interp s p fun s => .done ⟨s, p.upper⟩
  | .atomic i => .require_exec_access p fun _ => i.interp s p fun s => .done ⟨s, p.upper⟩

/-! ## AArch64 -/

/-- The vector registers: `x i` is `v0` to `v15`, `t i` is `v16` to `v31`. -/
inductive VReg
  | x (i : Fin 16)
  | t (i : Fin 16)
  deriving DecidableEq, Repr

/-- Kraken's machine and the vector registers. -/
structure VData where
  cpu : Kraken.AArch64.MachineData
  vec : VReg → BitVec 128

def VData.setVec (t : VData) (d : VReg) (v : BitVec 128) : VData :=
  { t with vec := fun r => if r = d then v else t.vec r }

inductive Cmp | eq | ge | gt
  deriving DecidableEq, Repr

def Cmp.eval {p : Prec} (a b : BitVec p.bits) : Cmp → Bool
  | .eq => feq a b | .ge => fle b a | .gt => flt b a

/-- The instructions for the vector registers that the translator emits. -/
inductive V
  /-- `ldr`, `ldur`: zeros above -/
  | ld (n : MSize) (d : VReg) (b : XReg) (o : Off)
  | st (n : MSize) (s : VReg) (b : XReg) (o : Off)
  /-- `mov d.16b, a.16b` -/
  | mov (d a : VReg)
  /-- `mov d.d[i], a.d[j]` -/
  | ins (p : Prec) (d : VReg) (i : Fin p.count) (a : VReg) (j : Fin p.count)
  /-- `umov w0, a.s[i]`: zeros above -/
  | umov (p : Prec) (d : XReg) (a : VReg) (i : Fin p.count)
  /-- `fmov d, x0`: zeros above -/
  | fmov (p : Prec) (d : VReg) (a : XRegOrXzr)
  /-- `fadd` and so on, of the lowest numbers with zeros above, or of all -/
  | bin (op : FBin) (p : Prec) (full : Bool) (d a b : VReg)
  | sqrt (p : Prec) (full : Bool) (d a : VReg)
  /-- `fcmeq`, `fcmge`, `fcmgt` of all numbers -/
  | cm (c : Cmp) (p : Prec) (d a b : VReg)
  | logic (op : Logic) (d a b : VReg)
  | not (d a : VReg)
  /-- `d := ` the bits of `a` where `d` has ones, and those of `b` where it has zeros -/
  | bsl (d a b : VReg)
  | shl (p : Prec) (d a : VReg) (k : Fin p.bits)
  | cmp (p : Prec) (a b : VReg)
  /-- `fccmp a, b, #5, vc`: if a comparison was not of a NaN, once more; else `Z` and `V` -/
  | ccmp (p : Prec) (a b : VReg)
  | scvtf (p : Prec) (w : RegWidth) (d : VReg) (a : XRegOrXzr)
  /-- `fcvtzs`, `fcvtzu`, `fcvtns`, `fcvtnu` -/
  | toInt (p : Prec) (r : Rnd) (signed : Bool) (w : RegWidth) (d : XReg) (a : VReg)
  /-- `fcvt` from `p` to the other precision -/
  | fcvt (p : Prec) (d a : VReg)
  /-- on vectors of integers, with two sources -/
  | two (op : VBin) (d a b : VReg)
  /-- with one -/
  | one (op : VUn) (d a : VReg)
  /-- `mov d.e[i], w0` -/
  | insr (e : ESize) (d : VReg) (i : Fin e.count) (a : XRegOrXzr)
  /-- `umov w0, a.e[i]`: zeros above -/
  | umove (e : ESize) (d : XReg) (a : VReg) (i : Fin e.count)
  deriving DecidableEq, Repr

/-- The value of an offset. -/
def Off.vec (n : MSize) : Off → BitVec 64
  | .scaled i => BitVec.ofNat 64 (i.toNat * n.bytes)
  | .unscaled i => i.signExtend 64

/-- The flags of `fcmp`. -/
def fcmpFlags {p : Prec} (a b : BitVec p.bits) : StatusFlags :=
  if unordered a b then ⟨false, false, true, true⟩
  else if feq a b then ⟨false, true, true, false⟩
  else if flt a b then ⟨true, false, false, false⟩
  else ⟨false, false, true, false⟩

/-- The result of an operation on the lowest numbers, or on all. -/
def fill (p : Prec) (full : Bool) (f : Nat → BitVec p.bits) : BitVec 128 := merge p full 0 f

/-- What an instruction without an access to memory writes. -/
inductive VRes
  | vec (d : VReg) (v : BitVec 128)
  | gpr (d : XReg) (v : BitVec 64)
  | flags (f : StatusFlags)

/-- The result of an instruction without an access to memory, from the registers `g`, the flags `fl` and the vector
registers `r`, for a processor in the state in which a program starts: it rounds to nearest, keeps denormal numbers and
the bits of a NaN. The flags in `FPSR` are not here. -/
def V.res (g : XRegOrXzr → BitVec 64) (fl : StatusFlags) (r : VReg → BitVec 128) : V → VRes
  | .mov d a => .vec d (r a)
  | .ins p d i a j => .vec d (ofLanes p fun k => if k = i.val then lane p (r a) j else lane p (r d) k)
  | .umov p d a i => .gpr d ((lane p (r a) i).setWidth 64)
  | .fmov p d a => .vec d (((g a).setWidth p.bits).setWidth 128)
  | .bin op p full d a b => .vec d (fill p full fun i => op.arm (lane p (r a) i) (lane p (r b) i))
  | .sqrt p full d a => .vec d (fill p full fun i => sqrtArm (lane p (r a) i))
  | .cm c p d a b => .vec d (ofLanes p fun i => mask p (c.eval (lane p (r a) i) (lane p (r b) i)))
  | .logic op d a b => .vec d (op.eval (r a) (r b))
  | .not d a => .vec d (~~~r a)
  | .bsl d a b => .vec d ((r d &&& r a) ||| (~~~r d &&& r b))
  | .shl p d a k => .vec d (ofLanes p fun i => lane p (r a) i <<< k.val)
  | .cmp p a b => .flags (fcmpFlags (lane p (r a) 0) (lane p (r b) 0))
  | .ccmp p a b => .flags (if fl.v then ⟨false, true, false, true⟩ else fcmpFlags (lane p (r a) 0) (lane p (r b) 0))
  | .scvtf p w d a => .vec d (fill p false fun _ => ofInt p ((g a).setWidth w.bits).toInt)
  | .toInt p r' signed w d a => .gpr d (((Whole.of r' (lane p (r a) 0)).arm w.bits signed).setWidth 64)
  | .fcvt p d a => .vec d (fill p.other false fun _ => convert (lane p (r a) 0))
  | .two op d a b => .vec d (op.eval (r a) (r b))
  | .one op d a => .vec d (op.eval (r d) (r a))
  | .insr e d i a => .vec d (setElem e (r d) i ((g a).setWidth e.bits))
  | .umove e d a i => .gpr d ((elem e (r a) i).setWidth 64)
  | .ld .. | .st .. => .flags fl

def VData.write (t : VData) : VRes → VData
  | .vec d v => t.setVec d v
  | .gpr d v => { t with cpu := { t.cpu with regs := t.cpu.regs.setXReg d v } }
  | .flags f => { t with cpu := { t.cpu with status := f } }

/-- An instruction, with `next` for what follows. -/
def V.interp (i : V) (t : VData) (next : VData → Effects VData) : Effects VData :=
  match i with
  | .ld n d b o =>
    let ad := (t.cpu.regs.getXReg b).toBitVec + o.vec n
    require_access .require_read_access ad (UInt64.ofNat n.bytes) fun _ =>
      match Mem.loadInt t.cpu.dmem ad n.bytes with
      | some i => next (t.setVec d (vecOf n.bytes i))
      | none => .unimplemented "a load of a vector register from outside the memory"
  | .st n x b o =>
    let ad := (t.cpu.regs.getXReg b).toBitVec + o.vec n
    require_access .require_write_access ad (UInt64.ofNat n.bytes) fun _ =>
      match Mem.loadInt t.cpu.dmem ad n.bytes with
      | some _ => next { t with cpu := { t.cpu with
          dmem := Mem.storeInt t.cpu.dmem ad n.bytes (vecTo n.bytes (t.vec x)) } }
      | none => .unimplemented "a store of a vector register outside the memory"
  | i => next (t.write (i.res t.cpu.regs.getRegOrZr64 t.cpu.status t.vec))

/-- An instruction of Kraken's or one from here. -/
inductive AIns
  | base (i : AInstr)
  | vec (i : V)
  | atomic (i : Amo)

/-- An instruction that the translator emits. -/
inductive I
  | m (i : M)
  | v (i : V)
  | a (i : Amo)
  deriving DecidableEq, Repr

def I.ins : I → AIns
  | .m i => .base i.arm
  | .v i => .vec i
  | .a i => .atomic i

abbrev ADir := Kraken.Directive AIns Kraken.AArch64.ConstExpr
abbrev AProg := Kraken.Program AIns Kraken.AArch64.ConstExpr

/-- What a step of Kraken's machine is on the one with vector registers: they stay as they are. -/
def lift (v : VReg → BitVec 128) : Effects Kraken.AArch64.MachineData → Effects VData
  | .done a => .done ⟨⟨a.data, v⟩, a.pc⟩
  | .unimplemented msg => .unimplemented msg
  | .gp_unaligned addr w => .gp_unaligned addr w
  | .divide_error => .divide_error
  | .unaligned_sp sp => .unaligned_sp sp
  | .nonmem_load dmem addr bits ret => .nonmem_load dmem addr bits fun b m => lift v (ret b m)
  | .nonmem_store dmem addr x ret => .nonmem_store dmem addr x fun m => lift v (ret m)
  | .nonmem_rmw dmem addr bits op ret => .nonmem_rmw dmem addr bits op fun b m => lift v (ret b m)
  | @Effects.undefined _ α inst ret => @Effects.undefined _ α inst fun a => lift v (ret a)
  | .require_read_access span ok => .require_read_access span fun u => lift v (ok u)
  | .require_write_access span ok => .require_write_access span fun u => lift v (ok u)
  | .require_exec_access p ok => .require_exec_access p fun u => lift v (ok u)

/-- The state after the instruction, which lies at `p`. -/
def AIns.interp [Labels] (i : AIns) (t : VData) (p : Std.Rco Int64) : Effects VData :=
  match i with
  | .base i => lift t.vec (i.interp t.cpu p (fun s => .done ⟨s, p.upper⟩) (fun a s => .done ⟨s, a⟩))
  | .vec i => .require_exec_access p fun _ => i.interp t fun t => .done ⟨t, p.upper⟩
  | .atomic i => .require_exec_access p fun _ => lift t.vec (i.interp t.cpu fun s => .done ⟨s, p.upper⟩)

/-! ## Programs

The same for both machines, and what Kraken has for its instructions. -/

section
variable {Instr Const Data : Type}

/-- One directive at `p`, with `next` for what follows one that is no instruction. -/
def dirInterp (I : Instr → Data → Std.Rco Int64 → Effects Data) (d : Kraken.Directive Instr Const) (s : Data)
    (p : Std.Rco Int64) (next : Data → Effects Data) : Effects Data :=
  match d with
  | .instr i => I i s p
  | .label _ => next s
  | .byteArray bs => if bs.isEmpty then next s else .unimplemented "execution reached data"
  | .word bytes _ => if bytes == 0 then next s else .unimplemented "execution reached data"
  | .align alignment _ =>
    if alignment == 0 then next s
    else if p.lower == p.upper then next s
    else .unimplemented "execution reached alignment padding"
  | .nop _ => .require_exec_access p fun _ => next s
  | .nops bytes => if bytes == 0 then next s else .require_exec_access p fun _ => next s

def dirsInterp (I : Instr → Data → Std.Rco Int64 → Effects Data) :
    List (Sized (Kraken.Directive Instr Const)) → Data → Int64 → Effects Data
  | [], s, pc => .done ⟨s, pc⟩
  | ⟨d, size⟩ :: ds, s, pc =>
    dirInterp I d s ⟨pc, pc + .ofNat size⟩ fun s => dirsInterp I ds s (pc + .ofNat size)

end

/-- One step: the instruction at the program counter. -/
def xStep (e : Kraken.Executable XInstr Kraken.X64.ConstExpr) (s : Kraken.X64.MachineState) : XEffects :=
  letI := e.labels
  dirsInterp XInstr.interp (e.directivesAtAddress s.pc) s.data s.pc

def aStep (e : Kraken.Executable AIns Kraken.AArch64.ConstExpr) (s : Kraken.MachineState VData) : Effects VData :=
  letI := e.labels
  dirsInterp AIns.interp (e.directivesAtAddress s.pc) s.data s.pc

end X86Arm
