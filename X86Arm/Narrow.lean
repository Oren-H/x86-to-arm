import X86Arm.MulDiv

/-!
# 8 and 16 bits: sign extension, shifts and products

A shift of 8 or 16 bits is one of 32 bits, on the operand extended to 32 bits: with its sign for `sar`, else with zeros.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## `movsx` -/

theorem movsx_next {w w' : Width} {r : Reg64} {x : RegOrMem w'} (hs : RmOk lab x) (s : XData) :
    XNext A lab (.movsx (.reg (.low r w)) x) s
      (rmSet A { s with status := s.status } (.reg (.low r w)) ((rmVal A s x).signExtend w.bits)) := by
  intro L hL Rd Wr Ex post p next jmp h
  simp only [Operation.interp, allP_rm hL hs] at h
  exact h.2

/-- From 8 and 16 bits to 32 and 64. -/
theorem movsx_wide_sim {w w' : Width} {r : Reg64} {x : RegOrMem w'} {f live : Live} {l : Loc} {half : Bool}
    (hl : live.sub f = true) (hw : isWide w = true) (hh : w' = if half then .W16 else .W8)
    (h1 : fetch lab TS x = some l) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (.movsx (.reg (.low r w)) x) s) :
    Sim A lab Rd Wr live (.movsx (.reg (.low r w)) x) (l.code ++ [.sxt (rw w) (gpr r) (.reg l.reg) half]) s a := by
  have hs := fetch_ok h1
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  refine reg_sim hr hw (k1.append (steps_one _ rfl)) ((k3.mono (by simp)).trans (Keep.set _ _ _ (by simp)))
    ?_ (k4 ▸ hr.fl.sub hl :) (movsx_next hs s)
  refine (set_same ..).trans ?_
  rw [← k2]
  subst hh
  cases half <;> cases w <;> first | (cases hw; done) | rfl

/-- From 8 bits to 16: the upper 48 bits of the register stay. -/
theorem movsbw_sim {r : Reg64} {x : RegOrMem .W8} {f live : Live} {l : Loc} (hl : live.sub f = true)
    (h1 : fetch lab TS x = some l) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (w := .W16) (.movsx (.reg (.low r .W16)) x) s) :
    Sim A lab Rd Wr live (w := .W16) (.movsx (.reg (.low r .W16)) x)
      (l.code ++ [.sxt .W32 TD (.reg l.reg) false, .bfi (gpr r) (.reg TD) true]) s a := by
  have hs := fetch_ok h1
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  have hk : Keep (resReg (.reg (.low r .W16) : RegOrMem .W16) :: scr) a
      ((M.sxt .W32 TD (.reg l.reg) false).exec A a1) := (k3.mono (by simp)).trans (Keep.set _ _ _ (by simp))
  obtain ⟨a2, i1, i2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live)
    (d := (.reg (.low r .W16) : RegOrMem .W16)) (m := none) (e := [.bfi (gpr r) (.reg TD) true]) rfl (mid_of hr hk)
    (fun _ h => by cases h) trivial (v := (rmVal A s x).signExtend 16) (by
      show (((M.sxt .W32 TD (.reg l.reg) false).exec A a1).reg TD).setWidth 16 = _
      rw [← k2]
      refine (congrArg _ (set_same ..)).trans ?_
      show ((((a1.reg l.reg).setWidth 8).signExtend 32).setWidth 64).setWidth 16 =
        ((a1.reg l.reg).setWidth 8).signExtend 16
      generalize (a1.reg l.reg).setWidth 8 = y
      apply BitVec.eq_of_getLsbD_eq
      intro i hi
      simp only [BitVec.getLsbD_setWidth, BitVec.getLsbD_signExtend]
      grind) (k4 ▸ hr.fl.sub hl :)
  exact ⟨_, a2, k1.append (steps_exec rfl i1), i2, movsx_next hs s⟩

theorem movzbw_sim {r : Reg64} {x : RegOrMem .W8} {f live : Live} {l : Loc} (hl : live.sub f = true)
    (h1 : fetch lab TS x = some l) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (w := .W16) (.movzx (.reg (.low r .W16)) x) s) :
    Sim A lab Rd Wr live (w := .W16) (.movzx (.reg (.low r .W16)) x)
      (l.code ++ [.uxt TD (.reg l.reg) false, .bfi (gpr r) (.reg TD) true]) s a := by
  have hs := fetch_ok h1
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  simp only [Operation.interp, allP_rm hL hs] at hx
  obtain ⟨a1, k1, k2, k3, k4, k5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr hx.1 (by simp)
  have hk : Keep (resReg (.reg (.low r .W16) : RegOrMem .W16) :: scr) a
      ((M.uxt TD (.reg l.reg) false).exec A a1) := (k3.mono (by simp)).trans (Keep.set _ _ _ (by simp))
  obtain ⟨a2, i1, i2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live)
    (d := (.reg (.low r .W16) : RegOrMem .W16)) (m := none) (e := [.bfi (gpr r) (.reg TD) true]) rfl (mid_of hr hk)
    (fun _ h => by cases h) trivial (v := (rmVal A s x).zeroExtend 16) (by
      show (((M.uxt TD (.reg l.reg) false).exec A a1).reg TD).setWidth 16 = _
      rw [← k2]
      refine (congrArg _ (set_same ..)).trans ?_
      show (a1.reg l.reg &&& 0xff#64).setWidth 16 = ((a1.reg l.reg).setWidth 8).setWidth 16
      generalize a1.reg l.reg = y
      bits) (k4 ▸ hr.fl.sub hl :)
  refine ⟨_, a2, k1.append (steps_exec rfl i1), i2, ?_⟩
  intro L hL Rd Wr Ex post p next jmp h
  simp only [Operation.interp, allP_rm hL hs] at h
  exact h.2

/-! ## Shifts -/

/-- The operand of a shift, extended to 32 bits. -/
def Sh.ext (o : Sh) {n : Nat} (x : BitVec n) : BitVec 32 :=
  match o with | .sar => x.signExtend 32 | _ => x.setWidth 32

/-- **A shift of the extended operand** has the shifted operand in its low bits. -/
theorem ext_shift (o : Sh) {n : Nat} (hn : 0 < n ∧ n ≤ 32) (x : BitVec n) (k : Nat) :
    (o.val (o.ext x) k).setWidth n = o.val x k := by
  obtain ⟨h0, hn⟩ := hn
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  cases o
  · simp only [Sh.val, Sh.ext, BitVec.getLsbD_setWidth, BitVec.getLsbD_shiftLeft]
    grind
  · simp only [Sh.val, Sh.ext, BitVec.getLsbD_setWidth, BitVec.getLsbD_ushiftRight]
    by_cases h : k + i < n
    · simp [hi, show k + i < 32 by omega]
    · simp [BitVec.getLsbD_of_ge x (k + i) (by omega)]
  · have hm : (x.signExtend 32).msb = x.msb := by
      rw [BitVec.msb_signExtend]; simp only [ge_iff_le, Nat.sub_eq_zero_of_le hn]; split <;> rfl
    simp only [Sh.val, Sh.ext, BitVec.getLsbD_setWidth, BitVec.getLsbD_sshiftRight, BitVec.getLsbD_signExtend, hm]
    grind

theorem narrowShift_ok {o : Sh} {w live c d a k} (h : narrowShift o w live c d a = some k) : CntOk c := by
  unfold narrowShift at h
  split at h
  · cases h
  dsimp only at h
  split at h
  · trivial
  · trivial
  · cases h

/-- The extension in `T1`, and the shift of it. -/
theorem narrow_steps (o : Sh) {w : Width} (hw : isWide w = false) {d r : XReg} {b : AState} {x : w.type}
    (hx : (b.reg r).setWidth w.bits = x) {m : M} {n : Nat}
    (h1 : m.isAlu = true) (h2 : ∀ a : AState, a.reg (gpr .rcx) = b.reg (gpr .rcx) →
      m.exec A a = a.set d ((o.val ((a.reg T1).setWidth 32) n).setWidth 64)) :
    ∃ b1, Steps A Rd Wr [extend o w (.reg r), m] b b1 ∧
      (b1.reg d).setWidth w.bits = o.val x n ∧ Keep [d, T1] b b1 ∧ b1.fl = b.fl := by
  have hb : 0 < w.bits ∧ w.bits ≤ 32 := by cases w <;> first | (cases hw; done) | decide
  have e1 : ∃ v : BitVec 64, v.setWidth 32 = o.ext x ∧
      (extend o w (.reg r)).exec A b = b.set T1 v := by
    subst hx
    refine ⟨((o.ext (n := w.bits) ((b.reg r).setWidth w.bits)).setWidth 64), by simp, ?_⟩
    generalize hy : b.reg r = y
    cases w
    · cases o
      · show b.set T1 (b.reg r &&& 0xff#64) = b.set T1 (((y.setWidth 8).setWidth 32).setWidth 64)
        rw [hy]; refine congrArg _ ?_; bits
      · show b.set T1 (b.reg r &&& 0xff#64) = b.set T1 (((y.setWidth 8).setWidth 32).setWidth 64)
        rw [hy]; refine congrArg _ ?_; bits
      · show b.set T1 ((((b.reg r).setWidth 8).signExtend 32).setWidth 64) = _
        rw [hy]; rfl
    · cases o
      · show b.set T1 (b.reg r &&& 0xffff#64) = b.set T1 (((y.setWidth 16).setWidth 32).setWidth 64)
        rw [hy]; refine congrArg _ ?_; bits
      · show b.set T1 (b.reg r &&& 0xffff#64) = b.set T1 (((y.setWidth 16).setWidth 32).setWidth 64)
        rw [hy]; refine congrArg _ ?_; bits
      · show b.set T1 ((((b.reg r).setWidth 16).signExtend 32).setWidth 64) = _
        rw [hy]; rfl
    · cases hw
    · cases hw
  obtain ⟨v, i1, i2⟩ := e1
  have h3 := h2 (b.set T1 v) (set_other _ _ (gpr_ne _ (by simp)))
  rw [set_same, i1] at h3
  refine ⟨_, steps_exec (by cases o <;> rfl) (steps_one _ h1), ?_,
    by rw [i2, h3]; exact (Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp)), by rw [i2, h3]; rfl⟩
  rw [i2, h3, set_same, BitVec.setWidth_setWidth_of_le _ (by omega)]
  exact ext_shift o hb x n

/-- `shl`, `shr` and `sar` of 8 and 16 bits. -/
theorem narrowShift_sim (o : Sh) {w : Width} {d : RegOrMem w} {c : ShiftCountExpr} {f live : Live} {k}
    (h : unary lab d (narrowShift o w live c) = some k) {s : XData} {a : AState} (hr : Rel f s a)
    (hx : XRuns A lab Rd Wr (o.op d c) s) : Sim A lab Rd Wr live (o.op d c) k s a := by
  obtain ⟨_, _, h'⟩ := unary_some h
  refine unary_sim h hr hx (shift_un o (unary_ok h) (narrowShift_ok h') s) fun k r b hk hb ho hv => ?_
  clear h h'
  unfold narrowShift at hk
  split at hk
  · cases hk
  rename_i hg
  simp only [Bool.or_eq_true, not_or, Bool.not_eq_true] at hg
  obtain ⟨⟨hw, hc⟩, hof⟩ := hg
  have res : ∀ {v : w.type} {x : BitVec 64}, x.setWidth w.bits = v → Res w v x := by
    intro v x h; rw [Res, if_neg (by simp [hw])]; exact h
  dsimp only at hk
  split at hk
  · split at hk
    · cases hk
    rename_i hl
    have hl : live = .none := Decidable.not_not.mp hl
    cases hk
    have e : cnt s w .cl = ((b.reg (gpr .rcx)).setWidth 32).toNat % 32 := by
      refine Eq.trans (by cases w <;> first | (cases hw; done) | exact take8_and31 _)
        (?_ : (s.regs.get64 .rcx).toNat % 32 = _)
      rw [show b.reg (gpr .rcx) = s.regs.get64 .rcx from hb.reg .rcx, BitVec.toNat_setWidth]; omega
    obtain ⟨b1, i1, i2, i3, _⟩ := narrow_steps (A := A) (Rd := Rd) (Wr := Wr) o hw (d := resReg d) hv
      (n := cnt s w .cl)
      (m := .alu (match (generalizing := false) o with | .shl => .lslv | .shr => .lsrv | .sar => .asrv) .W32
        (resReg d) (.reg T1) (.reg (gpr .rcx)))
      (by cases o <;> rfl) (fun a ha => by rw [e, ← ha]; cases o <;> rfl)
    exact ⟨b1, i1, res i2, i3.mono (by simp), live_none hl ..⟩
  · rename_i v
    split at hk
    · rename_i hn
      cases hk
      have e : cnt s w (.imm8 (.int64 v)) = v.toBitVec.toNat := by
        refine Eq.trans ?_ (Nat.mod_eq_of_lt hn.2)
        cases w <;> first | (cases hw; done) | exact take8_and31 _
      obtain ⟨b1, i1, i2, i3, i4⟩ := narrow_steps (A := A) (Rd := Rd) (Wr := Wr) o hw (d := resReg d) hv
        (n := v.toBitVec.toNat) (m := o.imm .W32 (resReg d) (.reg T1) ⟨v.toBitVec.toNat, hn.2⟩)
        (by cases o <;> rfl) (fun a _ => by cases o <;> rfl)
      rw [e]
      by_cases hl : live = .none
      · simp only [hl, if_true]
        exact ⟨b1, i1, res i2, i3.mono (by simp), live_none rfl ..⟩
      · obtain ⟨b2, j1, j2, j3⟩ := flagsOf_steps (A := A) (Rd := Rd) (Wr := Wr) w (d := resReg d) (a := b1) i2
        simp only [hl, if_false]
        refine ⟨b2, i1.append j1, res ?_, (i3.mono (by simp)).trans (j2.mono (by simp)), ?_⟩
        · rw [j2.reg _ (by simpa using (resReg_ne d).1)]; exact i2
        · rw [j3]
          have h0 : v.toBitVec.toNat ≠ 0 := by omega
          refine ⟨fun h => by simp [hc] at h, fun _ => ?_, fun _ => ?_, fun h => by simp [hof] at h⟩
          · simp only [Sh.st, if_neg h0]; cases o <;> rfl
          · simp only [Sh.st, if_neg h0]; cases o <;> rfl
    · cases hk
  · cases hk

/-! ## `imul` -/

theorem low_mul (X Y : BitVec 64) (n : Nat) (h : n ≤ 32) :
    ((X.setWidth 32 * Y.setWidth 32).setWidth 64).setWidth n = X.setWidth n * Y.setWidth n := by
  rw [BitVec.setWidth_setWidth_of_le _ (by omega), BitVec.setWidth_mul _ _ (by omega),
    BitVec.setWidth_setWidth_of_le _ (by omega), BitVec.setWidth_setWidth_of_le _ (by omega)]

/-- A product of 16 bits (or 8, which x86-64 does not have) is the lower part of one of 32 bits. -/
theorem imul_narrow_sim {w : Width} {o : Option (RegOrMem w)} {d : RegOrMem w} {x : Operand w} {r : Reg64}
    {f live : Live} {l : Loc} {c1 x1} (h0 : o.getD d = .reg (.low r w)) (hc : live.cf = false) (ho : live.of = false)
    (hw : isWide w = false) (h1 : fetch lab TD d = some l) (h2 : fetchSrc lab x = some (c1, x1)) {s : XData} {a : AState}
    (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.imul o d x) s) :
    Sim A lab Rd Wr live (.imul o d x)
      (c1 ++ l.code ++ [.alu .mul .W32 TD (.reg l.reg) x1, .bfi (gpr r) (.reg TD) (half w)]) s a := by
  have next := @imul_next A lab w o d x r h0 (fetch_ok h1) (fetchSrc_ok h2) s
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨q1, q2, _⟩ := next hL _ _ _ _ _ _ _ hx
  obtain ⟨a1, k1, k2, k3, k4, k5⟩ := fetchSrc_steps (Wr := Wr) h2 hr q2
  have hr1 := hr.keep (k3.mono (by simp)) k4
  obtain ⟨a2, j1, j2, j3, j4, j5, _⟩ := fetch_steps (Wr := Wr) h1 (by decide) hr1 q1 (by simp)
  have i2 : (a2.get x1).setWidth w.bits = opVal A s x := (congrArg _ (k5.keep j3)).trans k2
  let v := rmVal A s d * opVal A s x
  let ov := v.signed != (rmVal A s d).signed * (opVal A s x).signed
  let a3 := (M.alu .mul .W32 TD (.reg l.reg) x1).exec A a2
  have e3 : a3.reg TD = ((a2.reg l.reg).setWidth 32 * (a2.get x1).setWidth 32).setWidth 64 := set_same ..
  have hk : Keep scr a a3 := ((k3.mono (by simp)).trans (j3.mono (by simp))).trans (Keep.set _ _ _ (by simp))
  have hres : resReg (.reg (.low r w) : RegOrMem w) = TD := by simp [resReg, hw]
  obtain ⟨a4, m1, m2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live)
    (s := { s with status := openSt a3.fl ov ov }) (d := (.reg (.low r w) : RegOrMem w)) (m := none) (e := [.bfi (gpr r) (.reg TD) (half w)])
    (by cases w <;> first | (cases hw; done) | rfl)
    ⟨fun q _ => (hk.reg _ (gpr_scr q)).trans (hr.reg q), hk.mem.trans hr.mem, hr.df⟩ (fun _ h => by cases h) trivial (v := v) (by
      rw [Res, if_neg (by simp [hw]), hres, e3, low_mul _ _ _ (by cases w <;> first | (cases hw; done) | decide)]
      exact congr (congrArg _ j2) i2) (frel_open hc ho a3.fl ov ov)
  refine ⟨_, a4, (k1.append j1).append (steps_exec rfl m1), m2, fun hL Rd Wr Ex post p nx jmp h => ?_⟩
  obtain ⟨_, _, h⟩ := next hL _ _ _ _ _ _ _ h
  obtain ⟨st, rfl, h⟩ := h a3.fl
  exact h

end X86Arm
