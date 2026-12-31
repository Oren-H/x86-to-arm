import X86Arm.Quiet

/-!
# The parity flag of an integer result

`trInt_sim`: the translation of an operation on integers is right, now with the parity flag. Where that flag is live after an
operation that sets it, `trPar` puts it into `V`. What Kraken says of the flag is read off the register with the result
(`op_parity`), so the proofs about the operations themselves are used as they are.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects MachineData undefined)

attribute [local instance] addr64

/-- The parity flag of the result `v`. -/
def parity {n : Nat} (v : BitVec n) : Bool := (v.take 8).cpop % 2 == 0

theorem parity_low {w : Width} {v : w.type} {x : BitVec 64} (h : x.setWidth w.bits = v) : parity v = parity x := by
  have : v.take 8 = x.take 8 := by
    subst h
    show (x.setWidth w.bits).extractLsb' 0 8 = x.extractLsb' 0 8
    ext i hi
    have : i < w.bits := by cases w <;> simp [Width.bits] <;> omega
    simp [this]
  unfold parity; rw [this]

section
variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## The code -/

theorem parity_table (b : BitVec 8) :
    (0x9669#64 >>> (((b >>> 4 ^^^ b) &&& 15#8).toNat % 64)).getLsbD 0 = parity b := by
  revert b; decide

theorem parity_bit (x : BitVec 64) :
    (0x9669#64 >>> (((x >>> 4 ^^^ x) <<< 60 >>> 60).toNat % 64)).getLsbD 0 = parity x := by
  have h : (x >>> 4 ^^^ x) <<< 60 >>> 60 = ((x.setWidth 8 >>> 4 ^^^ x.setWidth 8) &&& 15#8).setWidth 64 := by each_bit
  rw [h, BitVec.toNat_setWidth_of_le (by decide), parity_table]
  exact parity_low (w := .W8) rfl

/-- `0 - x` overflows just for the smallest number. -/
theorem sub_top (x : BitVec 64) : (0#64).ssubOverflow (x <<< 63) = x.getLsbD 0 := by
  have h : x <<< 63 = if x.getLsbD 0 then 1#64 <<< 63 else 0#64 := by
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    by_cases hj : i = 63
    · subst hj; cases h0 : x.getLsbD 0 <;> simpa using h0
    · have : i < 63 := by omega
      rw [BitVec.getLsbD_shiftLeft]
      cases x.getLsbD 0 <;> simp only [if_true, if_false, Bool.false_eq_true, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_zero, this,
        decide_true, Bool.not_true, Bool.and_false, Bool.false_and]
  rw [h]
  cases x.getLsbD 0 <;> decide

theorem parityCode_steps {r : XReg} (h1 : r ≠ T1) (a : AState) :
    ∃ b, Steps A Rd Wr (parityCode r) a b ∧ Keep [T1, T2] a b ∧ b.fl.v = parity (a.reg r) := by
  have t : T1 ≠ T2 := by decide
  refine ⟨_, steps_execs a rfl, ⟨fun q hq => ?_, rfl⟩, ?_⟩
  · simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hq
    simp only [execs, parityCode, List.foldl_cons, List.foldl_nil, M.exec]
    simp [AState.set, hq.1, hq.2]
  · rw [← parity_bit, ← sub_top]
    show (Kraken.AArch64.StatusFlags.subs _ _ _).v = _
    rw [arm_subs]
    simp only [M.exec, AState.gw, get_reg, get_xzr, set_same, set_other _ _ h1, set_other _ _ t, Alu.eval, RegWidth.bits,
      BitVec.setWidth_eq]
    rfl

/-! ## What x86-64 does -/

/-- `next`, but only from states where the parity flag is that of the register `r`. -/
def parity_ {w : Width} (r : Reg w) (next : XData → Effects) (s : XData) : Effects :=
  if s.status.pf = parity (s.regs.get r) then next s else .unimplemented ""

theorem allP_parity {Ex : Std.Rco Int64 → Prop} {post : Kraken.X64.MachineState → Prop} {w : Width} {r : Reg w} {next s}
    (h : AllP Rd Wr Ex post (parity_ r next s)) : s.status.pf = parity (s.regs.get r) := by
  unfold parity_ at h
  split at h
  · assumption
  · cases h

theorem get_set (rs : Kraken.X64.Reg64s) {w : Width} (r : Reg w) (v : w.type) : (rs.set r v).get r = v := by
  cases r with
  | low r w =>
    rw [get_low]
    cases w
    · refine (congrArg _ ((xget_set ..).trans (if_pos rfl))).trans ?_
      rw [replaceLow8]; bits
    · refine (congrArg _ ((xget_set ..).trans (if_pos rfl))).trans ?_
      rw [replaceLow16]; bits
    · refine (congrArg _ ((xget_set ..).trans (if_pos rfl))).trans ?_
      bits
    · refine (congrArg _ ((xget_set ..).trans (if_pos rfl))).trans ?_
      bits
  | _ =>
    refine (get_high _ (fun q => by cases q <;> decide) _ rfl).symm.trans ?_
    simp only [Kraken.X64.Reg64s.set, Reg.base, xget_set, if_true, get_low]
    have h (x : BitVec 64) : ((x.replaceLow (BitVec.append v (x.setWidth 8))) >>> 8).setWidth 8 = v := by
      rw [replaceHigh]; bits
    exact h _

theorem set_parity [Labels] {Ex : Std.Rco Int64 → Prop} {post : Kraken.X64.MachineState → Prop} {w : Width} {r : Reg w}
    {next} {s : XData} {v : w.type} {p} (hs : s.status.pf = parity v)
    (h : AllP Rd Wr Ex post (s.set (.reg r) v p next)) : AllP Rd Wr Ex post (s.set (.reg r) v p (parity_ r next)) := by
  show AllP _ _ _ _ (parity_ r next (s.setReg r v))
  unfold parity_
  rw [if_pos]
  · exact h
  · exact hs.trans (congrArg parity (get_set ..).symm)

theorem shiftCount_eq [Labels] {v : Int64} {s : XData} {p : Std.Rco Int64} {w : Width} :
    Kraken.X64.ShiftCountExpr.interpMasked (.imm8 (.int64 v)) s p w = shiftCount w v := by
  cases w <;> rfl

/-- **After an operation of `parityReg` the parity flag is that of the register.** -/
theorem op_parity [Labels] {Ex : Std.Rco Int64 → Prop} {post : Kraken.X64.MachineState → Prop} {w : Width} {op : XOp w}
    {r : Reg w} (hr : parityReg op = some r) {s : XData} {p next jmp} (h : AllP Rd Wr Ex post (op.interp p s next jmp)) :
    AllP Rd Wr Ex post (op.interp p s (parity_ r next) jmp) := by
  revert h
  unfold parityReg at hr
  split at hr
  case h_14 => cases hr
  case h_11 | h_12 | h_13 =>
    split at hr
    · cases hr
    rename_i hn
    cases hr
    simp only [Operation.interp, shiftCount_eq]
    refine rm_mono fun _ => ite_mono (fun h0 => ?_) fun _ => ?_
    · exact absurd (by simpa using h0) hn
    · refine undef_mono fun _ => ?_
      repeat (first | (refine undef_mono fun _ => ?_) | exact set_parity rfl | split)
  all_goals
    cases hr
    simp only [Operation.interp]
    first
    | exact rm_mono fun _ => set_parity rfl
    | exact operand_mono fun _ => rm_mono fun _ => set_parity rfl
    | exact rm_mono fun _ => operand_mono fun _ => undef_mono fun _ => set_parity rfl

/-! ## The simulation -/

/-- Where only the parity flag is live, the others may be anything. -/
theorem Rel.parity {s : XData} {a b : AState} (h : Rel .none s a) (hk : Keep scr a b) : Rel { pf := true } s b :=
  ⟨fun r => (hk.reg _ (gpr_scr r)).trans (h.reg r), hk.mem.trans h.mem, ⟨nofun, nofun, nofun, nofun⟩, h.df⟩

/-- `cmp` and `test`: the result `v` in scratch, and its parity. -/
theorem parityCmp_steps (o : Bin) {w : Width} {d : RegOrMem w} {x : Operand w} {c : List M}
    (h : parityCmp lab o d x = some c) {f : Live} {s : XData} {a : AState} (hr : Rel f s a)
    (hx : OpRd A Rd s x) (hd : RmRd A Rd s d) (st : Kraken.X64.StatusFlags) :
    ∃ b, Steps A Rd Wr c a b ∧ Rel { pf := true } { s with status := st } b ∧
      b.fl.v = parity (o.val (rmVal A s d) (opVal A s x)) := by
  simp only [parityCmp, Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
  obtain ⟨l, h1, ⟨c1, x1⟩, h2, k, h3, rfl⟩ := h
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := fetchSrc_steps (Wr := Wr) h2 hr hx
  have hr1 := hr.keep (k3.mono (by simp)) k4
  obtain ⟨a2, j1, j2, j3, j4, j5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr1 hd (by simp)
  have hr2 := hr1.keep (j3.mono (by simp)) j4
  obtain ⟨a3, i1, i2, i3, _⟩ := binCode_comp (A := A) (Rd := Rd) (Wr := Wr) h3 (by decide) (.dst (fetch_base h1)) (.src k5) j2
    ((congrArg _ (k5.keep j3)).trans k2) false
  obtain ⟨a4, m1, m2, m3⟩ := parityCode_steps (A := A) (Rd := Rd) (Wr := Wr) (r := TD) (by decide) a3
  refine ⟨a4, ((k1.append j1).append i1).append m1, ?_, m3.trans (parity_low i2.low).symm⟩
  have hr3 : Rel .none { s with status := st } a2 := hr2.status (Keep.refl ..) (frel_none ..)
  exact hr3.parity ((i3.mono (by simp)).trans (m2.mono (by simp)))

/-- The simulation of one instruction, with the parity flag and what stays as it was. -/
def SimP (A : String → Int64) (lab : String → Bool) (Rd Wr : Nat → Prop) (live : Live) {w : Width} (op : XOp w)
    (c : List M) (s : XData) (a : AState) : Prop :=
  ∃ s' a', Steps A Rd Wr c a a' ∧ Rel live s' a' ∧ PfRel live s'.status a'.fl ∧ s'.zmms = s.zmms ∧ XNext A lab op s s'

theorem trPar_sim {w : Width} (op : XOp w) {f live : Live} {c} (h : trPar lab f live op = some c) {s : XData} {a : AState}
    (hr : Rel f s a) (hp : PfRel f s.status a.fl) (hx : XRuns A lab Rd Wr op s) : SimP A lab Rd Wr live op c s a := by
  unfold trPar at h
  split at h
  · cases h
  rename_i hl
  obtain rfl := Decidable.not_not.mp hl
  split at h
  · rename_i d x
    have ⟨hd, hs⟩ : RmOk lab d ∧ OpOk lab x := by
      simp only [parityCmp, Option.bind_eq_bind, Option.bind_eq_some_iff] at h
      obtain ⟨l, h1, _, h2, _⟩ := h
      exact ⟨fetch_ok h1, fetchSrc_ok h2⟩
    obtain ⟨L, hL, Ex, post, p, next, jmp, hx⟩ := hx
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd] at hx
    obtain ⟨b, i1, i2, i3⟩ := parityCmp_steps (Wr := Wr) .sub h hr hx.2.1 hx.1
      (Bin.flags .sub (rmVal A s d) (opVal A s x) (Bin.af .sub (rmVal A s d) (opVal A s x)))
    refine ⟨_, b, i1, i2, fun _ => i3, rfl, ?_⟩
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd] at h
    exact h.2.2
  · rename_i d x
    have ⟨hd, hs⟩ : RmOk lab d ∧ OpOk lab x := by
      simp only [parityCmp, Option.bind_eq_bind, Option.bind_eq_some_iff] at h
      obtain ⟨l, h1, _, h2, _⟩ := h
      exact ⟨fetch_ok h1, fetchSrc_ok h2⟩
    obtain ⟨L, hL, Ex, post, p, next, jmp, hx⟩ := hx
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd] at hx
    obtain ⟨b, i1, i2, i3⟩ := parityCmp_steps (Wr := Wr) .and h hr hx.2.1 hx.1
      (Bin.flags .and (rmVal A s d) (opVal A s x) false)
    refine ⟨_, b, i1, i2, fun _ => i3, rfl, ?_⟩
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd, allP_undef] at h
    exact h.2.2 false
  · simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
    obtain ⟨r, h1, k, h2, l, h3, rfl⟩ := h
    obtain ⟨s', a1, i1, i2, i3⟩ := trOp_sim op h2 hr hp hx
    -- what the x86-64 instruction says of its end
    have ⟨hz, hq⟩ : s'.zmms = s.zmms ∧ s'.status.pf = parity (s'.regs.get r) := by
      obtain ⟨L, hL, Ex, post, p, next, jmp, hx⟩ := hx
      exact ⟨(allP_quiet (i3 hL _ _ _ _ _ _ _ (op_quiet op hx))).1.1, allP_parity (i3 hL _ _ _ _ _ _ _ (op_parity h1 hx))⟩
    obtain ⟨a2, j1, j2, j3, _⟩ := fetch_steps (A := A) (Rd := Rd) (Wr := Wr) h3 (by decide) i2 trivial (by simp)
    have hb := (Opnd.dst (fetch_base h3)).1
    obtain ⟨a3, m1, m2, m3⟩ := parityCode_steps (A := A) (Rd := Rd) (Wr := Wr) (r := l.reg) (fun h => hb (h ▸ rfl)) a2
    exact ⟨s', a3, (i1.append j1).append m1, i2.parity ((j3.mono (by simp)).trans (m2.mono (by simp))),
      fun _ => m3.trans ((parity_low j2).symm.trans hq.symm), hz, i3⟩

/-- **The translation of one operation on integers is right.** -/
theorem trInt_sim {w : Width} (op : XOp w) {f live : Live} {c} (h : trInt lab f live op = some c) {s : XData} {a : AState}
    (hr : Rel f s a) (hp : PfRel f s.status a.fl) (hx : XRuns A lab Rd Wr op s) : SimP A lab Rd Wr live op c s a := by
  unfold trInt at h
  split at h
  · exact trPar_sim op h hr hp hx
  · obtain ⟨c', h1, h⟩ := Option.bind_eq_some_iff.mp h
    split at h
    · rename_i h2
      cases h
      obtain ⟨s', a', i1, i2, i3⟩ := trOp_sim op h1 hr hp hx
      obtain ⟨L, hL, Ex, post, p, next, jmp, hx⟩ := hx
      obtain ⟨z1, z2⟩ := (allP_quiet (i3 hL _ _ _ _ _ _ _ (op_quiet op hx))).1
      refine ⟨s', a', i1, i2, fun hv => ?_, z1, i3⟩
      simp only [pfOk, hv, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h2
      rw [z2 h2.1.2]
      exact (congrArg (·.v) (steps_flags h2.2 i1)).trans (hp h2.1.1)
    · cases h

end
end X86Arm
