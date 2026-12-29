import X86Arm.Moves

/-!
# `movs` and `stos`: one round

With `rep`, `X86Arm/Loop.lean` repeats it.
-/

namespace X86Arm

open Kraken (Program Layout WellFormedLayout Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined)

attribute [local instance] addr64

/-! ## One round -/

/-- What `movs` does where the direction flag is clear. -/
def movsStep (w : Width) (s : XData) (next : XData → Effects) : Effects :=
  s.load (s.regs.get64 .rsi) w fun v s => s.store (s.regs.get64 .rdi) v fun s =>
    let regs := s.regs.set64 .rsi (s.regs.get64 .rsi + BitVec.ofNat 64 w.bytes)
    next { s with regs := regs.set64 .rdi (regs.get64 .rdi + BitVec.ofNat 64 w.bytes) }

def stosStep (w : Width) (s : XData) (next : XData → Effects) : Effects :=
  s.store (s.regs.get64 .rdi) (s.regs.get (.low .rax w)) fun s =>
    next { s with regs := s.regs.set64 .rdi (s.regs.get64 .rdi + BitVec.ofNat 64 w.bytes) }

theorem get_w64 (rs : Kraken.X64.Reg64s) (r : Reg64) : rs.get (.low r .W64) = rs.get64 r :=
  (get_low rs r .W64).trans (BitVec.setWidth_eq _)

theorem stringPtr_eq (s : XData) (r : Reg64) : s.stringPtr r = s.regs.get64 r := by
  show (s.regs.get (.low r .W64)).setWidth 64 = _
  rw [get_w64]; exact BitVec.setWidth_eq _

theorem stepString_eq (s : XData) (r : Reg64) (n : Int) :
    s.stepString r n = { s with regs := s.regs.set64 r (s.regs.get64 r + BitVec.ofInt 64 n) } := by
  show { s with regs := s.regs.set64 r (s.regs.get (.low r .W64) + BitVec.ofInt 64 n) } = _
  rw [get_w64]

theorem movs_eq [Labels] {w : Width} {rep : Bool} {s : XData} (hd : s.df = false) (p : Std.Rco Int64) (next jmp) :
    Operation.interp (.movs rep : XOp w) p s next jmp =
      if rep then Kraken.X64.MachineData.repeatString (movsStep w) (s.regs.get64 .rcx).toNat s next
      else movsStep w s next := by
  have e : (fun (s : XData) next => s.load (s.stringPtr .rsi) w fun v s => s.store (s.stringPtr .rdi) v fun s =>
      next ((s.stepString .rsi (w.bytes : Int)).stepString .rdi (w.bytes : Int))) = movsStep w := by
    funext s next
    simp only [stringPtr_eq, stepString_eq, BitVec.ofInt_natCast]; rfl
  simp only [Operation.interp, hd, Bool.false_eq_true, if_false]
  rw [e]
  split
  · unfold Kraken.X64.MachineData.repString
    rw [if_neg (by simp only [Bool.and_eq_true, not_and]; intro _ h; cases h)]
    exact congrArg (fun n : BitVec 64 => Kraken.X64.MachineData.repeatString _ n.toNat s next) (get_w64 ..)
  · exact congrFun (congrFun e s) next

theorem stos_eq [Labels] {w : Width} {rep : Bool} {s : XData} (hd : s.df = false) (p : Std.Rco Int64) (next jmp) :
    Operation.interp (.stos rep : XOp w) p s next jmp =
      if rep then Kraken.X64.MachineData.repeatString (stosStep w) (s.regs.get64 .rcx).toNat s next
      else stosStep w s next := by
  have e : (fun (s : XData) next => s.store (s.stringPtr .rdi) (s.regs.get (.low .rax w)) fun s =>
      next (s.stepString .rdi (w.bytes : Int))) = stosStep w := by
    funext s next
    simp only [stringPtr_eq, stepString_eq, BitVec.ofInt_natCast]; rfl
  simp only [Operation.interp, hd, Bool.false_eq_true, if_false]
  rw [e]
  split
  · unfold Kraken.X64.MachineData.repString
    rw [if_neg (by simp only [Bool.and_eq_true, not_and]; intro _ h; cases h)]
    exact congrArg (fun n : BitVec 64 => Kraken.X64.MachineData.repeatString _ n.toNat s next) (get_w64 ..)
  · exact congrFun (congrFun e s) next

/-- The code `c` does what `step` does, and neither changes the count. -/
def Round (A : String → Int64) (step : XData → (XData → Effects) → Effects) (c : List M) : Prop :=
  ∀ {Rd Wr : Nat → Prop} {f : Live} {s : XData} {a : AState}, Rel f s a →
    ∀ {Ex : Std.Rco Int64 → Prop} {post : Kraken.X64.MachineState → Prop} {next : XData → Effects},
      AllP Rd Wr Ex post (step s next) → ∃ s' a', Steps A Rd Wr c a a' ∧ Rel f s' a' ∧
        s'.regs.get64 .rcx = s.regs.get64 .rcx ∧
        ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop) (post : Kraken.X64.MachineState → Prop) (next : XData → Effects),
          AllP Rd Wr Ex post (step s next) → AllP Rd Wr Ex post (next s')

theorem bytes12 (w : Width) : shImm (BitVec.ofNat 12 w.bytes) false = BitVec.ofNat 64 w.bytes := by
  cases w <;> decide

theorem off0 (w : MemWidth) (x : BitVec 64) : x + Off.val w (.scaled 0) = x := by
  simp [Off.val]

theorem store_low {w : Width} (m : DataMem) (ad x : BitVec 64) :
    Mem.storeInt m ad (memW w).bytes (x.setWidth (memW w).bits).toInt = Mem.storeInt m ad w.bytes (x.setWidth w.bits).toInt := by
  cases w <;> rfl

theorem movs_round {A : String → Int64} (w : Width) : Round A (movsStep w) (movsCode w) := by
  intro Rd Wr f s a hr Ex post next h
  simp only [movsStep, allP_load, allP_store] at h
  obtain ⟨⟨q1, q2⟩, ⟨q3, q4⟩, _⟩ := h
  obtain ⟨v, hv⟩ := Option.isSome_iff_exists.mp q2
  let rs := s.regs.set64 .rsi (s.regs.get64 .rsi + BitVec.ofNat 64 w.bytes)
  let mem := Mem.storeInt s.dmem (s.regs.get64 .rdi) w.bytes (memVal s.dmem (s.regs.get64 .rsi) w).toInt
  let a1 := a.set TD ((BitVec.ofInt (memW w).bits v).setWidth 64)
  have r1 (q : Reg64) : a1.reg (gpr q) = s.regs.get64 q := by
    rw [set_other _ _ (gpr_ne q (by simp))]; exact hr.reg q
  let a2 : AState := { a1 with mem := mem }
  have r2 (q : Reg64) : a2.reg (gpr q) = s.regs.get64 q := r1 q
  refine ⟨{ s with regs := rs.set64 .rdi (rs.get64 .rdi + BitVec.ofNat 64 w.bytes), dmem := mem },
    (a2.set (gpr .rsi) (s.regs.get64 .rsi + BitVec.ofNat 64 w.bytes)).set (gpr .rdi)
      (s.regs.get64 .rdi + BitVec.ofNat 64 w.bytes), ⟨a1, ⟨?_, v, ?_, rfl⟩, a2, ⟨?_, ?_, ?_⟩,
      _, rfl, _, rfl, ?_⟩, ⟨fun q => ?_, rfl, hr.fl, hr.df⟩, rfl, ?_⟩
  · rw [off0, hr.reg, memW_bytes]; exact q1
  · rw [off0, hr.reg, memW_bytes, hr.mem]; exact hv
  · rw [off0, r1, memW_bytes]; exact q3
  · rw [off0, r1, memW_bytes]; show (Mem.loadInt a.mem _ _).isSome; rw [hr.mem]; exact q4
  · rw [off0, r1]
    refine congrArg (fun m => AState.mk _ _ m) ?_
    rw [get_reg, set_same, store_low]
    show mem = Mem.storeInt a.mem _ _ _
    rw [hr.mem]
    refine congrArg (fun x : w.type => Mem.storeInt s.dmem _ w.bytes x.toInt) ?_
    rw [memVal, hv]
    cases w <;> simp [memW, MemWidth.bits, Width.bits]
  · show _ = ((a2.set (gpr .rsi) (a2.reg (gpr .rsi) + shImm _ false)).set (gpr .rdi)
      ((a2.set (gpr .rsi) (a2.reg (gpr .rsi) + shImm _ false)).reg (gpr .rdi) + shImm _ false))
    rw [bytes12, r2, set_other _ _ (show gpr .rdi ≠ gpr .rsi by decide), r2]
  · show _ = (rs.set64 .rdi _).get64 q
    rw [xget_set, show rs.get64 .rdi = s.regs.get64 .rdi from rfl]
    split
    · subst q; exact set_same ..
    · rename_i h1
      rw [set_other _ _ fun h => h1 (gpr_inj.mp h), xget_set]
      split
      · subst q; exact set_same ..
      · rename_i h2; rw [set_other _ _ fun h => h2 (gpr_inj.mp h)]; exact r2 q
  · intro Rd Wr Ex post next h
    simp only [movsStep, allP_load, allP_store] at h
    exact h.2.2

theorem stos_round {A : String → Int64} (w : Width) : Round A (stosStep w) (stosCode w) := by
  intro Rd Wr f s a hr Ex post next h
  simp only [stosStep, allP_store] at h
  obtain ⟨⟨q3, q4⟩, _⟩ := h
  let mem := Mem.storeInt s.dmem (s.regs.get64 .rdi) w.bytes (s.regs.get (.low .rax w)).toInt
  let a2 : AState := { a with mem := mem }
  have r2 (q : Reg64) : a2.reg (gpr q) = s.regs.get64 q := hr.reg q
  refine ⟨{ s with regs := s.regs.set64 .rdi (s.regs.get64 .rdi + BitVec.ofNat 64 w.bytes), dmem := mem },
    a2.set (gpr .rdi) (s.regs.get64 .rdi + BitVec.ofNat 64 w.bytes), ⟨a2, ⟨?_, ?_, ?_⟩, _, rfl, ?_⟩,
    ⟨fun q => ?_, rfl, hr.fl, hr.df⟩, rfl, ?_⟩
  · rw [off0, hr.reg, memW_bytes]; exact q3
  · rw [off0, hr.reg, memW_bytes, hr.mem]; exact q4
  · rw [off0, hr.reg]
    refine congrArg (fun m => AState.mk _ _ m) ?_
    rw [store_low, get_reg, hr.get, hr.mem]
  · show _ = a2.set (gpr .rdi) (a2.reg (gpr .rdi) + shImm _ false)
    rw [bytes12, r2]
  · show _ = (s.regs.set64 .rdi _).get64 q
    rw [xget_set]
    split
    · subst q; exact set_same ..
    · rename_i h1; rw [set_other _ _ fun h => h1 (gpr_inj.mp h)]; exact r2 q
  · intro Rd Wr Ex post next h
    simp only [stosStep, allP_store] at h
    exact h.2

/-! ## Without `rep` -/

theorem round_sim {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop} {w : Width} {op : XOp w} {step c}
    (hc : Round A step c) {s : XData}
    (e : ∀ [Labels] (p : Std.Rco Int64) (next jmp), Operation.interp op p s next jmp = step s next) {f live : Live}
    (hl : live.sub f = true) {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr op s) :
    Sim A lab Rd Wr live op c s a := by
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  rw [e] at hx
  obtain ⟨s', a', h1, h2, _, h3⟩ := hc hr hx
  refine ⟨s', a', h1, ⟨h2.reg, h2.mem, h2.fl.sub hl, h2.df⟩, fun hL Rd Wr Ex post p nx jmp h => ?_⟩
  rw [e] at h
  exact h3 _ _ _ _ _ h

end X86Arm
