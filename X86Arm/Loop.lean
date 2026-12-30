import X86Arm.Control

/-!
# `rep movs` and `rep stos`

One x86-64 instruction is a loop here, and so is its code: a block with two jumps in it. The number of rounds is fixed at
the start on both sides, and the proof goes by induction on it.
-/

namespace X86Arm

open Kraken (Program Layout WellFormedLayout Labels label!)
open Kraken.AArch64 (XReg XRegOrXzr RegWidth MemWidth)
open Kraken.X64 (Reg64 Reg Width AddrExpr RegOrMem Operand Operation Effects undefined)

attribute [local instance] addr64

section
variable {bs : List (List ADir)} [l : WellFormedLayout (Instr := AIns) (Const := Kraken.AArch64.ConstExpr) bs.flatten]
variable {Rd Wr : Nat → Prop} {Ex1 Ex2 : Std.Rco Int64 → Prop} {mid1 mid2 : Kraken.X64.MachineState → Prop}

/-- The address of the `j`th of some instructions of four bytes. -/
theorem addr_four (h4 : Four bs.flatten) {i j : Nat} (hq : ∀ k < j, ∃ x, (arm bs)[i + k]? = some (.instr x)) :
    (arm bs).toExecutable.addrOf (i + j) = (arm bs).toExecutable.addrOf i + .ofNat (4 * j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    obtain ⟨x, hx⟩ := hq j (by omega)
    have z : l.size (i + j) = 4 := by unfold Layout.size; rw [hx]; exact h4 _ _ hx
    have hc : (arm bs).toExecutable.program[i + j]? = some {directive := .instr x, size := l.size (i + j)} := by
      rw [Layout.apply_getElem?, hx]; rfl
    rw [← Nat.add_assoc, Kraken.Executable.addrOf_succ _ hc, ih fun k hk => hq k (by omega)]
    show _ + Int64.ofNat _ + Int64.ofNat (l.size (i + j)) = _
    rw [z, Int64.add_assoc, ← Int64.ofNat_add, show 4 * j + 4 = 4 * (j + 1) by omega]

/-- What the jumps in the loop read. -/
theorem count_val (t : AData) {v : BitVec 64} (h : (abs t).reg (gpr .rcx) = v) :
    t.regs.getRegOrZr (xr .W64 (gpr .rcx)) = v := by
  letI : Labels := ⟨fun _ => none⟩
  exact (getZr t .W64 (.reg (gpr .rcx))).trans ((gw64 ..).trans h)

/-- **The loop** from the start of a round, with `n + 1` rounds to go. -/
theorem loop_next (h4 : Four bs.flatten) {step c} (hc : Round (@Labels.label! (arm bs).toExecutable.labels) step c)
    (hk : c.all M.keepsFlags = true) {i : Nat} (hq : ∀ j m, (c ++ [.subi (gpr .rcx) (gpr .rcx) 1 false])[j]? = some m → (arm bs)[i + j]? = some (.instr (.base m.arm)))
    (hb : (arm bs)[i + (c.length + 1)]? = some (ins (.CBNZ (xr _ (gpr .rcx)) (.int64 (-.ofNat (4 * (c.length + 1)))))))
    {f : Live} {nx1 nx2 : XData → Effects} (n : Nat) {s : XData} {t : VData} (hr : Rel f s (abs t.cpu))
    (hn : (s.regs.get64 .rcx).toNat = n + 1)
    (x1 : AllP Rd Wr Ex1 mid1 (Kraken.X64.MachineData.repeatString step (n + 1) s nx1))
    (x2 : AllP Rd Wr Ex2 mid2 (Kraken.X64.MachineData.repeatString step (n + 1) s nx2)) :
    ∃ s' t', Rel f s' (abs t'.cpu) ∧ t'.vec = t.vec ∧ t'.cpu.status = t.cpu.status ∧
      AllP Rd Wr Ex1 mid1 (nx1 s') ∧ AllP Rd Wr Ex2 mid2 (nx2 s') ∧
      ∀ post, RunA Rd Wr bs post ⟨t', (arm bs).toExecutable.addrOf (i + (c.length + 1) + 1)⟩ →
        RunA Rd Wr bs post ⟨t, (arm bs).toExecutable.addrOf i⟩ := by
  induction n using Nat.strongRecOn generalizing s t with
  | _ n ih =>
    simp only [Kraken.X64.MachineData.repeatString, stepString_eq] at x1 x2
    obtain ⟨s1, a1, i1, i2, i3, i4⟩ := hc hr x1
    have x1 := i4 _ _ _ _ _ x1
    have x2 := i4 _ _ _ _ _ x2
    let v : BitVec 64 := s1.regs.get64 .rcx + .ofInt 64 (-1)
    have hv : v.toNat = n := by
      show (s1.regs.get64 .rcx + .ofInt 64 (-1)).toNat = n
      rw [i3, BitVec.toNat_add, hn]
      have : (s.regs.get64 .rcx).toNat < 2 ^ 64 := (s.regs.get64 .rcx).isLt
      show (n + 1 + (2 ^ 64 - 1)) % 2 ^ 64 = n
      omega
    have e : (M.subi (gpr .rcx) (gpr .rcx) 1 false).exec (@Labels.label! (arm bs).toExecutable.labels) a1 =
        a1.set (gpr .rcx) v := by
      show a1.set _ (a1.reg _ - 1#64) = _
      rw [i2.reg]
      exact congrArg _ (BitVec.sub_eq_add_neg _ _)
    obtain ⟨t', ht, tv, r⟩ := run_steps (q := arm bs) (i := i) hq (i1.append (steps_one _ rfl))
    rw [e] at ht
    rw [List.length_append] at r
    have tf : t'.cpu.status = t.cpu.status := (congrArg AState.fl ht).trans (steps_flags hk i1)
    let s2 : XData := { s1 with regs := s1.regs.set64 .rcx v }
    have r2 : Rel f s2 (abs t'.cpu) := by
      rw [ht]
      refine ⟨fun q => ?_, i2.mem, i2.fl, i2.df⟩
      show _ = (s1.regs.set64 .rcx v).get64 q
      rw [xget_set]
      split
      · subst q; exact set_same ..
      · rename_i hq; rw [set_other _ _ fun h => hq (gpr_inj.mp h)]; exact i2.reg q
    have hval := count_val t'.cpu (v := v) (by rw [ht]; exact set_same ..)
    have st := fun post => stepA_at (q := arm bs) (Rd := Rd) (Wr := Wr) (post := post) (t := t') hb
    simp only [Kraken.AArch64.Instr.interp, Kraken.AArch64.Operation.interp, hval] at st
    match n, ih, hv, x1, x2 with
    | 0, _, hv, x1, x2 =>
      have h0 : (v != 0) = false := by
        rw [bne_eq_false_iff_eq]; exact BitVec.eq_of_toNat_eq hv
      simp only [h0, Bool.false_eq_true, if_false] at st
      exact ⟨s2, t', r2, tv, tf, x1, x2, fun post hp => r post (st post ⟨⟨_, _, hb, rfl⟩, hp⟩)⟩
    | n + 1, ih, hv, x1, x2 =>
      have h0 : (v != 0) = true := by
        rw [bne_iff_ne]; intro h; rw [h] at hv; simp at hv
      simp only [h0, if_true] at st
      obtain ⟨s', t2, j1, jv, jf, j2, j3, j4⟩ := ih n (by omega) r2 (by
        show ((s1.regs.set64 .rcx v).get64 .rcx).toNat = _
        rw [xget_set, if_pos rfl]; exact hv) x1 x2
      refine ⟨s', t2, j1, jv.trans tv, jf.trans tf, j2, j3, fun post hp => r post (st post ⟨⟨_, _, hb, rfl⟩, ?_⟩)⟩
      have back : (arm bs).toExecutable.addrOf (i + (c.length + 1)) + -Int64.ofNat (4 * (c.length + 1)) =
          (arm bs).toExecutable.addrOf i := by
        rw [addr_four h4 fun k hk => ⟨_, hq k _ (List.getElem?_eq_getElem (by simpa using hk))⟩]
        rw [Int64.add_assoc, Int64.add_right_neg, Int64.add_zero]
      show RunA Rd Wr bs post ⟨t', (arm bs).toExecutable.addrOf (i + (c.length + 1)) + -Int64.ofNat (4 * (c.length + 1))⟩
      rw [back]
      exact j4 post hp

/-- **`rep`**, where `repeatString step` is what the operation does. -/
theorem rep_next (h4 : Four bs.flatten) {p : List (Live × XDir)} {l1 l2 : Labels} {step c}
    (hc : Round (@Labels.label! (arm bs).toExecutable.labels) step c) (hk : c.all M.keepsFlags = true) {m : Nat} (hlt : m < p.length) {f : Live}
    (hf : (liveAt p (m + 1)).sub f = true) (hb : bs[m]? = some (repeated c)) {w : Width} {op : XOp w}
    (ho : keepsStatus op = true)
    {s : XData} {t : VData} (hr : RelV f s t)
    (e : ∀ [Labels] (p : Std.Rco Int64) (next jmp), Operation.interp op p s next jmp =
      Kraken.X64.MachineData.repeatString step (s.regs.get64 .rcx).toNat s next)
    (x1 : One l1 Rd Wr Ex1 mid1 (.instr (.base (.regular .W64 w op))) (ax p bs 1 m) (ax p bs 1 (m + 1)) s)
    (x2 : One l2 Rd Wr Ex2 mid2 (.instr (.base (.regular .W64 w op))) (ax p bs 2 m) (ax p bs 2 (m + 1)) s) :
    Next Rd Wr p bs mid1 mid2 t (aa bs m) := by
  have x1 := (letI := l1; op_quiet op x1.op)
  have x2 := (letI := l2; op_quiet op x2.op)
  rw [@e l1] at x1
  rw [@e l2] at x2
  have all : ∀ k < c.length + 3, ∃ x, (arm bs)[idx bs m + k]? = some (.instr x) := by
    intro k hk
    have hl : (repeated c).length = c.length + 3 := by simp [repeated]
    obtain ⟨x, hx⟩ : ∃ x, (repeated c)[k]? = some (.instr x) := by
      have hx := List.getElem?_eq_getElem (l := repeated c) (i := k) (by omega)
      have hy := List.mem_of_getElem? hx
      simp only [repeated, List.mem_cons, List.mem_append, List.mem_map, List.not_mem_nil, or_false] at hy
      rcases hy with h | ⟨m, _, h⟩ | h
      · exact ⟨_, hx.trans (congrArg some h)⟩
      · exact ⟨_, hx.trans (congrArg some h.symm)⟩
      · exact ⟨_, hx.trans (congrArg some h)⟩
    exact ⟨x, flatten_get hb hx⟩
  have h0 : (arm bs)[idx bs m]? = some (ins (.CBZ (xr _ (gpr .rcx)) (.int64 (.ofNat (4 * (c.length + 3)))))) :=
    flatten_get (j := 0) hb rfl
  have hq : ∀ j x, (c ++ [M.subi (gpr .rcx) (gpr .rcx) 1 false])[j]? = some x →
      (arm bs)[idx bs m + 1 + j]? = some (.instr (.base x.arm)) := by
    intro j x hj
    have hj' := (List.getElem?_eq_some_iff.mp hj).1
    rw [Nat.add_assoc, Nat.add_comm 1]
    refine flatten_get hb ?_
    show (((c ++ [M.subi (gpr .rcx) (gpr .rcx) 1 false]).map (fun m => Kraken.Directive.instr (AIns.base m.arm))) ++ _)[j]? = _
    rw [List.getElem?_append_left (by simpa using hj'), List.getElem?_map, hj]; rfl
  have h1 : (arm bs)[idx bs m + 1 + (c.length + 1)]? =
      some (ins (.CBNZ (xr _ (gpr .rcx)) (.int64 (-.ofNat (4 * (c.length + 1)))))) := by
    rw [Nat.add_assoc, Nat.add_comm 1]
    refine flatten_get hb ?_
    show (((c ++ [M.subi (gpr .rcx) (gpr .rcx) 1 false]).map (fun m => Kraken.Directive.instr (AIns.base m.arm))) ++ _)[c.length + 1]? = _
    rw [List.getElem?_append_right (by simp)]; simp
  have hi : idx bs (m + 1) = idx bs m + (c.length + 3) := by rw [idx_succ hb]; simp [repeated]
  have hval := count_val t.cpu (hr.rel.reg .rcx)
  have st := fun post => stepA_at (q := arm bs) (Rd := Rd) (Wr := Wr) (post := post) (t := t) h0
  simp only [Kraken.AArch64.Instr.interp, Kraken.AArch64.Operation.interp, hval] at st
  match hn : (s.regs.get64 .rcx).toNat with
  | 0 =>
    rw [hn] at x1 x2
    have hz : (s.regs.get64 .rcx == 0) = true := by
      rw [beq_iff_eq]; exact BitVec.eq_of_toNat_eq hn
    simp only [hz, if_true] at st
    refine ⟨_, s, t, _, _, _, .dir (m + 1) hlt, hr.weaken hf, (allP_quiet x1).2, (allP_quiet x2).2, fun post hp => st post ⟨⟨_, _, h0, rfl⟩, ?_⟩⟩
    show RunA Rd Wr bs post ⟨t, (arm bs).toExecutable.addrOf (idx bs m) + Int64.ofNat (4 * (c.length + 3))⟩
    rw [← addr_four h4 all, ← hi]
    exact hp
  | n + 1 =>
    rw [hn] at x1 x2
    have hz : (s.regs.get64 .rcx == 0) = false := by
      rw [beq_eq_false_iff_ne]; intro h; rw [h] at hn; simp at hn
    simp only [hz, Bool.false_eq_true, if_false] at st
    obtain ⟨s', t', j1, jv, jf, j2, j3, j4⟩ := loop_next h4 hc hk hq h1 n hr.rel hn x1 x2
    obtain ⟨⟨z, z2⟩, j2⟩ := allP_quiet j2
    refine ⟨_, s', t', _, _, _, .dir (m + 1) hlt, hr.cpu ⟨j1.reg, j1.mem, j1.fl.sub hf, j1.df⟩ jv z
      (by rw [z2 ho, jf]; exact hr.pf.sub hf), j2, (allP_quiet j3).2,
      fun post hp => st post ⟨⟨_, _, h0, rfl⟩, j4 post ?_⟩⟩
    rw [show idx bs m + 1 + (c.length + 1) + 1 = idx bs (m + 1) by omega]
    exact hp

end

end X86Arm
