import Certificate.Cpp.Statement

/-!
A successful traversal cannot silently discard a mutation to a protected
variable in an inner scope. This includes early exits and write-back loops.
-/
namespace MUMUP.Native.Cpp.Borrow

variable {α β σ : Type} {g : Ctx} {r a b : Ty} {d : Dispatch} {m : Config}
  {s t : Arena} {ρ τ : Env g} {n : String}

theorem drive_preserves {action : α → σ → Option (Flow r × σ)} {xs : List α}
    {u v : σ} {ctl : Flow r} (get : σ → β)
    (step : ∀ x a b c, action x a = some (c,b) → get a = get b)
    (h : drive action xs u = some (ctl,v)) : get u = get v := by
  induction xs generalizing u with
  | nil => cases h; rfl
  | cons x xs ih =>
    rw [drive] at h
    obtain ⟨⟨c,w⟩,hw,last⟩ := Option.bind_eq_some_iff.mp h
    apply (step _ _ _ _ hw).trans
    cases c
    · exact ih last
    · cases last; rfl
    · exact ih last
    · cases last; rfl

theorem writes_preserve {action : α → σ → Option (α × σ)} {xs ys : List α}
    {u v : σ} (get : σ → β)
    (step : ∀ x a b y, action x a = some (y,b) → get a = get b)
    (h : writeRange action xs u = some (ys,v)) : get u = get v := by
  induction xs generalizing u ys with
  | nil => cases h; rfl
  | cons x xs ih =>
    rw [writeRange] at h
    obtain ⟨⟨_,w⟩,hw,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hz,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    exact (step _ _ _ _ hw).trans (ih hz)

theorem read_other (p : Loc g a) (q : Loc g b) (v : b.Val) (ρ : Env g)
    (ne : q.name ≠ p.name) : p.read ρ = p.read (q.put v ρ) := by
  induction p generalizing b with
  | here =>
    cases q
    · exact False.elim (ne rfl)
    · rfl
  | up p ih =>
    cases q
    · rfl
    · exact ih _ v _ ne

def noRhs (x : String) : {a : Ty} → RHS g a → Bool
  | _, .expr _ => true
  | _, .decideOn p _ => p.name != x

theorem rhs_safe {e : RHS g a} {v : a.Val} (p : Loc g b) (ok : noRhs p.name e)
    (h : e.run d m ρ s = some (v,τ,t)) : p.read ρ = p.read τ := by
  cases e with
  | expr e =>
    rw [RHS.run] at h
    obtain ⟨⟨_,_⟩,_,last⟩ := Option.bind_eq_some_iff.mp h
    cases last; rfl
  | decideOn q e =>
    rw [RHS.run] at h
    obtain ⟨⟨_,_⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    dsimp only at rest
    split at rest
    · obtain ⟨⟨_,_⟩,_,last⟩ := Option.bind_eq_some_iff.mp rest
      cases last
      exact read_other p q _ ρ (bne_iff_ne.mp ok)
    · contradiction

def noMut (x : String) : Mut g → Bool
  | .assign q _ | .pushFrame q _ | .popFrame q | .frame q _ _ _
  | .storeByte q _ _ | .pushLit q _ | .pushC q _ | .inc q _ | .last q _ _ => q.name != x
  | .call _ | .pushNode _ | .popNode => true

theorem mut_safe {op : Mut g} (p : Loc g b) (ok : noMut p.name op)
    (h : op.run d m ρ s = some (τ,t)) : p.read ρ = p.read τ := by
  cases op with
  | call e =>
    rw [Mut.run] at h
    obtain ⟨⟨_,_⟩,_,last⟩ := Option.bind_eq_some_iff.mp h
    cases last; rfl
  | pushNode =>
    rw [Mut.run] at h
    obtain ⟨⟨_,_⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,_,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last; rfl
  | popNode =>
    rw [Mut.run] at h
    split at h <;> cases h; rfl
  | assign q _ | last q _ _ =>
    rw [Mut.run] at h
    obtain ⟨⟨_,_⟩,_,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    exact read_other p q _ ρ (bne_iff_ne.mp ok)
  | popFrame q =>
    rw [Mut.run] at h
    obtain ⟨_,_,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    exact read_other p q _ ρ (bne_iff_ne.mp ok)
  | pushLit q _ | pushC q _ | pushFrame q _ | frame q _ _ _ =>
    rw [Mut.run] at h
    obtain ⟨⟨_,_⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,_,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    exact read_other p q _ ρ (bne_iff_ne.mp ok)
  | inc q pol =>
    rw [Mut.run] at h
    dsimp only at h
    split at h <;> cases h
    exact read_other p q _ ρ (bne_iff_ne.mp ok)
  | storeByte q i expr =>
    rw [Mut.run] at h
    obtain ⟨⟨_,_⟩,_,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,_,last⟩ := Option.bind_eq_some_iff.mp rest
    dsimp only at last
    split at last <;> cases last
    exact read_other p q _ ρ (bne_iff_ne.mp ok)

end MUMUP.Native.Cpp.Borrow
