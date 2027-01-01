import Certificate.Cpp.Scope
import Certificate.Cpp.Automation

namespace MUMUP.Native.Cpp.Borrow

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false

variable {g : Ctx} {r a b : Ty} {x : String} {m : Config} {d : Dispatch}
  {ρ τ : Env g} {s t u : Arena}

/-- The admitted loop sources depend only on fixed locals and the immutable
    variable count. The audit loop over nodes is handled separately. -/
def fixedSource (test : String → Bool) : {t : Ty} → Term g t → Bool
  | _, .localVar p => test p.name
  | _, .zero .vars => true
  | _, .unary .par e | _, .unary .sizeF e | _, .unary (.ocLast _) e => fixedSource test e
  | _, .binary .clause c i => fixedSource test c && fixedSource test i
  | _, _ => false

def fixedDomain (test : String → Bool) : {t : Ty} → Range g t → Bool
  | _, .clauses e | _, .literals e | _, .revClauses e | _, .revLits e
  | _, .below e | _, .through _ e => fixedSource test e

def agrees (test : String → Bool) (ρ τ : Env g) :=
  ∀ {t : Ty} (p : Loc g t), test p.name → p.read ρ = p.read τ

private theorem source_stable {test : String → Bool} (same : agrees test ρ τ)
    (e : Term g a) (ok : fixedSource test e) {v : a.Val}
    (h : e.run d m ρ s = some (v,t)) :
    s = t ∧ e.run d m τ u = some (v,u) := by
  induction e using Term.rec (motive_2:=fun _ _ => True) generalizing s t u with
  | localVar p =>
    simp only [Term.run,Option.some.injEq,Prod.mk.injEq] at h ⊢
    exact ⟨h.2,(same p ok).symm.trans h.1,True.intro⟩
  | zero z =>
    cases z <;> try contradiction
    simp [Term.run,Nullary.run] at h ⊢ <;> exact ⟨h.2,h.1⟩
  | unary op e ih =>
    cases op <;> try contradiction
    all_goals
      rw [Term.run] at h
      obtain ⟨⟨a,w⟩,ha,last⟩ := Option.bind_eq_some_iff.mp h
      obtain ⟨rfl,hnew⟩ := ih (u:=u) ok ha
      simp only [Un.run,embed,Option.map_some,Option.some.injEq,Prod.mk.injEq] at last
      exact ⟨last.2,by cpp_eval [hnew,last.1]⟩
  | binary op l i ih jh =>
    cases op <;> try contradiction
    obtain ⟨lo,io⟩ := Bool.and_eq_true_iff.mp ok
    rw [Term.run] at h
    obtain ⟨⟨c,w⟩,hc,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨k,z⟩,hk,last⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨rfl,cl⟩ := ih (u:=u) lo hc
    obtain ⟨rfl,ix⟩ := jh (u:=u) io hk
    change embed s c[k]? = some (v,t) at last
    obtain ⟨a,ha,eq⟩ := Option.map_eq_some_iff.mp last
    cases eq; exact ⟨rfl,by cpp_eval [cl,ix,ha]⟩
  | nil | cons => trivial
  | _ => contradiction

theorem domain_stable {test : String → Bool} (same : agrees test ρ τ)
    (dom : Range g a) (ok : fixedDomain test dom) {xs : List a.Val}
    (h : dom.run d m ρ s = some (xs,t)) :
    s = t ∧ dom.run d m τ u = some (xs,u) := by
  cases dom with
  | clauses e | literals e => exact source_stable same e ok h
  | revClauses e | revLits e =>
    rw [Range.run] at h
    obtain ⟨⟨c,w⟩,hc,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨rfl,new⟩ := source_stable (u:=u) same e ok hc
    cases last
    exact ⟨rfl,by cpp_eval [new]⟩
  | below e | through _ e =>
    rw [Range.run] at h
    obtain ⟨⟨c,w⟩,hc,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨rfl,new⟩ := source_stable (u:=u) same e ok hc
    dsimp only at last
    split at last <;> cases last
    rename_i bound
    exact ⟨rfl,by cpp_eval [new,bound]⟩

end MUMUP.Native.Cpp.Borrow
