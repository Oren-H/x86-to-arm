import X86Arm.MulDiv

/-!
# One bit: `bsf`, `tzcnt`, `bt`, `bts`, `btr`, `btc`
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## The first bit that is 1 -/

theorem ctz_eq {n : Nat} (x : BitVec n) : x.ctz = x.reverse.clz := BitVec.ctz_eq_reverse_clz

theorem bsf_code (w : Width) (hw : isWide w = true) (r : Reg64) (l : XReg) {a : AState} {v : w.type}
    (hv : (a.reg l).setWidth w.bits = v) :
    ∃ b, Steps A Rd Wr [.alu .orr (rw w) TS .XZR (.reg l), .rbit (rw w) TD (.reg TS), .clz (rw w) TD (.reg TD),
      .subsi (rw w) .XZR TS 0, .csel .W64 (gpr r) (.reg (gpr r)) (.reg TD) .EQ] a b ∧ Keep (gpr r :: scr) a b ∧
      b.reg (gpr r) = (if (v == 0) = true then a.reg (gpr r) else v.ctz.setWidth 64) ∧ b.fl.z = (v == 0) := by
  have n1 := gpr_ne r (x := TS) (by simp)
  have n2 := gpr_ne r (x := TD) (by simp)
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl)))), ?_, ?_⟩
  · exact ((((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
      (Keep.flags ..)).trans (Keep.set _ _ _ (by simp))
  subst hv
  generalize hx : a.reg l = x
  have e6 (b : AState) : (M.csel .W64 (gpr r) (.reg (gpr r)) (.reg TD) .EQ).exec A b =
      b.set (gpr r) (((if b.fl.z then b.reg (gpr r) else b.reg TD).setWidth 64).setWidth 64) := by
    rw [exec_csel, BitVec.setWidth_eq, BitVec.setWidth_eq]; rfl
  cases w
  · cases hw
  · cases hw
  · have e1 : (M.alu .orr .W32 TS .XZR (.reg l)).exec A a = a.set TS ((x.setWidth 32).setWidth 64) := by
      show a.set TS _ = _
      simp [Alu.eval, AState.gw, hx]
    have e2 (b : AState) : (M.rbit .W32 TD (.reg TS)).exec A b = b.set TD (((b.reg TS).setWidth 32).reverse.setWidth 64) := rfl
    have e3 (b : AState) : (M.clz .W32 TD (.reg TD)).exec A b = b.set TD (((b.reg TD).setWidth 32).clz.setWidth 64) := rfl
    have e5 (b : AState) : (M.subsi .W32 .XZR TS 0).exec A b =
        b.flags (subFl ((b.reg TS).setWidth 32) ((0#12).setWidth 32)) :=
      congrArg b.flags (arm_subs ((b.reg TS).setWidth 32) ((0#12).setWidth 32))
    simp only [rw, e1, e2, e3, e5, e6, set_same, set_other _ _ (show TS ≠ TD by decide), flags_reg, flags_fl,
      set_other _ _ n1, set_other _ _ n2, set_fl, set_set]
    have h1 : ((x.setWidth 32).setWidth 64).setWidth 32 = x.setWidth 32 := by simp
    have h2 : ((x.setWidth 32).reverse.setWidth 64).setWidth 32 = (x.setWidth 32).reverse := by simp
    have h3 : x.setWidth 32 - (0#12).setWidth 32 = x.setWidth 32 := by simp
    simp only [h1, h2, h3, subFl, BitVec.setWidth_eq, ctz_eq]
    constructor <;> first | rfl | trivial
  · have e1 : (M.alu .orr .W64 TS .XZR (.reg l)).exec A a = a.set TS ((x.setWidth 64).setWidth 64) := by
      show a.set TS _ = _
      simp [Alu.eval, AState.gw, hx]
    have e2 (b : AState) : (M.rbit .W64 TD (.reg TS)).exec A b = b.set TD (((b.reg TS).setWidth 64).reverse.setWidth 64) := rfl
    have e3 (b : AState) : (M.clz .W64 TD (.reg TD)).exec A b = b.set TD (((b.reg TD).setWidth 64).clz.setWidth 64) := rfl
    have e5 (b : AState) : (M.subsi .W64 .XZR TS 0).exec A b =
        b.flags (subFl ((b.reg TS).setWidth 64) ((0#12).setWidth 64)) :=
      congrArg b.flags (arm_subs ((b.reg TS).setWidth 64) ((0#12).setWidth 64))
    simp only [rw, e1, e2, e3, e5, e6, set_same, set_other _ _ (show TS ≠ TD by decide), flags_reg, flags_fl,
      set_other _ _ n1, set_other _ _ n2, set_fl, set_set]
    have h3 : x - (0#12).setWidth 64 = x := by simp
    simp only [h3, subFl, BitVec.setWidth_eq, ctz_eq, Width.bits]
    constructor <;> first | rfl | trivial

theorem bsf_sim {w : Width} {x : RegOrMem w} {r : Reg64} {f live : Live} {l : Loc} (hc : live.cf = false)
    (ho : live.of = false) (hsf : live.sf = false) (hw : isWide w = true) (h1 : fetch lab TS x = some l) {s : XData}
    {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.bsf (.low r w) x) s) :
    Sim A lab Rd Wr live (.bsf (.low r w) x) (l.code ++ [.alu .orr (rw w) TS .XZR (.reg l.reg),
      .rbit (rw w) TD (.reg TS), .clz (rw w) TD (.reg TD), .subsi (rw w) .XZR TS 0,
      .csel .W64 (gpr r) (.reg (gpr r)) (.reg TD) .EQ]) s a := by
  have hs := fetch_ok h1
  generalize hv : rmVal A s x = v
  have next : XNext A lab (.bsf (.low r w) x) s { (if (v == 0) = true then s else s.setReg (.low r w) v.ctz) with
      status := openSt ⟨false, v == 0, false, false⟩ false false } := by
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_rm hL hs, allP_undef, hv] at h
    exact h.2 (openSt ⟨false, v == 0, false, false⟩ false false)
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  have hr1 := hr.keep (k3.mono (by simp)) k4
  rw [hv] at k2
  obtain ⟨b, i1, i2, i3, i4⟩ := bsf_code (A := A) (Rd := Rd) (Wr := Wr) w hw r l.reg k2
  have hk := (k3.mono (S' := gpr r :: scr) (by simp)).trans i2
  have hf : FRel live (openSt ⟨false, v == 0, false, false⟩ false false) b.fl :=
    ⟨fun h => by simp [hc] at h, fun _ => i4, fun h => by simp [hsf] at h, fun h => by simp [ho] at h⟩
  refine ⟨_, b, k1.append i1, ?_, next⟩
  by_cases h0 : (v == 0) = true
  · rw [if_pos h0] at i3 ⊢
    refine ⟨fun q => ?_, hk.mem.trans hr.mem, hf, hr.df⟩
    by_cases hq : q = r
    · subst q; exact i3.trans (hr1.reg r)
    · refine (hk.reg _ ?_).trans (hr.reg q)
      have := gpr_scr q
      simp only [List.mem_cons, not_or] at this ⊢
      exact ⟨fun h => hq (gpr_inj.mp h), this⟩
  · rw [if_neg h0] at i3 ⊢
    exact rel_reg (A := A) hr hk hw i3 hf

theorem tzcnt_sim {w : Width} {x : RegOrMem w} {r : Reg64} {f live : Live} {l : Loc} (hl : live = .none)
    (hw : isWide w = true) (h1 : fetch lab TS x = some l) {s : XData}
    {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.tzcnt (.low r w) x) s) :
    Sim A lab Rd Wr live (.tzcnt (.low r w) x)
      (l.code ++ [.rbit (rw w) TD (.reg l.reg), .clz (rw w) (gpr r) (.reg TD)]) s a := by
  have hs := fetch_ok h1
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  refine reg_sim hr (r := r) hw (k1.append (steps_exec rfl (steps_one _ rfl)))
    (((k3.mono (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)))
    (v := (rmVal A s x).ctz)
    (st := openSt ⟨false, (rmVal A s x).ctz == 0, false, false⟩ (rmVal A s x == 0) false) ?_
    (live_none hl ..) (fun hL Rd Wr Ex post p nx jmp h => ?_)
  · rw [← k2, ctz_eq]
    refine (set_same ..).trans ?_
    cases w
    · cases hw
    · cases hw
    · show ((((a1.set TD (((a1.reg l.reg).setWidth 32).reverse.setWidth 64)).reg TD).setWidth 32).clz).setWidth 64 =
        ((a1.reg l.reg).setWidth 32).reverse.clz.setWidth 64
      rw [set_same]; simp
    · show ((((a1.set TD (((a1.reg l.reg).setWidth 64).reverse.setWidth 64)).reg TD).setWidth 64).clz).setWidth 64 =
        ((a1.reg l.reg).setWidth 64).reverse.clz.setWidth 64
      rw [set_same]; simp
  · simp only [Operation.interp, allP_rm hL hs, allP_undef] at h
    exact h.2 (openSt ⟨false, false, false, false⟩ false false)

/-! ## One bit by its number -/

theorem top_bit {n : Nat} (hn : 0 < n) (x : BitVec n) (k : Nat) :
    (x >>> k <<< (n - 1) == 0#n) = !x.getLsbD k := by
  rw [Bool.eq_iff_iff]
  simp only [beq_iff_eq, Bool.not_eq_true']
  constructor
  · intro h
    have := congrArg (·.getLsbD (n - 1)) h
    simpa [show n - 1 < n by omega] using this
  · intro h
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    by_cases hj : i = n - 1
    · subst hj; simp [hn, h]
    · have : i < n - 1 := by omega
      simp [this]

/-- The flags after `bt` and its kin: `cf` is the bit, `zf` stays. -/
def bitSt (s : XData) (cf : Bool) : Kraken.X64.StatusFlags :=
  { cf := cf, pf := false, af := false, zf := s.status.zf, sf := false, of := false }

theorem bitTest_steps (w : Width) (hw : isWide w = true) {n i : XRegOrXzr} {a : AState} {v k : w.type}
    (hv : (a.get n).setWidth w.bits = v) (hk : (a.get i).setWidth w.bits = k) :
    ∃ b, Steps A Rd Wr (bitTest w n i) a b ∧ Keep [T1] a b ∧ b.fl.c = !v.getLsbD (k.toNat % w.bits) := by
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)),
    ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.flags ..), ?_⟩
  subst hv hk
  have key {n : Nat} (hn : 0 < n) (x : BitVec n) (k : Nat) :
      (!(0#n).ult (x >>> k <<< (n - 1))) = !x.getLsbD k := by
    rw [← top_bit hn x k, Bool.eq_iff_iff]
    simp only [BitVec.ult, Bool.not_eq_true', decide_eq_false_iff_not, beq_iff_eq, BitVec.toNat_ofNat, Nat.zero_mod]
    rw [← BitVec.toNat_inj]; simp only [BitVec.toNat_ofNat, Nat.zero_mod]; omega
  show (Kraken.AArch64.StatusFlags.subs _ _ _).c = _
  rw [arm_subs]
  cases w
  · cases hw
  · cases hw
  · refine Eq.trans ?_ (key (n := 32) (by decide) ((a.get n).setWidth 32) (((a.get i).setWidth 32).toNat % 32))
    simp only [M.exec, AState.gw, get_reg, get_xzr, set_same, rw, Alu.eval, RegWidth.bits]
    simp; rfl
  · refine Eq.trans ?_ (key (n := 64) (by decide) ((a.get n).setWidth 64) (((a.get i).setWidth 64).toNat % 64))
    simp only [M.exec, AState.gw, get_reg, get_xzr, set_same, rw, Alu.eval, RegWidth.bits]
    simp; rfl

theorem bt_sim {w : Width} {r : Reg64} {i : Operand w} {f live : Live} {c1 x1} (hz : live.zf = false)
    (hsf : live.sf = false) (ho : live.of = false) (hw : isWide w = true) (h1 : fetchSrc lab i = some (c1, x1))
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.bt (.reg (.low r w)) i) s) :
    Sim A lab Rd Wr live (.bt (.reg (.low r w)) i) (c1 ++ bitTest w (.reg (gpr r)) x1) s a := by
  have hs := fetchSrc_ok h1
  have next : XNext A lab (.bt (.reg (.low r w)) i) s { s with
      status := bitSt s ((s.regs.get (.low r w)).getLsbD ((opVal A s i).toNat % w.bits)) } := by
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, Kraken.X64.MachineData.bitTest, allP_op hL hs, allP_undef] at h
    exact h.2 (bitSt s false)
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, Kraken.X64.MachineData.bitTest, allP_op hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := fetchSrc_steps (Wr := Wr) h1 hr hx.1
  have hr1 := hr.keep (k3.mono (by simp)) k4
  obtain ⟨b, i1, i2, i3⟩ := bitTest_steps (A := A) (Rd := Rd) (Wr := Wr) w hw (n := .reg (gpr r)) (hr1.get r w) k2
  exact ⟨_, b, k1.append i1, hr.status ((k3.mono (by simp)).trans (i2.mono (by simp)))
    ⟨fun _ => i3, fun h => by simp [hz] at h, fun h => by simp [hsf] at h, fun h => by simp [ho] at h⟩, next⟩

/-- What `bts`, `btr` and `btc` do to a value, with `m` as the bit. -/
def BitOp.val : BitOp → {n : Nat} → BitVec n → BitVec n → BitVec n
  | .set, _, a, m => a ||| m
  | .reset, _, a, m => a &&& ~~~m
  | .flip, _, a, m => a ^^^ m

def BitOp.op (o : BitOp) {w : Width} (d : RegOrMem w) (i : Operand w) : XOp w :=
  match o with | .set => .bts d i | .reset => .btr d i | .flip => .btc d i

theorem clear_bits {n : Nat} (a m : BitVec n) : (a ||| m) ^^^ m = a &&& ~~~m := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [BitVec.getLsbD_xor, BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not, hi, decide_true, Bool.true_and]
  cases a.getLsbD i <;> cases m.getLsbD i <;> rfl

theorem bitWrite_steps (o : BitOp) (w : Width) (hw : isWide w = true) (r : Reg64) {i : XRegOrXzr} (hi : Opnd i)
    {a : AState} {v k : w.type} (hv : (a.reg (gpr r)).setWidth w.bits = v) (hk : (a.get i).setWidth w.bits = k) :
    ∃ b, Steps A Rd Wr (bitWrite o w (gpr r) i) a b ∧ Keep (gpr r :: scr) a b ∧
      b.reg (gpr r) = (o.val v (BitVec.ofNat w.bits 1 <<< (k.toNat % w.bits))).setWidth 64 := by
  have n1 := gpr_ne r (x := T2) (by simp)
  have hi' : ∀ v, (a.set T2 v).get i = a.get i := fun v => get_other a v hi.2
  subst hv hk
  have e1 : (M.movz T2 1 0).exec A a = a.set T2 1 := by rw [exec_movz]; exact congrArg _ (by decide)
  cases w
  · cases hw
  · cases hw
  · let m : BitVec 32 := 1#32 <<< (((a.get i).setWidth 32).toNat % 32)
    have e2 : (M.alu .lslv .W32 T2 (.reg T2) i).exec A (a.set T2 1) = a.set T2 (m.setWidth 64) := by
      show (a.set T2 1).set T2 (((((a.set T2 1).get (.reg T2)).setWidth 32) <<<
        ((((a.set T2 1).get i).setWidth 32).toNat % 32)).setWidth 64) = _
      rw [set_set, hi', get_reg, set_same]; rfl
    cases o
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
      · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [AState.gw, get_reg, set_same, set_other _ _ n1, Alu.eval]
        show ((a.reg (gpr r)).setWidth 32 ||| (m.setWidth 64).setWidth 32).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 32 = m by simp]; rfl
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl))), ?_, ?_⟩
      · exact (((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
          (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [M.exec, AState.gw, get_reg, set_same, set_other _ _ n1, set_other _ _ n1.symm, Alu.eval]
        show ((((a.reg (gpr r)).setWidth 32 ||| (m.setWidth 64).setWidth 32).setWidth 64).setWidth 32 ^^^
          (m.setWidth 64).setWidth 32).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 32 = m by simp, show ∀ y : BitVec 32, (y.setWidth 64).setWidth 32 = y by simp,
          clear_bits]; rfl
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
      · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [AState.gw, get_reg, set_same, set_other _ _ n1, Alu.eval]
        show ((a.reg (gpr r)).setWidth 32 ^^^ (m.setWidth 64).setWidth 32).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 32 = m by simp]; rfl
  · let m : BitVec 64 := 1#64 <<< (((a.get i).setWidth 64).toNat % 64)
    have e2 : (M.alu .lslv .W64 T2 (.reg T2) i).exec A (a.set T2 1) = a.set T2 (m.setWidth 64) := by
      show (a.set T2 1).set T2 (((((a.set T2 1).get (.reg T2)).setWidth 64) <<<
        ((((a.set T2 1).get i).setWidth 64).toNat % 64)).setWidth 64) = _
      rw [set_set, hi', get_reg, set_same]; rfl
    cases o
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
      · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [AState.gw, get_reg, set_same, set_other _ _ n1, Alu.eval]
        show ((a.reg (gpr r)).setWidth 64 ||| (m.setWidth 64).setWidth 64).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 64 = m by simp]; rfl
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl))), ?_, ?_⟩
      · exact (((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))).trans
          (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [M.exec, AState.gw, get_reg, set_same, set_other _ _ n1, set_other _ _ n1.symm, Alu.eval]
        show ((((a.reg (gpr r)).setWidth 64 ||| (m.setWidth 64).setWidth 64).setWidth 64).setWidth 64 ^^^
          (m.setWidth 64).setWidth 64).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 64 = m by simp, show ∀ y : BitVec 64, (y.setWidth 64).setWidth 64 = y by simp,
          clear_bits]; rfl
    · refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_⟩
      · exact ((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
      · simp only [rw, e1, e2]
        refine (set_same ..).trans ?_
        simp only [AState.gw, get_reg, set_same, set_other _ _ n1, Alu.eval]
        show ((a.reg (gpr r)).setWidth 64 ^^^ (m.setWidth 64).setWidth 64).setWidth 64 = _
        rw [show (m.setWidth 64).setWidth 64 = m by simp]; rfl

theorem bitWr_sim (o : BitOp) {w : Width} {r : Reg64} {i : Operand w} {f live : Live} {c}
    (h : trOp.bitWr lab live o r i = some c) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (o.op (.reg (.low r w)) i) s) : Sim A lab Rd Wr live (o.op (.reg (.low r w)) i) c s a := by
  unfold trOp.bitWr at h
  split at h
  · cases h
  rename_i hg
  simp only [Bool.or_eq_true, not_or, Bool.not_eq_true', Bool.not_eq_false, decide_eq_true_eq, ne_eq,
    Decidable.not_not] at hg
  obtain ⟨hl, hw⟩ := hg
  simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
  obtain ⟨⟨c1, x1⟩, h1, rfl⟩ := h
  have hs := fetchSrc_ok h1
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → Effects) (jmp : Int64 → XData → Effects),
      AllP Rd Wr Ex post (Operation.interp (o.op (.reg (.low r w)) i) p s next jmp) → OpRd A Rd s i ∧
        AllP Rd Wr Ex post (next (rmSet A { s with
            status := bitSt s ((s.regs.get (.low r w)).getLsbD ((opVal A s i).toNat % w.bits)) } (.reg (.low r w))
          (o.val (s.regs.get (.low r w)) (BitVec.ofNat w.bits 1 <<< ((opVal A s i).toNat % w.bits))))) := by
    intro L hL Rd Wr Ex post p next jmp h
    cases o <;>
      simp only [BitOp.op, Operation.interp, Kraken.X64.MachineData.bitTest, allP_op hL hs, allP_undef] at h <;>
      exact ⟨h.1, h.2 (bitSt s false)⟩
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨q1, _⟩ := next hL _ _ _ _ _ _ _ hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := fetchSrc_steps (Wr := Wr) h1 hr q1
  have hr1 := hr.keep (k3.mono (by simp)) k4
  obtain ⟨b, i1, i2, i3⟩ := bitWrite_steps (A := A) (Rd := Rd) (Wr := Wr) o w hw r (Opnd.src k5) (hr1.get r w) k2
  exact reg_sim hr (r := r) hw (k1.append i1) ((k3.mono (by simp)).trans i2) i3 (live_none hl ..)
    (fun hL Rd Wr Ex post p nx jmp h => (next hL _ _ _ _ _ _ _ h).2)

end X86Arm
