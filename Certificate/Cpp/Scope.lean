import Certificate.Cpp.Preserve

namespace MUMUP.Native.Cpp.Borrow

set_option maxRecDepth 6000
set_option maxHeartbeats 4000000

/-- Sufficient condition for preserving a named local. The check rejects
    nested while loops. The program's single while loop has no outer range. -/
def frozen (x : String) : {g : Ctx} → {r : Ty} → Stmt g r → Bool
  | _, _, .skip | _, _, .localType _ | _, _, .brk | _, _, .cont | _, _, .throwE _ => true
  | _, _, .seq a b | _, _, .branch _ a b => frozen x a && frozen x b
  | _, _, .block a | _, _, .iter _ _ a | _, _, .entries _ _ _ a => frozen x a
  | _, _, .decl _ _ e a => noRhs x e && frozen x a
  | _, _, .mut op => noMut x op
  | _, _, .ret e => noRhs x e
  | _, _, .switch _ _ a b c d e =>
    frozen x a && frozen x b && frozen x c && frozen x d && frozen x e
  | _, _, .mutLits _ _ p a | _, _, .entryRef _ p _ a => p.name != x && frozen x a
  | _, _, .tryRethrow a cleanup => frozen x a && noMut x cleanup
  | _, _, .whileDo _ _ => false

variable {g : Ctx} {r a : Ty} {d : Dispatch} {m : Config}

private theorem unbreak {σ : Type} {x : Option (Flow r × σ)} {c : Flow r} {v : σ}
    (h : consumeBreak x = some (c,v)) : ∃ b, x = some (b,v) := by
  cases x with
  | none => contradiction
  | some w =>
    rcases w with ⟨_|_|_|_,w⟩ <;> cases h <;> exact ⟨_,rfl⟩

theorem preserves (stmt : Stmt g r) (p : Loc g a) (ok : frozen p.name stmt)
    {s t : Arena} {ρ τ : Env g} {c : Flow r}
    (h : stmt.run d m ρ s = some (c,τ,t)) : p.read ρ = p.read τ := by
  induction stmt generalizing s t with
  | skip | localType _ | brk | cont | throwE _ => cases h <;> rfl
  | whileDo => contradiction
  | block _ ih => exact ih p ok h
  | tryRethrow _ _ ih => exact ih p (Bool.and_eq_true_iff.mp ok).1 h
  | seq _ _ ih jh =>
    obtain ⟨left,right⟩ := Bool.and_eq_true_iff.mp ok
    rw [Stmt.run] at h
    obtain ⟨⟨flow,v,w⟩,first,last⟩ := Option.bind_eq_some_iff.mp h
    apply (ih p left first).trans
    cases flow
    · exact jh p right last
    all_goals cases last; rfl
  | decl _ _ _ _ ih =>
    obtain ⟨init,body⟩ := Bool.and_eq_true_iff.mp ok
    rw [Stmt.run] at h
    obtain ⟨⟨v,u,w⟩,hv,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,⟨_,_⟩,_⟩,runBody,last⟩ := Option.map_eq_some_iff.mp rest
    cases last
    exact (rhs_safe p init hv).trans (ih (.up p) body runBody)
  | «mut» op =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_⟩,ho,last⟩ := Option.bind_eq_some_iff.mp h
    cases last; exact mut_safe p ok ho
  | ret e =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_,_⟩,hv,last⟩ := Option.bind_eq_some_iff.mp h
    cases last; exact rhs_safe p ok hv
  | branch _ _ _ ih jh =>
    obtain ⟨left,right⟩ := Bool.and_eq_true_iff.mp ok
    rw [Stmt.run] at h
    obtain ⟨⟨b,v⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    cases b
    · exact jh p right rest
    · exact ih p left rest
  | switch sh _ _ _ _ _ _ iz io it ih ix =>
    simp only [frozen,Bool.and_eq_true] at ok
    obtain ⟨⟨⟨⟨z,o⟩,tt⟩,hh⟩,x⟩ := ok
    rw [Stmt.run] at h
    obtain ⟨⟨v,w⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,hb⟩ := unbreak rest
    rcases v with _ | _ | _ | _ | v
    · exact iz p z hb
    · exact io p o hb
    · cases sh
      · exact it p tt hb
      · exact ih p hh hb
    · exact ih p hh hb
    · exact ix p x hb
  | iter _ _ _ ih =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_⟩,_,loop⟩ := Option.bind_eq_some_iff.mp h
    refine drive_preserves (fun v => p.read v.1) ?_ loop
    intro x a b c step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,last⟩ := Option.map_eq_some_iff.mp step
    cases last
    exact ih (.up p) ok body
  | entries _ _ _ _ ih =>
    rw [Stmt.run] at h
    refine drive_preserves (fun v => p.read v.1) ?_ h
    intro x a b c step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,inner,last⟩ := Option.map_eq_some_iff.mp step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,mid⟩ := Option.map_eq_some_iff.mp inner
    cases last; cases mid
    exact ih (.up (.up p)) ok body
  | mutLits _ _ q _ ih =>
    obtain ⟨ne,fine⟩ := Bool.and_eq_true_iff.mp ok
    rw [Stmt.run] at h
    obtain ⟨⟨_,_,_⟩,loop,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    apply Eq.trans _ (read_other p q _ _ (bne_iff_ne.mp ne))
    refine writes_preserve (fun v => p.read v.1) ?_ loop
    intro _ _ _ _ row
    refine writes_preserve (fun v => p.read v.1) ?_ row
    intro _ _ _ _ step
    obtain ⟨⟨flow,⟨_,_⟩,_⟩,body,last⟩ := Option.bind_eq_some_iff.mp step
    cases flow <;> cases last
    exact ih (.up p) fine body
  | entryRef _ q _ _ ih =>
    obtain ⟨ne,fine⟩ := Bool.and_eq_true_iff.mp ok
    rw [Stmt.run] at h
    obtain ⟨⟨_,_⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,_,rest⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    exact (ih (.up p) fine body).trans (read_other p q _ _ (bne_iff_ne.mp ne))

end MUMUP.Native.Cpp.Borrow
