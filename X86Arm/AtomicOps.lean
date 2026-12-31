import X86Arm.AtomicSound
import X86Arm.FloatOps
import X86Arm.BitOps

/-!
# One atomic instruction against its translation

`trAtomic_sim`, like `trOp_sim` and `trFp_sim`: from related states, if the instruction runs without a fault, then its
translation does, and the states after them are related. This is the sequential meaning. That the access is atomic is not
in it.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-- On x86-64 the instruction goes on with the state `s'`. -/
def ANext (A : String → Int64) (lab : String → Bool) (i : XAtomic) (s s' : XData) : Prop :=
  ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
    (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
    AllP Rd Wr Ex post (i.interp s p next) → AllP Rd Wr Ex post (next s')

/-- The instruction runs from `s` without a fault. -/
def ARuns (A : String → Int64) (lab : String → Bool) (Rd Wr : Nat → Prop) (i : XAtomic) (s : XData) : Prop :=
  ∃ (L : Labels) (_ : Agree A lab L) (Ex : Std.Rco Int64 → Prop) (post : Kraken.X64.MachineState → Prop)
    (p : Std.Rco Int64) (next : XData → XEffects), AllP Rd Wr Ex post (i.interp s p next)

def ASim (A : String → Int64) (lab : String → Bool) (Rd Wr : Nat → Prop) (live : Live) (i : XAtomic) (c : List I)
    (s : XData) (b : VState) : Prop :=
  ∃ s' b', ISteps A Rd Wr c b b' ∧ RelF live s' b' ∧ ANext A lab i s s'

/-! ## The access -/

/-- A locked access of the width `w` at `ad` is allowed. -/
def LockAt (Rd Wr : Nat → Prop) (m : DataMem) (ad : BitVec 64) (w : Width) : Prop :=
  ad.toNat % w.bytes = 0 ∧ BytesIn Rd ad (UInt64.ofNat w.bytes) ∧ BytesIn Wr ad (UInt64.ofNat w.bytes) ∧
    (Mem.loadInt m ad w.bytes).isSome

theorem allP_aligned [L : Labels] (hL : Agree A lab L) {a : AddrExpr} (ha : AddrOk lab a) (w : Width) (s : XData)
    (p : Std.Rco Int64) (next : BitVec 64 → XEffects) {Ex post} :
    AllP Rd Wr Ex post (aligned a w s p next) ↔
      (ea A s.regs a).toNat % w.bytes = 0 ∧ AllP Rd Wr Ex post (next (ea A s.regs a)) := by
  unfold aligned
  simp only [ea_eq hL ha]
  by_cases h : (ea A s.regs a).toNat % w.bytes = 0
  · simp [h]
  · simp [h, AllP]

theorem allP_rmw (s : XData) (ad : BitVec 64) (w : Width) (op : w.type → Option w.type)
    (ret : w.type → XData → XEffects) {Ex post} :
    AllP Rd Wr Ex post (s.rmw ad w op ret) ↔
      (BytesIn Rd ad (UInt64.ofNat w.bytes) ∧ BytesIn Wr ad (UInt64.ofNat w.bytes) ∧
        (Mem.loadInt s.dmem ad w.bytes).isSome) ∧
      AllP Rd Wr Ex post (ret (memVal s.dmem ad w) { s with dmem := (match op (memVal s.dmem ad w) with
        | some v => Mem.storeInt s.dmem ad w.bytes v.toInt
        | none => s.dmem) }) := by
  unfold Kraken.X64.MachineData.rmw Kraken.Effects.rmw memVal
  rw [allP_read, allP_write]
  cases h : Mem.loadInt s.dmem ad w.bytes with
  | none => simp [AllP]
  | some i =>
    simp only [Option.isSome_some, Option.getD_some, and_true, and_assoc]
    split <;> rename_i he <;> simp only [he]

/-- The access of `ldaddal` and its kin. -/
theorem ld_step (o : AmoOp) (w : Width) (y : XRegOrXzr) {a : AState} {ad : BitVec 64} (v : VReg → BitVec 128)
    (ha : a.reg TA = ad) (h : LockAt Rd Wr a.mem ad w) :
    (I.a (.ld o (memW w) y TA TA)).Step A Rd Wr ⟨a, v⟩
      ⟨{ a with mem := (Mem.storeInt a.mem ad w.bytes
          (o.eval (memVal a.mem ad w) ((a.get y).setWidth w.bits)).toInt) }.set TA ((memVal a.mem ad w).setWidth 64), v⟩ := by
  subst ha
  obtain ⟨h1, h2, h3, h4⟩ := h
  obtain ⟨i, hi⟩ := Option.isSome_iff_exists.mp h4
  refine ⟨?_, rfl⟩
  unfold memVal
  rw [hi]
  cases w <;> exact ⟨h1, h2, h3, i, hi, rfl⟩

theorem amoSet_cas (w : MemWidth) (b d : XReg) (a : AState) (e v old : BitVec w.bits) :
    amoSet w b d (fun o => if e = o then some v else none) a old =
      { a with mem := if e = old then Mem.storeInt a.mem (a.reg b) w.bytes v.toInt else a.mem }.set d (old.setWidth 64) := by
  unfold amoSet
  by_cases h : e = old <;> simp only [h, if_true, if_false]

theorem cas_step (w : Width) (y : XRegOrXzr) {a : AState} {ad : BitVec 64} (v : VReg → BitVec 128)
    (ha : a.reg TA = ad) (h : LockAt Rd Wr a.mem ad w) :
    (I.a (.cas (memW w) TD y TA)).Step A Rd Wr ⟨a, v⟩
      ⟨{ a with mem := if (a.reg TD).setWidth w.bits = memVal a.mem ad w then
          Mem.storeInt a.mem ad w.bytes ((a.get y).setWidth w.bits).toInt else a.mem }.set TD
            ((memVal a.mem ad w).setWidth 64), v⟩ := by
  subst ha
  obtain ⟨h1, h2, h3, h4⟩ := h
  obtain ⟨i, hi⟩ := Option.isSome_iff_exists.mp h4
  refine ⟨?_, rfl⟩
  unfold memVal
  rw [hi]
  cases w <;> exact ⟨h1, h2, h3, i, hi, (amoSet_cas ..).symm⟩

/-! ## The pieces -/

theorem amoArg_steps (op : Bin) (w : Width) {x : XRegOrXzr} (hx : Opnd x) (a : AState) :
    ∃ a', Steps A Rd Wr (amoArg op w x).1 a a' ∧ Keep [T1] a a' ∧ a'.fl = a.fl ∧ ∀ old : w.type,
      (amoArg op w x).2.1.eval old ((a'.get (amoArg op w x).2.2).setWidth w.bits) =
        op.val old ((a.get x).setWidth w.bits) := by
  cases op
  case add => exact ⟨a, rfl, .refl .., rfl, fun old => BitVec.add_comm ..⟩
  case or => exact ⟨a, rfl, .refl .., rfl, fun old => rfl⟩
  case xor => exact ⟨a, rfl, .refl .., rfl, fun old => rfl⟩
  case sub =>
    refine ⟨_, steps_one _ rfl, Keep.set _ _ _ (by simp), rfl, fun old => ?_⟩
    have := (alu_res (A := A) .sub w T1 (b := .XZR) (x := x) (a := a) (u := 0) (by simp) rfl).low
    show old + (((M.alu .sub (rw w) T1 .XZR x).exec A a).reg T1).setWidth w.bits = _
    rw [show M.alu .sub (rw w) T1 .XZR x = M.alu Bin.sub.alu (rw w) T1 .XZR x from rfl, this]
    simp only [Bin.val]
    generalize (a.get x).setWidth w.bits = v
    show old + (0#_ - v) = old - v
    rw [BitVec.zero_sub, ← BitVec.sub_eq_add_neg]
  case and =>
    refine ⟨_, (loadImm_steps T1 (-1) a).append (steps_one _ rfl),
      (Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp)), rfl, fun old => ?_⟩
    show old &&& ~~~((((M.alu .eor .W64 T1 (.reg T1) x).exec A (a.set T1 (-1))).reg T1).setWidth w.bits) = old &&& _
    congr 1
    simp only [M.exec, set_same, Alu.eval, AState.gw, get_reg, get_other a _ hx.1]
    generalize a.get x = X
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    have : i < 64 := Nat.lt_of_lt_of_le hi (by cases w <;> decide)
    have h1 : (-1#64)[i] = true := by
      have : ∀ i, i < 64 → (-1#64).getLsbD i = true := by decide
      exact (BitVec.getLsbD_eq_getElem _).symm.trans (this i ‹_›)
    show (~~~(((-1#64).setWidth 64 ^^^ X.setWidth 64).setWidth 64).setWidth w.bits).getLsbD i = _
    simp [hi, this]
    exact (congrArg (fun b => (b ^^ X[i])) h1).trans (by simp)

/-- The state of AArch64 after the access: the old value is in `TA`, the registers of the program are as they were. -/
structure After (s : XData) (m : DataMem) {w : Width} (old : w.type) (a : AState) : Prop where
  ta : a.reg TA = old.setWidth 64
  reg : ∀ r, a.reg (gpr r) = s.regs.get64 r
  mem : a.mem = m

theorem After.keep {s : XData} {m} {w : Width} {old : w.type} {a b : AState} (h : After s m old a)
    (hk : Keep [TS, TD, T1, T2] a b) : After s m old b :=
  ⟨(hk.reg _ (by simp)).trans h.ta, fun r => (hk.reg _ (fun h => gpr_scr r (List.mem_cons_of_mem _ h))).trans (h.reg r),
    hk.mem.trans h.mem⟩

theorem After.low {s : XData} {m} {w : Width} {old : w.type} {a : AState} (h : After s m old a) :
    (a.get (.reg TA)).setWidth w.bits = old := by rw [get_reg, h.ta]; cases w <;> simp

theorem After.rel {s : XData} {m} {w : Width} {old : w.type} {a : AState} (h : After s m old a) {live st}
    (hf : FRel live st a.fl) (hd : s.df = false) : Rel live { s with dmem := m, status := st } a :=
  ⟨h.reg, h.mem, hf, hd⟩

/-- `lockBin` after the code that brings its operand. -/
theorem lockBin_steps {op : Bin} {w : Width} {a : AddrExpr} {c : List M} {x : XRegOrXzr} {c' : List I}
    (h : lockBin lab op w a c x = some c') (hx : SrcReg x) {f} {s : XData} {b : VState} (hr : Rel f s b.a) {a1 : AState}
    (h1 : Steps A Rd Wr c b.a a1) (h2 : Keep [TS, TA, T2] b.a a1) (h3 : a1.fl = b.a.fl) {v : w.type}
    (hv : (a1.get x).setWidth w.bits = v) (hl : LockAt Rd Wr s.dmem (ea A s.regs a) w) :
    let old := memVal s.dmem (ea A s.regs a) w
    ∃ a2, ISteps A Rd Wr c' b ⟨a2, b.v⟩ ∧ a2.fl = b.a.fl ∧ (a2.get x).setWidth w.bits = v ∧
      After s (Mem.storeInt s.dmem (ea A s.regs a) w.bytes (op.val old v).toInt) old a2 := by
  simp only [lockBin, Option.map_eq_some_iff] at h
  obtain ⟨e, he, rfl⟩ := h
  have hr1 := hr.keep (h2.mono (by simp)) h3
  obtain ⟨a2, k1, k2, k3, k4⟩ := addrReg_steps (A := A) (Rd := Rd) (Wr := Wr) he (by decide) hr1.reg
  obtain ⟨a3, j1, j2, j3, j4⟩ := amoArg_steps (A := A) (Rd := Rd) (Wr := Wr) op w (Opnd.src hx) a2
  have hm : a3.mem = s.dmem := j2.mem.trans (k3.mem.trans hr1.mem)
  have hx2 : a2.get x = a1.get x := hx.keep (k3.mono (by simp))
  have hx3 : a3.get x = a2.get x := j2.get (by simp; exact (Opnd.src hx).1)
  have hxa : x ≠ .reg TA := by
    rcases hx with rfl | ⟨r, rfl, hb⟩
    · simp
    · simpa using base_ne hb (x := TA) (by simp) (by decide)
  have st := ld_step (A := A) (Rd := Rd) (Wr := Wr) (amoArg op w x).2.1 w (amoArg op w x).2.2 (a := a3)
    (ad := ea A s.regs a) b.v ((j2.reg _ (by simp)).trans k2) (hm ▸ hl)
  rw [j4, hx2, hv, hm] at st
  refine ⟨_, (steps_lift ((h1.append k1).append j1) b.v).append ⟨_, st, rfl⟩, ?_, ?_, ?_, fun r => ?_, rfl⟩
  · exact j3.trans (k4.trans h3)
  · rw [get_other _ _ hxa]
    show (a3.get x).setWidth _ = v
    rw [hx3, hx2, hv]
  · exact set_same ..
  · refine (set_other _ _ (gpr_ne r (by simp))).trans ?_
    refine (j2.reg _ (by simpa using gpr_ne r (by simp))).trans ?_
    refine (k3.reg _ ?_).trans (hr1.reg r)
    simpa using ⟨gpr_ne r (x := TA) (by simp), gpr_ne r (x := T2) (by simp)⟩

theorem lockFlags_steps {op : Bin} {w : Width} {live : Live} {x : XRegOrXzr} {c : List I}
    (h : lockFlags op w live x = some c) (hx : SrcReg x) {s : XData} {m} {old v : w.type} {a : AState}
    (ha : After s m old a) (hv : (a.get x).setWidth w.bits = v) (af : Bool) (vv : VReg → BitVec 128) :
    ∃ a', ISteps A Rd Wr c ⟨a, vv⟩ ⟨a', vv⟩ ∧ After s m old a' ∧ FRel live (op.flags old v af) a'.fl := by
  unfold lockFlags at h
  split at h
  · rename_i hl
    cases h
    exact ⟨a, rfl, ha, live_none hl ..⟩
  · obtain ⟨k, hk, rfl⟩ := Option.map_eq_some_iff.mp h
    obtain ⟨a', h1, _, h3, h4⟩ := binCode_comp (A := A) (Rd := Rd) (Wr := Wr) hk (by decide) ⟨by simp, by simp⟩
      (Opnd.src hx) ha.low hv af
    exact ⟨a', steps_lift h1 vv, ha.keep (h3.mono (by simp)), h4⟩

theorem fromTA_steps {w : Width} {r : Reg w} {c : List I} (h : fromTA r = some c) {s : XData} {m} {old : w.type}
    {a : AState} (ha : After s m old a) {live st} (hf : FRel live st a.fl) (hd : s.df = false) (vv : VReg → BitVec 128) :
    ∃ a', ISteps A Rd Wr c ⟨a, vv⟩ ⟨a', vv⟩ ∧ Rel live (({ s with dmem := m, status := st } : XData).setReg r old) a' := by
  obtain ⟨e, he, rfl⟩ := Option.map_eq_some_iff.mp h
  have hr := ha.rel hf hd
  have hk : Keep (resReg (.reg r) :: scr) a ((M.alu .orr (rw w) (resReg (.reg r)) .XZR (.reg TA)).exec A a) :=
    Keep.set _ _ _ (by simp)
  obtain ⟨a', i1, i2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live) he (mid_of hr hk)
    (fun _ h => by cases h) trivial (orr_res w _ ha.low) hf
  exact ⟨a', steps_lift (steps_exec rfl i1) vv, i2⟩

/-- A register of the program as the source. -/
theorem regSrc_steps {w : Width} {r : Reg w} {c x} (h : fetchSrc lab (.regOrMem (.reg r)) = some (c, x)) {f} {s : XData}
    {a : AState} (hr : Rel f s a) :
    ∃ a', Steps A Rd Wr c a a' ∧ (a'.get x).setWidth w.bits = s.regs.get r ∧ Keep [TS, TA, T2] a a' ∧
      a'.fl = a.fl ∧ SrcReg x := fetchSrc_steps (Wr := Wr) h hr trivial

/-- The result, where the parity flag is not live. -/
theorem relF {live f : Live} (hp : live.pf = false) {s s' : XData} {b : VState} (hr : RelF f s b) {a : AState}
    (h : Rel live s' a) (hz : ∀ i, xmm s' i = xmm s i) : RelF live s' ⟨a, b.v⟩ :=
  ⟨h, fun i => (hr.vec i).trans (hz i).symm, fun h => by simp [hp] at h⟩

/-! ## The operations of Kraken with a `lock` -/

/-- `lockAddr` finds the operand, and the operation runs on it. -/
theorem allP_locked [L : Labels] (hL : Agree A lab L) {w : Width} {op : Operation w} {a : AddrExpr} (ho : lockAddr op = some a)
    (ha : AddrOk lab a) {s : XData} {p : Std.Rco Int64} {next : XData → XEffects} {Ex post} :
    AllP Rd Wr Ex post ((XAtomic.locked op).interp s p next) ↔ (ea A s.regs a).toNat % w.bytes = 0 ∧
      AllP Rd Wr Ex post (op.interp p s next fun _ _ => .unimplemented "a jump with a lock prefix") := by
  simp only [XAtomic.interp, ho]
  exact allP_aligned hL ha w s p _

theorem lockBin_ok {op : Bin} {w : Width} {a : AddrExpr} {c x c'} (h : lockBin lab op w a c x = some c') : AddrOk lab a := by
  obtain ⟨e, he, _⟩ := Option.map_eq_some_iff.mp h
  exact addrReg_ok he

/-- An operation with two operands, and `inc` and `dec` as such ones. -/
theorem bin_steps {op : Bin} {w : Width} {a : AddrExpr} {o : Operand w} {live : Live} {c : List I}
    (h : trAtomic.bin lab live op w a o = some c) : AddrOk lab a ∧ OpOk lab o ∧
      ∀ {f} {s : XData} {b : VState}, RelF f s b → OpRd A Rd s o → LockAt Rd Wr s.dmem (ea A s.regs a) w →
        ∀ af, ∃ a', ISteps A Rd Wr c b ⟨a', b.v⟩ ∧ Rel live { s with
          status := op.flags (memVal s.dmem (ea A s.regs a) w) (opVal A s o) af
          dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes
            (op.val (memVal s.dmem (ea A s.regs a) w) (opVal A s o)).toInt } a' := by
  unfold trAtomic.bin at h
  split at h
  · cases h
  simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
  obtain ⟨⟨c1, x⟩, h1, c2, h2, c3, h3, rfl⟩ := h
  refine ⟨lockBin_ok h2, fetchSrc_ok h1, fun {f s b} hr ho hl af => ?_⟩
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := fetchSrc_steps (Wr := Wr) h1 hr.rel ho
  obtain ⟨a2, j1, j2, j3, j4⟩ := lockBin_steps h2 k5 hr.rel k1 k3 k4 k2 hl
  obtain ⟨a3, i1, i2, i3⟩ := lockFlags_steps (A := A) (Rd := Rd) (Wr := Wr) h3 k5 j4 j3 af b.v
  exact ⟨a3, j1.append i1, i2.rel i3 hr.rel.df⟩

theorem lockBin_sim (o : Bin) {w : Width} {a : AddrExpr} {x : Operand w} {f live : Live} {c : List I} (hp : live.pf = false)
    (h : trAtomic.bin lab live o w a x = some c) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (o.op (.mem a) x)) s) : ASim A lab Rd Wr live (.locked (o.op (.mem a) x)) c s b := by
  obtain ⟨ha, ho, st⟩ := bin_steps (A := A) (Rd := Rd) (Wr := Wr) h
  have hla : lockAddr (o.op (.mem a) x) = some a := by cases o <;> rfl
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨q0, hx⟩ := (allP_locked hL hla ha).mp hx
  obtain ⟨q1, q2, q3, _⟩ := bin_next o hL (d := .mem a) ha ho hx
  obtain ⟨a', i1, i2⟩ := st hr q1 ⟨q0, q2.1, q3⟩ (o.af (memVal s.dmem (ea A s.regs a) w) (opVal A s x))
  refine ⟨_, _, i1, relF hp hr i2 fun _ => rfl, fun hL Rd Wr Ex post p nx h => ?_⟩
  exact (bin_next o hL (d := .mem a) ha ho ((allP_locked hL hla ha).mp h).2).2.2.2

theorem imm_one (w : Width) (s : XData) : opVal A s (.imm (.int64 1) : Operand w) = 1 := by cases w <;> rfl

theorem signed_one (w : Width) : (1 : BitVec w.bits).signed = 1 := by cases w <;> decide

theorem inc_frel {live : Live} (hl : live.cf = false) {w : Width} (u : BitVec w.bits) (af c : Bool) {y}
    (h : FRel live (Bin.flags .add u 1 af) y) : FRel live (incSt u c) y := by
  obtain ⟨_, h2, h3, h4⟩ := h
  refine ⟨fun h => by simp [hl] at h, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [h2 h]; simp only [Bin.flags, incSt, Kraken.X64.StatusFlags.from_result, BitVec.add_comm]
  · rw [h3 h]; simp only [Bin.flags, incSt, Kraken.X64.StatusFlags.from_result, BitVec.add_comm]
  · rw [h4 h]; simp only [Bin.flags, incSt, Kraken.X64.StatusFlags.from_result, BitVec.add_comm, signed_one, Int.add_comm]

theorem dec_frel {live : Live} (hl : live.cf = false) {w : Width} (u : BitVec w.bits) (af c : Bool) {y}
    (h : FRel live (Bin.flags .sub u 1 af) y) : FRel live (decSt u c) y := by
  obtain ⟨_, h2, h3, h4⟩ := h
  refine ⟨fun h => by simp [hl] at h, fun h => (h2 h).trans rfl, fun h => (h3 h).trans rfl, fun h => ?_⟩
  rw [h4 h]; simp only [Bin.flags, decSt, Kraken.X64.StatusFlags.from_result, signed_one]

theorem lockInc_sim {w : Width} {a : AddrExpr} {f live : Live} {c : List I} (hp : live.pf = false) (hc : live.cf = false)
    (h : trAtomic.bin lab live .add w a (.imm (.int64 1)) = some c) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (.inc (.mem a : RegOrMem w))) s) :
    ASim A lab Rd Wr live (.locked (.inc (.mem a : RegOrMem w))) c s b := by
  obtain ⟨ha, _, st⟩ := bin_steps (A := A) (Rd := Rd) (Wr := Wr) h
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨q0, hx⟩ := (allP_locked hL rfl ha).mp hx
  obtain ⟨q2, q3, _⟩ := inc_un (d := .mem a) ha s hL _ _ _ _ _ _ _ hx
  obtain ⟨a', i1, i2⟩ := st hr trivial ⟨q0, q2.1, q3⟩ false
  rw [imm_one] at i2
  refine ⟨{ s with
      status := incSt (memVal s.dmem (ea A s.regs a) w) s.status.cf
      dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes (memVal s.dmem (ea A s.regs a) w + 1).toInt },
    _, i1, relF hp hr ⟨i2.reg, i2.mem.trans ?_, inc_frel hc _ _ _ i2.fl, i2.df⟩ fun _ => rfl, fun hL Rd Wr Ex post p nx h => ?_⟩
  · simp only [Bin.val, BitVec.add_comm]
  · exact (inc_un (d := .mem a) ha s hL _ _ _ _ _ _ _ ((allP_locked hL rfl ha).mp h).2).2.2

theorem lockDec_sim {w : Width} {a : AddrExpr} {f live : Live} {c : List I} (hp : live.pf = false) (hc : live.cf = false)
    (h : trAtomic.bin lab live .sub w a (.imm (.int64 1)) = some c) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (.dec (.mem a : RegOrMem w))) s) :
    ASim A lab Rd Wr live (.locked (.dec (.mem a : RegOrMem w))) c s b := by
  obtain ⟨ha, _, st⟩ := bin_steps (A := A) (Rd := Rd) (Wr := Wr) h
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨q0, hx⟩ := (allP_locked hL rfl ha).mp hx
  obtain ⟨q2, q3, _⟩ := dec_un (d := .mem a) ha s hL _ _ _ _ _ _ _ hx
  obtain ⟨a', i1, i2⟩ := st hr trivial ⟨q0, q2.1, q3⟩ false
  rw [imm_one] at i2
  refine ⟨{ s with
      status := decSt (memVal s.dmem (ea A s.regs a) w) s.status.cf
      dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes (memVal s.dmem (ea A s.regs a) w - 1).toInt },
    _, i1, relF hp hr ⟨i2.reg, i2.mem, dec_frel hc _ _ _ i2.fl, i2.df⟩ fun _ => rfl, fun hL Rd Wr Ex post p nx h => ?_⟩
  exact (dec_un (d := .mem a) ha s hL _ _ _ _ _ _ _ ((allP_locked hL rfl ha).mp h).2).2.2

theorem lockNot_sim {w : Width} {a : AddrExpr} {f live : Live} {c : List I} (hp : live.pf = false) (hs : live.sub f = true)
    (h : lockBin lab .xor w a (loadImm TS (-1)) (.reg TS) = some c) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (.not (.mem a : RegOrMem w))) s) :
    ASim A lab Rd Wr live (.locked (.not (.mem a : RegOrMem w))) c s b := by
  have ha := lockBin_ok h
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
      AllP Rd Wr Ex post ((XAtomic.locked (.not (.mem a : RegOrMem w))).interp s p next) →
      LockAt Rd Wr s.dmem (ea A s.regs a) w ∧ AllP Rd Wr Ex post (next { s with
        dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes (~~~(memVal s.dmem (ea A s.regs a) w)).toInt }) := by
    intro L hL Rd Wr Ex post p nx h
    obtain ⟨q0, h⟩ := (allP_locked hL rfl ha).mp h
    simp only [Operation.interp, allP_rm hL (o := (.mem a : RegOrMem w)) ha, allP_set hL (o := (.mem a : RegOrMem w)) ha] at h
    exact ⟨⟨q0, h.1.1, h.2.1⟩, h.2.2⟩
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨a2, j1, j2, _, j4⟩ := lockBin_steps h (.inr ⟨_, rfl, .inl rfl⟩) hr.rel (loadImm_steps TS (-1) b.a)
    (Keep.set _ _ _ (by simp)) rfl (v := -1) (by rw [get_reg, set_same]; cases w <;> decide) (next hL _ _ _ _ _ _ hx).1
  refine ⟨_, _, j1, relF hp hr (j4.rel (st := s.status) (live := live) (j2 ▸ hr.rel.fl.sub hs) hr.rel.df) fun _ => rfl,
    fun hL Rd Wr Ex post p nx h => ?_⟩
  have e : Bin.val .xor (memVal s.dmem (ea A s.regs a) w) (-1) = ~~~(memVal s.dmem (ea A s.regs a) w) := by
    simp only [Bin.val]
    generalize memVal s.dmem (ea A s.regs a) w = V
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp [BitVec.neg_one_eq_allOnes, hi]
  rw [e]
  exact (next hL _ _ _ _ _ _ h).2

/-! ## `xchg`, `xadd` and `cmpxchg` -/

theorem lockXchg_sim {w : Width} {a : AddrExpr} {r : Reg w} {f live : Live} {c1 x e c3} (hp : live.pf = false)
    (hs : live.sub f = true) (h1 : fetchSrc lab (.regOrMem (.reg r)) = some (c1, x)) (h2 : addrReg lab TA a = some e)
    (h3 : fromTA r = some c3) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (.xchg (.mem a) r)) s) :
    ASim A lab Rd Wr live (.locked (.xchg (.mem a) r)) ((c1 ++ e).map I.m ++ [.a (.ld .swp (memW w) x TA TA)] ++ c3) s b := by
  have ha := addrReg_ok h2
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
      AllP Rd Wr Ex post ((XAtomic.locked (.xchg (.mem a) r)).interp s p next) →
      LockAt Rd Wr s.dmem (ea A s.regs a) w ∧ AllP Rd Wr Ex post (next (({ s with
        dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes (s.regs.get r).toInt, status := s.status } : XData).setReg r
          (memVal s.dmem (ea A s.regs a) w))) := by
    intro L hL Rd Wr Ex post p nx h
    obtain ⟨q0, h⟩ := (allP_locked hL rfl ha).mp h
    simp only [Operation.interp, ea_eq hL ha, allP_rmw] at h
    exact ⟨⟨q0, h.1⟩, h.2⟩
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := regSrc_steps (A := A) (Rd := Rd) (Wr := Wr) h1 hr.rel
  have hr1 := hr.rel.keep (k3.mono (by simp)) k4
  obtain ⟨a2, j1, j2, j3, j4⟩ := addrReg_steps (A := A) (Rd := Rd) (Wr := Wr) h2 (by decide) hr1.reg
  have hm : a2.mem = s.dmem := j3.mem.trans hr1.mem
  have st := ld_step (A := A) (Rd := Rd) (Wr := Wr) .swp w x (a := a2) b.v j2 (hm ▸ (next hL _ _ _ _ _ _ hx).1)
  rw [k5.keep (j3.mono (by simp)), k2, hm] at st
  have af : After s (Mem.storeInt s.dmem (ea A s.regs a) w.bytes (s.regs.get r).toInt) (memVal s.dmem (ea A s.regs a) w)
      ({ a2 with mem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes (s.regs.get r).toInt }.set TA
        ((memVal s.dmem (ea A s.regs a) w).setWidth 64)) := by
    refine ⟨set_same .., fun q => (set_other _ _ (gpr_ne q (by simp))).trans ((j3.reg _ ?_).trans (hr1.reg q)), rfl⟩
    simpa using ⟨gpr_ne q (x := TA) (by simp), gpr_ne q (x := T2) (by simp)⟩
  obtain ⟨a3, i1, i2⟩ := fromTA_steps (A := A) (Rd := Rd) (Wr := Wr) h3 af (live := live) (st := s.status)
    ((j4.trans k4 ▸ hr.rel.fl.sub hs :)) hr.rel.df b.v
  exact ⟨_, _, ((steps_lift (k1.append j1) b.v).append (d := [.a (.ld .swp (memW w) x TA TA)]) ⟨_, st, rfl⟩).append i1, relF hp hr i2 fun _ => rfl,
    fun hL Rd Wr Ex post p nx h => (next hL _ _ _ _ _ _ h).2⟩

theorem xadd_sim {w : Width} {a : AddrExpr} {r : Reg w} {f live : Live} {c1 x c2 c3 c4} (hp : live.pf = false)
    (h1 : fetchSrc lab (.regOrMem (.reg r)) = some (c1, x)) (h2 : lockBin lab .add w a c1 x = some c2)
    (h3 : lockFlags .add w live x = some c3) (h4 : fromTA r = some c4) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.xadd w a r) s) : ASim A lab Rd Wr live (.xadd w a r) (c2 ++ c3 ++ c4) s b := by
  have ha := lockBin_ok h2
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
      AllP Rd Wr Ex post ((XAtomic.xadd w a r).interp s p next) →
      LockAt Rd Wr s.dmem (ea A s.regs a) w ∧ AllP Rd Wr Ex post (next (({ s with
        dmem := Mem.storeInt s.dmem (ea A s.regs a) w.bytes
          (Bin.val .add (memVal s.dmem (ea A s.regs a) w) (s.regs.get r)).toInt
        status := Bin.flags .add (memVal s.dmem (ea A s.regs a) w) (s.regs.get r)
          (Bin.af .add (memVal s.dmem (ea A s.regs a) w) (s.regs.get r)) } : XData).setReg r
          (memVal s.dmem (ea A s.regs a) w))) := by
    intro L hL Rd Wr Ex post p nx h
    simp only [XAtomic.interp, allP_aligned hL ha, allP_rmw] at h
    exact ⟨⟨h.1, h.2.1⟩, h.2.2⟩
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := regSrc_steps (A := A) (Rd := Rd) (Wr := Wr) h1 hr.rel
  obtain ⟨a2, j1, j2, j3, j4⟩ := lockBin_steps h2 k5 hr.rel k1 k3 k4 k2 (next hL _ _ _ _ _ _ hx).1
  obtain ⟨a3, i1, i2, i3⟩ := lockFlags_steps (A := A) (Rd := Rd) (Wr := Wr) h3 k5 j4 j3
    (Bin.af .add (memVal s.dmem (ea A s.regs a) w) (s.regs.get r)) b.v
  obtain ⟨a4, g1, g2⟩ := fromTA_steps (A := A) (Rd := Rd) (Wr := Wr) h4 i2 i3 hr.rel.df b.v
  exact ⟨_, _, (j1.append i1).append g1, relF hp hr g2 fun _ => rfl,
    fun hL Rd Wr Ex post p nx h => (next hL _ _ _ _ _ _ h).2⟩

theorem setLow_same (s : XData) (w : Width) (r q : Reg64) :
    (s.setReg (.low r w) (s.regs.get (.low r w))).regs.get64 q = if isWide w = true ∧ q = r then
      (s.regs.get (.low r w)).setWidth 64 else s.regs.get64 q := by
  cases w
  · refine (xget_set ..).trans ?_
    simp only [isWide, Bool.false_eq_true, false_and, if_false]
    split
    · subst q
      rw [get_low]
      refine (replaceLow8 ..).trans ?_
      generalize s.regs.get64 r = X
      show (X &&& ~~~0xff#64) ||| (X.setWidth 8).setWidth 64 = X
      bits
    · rfl
  · refine (xget_set ..).trans ?_
    simp only [isWide, Bool.false_eq_true, false_and, if_false]
    split
    · subst q
      rw [get_low]
      refine (replaceLow16 ..).trans ?_
      generalize s.regs.get64 r = X
      show (X &&& ~~~0xffff#64) ||| (X.setWidth 16).setWidth 64 = X
      bits
    · rfl
  · refine (xget_set ..).trans ?_
    simp only [isWide, true_and]
  · refine (xget_set ..).trans ?_
    simp only [isWide, true_and]
    split <;> simp

/-- What `cmpxchg` leaves in `rax`. -/
def casSt (s : XData) (w : Width) (old : w.type) : XData :=
  if s.regs.get (.low .rax w) = old then s else s.setReg (.low .rax w) old

theorem casCode_steps (w : Width) {s : XData} {live : Live} {a : AState} {old : w.type} (hr : ∀ q, a.reg (gpr q) = s.regs.get64 q)
    (hm : a.mem = s.dmem) (hd : s.df = false) (ht : a.reg TD = old.setWidth 64)
    (hz : a.fl.z = (s.regs.get (.low .rax w) - old == 0)) (hf : FRel live s.status a.fl) :
    ∃ a', Steps A Rd Wr (casBack w) a a' ∧ Rel live (casSt s w old) a' := by
  have hz : a.fl.z = decide (s.regs.get (.low .rax w) = old) := by
    rw [hz, Bool.eq_iff_iff]
    simp only [beq_iff_eq, decide_eq_true_eq]
    exact BitVec.sub_eq_iff_eq_add.trans (by simp)
  -- 8 and 16 bits: the old value always goes to `rax`, which is no change if it was there
  have narrow (hw : isWide w = false) {e} (he : writeBack (.reg (.low .rax w) : RegOrMem w) none = some e) :
      ∃ a', Steps A Rd Wr e a a' ∧ Rel live (casSt s w old) a' := by
    have h1 : resReg (.reg (.low .rax w) : RegOrMem w) = TD := by simp [resReg, hw]
    obtain ⟨a', i1, i2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live) (s := s) (v := old) he
      ⟨fun q _ => hr q, hm, hd⟩ (fun _ h => by cases h) trivial
      (by rw [h1, Res, if_neg (by simp [hw]), ht]; cases w <;> simp) hf
    refine ⟨a', i1, ?_⟩
    unfold casSt
    split
    · rename_i h
      subst h
      refine ⟨fun q => (i2.reg q).trans ((setLow_same s w .rax q).trans ?_), i2.mem, i2.fl, i2.df⟩
      simp [hw]
    · exact i2
  have wide (hw : isWide w = true) : ∃ a', Steps A Rd Wr [.csel .W64 (gpr .rax) (.reg (gpr .rax)) (.reg TD) .EQ] a a' ∧
      Rel live (casSt s w old) a' := by
    refine ⟨_, steps_one _ rfl, ?_⟩
    have e : (M.csel .W64 (gpr .rax) (.reg (gpr .rax)) (.reg TD) .EQ).exec A a =
        a.set (gpr .rax) (if s.regs.get (.low .rax w) = old then a.reg (gpr .rax) else old.setWidth 64) := by
      show a.set _ ((if a.fl.z = true then a.gw .W64 _ else a.gw .W64 _).setWidth 64) = _
      rw [hz]
      by_cases h : s.regs.get (.low .rax w) = old <;> simp [h, ht, AState.gw]
    rw [e]
    unfold casSt
    split
    · refine ⟨fun q => ?_, hm, hf, hd⟩
      by_cases hq : q = .rax
      · subst q; rw [set_same]; exact hr _
      · rw [set_other _ _ fun h => hq (gpr_inj.mp h)]; exact hr q
    · refine ⟨fun q => ?_, hm, hf, hd⟩
      have : (s.setReg (.low .rax w) old).regs.get64 q = if q = .rax then old.setWidth 64 else s.regs.get64 q := by
        cases w <;> first
          | (cases hw; done)
          | exact xget_set ..
          | exact (xget_set ..).trans (by simp)
      rw [this]
      split
      · subst q; exact set_same ..
      · rename_i hq
        rw [set_other _ _ fun h => hq (gpr_inj.mp h)]; exact hr q
  cases w
  · exact narrow rfl rfl
  · exact narrow rfl rfl
  · exact wide rfl
  · exact wide rfl

theorem cmpxchg_sim {w : Width} {a : AddrExpr} {r : Reg w} {f live : Live} {c1 x e} (hp : live.pf = false)
    (h1 : fetchSrc lab (.regOrMem (.reg r)) = some (c1, x)) (h2 : addrReg lab TA a = some e) {s : XData} {b : VState}
    (hr : RelF f s b) (hx : ARuns A lab Rd Wr (.cmpxchg w a r) s) :
    ASim A lab Rd Wr live (.cmpxchg w a r) ((c1 ++ e ++ [M.alu .orr .W64 TD .XZR (.reg (gpr .rax))]).map I.m ++
      [.a (.cas (memW w) TD x TA)] ++ (cmpCode w (.reg (gpr .rax)) (.reg TD) ++ casBack w).map I.m) s b := by
  have ha := addrReg_ok h2
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
      AllP Rd Wr Ex post ((XAtomic.cmpxchg w a r).interp s p next) →
      LockAt Rd Wr s.dmem (ea A s.regs a) w ∧ AllP Rd Wr Ex post (next (casSt { s with
        dmem := (if s.regs.get (.low .rax w) = memVal s.dmem (ea A s.regs a) w then
          Mem.storeInt s.dmem (ea A s.regs a) w.bytes (s.regs.get r).toInt else s.dmem)
        status := Bin.flags .sub (s.regs.get (.low .rax w)) (memVal s.dmem (ea A s.regs a) w)
          (Bin.af .sub (s.regs.get (.low .rax w)) (memVal s.dmem (ea A s.regs a) w)) } w
          (memVal s.dmem (ea A s.regs a) w))) := by
    intro L hL Rd Wr Ex post p nx h
    simp only [XAtomic.interp, allP_aligned hL ha, allP_rmw] at h
    refine ⟨⟨h.1, h.2.1⟩, ?_⟩
    have h := h.2.2
    unfold casSt
    by_cases hc : s.regs.get (.low .rax w) = memVal s.dmem (ea A s.regs a) w
    · simp only [hc, if_true] at h ⊢; exact h
    · simp only [hc, if_false] at h ⊢; exact h
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := regSrc_steps (A := A) (Rd := Rd) (Wr := Wr) h1 hr.rel
  have hr1 := hr.rel.keep (k3.mono (by simp)) k4
  obtain ⟨a2, j1, j2, j3, j4⟩ := addrReg_steps (A := A) (Rd := Rd) (Wr := Wr) h2 (by decide) hr1.reg
  have hr2 := hr1.keep (j3.mono (by simp)) j4
  have e3 : (M.alu .orr .W64 TD .XZR (.reg (gpr .rax))).exec A a2 = a2.set TD (s.regs.get64 .rax) := by
    simp [M.exec, Alu.eval, AState.gw, hr2.reg]
  have hk3 : Keep [TD, TA, T2] a1 (a2.set TD (s.regs.get64 .rax)) := (j3.mono (by simp)).trans (Keep.set _ _ _ (by simp))
  have hm : (a2.set TD (s.regs.get64 .rax)).mem = s.dmem := hr2.mem
  have st := cas_step (A := A) (Rd := Rd) (Wr := Wr) w x (a := a2.set TD (s.regs.get64 .rax)) b.v
    ((set_other _ _ (by decide)).trans j2) (hm ▸ (next hL _ _ _ _ _ _ hx).1)
  rw [k5.keep hk3, k2, hm, set_same, ← get_low] at st
  generalize hold : memVal s.dmem (ea A s.regs a) w = old at st next
  generalize hmem : (if s.regs.get (.low .rax w) = old then
    Mem.storeInt s.dmem (ea A s.regs a) w.bytes (s.regs.get r).toInt else s.dmem) = m at st next
  have hr4 : ∀ q, (({ a2.set TD (s.regs.get64 .rax) with mem := m } : AState).set TD (old.setWidth 64)).reg (gpr q) =
      s.regs.get64 q := fun q =>
    (set_other _ _ (gpr_ne q (by simp))).trans ((set_other _ _ (gpr_ne q (by simp))).trans (hr2.reg q))
  obtain ⟨a5, i1, i2, i3⟩ := cmpCode_steps (A := A) (Rd := Rd) (Wr := Wr) w (x := .reg (gpr .rax)) (y := .reg TD)
    (a := ({ a2.set TD (s.regs.get64 .rax) with mem := m } : AState).set TD (old.setWidth 64))
    (u := s.regs.get (.low .rax w)) (v := old) ⟨by simp, by simp⟩ (by rw [get_reg, hr4, get_low])
    (by rw [get_reg, set_same]; cases w <;> simp)
  obtain ⟨a6, g1, g2⟩ := casCode_steps (A := A) (Rd := Rd) (Wr := Wr) w (live := live) (a := a5) (old := old)
    (s := { s with dmem := m, status := Bin.flags .sub (s.regs.get (.low .rax w)) old (Bin.af .sub (s.regs.get (.low .rax w)) old) })
    (fun q => (i2.reg _ (by simpa using ⟨gpr_ne q (x := T1) (by simp), gpr_ne q (x := T2) (by simp)⟩)).trans (hr4 q))
    i2.mem hr.rel.df ((i2.reg _ (by simp)).trans (set_same ..)) (by rw [i3]; rfl) (by rw [i3]; exact frel_sub ..)
  refine ⟨_, ⟨a6, b.v⟩, ((steps_lift ((k1.append j1).append (e3 ▸ steps_one _ rfl)) b.v).append
      (d := [.a (.cas (memW w) TD x TA)]) ⟨_, st, rfl⟩).append (steps_lift (i1.append g1) b.v), relF hp hr g2 fun i => ?_,
    fun hL Rd Wr Ex post p nx h => (next hL _ _ _ _ _ _ h).2⟩
  unfold casSt
  split <;> rfl

/-! ## One bit -/

/-- `bitTest` on a number with zeros above it, also of 16 bits. -/
theorem bitTest_zext {w : Width} (hw : w ≠ .W8) {n i : XRegOrXzr} {a : AState} {v : w.type} {k : Nat} (hk : k < w.bits)
    (hv : a.get n = v.setWidth 64) (hi : a.get i = BitVec.ofNat 64 k) :
    ∃ b, Steps A Rd Wr (bitTest w n i) a b ∧ Keep [T1] a b ∧ b.fl.c = !v.getLsbD k := by
  have wide (w' : Width) (hw' : isWide w' = true) (h : w.bits ≤ w'.bits) (hc : bitTest w n i = bitTest w' n i) :
      ∃ b, Steps A Rd Wr (bitTest w n i) a b ∧ Keep [T1] a b ∧ b.fl.c = !v.getLsbD k := by
    obtain ⟨b, h1, h2, h3⟩ := bitTest_steps (A := A) (Rd := Rd) (Wr := Wr) w' hw' (n := n) (i := i) (a := a) rfl rfl
    refine ⟨b, hc ▸ h1, h2, h3.trans ?_⟩
    have hk' := Nat.lt_of_lt_of_le hk h
    have hb : w'.bits ≤ 64 := by cases w' <;> decide
    have e : ((a.get i).setWidth w'.bits).toNat % w'.bits = k := by
      have h64 : k < 2 ^ 64 := by omega
      have : k < 2 ^ w'.bits := Nat.lt_trans hk' Nat.lt_two_pow_self
      rw [hi, BitVec.toNat_setWidth, BitVec.toNat_ofNat, Nat.mod_eq_of_lt h64, Nat.mod_eq_of_lt this, Nat.mod_eq_of_lt hk']
    rw [e, hv]
    have : k < 64 := by omega
    simp [hk', this]
  cases w
  · exact absurd rfl hw
  · exact wide .W32 rfl (by decide) rfl
  · exact wide .W32 rfl (by decide) rfl
  · exact wide .W64 rfl (by decide) rfl

theorem lockBit_sim (o : BitOp) {w : Width} {a : AddrExpr} {k : Int64} {f live : Live} {c : List I} (hp : live.pf = false)
    (h : lockBit lab o w live a k = some c) {s : XData} {b : VState} (hr : RelF f s b)
    (hx : ARuns A lab Rd Wr (.locked (o.op (.mem a : RegOrMem w) (.imm (.int64 k)))) s) :
    ASim A lab Rd Wr live (.locked (o.op (.mem a : RegOrMem w) (.imm (.int64 k)))) c s b := by
  unfold lockBit at h
  split at h
  · cases h
  rename_i hg
  simp only [Bool.or_eq_true, not_or, decide_eq_true_eq, Bool.not_eq_true] at hg
  obtain ⟨⟨⟨hz, hsf⟩, ho⟩, hw⟩ := hg
  simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
  obtain ⟨e, h2, rfl⟩ := h
  have ha := addrReg_ok h2
  have hla : lockAddr (o.op (.mem a : RegOrMem w) (.imm (.int64 k))) = some a := by cases o <;> rfl
  generalize hn : (k.toBitVec.setWidth w.bits).toNat % w.bits = n
  have hnw : n < w.bits := hn ▸ Nat.mod_lt _ (by cases w <;> decide)
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → XEffects),
      AllP Rd Wr Ex post ((XAtomic.locked (o.op (.mem a : RegOrMem w) (.imm (.int64 k)))).interp s p next) →
      LockAt Rd Wr s.dmem (ea A s.regs a) w ∧ AllP Rd Wr Ex post (next { s with
        dmem := (Mem.storeInt s.dmem (ea A s.regs a) w.bytes
          (o.val (memVal s.dmem (ea A s.regs a) w) (BitVec.ofNat w.bits 1 <<< n)).toInt)
        status := bitSt s ((memVal s.dmem (ea A s.regs a) w).getLsbD n) }) := by
    intro L hL Rd Wr Ex post p nx h
    obtain ⟨q0, h⟩ := (allP_locked hL hla ha).mp h
    subst hn
    cases o <;>
      simp only [BitOp.op, Operation.interp, Kraken.X64.MachineData.bitTest,
        allP_op hL (o := (.imm (.int64 k) : Operand w)) trivial, opVal, ea_eq hL ha, allP_load, allP_store, allP_undef] at h <;>
      exact ⟨⟨q0, h.2.1.1, h.2.2.1⟩, h.2.2.2 (bitSt s false)⟩
  obtain ⟨L, hL, Ex, post, p, nx, hx⟩ := hx
  have k1 := loadImm_steps (A := A) (Rd := Rd) (Wr := Wr) TS (1 <<< n) b.a
  have hr1 := hr.rel.keep (Keep.set b.a TS ((1 : BitVec 64) <<< n) (by simp)) rfl
  obtain ⟨a2, j1, j2, j3, j4⟩ := addrReg_steps (A := A) (Rd := Rd) (Wr := Wr) h2 (by decide) hr1.reg
  have hm : a2.mem = s.dmem := j3.mem.trans hr1.mem
  have hts : (a2.get (.reg TS)).setWidth w.bits = BitVec.ofNat w.bits 1 <<< n := by
    rw [get_reg, j3.reg _ (by simp), set_same]
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    have : i < 64 := Nat.lt_of_lt_of_le hi (by cases w <;> decide)
    simp [hi, this]
  have hval (old : w.type) (m : w.type) : o.amo.eval old m = o.val old m := by cases o <;> rfl
  have st := ld_step (A := A) (Rd := Rd) (Wr := Wr) o.amo w (.reg TS) (a := a2) b.v j2 (hm ▸ (next hL _ _ _ _ _ _ hx).1)
  rw [hts, hm, hval] at st
  have k3 := loadImm_steps (A := A) (Rd := Rd) (Wr := Wr) TS (BitVec.ofNat 64 n) (({ a2 with mem := (Mem.storeInt s.dmem
    (ea A s.regs a) w.bytes (o.val (memVal s.dmem (ea A s.regs a) w) (BitVec.ofNat w.bits 1 <<< n)).toInt) } : AState).set TA
      ((memVal s.dmem (ea A s.regs a) w).setWidth 64))
  obtain ⟨a5, i1, i2, i3⟩ := bitTest_zext (A := A) (Rd := Rd) (Wr := Wr) hw (n := .reg TA) (i := .reg TS)
    (a := (({ a2 with mem := (Mem.storeInt s.dmem
    (ea A s.regs a) w.bytes (o.val (memVal s.dmem (ea A s.regs a) w) (BitVec.ofNat w.bits 1 <<< n)).toInt) } : AState).set TA
      ((memVal s.dmem (ea A s.regs a) w).setWidth 64)).set TS (BitVec.ofNat 64 n))
    (v := memVal s.dmem (ea A s.regs a) w) hnw
    (by rw [get_reg, set_other _ _ (by decide), set_same]) (by rw [get_reg, set_same])
  refine ⟨{ s with
        dmem := (Mem.storeInt s.dmem (ea A s.regs a) w.bytes
          (o.val (memVal s.dmem (ea A s.regs a) w) (BitVec.ofNat w.bits 1 <<< n)).toInt)
        status := bitSt s ((memVal s.dmem (ea A s.regs a) w).getLsbD n) },
    ⟨a5, b.v⟩, ((steps_lift (k1.append j1) b.v).append (d := [.a (.ld o.amo (memW w) (.reg TS) TA TA)]) ⟨_, st, rfl⟩).append
    (steps_lift (k3.append i1) b.v), relF hp hr ⟨fun q => ?_, i2.mem, ⟨fun _ => i3, fun h => by simp [hz] at h,
      fun h => by simp [hsf] at h, fun h => by simp [ho] at h⟩, hr.rel.df⟩ fun _ => rfl,
    fun hL Rd Wr Ex post p nx h => (next hL _ _ _ _ _ _ h).2⟩
  refine (i2.reg _ (by simpa using gpr_ne q (by simp))).trans ((set_other _ _ (gpr_ne q (by simp))).trans
    ((set_other _ _ (gpr_ne q (by simp))).trans ((j3.reg _ ?_).trans (hr1.reg q))))
  simpa using ⟨gpr_ne q (x := TA) (by simp), gpr_ne q (x := T2) (by simp)⟩

/-! ## All of them -/

/-- **One atomic instruction and its translation**, for one thread. -/
theorem trAtomic_sim (i : XAtomic) {f live : Live} {c : List I} (h : trAtomic lab f live i = some c) {s : XData} {b : VState}
    (hr : RelF f s b) (hx : ARuns A lab Rd Wr i s) : ASim A lab Rd Wr live i c s b := by
  unfold trAtomic at h
  split at h
  · cases h
  rename_i hp
  have hp : live.pf = false := by simpa using hp
  split at h
  · split at h
    · exact lockBin_sim .add hp h hr hx
    · exact lockBin_sim .sub hp h hr hx
    · exact lockBin_sim .and hp h hr hx
    · exact lockBin_sim .or hp h hr hx
    · exact lockBin_sim .xor hp h hr hx
    · split at h
      · cases h
      · exact lockInc_sim hp (by simpa using ‹¬ live.cf = true›) h hr hx
    · split at h
      · cases h
      · exact lockDec_sim hp (by simpa using ‹¬ live.cf = true›) h hr hx
    · split at h
      · exact lockNot_sim hp ‹_› h hr hx
      · cases h
    · split at h
      · simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
        obtain ⟨⟨c1, x⟩, h1, e, h2, c3, h3, rfl⟩ := h
        exact lockXchg_sim hp ‹_› h1 h2 h3 hr hx
      · cases h
    · exact lockBit_sim .set hp h hr hx
    · exact lockBit_sim .reset hp h hr hx
    · exact lockBit_sim .flip hp h hr hx
    · cases h
  · simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
    obtain ⟨⟨c1, x⟩, h1, c2, h2, c3, h3, c4, h4, rfl⟩ := h
    exact xadd_sim hp h1 h2 h3 h4 hr hx
  · simp only [Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
    obtain ⟨⟨c1, x⟩, h1, e, h2, rfl⟩ := h
    exact cmpxchg_sim hp h1 h2 hr hx
  · split at h
    · cases h
      exact ⟨s, b, ⟨_, ⟨rfl, rfl⟩, rfl⟩, hr.weaken ‹_›, fun _ _ _ _ _ _ _ h => h⟩
    · cases h

end X86Arm
