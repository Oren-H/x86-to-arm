import X86Arm.AtomicText
import Kraken.X64.Parser

/-! What `X86Arm/Float.lean`, `X86Arm/Machine.lean` and `X86Arm/Atomic.lean` say about single instructions, for `tests/float_model.py`, which
compares it with processors.

* `arm-list` prints the instructions `V` that it tries: `d` is v0, `a` is v1, `b` is v2, the general registers are 0 and 1.
* `x86` and `arm` read lines with an instruction (its text, or its place in that list) and the registers before it, in
  hexadecimal numbers, and print those after it.
* `arm-atomic-list`, `x86-atomic` and `arm-atomic` are the same for the instructions of `X86Arm/Atomic.lean`, with 8 bytes of
  memory at `cell`, to which rdi and x2 point. -/

open X86Arm Kraken

def precs' : List Prec := [.s, .d]
def full : List Bool := [false, true]

def fins (n : Nat) : List (Fin n) := List.finRange n

def d : VReg := .x 0
def a : VReg := .x 1
def b : VReg := .x 2

def esizes : List ESize := [.b, .h, .s, .d]

/-- Those on vectors of integers, as far as `intCode` and the like use them. -/
def intInstructions : List V :=
  [IBin.add, .sub, .addS, .addU, .subS, .subU, .mul, .eq, .gt, .minU, .maxU, .minS, .maxS, .avg].flatMap (fun op =>
    (esizes.filter (op.has ·)).map fun e => .two (.each op e) d a b) ++
  esizes.flatMap (fun e => (full.map fun s => .two (.shift s e) d a b) ++ (full.map fun hi => .two (.zip hi e) d a b) ++
    (full.map fun o => .two (.uzp o e) d a b) ++ [.two (.addp e) d a b, .one (.dup e) d a, .one (.neg e) d a, .one (.uqshl e (e.bits - 7)) d a] ++
    [0, 1, 7, e.bits - 1].map (fun k => .one (.shift .left e k) d a) ++
    [Shift.right, .sright].flatMap (fun op => [1, 7, e.bits - 1, e.bits].map fun k => .one (.shift op e k) d a) ++
    (fins e.count).flatMap (fun i => [.one (.ins e i ⟨0, by cases e <;> decide⟩) d a, .one (.ins e ⟨0, by cases e <;> decide⟩ i) d a,
      .insr e d i (.reg .X1), .umove e .X0 a i])) ++
  [ESize.b, .h, .s].flatMap (fun e => .two (.uabd e) d a b :: .one (.uaddlp e) d a ::
    full.flatMap fun s => full.map fun hi => .two (.mull s hi e) d a b) ++
  [ESize.h, .s, .d].flatMap (fun e => full.flatMap fun s => full.map fun hi => .one (.xtn s hi e) d a) ++
  (fins 16).map (fun k => .two (.ext k) d a b) ++ [.one .sxtl d a] ++
  precs'.flatMap fun p => [.one (.scvtf p) d a, .one (.fcvt p) d a] ++
    [Rnd.zero, .near].flatMap fun r => full.map fun s => .one (.toInt p r s) d a

def instructions : List V :=
  intInstructions ++
  [.mov d a, .not d a, .bsl d a b] ++ [Logic.and, .bic, .orr, .eor].map (.logic · d a b) ++
  precs'.flatMap fun p =>
    (fins p.count).flatMap (fun i => .umov p .X0 a i :: (fins p.count).map (.ins p d i a ·)) ++
    [.fmov p d (.reg .X1), .fmov p d .XZR, .cmp p a b, .ccmp p a b, .fcvt p d a, .shl p d a (top p)] ++
    full.flatMap (fun f => .sqrt p f d a :: [FBin.add, .sub, .mul, .div].map (.bin · p f d a b)) ++
    [Cmp.eq, .ge, .gt].map (.cm · p d a b) ++
    [Kraken.AArch64.RegWidth.W32, .W64].flatMap fun w =>
      .scvtf p w d (.reg .X1) :: [Rnd.zero, .near].flatMap fun r => [true, false].map (.toInt p r · w .X0 a)

def hex (s : String) : Nat := s.toList.foldl (init := 0) fun n c =>
  16 * n + (if c.isDigit then c.toNat - '0'.toNat else c.toNat - 'a'.toNat + 10)

def show_ (n : Nat) : String := String.ofList (Nat.toDigits 16 n)

def bit (x : Bool) (k : Nat) : Nat := if x then 2 ^ k else 0

def x86 (l : String) : String :=
  match l.splitOn "|" with
  | [i, x0, x1, rax] =>
    match floatItem i with
    | some (.dir (.instr (.fp i))) =>
      letI : Labels := ⟨fun _ => none⟩
      let s : XData := { regs := ({} : Kraken.X64.Reg64s).set64 .rax (.ofNat 64 (hex rax)) }
      let s := setXmm (setXmm s 0 (.ofNat 128 (hex x0))) 1 (.ofNat 128 (hex x1))
      match i.interp s ⟨0, 0⟩ fun s => .done ⟨s, 0⟩ with
      | .done ⟨s, _⟩ =>
        let f := s.status
        s!"{show_ (xmm s 0).toNat} {show_ (s.regs.get64 .rax).toNat}" ++
          match i with
          | .comi .. => s!" {show_ (bit f.cf 0 + bit f.pf 2 + bit f.af 4 + bit f.zf 6 + bit f.sf 7 + bit f.of 11)}"
          | _ => ""
      | _ => "fault"
    | _ => "not known"
  | _ => "?"

def arm (is : Array V) (l : String) : String :=
  match l.splitOn "|" with
  | [i, v0, v1, v2, x0, x1, fl] =>
    let g : Kraken.AArch64.XRegOrXzr → BitVec 64
      | .reg .X0 => .ofNat 64 (hex x0) | .reg .X1 => .ofNat 64 (hex x1) | _ => 0
    let r : VReg → BitVec 128
      | .x 0 => .ofNat 128 (hex v0) | .x 1 => .ofNat 128 (hex v1) | .x 2 => .ofNat 128 (hex v2) | _ => 0
    let n := hex fl
    let f : Kraken.AArch64.StatusFlags := ⟨n / 8 % 2 == 1, n / 4 % 2 == 1, n / 2 % 2 == 1, n % 2 == 1⟩
    let (v, x, f) := match (is.getD i.toNat! (.mov d a)).res g f r with
      | .vec _ v => (v, g (.reg .X0), f)
      | .gpr _ x => (r (.x 0), x, f)
      | .flags f => (r (.x 0), g (.reg .X0), f)
    s!"{show_ v.toNat} {show_ x.toNat} {show_ (bit f.n 3 + bit f.z 2 + bit f.c 1 + bit f.v 0)}"
  | _ => "?"

/-! ## The atomic instructions -/

def cell : BitVec 64 := 0x1000

def memory (x : String) : DataMem :=
  (List.range 8).foldl (fun m k => m.insert (cell + BitVec.ofNat 64 k) (.ofNat (hex x / 256 ^ k % 256))) ∅

def showMemory (m : DataMem) : String := show_ (((Mem.loadInt m cell 8).getD 0) % 2 ^ 64).toNat

def readAtomic (l : String) : IO XAtomic := do
  match atomicItem l with
  | some (.dir (.instr (.atomic i))) => return i
  | some (.ins t f) =>
    let [d] ← Kraken.X64.Parser.parse t | throw (.userError l)
    let some (.instr (.atomic i)) := f d | throw (.userError l)
    return i
  | _ => throw (.userError l)

def x86Atomic (i : XAtomic) (l : String) : IO String := do
  let [_, m, rax, rcx, fl] := l.splitOn "|" | return "?"
  let f n := hex fl / 2 ^ n % 2 == 1
  let s : XData := { regs := ((({} : Kraken.X64.Reg64s).set64 .rax (.ofNat 64 (hex rax))).set64 .rcx (.ofNat 64 (hex rcx))).set64 .rdi cell
                     dmem := memory m, status := ⟨f 0, f 2, f 4, f 6, f 7, f 11⟩ }
  letI : Labels := ⟨fun _ => none⟩
  match (i.interp s ⟨0, 0⟩ fun s => .done ⟨s, 0⟩).run 0 with
  | .ok ⟨s, _⟩ =>
    let f := s.status
    return s!"{showMemory s.dmem} {show_ (s.regs.get64 .rax).toNat} {show_ (s.regs.get64 .rcx).toNat} " ++
      show_ (bit f.cf 0 + bit f.pf 2 + bit f.af 4 + bit f.zf 6 + bit f.sf 7 + bit f.of 11)
  | .error e => return e

def atomics : List Amo :=
  .dmb :: [Kraken.AArch64.MemWidth.W8, .W16, .W32, .W64].flatMap fun w =>
    [.cas w .X0 (.reg .X1) .X2, .cas w .X0 (.reg .X0) .X2, .cas w .X0 .XZR .X2] ++
    [AmoOp.add, .clr, .set, .eor, .swp].flatMap fun op =>
      [.ld op w (.reg .X1) .X0 .X2, .ld op w (.reg .X1) .X1 .X2, .ld op w (.reg .X1) .X2 .X2, .ld op w .XZR .X0 .X2]

def armAtomic (is : Array Amo) (l : String) : String :=
  match l.splitOn "|" with
  | [i, m, x0, x1, fl] =>
    let n := hex fl
    let r := ((({} : Kraken.AArch64.Reg64s).setXReg .X0 (.ofNat 64 (hex x0))).setXReg .X1 (.ofNat 64 (hex x1))).setXReg .X2 cell
    let t : Kraken.AArch64.MachineData := { regs := r, dmem := memory m
                                            status := ⟨n / 8 % 2 == 1, n / 4 % 2 == 1, n / 2 % 2 == 1, n % 2 == 1⟩ }
    match ((is.getD i.toNat! .dmb).interp t fun t => .done ⟨t, 0⟩).run 0 with
    | .ok ⟨t, _⟩ =>
      let x (r : Kraken.AArch64.XReg) := show_ (t.regs.getXReg r).toBitVec.toNat
      let f := t.status
      s!"{showMemory t.dmem} {x .X0} {x .X1} {x .X2} {show_ (bit f.n 3 + bit f.z 2 + bit f.c 1 + bit f.v 0)}"
    | .error e => e
  | _ => "?"

def main (args : List String) : IO UInt32 := do
  match args with
  | ["arm-atomic-list"] => for i in atomics do IO.println (showAmo i)
  | ["arm-list"] => for i in instructions do IO.println (showV i)
  | [k] =>
    let is := instructions.toArray
    let out ← IO.getStdout
    let mut last := ("", XAtomic.mfence)   -- the parser takes long to start: once for each instruction
    for l in (← (← IO.getStdin).readToEnd).splitOn "\n" do
      if l.isEmpty then continue
      if k == "x86-atomic" then
        let i := (l.splitOn "|").headD ""
        if i != last.1 then last := (i, ← readAtomic i)
        out.putStrLn (← x86Atomic last.2 l)
      else out.putStrLn (if k == "x86" then x86 l else if k == "arm" then arm is l else armAtomic atomics.toArray l)
  | _ => return 2
  return 0
