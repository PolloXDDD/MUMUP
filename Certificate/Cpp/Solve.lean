import Certificate.Cpp.Decide
import Certificate.Cpp.Reduction

/-!
Total correctness at the typed C++17 source boundary. The resource
predicate is a pure function of the input and the Lean transformations.
It does not inspect the outcome of source execution or assume success.
-/
namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel : Nat} {f : Raw}

def required {n : Nat} (φ : CNF n) :=
  max (Arena.demand φ) (Arena.demand (unifiedReduction φ))

/-- The pure input encoding has a unique inverse. Its resource requirement
    includes both arenas since the reduced decision is evaluated eagerly. -/
def Fits (m : Config) (f : Raw) : Prop :=
  ∀ φ : CNF m.vars, enc φ = f → required φ ≤ m.capacity

theorem fits_enc (φ : CNF m.vars) : Fits m (enc φ) ↔ required φ ≤ m.capacity :=
  ⟨fun h => h φ rfl,fun h _ he => (enc_inj he).symm ▸ h⟩

/-- One call to solve. The caller's ambient arena remains untouched.
    Both fresh receivers are evaluated, and the second receives the
    original formula on both branches, exactly as in unifiedDecision. -/
theorem solve_run (hm : m.Valid) (φ : CNF m.vars) (room : required φ ≤ m.capacity) :
    run m (fuel+8) .solve ((m.vars,enc φ),(),()) s = some (unifiedDecision φ,s) := by
  have bound := Nat.max_le.mp room
  have cap : buildCost φ ≤ m.capacity := by
    have h := bound.1
    unfold Arena.demand at h
    omega
  have red := reduction_run (s:=s) (fuel:=fuel+3) hm φ cap
  change run m (fuel+7) .reduce _ _ = _ at red
  obtain ⟨_,test,_,_⟩ := decide_run (fuel:=fuel) hm (Arena.empty_inv _) (unifiedReduction φ)
    (by simpa [Arena.empty,Arena.len] using bound.2)
  obtain ⟨_,answer,_,_⟩ := decide_run (fuel:=fuel) hm (Arena.empty_inv _) φ
    (by simpa [Arena.empty,Arena.len] using bound.1)
  rw [enter (fuel:=fuel+7)]
  cpp_eval [Source.f_solve,red,eq_self,test,answer,unifiedDecision,ite_self]

/-- From any valid signed literal vectors to a unique Lean CNF, the exact
    reference Boolean and its two SAT specifications. Fuel bounds function
    nesting only. The loops are independent of this depth. -/
theorem total_correct (hm : m.Valid) (valid : validRaw m.vars f) (space : Fits m f) :
    ∃ φ : CNF m.vars, enc φ = f ∧ (∀ ψ, enc ψ = f → ψ = φ) ∧
      ∀ depth ≥ 8, ∀ s : Arena,
        run m depth .solve ((m.vars,f),(),()) s = some (unifiedDecision φ,s) ∧
        (run m depth .solve ((m.vars,f),(),()) s = some (true,s) ↔ SAT φ) ∧
        (run m depth .solve ((m.vars,f),(),()) s = some (false,s) ↔ ¬SAT φ) := by
  obtain ⟨φ,rfl⟩ := enc_onto valid
  refine ⟨φ,rfl,fun _ h => enc_inj h,?_⟩
  intro depth hd s
  rw [show depth = depth-8+8 by omega, solve_run hm φ (space φ rfl)]
  simp only [Option.some.injEq,Prod.mk.injEq,and_true,true_and,unifiedDecisionCorrect,
    ← Bool.not_eq_true]

#print axioms solve_run
#print axioms total_correct
end MUMUP.Native.Cpp
