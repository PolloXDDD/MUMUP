import Certificate.Reference

namespace MUMUP.Counterexamples

/-- (x ∨ y) ∧ (¬x ∨ ¬y ∨ z) ∧ x ∧ y ∧ z -/
def comp : CNF 3 := [[⟨0,true⟩,⟨1,true⟩],[⟨0,false⟩,⟨1,false⟩,⟨2,true⟩],
                    [⟨0,true⟩],[⟨1,true⟩],[⟨2,true⟩]]

/-- (x ∨ ¬y) ∧ (¬x ∨ y ∨ z) ∧ x ∧ ¬y ∧ z -/
def eqCase : CNF 3 := [[⟨0,true⟩,⟨1,false⟩],[⟨0,false⟩,⟨1,true⟩,⟨2,true⟩],
                      [⟨0,true⟩],[⟨1,false⟩],[⟨2,true⟩]]

theorem complement_loss : SAT comp ∧ ¬ SAT (automaticComplementReduction comp) := by
  constructor
  · exact ⟨fun _ => true, rfl⟩
  · apply (MUMUP_unsatCorrect _).mp
    rfl

theorem equality_loss : SAT eqCase ∧ ¬ SAT (automaticEqualityReduction eqCase) := by
  constructor
  · exact ⟨fun i => i.val != 1, rfl⟩
  · apply (MUMUP_unsatCorrect _).mp
    rfl

theorem unified_loss : SAT comp ∧ ¬ SAT (unifiedReduction comp) ∧ unifiedDecision comp = true := by
  exact ⟨complement_loss.1, (MUMUP_unsatCorrect _).mp rfl,
    (unifiedDecisionCorrect _).mpr complement_loss.1⟩

#print axioms complement_loss
#print axioms equality_loss
#print axioms unified_loss

end MUMUP.Counterexamples
