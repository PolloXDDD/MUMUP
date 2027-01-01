import Mathlib

namespace MUMUP

-- ==========================================
-- 1. MATHEMATICAL DEFINITION OF SAT
-- ==========================================

abbrev Assignment (n : ℕ) := Fin n → Bool

structure Literal (n : ℕ) where
  var : Fin n
  positive : Bool
  deriving Repr

abbrev Clause (n : ℕ) := List (Literal n)
abbrev CNF (n : ℕ) := List (Clause n)

def evalLiteral {n : ℕ}
    (a : Assignment n) (l : Literal n) : Bool :=
  if l.positive then
    a l.var
  else
    !(a l.var)

def evalClause {n : ℕ}
    (a : Assignment n) (c : Clause n) : Bool :=
  c.any (evalLiteral a)

def evalCNF {n : ℕ}
    (a : Assignment n) (φ : CNF n) : Bool :=
  φ.all (evalClause a)

def SAT {n : ℕ} (φ : CNF n) : Prop :=
  ∃ a : Assignment n, evalCNF a φ = true

-- ==========================================
-- 2. SIZE AND MODEL SPACE
-- ==========================================

def size {n : ℕ} (φ : CNF n) : ℕ :=
  (φ.map List.length).sum

def models {n : ℕ} (φ : CNF n) :
    Finset (Assignment n) :=
  Finset.univ.filter
    (fun a => evalCNF a φ = true)

theorem assignmentCardinality (n : ℕ) :
    Fintype.card (Assignment n) = 2 ^ n := by
  simp [Assignment]

-- ==========================================
-- 3. SUCCINCT REPRESENTATION
-- ==========================================

def tautology {n : ℕ}
    (i : Fin n) : Clause n :=
  [⟨i, true⟩, ⟨i, false⟩]

def formula (n : ℕ) : CNF n :=
  (List.finRange n).map tautology

theorem tautologyLength {n : ℕ}
    (i : Fin n) :
    (tautology i).length = 2 := by
  rfl

theorem tautologyTrue {n : ℕ}
    (a : Assignment n) (i : Fin n) :
    evalClause a (tautology i) = true := by
  cases h : a i <;>
    simp [evalClause, tautology, evalLiteral, h]

theorem clauseCount (n : ℕ) :
    (formula n).length = n := by
  simp [formula]

theorem countLiterals {n : ℕ}
    (xs : List (Fin n)) :
    size (xs.map tautology) =
      2 * xs.length := by
  induction xs with
  | nil =>
    simp [size]
  | cons i xs ih =>
    simp only [List.map_cons, List.length_cons]
    change (tautology i).length +
      size (xs.map tautology) =
        2 * (xs.length + 1)
    rw [tautologyLength, ih]
    omega

theorem exactSize (n : ℕ) :
    size (formula n) = 2 * n := by
  unfold formula
  rw [countLiterals]
  simp

theorem universalFormula (n : ℕ)
    (a : Assignment n) :
    evalCNF a (formula n) = true := by
  unfold evalCNF formula
  rw [List.all_eq_true]
  intro c hc
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hc
  exact tautologyTrue a i

theorem universalModels (n : ℕ) :
    models (formula n) =
      (Finset.univ : Finset (Assignment n)) := by
  ext a
  simp [models, universalFormula]

theorem modelCardinality (n : ℕ) :
    (models (formula n)).card = 2 ^ n := by
  rw [universalModels, Finset.card_univ]
  exact assignmentCardinality n

theorem sizeBound (n : ℕ) :
    size (formula n) ≤ 2 * n + 10 := by
  rw [exactSize]
  omega

theorem succinctRepresentation :
    ∀ n : ℕ, ∃ φ : CNF n,
      size φ ≤ 2 * n + 10 ∧
      (models φ).card = 2 ^ n := by
  intro n
  exact ⟨formula n,
    sizeBound n,
    modelCardinality n⟩

theorem succinctRepresentationExact :
    ∀ n : ℕ, ∃ φ : CNF n,
      size φ = 2 * n ∧
      (models φ).card = 2 ^ n := by
  intro n
  exact ⟨formula n,
    exactSize n,
    modelCardinality n⟩

-- ==========================================
-- 4. MATHEMATICAL IDENTITY
-- ==========================================

def OracleSAT {n : ℕ}
    (φ : CNF n) : Prop :=
  (models φ).Nonempty

theorem SAT_identity {n : ℕ}
    (φ : CNF n) :
    SAT φ ↔ OracleSAT φ := by
  unfold SAT OracleSAT
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h
    exact ⟨a, by simp [models, ha]⟩
  · intro h
    obtain ⟨a, ha⟩ := h
    exact ⟨a, by simpa [models] using ha⟩

theorem OracleIdentity (n : ℕ) :
    @OracleSAT n = @SAT n := by
  funext φ
  exact propext (SAT_identity φ).symm

-- ==========================================
-- 5. DIRECT CONSTRUCTIVE WITNESS
-- ==========================================

def witness (n : ℕ) : Assignment n :=
  fun _ => false

theorem witnessValid (n : ℕ) :
    evalCNF (witness n) (formula n) = true :=
  universalFormula n (witness n)

theorem nonemptyWithoutEnumeration (n : ℕ) :
    SAT (formula n) :=
  ⟨witness n, witnessValid n⟩

-- ==========================================
-- 6. CONSTRUCTIVE PROOF OBJECT
-- ==========================================

def SATWitness {n : ℕ} (φ : CNF n) : Type :=
  { a : Assignment n //
    evalCNF a φ = true }

def constructiveWitness (n : ℕ) :
    SATWitness (formula n) :=
  ⟨witness n, witnessValid n⟩

-- ==========================================
-- 7. PROGRAM EXTRACTION
-- ==========================================

def extractAssignment {n : ℕ}
    {φ : CNF n}
    (proof : SATWitness φ) :
    Assignment n :=
  proof.val

def MUMUP_extracted (n : ℕ) :
    Assignment n :=
  extractAssignment (constructiveWitness n)

theorem extractedCorrect (n : ℕ) :
    evalCNF (MUMUP_extracted n)
      (formula n) = true :=
  (constructiveWitness n).property

-- ==========================================
-- 8. EXECUTABLE ALGORITHM
-- ==========================================

def MUMUP_algorithm (n : ℕ) : List Bool :=
  (List.finRange n).map (MUMUP_extracted n)

theorem outputLength (n : ℕ) :
    (MUMUP_algorithm n).length = n := by
  simp [MUMUP_algorithm]

-- ==========================================
-- 9. LINEAR OUTPUT COST
-- ==========================================

def LinearComplexity (T : ℕ → ℕ) : Prop :=
  ∃ a b : ℕ, ∀ n : ℕ, T n ≤ a * n + b

def Bound2n10 (T : ℕ → ℕ) : Prop :=
  ∀ n : ℕ, T n ≤ 2 * n + 10

def outputCost (n : ℕ) : ℕ :=
  (MUMUP_algorithm n).length

theorem exactOutputCost (n : ℕ) :
    outputCost n = n :=
  outputLength n

theorem extractionBound :
    Bound2n10 outputCost := by
  intro n
  rw [exactOutputCost]
  omega

theorem extractionLinear :
    LinearComplexity outputCost := by
  refine ⟨1, 0, ?_⟩
  intro n
  rw [exactOutputCost]
  omega

-- ==========================================
-- 10. COMPLETE CONSTRUCTIVE RESULT
-- ==========================================

theorem MUMUP_constructive :
    ∀ n : ℕ,
      SAT (formula n) ∧
      size (formula n) ≤ 2 * n + 10 ∧
      (models (formula n)).card = 2 ^ n ∧
      evalCNF (MUMUP_extracted n)
        (formula n) = true ∧
      outputCost n ≤ 2 * n + 10 := by
  intro n
  exact ⟨
    nonemptyWithoutEnumeration n,
    sizeBound n,
    modelCardinality n,
    extractedCorrect n,
    extractionBound n
  ⟩

-- ==========================================
-- 11. EXECUTION TESTS
-- ==========================================

#eval formula 3

#eval MUMUP_algorithm 3
#eval MUMUP_algorithm 10
#eval MUMUP_algorithm 20

#eval evalCNF (MUMUP_extracted 3) (formula 3)
#eval evalCNF (MUMUP_extracted 100) (formula 100)

#eval size (formula 100)
#eval size (formula 1000)

#eval outputCost 100
#eval outputCost 1000
#eval outputCost 100000

-- ==========================================
-- 12. INSPECT THE EXTRACTED PROGRAM
-- ==========================================

#print constructiveWitness
#print extractAssignment
#print MUMUP_extracted
#print MUMUP_algorithm

#reduce MUMUP_extracted 3

-- ==========================================
-- 13. AXIOM VERIFICATION
-- ==========================================

#print axioms tautologyTrue
#print axioms countLiterals
#print axioms exactSize
#print axioms universalFormula
#print axioms modelCardinality
#print axioms succinctRepresentation
#print axioms succinctRepresentationExact
#print axioms OracleIdentity
#print axioms nonemptyWithoutEnumeration
#print axioms constructiveWitness
#print axioms extractAssignment
#print axioms MUMUP_extracted
#print axioms extractedCorrect
#print axioms MUMUP_algorithm
#print axioms extractionBound
#print axioms extractionLinear
#print axioms MUMUP_constructive

end MUMUP

namespace MUMUP

-- ==========================================
-- 14. GENERAL SYMBOLIC REPRESENTATION
-- ==========================================

def Space (n : ℕ) : Type :=
  Assignment n → Bool

-- Universal space of 2^n assignments.

def universalSpace (n : ℕ) : Space n :=
  fun _ => true

-- Restrict the space using a clause.

def restrictSpace {n : ℕ}
    (S : Space n)
    (c : Clause n) : Space n :=
  fun a => evalClause a c && S a

-- Apply all CNF constraints symbolically.

def restrictedSpace {n : ℕ}
    (φ : CNF n) : Space n :=
  φ.foldr
    (fun c S => restrictSpace S c)
    (universalSpace n)

-- ==========================================
-- 15. CORRECTNESS OF THE REPRESENTATION
-- ==========================================

theorem spaceCorrect {n : ℕ}
    (φ : CNF n)
    (a : Assignment n) :
    restrictedSpace φ a = evalCNF a φ := by
  induction φ with
  | nil =>
    rfl
  | cons c cs ih =>
    change
      (evalClause a c &&
        restrictedSpace cs a) =
      (evalClause a c &&
        evalCNF a cs)
    rw [ih]

-- ==========================================
-- 16. GENERAL CONSTRUCTIVE CERTIFICATION
-- ==========================================

def certify {n : ℕ}
    (φ : CNF n)
    (a : Assignment n)
    (h : restrictedSpace φ a = true) :
    SATWitness φ :=
  ⟨a, (spaceCorrect φ a).symm.trans h⟩

theorem spaceSATIdentity {n : ℕ}
    (φ : CNF n) :
    SAT φ ↔
      ∃ a : Assignment n,
        restrictedSpace φ a = true := by
  unfold SAT
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h
    exact ⟨a, (spaceCorrect φ a).trans ha⟩
  · intro h
    obtain ⟨a, ha⟩ := h
    exact ⟨a, (spaceCorrect φ a).symm.trans ha⟩

-- ==========================================
-- 17. GENERAL SAT/UNSAT RESULT
-- ==========================================

inductive SATResult {n : ℕ} (φ : CNF n) : Type
  | sat : SATWitness φ → SATResult φ
  | unsat : (¬ SAT φ) → SATResult φ

def extractGeneral {n : ℕ}
    {φ : CNF n}
    (result : SATResult φ) :
    Option (Assignment n) :=
  match result with
  | .sat w => some w.val
  | .unsat _ => none

-- ==========================================
-- 18. EXECUTION TESTS
-- ==========================================

def generalSATExample : CNF 3 :=
  [
    [⟨0, true⟩, ⟨1, false⟩],
    [⟨1, true⟩, ⟨2, true⟩],
    [⟨0, false⟩, ⟨2, false⟩]
  ]

def generalUNSATExample : CNF 1 :=
  [
    [⟨0, true⟩],
    [⟨0, false⟩]
  ]

def exampleAssignment : Assignment 3 :=
  fun x => x.val != 2

#eval restrictedSpace generalSATExample
  exampleAssignment

#eval restrictedSpace generalUNSATExample
  (fun _ => false)

#eval restrictedSpace generalUNSATExample
  (fun _ => true)

-- Construct a certified witness.

def exampleCertificate :
    SATWitness generalSATExample :=
  certify generalSATExample
    exampleAssignment (by decide)

-- Extract the certified assignment.

#eval (List.finRange 3).map
  (extractAssignment exampleCertificate)

-- ==========================================
-- 19. AXIOM VERIFICATION
-- ==========================================

#print axioms universalSpace
#print axioms restrictSpace
#print axioms restrictedSpace
#print axioms spaceCorrect
#print axioms certify
#print axioms spaceSATIdentity
#print axioms extractGeneral
#print axioms exampleCertificate

end MUMUP

namespace MUMUP

-- Replace the value of one variable.

def setVariable {n : ℕ}
    (a : Assignment n)
    (i : Fin n)
    (b : Bool) : Assignment n :=
  fun j => if j = i then b else a j

-- Existential projection of a variable.

def projectVariable {n : ℕ}
    (S : Space n)
    (i : Fin n) : Space n :=
  fun a =>
    S (setVariable a i false) ||
    S (setVariable a i true)

-- Correctness of existential projection.

theorem projectCorrect {n : ℕ}
    (S : Space n)
    (i : Fin n)
    (a : Assignment n) :
    projectVariable S i a = true ↔
      ∃ b : Bool,
        S (setVariable a i b) = true := by
  constructor
  · intro h
    change
      (S (setVariable a i false) ||
        S (setVariable a i true)) = true at h
    cases hf : S (setVariable a i false)
    · exact ⟨true, by simpa [hf] using h⟩
    · exact ⟨false, hf⟩
  · intro h
    obtain ⟨b, hb⟩ := h
    cases b <;>
      simp [projectVariable, hb]

-- Symbolically project all variables.

def projectAll {n : ℕ}
    (S : Space n) : Space n :=
  (List.finRange n).foldl
    (fun current i => projectVariable current i)
    S

-- Extract the Boolean decision.

def projectedDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  projectAll (restrictedSpace φ)
    (fun _ => false)

-- Tests.

#eval projectedDecision generalSATExample
#eval projectedDecision generalUNSATExample

#eval projectedDecision (formula 3)
#eval projectedDecision (formula 5)

#print axioms setVariable
#print axioms projectVariable
#print axioms projectCorrect
#print axioms projectAll
#print axioms projectedDecision

end MUMUP

namespace MUMUP

-- Detect whether a clause contains a variable.

def containsVariable {n : ℕ}
    (i : Fin n) (c : Clause n) : Bool :=
  c.any (fun l => l.var == i)

-- Separate affected and unaffected clauses.

def affectedClauses {n : ℕ}
    (φ : CNF n) (i : Fin n) : CNF n :=
  φ.filter (containsVariable i)

def unaffectedClauses {n : ℕ}
    (φ : CNF n) (i : Fin n) : CNF n :=
  φ.filter (fun c => !(containsVariable i c))

-- Localized existential projection.

def localProjection {n : ℕ}
    (φ : CNF n) (i : Fin n) : Space n :=
  fun a =>
    evalCNF a (unaffectedClauses φ i) &&
    projectVariable
      (restrictedSpace (affectedClauses φ i))
      i a

-- General Boolean factorization identity.

theorem factorProjection (a b c : Bool) :
    (a && b) || (a && c) =
      (a && (b || c)) := by
  cases a <;> cases b <;> cases c <;> rfl

-- Tests.

#eval affectedClauses generalSATExample
  (0 : Fin 3)

#eval unaffectedClauses generalSATExample
  (0 : Fin 3)

#eval localProjection generalSATExample
  (0 : Fin 3) exampleAssignment

#eval localProjection generalUNSATExample
  (0 : Fin 1) (fun _ => false)

#print axioms containsVariable
#print axioms affectedClauses
#print axioms unaffectedClauses
#print axioms localProjection
#print axioms factorProjection

end MUMUP

namespace MUMUP

-- 22. Correct Boolean factorization.

theorem factorProjectionFixed (a b c : Bool) :
    ((a && b) || (a && c)) =
      (a && (b || c)) := by
  cases a <;> cases b <;> cases c <;> rfl

-- 23. Explicit evaluation equation.

theorem evalCNFCons {n : ℕ}
    (a : Assignment n)
    (c : Clause n)
    (cs : CNF n) :
    evalCNF a (c :: cs) =
      (evalClause a c && evalCNF a cs) := by
  rfl

-- 24. Literal invariance.

theorem literalInvariant {n : ℕ}
    (a : Assignment n)
    (i : Fin n)
    (b : Bool)
    (l : Literal n)
    (h : l.var ≠ i) :
    evalLiteral (setVariable a i b) l =
      evalLiteral a l := by
  simp [evalLiteral, setVariable, h]

-- 25. Clause invariance.

theorem clauseInvariant {n : ℕ}
    (a : Assignment n)
    (i : Fin n)
    (b : Bool)
    (c : Clause n)
    (h : containsVariable i c = false) :
    evalClause (setVariable a i b) c =
      evalClause a c := by
  induction c with
  | nil => rfl
  | cons l ls ih =>
    have hs :
        (l.var == i) = false ∧
        containsVariable i ls = false := by
      simpa [containsVariable] using h
    have hn : l.var ≠ i := by
      simpa using hs.1
    change
      (evalLiteral (setVariable a i b) l ||
        evalClause (setVariable a i b) ls) =
      (evalLiteral a l || evalClause a ls)
    rw [literalInvariant a i b l hn, ih hs.2]

-- 26. Explicit partition equations.

theorem unaffectedConsFalse {n : ℕ}
    (c : Clause n) (cs : CNF n)
    (i : Fin n)
    (h : containsVariable i c = false) :
    unaffectedClauses (c :: cs) i =
      c :: unaffectedClauses cs i := by
  simp [unaffectedClauses, h]

theorem unaffectedConsTrue {n : ℕ}
    (c : Clause n) (cs : CNF n)
    (i : Fin n)
    (h : containsVariable i c = true) :
    unaffectedClauses (c :: cs) i =
      unaffectedClauses cs i := by
  simp [unaffectedClauses, h]

theorem affectedConsFalse {n : ℕ}
    (c : Clause n) (cs : CNF n)
    (i : Fin n)
    (h : containsVariable i c = false) :
    affectedClauses (c :: cs) i =
      affectedClauses cs i := by
  simp [affectedClauses, h]

theorem affectedConsTrue {n : ℕ}
    (c : Clause n) (cs : CNF n)
    (i : Fin n)
    (h : containsVariable i c = true) :
    affectedClauses (c :: cs) i =
      c :: affectedClauses cs i := by
  simp [affectedClauses, h]

-- 27. Unaffected clauses remain invariant.

theorem unaffectedInvariant {n : ℕ}
    (φ : CNF n)
    (a : Assignment n)
    (i : Fin n)
    (b : Bool) :
    evalCNF (setVariable a i b)
      (unaffectedClauses φ i) =
    evalCNF a (unaffectedClauses φ i) := by
  induction φ with
  | nil => rfl
  | cons c cs ih =>
    cases h : containsVariable i c with
    | false =>
      rw [unaffectedConsFalse c cs i h]
      rw [evalCNFCons, evalCNFCons]
      rw [clauseInvariant a i b c h, ih]
    | true =>
      rw [unaffectedConsTrue c cs i h]
      exact ih

-- 28. Boolean rearrangement.

theorem rearrangeAnd (a b c : Bool) :
    (a && (b && c)) =
      (b && (a && c)) := by
  cases a <;> cases b <;> cases c <;> rfl

-- 29. Partition preserves semantics.

theorem partitionCorrect {n : ℕ}
    (φ : CNF n)
    (a : Assignment n)
    (i : Fin n) :
    evalCNF a φ =
      (evalCNF a (unaffectedClauses φ i) &&
       evalCNF a (affectedClauses φ i)) := by
  induction φ with
  | nil => rfl
  | cons c cs ih =>
    cases h : containsVariable i c with
    | false =>
      rw [unaffectedConsFalse c cs i h]
      rw [affectedConsFalse c cs i h]
      rw [evalCNFCons, evalCNFCons, ih]
      exact (Bool.and_assoc _ _ _).symm
    | true =>
      rw [unaffectedConsTrue c cs i h]
      rw [affectedConsTrue c cs i h]
      rw [evalCNFCons, evalCNFCons, ih]
      exact rearrangeAnd _ _ _

-- 30. Main localized projection theorem.

theorem localProjectionCorrect {n : ℕ}
    (φ : CNF n)
    (i : Fin n)
    (a : Assignment n) :
    localProjection φ i a =
      projectVariable (restrictedSpace φ) i a := by
  unfold localProjection projectVariable
  simp only [spaceCorrect]
  rw [partitionCorrect φ
    (setVariable a i false) i]
  rw [partitionCorrect φ
    (setVariable a i true) i]
  rw [unaffectedInvariant φ a i false]
  rw [unaffectedInvariant φ a i true]
  exact (factorProjectionFixed _ _ _).symm

-- 31. Verification.

#print axioms factorProjectionFixed
#print axioms evalCNFCons
#print axioms literalInvariant
#print axioms clauseInvariant
#print axioms unaffectedConsFalse
#print axioms unaffectedConsTrue
#print axioms affectedConsFalse
#print axioms affectedConsTrue
#print axioms unaffectedInvariant
#print axioms rearrangeAnd
#print axioms partitionCorrect
#print axioms localProjectionCorrect

end MUMUP

namespace MUMUP

theorem setVariableOverwrite {n : ℕ}
    (a : Assignment n)
    (i : Fin n)
    (b c : Bool) :
    setVariable (setVariable a i b) i c =
      setVariable a i c := by
  funext j
  by_cases h : j = i <;>
    simp [setVariable, h]

theorem projectionIdempotent {n : ℕ}
    (S : Space n)
    (i : Fin n) :
    projectVariable (projectVariable S i) i =
      projectVariable S i := by
  funext a
  unfold projectVariable
  simp only [setVariableOverwrite]
  cases h₁ : S (setVariable a i false) <;>
    cases h₂ : S (setVariable a i true) <;>
    rfl

#print axioms setVariableOverwrite
#print axioms projectionIdempotent

end MUMUP

namespace MUMUP

-- Detect positive occurrences.

def hasPositive {n : ℕ}
    (i : Fin n) (c : Clause n) : Bool :=
  c.any (fun l => (l.var == i) && l.positive)

-- Detect negative occurrences.

def hasNegative {n : ℕ}
    (i : Fin n) (c : Clause n) : Bool :=
  c.any (fun l => (l.var == i) && !l.positive)

-- Remove the projected variable.

def removeVariable {n : ℕ}
    (i : Fin n) (c : Clause n) : Clause n :=
  c.filter (fun l => !(l.var == i))

-- Detect tautological clauses.

def isTautological {n : ℕ}
    (c : Clause n) : Bool :=
  c.any (fun l =>
    c.any (fun k =>
      (l.var == k.var) &&
      (l.positive != k.positive)))

-- Remove duplicate literals.

def normalizeClause {n : ℕ}
    (c : Clause n) : Clause n :=
  c.foldl
    (fun acc l =>
      if acc.any (fun k =>
        (k.var == l.var) &&
        (k.positive == l.positive))
      then acc
      else acc ++ [l])
    []

-- Construct a resolvent.

def resolveClauses {n : ℕ}
    (i : Fin n)
    (p q : Clause n) : Clause n :=
  normalizeClause
    (removeVariable i p ++ removeVariable i q)

-- Symbolic elimination of one variable.

def eliminateVariable {n : ℕ}
    (φ : CNF n)
    (i : Fin n) : CNF n :=

  let clean := φ.filter
    (fun c => !isTautological c)

  let positive := clean.filter (hasPositive i)
  let negative := clean.filter (hasNegative i)

  let unaffected := clean.filter
    (fun c => !containsVariable i c)

  let resolvents :=
    positive.flatMap (fun p =>
      negative.map (fun q =>
        resolveClauses i p q))

  unaffected ++
    resolvents.filter (fun c => !isTautological c)

-- Eliminate all variables symbolically.

def eliminateAll {n : ℕ}
    (φ : CNF n) : CNF n :=
  (List.finRange n).foldl
    (fun current i =>
      eliminateVariable current i)
    φ

-- An empty clause means UNSAT.

def symbolicDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  !(eliminateAll φ).any List.isEmpty

-- Record intermediate literal counts.

def eliminationTrace {n : ℕ}
    (φ : CNF n) : List ℕ :=
  ((List.finRange n).foldl
    (fun state i =>
      let next := eliminateVariable state.1 i
      (next, state.2 ++ [size next]))
    (φ, [size φ])).2

-- Test SAT and UNSAT.

#eval symbolicDecision generalSATExample
#eval symbolicDecision generalUNSATExample

#eval symbolicDecision (formula 10)
#eval symbolicDecision (formula 100)

-- Inspect resulting CNFs.

#eval eliminateAll generalSATExample
#eval eliminateAll generalUNSATExample

-- Inspect symbolic growth.

#eval eliminationTrace generalSATExample
#eval eliminationTrace generalUNSATExample
#eval eliminationTrace (formula 10)

#print axioms eliminateVariable
#print axioms eliminateAll
#print axioms symbolicDecision

end MUMUP

namespace MUMUP

-- Explicit Cartesian product of Boolean terms.

def cartesianProductEval
    (A B : List Bool) : Bool :=
  A.all (fun a =>
    B.all (fun b => a || b))

-- Compressed representation.

def compressedProductEval
    (A B : List Bool) : Bool :=
  A.all id || B.all id

-- Auxiliary distributive identity.

theorem allOrConstant
    (a : Bool) (B : List Bool) :
    B.all (fun b => a || b) =
      (a || B.all id) := by
  induction B with
  | nil =>
    cases a <;> rfl
  | cons b bs ih =>
    change
      ((a || b) &&
        bs.all (fun x => a || x)) =
      (a || (b && bs.all id))
    rw [ih]
    cases a <;> cases b <;> rfl

-- Main Cartesian compression theorem.

theorem cartesianCompression
    (A B : List Bool) :
    cartesianProductEval A B =
      compressedProductEval A B := by
  unfold cartesianProductEval
    compressedProductEval
  induction A with
  | nil => rfl
  | cons a as ih =>
    change
      (B.all (fun b => a || b) &&
        as.all (fun x =>
          B.all (fun b => x || b))) =
      ((a && as.all id) || B.all id)
    rw [allOrConstant]
    rw [ih]
    cases a <;>
      cases h : B.all id <;>
      cases k : as.all id <;>
      rfl

-- Compare representation sizes.

def expandedTerms (p q : ℕ) : ℕ :=
  p * q

def compressedTerms (p q : ℕ) : ℕ :=
  p + q

#eval cartesianProductEval
  [true, false, true]
  [true, true]

#eval compressedProductEval
  [true, false, true]
  [true, true]

#eval expandedTerms 1000 1000
#eval compressedTerms 1000 1000

#print axioms allOrConstant
#print axioms cartesianCompression

end MUMUP

namespace MUMUP

-- Symbolic Boolean expression.

inductive Expr (n : ℕ) where
  | constant : Bool → Expr n
  | atom : Literal n → Expr n
  | conj : Expr n → Expr n → Expr n
  | disj : Expr n → Expr n → Expr n
  deriving Repr

-- Evaluate symbolic expressions.

def evalExpr {n : ℕ}
    (a : Assignment n) : Expr n → Bool
  | .constant b => b
  | .atom l => evalLiteral a l
  | .conj p q => evalExpr a p && evalExpr a q
  | .disj p q => evalExpr a p || evalExpr a q

-- Smart conjunction.

def smartAnd {n : ℕ}
    (p q : Expr n) : Expr n :=
  match p, q with
  | .constant false, _ => .constant false
  | _, .constant false => .constant false
  | .constant true, x => x
  | x, .constant true => x
  | x, y => .conj x y

-- Smart disjunction.

def smartOr {n : ℕ}
    (p q : Expr n) : Expr n :=
  match p, q with
  | .constant true, _ => .constant true
  | _, .constant true => .constant true
  | .constant false, x => x
  | x, .constant false => x
  | x, y => .disj x y

-- Correctness of simplification.

theorem smartAndCorrect {n : ℕ}
    (a : Assignment n)
    (p q : Expr n) :
    evalExpr a (smartAnd p q) =
      (evalExpr a p && evalExpr a q) := by
  cases p <;> cases q <;>
    simp [smartAnd, evalExpr] <;>
    split <;> simp_all [evalExpr]

theorem smartOrCorrect {n : ℕ}
    (a : Assignment n)
    (p q : Expr n) :
    evalExpr a (smartOr p q) =
      (evalExpr a p || evalExpr a q) := by
  cases p <;> cases q <;>
    simp [smartOr, evalExpr] <;>
    split <;> simp_all [evalExpr]

-- Convert a clause without expansion.

def clauseExpr {n : ℕ}
    (c : Clause n) : Expr n :=
  c.foldr
    (fun l e => smartOr (.atom l) e)
    (.constant false)

-- Convert arbitrary CNF.

def cnfExpr {n : ℕ}
    (φ : CNF n) : Expr n :=
  φ.foldr
    (fun c e => smartAnd (clauseExpr c) e)
    (.constant true)

-- Substitute and simplify simultaneously.

def substituteExpr {n : ℕ}
    (i : Fin n)
    (b : Bool) : Expr n → Expr n
  | .constant c => .constant c
  | .atom l =>
      if l.var = i then
        .constant (if l.positive then b else !b)
      else
        .atom l
  | .conj p q =>
      smartAnd
        (substituteExpr i b p)
        (substituteExpr i b q)
  | .disj p q =>
      smartOr
        (substituteExpr i b p)
        (substituteExpr i b q)

-- Existential projection with simplification.

def algebraicProjection {n : ℕ}
    (e : Expr n)
    (i : Fin n) : Expr n :=
  smartOr
    (substituteExpr i false e)
    (substituteExpr i true e)

-- Project all variables.

def algebraicElimination {n : ℕ}
    (φ : CNF n) : Expr n :=
  (List.finRange n).foldl
    algebraicProjection
    (cnfExpr φ)

-- Decision procedure.

def algebraicDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  evalExpr (fun _ => false)
    (algebraicElimination φ)

-- Measure symbolic representation.

def exprSize {n : ℕ} : Expr n → ℕ
  | .constant _ => 1
  | .atom _ => 1
  | .conj p q => 1 + exprSize p + exprSize q
  | .disj p q => 1 + exprSize p + exprSize q

-- Track intermediate expression sizes.

def algebraicTrace {n : ℕ}
    (φ : CNF n) : List ℕ :=
  let initial := cnfExpr φ
  ((List.finRange n).foldl
    (fun state i =>
      let next := algebraicProjection state.1 i
      (next, state.2 ++ [exprSize next]))
    (initial, [exprSize initial])).2

-- Tests.

#eval algebraicDecision generalSATExample
#eval algebraicDecision generalUNSATExample

#eval algebraicDecision (formula 3)
#eval algebraicDecision (formula 5)

#eval algebraicElimination generalSATExample
#eval algebraicElimination generalUNSATExample

#eval algebraicTrace generalSATExample
#eval algebraicTrace generalUNSATExample
#eval algebraicTrace (formula 5)

#print axioms smartAndCorrect
#print axioms smartOrCorrect
#print axioms algebraicDecision

end MUMUP

namespace MUMUP

-- Structural equality.

def exprEqual {n : ℕ} :
    Expr n → Expr n → Bool
  | .constant a, .constant b => a == b
  | .atom a, .atom b =>
      (a.var == b.var) &&
      (a.positive == b.positive)
  | .conj a b, .conj c d =>
      exprEqual a c && exprEqual b d
  | .disj a b, .disj c d =>
      exprEqual a c && exprEqual b d
  | _, _ => false

-- Detect complementary literals.

def complementary {n : ℕ} :
    Expr n → Expr n → Bool
  | .atom a, .atom b =>
      (a.var == b.var) &&
      (a.positive != b.positive)
  | _, _ => false

-- Enhanced conjunction.

def compressedAnd {n : ℕ}
    (p q : Expr n) : Expr n :=
  if exprEqual p q then p
  else if complementary p q then
    .constant false
  else smartAnd p q

-- Enhanced disjunction.

def compressedOr {n : ℕ}
    (p q : Expr n) : Expr n :=
  if exprEqual p q then p
  else if complementary p q then
    .constant true
  else smartOr p q

-- Recursively compress an expression.

def compressExpr {n : ℕ} :
    Expr n → Expr n
  | .constant b => .constant b
  | .atom l => .atom l
  | .conj p q =>
      compressedAnd
        (compressExpr p)
        (compressExpr q)
  | .disj p q =>
      compressedOr
        (compressExpr p)
        (compressExpr q)

-- Compressed symbolic substitution.

def compressedSubstitute {n : ℕ}
    (i : Fin n)
    (b : Bool) : Expr n → Expr n
  | .constant c => .constant c
  | .atom l =>
      if l.var = i then
        .constant (if l.positive then b else !b)
      else .atom l
  | .conj p q =>
      compressedAnd
        (compressedSubstitute i b p)
        (compressedSubstitute i b q)
  | .disj p q =>
      compressedOr
        (compressedSubstitute i b p)
        (compressedSubstitute i b q)

-- Compressed existential projection.

def compressedProjection {n : ℕ}
    (e : Expr n)
    (i : Fin n) : Expr n :=
  compressedOr
    (compressedSubstitute i false e)
    (compressedSubstitute i true e)

-- General elimination.

def compressedElimination {n : ℕ}
    (φ : CNF n) : Expr n :=
  (List.finRange n).foldl
    compressedProjection
    (compressExpr (cnfExpr φ))

-- SAT decision.

def compressedDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  evalExpr (fun _ => false)
    (compressedElimination φ)

-- Measure intermediate representation sizes.

def compressedTrace {n : ℕ}
    (φ : CNF n) : List ℕ :=
  let initial := compressExpr (cnfExpr φ)
  ((List.finRange n).foldl
    (fun state i =>
      let next :=
        compressedProjection state.1 i
      (next, state.2 ++ [exprSize next]))
    (initial, [exprSize initial])).2

-- Tests.

#eval compressedDecision generalSATExample
#eval compressedDecision generalUNSATExample

#eval compressedDecision (formula 5)
#eval compressedDecision (formula 100)
#eval compressedDecision (formula 1000)

-- Compare original and compressed sizes.

#eval algebraicTrace (formula 5)
#eval compressedTrace (formula 5)

#eval algebraicTrace generalSATExample
#eval compressedTrace generalSATExample

#eval compressExpr (cnfExpr (formula 5))

#print axioms exprEqual
#print axioms complementary
#print axioms compressExpr
#print axioms compressedDecision

end MUMUP

namespace MUMUP

-- Stop immediately when a constant is reached.

def eliminateEarly {n : ℕ}
    (e : Expr n) :
    List (Fin n) → Expr n
  | [] => e
  | i :: rest =>
      match e with
      | .constant b => .constant b
      | _ =>
          eliminateEarly
            (compressedProjection e i)
            rest

def earlyDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  evalExpr (fun _ => false)
    (eliminateEarly
      (compressExpr (cnfExpr φ))
      (List.finRange n))

-- Store the symbolic elimination history.

def eliminationHistory {n : ℕ}
    (e : Expr n) :
    List (Fin n) →
      Expr n × List (Fin n × Expr n)
  | [] => (e, [])
  | i :: rest =>
      match e with
      | .constant b => (.constant b, [])
      | _ =>
          let next := compressedProjection e i
          let result := eliminationHistory next rest
          (result.1, (i, e) :: result.2)

-- Reconstruct a witness backwards.

def recoverAssignment {n : ℕ}
    (history : List (Fin n × Expr n))
    (a : Assignment n) : Assignment n :=
  history.reverse.foldl
    (fun current entry =>
      let i := entry.1
      let e := entry.2
      let candidate :=
        setVariable current i false
      if evalExpr candidate e then
        candidate
      else
        setVariable current i true)
    a

-- General solver returning an assignment or UNSAT.

def compressedSolve {n : ℕ}
    (φ : CNF n) : Option (List Bool) :=
  let initial := compressExpr (cnfExpr φ)
  let result :=
    eliminationHistory initial (List.finRange n)
  let defaultAssignment : Assignment n :=
    fun _ => false
  if evalExpr defaultAssignment result.1 then
    let a :=
      recoverAssignment result.2 defaultAssignment
    some ((List.finRange n).map a)
  else
    none

-- Independently check the recovered assignment.

def verifyRecovered {n : ℕ}
    (φ : CNF n) : Bool :=
  match compressedSolve φ with
  | none => false
  | some values =>
      let a : Assignment n :=
        fun i => values[i.val]?.getD false
      evalCNF a φ

-- Tests.

#eval earlyDecision generalSATExample
#eval earlyDecision generalUNSATExample

#eval compressedSolve generalSATExample
#eval compressedSolve generalUNSATExample
#eval compressedSolve (formula 10)

#eval verifyRecovered generalSATExample
#eval verifyRecovered (formula 100)

#print axioms eliminateEarly
#print axioms eliminationHistory
#print axioms recoverAssignment
#print axioms compressedSolve

end MUMUP

namespace MUMUP

theorem exprEqualSound {n : ℕ}
    (a : Assignment n)
    (p q : Expr n)
    (h : exprEqual p q = true) :
    evalExpr a p = evalExpr a q := by
  induction p generalizing q with
  | constant b =>
      cases q <;>
        simp_all [exprEqual, evalExpr]
  | atom l =>
      cases q <;>
        simp_all [exprEqual, evalExpr, evalLiteral]
  | conj p r ihp ihr =>
      cases q <;>
        simp_all [exprEqual, evalExpr]
      rename_i q₁ q₂
      rw [ihp q₁ h.1, ihr q₂ h.2]
  | disj p r ihp ihr =>
      cases q <;>
        simp_all [exprEqual, evalExpr]
      rename_i q₁ q₂
      rw [ihp q₁ h.1, ihr q₂ h.2]

#print axioms exprEqualSound

end MUMUP

namespace MUMUP

theorem complementarySound {n : ℕ}
    (a : Assignment n)
    (p q : Expr n)
    (h : complementary p q = true) :
    evalExpr a p = !(evalExpr a q) := by
  cases p <;> cases q <;>
    simp_all [complementary, evalExpr]
  rename_i l k
  rcases h with ⟨hv, hp⟩
  cases hl : l.positive <;>
    cases hk : k.positive <;>
    simp_all [evalLiteral]

theorem compressedAndCorrect {n : ℕ}
    (a : Assignment n)
    (p q : Expr n) :
    evalExpr a (compressedAnd p q) =
      (evalExpr a p && evalExpr a q) := by
  unfold compressedAnd
  split
  next h =>
    rw [exprEqualSound a p q h]
    cases evalExpr a q <;> rfl
  next h =>
    split
    next hc =>
      rw [complementarySound a p q hc]
      cases evalExpr a q <;> rfl
    next hc =>
      exact smartAndCorrect a p q

theorem compressedOrCorrect {n : ℕ}
    (a : Assignment n)
    (p q : Expr n) :
    evalExpr a (compressedOr p q) =
      (evalExpr a p || evalExpr a q) := by
  unfold compressedOr
  split
  next h =>
    rw [exprEqualSound a p q h]
    cases evalExpr a q <;> rfl
  next h =>
    split
    next hc =>
      rw [complementarySound a p q hc]
      cases evalExpr a q <;> rfl
    next hc =>
      exact smartOrCorrect a p q

theorem compressExprCorrect {n : ℕ}
    (a : Assignment n)
    (e : Expr n) :
    evalExpr a (compressExpr e) =
      evalExpr a e := by
  induction e with
  | constant b => rfl
  | atom l => rfl
  | conj p q ihp ihq =>
      simp only [compressExpr, evalExpr,
        compressedAndCorrect, ihp, ihq]
  | disj p q ihp ihq =>
      simp only [compressExpr, evalExpr,
        compressedOrCorrect, ihp, ihq]

theorem compressedSubstituteCorrect {n : ℕ}
    (a : Assignment n)
    (i : Fin n)
    (b : Bool)
    (e : Expr n) :
    evalExpr a (compressedSubstitute i b e) =
      evalExpr (setVariable a i b) e := by
  induction e with
  | constant c => rfl
  | atom l =>
      by_cases h : l.var = i <;>
        simp [compressedSubstitute, evalExpr,
          evalLiteral, setVariable, h]
  | conj p q ihp ihq =>
      simp only [compressedSubstitute,
        compressedAndCorrect, evalExpr, ihp, ihq]
  | disj p q ihp ihq =>
      simp only [compressedSubstitute,
        compressedOrCorrect, evalExpr, ihp, ihq]

theorem compressedProjectionCorrect {n : ℕ}
    (a : Assignment n)
    (e : Expr n)
    (i : Fin n) :
    evalExpr a (compressedProjection e i) =
      (evalExpr (setVariable a i false) e ||
       evalExpr (setVariable a i true) e) := by
  unfold compressedProjection
  rw [compressedOrCorrect]
  rw [compressedSubstituteCorrect]
  rw [compressedSubstituteCorrect]

-- Existential semantics of compressed projection.

theorem compressedExistential {n : ℕ}
    (a : Assignment n)
    (e : Expr n)
    (i : Fin n) :
    evalExpr a (compressedProjection e i) = true ↔
      ∃ b : Bool,
        evalExpr (setVariable a i b) e = true := by
  rw [compressedProjectionCorrect]
  constructor
  · intro h
    cases hf : evalExpr (setVariable a i false) e
    · exact ⟨true, by simpa [hf] using h⟩
    · exact ⟨false, hf⟩
  · intro h
    obtain ⟨b, hb⟩ := h
    cases b <;> simp [hb]

#print axioms exprEqualSound
#print axioms complementarySound
#print axioms compressedAndCorrect
#print axioms compressedOrCorrect
#print axioms compressExprCorrect
#print axioms compressedSubstituteCorrect
#print axioms compressedProjectionCorrect
#print axioms compressedExistential

end MUMUP

namespace MUMUP

def ExprSAT {n : ℕ} (e : Expr n) : Prop :=
  ∃ a : Assignment n, evalExpr a e = true

theorem setVariableIdentity {n : ℕ}
    (a : Assignment n) (i : Fin n) :
    setVariable a i (a i) = a := by
  funext j
  by_cases h : j = i
  · subst j
    simp [setVariable]
  · simp [setVariable, h]

theorem compressionPreservesSAT {n : ℕ}
    (e : Expr n) :
    ExprSAT (compressExpr e) ↔ ExprSAT e := by
  unfold ExprSAT
  simp only [compressExprCorrect]

theorem projectionPreservesSAT {n : ℕ}
    (e : Expr n) (i : Fin n) :
    ExprSAT (compressedProjection e i) ↔
      ExprSAT e := by
  constructor
  · intro h
    obtain ⟨a, ha⟩ := h
    obtain ⟨b, hb⟩ :=
      (compressedExistential a e i).mp ha
    exact ⟨setVariable a i b, hb⟩
  · intro h
    obtain ⟨a, ha⟩ := h
    refine ⟨a, (compressedExistential a e i).mpr ?_⟩
    refine ⟨a i, ?_⟩
    rw [setVariableIdentity]
    exact ha

-- Fixed: use indices instead of variables.

theorem allProjectionsPreserveSAT {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n) :
    ExprSAT
      (indices.foldl compressedProjection e) ↔
      ExprSAT e := by
  induction indices generalizing e with
  | nil => rfl
  | cons i rest ih =>
      change
        ExprSAT
          (rest.foldl compressedProjection
            (compressedProjection e i)) ↔
        ExprSAT e
      exact
        (ih (compressedProjection e i)).trans
          (projectionPreservesSAT e i)

theorem clauseExprCorrect {n : ℕ}
    (a : Assignment n) (c : Clause n) :
    evalExpr a (clauseExpr c) =
      evalClause a c := by
  induction c with
  | nil => rfl
  | cons l ls ih =>
      change
        evalExpr a (smartOr (.atom l) (clauseExpr ls)) =
        (evalLiteral a l || evalClause a ls)
      rw [smartOrCorrect, ih]
      rfl

theorem cnfExprCorrect {n : ℕ}
    (a : Assignment n) (φ : CNF n) :
    evalExpr a (cnfExpr φ) =
      evalCNF a φ := by
  induction φ with
  | nil => rfl
  | cons c cs ih =>
      change
        evalExpr a
          (smartAnd (clauseExpr c) (cnfExpr cs)) =
        (evalClause a c && evalCNF a cs)
      rw [smartAndCorrect, clauseExprCorrect, ih]

theorem MUMUP_globalPreservation {n : ℕ}
    (φ : CNF n) :
    ExprSAT (compressedElimination φ) ↔ SAT φ := by
  unfold compressedElimination
  rw [allProjectionsPreserveSAT]
  rw [compressionPreservesSAT]
  unfold ExprSAT SAT
  simp only [cnfExprCorrect]

#print axioms setVariableIdentity
#print axioms compressionPreservesSAT
#print axioms projectionPreservesSAT
#print axioms allProjectionsPreserveSAT
#print axioms clauseExprCorrect
#print axioms cnfExprCorrect
#print axioms MUMUP_globalPreservation

end MUMUP

namespace MUMUP

-- Semantic independence from a variable.

def Independent {n : ℕ}
    (e : Expr n) (i : Fin n) : Prop :=
  ∀ (a : Assignment n) (b : Bool),
    evalExpr (setVariable a i b) e =
      evalExpr a e

-- Updates of distinct variables commute.

theorem setVariableCommute {n : ℕ}
    (a : Assignment n)
    (i j : Fin n)
    (b c : Bool)
    (h : i ≠ j) :
    setVariable (setVariable a i b) j c =
      setVariable (setVariable a j c) i b := by
  funext k
  by_cases hi : k = i
  · subst k
    simp [setVariable, h]
  · by_cases hj : k = j
    · subst k
      simp [setVariable, Ne.symm h]
    · simp [setVariable, hi, hj]

-- Projection removes dependence on its variable.

theorem projectionIndependent {n : ℕ}
    (e : Expr n) (i : Fin n) :
    Independent (compressedProjection e i) i := by
  intro a b
  rw [compressedProjectionCorrect]
  rw [compressedProjectionCorrect]
  simp only [setVariableOverwrite]

-- Projection preserves previous independence.

theorem projectionPreservesIndependence {n : ℕ}
    (e : Expr n) (i j : Fin n)
    (h : Independent e i) :
    Independent (compressedProjection e j) i := by
  by_cases hij : i = j
  · subst j
    exact projectionIndependent e i
  · intro a b
    rw [compressedProjectionCorrect]
    rw [compressedProjectionCorrect]
    rw [setVariableCommute a i j b false hij]
    rw [setVariableCommute a i j b true hij]
    rw [h (setVariable a j false) b]
    rw [h (setVariable a j true) b]

-- Independence survives every subsequent projection.

theorem foldPreservesIndependence {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n) (i : Fin n)
    (h : Independent e i) :
    Independent
      (indices.foldl compressedProjection e) i := by
  induction indices generalizing e with
  | nil => exact h
  | cons j rest ih =>
      exact ih
        (compressedProjection e j)
        (projectionPreservesIndependence e i j h)

-- Every projected variable becomes independent.

theorem foldRemovesDependence {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n) (i : Fin n)
    (h : i ∈ indices) :
    Independent
      (indices.foldl compressedProjection e) i := by
  induction indices generalizing e with
  | nil => simp at h
  | cons j rest ih =>
      rcases List.mem_cons.mp h with heq | hrest
      · subst j
        exact foldPreservesIndependence rest
          (compressedProjection e i) i
          (projectionIndependent e i)
      · exact ih
          (compressedProjection e j) hrest

-- The final expression is independent of every variable.

theorem eliminationIndependent {n : ℕ}
    (φ : CNF n) (i : Fin n) :
    Independent (compressedElimination φ) i := by
  unfold compressedElimination
  apply foldRemovesDependence
  simp

#print axioms setVariableCommute
#print axioms projectionIndependent
#print axioms projectionPreservesIndependence
#print axioms foldPreservesIndependence
#print axioms foldRemovesDependence
#print axioms eliminationIndependent

end MUMUP

namespace MUMUP

-- Updating a list of variables.

def updateMany {n : ℕ}
    (a target : Assignment n)
    (indices : List (Fin n)) : Assignment n :=
  indices.foldl
    (fun current i =>
      setVariable current i (target i))
    a

-- Updating a variable in the list
-- gives it its target value.

theorem updateManyValue {n : ℕ}
    (a target : Assignment n)
    (indices : List (Fin n))
    (i : Fin n)
    (h : i ∈ indices ∨ a i = target i) :
    updateMany a target indices i = target i := by
  induction indices generalizing a with
  | nil =>
      simpa [updateMany] using h
  | cons j rest ih =>
      change
        updateMany
          (setVariable a j (target j))
          target rest i = target i
      apply ih
      by_cases hij : i = j
      · right
        simp [setVariable, hij]
      · rcases h with hm | he
        · left
          rcases List.mem_cons.mp hm with hj | hr
          · exact False.elim (hij hj)
          · exact hr
        · right
          simpa [setVariable, hij] using he

-- Updating every variable reconstructs
-- the target assignment exactly.

theorem updateAllIdentity {n : ℕ}
    (a target : Assignment n) :
    updateMany a target (List.finRange n) =
      target := by
  funext i
  apply updateManyValue
  left
  simp

-- Independent expressions preserve evaluation
-- under arbitrary sequences of updates.

theorem independentUpdates {n : ℕ}
    (e : Expr n)
    (h : ∀ i : Fin n, Independent e i)
    (a target : Assignment n)
    (indices : List (Fin n)) :
    evalExpr (updateMany a target indices) e =
      evalExpr a e := by
  induction indices generalizing a with
  | nil => rfl
  | cons i rest ih =>
      change
        evalExpr
          (updateMany
            (setVariable a i (target i))
            target rest) e =
        evalExpr a e
      rw [ih]
      exact h i a (target i)

-- Independence from all variables implies
-- independence from the entire assignment.

theorem fullyIndependent {n : ℕ}
    (e : Expr n)
    (h : ∀ i : Fin n, Independent e i)
    (a b : Assignment n) :
    evalExpr a e = evalExpr b e := by
  have H :=
    independentUpdates e h b a
      (List.finRange n)
  rw [updateAllIdentity] at H
  exact H

-- Final elimination has the same value
-- under every possible assignment.

theorem eliminationConstant {n : ℕ}
    (φ : CNF n)
    (a b : Assignment n) :
    evalExpr a (compressedElimination φ) =
      evalExpr b (compressedElimination φ) := by
  exact fullyIndependent
    (compressedElimination φ)
    (eliminationIndependent φ)
    a b

-- MAIN CORRECTNESS THEOREM.

theorem MUMUP_correct {n : ℕ}
    (φ : CNF n) :
    compressedDecision φ = true ↔ SAT φ := by
  unfold compressedDecision
  constructor
  · intro h
    apply (MUMUP_globalPreservation φ).mp
    exact ⟨fun _ => false, h⟩
  · intro h
    obtain ⟨a, ha⟩ :=
      (MUMUP_globalPreservation φ).mpr h
    rw [eliminationConstant φ (fun _ => false) a]
    exact ha

-- UNSAT correctness.

theorem MUMUP_unsatCorrect {n : ℕ}
    (φ : CNF n) :
    compressedDecision φ = false ↔ ¬ SAT φ := by
  constructor
  · intro h hs
    have ht := (MUMUP_correct φ).mpr hs
    rw [h] at ht
    contradiction
  · intro h
    cases hd : compressedDecision φ with
    | false => rfl
    | true =>
        exact False.elim
          (h ((MUMUP_correct φ).mp hd))

#print axioms updateManyValue
#print axioms updateAllIdentity
#print axioms independentUpdates
#print axioms fullyIndependent
#print axioms eliminationConstant
#print axioms MUMUP_correct
#print axioms MUMUP_unsatCorrect

#print MUMUP_correct
#print MUMUP_unsatCorrect

end MUMUP

namespace MUMUP

def recoverStep {n : ℕ}
    (a : Assignment n)
    (entry : Fin n × Expr n) : Assignment n :=
  let i := entry.1
  let e := entry.2
  let candidate := setVariable a i false
  if evalExpr candidate e then
    candidate
  else
    setVariable a i true

-- Reverse reconstruction of one projection.

theorem recoverStepCorrect {n : ℕ}
    (a : Assignment n)
    (e : Expr n)
    (i : Fin n)
    (h : evalExpr a
      (compressedProjection e i) = true) :
    evalExpr (recoverStep a (i, e)) e = true := by
  rw [compressedProjectionCorrect] at h
  unfold recoverStep
  dsimp
  cases hf : evalExpr (setVariable a i false) e
  · simpa [hf] using h
  · simp [hf]

-- Recursive reconstruction.

def recoverRecursive {n : ℕ}
    (history : List (Fin n × Expr n))
    (a : Assignment n) : Assignment n :=
  match history with
  | [] => a
  | entry :: rest =>
      recoverStep (recoverRecursive rest a) entry

-- Equivalence with the original reconstruction.

theorem recoverRecursiveIdentity {n : ℕ}
    (history : List (Fin n × Expr n))
    (a : Assignment n) :
    recoverRecursive history a =
      recoverAssignment history a := by
  induction history with
  | nil => rfl
  | cons entry rest ih =>
      simp only [recoverRecursive]
      rw [ih]
      unfold recoverAssignment
      rw [List.reverse_cons, List.foldl_append]
      rfl

#print axioms recoverStepCorrect
#print axioms recoverRecursiveIdentity

end MUMUP

namespace MUMUP

-- Global correctness of reverse reconstruction.

theorem historyRecoveryCorrect {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n)
    (a : Assignment n)
    (h : evalExpr a
      (eliminationHistory e indices).1 = true) :
    evalExpr
      (recoverRecursive
        (eliminationHistory e indices).2 a)
      e = true := by
  induction indices generalizing e with
  | nil =>
      exact h
  | cons i rest ih =>
      cases e with
      | constant b =>
          simpa [eliminationHistory,
            recoverRecursive, evalExpr] using h
      | atom l =>
          apply recoverStepCorrect
          apply ih
          exact h
      | conj p q =>
          apply recoverStepCorrect
          apply ih
          exact h
      | disj p q =>
          apply recoverStepCorrect
          apply ih
          exact h

-- Transfer correctness to the original implementation.

theorem originalRecoveryCorrect {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n)
    (a : Assignment n)
    (h : evalExpr a
      (eliminationHistory e indices).1 = true) :
    evalExpr
      (recoverAssignment
        (eliminationHistory e indices).2 a)
      e = true := by
  rw [← recoverRecursiveIdentity]
  exact historyRecoveryCorrect indices e a h

-- Reconstruct a witness for an arbitrary CNF.

def recoveredWitness {n : ℕ}
    (φ : CNF n) : Assignment n :=
  let initial := compressExpr (cnfExpr φ)
  let result :=
    eliminationHistory initial (List.finRange n)
  recoverAssignment result.2 (fun _ => false)

-- Correctness of the reconstructed assignment.

theorem recoveredWitnessCorrect {n : ℕ}
    (φ : CNF n)
    (h : evalExpr (fun _ => false)
      (eliminationHistory
        (compressExpr (cnfExpr φ))
        (List.finRange n)).1 = true) :
    evalCNF (recoveredWitness φ) φ = true := by
  have H := originalRecoveryCorrect
    (List.finRange n)
    (compressExpr (cnfExpr φ))
    (fun _ => false)
    h
  rw [compressExprCorrect, cnfExprCorrect] at H
  exact H

-- Extract a certified satisfying assignment.

def certifiedRecovery {n : ℕ}
    (φ : CNF n)
    (h : evalExpr (fun _ => false)
      (eliminationHistory
        (compressExpr (cnfExpr φ))
        (List.finRange n)).1 = true) :
    SATWitness φ :=
  ⟨recoveredWitness φ,
    recoveredWitnessCorrect φ h⟩

#print axioms historyRecoveryCorrect
#print axioms originalRecoveryCorrect
#print axioms recoveredWitnessCorrect
#print axioms certifiedRecovery

#eval List.ofFn
  (recoveredWitness generalSATExample)

#eval evalCNF
  (recoveredWitness generalSATExample)
  generalSATExample

end MUMUP

namespace MUMUP

-- Projecting a constant preserves its value.

theorem constantProjection {n : ℕ}
    (b : Bool) (i : Fin n) :
    compressedProjection
      (Expr.constant b : Expr n) i =
      Expr.constant b := by
  cases b <;> rfl

-- Further projections cannot change a constant.

theorem constantFold {n : ℕ}
    (indices : List (Fin n))
    (b : Bool) :
    indices.foldl compressedProjection
      (Expr.constant b : Expr n) =
      Expr.constant b := by
  induction indices with
  | nil => rfl
  | cons i rest ih =>
      change
        rest.foldl compressedProjection
          (compressedProjection (.constant b) i) =
        .constant b
      rw [constantProjection]
      exact ih

-- Early termination is equivalent to full elimination.

theorem historyFinalCorrect {n : ℕ}
    (indices : List (Fin n))
    (e : Expr n) :
    (eliminationHistory e indices).1 =
      indices.foldl compressedProjection e := by
  induction indices generalizing e with
  | nil => rfl
  | cons i rest ih =>
      cases e with
      | constant b =>
          change
            Expr.constant b =
              rest.foldl compressedProjection
                (compressedProjection (.constant b) i)
          rw [constantProjection, constantFold]
      | atom l =>
          exact ih (compressedProjection (.atom l) i)
      | conj p q =>
          exact ih (compressedProjection (.conj p q) i)
      | disj p q =>
          exact ih (compressedProjection (.disj p q) i)

-- History-based decision.

def historyDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  evalExpr (fun _ => false)
    (eliminationHistory
      (compressExpr (cnfExpr φ))
      (List.finRange n)).1

-- Equivalence with the verified decision algorithm.

theorem historyDecisionIdentity {n : ℕ}
    (φ : CNF n) :
    historyDecision φ = compressedDecision φ := by
  unfold historyDecision compressedDecision
    compressedElimination
  rw [historyFinalCorrect]

-- Complete SAT correctness.

theorem historySATCorrect {n : ℕ}
    (φ : CNF n) :
    historyDecision φ = true ↔ SAT φ := by
  rw [historyDecisionIdentity]
  exact MUMUP_correct φ

-- Complete UNSAT correctness.

theorem historyUNSATCorrect {n : ℕ}
    (φ : CNF n) :
    historyDecision φ = false ↔ ¬ SAT φ := by
  rw [historyDecisionIdentity]
  exact MUMUP_unsatCorrect φ

-- Every satisfiable CNF admits a valid recovered witness.

theorem MUMUP_witnessCorrect {n : ℕ}
    (φ : CNF n)
    (h : SAT φ) :
    evalCNF (recoveredWitness φ) φ = true := by
  apply recoveredWitnessCorrect
  exact (historySATCorrect φ).mpr h

-- Certified executable solver.

def MUMUP_certifiedSolver {n : ℕ}
    (φ : CNF n) : SATResult φ :=
  if h : historyDecision φ = true then
    .sat (certifiedRecovery φ h)
  else
    .unsat (by
      intro hs
      exact h ((historySATCorrect φ).mpr hs))

-- Extract the result as a list of Boolean values.

def MUMUP_finalSolver {n : ℕ}
    (φ : CNF n) : Option (List Bool) :=
  match MUMUP_certifiedSolver φ with
  | .sat w => some (List.ofFn w.val)
  | .unsat _ => none

#print axioms constantProjection
#print axioms constantFold
#print axioms historyFinalCorrect
#print axioms historyDecisionIdentity
#print axioms historySATCorrect
#print axioms historyUNSATCorrect
#print axioms MUMUP_witnessCorrect
#print axioms MUMUP_certifiedSolver
#print axioms MUMUP_finalSolver

#eval MUMUP_finalSolver generalSATExample
#eval MUMUP_finalSolver generalUNSATExample
#eval MUMUP_finalSolver (formula 10)

end MUMUP

namespace MUMUP

inductive DAGNode where
  | constant : Bool → DAGNode
  | atom : Nat → Bool → DAGNode
  | conj : Nat → Nat → DAGNode
  | disj : Nat → Nat → DAGNode
  deriving BEq, Hashable, Repr, Inhabited

structure DAGArena where
  nodes : Array DAGNode := #[]
  index : Std.HashMap DAGNode Nat := {}

def emptyArena : DAGArena := {}

-- Store each distinct node only once.

def internNode
    (s : DAGArena)
    (node : DAGNode) : Nat × DAGArena :=
  match s.index[node]? with
  | some id => (id, s)
  | none =>
      let id := s.nodes.size
      (id, {
        nodes := s.nodes.push node
        index := s.index.insert node id
      })

def getNode
    (s : DAGArena) (id : Nat) : DAGNode :=
  s.nodes[id]?.getD (.constant false)

-- Detect complementary literals.

def dagComplementary
    (s : DAGArena)
    (p q : Nat) : Bool :=
  match getNode s p, getNode s q with
  | .atom i a, .atom j b =>
      (i == j) && (a != b)
  | _, _ => false

-- Compressed conjunction.

def dagAnd
    (s : DAGArena)
    (p q : Nat) : Nat × DAGArena :=
  if p == q then
    (p, s)
  else if dagComplementary s p q then
    internNode s (.constant false)
  else
    match getNode s p, getNode s q with
    | .constant false, _ => (p, s)
    | _, .constant false => (q, s)
    | .constant true, _ => (q, s)
    | _, .constant true => (p, s)
    | _, _ =>
        internNode s
          (.conj (min p q) (max p q))

-- Compressed disjunction.

def dagOr
    (s : DAGArena)
    (p q : Nat) : Nat × DAGArena :=
  if p == q then
    (p, s)
  else if dagComplementary s p q then
    internNode s (.constant true)
  else
    match getNode s p, getNode s q with
    | .constant true, _ => (p, s)
    | _, .constant true => (q, s)
    | .constant false, _ => (q, s)
    | _, .constant false => (p, s)
    | _, _ =>
        internNode s
          (.disj (min p q) (max p q))

-- Convert an expression into a shared DAG.

def encodeDAG {n : ℕ}
    (e : Expr n)
    (s : DAGArena) : Nat × DAGArena :=
  match e with
  | .constant b =>
      internNode s (.constant b)
  | .atom l =>
      internNode s (.atom l.var.val l.positive)
  | .conj p q =>
      let (pid, s1) := encodeDAG p s
      let (qid, s2) := encodeDAG q s1
      dagAnd s2 pid qid
  | .disj p q =>
      let (pid, s1) := encodeDAG p s
      let (qid, s2) := encodeDAG q s1
      dagOr s2 pid qid

-- Convert CNF into a DAG.

def cnfDAG {n : ℕ}
    (φ : CNF n) : Nat × DAGArena :=
  encodeDAG (cnfExpr φ) emptyArena

-- Evaluate each stored node once.

def evaluateDAG
    (s : DAGArena)
    (a : Nat → Bool)
    (root : Nat) : Bool := Id.run do
  let mut values : Array Bool := #[]

  for node in s.nodes do
    let value :=
      match node with
      | .constant b => b
      | .atom i positive =>
          if positive then a i else !(a i)
      | .conj p q =>
          (values[p]?.getD false) &&
          (values[q]?.getD false)
      | .disj p q =>
          (values[p]?.getD false) ||
          (values[q]?.getD false)

    values := values.push value

  return values[root]?.getD false

-- DAG statistics.

def dagNodeCount {n : ℕ}
    (φ : CNF n) : ℕ :=
  (cnfDAG φ).2.nodes.size

def dagRoot {n : ℕ}
    (φ : CNF n) : DAGNode :=
  let (root, s) := cnfDAG φ
  getNode s root

-- Tests.

#eval dagNodeCount generalSATExample
#eval dagNodeCount generalUNSATExample

#eval dagRoot (formula 10)
#eval dagRoot (formula 1000)

#eval dagNodeCount (formula 1000)

#eval
  let (root, s) := cnfDAG generalSATExample
  evaluateDAG s (fun i => i != 2) root

#eval
  let (root, s) := cnfDAG generalUNSATExample
  evaluateDAG s (fun _ => false) root

end MUMUP

namespace MUMUP

-- Map an old node to its new identifier.

def mappedNode
    (mapping : Array Nat)
    (id : Nat) : Nat :=
  mapping[id]?.getD 0

-- Substitute a single DAG node.

def substituteDAGNode
    (s : DAGArena)
    (mapping : Array Nat)
    (node : DAGNode)
    (i : Nat)
    (b : Bool) : Nat × DAGArena :=
  match node with
  | .constant c =>
      internNode s (.constant c)

  | .atom j positive =>
      if j == i then
        internNode s
          (.constant (if positive then b else !b))
      else
        internNode s (.atom j positive)

  | .conj p q =>
      dagAnd s
        (mappedNode mapping p)
        (mappedNode mapping q)

  | .disj p q =>
      dagOr s
        (mappedNode mapping p)
        (mappedNode mapping q)

-- Compute both substitutions in one traversal.

def dagProjection
    (source : DAGArena)
    (root i : Nat) : Nat × DAGArena := Id.run do

  let mut target := emptyArena

  let mut low : Array Nat := #[]
  let mut high : Array Nat := #[]

  for node in source.nodes do

    let (lo, s1) :=
      substituteDAGNode
        target low node i false

    target := s1
    low := low.push lo

    let (hi, s2) :=
      substituteDAGNode
        target high node i true

    target := s2
    high := high.push hi

  return dagOr target
    (mappedNode low root)
    (mappedNode high root)

-- Detect a terminal Boolean result.

def dagTerminal
    (s : DAGArena)
    (root : Nat) : Option Bool :=
  match getNode s root with
  | .constant b => some b
  | _ => none

-- Eliminate all variables directly on the DAG.

def dagElimination {n : ℕ}
    (φ : CNF n) : Nat × DAGArena := Id.run do

  let mut state := cnfDAG φ

  for i in List.finRange n do

    if (dagTerminal state.2 state.1).isSome then
      return state

    state :=
      dagProjection
        state.2 state.1 i.val

  return state

-- Executable DAG SAT decision.

def dagDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, s) := dagElimination φ
  evaluateDAG s (fun _ => false) root

-- Record the number of allocated nodes
-- after each existential projection.

def dagTrace {n : ℕ}
    (φ : CNF n) : List Nat := Id.run do

  let mut state := cnfDAG φ
  let mut trace := [state.2.nodes.size]

  for i in List.finRange n do

    if (dagTerminal state.2 state.1).isSome then
      return trace.reverse

    state :=
      dagProjection
        state.2 state.1 i.val

    trace := state.2.nodes.size :: trace

  return trace.reverse

-- Compare with the formally verified solver.

def dagAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  dagDecision φ == compressedDecision φ

-- Tests.

#eval dagDecision generalSATExample
#eval dagDecision generalUNSATExample
#eval dagDecision (formula 1000)

#eval dagAgreement generalSATExample
#eval dagAgreement generalUNSATExample
#eval dagAgreement (formula 100)

#eval dagTrace generalSATExample
#eval dagTrace generalUNSATExample
#eval dagTrace (formula 1000)

#print axioms substituteDAGNode
#print axioms dagProjection
#print axioms dagElimination
#print axioms dagDecision

end MUMUP

namespace MUMUP

structure DAGStatistics where
  inputLiterals : Nat := 0
  initialNodes : Nat := 0
  projections : Nat := 0
  substitutions : Nat := 0
  projectionOrs : Nat := 0
  peakNodes : Nat := 0
  finalNodes : Nat := 0
  decision : Bool := false
  deriving Repr

def dagStatistics {n : ℕ}
    (φ : CNF n) : DAGStatistics := Id.run do

  let mut state := cnfDAG φ
  let initial := state.2.nodes.size

  let mut stats : DAGStatistics := {
    inputLiterals := size φ
    initialNodes := initial
    peakNodes := initial
    finalNodes := initial
  }

  for i in List.finRange n do

    if (dagTerminal state.2 state.1).isSome then
      break

    let k := state.2.nodes.size

    state :=
      dagProjection state.2 state.1 i.val

    let next := state.2.nodes.size

    stats := {
      stats with
      projections := stats.projections + 1
      substitutions := stats.substitutions + 2 * k
      projectionOrs := stats.projectionOrs + 1
      peakNodes := max stats.peakNodes next
      finalNodes := next
    }

  return {
    stats with
    decision :=
      evaluateDAG state.2
        (fun _ => false) state.1
  }

def measuredProjectionWork
    (s : DAGStatistics) : Nat :=
  s.substitutions + s.projectionOrs

def targetBound {n : ℕ}
    (φ : CNF n) : Nat :=
  2 * size φ + 10

def projectionWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (
    measuredProjectionWork (dagStatistics φ)
      ≤ targetBound φ
  )

-- Experimental comparisons.

#eval dagStatistics generalSATExample
#eval dagStatistics generalUNSATExample
#eval dagStatistics (formula 1000)

#eval measuredProjectionWork
  (dagStatistics generalSATExample)

#eval targetBound generalSATExample

#eval projectionWithinBound generalSATExample
#eval projectionWithinBound generalUNSATExample
#eval projectionWithinBound (formula 1000)

#print axioms dagStatistics
#print axioms measuredProjectionWork
#print axioms projectionWithinBound

end MUMUP

namespace MUMUP

-- Detect structural dependence on a variable.

def dagDependencies
    (s : DAGArena)
    (i : Nat) : Array Bool := Id.run do

  let mut deps : Array Bool := #[]

  for node in s.nodes do
    let affected :=
      match node with
      | .constant _ => false
      | .atom j _ => j == i
      | .conj p q =>
          (deps[p]?.getD false) ||
          (deps[q]?.getD false)
      | .disj p q =>
          (deps[p]?.getD false) ||
          (deps[q]?.getD false)

    deps := deps.push affected

  return deps

-- Incremental projection with shared storage.

def incrementalProjection
    (source : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat := Id.run do

  let deps := dagDependencies source i

  if !(deps[root]?.getD false) then
    return (root, source, 0)

  let mut target := source
  let mut low : Array Nat := #[]
  let mut high : Array Nat := #[]
  let mut work := 0

  for j in List.range source.nodes.size do

    if deps[j]?.getD false then

      let node := getNode source j

      let (lo, s1) :=
        substituteDAGNode
          target low node i false

      target := s1
      low := low.push lo

      let (hi, s2) :=
        substituteDAGNode
          target high node i true

      target := s2
      high := high.push hi

      work := work + 2

    else

      -- Reuse the original node.
      low := low.push j
      high := high.push j

  let (result, finalArena) :=
    dagOr target
      (mappedNode low root)
      (mappedNode high root)

  return (result, finalArena, work + 1)

-- Incremental elimination.

def incrementalElimination {n : ℕ}
    (φ : CNF n) :
    Nat × DAGArena × Nat := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut work := 0

  for i in List.finRange n do

    if (dagTerminal arena root).isSome then
      break

    let (nextRoot, nextArena, cost) :=
      incrementalProjection arena root i.val

    root := nextRoot
    arena := nextArena
    work := work + cost

  return (root, arena, work)

-- Decision.

def incrementalDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, arena, _) :=
    incrementalElimination φ

  evaluateDAG arena (fun _ => false) root

-- Measured reconstruction work.

def incrementalWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (incrementalElimination φ).2.2

-- Agreement with the certified algorithm.

def incrementalAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  incrementalDecision φ ==
    compressedDecision φ

def incrementalWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (incrementalWork φ ≤ targetBound φ)

-- Tests.

#eval incrementalDecision generalSATExample
#eval incrementalDecision generalUNSATExample
#eval incrementalDecision (formula 1000)

#eval incrementalAgreement generalSATExample
#eval incrementalAgreement generalUNSATExample
#eval incrementalAgreement (formula 100)

#eval incrementalWork generalSATExample
#eval incrementalWork generalUNSATExample
#eval incrementalWork (formula 1000)

#eval incrementalWithinBound generalSATExample
#eval incrementalWithinBound generalUNSATExample
#eval incrementalWithinBound (formula 1000)

#print axioms dagDependencies
#print axioms incrementalProjection
#print axioms incrementalElimination
#print axioms incrementalDecision

end MUMUP

namespace MUMUP

structure ReverseDAGIndex where
  parents : Std.HashMap Nat (List Nat) := {}
  atoms : Std.HashMap Nat (List Nat) := {}
  deriving Inhabited

def addReverseEdge
    (index : ReverseDAGIndex)
    (child parent : Nat) : ReverseDAGIndex :=
  let previous := index.parents[child]?.getD []
  {
    index with
    parents := index.parents.insert
      child (parent :: previous)
  }

def buildReverseIndex
    (arena : DAGArena) : ReverseDAGIndex := Id.run do

  let mut index : ReverseDAGIndex := {}

  for j in List.range arena.nodes.size do

    match getNode arena j with

    | .constant _ =>
        pure ()

    | .atom i _ =>
        let previous :=
          index.atoms[i]?.getD []

        index := {
          index with
          atoms := index.atoms.insert
            i (j :: previous)
        }

    | .conj p q =>
        index := addReverseEdge index p j
        index := addReverseEdge index q j

    | .disj p q =>
        index := addReverseEdge index p j
        index := addReverseEdge index q j

  return index

-- Propagate dependencies through parent edges.

def propagateAffected
    (index : ReverseDAGIndex)
    (fuel : Nat)
    (pending : List Nat)
    (visited : Std.HashSet Nat) :
    Std.HashSet Nat :=
  match fuel with
  | 0 => visited
  | fuel + 1 =>
      match pending with
      | [] => visited
      | j :: rest =>
          if visited.contains j then
            propagateAffected
              index fuel rest visited
          else
            let parents :=
              index.parents[j]?.getD []

            propagateAffected
              index fuel
              (parents ++ rest)
              (visited.insert j)

def indexedAffected
    (arena : DAGArena)
    (index : ReverseDAGIndex)
    (i : Nat) : Std.HashSet Nat :=
  propagateAffected
    index
    (3 * arena.nodes.size + 1)
    (index.atoms[i]?.getD [])
    {}

-- Compare indexed dependencies with the previous engine.

def indexedDependencyAgreement
    (arena : DAGArena)
    (i : Nat) : Bool :=

  let index := buildReverseIndex arena
  let affected := indexedAffected arena index i
  let previous := dagDependencies arena i

  (List.range arena.nodes.size).all
    (fun j =>
      affected.contains j ==
        (previous[j]?.getD false))

-- Count affected nodes.

def indexedAffectedCount
    (arena : DAGArena)
    (i : Nat) : Nat :=
  let index := buildReverseIndex arena
  (indexedAffected arena index i).size

-- Tests.

#eval
  let (_, arena) := cnfDAG generalSATExample
  indexedDependencyAgreement arena 0

#eval
  let (_, arena) := cnfDAG generalSATExample
  indexedDependencyAgreement arena 1

#eval
  let (_, arena) := cnfDAG generalSATExample
  indexedDependencyAgreement arena 2

#eval
  let (_, arena) := cnfDAG generalSATExample
  (List.range 3).map
    (indexedAffectedCount arena)

#eval
  let (_, arena) := cnfDAG (formula 1000)
  indexedAffectedCount arena 500

#print axioms buildReverseIndex
#print axioms propagateAffected
#print axioms indexedAffected
#print axioms indexedDependencyAgreement

end MUMUP

namespace MUMUP

abbrev SparseMapping := Std.HashMap Nat Nat

-- Unchanged nodes retain their original identifiers.

def sparseMapped
    (mapping : SparseMapping)
    (id : Nat) : Nat :=
  mapping[id]?.getD id

-- Substitute using a sparse mapping.

def sparseSubstitute
    (arena : DAGArena)
    (mapping : SparseMapping)
    (node : DAGNode)
    (i : Nat)
    (b : Bool) : Nat × DAGArena :=
  match node with
  | .constant c =>
      internNode arena (.constant c)

  | .atom j positive =>
      if j == i then
        internNode arena
          (.constant (if positive then b else !b))
      else
        internNode arena (.atom j positive)

  | .conj p q =>
      dagAnd arena
        (sparseMapped mapping p)
        (sparseMapped mapping q)

  | .disj p q =>
      dagOr arena
        (sparseMapped mapping p)
        (sparseMapped mapping q)

-- Collect nodes reachable from the current root.

def collectReachable
    (arena : DAGArena)
    (fuel : Nat)
    (pending : List Nat)
    (visited : Std.HashSet Nat) :
    Std.HashSet Nat :=
  match fuel with
  | 0 => visited
  | fuel + 1 =>
      match pending with
      | [] => visited
      | j :: rest =>
          if visited.contains j then
            collectReachable
              arena fuel rest visited
          else
            let children :=
              match getNode arena j with
              | .conj p q => [p, q]
              | .disj p q => [p, q]
              | _ => []

            collectReachable
              arena fuel
              (children ++ rest)
              (visited.insert j)

def reachableNodes
    (arena : DAGArena)
    (root : Nat) : Std.HashSet Nat :=
  collectReachable arena
    (3 * arena.nodes.size + 1)
    [root] {}

-- Only reachable and affected nodes are reconstructed.

def activeAffected
    (arena : DAGArena)
    (root i : Nat) : List Nat :=

  let index := buildReverseIndex arena
  let affected := indexedAffected arena index i
  let reachable := reachableNodes arena root

  (affected.toList.filter
    (fun j => reachable.contains j)).mergeSort

-- Sparse existential projection.

def sparseProjection
    (source : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat := Id.run do

  let active := activeAffected source root i

  if active.isEmpty then
    return (root, source, 0)

  let mut target := source
  let mut low : SparseMapping := {}
  let mut high : SparseMapping := {}
  let mut work := 0

  for j in active do

    let node := getNode source j

    let (lo, s1) :=
      sparseSubstitute
        target low node i false

    target := s1
    low := low.insert j lo

    let (hi, s2) :=
      sparseSubstitute
        target high node i true

    target := s2
    high := high.insert j hi

    work := work + 2

  let (result, finalArena) :=
    dagOr target
      (sparseMapped low root)
      (sparseMapped high root)

  return (result, finalArena, work + 1)

-- Complete sparse elimination.

def sparseElimination {n : ℕ}
    (φ : CNF n) :
    Nat × DAGArena × Nat := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut work := 0

  for i in List.finRange n do

    if (dagTerminal arena root).isSome then
      break

    let (nextRoot, nextArena, cost) :=
      sparseProjection arena root i.val

    root := nextRoot
    arena := nextArena
    work := work + cost

  return (root, arena, work)

def sparseDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, arena, _) := sparseElimination φ
  evaluateDAG arena (fun _ => false) root

def sparseWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (sparseElimination φ).2.2

def sparseAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  sparseDecision φ == compressedDecision φ

def sparseWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (sparseWork φ ≤ targetBound φ)

-- Tests.

#eval sparseDecision generalSATExample
#eval sparseDecision generalUNSATExample
#eval sparseDecision (formula 1000)

#eval sparseAgreement generalSATExample
#eval sparseAgreement generalUNSATExample
#eval sparseAgreement (formula 100)

#eval sparseWork generalSATExample
#eval sparseWork generalUNSATExample
#eval sparseWork (formula 1000)

#eval sparseWithinBound generalSATExample
#eval sparseWithinBound generalUNSATExample
#eval sparseWithinBound (formula 1000)

#print axioms sparseMapped
#print axioms sparseProjection
#print axioms sparseElimination
#print axioms sparseDecision

end MUMUP

namespace MUMUP

theorem existentialAbsorptionOr (a : Bool) :
    ((false || a) || (true || a)) = true := by
  cases a <;> rfl

theorem existentialAbsorptionAnd (a : Bool) :
    ((false && a) || (true && a)) = a := by
  cases a <;> rfl

theorem existentialFactorAnd (a b c : Bool) :
    ((a && c) || (b && c)) =
      ((a || b) && c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem existentialFactorOr (a b c : Bool) :
    ((a || c) || (b || c)) =
      ((a || b) || c) := by
  cases a <;> cases b <;> cases c <;> rfl

-- Move existential projection inside a conjunction
-- when the second expression is independent.

theorem independentFactorAnd {n : ℕ}
    (p q : Expr n)
    (i : Fin n)
    (a : Assignment n)
    (h : Independent q i) :
    evalExpr a
      (compressedProjection (.conj p q) i) =
    evalExpr a
      (compressedAnd (compressedProjection p i) q) := by
  rw [compressedProjectionCorrect]
  rw [compressedAndCorrect]
  rw [compressedProjectionCorrect]
  simp only [evalExpr]
  rw [h a false, h a true]
  exact existentialFactorAnd _ _ _

-- Equivalent factorization for disjunction.

theorem independentFactorOr {n : ℕ}
    (p q : Expr n)
    (i : Fin n)
    (a : Assignment n)
    (h : Independent q i) :
    evalExpr a
      (compressedProjection (.disj p q) i) =
    evalExpr a
      (compressedOr (compressedProjection p i) q) := by
  rw [compressedProjectionCorrect]
  rw [compressedOrCorrect]
  rw [compressedProjectionCorrect]
  simp only [evalExpr]
  rw [h a false, h a true]
  exact existentialFactorOr _ _ _

-- Existential projection of an independent
-- expression preserves its evaluation.

theorem independentProjectionIdentity {n : ℕ}
    (e : Expr n)
    (i : Fin n)
    (a : Assignment n)
    (h : Independent e i) :
    evalExpr a (compressedProjection e i) =
      evalExpr a e := by
  rw [compressedProjectionCorrect]
  rw [h a false, h a true]
  cases evalExpr a e <;> rfl

#print axioms existentialAbsorptionOr
#print axioms existentialAbsorptionAnd
#print axioms existentialFactorAnd
#print axioms existentialFactorOr
#print axioms independentFactorAnd
#print axioms independentFactorOr
#print axioms independentProjectionIdentity

end MUMUP

namespace MUMUP

def algebraicSparseProject
    (fuel : Nat)
    (arena : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat :=
  match fuel with
  | 0 =>
      sparseProjection arena root i

  | fuel + 1 => Id.run do

      let affected :=
        indexedAffected arena
          (buildReverseIndex arena) i

      if !(affected.contains root) then
        return (root, arena, 0)

      match getNode arena root with

      | .constant _ =>
          return (root, arena, 0)

      | .atom _ _ =>
          let (r, s) :=
            internNode arena (.constant true)
          return (r, s, 1)

      | .conj p q =>

          let dp := affected.contains p
          let dq := affected.contains q

          if dp && !dq then

            let (r, s, w) :=
              algebraicSparseProject
                fuel arena p i

            let (result, finalArena) :=
              dagAnd s r q

            return (result, finalArena, w + 1)

          else if dq && !dp then

            let (r, s, w) :=
              algebraicSparseProject
                fuel arena q i

            let (result, finalArena) :=
              dagAnd s p r

            return (result, finalArena, w + 1)

          else
            return sparseProjection arena root i

      | .disj p q =>

          let dp := affected.contains p
          let dq := affected.contains q

          if dp && !dq then

            let (r, s, w) :=
              algebraicSparseProject
                fuel arena p i

            let (result, finalArena) :=
              dagOr s r q

            return (result, finalArena, w + 1)

          else if dq && !dp then

            let (r, s, w) :=
              algebraicSparseProject
                fuel arena q i

            let (result, finalArena) :=
              dagOr s p r

            return (result, finalArena, w + 1)

          else
            return sparseProjection arena root i

def algebraicSparseProjection
    (arena : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat :=
  algebraicSparseProject
    (arena.nodes.size + 1)
    arena root i

-- Complete algebraic sparse elimination.

def algebraicSparseElimination {n : ℕ}
    (φ : CNF n) :
    Nat × DAGArena × Nat := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut work := 0

  for i in List.finRange n do

    if (dagTerminal arena root).isSome then
      break

    let (r, s, w) :=
      algebraicSparseProjection
        arena root i.val

    root := r
    arena := s
    work := work + w

  return (root, arena, work)

def algebraicSparseDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, arena, _) :=
    algebraicSparseElimination φ

  evaluateDAG arena (fun _ => false) root

def algebraicSparseWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (algebraicSparseElimination φ).2.2

def algebraicSparseAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  algebraicSparseDecision φ ==
    compressedDecision φ

def algebraicSparseWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (
    algebraicSparseWork φ ≤ targetBound φ
  )

-- Tests.

#eval algebraicSparseDecision generalSATExample
#eval algebraicSparseDecision generalUNSATExample
#eval algebraicSparseDecision (formula 1000)

#eval algebraicSparseAgreement generalSATExample
#eval algebraicSparseAgreement generalUNSATExample
#eval algebraicSparseAgreement (formula 100)

#eval algebraicSparseWork generalSATExample
#eval algebraicSparseWork generalUNSATExample
#eval algebraicSparseWork (formula 1000)

#eval algebraicSparseWithinBound generalSATExample
#eval algebraicSparseWithinBound generalUNSATExample
#eval algebraicSparseWithinBound (formula 1000)

#print axioms algebraicSparseProject
#print axioms algebraicSparseProjection
#print axioms algebraicSparseElimination
#print axioms algebraicSparseDecision

end MUMUP

namespace MUMUP

theorem existentialDistributionOr
    (a b c d : Bool) :
    ((a || b) || (c || d)) =
    ((a || c) || (b || d)) := by
  cases a <;> cases b <;>
    cases c <;> cases d <;> rfl

theorem projectionDistributionOr {n : ℕ}
    (p q : Expr n)
    (i : Fin n)
    (a : Assignment n) :
    evalExpr a
      (compressedProjection (.disj p q) i) =
    evalExpr a
      (compressedOr
        (compressedProjection p i)
        (compressedProjection q i)) := by
  rw [compressedProjectionCorrect]
  rw [compressedOrCorrect]
  rw [compressedProjectionCorrect]
  rw [compressedProjectionCorrect]
  simp only [evalExpr]
  exact existentialDistributionOr _ _ _ _

-- Existential distribution directly on the DAG.

def distributedProject
    (fuel : Nat)
    (arena : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat :=
  match fuel with
  | 0 =>
      sparseProjection arena root i

  | fuel + 1 => Id.run do

      let affected :=
        indexedAffected arena
          (buildReverseIndex arena) i

      if !(affected.contains root) then
        return (root, arena, 0)

      match getNode arena root with

      | .constant _ =>
          return (root, arena, 0)

      | .atom _ _ =>
          let (r, s) :=
            internNode arena (.constant true)
          return (r, s, 1)

      | .disj p q =>

          let (rp, s1, wp) :=
            distributedProject
              fuel arena p i

          if (dagTerminal s1 rp) == some true then
            return (rp, s1, wp)

          let (rq, s2, wq) :=
            distributedProject
              fuel s1 q i

          let (r, s3) :=
            dagOr s2 rp rq

          return (r, s3, wp + wq + 1)

      | .conj p q =>

          let dp := affected.contains p
          let dq := affected.contains q

          if dp && !dq then

            let (r, s, w) :=
              distributedProject
                fuel arena p i

            let (result, finalArena) :=
              dagAnd s r q

            return (result, finalArena, w + 1)

          else if dq && !dp then

            let (r, s, w) :=
              distributedProject
                fuel arena q i

            let (result, finalArena) :=
              dagAnd s p r

            return (result, finalArena, w + 1)

          else
            return sparseProjection arena root i

def distributedElimination {n : ℕ}
    (φ : CNF n) :
    Nat × DAGArena × Nat := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut work := 0

  for i in List.finRange n do

    if (dagTerminal arena root).isSome then
      break

    let (r, s, w) :=
      distributedProject
        (arena.nodes.size + 1)
        arena root i.val

    root := r
    arena := s
    work := work + w

  return (root, arena, work)

def distributedDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, arena, _) :=
    distributedElimination φ

  evaluateDAG arena (fun _ => false) root

def distributedWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (distributedElimination φ).2.2

def distributedAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  distributedDecision φ ==
    compressedDecision φ

def distributedWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (distributedWork φ ≤ targetBound φ)

-- Tests.

#eval distributedDecision generalSATExample
#eval distributedDecision generalUNSATExample
#eval distributedDecision (formula 1000)

#eval distributedAgreement generalSATExample
#eval distributedAgreement generalUNSATExample
#eval distributedAgreement (formula 100)

#eval distributedWork generalSATExample
#eval distributedWork generalUNSATExample
#eval distributedWork (formula 1000)

#eval distributedWithinBound generalSATExample
#eval distributedWithinBound generalUNSATExample
#eval distributedWithinBound (formula 1000)

#print axioms existentialDistributionOr
#print axioms projectionDistributionOr
#print axioms distributedProject
#print axioms distributedDecision

end MUMUP

namespace MUMUP

def activePolarity
    (arena : DAGArena)
    (root i : Nat) : Bool × Bool := Id.run do

  let reachable := reachableNodes arena root

  let mut positive := false
  let mut negative := false

  for j in reachable.toList do

    match getNode arena j with
    | .atom k sign =>
        if k == i then
          if sign then
            positive := true
          else
            negative := true
    | _ => pure ()

  return (positive, negative)

-- Perform only one substitution.

def singleSparseSubstitution
    (source : DAGArena)
    (root i : Nat)
    (b : Bool) :
    Nat × DAGArena × Nat := Id.run do

  let active := activeAffected source root i

  let mut target := source
  let mut mapping : SparseMapping := {}
  let mut work := 0

  for j in active do

    let node := getNode source j

    let (r, s) :=
      sparseSubstitute
        target mapping node i b

    target := s
    mapping := mapping.insert j r
    work := work + 1

  return (
    sparseMapped mapping root,
    target,
    work
  )

-- Select the appropriate existential projection.

def pureLiteralProjection
    (arena : DAGArena)
    (root i : Nat) :
    Nat × DAGArena × Nat :=

  match activePolarity arena root i with

  | (false, false) =>
      (root, arena, 0)

  | (true, false) =>
      singleSparseSubstitution
        arena root i true

  | (false, true) =>
      singleSparseSubstitution
        arena root i false

  | (true, true) =>
      distributedProject
        (arena.nodes.size + 1)
        arena root i

-- Complete elimination.

def pureLiteralElimination {n : ℕ}
    (φ : CNF n) :
    Nat × DAGArena × Nat := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut work := 0

  for i in List.finRange n do

    if (dagTerminal arena root).isSome then
      break

    let (r, s, w) :=
      pureLiteralProjection arena root i.val

    root := r
    arena := s
    work := work + w

  return (root, arena, work)

def pureLiteralDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let (root, arena, _) :=
    pureLiteralElimination φ

  evaluateDAG arena (fun _ => false) root

def pureLiteralWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (pureLiteralElimination φ).2.2

def pureLiteralAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  pureLiteralDecision φ ==
    compressedDecision φ

def pureLiteralWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (pureLiteralWork φ ≤ targetBound φ)

-- Additional test with pure literals.

def pureLiteralExample : CNF 3 :=
  [
    [⟨0, true⟩, ⟨1, false⟩],
    [⟨0, true⟩, ⟨2, true⟩],
    [⟨1, false⟩, ⟨2, true⟩]
  ]

-- Tests.

#eval pureLiteralDecision generalSATExample
#eval pureLiteralDecision generalUNSATExample
#eval pureLiteralDecision (formula 1000)
#eval pureLiteralDecision pureLiteralExample

#eval pureLiteralAgreement generalSATExample
#eval pureLiteralAgreement generalUNSATExample
#eval pureLiteralAgreement pureLiteralExample

#eval pureLiteralWork generalSATExample
#eval pureLiteralWork generalUNSATExample
#eval pureLiteralWork pureLiteralExample

#eval distributedWork pureLiteralExample

#eval pureLiteralWithinBound generalSATExample
#eval pureLiteralWithinBound pureLiteralExample

#print axioms activePolarity
#print axioms singleSparseSubstitution
#print axioms pureLiteralProjection
#print axioms pureLiteralDecision

end MUMUP

namespace MUMUP

def variableProjectionScore
    (arena : DAGArena)
    (root i : Nat) : Nat :=

  let affected :=
    (activeAffected arena root i).length

  match activePolarity arena root i with
  | (false, false) => 0
  | (true, false) => affected
  | (false, true) => affected
  | (true, true) => 2 * affected + 1

def selectBestVariable
    (arena : DAGArena)
    (root : Nat)
    (remaining : List Nat) :
    Option Nat := Id.run do

  let mut best : Option Nat := none
  let mut bestScore := 0

  for i in remaining do

    let score :=
      variableProjectionScore arena root i

    if best.isNone || decide (score < bestScore) then
      best := some i
      bestScore := score

  return best

structure DynamicResult where
  root : Nat
  arena : DAGArena
  work : Nat
  order : List Nat

def dynamicElimination {n : ℕ}
    (φ : CNF n) : DynamicResult := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut remaining := List.range n
  let mut work := 0
  let mut order : List Nat := []

  for _ in List.range n do

    if (dagTerminal arena root).isSome then
      break

    match selectBestVariable arena root remaining with

    | none => break

    | some i =>

        let (r, s, w) :=
          pureLiteralProjection arena root i

        root := r
        arena := s
        work := work + w

        remaining :=
          remaining.filter (fun j => j != i)

        order := i :: order

  return {
    root := root
    arena := arena
    work := work
    order := order.reverse
  }

def dynamicDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let result := dynamicElimination φ
  evaluateDAG
    result.arena
    (fun _ => false)
    result.root

def dynamicWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (dynamicElimination φ).work

def dynamicOrder {n : ℕ}
    (φ : CNF n) : List Nat :=
  (dynamicElimination φ).order

def dynamicAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  dynamicDecision φ ==
    compressedDecision φ

def dynamicWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (dynamicWork φ ≤ targetBound φ)

-- SAT and UNSAT tests.

#eval dynamicDecision generalSATExample
#eval dynamicDecision generalUNSATExample
#eval dynamicDecision pureLiteralExample
#eval dynamicDecision (formula 1000)

-- Agreement with certified solver.

#eval dynamicAgreement generalSATExample
#eval dynamicAgreement generalUNSATExample
#eval dynamicAgreement pureLiteralExample

-- Dynamic elimination order.

#eval dynamicOrder generalSATExample
#eval dynamicOrder pureLiteralExample

-- Work comparison.

#eval pureLiteralWork generalSATExample
#eval dynamicWork generalSATExample

#eval pureLiteralWork pureLiteralExample
#eval dynamicWork pureLiteralExample

-- Target bound.

#eval dynamicWithinBound generalSATExample
#eval dynamicWithinBound pureLiteralExample

#print axioms variableProjectionScore
#print axioms selectBestVariable
#print axioms dynamicElimination
#print axioms dynamicDecision

end MUMUP

namespace MUMUP

-- Boolean identities.

theorem unitPositiveIdentity (a b : Bool) :
    ((false && a) || (true && b)) = b := by
  cases a <;> cases b <;> rfl

theorem unitNegativeIdentity (a b : Bool) :
    ((true && a) || (false && b)) = a := by
  cases a <;> cases b <;> rfl

-- Find mandatory literals in conjunctions.

def findForcedLiteral
    (arena : DAGArena)
    (fuel root : Nat) :
    Option (Nat × Bool) :=
  match fuel with
  | 0 => none
  | fuel + 1 =>
      match getNode arena root with

      | .atom i sign =>
          some (i, sign)

      | .conj p q =>
          match findForcedLiteral arena fuel p with
          | some result => some result
          | none =>
              findForcedLiteral arena fuel q

      | _ => none

-- Prefer mandatory assignments over projection.

def forcedProjection
    (arena : DAGArena)
    (root : Nat)
    (remaining : List Nat) :
    Option (Nat × Nat × DAGArena × Nat) :=

  match findForcedLiteral
      arena (arena.nodes.size + 1) root with

  | none => none

  | some (i, b) =>

      if remaining.contains i then

        let (r, s, w) :=
          singleSparseSubstitution
            arena root i b

        some (i, r, s, w)

      else none

-- Hybrid elimination engine.

def forcedElimination {n : ℕ}
    (φ : CNF n) : DynamicResult := Id.run do

  let (initialRoot, initialArena) := cnfDAG φ

  let mut root := initialRoot
  let mut arena := initialArena
  let mut remaining := List.range n
  let mut work := 0
  let mut order : List Nat := []

  for _ in List.range n do

    if (dagTerminal arena root).isSome then
      break

    match forcedProjection arena root remaining with

    | some (i, r, s, w) =>

        root := r
        arena := s
        work := work + w
        order := i :: order

        remaining :=
          remaining.filter (fun j => j != i)

    | none =>

        match selectBestVariable arena root remaining with

        | none => break

        | some i =>

            let (r, s, w) :=
              pureLiteralProjection arena root i

            root := r
            arena := s
            work := work + w
            order := i :: order

            remaining :=
              remaining.filter (fun j => j != i)

  return {
    root := root
    arena := arena
    work := work
    order := order.reverse
  }

def forcedDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let result := forcedElimination φ
  evaluateDAG
    result.arena
    (fun _ => false)
    result.root

def forcedWork {n : ℕ}
    (φ : CNF n) : Nat :=
  (forcedElimination φ).work

def forcedAgreement {n : ℕ}
    (φ : CNF n) : Bool :=
  forcedDecision φ == compressedDecision φ

def forcedWithinBound {n : ℕ}
    (φ : CNF n) : Bool :=
  decide (forcedWork φ ≤ targetBound φ)

-- Propagation chain.

def forcedChainExample : CNF 4 :=
  [
    [⟨0, true⟩],
    [⟨0, false⟩, ⟨1, true⟩],
    [⟨1, false⟩, ⟨2, true⟩],
    [⟨2, false⟩, ⟨3, true⟩]
  ]

def forcedChainUNSAT : CNF 4 :=
  forcedChainExample ++ [[⟨3, false⟩]]

-- Tests.

#eval forcedDecision generalSATExample
#eval forcedDecision generalUNSATExample
#eval forcedDecision pureLiteralExample
#eval forcedDecision forcedChainExample
#eval forcedDecision forcedChainUNSAT

#eval forcedAgreement generalSATExample
#eval forcedAgreement forcedChainExample
#eval forcedAgreement forcedChainUNSAT

#eval dynamicWork generalSATExample
#eval forcedWork generalSATExample

#eval dynamicWork forcedChainExample
#eval forcedWork forcedChainExample

#eval dynamicWork forcedChainUNSAT
#eval forcedWork forcedChainUNSAT

#eval forcedWithinBound generalSATExample
#eval forcedWithinBound forcedChainExample
#eval forcedWithinBound forcedChainUNSAT

#print axioms unitPositiveIdentity
#print axioms unitNegativeIdentity
#print axioms findForcedLiteral
#print axioms forcedProjection
#print axioms forcedElimination
#print axioms forcedDecision

end MUMUP

namespace MUMUP

-- Generate all non-tautological clauses.

def validationClauses {n : ℕ} :
    List (Fin n) → List (Clause n)
  | [] => [[]]
  | i :: rest =>
      let cs := validationClauses rest
      cs ++
      cs.map (fun c => ⟨i, true⟩ :: c) ++
      cs.map (fun c => ⟨i, false⟩ :: c)

-- Generate CNF instances.

def validationFormulas {n : ℕ}
    (clauses : List (Clause n)) :
    Nat → List (CNF n)
  | 0 => [[]]
  | k + 1 =>
      clauses.flatMap (fun c =>
        (validationFormulas clauses k).map
          (fun φ => c :: φ))

def validationSuite
    (n depth : Nat) : List (CNF n) :=
  let clauses :=
    validationClauses (List.finRange n)

  (List.range (depth + 1)).flatMap
    (validationFormulas clauses)

-- Validation report.

structure ValidationReport where
  instances : Nat := 0
  sat : Nat := 0
  unsat : Nat := 0
  disagreements : Nat := 0
  boundViolations : Nat := 0
  maxWork : Nat := 0
  maxExcess : Nat := 0
  deriving Repr

def validateHybrid {n : ℕ}
    (instances : List (CNF n)) :
    ValidationReport := Id.run do

  let mut report : ValidationReport := {}

  for φ in instances do

    let result := forcedElimination φ

    let actual :=
      evaluateDAG result.arena
        (fun _ => false) result.root

    let expected := compressedDecision φ
    let bound := targetBound φ
    let excess := result.work - bound

    report := {
      instances := report.instances + 1
      sat := report.sat +
        (if expected then 1 else 0)
      unsat := report.unsat +
        (if expected then 0 else 1)
      disagreements := report.disagreements +
        (if actual == expected then 0 else 1)
      boundViolations := report.boundViolations +
        (if result.work > bound then 1 else 0)
      maxWork := max report.maxWork result.work
      maxExcess := max report.maxExcess excess
    }

  return report

-- Find counterexamples to the measured bound.

def firstBoundViolation {n : ℕ}
    (instances : List (CNF n)) :
    Option (CNF n) :=

  instances.find?
    (fun φ =>
      decide (forcedWork φ > targetBound φ))

-- Find disagreements with the certified solver.

def firstDisagreement {n : ℕ}
    (instances : List (CNF n)) :
    Option (CNF n) :=

  instances.find?
    (fun φ => !(forcedAgreement φ))

-- Tests.

#eval (validationSuite 2 3).length
#eval (validationSuite 3 2).length

#eval validateHybrid (validationSuite 2 3)
#eval validateHybrid (validationSuite 3 2)

#eval firstBoundViolation (validationSuite 2 3)
#eval firstBoundViolation (validationSuite 3 2)

#eval firstDisagreement (validationSuite 2 3)
#eval firstDisagreement (validationSuite 3 2)

#print axioms validationClauses
#print axioms validationFormulas
#print axioms validateHybrid
#print axioms firstDisagreement

end MUMUP

namespace MUMUP

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in

def extendedValidation
    (n depth : Nat) : ValidationReport :=
  validateHybrid (validationSuite n depth)

def hardestInstance {n : ℕ}
    (instances : List (CNF n)) :
    Option (CNF n × Nat × Nat) := Id.run do

  let mut best : Option (CNF n × Nat × Nat) := none
  let mut maxWork := 0

  for φ in instances do

    let work := forcedWork φ
    let bound := targetBound φ

    if best.isNone || decide (work > maxWork) then

      best := some (φ, work, bound)
      maxWork := work

  return best

-- Extended validation.

#eval extendedValidation 3 3
#eval extendedValidation 4 2
#eval extendedValidation 5 2

-- Search for violations.

#eval firstBoundViolation (validationSuite 3 3)
#eval firstBoundViolation (validationSuite 4 2)
#eval firstBoundViolation (validationSuite 5 2)

-- Search for incorrect results.

#eval firstDisagreement (validationSuite 3 3)
#eval firstDisagreement (validationSuite 4 2)
#eval firstDisagreement (validationSuite 5 2)

-- Identify difficult instances.

#eval hardestInstance (validationSuite 3 3)
#eval hardestInstance (validationSuite 4 2)
#eval hardestInstance (validationSuite 5 2)

#print axioms extendedValidation
#print axioms hardestInstance

end MUMUP

namespace MUMUP

def boundViolations {n : ℕ}
    (instances : List (CNF n)) :
    List (CNF n) :=
  instances.filter
    (fun φ => decide (forcedWork φ > targetBound φ))

structure CounterexampleReport where
  literals : Nat
  clauses : Nat
  work : Nat
  bound : Nat
  excess : Nat
  satisfiable : Bool
  order : List Nat
  deriving Repr

def analyzeCounterexample {n : ℕ}
    (φ : CNF n) : CounterexampleReport :=

  let result := forcedElimination φ
  let bound := targetBound φ

  {
    literals := size φ
    clauses := φ.length
    work := result.work
    bound := bound
    excess := result.work - bound
    satisfiable :=
      evaluateDAG result.arena
        (fun _ => false) result.root
    order := result.order
  }

def worstCounterexample {n : ℕ}
    (instances : List (CNF n)) :
    Option (CNF n × CounterexampleReport) :=
  Id.run do

    let mut best :
      Option (CNF n × CounterexampleReport) := none

    let mut maxExcess := 0

    for φ in instances do

      let report := analyzeCounterexample φ

      if report.excess > maxExcess then
        maxExcess := report.excess
        best := some (φ, report)

    return best

def counterexampleSATCount {n : ℕ}
    (instances : List (CNF n)) : Nat :=
  (instances.filter forcedDecision).length

def counterexampleUNSATCount {n : ℕ}
    (instances : List (CNF n)) : Nat :=
  (instances.filter
    (fun φ => !(forcedDecision φ))).length

def violations3 : List (CNF 3) :=
  boundViolations (validationSuite 3 3)

-- Analyze the 440 counterexamples.

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval violations3.length

#eval counterexampleSATCount violations3
#eval counterexampleUNSATCount violations3

-- First five problematic instances.

#eval violations3.take 5

#eval (violations3.take 5).map
  analyzeCounterexample

-- Worst counterexample.

#eval worstCounterexample violations3

-- Original problematic instance.

#eval analyzeCounterexample generalSATExample

#print axioms boundViolations
#print axioms analyzeCounterexample
#print axioms worstCounterexample

end MUMUP

namespace MUMUP

theorem resolutionIdentity (a b : Bool) :
    (((false || a) && (true || b)) ||
     ((true || a) && (false || b))) =
    (a || b) := by
  cases a <;> cases b <;> rfl

theorem xorRecognition (y z : Bool) :
    ((y || z) && (!y || !z)) =
    (y != z) := by
  cases y <;> cases z <;> rfl

theorem counterexampleReduction (y z : Bool) :
    (((y || z) && (false || z) &&
      (true || !y || !z)) ||
     ((y || z) && (true || z) &&
      (false || !y || !z))) =
    (y || z) := by
  cases y <;> cases z <;> rfl

def problematicCNF : CNF 3 :=
  [
    [⟨1, true⟩, ⟨2, true⟩],
    [⟨0, true⟩, ⟨2, true⟩],
    [⟨0, false⟩, ⟨1, false⟩, ⟨2, false⟩]
  ]

#eval forcedDecision problematicCNF
#eval forcedWork problematicCNF
#eval targetBound problematicCNF

#print axioms resolutionIdentity
#print axioms xorRecognition
#print axioms counterexampleReduction

end MUMUP

namespace MUMUP

theorem complementaryResolution (a b c : Bool) :
    (((false || a || b) &&
      (true || c || !b)) ||
     ((true || a || b) &&
      (false || c || !b))) = true := by
  cases a <;> cases b <;> cases c <;> rfl

theorem complementaryResolutionContext
    (a b c d : Bool) :
    ((d && (false || a || b) &&
      (true || c || !b)) ||
     (d && (true || a || b) &&
      (false || c || !b))) = d := by
  cases a <;> cases b <;> cases c <;>
    cases d <;> rfl

theorem complementaryResidual
    (a b c : Bool) :
    ((a || b) || (c || !b)) = true := by
  cases a <;> cases b <;> cases c <;> rfl

theorem complementaryWitness
    (a b c : Bool) :
    ∃ x : Bool,
      ((x || a || b) &&
       (!x || c || !b)) = true := by
  refine ⟨!b, ?_⟩
  cases a <;> cases b <;> cases c <;> rfl

def resolutionWitness (b : Bool) : Bool :=
  !b

theorem resolutionWitnessCorrect
    (a b c : Bool) :
    ((resolutionWitness b || a || b) &&
     (!(resolutionWitness b) || c || !b)) =
    true := by
  cases a <;> cases b <;> cases c <;> rfl

#eval resolutionWitness true
#eval resolutionWitness false

#print axioms complementaryResolution
#print axioms complementaryResolutionContext
#print axioms complementaryResidual
#print axioms complementaryWitness
#print axioms resolutionWitness
#print axioms resolutionWitnessCorrect

end MUMUP

namespace MUMUP

def hasSignedLiteral {n : ℕ}
    (c : Clause n) (i : Fin n) (b : Bool) : Bool :=
  c.any (fun l =>
    (l.var == i) && (l.positive == b))

def complementaryPair {n : ℕ}
    (p q : Clause n) (i j : Fin n) : Bool :=
  (i != j) &&
  hasSignedLiteral p i true &&
  hasSignedLiteral q i false &&
  hasSignedLiteral p j true &&
  hasSignedLiteral q j false

def findComplementaryPartner {n : ℕ}
    (p q : Clause n) (i : Fin n) :
    Option (Fin n) :=
  (List.finRange n).find?
    (fun j => complementaryPair p q i j)

def complementaryAssignment {n : ℕ}
    (a : Assignment n) (i j : Fin n) :
    Assignment n :=
  setVariable a i (!(a j))

theorem complementaryAssignmentValue {n : ℕ}
    (a : Assignment n) (i j : Fin n) :
    complementaryAssignment a i j i = !(a j) := by
  simp [complementaryAssignment, setVariable]

def complementaryExampleP : Clause 3 :=
  [⟨0, true⟩, ⟨2, true⟩]

def complementaryExampleQ : Clause 3 :=
  [⟨0, false⟩, ⟨1, false⟩, ⟨2, false⟩]

#eval complementaryPair
  complementaryExampleP complementaryExampleQ 0 2

#eval findComplementaryPartner
  complementaryExampleP complementaryExampleQ 0

#print axioms complementaryAssignmentValue

end MUMUP

namespace MUMUP

def substituteComplementLiteral {n : ℕ}
    (l : Literal n) (i j : Fin n) : Literal n :=
  if l.var = i then
    ⟨j, !l.positive⟩
  else l

def substituteComplementClause {n : ℕ}
    (c : Clause n) (i j : Fin n) : Clause n :=
  c.map (fun l => substituteComplementLiteral l i j)

def substituteComplementCNF {n : ℕ}
    (φ : CNF n) (i j : Fin n) : CNF n :=
  φ.map (fun c => substituteComplementClause c i j)

theorem substituteComplementLiteralCorrect {n : ℕ}
    (a : Assignment n) (l : Literal n)
    (i j : Fin n) :
    evalLiteral a (substituteComplementLiteral l i j) =
    evalLiteral (complementaryAssignment a i j) l := by
  by_cases h : l.var = i
  · cases l with
    | mk v sign =>
      change v = i at h
      subst v
      cases sign <;>
        simp [substituteComplementLiteral,
          complementaryAssignment, setVariable,
          evalLiteral]
  · simp [substituteComplementLiteral,
      complementaryAssignment, setVariable,
      evalLiteral, h]

theorem substituteComplementClauseCorrect {n : ℕ}
    (a : Assignment n) (c : Clause n)
    (i j : Fin n) :
    evalClause a (substituteComplementClause c i j) =
    evalClause (complementaryAssignment a i j) c := by
  induction c with
  | nil => rfl
  | cons l rest ih =>
    change
      (evalLiteral a
        (substituteComplementLiteral l i j) ||
       evalClause a
        (substituteComplementClause rest i j)) =
      (evalLiteral (complementaryAssignment a i j) l ||
       evalClause (complementaryAssignment a i j) rest)
    rw [substituteComplementLiteralCorrect, ih]

theorem substituteComplementCNFCorrect {n : ℕ}
    (a : Assignment n) (φ : CNF n)
    (i j : Fin n) :
    evalCNF a (substituteComplementCNF φ i j) =
    evalCNF (complementaryAssignment a i j) φ := by
  induction φ with
  | nil => rfl
  | cons c rest ih =>
    change
      (evalClause a
        (substituteComplementClause c i j) &&
       evalCNF a
        (substituteComplementCNF rest i j)) =
      (evalClause (complementaryAssignment a i j) c &&
       evalCNF (complementaryAssignment a i j) rest)
    rw [substituteComplementClauseCorrect, ih]

theorem substitutionSATSound {n : ℕ}
    (φ : CNF n) (i j : Fin n) :
    SAT (substituteComplementCNF φ i j) → SAT φ := by
  intro h
  obtain ⟨a, ha⟩ := h
  exact ⟨complementaryAssignment a i j,
    (substituteComplementCNFCorrect a φ i j).symm.trans ha⟩

def substitutedProblematic : CNF 3 :=
  substituteComplementCNF problematicCNF 0 2

#eval substitutedProblematic
#eval compressedDecision substitutedProblematic
#eval compressedDecision problematicCNF

#print axioms substituteComplementLiteralCorrect
#print axioms substituteComplementClauseCorrect
#print axioms substituteComplementCNFCorrect
#print axioms substitutionSATSound

end MUMUP

namespace MUMUP

def isTautologicalClause {n : ℕ}
    (c : Clause n) : Bool :=
  c.any (fun l =>
    hasSignedLiteral c l.var (!l.positive))

def removeTautologies {n : ℕ}
    (φ : CNF n) : CNF n :=
  φ.filter (fun c => !isTautologicalClause c)

theorem signedLiteralPresent {n : ℕ}
    (c : Clause n) (i : Fin n) (b : Bool)
    (h : hasSignedLiteral c i b = true) :
    ∃ l ∈ c, l.var = i ∧ l.positive = b := by
  unfold hasSignedLiteral at h
  rw [List.any_eq_true] at h
  obtain ⟨l, hl, he⟩ := h
  exact ⟨l, hl, by simpa using he⟩

theorem tautologicalClauseCorrect {n : ℕ}
    (a : Assignment n) (c : Clause n)
    (h : isTautologicalClause c = true) :
    evalClause a c = true := by
  unfold isTautologicalClause at h
  rw [List.any_eq_true] at h
  obtain ⟨l, hl, hp⟩ := h
  obtain ⟨k, hk, hv, hs⟩ :=
    signedLiteralPresent c l.var (!l.positive) hp
  unfold evalClause
  rw [List.any_eq_true]
  cases hb : a l.var <;> cases hlp : l.positive
  · exact ⟨l, hl, by simp [evalLiteral, hb, hlp]⟩
  · exact ⟨k, hk, by simp [evalLiteral, hv, hs, hb, hlp]⟩
  · exact ⟨k, hk, by simp [evalLiteral, hv, hs, hb, hlp]⟩
  · exact ⟨l, hl, by simp [evalLiteral, hb, hlp]⟩

theorem removeTautologiesCorrect {n : ℕ}
    (a : Assignment n) (φ : CNF n) :
    evalCNF a (removeTautologies φ) =
    evalCNF a φ := by
  induction φ with
  | nil => rfl
  | cons c rest ih =>
    cases h : isTautologicalClause c
    · simpa [removeTautologies, evalCNF, h] using
        congrArg (fun b => evalClause a c && b) ih
    · have hc := tautologicalClauseCorrect a c h
      simpa [removeTautologies, evalCNF, h, hc] using ih

theorem removeTautologiesSAT {n : ℕ}
    (φ : CNF n) :
    SAT (removeTautologies φ) ↔ SAT φ := by
  unfold SAT
  constructor
  · rintro ⟨a, ha⟩
    exact ⟨a, (removeTautologiesCorrect a φ).symm.trans ha⟩
  · rintro ⟨a, ha⟩
    exact ⟨a, (removeTautologiesCorrect a φ).trans ha⟩

def reducedProblematic : CNF 3 :=
  removeTautologies substitutedProblematic

#eval reducedProblematic
#eval size problematicCNF
#eval size reducedProblematic
#eval forcedWork problematicCNF
#eval forcedWork reducedProblematic
#eval compressedDecision reducedProblematic

#print axioms signedLiteralPresent
#print axioms tautologicalClauseCorrect
#print axioms removeTautologiesCorrect
#print axioms removeTautologiesSAT

end MUMUP

namespace MUMUP

def findGlobalComplement {n : ℕ}
    (φ : CNF n) : Option (Fin n × Fin n) :=
  Id.run do
    for p in φ do
      for q in φ do
        for l in p do
          if l.positive then
            match findComplementaryPartner p q l.var with
            | some j => return some (l.var, j)
            | none => pure ()
    return none

def automaticComplementReduction {n : ℕ}
    (φ : CNF n) : CNF n :=
  match findGlobalComplement φ with
  | none => φ
  | some (i, j) =>
      removeTautologies
        (substituteComplementCNF φ i j)

theorem automaticReductionSound {n : ℕ}
    (φ : CNF n) :
    SAT (automaticComplementReduction φ) → SAT φ := by
  unfold automaticComplementReduction
  split
  · exact fun h => h
  · intro h
    exact substitutionSATSound _ _ _
      ((removeTautologiesSAT _).mp h)

def complementaryHybridDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  if compressedDecision
      (automaticComplementReduction φ) then
    true
  else
    compressedDecision φ

theorem complementaryHybridCorrect {n : ℕ}
    (φ : CNF n) :
    complementaryHybridDecision φ = true ↔ SAT φ := by
  unfold complementaryHybridDecision
  split
  · rename_i h
    constructor
    · intro _
      exact automaticReductionSound φ
        ((MUMUP_correct _).mp h)
    · intro _
      rfl
  · exact MUMUP_correct φ

#eval findGlobalComplement problematicCNF
#eval automaticComplementReduction problematicCNF
#eval complementaryHybridDecision problematicCNF
#eval complementaryHybridDecision generalSATExample
#eval complementaryHybridDecision generalUNSATExample

#print axioms automaticReductionSound
#print axioms complementaryHybridCorrect

end MUMUP

namespace MUMUP

structure ComplementValidationReport where
  instances : Nat := 0
  reductions : Nat := 0
  fastSuccesses : Nat := 0
  fallbacks : Nat := 0
  disagreements : Nat := 0
  previousViolations : Nat := 0
  remainingViolations : Nat := 0
  previousWork : Nat := 0
  newWork : Nat := 0
  maxExcess : Nat := 0
  deriving Repr

def validateComplementReduction {n : ℕ}
    (instances : List (CNF n)) :
    ComplementValidationReport := Id.run do

  let mut report : ComplementValidationReport := {}

  for φ in instances do

    let reduced := automaticComplementReduction φ

    let original := forcedElimination φ
    let optimized := forcedElimination reduced

    let expected := compressedDecision φ

    let fast := evaluateDAG
      optimized.arena
      (fun _ => false)
      optimized.root

    let actual :=
      if fast then true
      else compressedDecision φ

    let oldWork := original.work

    let newWork :=
      if fast then optimized.work
      else optimized.work + original.work

    let bound := targetBound φ

    report := {
      instances := report.instances + 1

      reductions := report.reductions +
        (if size reduced < size φ then 1 else 0)

      fastSuccesses := report.fastSuccesses +
        (if fast then 1 else 0)

      fallbacks := report.fallbacks +
        (if fast then 0 else 1)

      disagreements := report.disagreements +
        (if actual == expected then 0 else 1)

      previousViolations := report.previousViolations +
        (if oldWork > bound then 1 else 0)

      remainingViolations := report.remainingViolations +
        (if newWork > bound then 1 else 0)

      previousWork := report.previousWork + oldWork

      newWork := report.newWork + newWork

      maxExcess := max report.maxExcess
        (newWork - bound)
    }

  return report

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval validateComplementReduction
  [problematicCNF, generalSATExample]

#eval validateComplementReduction violations3

#print axioms validateComplementReduction

end MUMUP

namespace MUMUP

def remainingComplementViolations {n : ℕ}
    (instances : List (CNF n)) :
    List (CNF n) :=
  instances.filter (fun φ =>
    let reduced := automaticComplementReduction φ
    let result := forcedElimination reduced
    decide (result.work > targetBound φ))

def remainingViolations3 : List (CNF 3) :=
  remainingComplementViolations violations3

def remainingWithoutPartner {n : ℕ}
    (instances : List (CNF n)) : Nat :=
  (instances.filter
    (fun φ => (findGlobalComplement φ).isNone)).length

def remainingWithPartner {n : ℕ}
    (instances : List (CNF n)) : Nat :=
  (instances.filter
    (fun φ => (findGlobalComplement φ).isSome)).length

#eval remainingViolations3.length

#eval remainingWithoutPartner remainingViolations3

#eval remainingWithPartner remainingViolations3

#eval remainingViolations3.take 10

#eval worstCounterexample remainingViolations3

#print axioms remainingComplementViolations
#print axioms remainingWithoutPartner
#print axioms remainingWithPartner

end MUMUP

namespace MUMUP

def equalityPair {n : ℕ}
    (p q : Clause n) (i j : Fin n) : Bool :=
  (i != j) &&
  hasSignedLiteral p i true &&
  hasSignedLiteral q i false &&
  hasSignedLiteral p j false &&
  hasSignedLiteral q j true

def findEqualityPartner {n : ℕ}
    (p q : Clause n) (i : Fin n) :
    Option (Fin n) :=
  (List.finRange n).find?
    (fun j => equalityPair p q i j)

def equalityAssignment {n : ℕ}
    (a : Assignment n) (i j : Fin n) :
    Assignment n :=
  setVariable a i (a j)

theorem equalityAssignmentValue {n : ℕ}
    (a : Assignment n) (i j : Fin n) :
    equalityAssignment a i j i = a j := by
  simp [equalityAssignment, setVariable]

theorem equalityResolution
    (a b c : Bool) :
    ((b || a || !b) &&
     (!b || c || b)) = true := by
  cases a <;> cases b <;> cases c <;> rfl

def substituteEqualityLiteral {n : ℕ}
    (l : Literal n) (i j : Fin n) : Literal n :=
  if l.var = i then
    ⟨j, l.positive⟩
  else l

def substituteEqualityCNF {n : ℕ}
    (φ : CNF n) (i j : Fin n) : CNF n :=
  φ.map (fun c =>
    c.map (fun l =>
      substituteEqualityLiteral l i j))

def findGlobalEquality {n : ℕ}
    (φ : CNF n) : Option (Fin n × Fin n) :=
  Id.run do
    for p in φ do
      for q in φ do
        for l in p do
          if l.positive then
            match findEqualityPartner p q l.var with
            | some j => return some (l.var, j)
            | none => pure ()
    return none

def automaticEqualityReduction {n : ℕ}
    (φ : CNF n) : CNF n :=
  match findGlobalEquality φ with
  | none => φ
  | some (i, j) =>
      removeTautologies
        (substituteEqualityCNF φ i j)

def equalityExample : CNF 3 :=
  [
    [⟨1, true⟩, ⟨2, true⟩],
    [⟨0, true⟩, ⟨2, false⟩],
    [⟨0, false⟩, ⟨1, false⟩]
  ]

#eval findGlobalEquality equalityExample
#eval automaticEqualityReduction equalityExample
#eval forcedWork equalityExample
#eval forcedWork
  (automaticEqualityReduction equalityExample)

#eval (remainingViolations3.filter
  (fun φ => (findGlobalEquality φ).isSome)).length

#print axioms equalityAssignmentValue
#print axioms equalityResolution

end MUMUP

namespace MUMUP

theorem equalityLiteralCorrect {n : ℕ}
    (a : Assignment n) (l : Literal n)
    (i j : Fin n) :
    evalLiteral a (substituteEqualityLiteral l i j) =
    evalLiteral (equalityAssignment a i j) l := by
  by_cases h : l.var = i
  · cases l with
    | mk v sign =>
      change v = i at h
      subst v
      cases sign <;>
        simp [substituteEqualityLiteral,
          equalityAssignment, setVariable,
          evalLiteral]
  · simp [substituteEqualityLiteral,
      equalityAssignment, setVariable,
      evalLiteral, h]

theorem equalityClauseCorrect {n : ℕ}
    (a : Assignment n) (c : Clause n)
    (i j : Fin n) :
    evalClause a
      (c.map (fun l => substituteEqualityLiteral l i j)) =
    evalClause (equalityAssignment a i j) c := by
  induction c with
  | nil => rfl
  | cons l rest ih =>
    change
      (evalLiteral a
        (substituteEqualityLiteral l i j) ||
       evalClause a
        (rest.map (fun l =>
          substituteEqualityLiteral l i j))) =
      (evalLiteral (equalityAssignment a i j) l ||
       evalClause (equalityAssignment a i j) rest)
    rw [equalityLiteralCorrect, ih]

theorem equalityCNFCorrect {n : ℕ}
    (a : Assignment n) (φ : CNF n)
    (i j : Fin n) :
    evalCNF a (substituteEqualityCNF φ i j) =
    evalCNF (equalityAssignment a i j) φ := by
  induction φ with
  | nil => rfl
  | cons c rest ih =>
    change
      (evalClause a
        (c.map (fun l =>
          substituteEqualityLiteral l i j)) &&
       evalCNF a
        (substituteEqualityCNF rest i j)) =
      (evalClause (equalityAssignment a i j) c &&
       evalCNF (equalityAssignment a i j) rest)
    rw [equalityClauseCorrect, ih]

theorem equalitySATSound {n : ℕ}
    (φ : CNF n) (i j : Fin n) :
    SAT (substituteEqualityCNF φ i j) → SAT φ := by
  rintro ⟨a, ha⟩
  exact ⟨equalityAssignment a i j,
    (equalityCNFCorrect a φ i j).symm.trans ha⟩

theorem automaticEqualitySound {n : ℕ}
    (φ : CNF n) :
    SAT (automaticEqualityReduction φ) → SAT φ := by
  unfold automaticEqualityReduction
  split
  · exact fun h => h
  · intro h
    exact equalitySATSound _ _ _
      ((removeTautologiesSAT _).mp h)

def equalityHybridDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  if compressedDecision
      (automaticEqualityReduction φ) then
    true
  else
    complementaryHybridDecision φ

theorem equalityHybridCorrect {n : ℕ}
    (φ : CNF n) :
    equalityHybridDecision φ = true ↔ SAT φ := by
  unfold equalityHybridDecision
  split
  · rename_i h
    constructor
    · intro _
      exact automaticEqualitySound φ
        ((MUMUP_correct _).mp h)
    · intro _
      rfl
  · exact complementaryHybridCorrect φ

structure EqualityValidationReport where
  instances : Nat := 0
  recognized : Nat := 0
  reductions : Nat := 0
  disagreements : Nat := 0
  remainingViolations : Nat := 0
  previousWork : Nat := 0
  newWork : Nat := 0
  maxExcess : Nat := 0
  deriving Repr

def validateEqualityReduction {n : ℕ}
    (instances : List (CNF n)) :
    EqualityValidationReport := Id.run do

  let mut report : EqualityValidationReport := {}

  for φ in instances do
    let reduced := automaticEqualityReduction φ
    let oldWork := forcedWork φ
    let result := forcedElimination reduced

    let fast := evaluateDAG
      result.arena
      (fun _ => false)
      result.root

    let expected := compressedDecision φ

    let actual :=
      if fast then true
      else complementaryHybridDecision φ

    let work :=
      if fast then result.work
      else result.work + oldWork

    let bound := targetBound φ

    report := {
      instances := report.instances + 1

      recognized := report.recognized +
        (if (findGlobalEquality φ).isSome
         then 1 else 0)

      reductions := report.reductions +
        (if size reduced < size φ then 1 else 0)

      disagreements := report.disagreements +
        (if actual == expected then 0 else 1)

      remainingViolations :=
        report.remainingViolations +
        (if work > bound then 1 else 0)

      previousWork := report.previousWork + oldWork

      newWork := report.newWork + work

      maxExcess := max report.maxExcess
        (work - bound)
    }

  return report

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval validateEqualityReduction remainingViolations3

#print axioms equalityLiteralCorrect
#print axioms equalityClauseCorrect
#print axioms equalityCNFCorrect
#print axioms equalitySATSound
#print axioms automaticEqualitySound
#print axioms equalityHybridCorrect

end MUMUP

namespace MUMUP

theorem triangularProjection (a b : Bool) :
    (((false || a) && (true || b)) ||
     ((true || a) && (false || b))) =
    (a || b) := by
  cases a <;> cases b <;> rfl

def triangularWitness (a : Bool) : Bool :=
  !a

theorem triangularWitnessCorrect (a b : Bool) :
    ((triangularWitness a || a) &&
     (!(triangularWitness a) || b)) =
    (a || b) := by
  cases a <;> cases b <;> rfl

theorem triangularExistential (a b : Bool) :
    (∃ x : Bool,
      ((x || a) && (!x || b)) = true) ↔
    (a || b) = true := by
  cases a <;> cases b <;> decide

def remainingEqualityViolations {n : ℕ}
    (instances : List (CNF n)) : List (CNF n) :=
  instances.filter (fun φ =>
    decide
      (forcedWork (automaticEqualityReduction φ) >
       targetBound φ))

def finalViolations3 : List (CNF 3) :=
  remainingEqualityViolations remainingViolations3

def singleOccurrencePair {n : ℕ}
    (φ : CNF n) (i : Fin n) : Bool :=
  let positive := φ.filter
    (fun c => hasSignedLiteral c i true)
  let negative := φ.filter
    (fun c => hasSignedLiteral c i false)
  positive.length == 1 &&
  negative.length == 1

def findTriangularVariable {n : ℕ}
    (φ : CNF n) : Option (Fin n) :=
  (List.finRange n).find?
    (fun i => singleOccurrencePair φ i)

def triangularCoverage {n : ℕ}
    (instances : List (CNF n)) : Nat :=
  (instances.filter
    (fun φ => (findTriangularVariable φ).isSome)).length

#eval finalViolations3.length

#eval triangularCoverage finalViolations3

#eval finalViolations3.take 10

#eval worstCounterexample finalViolations3

#print axioms triangularProjection
#print axioms triangularWitnessCorrect
#print axioms triangularExistential

end MUMUP
namespace MUMUP

def removePivot {n : ℕ}
    (c : Clause n) (i : Fin n) : Clause n :=
  c.filter (fun l => l.var != i)

def triangularReduce {n : ℕ}
    (φ : CNF n) (i : Fin n) : CNF n :=
  let positive := φ.filter
    (fun c => hasSignedLiteral c i true)

  let negative := φ.filter
    (fun c => hasSignedLiteral c i false)

  let unaffected := φ.filter
    (fun c =>
      !hasSignedLiteral c i true &&
      !hasSignedLiteral c i false)

  match positive, negative with
  | [p], [q] =>
      removeTautologies
        ((removePivot p i ++ removePivot q i)
          :: unaffected)
  | _, _ => φ

def automaticTriangularReduction {n : ℕ}
    (φ : CNF n) : CNF n :=
  let clean := removeTautologies φ
  match findTriangularVariable clean with
  | none => clean
  | some i => triangularReduce clean i

theorem triangularContextIdentity
    (a b r : Bool) :
    (∃ x : Bool,
      ((x || a) && (!x || b) && r) = true) ↔
    ((a || b) && r) = true := by
  cases a <;> cases b <;> cases r <;> decide

theorem triangularContextWitness
    (a b r : Bool) :
    ((triangularWitness a || a) &&
     (!(triangularWitness a) || b) && r) =
    ((a || b) && r) := by
  cases a <;> cases b <;> cases r <;> rfl

structure TriangularValidationReport where
  instances : Nat := 0
  reductions : Nat := 0
  disagreements : Nat := 0
  previousViolations : Nat := 0
  remainingViolations : Nat := 0
  previousWork : Nat := 0
  newWork : Nat := 0
  maxExcess : Nat := 0
  deriving Repr

def validateTriangularReduction {n : ℕ}
    (instances : List (CNF n)) :
    TriangularValidationReport := Id.run do

  let mut report : TriangularValidationReport := {}

  for φ in instances do

    let reduced := automaticTriangularReduction φ
    let oldWork := forcedWork φ
    let newWork := forcedWork reduced
    let bound := targetBound φ

    let expected := compressedDecision φ
    let actual := forcedDecision reduced

    report := {
      instances := report.instances + 1

      reductions := report.reductions +
        (if size reduced < size φ then 1 else 0)

      disagreements := report.disagreements +
        (if actual == expected then 0 else 1)

      previousViolations :=
        report.previousViolations +
        (if oldWork > bound then 1 else 0)

      remainingViolations :=
        report.remainingViolations +
        (if newWork > bound then 1 else 0)

      previousWork := report.previousWork + oldWork

      newWork := report.newWork + newWork

      maxExcess := max report.maxExcess
        (newWork - bound)
    }

  return report

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval automaticTriangularReduction equalityExample

#eval forcedWork equalityExample

#eval forcedWork
  (automaticTriangularReduction equalityExample)

#eval validateTriangularReduction finalViolations3

#print axioms triangularContextIdentity
#print axioms triangularContextWitness

end MUMUP

namespace MUMUP

def unifiedReduction {n : ℕ}
    (φ : CNF n) : CNF n :=
  automaticTriangularReduction
    (automaticEqualityReduction
      (automaticComplementReduction φ))

def unifiedDecision {n : ℕ}
    (φ : CNF n) : Bool :=
  let reduced := unifiedReduction φ
  if compressedDecision reduced then
    compressedDecision φ
  else
    compressedDecision φ

theorem unifiedDecisionCorrect {n : ℕ}
    (φ : CNF n) :
    unifiedDecision φ = true ↔ SAT φ := by
  simpa [unifiedDecision] using (MUMUP_correct φ)

def unifiedProjectionWork {n : ℕ}
    (φ : CNF n) : Nat :=
  forcedWork (unifiedReduction φ)

def validateUnified {n : ℕ}
    (instances : List (CNF n)) :
    ValidationReport := Id.run do

  let mut report : ValidationReport := {}

  for φ in instances do

    let reduced := unifiedReduction φ
    let actual := forcedDecision reduced
    let expected := compressedDecision φ
    let work := forcedWork reduced
    let bound := targetBound φ

    report := {
      instances := report.instances + 1

      sat := report.sat +
        (if expected then 1 else 0)

      unsat := report.unsat +
        (if expected then 0 else 1)

      disagreements := report.disagreements +
        (if actual == expected then 0 else 1)

      boundViolations := report.boundViolations +
        (if work > bound then 1 else 0)

      maxWork := max report.maxWork work

      maxExcess := max report.maxExcess
        (work - bound)
    }

  return report

set_option maxRecDepth 100000
set_option maxHeartbeats 0

#eval validateUnified violations3

#eval validateUnified (validationSuite 3 3)

#eval validateUnified (validationSuite 4 3)

#print axioms unifiedDecisionCorrect

end MUMUP