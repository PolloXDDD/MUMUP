import Certificate.Evaluate
import Certificate.Reduction

namespace MUMUP.Native
variable {n : Nat}

/-- The two sequential decisions are explicit even when the first Boolean
    does not change the result. 'none' denotes an incomplete model run. -/
def solve (n : Nat) (f : Raw) : Option Bool := do
  let test ← Arena.decision n (reduce f)
  if test then Arena.decision n f else Arena.decision n f

theorem solve_spec (φ : CNF n) : solve n (enc φ) = some (unifiedDecision φ) := by
  simp [solve,reduce_spec,Arena.decision_spec,unifiedDecision]

theorem total_correct {f : Raw} (h : validRaw n f) :
    ∃ φ : CNF n, enc φ = f ∧ solve n f = some (unifiedDecision φ) ∧
      (solve n f = some true ↔ SAT φ) ∧ (solve n f = some false ↔ ¬ SAT φ) := by
  obtain ⟨φ,rfl⟩ := enc_onto h
  refine ⟨φ,rfl,solve_spec φ,?_,?_⟩
  · simp only [solve_spec,Option.some.injEq,unifiedDecisionCorrect]
  · rw [solve_spec,Option.some.injEq,←Bool.not_eq_true,unifiedDecisionCorrect]

#print axioms solve_spec
#print axioms total_correct
end MUMUP.Native
