import X86Arm.Ops2
import X86Arm.Narrow

/-!
# `adc`, `sbb`, `inc`, `dec`, `neg` and `xchg` of 8 and of 16 bits

The operands are moved to the top of 32 bits, where AArch64 sets the flags as x86-64 does, and the result back down.
-/

namespace X86Arm

open Kraken (Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined ShiftCountExpr)

attribute [local instance] addr64

variable {A : String → Int64} {lab : String → Bool} {Rd Wr : Nat → Prop}

/-! ## Numbers at the top of 32 bits -/

theorem narrow_up {w : Width} (hw : isWide w = false) : w.bits = 8 ∧ (up w).val = 24 ∨ w.bits = 16 ∧ (up w).val = 16 := by
  cases w <;> first | (cases hw; done) | exact .inl ⟨rfl, rfl⟩ | exact .inr ⟨rfl, rfl⟩

theorem lsl_top {w : Width} (hw : isWide w = false) (X : BitVec 64) :
    (((X.setWidth 32 <<< (up w).val).setWidth 64).setWidth 32).toNat = 2 ^ (up w).val * (X.setWidth w.bits).toNat := by
  cases w
  · show (((X.setWidth 32 <<< 24).setWidth 64).setWidth 32).toNat = 2 ^ 24 * (X.setWidth 8).toNat
    exact up8 X
  · show (((X.setWidth 32 <<< 16).setWidth 64).setWidth 32).toNat = 2 ^ 16 * (X.setWidth 16).toNat
    exact up16 X
  · cases hw
  · cases hw

theorem lsr_top {n k : Nat} (h : n = 8 ∧ k = 24 ∨ n = 16 ∧ k = 16) {R : BitVec 32} {r : BitVec n} (hR : R.toNat / 2 ^ k = r.toNat) :
    ((((R.setWidth 64).setWidth 32) >>> k).setWidth 64).setWidth n = r := by
  apply BitVec.eq_of_toNat_eq
  have h1 := R.isLt
  have h2 := r.isLt
  simp only [BitVec.toNat_setWidth, BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> omega

theorem div_top {k : Nat} {x y : Nat} (h : x = 2 ^ k * y) : x / 2 ^ k = y := by
  rw [h, Nat.mul_div_cancel_left _ (Nat.two_pow_pos k)]

/-- A subtraction with a borrow at the top of 32 bits. The zero flag is not among them: below the result are ones. -/
theorem top_sbc {n k : Nat} (h : n = 8 ∧ k = 24 ∨ n = 16 ∧ k = 16) {X Y : BitVec 32} {x y : BitVec n}
    (hX : X.toNat = 2 ^ k * x.toNat) (hY : Y.toNat = 2 ^ k * y.toNat) (c : Bool) :
    (X - Y - BitVec.ofNat 32 (!c).toNat).toNat / 2 ^ k = (x - y - BitVec.ofNat n (!c).toNat).toNat ∧
    (sbcFlags X Y c).n = (sbcFlags x y c).n ∧ (sbcFlags X Y c).c = (sbcFlags x y c).c ∧
    (sbcFlags X Y c).v = (sbcFlags x y c).v := by
  have h1 := x.isLt
  have h2 := y.isLt
  have e1 : (X - Y - BitVec.ofNat 32 (!c).toNat).toNat / 2 ^ k = (x - y - BitVec.ofNat n (!c).toNat).toNat := by
    simp only [BitVec.toNat_sub, BitVec.toNat_ofNat, hX, hY]
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> cases c <;> simp <;> omega
  have hR := (X - Y - BitVec.ofNat 32 (!c).toNat).isLt
  have hr := (x - y - BitVec.ofNat n (!c).toNat).isLt
  have e2 : (X - Y - BitVec.ofNat 32 (!c).toNat).msb = (x - y - BitVec.ofNat n (!c).toNat).msb := by
    rw [BitVec.msb_eq_decide, BitVec.msb_eq_decide, decide_eq_decide]
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> omega
  refine ⟨e1, e2, ?_, ?_⟩
  · show decide _ = decide _
    rw [decide_eq_decide, hX, hY]
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> cases c <;> simp <;> omega
  · show decide _ = decide _
    rw [decide_eq_decide]
    have e3 : (X - Y - BitVec.ofNat 32 (!c).toNat).toNat =
        (2 ^ 32 - (!c).toNat + (2 ^ 32 - Y.toNat + X.toNat) % 2 ^ 32) % 2 ^ 32 := by
      simp only [BitVec.toNat_sub, BitVec.toNat_ofNat]; cases c <;> simp
    simp only [BitVec.toInt_eq_toNat_cond]
    generalize (X - Y - BitVec.ofNat 32 (!c).toNat).toNat = R at *
    generalize (x - y - BitVec.ofNat n (!c).toNat).toNat = r at *
    rw [hX, hY] at *
    generalize x.toNat = x at *
    generalize y.toNat = y at *
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> cases c <;> simp only [Bool.not_true, Bool.not_false, Bool.toNat_true,
      Bool.toNat_false] at * <;> (split <;> split <;> split <;> split <;> split <;> split <;> omega)

/-! ## `sbb` -/

theorem sbbNarrow_steps {w : Width} (hw : isWide w = false) {d : XReg} {b a : XRegOrXzr} (ha : a ≠ .reg T1) {t : AState}
    {u v : w.type} (hu : (t.get b).setWidth w.bits = u) (hv : (t.get a).setWidth w.bits = v) :
    ∃ t', Steps A Rd Wr (sbbNarrow w d b a) t t' ∧ Res w (u - v - BitVec.ofNat w.bits (!t.fl.c).toNat) (t'.reg d) ∧
      Keep [d, TD, T1, T2] t t' ∧ t'.fl.n = (sbcFlags u v t.fl.c).n ∧ t'.fl.c = (sbcFlags u v t.fl.c).c ∧
      t'.fl.v = (sbcFlags u v t.fl.c).v := by
  subst hu hv
  let t1 := (M.lsli .W32 T1 b (up w)).exec A t
  let t2 := (M.lsli .W32 T2 a (up w)).exec A t1
  have hX : ((t2.reg T1).setWidth 32).toNat = 2 ^ (up w).val * ((t.get b).setWidth w.bits).toNat := by
    show ((((t1.set T2 _).reg T1)).setWidth 32).toNat = _
    rw [set_other _ _ (by decide)]
    show (((t.set T1 _).reg T1).setWidth 32).toNat = _
    rw [set_same]
    exact lsl_top hw _
  have hY : ((t2.reg T2).setWidth 32).toNat = 2 ^ (up w).val * ((t.get a).setWidth w.bits).toNat := by
    show ((((t1.set T2 _).reg T2)).setWidth 32).toNat = _
    rw [set_same, ← get_other t _ ha]
    exact lsl_top hw _
  have hc : t2.fl.c = t.fl.c := rfl
  obtain ⟨h1, h2, h3, h4⟩ := top_sbc (narrow_up hw) hX hY t.fl.c
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl))), ?_, ?_, h2, h3, h4⟩
  · rw [Res, if_neg (by simp [hw])]
    refine (congrArg _ (set_same ..)).trans ?_
    refine Eq.trans ?_ (lsr_top (narrow_up hw) h1)
    refine congrArg (fun z : BitVec 64 => (((z.setWidth 32) >>> (up w).val).setWidth 64).setWidth w.bits) ?_
    exact set_same ..
  · exact (((Keep.set _ _ _ (by simp)).trans (Keep.set _ _ _ (by simp))).trans
      ((Keep.flags ..).trans (Keep.set _ _ _ (by simp)))).trans (Keep.set _ _ _ (by simp))

theorem sbb_cf {n : Nat} (b a : BitVec n) (c : Bool) (hn : n = 8 ∨ n = 16) : (sbcFlags b a (!c)).c = !(sbbSt b a c).cf := by
  have h1 := b.isLt
  have h2 := a.isLt
  show decide (a.toNat + (!!c).toNat ≤ b.toNat) = !((b - a - BitVec.ofNat n c.toNat).unsigned != b.unsigned - a.unsigned - (c.toNat : Int))
  rw [Bool.eq_iff_iff]
  rcases hn with rfl | rfl <;> cases c <;> simp [BitVec.toNat_sub, BitVec.unsigned] at * <;> omega

theorem sbb_of {n : Nat} (b a : BitVec n) (c : Bool) : (sbcFlags b a (!c)).v = (sbbSt b a c).of := by
  show decide _ = _
  rw [Bool.not_not, Bool.eq_iff_iff]
  simp [sbbSt, Kraken.X64.StatusFlags.from_result, BitVec.signed]

theorem narrow_bits {w : Width} (hw : isWide w = false) : w.bits = 8 ∨ w.bits = 16 := by
  cases w <;> first | (cases hw; done) | exact .inl rfl | exact .inr rfl

theorem sbbNarrow_sim {w : Width} {d : RegOrMem w} {x : Operand w} {f live : Live} {l : Loc} {c1 x1 e}
    (hc : f.cf = true) (hw : isWide w = false) (hz : live.zf = false)
    (h1 : fetch lab TD d = some l) (h2 : fetchSrc lab x = some (c1, x1)) (h4 : writeBack d l.mem = some e)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.sbb d x) s) :
    Sim A lab Rd Wr live (.sbb d x) (c1 ++ l.code ++ sbbNarrow w (resReg d) (.reg l.reg) x1 ++ e) s a := by
  have hd := fetch_ok h1
  have hs := fetchSrc_ok h2
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → Effects) (jmp : Int64 → XData → Effects),
      AllP Rd Wr Ex post (Operation.interp (.sbb d x) p s next jmp) → OpRd A Rd s x ∧ RmRd A Rd s d ∧ RmWr A Wr s d ∧
        AllP Rd Wr Ex post (next (rmSet A { s with status := sbbSt (rmVal A s d) (opVal A s x) s.status.cf } d
          (rmVal A s d - opVal A s x - BitVec.ofNat w.bits s.status.cf.toNat))) := by
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd, allP_set hL hd, rmWr_status] at h
    exact h
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨q1, q2, q3, _⟩ := next hL _ _ _ _ _ _ _ hx
  obtain ⟨a', i1, i2⟩ := two_steps (live := live) (k := sbbNarrow w (resReg d) (.reg l.reg) x1) h1 h2 h4 hr q1 q2 q3
    (v := rmVal A s d - opVal A s x - BitVec.ofNat w.bits s.status.cf.toNat)
    (st := sbbSt (rmVal A s d) (opVal A s x) s.status.cf) (by
      intro b hf _ o2 v1 v2
      obtain ⟨b', m1, m2, m3, m4, m5, m6⟩ := sbbNarrow_steps (A := A) (Rd := Rd) (Wr := Wr) hw (d := resReg d) o2.1 v1 v2
      rw [hf.c hc] at m2 m4 m5 m6
      rw [Bool.not_not] at m2
      refine ⟨b', m1, m2, m3, fun _ => m5.trans (sbb_cf _ _ _ (narrow_bits hw)), fun h => by simp [hz] at h, fun _ => ?_,
        fun _ => m6.trans (sbb_of ..)⟩
      rw [m4]
      show (_ : BitVec _).msb = _
      rw [Bool.not_not]; rfl)
  exact ⟨_, a', i1, i2, fun hL Rd Wr Ex post p nx jmp h => (next hL _ _ _ _ _ _ _ h).2.2.2⟩

/-! ## `adc`: the subtraction of the complement -/

theorem adc_sbb {n : Nat} (b a : BitVec n) (c : Bool) (hn : n = 8 ∨ n = 16) :
    b - ~~~a - BitVec.ofNat n (!c).toNat = a + b + BitVec.ofNat n c.toNat ∧
    (sbcFlags b (~~~a) c).c = (adcSt b a c).cf ∧ (sbcFlags b (~~~a) c).v = (adcSt b a c).of := by
  have h1 := b.isLt
  have h2 := a.isLt
  have e : b - ~~~a - BitVec.ofNat n (!c).toNat = a + b + BitVec.ofNat n c.toNat := by
    apply BitVec.eq_of_toNat_eq
    rcases hn with rfl | rfl <;> cases c <;> simp [BitVec.toNat_sub, BitVec.toNat_add, BitVec.toNat_not] at * <;> omega
  refine ⟨e, ?_, ?_⟩
  · show decide _ = ((a + b + BitVec.ofNat n c.toNat).unsigned != a.unsigned + b.unsigned + (c.toNat : Int))
    rw [Bool.eq_iff_iff]
    rcases hn with rfl | rfl <;> cases c <;> simp [BitVec.toNat_add, BitVec.toNat_not, BitVec.unsigned] at * <;> omega
  · show decide ((b - ~~~a - BitVec.ofNat n (!c).toNat).toInt ≠ _) = ((a + b + BitVec.ofNat n c.toNat).signed != a.signed + b.signed + (c.toNat : Int))
    rw [e, Bool.eq_iff_iff]
    simp only [BitVec.signed, bne_iff_ne, decide_eq_true_eq, ne_eq]
    generalize (a + b + BitVec.ofNat n c.toNat).toInt = r
    have : (~~~a).toInt = - a.toInt - 1 := by
      simp only [BitVec.toInt_eq_toNat_cond, BitVec.toNat_not]
      rcases hn with rfl | rfl <;> split <;> split <;> omega
    rw [this]
    cases c <;> simp <;> omega

theorem adcNarrow_sim {w : Width} {d : RegOrMem w} {x : Operand w} {f live : Live} {l : Loc} {c1 x1 e}
    (hc : f.cf = true) (hw : isWide w = false) (hz : live.zf = false) (hl : live.addOk = true)
    (h1 : fetch lab TD d = some l) (h2 : fetchSrc lab x = some (c1, x1)) (h4 : writeBack d l.mem = some e)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.adc d x) s) :
    Sim A lab Rd Wr live (.adc d x) (c1 ++ l.code ++ adcNarrow w live (resReg d) (.reg l.reg) x1 ++ e) s a := by
  have hd := fetch_ok h1
  have hs := fetchSrc_ok h2
  have next : ∀ [L : Labels], Agree A lab L → ∀ (Rd Wr : Nat → Prop) (Ex : Std.Rco Int64 → Prop)
      (post : Kraken.X64.MachineState → Prop) (p : Std.Rco Int64) (next : XData → Effects) (jmp : Int64 → XData → Effects),
      AllP Rd Wr Ex post (Operation.interp (.adc d x) p s next jmp) → OpRd A Rd s x ∧ RmRd A Rd s d ∧ RmWr A Wr s d ∧
        AllP Rd Wr Ex post (next (rmSet A { s with status := adcSt (rmVal A s d) (opVal A s x) s.status.cf } d
          (opVal A s x + rmVal A s d + BitVec.ofNat w.bits s.status.cf.toNat))) := by
    intro L hL Rd Wr Ex post p next jmp h
    simp only [Operation.interp, allP_op hL hs, allP_rm hL hd, allP_set hL hd, rmWr_status] at h
    exact h
  obtain ⟨L, hL, Ex, post, p, nx, jmp, hx⟩ := hx
  obtain ⟨q1, q2, q3, _⟩ := next hL _ _ _ _ _ _ _ hx
  obtain ⟨a', i1, i2⟩ := two_steps (live := live) (k := adcNarrow w live (resReg d) (.reg l.reg) x1) h1 h2 h4 hr q1 q2 q3
    (v := opVal A s x + rmVal A s d + BitVec.ofNat w.bits s.status.cf.toNat)
    (st := adcSt (rmVal A s d) (opVal A s x) s.status.cf) (by
      intro b hf o1 o2 v1 v2
      obtain ⟨b1, m1, m2, m3⟩ := flipC_steps (A := A) (Rd := Rd) (Wr := Wr) b
      rw [hf.c hc, Bool.not_not] at m3
      rw [← o1.keep m2 (by simp)] at v1
      rw [← o2.keep m2 (by simp)] at v2
      let b2 := (M.alu .eor .W32 T2 x1 (.reg T2)).exec A (b1.set T2 (-1))
      have hb2 : b2 = b1.set T2 ((((b1.get x1).setWidth 32 ^^^ (-1 : BitVec 64).setWidth 32).setWidth 64)) := by
        have e : (b1.set T2 (-1)).get x1 = b1.get x1 := get_other _ _ o2.2
        have : b2 = (b1.set T2 (-1)).set T2 (((((b1.set T2 (-1)).get x1).setWidth 32 ^^^
          ((b1.set T2 (-1)).reg T2).setWidth 32)).setWidth 64) := rfl
        rw [this, e, set_same]
        exact set_set ..
      have k2 : Steps A Rd Wr (loadImm T2 (-1) ++ [.alu .eor .W32 T2 x1 (.reg T2)]) b1 b2 :=
        (loadImm_steps _ _ _).append (steps_one _ rfl)
      have hk2 : Keep [T2] b1 b2 := hb2 ▸ Keep.set _ _ _ (by simp)
      have hf2 : b2.fl.c = s.status.cf := m3
      have v1' : (b2.get (.reg l.reg)).setWidth w.bits = rmVal A s d := by rw [o1.keep hk2 (by simp)]; exact v1
      have v2' : (b2.get (.reg T2)).setWidth w.bits = ~~~(opVal A s x) := by
        rw [get_reg, hb2, set_same, ← v2]
        generalize b1.get x1 = X
        cases w <;> first
          | (cases hw; done)
          | (show ((X.setWidth 32 ^^^ 0xffffffff#32).setWidth 64).setWidth _ = ~~~(X.setWidth _)
             apply BitVec.eq_of_getLsbD_eq
             intro i hi
             have h32 : i < 32 := Nat.lt_of_lt_of_le hi (by decide)
             have ho : (0xffffffff#32).getLsbD i = true := by
               rw [show (0xffffffff#32) = BitVec.allOnes 32 from rfl, BitVec.getLsbD_allOnes]; simpa using h32
             simp only [BitVec.getLsbD_setWidth, BitVec.getLsbD_xor, BitVec.getLsbD_not, ho]
             grind)
      obtain ⟨b3, n1, n2, n3, n4, n5, n6⟩ := sbbNarrow_steps (A := A) (Rd := Rd) (Wr := Wr) hw (d := resReg d)
        (a := .reg T2) (by decide) v1' v2'
      rw [hf2] at n2 n4 n5 n6
      obtain ⟨y1, y2, y3⟩ := adc_sbb (rmVal A s d) (opVal A s x) s.status.cf (narrow_bits hw)
      have y4 : (sbcFlags (rmVal A s d) (~~~(opVal A s x)) s.status.cf).n = (adcSt (rmVal A s d) (opVal A s x) s.status.cf).sf :=
        congrArg BitVec.msb y1
      rw [y1] at n2
      obtain ⟨b4, z1, z2, z3⟩ : ∃ t, Steps A Rd Wr (if live.cf = true then flipC else []) b3 t ∧ Keep [T1] b3 t ∧
          FRel live (adcSt (rmVal A s d) (opVal A s x) s.status.cf) t.fl := by
        by_cases h : live.cf = true
        · rw [if_pos h]
          obtain ⟨t, r1, r2, r3⟩ := flipC_steps (A := A) (Rd := Rd) (Wr := Wr) b3
          simp only [Live.addOk, h, Bool.not_true, Bool.false_or, Bool.and_eq_true, Bool.not_eq_true'] at hl
          obtain ⟨⟨l1, l2⟩, l3⟩ := hl
          exact ⟨t, r1, r2, fun _ => by rw [r3, n5, y2], fun h => by simp [l1] at h, fun h => by simp [l2] at h,
            fun h => by simp [l3] at h⟩
        · rw [if_neg h]
          exact ⟨b3, rfl, Keep.refl .., fun h' => absurd h' h, fun h => by simp [hz] at h, fun _ => n4.trans y4,
            fun _ => n6.trans y3⟩
      refine ⟨b4, ?_, ?_, ?_, z3⟩
      · have := (m1.append (k2.append n1)).append z1
        simpa [adcNarrow] using this
      · rw [z2.reg _ (by simpa using (resReg_ne d).1)]; exact n2
      · exact (((m2.mono (by simp)).trans (hk2.mono (by simp))).trans n3).trans (z2.mono (by simp)))
  exact ⟨_, a', i1, i2, fun hL Rd Wr Ex post p nx jmp h => (next hL _ _ _ _ _ _ _ h).2.2.2⟩

/-! ## `inc`, `dec` and `neg` -/

theorem stepNarrow_steps {op : Bin} (ho : op = .add ∨ op = .sub) {w : Width} (hw : isWide w = false) {d : XReg} {r : XRegOrXzr}
    {t : AState} {u : w.type} (hu : (t.get r).setWidth w.bits = u) :
    ∃ t', Steps A Rd Wr (stepNarrow op w d r) t t' ∧ Res w (op.val u 1) (t'.reg d) ∧ Keep [d, TD, T1, T2] t t' ∧
      t'.fl = if op = .add then addFl u 1 else subFl u 1 := by
  subst hu
  let t1 := (M.lsli .W32 T1 r (up w)).exec A t
  let t2 := (M.movz T2 1 0).exec A t1
  let t3 := (M.lsli .W32 T2 (.reg T2) (up w)).exec A t2
  have e2 : t2 = t1.set T2 1 := (exec_movz ..).trans (congrArg _ (by decide))
  have hX : ((t3.reg T1).setWidth 32).toNat = 2 ^ (up w).val * ((t.get r).setWidth w.bits).toNat := by
    show (((t2.set T2 _).reg T1).setWidth 32).toNat = _
    rw [set_other _ _ (by decide), e2, set_other _ _ (by decide)]
    show (((t.set T1 _).reg T1).setWidth 32).toNat = _
    rw [set_same]
    exact lsl_top hw _
  have hY : ((t3.reg T2).setWidth 32).toNat = 2 ^ (up w).val * ((1 : BitVec 64).setWidth w.bits).toNat := by
    show (((t2.set T2 _).reg T2).setWidth 32).toNat = _
    rw [set_same, ← lsl_top hw]
    have : t2.reg T2 = 1 := by rw [e2, set_same]
    show (((((t2.reg T2).setWidth 32) <<< (up w).val).setWidth 64).setWidth 32).toNat = _
    rw [this]
  have h1 : (1 : BitVec 64).setWidth w.bits = 1 := by cases w <;> rfl
  rw [h1] at hY
  have hn := narrow_up hw
  have k : Keep [d, TD, T1, T2] t t3 := ((Keep.set _ _ _ (by simp)).trans (e2 ▸ Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp))
  rcases ho with rfl | rfl
  · obtain ⟨f1, f2, f3, f4⟩ := top_adds hn hX hY
    refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl)))), ?_, ?_, ?_⟩
    · rw [Res, if_neg (by simp [hw])]
      refine (congrArg _ (set_same ..)).trans ?_
      refine Eq.trans ?_ ((lsr_top hn (r := (t.get r).setWidth w.bits + 1) (div_top (top_add hn hX hY))).trans (BitVec.add_comm ..))
      refine congrArg (fun z : BitVec 64 => (((z.setWidth 32) >>> (up w).val).setWidth 64).setWidth w.bits) ?_
      exact set_same ..
    · exact k.trans (((Keep.flags ..).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)))
    · exact (arm_adds ((t3.reg T1).setWidth 32) ((t3.reg T2).setWidth 32)).trans
        (congr (congr (congr (congrArg Kraken.AArch64.StatusFlags.mk f1) f2) f3) f4)
  · obtain ⟨f1, f2, f3, f4⟩ := top_subs hn hX hY
    refine ⟨_, steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_exec rfl (steps_one _ rfl)))), ?_, ?_, ?_⟩
    · rw [Res, if_neg (by simp [hw])]
      refine (congrArg _ (set_same ..)).trans ?_
      refine Eq.trans ?_ (lsr_top hn (r := (t.get r).setWidth w.bits - 1) (div_top (top_sub hn hX hY)))
      refine congrArg (fun z : BitVec 64 => (((z.setWidth 32) >>> (up w).val).setWidth 64).setWidth w.bits) ?_
      exact set_same ..
    · exact k.trans (((Keep.flags ..).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)))
    · exact (arm_subs ((t3.reg T1).setWidth 32) ((t3.reg T2).setWidth 32)).trans
        (congr (congr (congr (congrArg Kraken.AArch64.StatusFlags.mk f1) f2) f3) f4)

theorem one_narrow {w : Width} (hw : isWide w = false) : (1 : BitVec w.bits).signed = 1 := by
  cases w <;> first | (cases hw; done) | decide

theorem incNarrow_sim {w : Width} {d : RegOrMem w} {f live : Live} {c} (hw : isWide w = false) (hl : live.cf = false)
    (h : unary lab d (fun x a => some (stepNarrow .add w x a)) = some c)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.inc d) s) : Sim A lab Rd Wr live (.inc d) c s a := by
  refine unary_sim h hr hx (inc_un (unary_ok h) s) fun k r b hk hb ho hv => ?_
  cases hk
  obtain ⟨t, k1, k2, k3, k4⟩ := stepNarrow_steps (A := A) (Rd := Rd) (Wr := Wr) (.inl rfl) hw (d := resReg d) (r := .reg r) hv
  refine ⟨t, k1, ?_, k3, ?_⟩
  · rw [show rmVal A s d + 1 = Bin.add.val (rmVal A s d) 1 from BitVec.add_comm ..]; exact k2
  · rw [k4, if_pos rfl]
    refine ⟨fun h => by simp [hl] at h, fun _ => rfl, fun _ => rfl, fun _ => ?_⟩
    show _ = (_ != _ + 1)
    rw [← one_narrow hw, add_signed]; rfl

theorem decNarrow_sim {w : Width} {d : RegOrMem w} {f live : Live} {c} (hw : isWide w = false) (hl : live.cf = false)
    (h : unary lab d (fun x a => some (stepNarrow .sub w x a)) = some c)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.dec d) s) : Sim A lab Rd Wr live (.dec d) c s a := by
  refine unary_sim h hr hx (dec_un (unary_ok h) s) fun k r b hk hb ho hv => ?_
  cases hk
  obtain ⟨t, k1, k2, k3, k4⟩ := stepNarrow_steps (A := A) (Rd := Rd) (Wr := Wr) (.inr rfl) hw (d := resReg d) (r := .reg r) hv
  refine ⟨t, k1, k2, k3, ?_⟩
  rw [k4, if_neg (by decide)]
  refine ⟨fun h => by simp [hl] at h, fun _ => rfl, fun _ => rfl, fun _ => ?_⟩
  show _ = (_ != _ - 1)
  rw [← one_narrow hw, sub_signed]; rfl

theorem negNarrow_sim {w : Width} {d : RegOrMem w} {f live : Live} {c} (hw : isWide w = false)
    (h : unary lab d (fun x a => some (negNarrow w x a)) = some c)
    {s : XData} {a : AState} (hr : Rel f s a) (hx : XRuns A lab Rd Wr (.neg d) s) : Sim A lab Rd Wr live (.neg d) c s a := by
  refine unary_sim h hr hx (neg_un (unary_ok h) s) fun k r b hk hb ho hv => ?_
  cases hk
  rw [← hv]
  let t1 := (M.lsli .W32 T1 (.reg r) (up w)).exec A b
  have hX : ((t1.reg T1).setWidth 32).toNat = 2 ^ (up w).val * ((b.reg r).setWidth w.bits).toNat := by
    show (((b.set T1 _).reg T1).setWidth 32).toNat = _
    rw [set_same]
    exact lsl_top hw _
  have hn := narrow_up hw
  have h0 : (0 : BitVec 32).toNat = 2 ^ (up w).val * (0 : BitVec w.bits).toNat := by simp
  obtain ⟨f1, f2, f3, f4⟩ := top_subs hn h0 hX
  refine ⟨_, steps_exec rfl (steps_exec rfl (steps_one _ rfl)), ?_, ?_, ?_⟩
  · rw [Res, if_neg (by simp [hw])]
    refine (congrArg _ (set_same ..)).trans ?_
    refine Eq.trans ?_ ((lsr_top hn (r := 0 - (b.reg r).setWidth w.bits) (div_top (top_sub hn h0 hX))).trans (BitVec.zero_sub ..))
    refine congrArg (fun z : BitVec 64 => (((z.setWidth 32) >>> (up w).val).setWidth 64).setWidth w.bits) ?_
    exact set_same ..
  · exact (Keep.set _ _ _ (by simp)).trans (((Keep.flags ..).trans (Keep.set _ _ _ (by simp))).trans (Keep.set _ _ _ (by simp)))
  · refine cast (congrArg (FRel live _) ?_) (neg_frel live ((b.reg r).setWidth w.bits))
    exact Eq.symm ((arm_subs (0 : BitVec 32) ((t1.reg T1).setWidth 32)).trans
      (congr (congr (congr (congrArg Kraken.AArch64.StatusFlags.mk f1) f2) f3) f4))

/-! ## `xchg` of registers -/

theorem writeBack_keep {w : Width} {r : Reg w} {e} (h : writeBack (.reg r) none = some e) {a b : AState}
    (hs : Steps A Rd Wr e a b) : b.reg TS = a.reg TS := by
  have n (q : Reg64) : TS ≠ gpr q := fun h => gpr_ne q (x := TS) (by simp) h.symm
  unfold writeBack at h
  split at h
  · split at h <;> cases h
    · obtain ⟨_, rfl, rfl⟩ := hs; exact set_other _ _ (n _)
    · obtain ⟨_, rfl, rfl⟩ := hs; exact set_other _ _ (n _)
    · cases hs; rfl
  · cases h; obtain ⟨_, rfl, rfl⟩ := hs; exact set_other _ _ (n _)
  · rename_i h1 h2; cases h2
  · cases h

theorem xchgNarrow_sim {w : Width} (hw : isWide w = false) {r q : Reg w} {f live : Live} (hl : live.sub f = true) {c}
    (h : xchgNarrow lab r q = some c) {s : XData} {a : AState} (hr : Rel f s a) :
    Sim A lab Rd Wr live (.xchg (.reg r) q) c s a := by
  simp only [xchgNarrow, Option.bind_eq_bind, Option.bind_eq_some_iff, Option.some.injEq] at h
  obtain ⟨x, h1, y, h2, e1, h3, e2, h4, rfl⟩ := h
  have hres (p : Reg w) : resReg (.reg p : RegOrMem w) = TD := by
    cases p <;> first | rfl | (cases w <;> first | rfl | cases hw)
  have mv (d n : XReg) (a : AState) : (M.alu .orr .W64 d .XZR (.reg n)).exec A a = a.set d (a.reg n) := by
    show a.set d _ = _
    simp [Alu.eval, AState.gw]
  have res {v : w.type} {z : BitVec 64} (h : z.setWidth w.bits = v) : Res w v z := by rw [Res, if_neg (by simp [hw])]; exact h
  obtain ⟨a1, k1, k2, k3, k4, _⟩ := fetch_steps (Rd := Rd) (Wr := Wr) h1 (by decide) hr trivial (by simp)
  let a2 := a1.set TS (a1.reg x.reg)
  have hr2 : Rel f s a2 := hr.keep ((k3.mono (by simp)).trans (Keep.set _ _ _ (by simp))) k4
  obtain ⟨a3, i1, i2, i3, i4, _⟩ := fetch_steps (Rd := Rd) (Wr := Wr) h2 (by decide) hr2 trivial (by simp)
  let a4 := a3.set TD (a3.reg y.reg)
  have hr4 : Rel f s a4 := hr2.keep ((i3.mono (by simp)).trans (Keep.set _ _ _ (by simp))) i4
  have t4 : (a4.reg TS).setWidth w.bits = s.regs.get r := by
    rw [set_other _ _ (by decide), i3.reg _ (by simp), set_same]; exact k2
  have v4 : (a4.reg TD).setWidth w.bits = s.regs.get q := by rw [set_same]; exact i2
  obtain ⟨a5, m1, m2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live) h3 (a := a4)
    ⟨fun p _ => hr4.reg p, hr4.mem, hr4.df⟩ (fun _ h => by cases h) trivial (v := s.regs.get q)
    (by rw [hres]; exact res v4) (hr4.fl.sub hl)
  let a6 := a5.set TD (a5.reg TS)
  have hr6 := m2.keep (b := a6) (Keep.set _ _ _ (by simp)) rfl
  obtain ⟨a7, n1, n2⟩ := writeBack_steps (A := A) (Rd := Rd) (Wr := Wr) (live := live) h4 (a := a6)
    ⟨fun p _ => hr6.reg p, hr6.mem, hr6.df⟩ (fun _ h => by cases h) trivial (v := s.regs.get r)
    (by rw [hres, set_same, writeBack_keep h3 m1]; exact res t4) hr6.fl
  refine ⟨_, a7, ?_, n2, fun hL Rd Wr Ex post p next jmp h => h⟩
  have st (d n : XReg) (a : AState) : Steps A Rd Wr [.alu .orr .W64 d .XZR (.reg n)] a (a.set d (a.reg n)) :=
    mv d n a ▸ steps_one _ rfl
  exact (((((k1.append (st ..)).append i1).append (st ..)).append m1).append (st ..)).append n1

end X86Arm
