import X86Arm.Control

/-!
# Jumps and calls to an address in a register or in memory, and tables of labels

**The jump.** The address may be any number, as after a `ret`: both x86-64 placements jump to it, and AArch64 does. That
is `At.any`, and the two placements see to the rest (`X86Arm/Place.lean`).

**The table.** The program gets such an address from data words like `.long .L4-.L2` or `.quad f`. Nothing in the semantics puts the
data into memory: the theorems take the memory as it is, the same on both sides. `DataIn` says that a program's data is
there, and `data_place` that where the AArch64 program's data is in memory, the x86-64 program's is as well.
-/

namespace X86Arm

open Kraken (Directive Program Layout WellFormedLayout Sized Label Labels label! ZeroSizePrefix)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined)

attribute [local instance] addr64

/-- The target of a jump or a call. -/
def target : RegOrMem .W64 → Kraken.X64.RelRegOrMem
  | .reg r => .reg r
  | .mem a => .mem a

theorem target_interp [Labels] (o : RegOrMem .W64) (s : XData) (p : Std.Rco Int64) (ret : BitVec 64 → XData → Effects) :
    (target o).interp s p ret = o.interp s p ret := by cases o <;> rfl

section
variable {L : LabelLive} {p : List (Live × XDir)} {bs : List (List ADir)}
variable [l : WellFormedLayout (Instr := AIns) (Const := Kraken.AArch64.ConstExpr) bs.flatten]
variable {Rd Wr : Nat → Prop} {Ex1 Ex2 : Std.Rco Int64 → Prop} {mid1 mid2 : Kraken.X64.MachineState → Prop}
variable {l1 l2 : Labels}

/-- The address in a register, as Kraken's `BR` and `BLR` read it. -/
theorem br_target {t : AData} {r : XReg} {v : BitVec 64} (h : (abs t).reg r = v) :
    Int64.ofInt (t.regs.getRegOrZr (xr .W64 r)).signed = .ofBitVec v := by
  letI : Labels := ⟨fun _ => none⟩
  rw [← h, BitVec.signed, show t.regs.getRegOrZr (xr .W64 r) = (abs t).reg r from
    (getZr t .W64 (.reg r)).trans (gw64 ..)]
  exact ofInt_signed ((abs t).reg r)

section
variable (hl : LabAt L p bs l1 l2 (arm bs).toExecutable.labels)
include hl

theorem jumpInd_next {m : Nat} {f : Live} {w : Width} {o : RegOrMem .W64} {b}
    (h : jumpInd (fun l => L l = some .none) o = some b) (hb : bs[m]? = some b)
    {s : XData} {t : VData} (hr : RelV f s t)
    (x1 : One l1 Rd Wr Ex1 mid1 (.instr (.base (.regular .W64 w (.jmp (target o))))) (ax p bs 1 m) (ax p bs 1 (m + 1)) s)
    (x2 : One l2 Rd Wr Ex2 mid2 (.instr (.base (.regular .W64 w (.jmp (target o))))) (ax p bs 2 m) (ax p bs 2 (m + 1)) s) :
    Next Rd Wr p bs mid1 mid2 t (aa bs m) := by
  obtain ⟨k, hk, rfl⟩ := Option.map_eq_some_iff.mp h
  have ho := fetch_ok hk
  have a1 : @Agree (@Labels.label! (arm bs).toExecutable.labels) (fun l => L l = some .none) l1 :=
    fun n hn => (hl.clean (by simpa using hn)).1
  have a2 : @Agree (@Labels.label! (arm bs).toExecutable.labels) (fun l => L l = some .none) l2 :=
    fun n hn => (hl.clean (by simpa using hn)).2
  have x1 := x1.2
  have x2 := x2.2
  simp only [Operation.interp, target_interp] at x1 x2
  rw [@allP_rm _ _ _ _ _ _ l1 a1 _ _ ho] at x1
  rw [@allP_rm _ _ _ _ _ _ l2 a2 _ _ ho] at x2
  obtain ⟨a', h1, h2, h3, h4, _⟩ := fetch_steps (Wr := Wr) hk (by decide) hr.rel x1.1 (by simp)
  obtain ⟨t', rfl, tv, r⟩ := run_steps (q := arm bs) (i := idx bs m) (fun j x hj => flatten_get hb (by
    rw [List.getElem?_append_left (by simpa using (List.getElem?_eq_some_iff.mp hj).1)]; simp [hj])) h1
  have hq := flatten_get (j := k.code.length) (x := ins (.BR (xr _ k.reg))) hb (by
    rw [List.getElem?_append_right (by simp)]; simp)
  refine ⟨.none, s, t', _, _, _, .any _, (hr.cpu (hr.rel.keep (h3.mono (by simp)) h4) tv rfl fun h => (congrArg (·.v) h4).trans (hr.pf h)).weaken (sub_none _), x1.2, x2.2,
    fun post hp => r post (stepA_at (q := arm bs) hq ⟨⟨_, _, hq, rfl⟩, ?_⟩)⟩
  show RunA Rd Wr bs post ⟨t', Int64.ofInt (t'.cpu.regs.getRegOrZr (xr .W64 k.reg)).signed⟩
  rw [br_target ((BitVec.setWidth_eq _).symm.trans h2)]
  exact hp

omit hl in
/-- The return address on the stack: `adr x30, .+12` and the `str`, before a third instruction of four bytes. -/
theorem push_return (h4 : Four bs.flatten) {i : Nat} (hq0 : (arm bs)[i]? = some (ins (.ADR (xr _ .X30) (.int64 12))))
    (hq1 : (arm bs)[i + 1]? = some (.instr (.base (M.push (.reg .X30) (gpr .rsp)).arm))) {y : AIns}
    (hq2 : (arm bs)[i + 2]? = some (.instr y)) {f : Live} {s : XData} {t : VData} (hr : RelV f s t)
    (q2 : BytesIn Wr (s.regs.get64 .rsp - 8) 8) (q3 : (Mem.loadInt s.dmem (s.regs.get64 .rsp - 8) 8).isSome) :
    ∃ t', RelV f { s with
          regs := s.regs.set64 .rsp (s.regs.get64 .rsp - 8)
          dmem := Mem.storeInt s.dmem (s.regs.get64 .rsp - 8) 8
            ((arm bs).toExecutable.addrOf (i + 3)).toBitVec.toInt } t' ∧
      (∀ r, r ≠ gpr .rsp → r ≠ .X30 → (abs t'.cpu).reg r = (abs t.cpu).reg r) ∧
      ∀ post, RunA Rd Wr bs post ⟨t', (arm bs).toExecutable.addrOf (i + 2)⟩ →
        RunA Rd Wr bs post ⟨t, (arm bs).toExecutable.addrOf i⟩ := by
  let ad : BitVec 64 := s.regs.get64 .rsp - 8
  let ra : BitVec 64 := ((arm bs).toExecutable.addrOf (i + 3)).toBitVec
  let t1 : VData := { t with cpu := { t.cpu with regs := t.cpu.regs.setRegOrZr (xr .W64 .X30) ra } }
  have ht1 : abs t1.cpu = (abs t.cpu).set .X30 ra := setZr t.cpu .W64 (.reg .X30) ra
  have hreg (q : Reg64) : (abs t1.cpu).reg (gpr q) = s.regs.get64 q := by
    rw [ht1, set_other _ _ (by cases q <;> decide)]; exact hr.rel.reg q
  obtain ⟨t2, ht, tv, r⟩ := run_steps (q := arm bs) (i := i + 1) (c := [M.push (.reg .X30) (gpr .rsp)]) (t := t1)
    (Rd := Rd) (Wr := Wr)
    (a := { (abs t1.cpu).set (gpr .rsp) ad with mem := Mem.storeInt s.dmem ad 8 ra.toInt })
    (fun j x hj => by cases j <;> simp at hj; subst hj; exact hq1)
    ⟨_, ⟨by rw [hreg]; exact q2, by rw [hreg]; exact hr.rel.mem ▸ q3, by
      have : (abs t1.cpu).get (.reg .X30) = ra := by rw [ht1]; exact set_same ..
      rw [hreg, this]
      exact congrArg (fun x => AState.mk _ _ (Mem.storeInt x _ _ _)) hr.rel.mem.symm⟩, rfl⟩
  have o1 := size_eq (arm bs) hq0
  have o2 := size_eq (arm bs) hq1
  have o3 := size_eq (arm bs) hq2
  have z1 : l.size i = 4 := by unfold Layout.size; rw [hq0]; exact h4 _ _ hq0
  have z2 : l.size (i + 1) = 4 := by unfold Layout.size; rw [hq1]; exact h4 _ _ hq1
  have z3 : l.size (i + 2) = 4 := by unfold Layout.size; rw [hq2]; exact h4 _ _ hq2
  have r1 : BitVec.ofInt 64 (((arm bs).toExecutable.addrOf i).toInt + (12 : Int64).toInt) = ra := by
    rw [BitVec.ofInt_add, ofInt_int64, ofInt_int64]
    show _ = (l.start + .ofNat ((arm bs).toExecutable.sizeBefore (i + 2 + 1))).toBitVec
    rw [o3, z3, o2, z2, o1, z1]
    show (l.start + .ofNat ((arm bs).toExecutable.sizeBefore i)).toBitVec + _ = _
    simp [BitVec.add_assoc]
  have hfl : (abs t2.cpu).fl = (abs t.cpu).fl := by rw [ht]; rfl
  refine ⟨t2, hr.cpu ⟨fun q => ?_, by rw [ht], by rw [hfl]; exact hr.rel.fl, hr.rel.df⟩ tv rfl
    (fun h => (congrArg (·.v) hfl).trans (hr.pf h)), fun q h1 h2 => ?_, fun post hp => ?_⟩
  · show (abs t2.cpu).reg _ = (s.regs.set64 .rsp ad).get64 q
    rw [ht]
    show ((abs t1.cpu).set (gpr .rsp) ad).reg (gpr q) = _
    rw [xget_set]
    split
    · subst q; exact set_same ..
    · rename_i hq; rw [set_other _ _ fun h => hq (gpr_inj.mp h)]; exact hreg q
  · rw [ht]
    show ((abs t1.cpu).set (gpr .rsp) ad).reg q = _
    rw [set_other _ _ h1, ht1, set_other _ _ h2]
  · refine stepA_at (q := arm bs) (t := t) hq0 ⟨⟨_, _, hq0, rfl⟩, ?_⟩
    let v := BitVec.ofInt 64 (((arm bs).toExecutable.addrOf i).toInt + (12 : Int64).toInt)
    show RunA Rd Wr bs post ⟨{ t with cpu := { t.cpu with regs := t.cpu.regs.setRegOrZr (xr .W64 .X30) v } }, _⟩
    rw [show v = ra from r1]
    exact r post hp

theorem callInd_next (h4 : Four bs.flatten) {m : Nat} {f : Live} {w : Width} {o : RegOrMem .W64} {b}
    (h : callInd (fun l => L l = some .none) (liveAt p (m + 1)) o = some b) (hb : bs[m]? = some b)
    {s : XData} {t : VData} (hr : RelV f s t)
    (x1 : One l1 Rd Wr Ex1 mid1 (.instr (.base (.regular .W64 w (.call (target o))))) (ax p bs 1 m) (ax p bs 1 (m + 1)) s)
    (x2 : One l2 Rd Wr Ex2 mid2 (.instr (.base (.regular .W64 w (.call (target o))))) (ax p bs 2 m) (ax p bs 2 (m + 1)) s) :
    Next Rd Wr p bs mid1 mid2 t (aa bs m) := by
  unfold callInd at h
  split at h
  rotate_left
  · cases h
  rename_i k hk
  split at h
  rotate_left
  · cases h
  rename_i hc
  obtain ⟨hsp, hv⟩ := hc
  cases h
  have ho := fetch_ok hk
  have a1 : @Agree (@Labels.label! (arm bs).toExecutable.labels) (fun l => L l = some .none) l1 :=
    fun n hn => (hl.clean (by simpa using hn)).1
  have a2 : @Agree (@Labels.label! (arm bs).toExecutable.labels) (fun l => L l = some .none) l2 :=
    fun n hn => (hl.clean (by simpa using hn)).2
  have x1 := x1.2
  have x2 := x2.2
  simp only [Operation.interp, target_interp] at x1 x2
  rw [@allP_rm _ _ _ _ _ _ l1 a1 _ _ ho] at x1
  rw [@allP_rm _ _ _ _ _ _ l2 a2 _ _ ho] at x2
  simp only [allP_store, ax_clean hv] at x1 x2
  obtain ⟨x0, ⟨q2, q3⟩, x1⟩ := x1
  obtain ⟨_, _, x2⟩ := x2
  obtain ⟨a', h1, h2, h3, h5, h6, _⟩ := fetch_steps (Wr := Wr) hk (by decide) hr.rel x0 (by simp)
  obtain ⟨t', rfl, tv, r⟩ := run_steps (q := arm bs) (i := idx bs m) (fun j x hj => flatten_get hb (by
    rw [List.getElem?_append_left (by simpa using (List.getElem?_eq_some_iff.mp hj).1)]; simp [hj])) h1
  have at3 (j : Nat) {x} (hx : [ins (.ADR (xr _ .X30) (.int64 12)), .instr (.base (M.push (.reg .X30) (gpr .rsp)).arm),
      ins (.BLR (xr _ k.reg))][j]? = some x) : (arm bs)[idx bs m + k.code.length + j]? = some x := by
    rw [Nat.add_assoc]
    exact flatten_get hb (by rw [List.getElem?_append_right (by simp)]; simpa using hx)
  have hr' : RelV f s t' := hr.cpu (hr.rel.keep (h3.mono (by simp)) h5) tv rfl fun h => (congrArg (·.v) h5).trans (hr.pf h)
  have hq2 := at3 2 rfl
  obtain ⟨t2, k1, k2, r2⟩ := push_return (Rd := Rd) h4 (at3 0 rfl) (at3 1 rfl) hq2 hr' q2 q3
  have hx : k.reg ≠ .X30 := by
    rcases h6 with e | ⟨q, e⟩ <;> rw [e]
    · decide
    · cases q <;> decide
  have e3 : (arm bs).toExecutable.addrOf (idx bs m + k.code.length + 3) = aa bs (m + 1) := by
    rw [← aa_eq, idx_succ hb]; simp [Nat.add_assoc]
  rw [e3] at k1
  let ra : BitVec 64 := (aa bs (m + 1)).toBitVec
  let t3 : VData := { t2 with cpu := { t2.cpu with regs := t2.cpu.regs.setRegOrZr (xr .W64 .X30) ra } }
  have ht3 : abs t3.cpu = (abs t2.cpu).set .X30 ra := setZr t2.cpu .W64 (.reg .X30) ra
  refine ⟨.none, _, t3, _, _, _, .any _, k1.cpu ⟨fun q => ?_, by rw [ht3]; exact k1.rel.mem,
    frel_none _ _, k1.rel.df⟩ rfl rfl (pf_none _ _), x1, x2,
    fun post hp => r post (r2 post (stepA_at (q := arm bs) hq2 ⟨⟨_, _, hq2, rfl⟩, ?_⟩))⟩
  · rw [ht3, set_other _ _ (by cases q <;> decide)]; exact k1.rel.reg q
  · let v := BitVec.ofInt 64 ((arm bs).toExecutable.addrOf (idx bs m + k.code.length + 3)).toInt
    show RunA Rd Wr bs post ⟨{ t2 with cpu := { t2.cpu with regs := t2.cpu.regs.setRegOrZr (xr .W64 .X30) v } },
      Int64.ofInt (t2.cpu.regs.getRegOrZr (xr .W64 k.reg)).signed⟩
    rw [show v = ra from (ofInt_int64 _).trans (congrArg Int64.toBitVec e3), br_target ((k2 _ hsp hx).trans ((BitVec.setWidth_eq _).symm.trans h2))]
    exact hp

end

/-! ## The data -/

/-- The bytes that a directive puts into memory, with `val` for the values of its expressions. -/
def dataBytes {I C : Type} (val : C → Int64) : Directive I C → Option (List UInt8)
  | .byteArray b => some b.toList
  | .word n e => some (Int.toBytes n (val e).toInt)
  | _ => none

/-- **The data of the program `q` lies in the memory `m`**, where the placement has it. -/
def DataIn {I C : Type} (val : C → Std.Rco Int64 → Int64) (q : Program I C) [Layout q] (m : DataMem) : Prop :=
  ∀ k d b, q[k]? = some d → dataBytes (val · ⟨q.toExecutable.addrOf k, q.toExecutable.addrOf (k + 1)⟩) d = some b →
    m.loadBytes (q.toExecutable.addrOf k).toBitVec b.length = some b

/-- `DataIn` for the values of expressions on x86-64. -/
abbrev DataX (q : XProg) [Layout q] : DataMem → Prop :=
  DataIn (@Kraken.X64.ConstExpr.interp! q.toExecutable.labels) q

/-- `DataIn` for the values of expressions on AArch64. -/
abbrev DataA (q : AProg) [Layout q] : DataMem → Prop :=
  DataIn (@Kraken.AArch64.ConstExpr.interp! q.toExecutable.labels) q

/-- A translated data word has the same value, where labels without live flags have the same addresses. -/
theorem trConst_val {e e'} (h : trConst L e = some e') {l3 : Labels}
    (hl : ∀ n, L n = some .none → @Labels.label! l1 n = @Labels.label! l3 n) (r r' : Std.Rco Int64) :
    @Kraken.X64.ConstExpr.interp! l1 e r = @Kraken.AArch64.ConstExpr.interp! l3 e' r' := by
  unfold trConst at h
  split at h
  · cases h; rfl
  · split at h
    · rename_i hn
      cases h
      simp only [Kraken.X64.ConstExpr.interp!, Kraken.AArch64.ConstExpr.interp!, hl _ hn.1, hl _ hn.2]
    · cases h
  · split at h
    · rename_i hn
      cases h
      exact hl _ hn
    · cases h
  · split at h
    · rename_i hn
      cases h
      simp only [Kraken.X64.ConstExpr.interp!, Kraken.AArch64.ConstExpr.interp!, hl _ hn]
    · cases h
  · cases h

/-- **Where the data of the translated program is, the data of the x86-64 program is as well**, in either placement. -/
theorem data_place (h4 : Four bs.flatten) (h : trBlocks L p = some bs) (h0 : headLive p = .none) {c : Nat} (hc : c ≤ 2)
    (hl : ∀ n, L n = some .none → @Labels.label! (letI := placeWf h4 h h0 c hc; (prog p).toExecutable.labels) n =
      @Labels.label! (arm bs).toExecutable.labels n)
    {m : DataMem} (hm : DataA (arm bs) m) : letI := placeWf h4 h h0 c hc; DataX (prog p) m := by
  letI := placeWf h4 h h0 c hc
  intro k d b hd hb
  obtain ⟨f, hk⟩ := prog_get hd
  obtain ⟨x, hx, ht⟩ := (trBlocks_get h).2 k f d hk
  have key (d' : ADir) (e : x = [d']) (hf : f = .none)
      (hv : ∀ r, dataBytes (@Kraken.AArch64.ConstExpr.interp! (arm bs).toExecutable.labels · r) d' = some b) :
      m.loadBytes ((prog p).toExecutable.addrOf k).toBitVec b.length = some b := by
    subst e
    have := hm (idx bs k) d' b (flatten_get (j := 0) hx rfl) (hv _)
    rwa [aa_eq, ← ax_clean (p := p) (c := c) ((liveAt_get hk).trans hf),
      ← ax_eq h4 h h0 hc (Nat.le_of_lt (List.getElem?_eq_some_iff.mp hk).1)] at this
  cases trDir_shape ht with
  | bytes hf _ => exact key _ rfl hf fun r => hb
  | word hf _ he =>
    refine key _ rfl hf fun r => ?_
    rw [← hb]
    exact congrArg (fun v => some (Int.toBytes _ (Int64.toInt v))) (trConst_val he hl _ _).symm
  | _ => cases hb

end

end X86Arm
