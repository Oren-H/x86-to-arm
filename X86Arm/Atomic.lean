import X86Arm.Micro
import Kraken.Effects
import Kraken.X64.Semantics

/-!
# Atomic instructions

The `lock` instructions of x86-64 and those of ARMv8.1 that change memory in one access (`FEAT_LSE`). Kraken has neither,
so this file is **our own semantics and is trusted**.

It says what one thread computes. That nobody sees memory in the middle of such an instruction is not in it and in no
theorem: it rests on the architecture, where each of these is one instruction with one access. See `ATOMICS.md`.

On both machines the address has to be a multiple of the size. x86-64 allows others, but the instructions of ARMv8.1 fault
on them. So the theorems say nothing about a program with a locked access that is not aligned.
-/

namespace X86Arm

open Kraken (Labels Effects)
open Kraken.AArch64 (XReg XRegOrXzr MemWidth)
open Kraken.X64 (Reg Width AddrExpr)

/-! ## x86-64 -/

/-- A `lock` instruction, or one that is locked without the prefix. -/
inductive XAtomic
  /-- one of Kraken's operations: see `lockAddr` -/
  | locked {w : Width} (op : Kraken.X64.Operation w)
  /-- `lock xadd`: the register gets the old value, memory the sum -/
  | xadd (w : Width) (a : AddrExpr) (r : Reg w)
  /-- `lock cmpxchg`: `r` goes to memory if `rax` has the value that is there, else `rax` gets that value -/
  | cmpxchg (w : Width) (a : AddrExpr) (r : Reg w)
  | mfence
  deriving DecidableEq

/-- The memory operand of an operation that may be locked. -/
def lockAddr {w : Width} : Kraken.X64.Operation w → Option AddrExpr
  | .add (.mem a) _ | .sub (.mem a) _ | .and (.mem a) _ | .or (.mem a) _ | .xor (.mem a) _ | .inc (.mem a) | .dec (.mem a) |
    .not (.mem a) | .xchg (.mem a) _ => some a
  -- with the number of the bit in a register, the address would be another one
  | .bts (.mem a) (.imm _) | .btr (.mem a) (.imm _) | .btc (.mem a) (.imm _) => some a
  | _ => none

/-- `next` with the address of `a`, if that is a multiple of `w`. -/
def aligned [Labels] (a : AddrExpr) (w : Width) (s : Kraken.X64.MachineData) (p : Std.Rco Int64)
    (next : BitVec 64 → Kraken.X64.Effects) : Kraken.X64.Effects :=
  letI : Kraken.X64.AddressSize := ⟨.W64⟩
  let ad := (a.interp s.regs p).zeroExtend 64
  if ad.toNat % w.bytes != 0 then .gp_unaligned ad w.bytes else next ad

def XAtomic.interp [Labels] (i : XAtomic) (s : Kraken.X64.MachineData) (p : Std.Rco Int64)
    (next : Kraken.X64.MachineData → Kraken.X64.Effects) : Kraken.X64.Effects :=
  match i with
  | .locked (w := w) op =>
    match lockAddr op with
    | some a => aligned a w s p fun _ =>
      letI : Kraken.X64.AddressSize := ⟨.W64⟩
      op.interp p s next fun _ _ => .unimplemented "a jump with a lock prefix"
    | none => .unimplemented "this operation cannot be locked"
  | .xadd w a r => aligned a w s p fun ad =>
    let x := s.regs.get r
    s.rmw ad w (fun old => some (x + old)) fun old s =>
      let v := x + old
      let status := .from_result v {
        cf := v.unsigned != x.unsigned + old.unsigned
        af := (v.take 4).unsigned != (x.take 4).unsigned + (old.take 4).unsigned
        of := v.signed != x.signed + old.signed }
      next ({ s with status }.setReg r old)
  | .cmpxchg w a r => aligned a w s p fun ad =>
    let x := s.regs.get (.low .rax w)
    s.rmw ad w (fun old => if x = old then some (s.regs.get r) else none) fun old s =>
      let v := x - old
      let status := .from_result v {
        cf := v.unsigned != x.unsigned - old.unsigned
        af := (v.take 4).unsigned != (x.take 4).unsigned - (old.take 4).unsigned
        of := v.signed != x.signed - old.signed }
      let s := { s with status }
      -- if they are equal, `rax` stays whole: for 32 bits its upper half too
      next (if x = old then s else s.setReg (.low .rax w) old)
  | .mfence => next s

/-! ## AArch64 -/

/-- What an instruction of ARMv8.1 does with the value in memory. -/
inductive AmoOp | add | clr | set | eor | swp
  deriving DecidableEq, Repr

def AmoOp.eval {n : Nat} (old x : BitVec n) : AmoOp → BitVec n
  | .add => old + x
  | .clr => old &&& ~~~x
  | .set => old ||| x
  | .eor => old ^^^ x
  | .swp => x

/-- An emitted atomic instruction, always with acquire and release. Its result goes to a register that is never `xzr`:
with `xzr` there would be no acquire. -/
inductive Amo
  /-- `ldaddal s, t, [b]` and its kin: `t` gets the old value -/
  | ld (op : AmoOp) (w : MemWidth) (s : XRegOrXzr) (t b : XReg)
  /-- `casal s, t, [b]`: `t` goes to memory if `s` has the value that is there; `s` gets that value -/
  | cas (w : MemWidth) (s : XReg) (t : XRegOrXzr) (b : XReg)
  | dmb
  deriving DecidableEq, Repr

/-- The change of the memory at `b`, with the old value to `d`. -/
def amo (w : MemWidth) (b d : XReg) (f : BitVec w.bits → Option (BitVec w.bits)) (t : Kraken.AArch64.MachineData)
    (next : Kraken.AArch64.MachineData → Kraken.AArch64.Effects) : Kraken.AArch64.Effects :=
  let ad := (t.regs.getXReg b).toBitVec
  if ad.toNat % w.bytes != 0 then .gp_unaligned ad w.bytes else
  Effects.rmw t.dmem ad w.bits w.bytes f fun old dmem =>
    next { t with dmem, regs := t.regs.setXReg d (old.setWidth 64) }

def Amo.interp (i : Amo) (t : Kraken.AArch64.MachineData)
    (next : Kraken.AArch64.MachineData → Kraken.AArch64.Effects) : Kraken.AArch64.Effects :=
  match i with
  | .ld op w s d b => amo w b d (fun old => some (op.eval old ((t.regs.getRegOrZr64 s).setWidth _))) t next
  | .cas w s r b => amo w b s (fun old =>
      if (t.regs.getXReg s).toBitVec.setWidth _ = old then some ((t.regs.getRegOrZr64 r).setWidth _) else none) t next
  | .dmb => next t

end X86Arm
