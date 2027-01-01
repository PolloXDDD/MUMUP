import Certificate.Reference
/- Append after the final `end MUMUP` in MUMUP ALPHA O.lean.
   This models the decoded C++ ordered expression arena. It is not a
   formalization of the C++ abstract machine, allocator, or compiler. -/
namespace MUMUP
namespace CppEquivalence

-- A hash-consed arena must decode each ID uniquely, and must not assign
-- two different IDs to the same ordered expression.
def CanonicalArena {n : Nat} (decode : Nat → Option (Expr n)) : Prop :=
  ∀ i j e, decode i = some e → decode j = some e → i = j

theorem structuralEquality {n : Nat} (p q : Expr n) :
    exprEqual p q = true ↔ p = q := by
  induction p generalizing q with
  | constant b => cases q <;> simp [exprEqual]
  | atom l =>
      cases q with
      | atom k => cases l; cases k; simp [exprEqual]
      | constant b => simp [exprEqual]
      | conj p q => simp [exprEqual]
      | disj p q => simp [exprEqual]
  | conj p r ihp ihr =>
      cases q <;> simp [exprEqual, ihp, ihr]
  | disj p r ihp ihr =>
      cases q <;> simp [exprEqual, ihp, ihr]

-- The C++ test p == q is exactly Lean structural equality on decoded nodes,
-- provided the arena invariant holds and both IDs are valid.
theorem idEquality {n : Nat} (decode : Nat → Option (Expr n))
    (hc : CanonicalArena decode) (i j : Nat) (p q : Expr n)
    (hp : decode i = some p) (hq : decode j = some q) :
    i = j ↔ exprEqual p q = true := by
  rw [structuralEquality]
  constructor
  · intro h
    subst j
    exact Option.some.inj (hp.symm.trans hq)
  · intro h
    subst q
    exact hc i j p hp hq

-- Decoded definitions of Expr::smart (C++ tags 2 and 3).
def cppAnd {n : Nat} (p q : Expr n) : Expr n :=
  match p, q with
  | .constant false, _ => .constant false
  | _, .constant false => .constant false
  | .constant true, x => x
  | x, .constant true => x
  | x, y => .conj x y

def cppOr {n : Nat} (p q : Expr n) : Expr n :=
  match p, q with
  | .constant true, _ => .constant true
  | _, .constant true => .constant true
  | .constant false, x => x
  | x, .constant false => x
  | x, y => .disj x y

theorem cppAndEq {n : Nat} (p q : Expr n) : cppAnd p q = smartAnd p q := by rfl

theorem cppOrEq {n : Nat} (p q : Expr n) : cppOr p q = smartOr p q := by rfl

-- exprEqual here models the C++ ID comparison using idEquality.
def cppCombineAnd {n : Nat} (p q : Expr n) : Expr n :=
  if exprEqual p q then p
  else if complementary p q then .constant false
  else cppAnd p q

def cppCombineOr {n : Nat} (p q : Expr n) : Expr n :=
  if exprEqual p q then p
  else if complementary p q then .constant true
  else cppOr p q

theorem cppCombineAndEq {n : Nat} (p q : Expr n) :
    cppCombineAnd p q = compressedAnd p q := by
  simp [cppCombineAnd, compressedAnd, cppAndEq]

theorem cppCombineOrEq {n : Nat} (p q : Expr n) :
    cppCombineOr p q = compressedOr p q := by
  simp [cppCombineOr, compressedOr, cppOrEq]

-- Actual ID-based compressed operations agree after decoding.
theorem cppIdAndEq {n : Nat} (decode : Nat → Option (Expr n))
    (hc : CanonicalArena decode) (i j : Nat) (p q : Expr n)
    (hp : decode i = some p) (hq : decode j = some q) :
    (if i = j then p else if complementary p q then .constant false
      else cppAnd p q) = compressedAnd p q := by
  simp only [idEquality decode hc i j p q hp hq]
  exact cppCombineAndEq p q

theorem cppIdOrEq {n : Nat} (decode : Nat → Option (Expr n))
    (hc : CanonicalArena decode) (i j : Nat) (p q : Expr n)
    (hp : decode i = some p) (hq : decode j = some q) :
    (if i = j then p else if complementary p q then .constant true
      else cppOr p q) = compressedOr p q := by
  simp only [idEquality decode hc i j p q hp hq]
  exact cppCombineOrEq p q

-- Right-to-left C++ construction loops, decoded to ordered trees.
def cppClause {n : Nat} (c : Clause n) : Expr n :=
  c.foldr (fun l e => cppOr (.atom l) e) (.constant false)

def cppCNF {n : Nat} (f : CNF n) : Expr n :=
  f.foldr (fun c e => cppAnd (cppClause c) e) (.constant true)

theorem cppClauseEq {n : Nat} (c : Clause n) : cppClause c = clauseExpr c := by
  induction c with
  | nil => rfl
  | cons l ls ih =>
      change cppOr (.atom l) (cppClause ls) = smartOr (.atom l) (clauseExpr ls)
      rw [cppOrEq, ih]

theorem cppCNFEq {n : Nat} (f : CNF n) : cppCNF f = cnfExpr f := by
  induction f with
  | nil => rfl
  | cons c cs ih =>
      change cppAnd (cppClause c) (cppCNF cs) = smartAnd (clauseExpr c) (cnfExpr cs)
      rw [cppAndEq, cppClauseEq, ih]

def cppCompress {n : Nat} : Expr n → Expr n
  | .constant b => .constant b
  | .atom l => .atom l
  | .conj p q => cppCombineAnd (cppCompress p) (cppCompress q)
  | .disj p q => cppCombineOr (cppCompress p) (cppCompress q)

theorem cppCompressEq {n : Nat} (e : Expr n) : cppCompress e = compressExpr e := by
  induction e <;> simp [cppCompress, compressExpr, cppCombineAndEq, cppCombineOrEq, *]

def cppSubstitute {n : Nat} (i : Fin n) (b : Bool) : Expr n → Expr n
  | .constant c => .constant c
  | .atom l => if l.var = i then .constant (if l.positive then b else !b) else .atom l
  | .conj p q => cppCombineAnd (cppSubstitute i b p) (cppSubstitute i b q)
  | .disj p q => cppCombineOr (cppSubstitute i b p) (cppSubstitute i b q)

theorem cppSubstituteEq {n : Nat} (i : Fin n) (b : Bool) (e : Expr n) :
    cppSubstitute i b e = compressedSubstitute i b e := by
  induction e <;> simp [cppSubstitute, compressedSubstitute, cppCombineAndEq, cppCombineOrEq, *]

def cppProject {n : Nat} (e : Expr n) (i : Fin n) : Expr n :=
  cppCombineOr (cppSubstitute i false e) (cppSubstitute i true e)

theorem cppProjectEq {n : Nat} (e : Expr n) (i : Fin n) :
    cppProject e i = compressedProjection e i := by
  simp [cppProject, compressedProjection, cppCombineOrEq, cppSubstituteEq]

theorem cppLoopEq {n : Nat} (indices : List (Fin n)) (e : Expr n) :
    indices.foldl cppProject e = indices.foldl compressedProjection e := by
  induction indices generalizing e with
  | nil => rfl
  | cons i rest ih =>
      change rest.foldl cppProject (cppProject e i) =
        rest.foldl compressedProjection (compressedProjection e i)
      rw [cppProjectEq, ih]

def cppEliminate {n : Nat} (f : CNF n) : Expr n :=
  (List.finRange n).foldl cppProject (cppCompress (cppCNF f))

theorem cppEliminateEq {n : Nat} (f : CNF n) : cppEliminate f = compressedElimination f := by
  simp [cppEliminate, compressedElimination, cppCNFEq, cppCompressEq, cppLoopEq]

-- C++ evaluates every remaining atom at false; conjunction/disjunction
-- short-circuiting does not affect the returned Boolean on completion.
def cppEvaluate {n : Nat} : Expr n → Bool
  | .constant b => b
  | .atom l => !l.positive
  | .conj p q => cppEvaluate p && cppEvaluate q
  | .disj p q => cppEvaluate p || cppEvaluate q

theorem cppEvaluateEq {n : Nat} (e : Expr n) :
    cppEvaluate e = evalExpr (fun _ => false) e := by
  induction e with
  | constant b => rfl
  | atom l => cases h : l.positive <;> simp [cppEvaluate, evalExpr, evalLiteral, h]
  | conj p q ihp ihq => simp [cppEvaluate, evalExpr, ihp, ihq]
  | disj p q ihp ihq => simp [cppEvaluate, evalExpr, ihp, ihq]

def cppDecision {n : Nat} (f : CNF n) : Bool := cppEvaluate (cppEliminate f)

theorem cppDecisionEq {n : Nat} (f : CNF n) : cppDecision f = compressedDecision f := by
  simp [cppDecision, compressedDecision, cppEvaluateEq, cppEliminateEq]

-- Both branches in the submitted C++ and Lean return the ORIGINAL formula's
-- decision. Thus the result theorem needs no assumption about the reduction.
def cppUnified {n : Nat} (reduce : CNF n → CNF n) (f : CNF n) : Bool :=
  if cppDecision (reduce f) then cppDecision f else cppDecision f

theorem cppLeanEquivalence {n : Nat} (reduce : CNF n → CNF n) (f : CNF n) :
    cppUnified reduce f = unifiedDecision f := by
  simp [cppUnified, unifiedDecision, cppDecisionEq]

theorem cppSATCorrect {n : Nat} (reduce : CNF n → CNF n) (f : CNF n) :
    cppUnified reduce f = true ↔ SAT f := by
  rw [cppLeanEquivalence reduce f]
  exact unifiedDecisionCorrect f

-- Model resource limits separately: the C++ can report UNKNOWN, but a
-- successful return must agree. This is not a proof that it always finishes.
def cppLimited {n : Nat} (completed : Bool) (reduce : CNF n → CNF n)
    (f : CNF n) : Option Bool :=
  if completed then some (cppUnified reduce f) else none

theorem cppSuccessfulReturn {n : Nat} (completed : Bool)
    (reduce : CNF n → CNF n) (f : CNF n) (answer : Bool)
    (h : cppLimited completed reduce f = some answer) :
    answer = unifiedDecision f := by
  cases completed with
  | false => simp [cppLimited] at h
  | true =>
      have he : cppUnified reduce f = answer := Option.some.inj h
      exact he.symm.trans (cppLeanEquivalence reduce f)

#print axioms structuralEquality
#print axioms idEquality
#print axioms cppEliminateEq
#print axioms cppLeanEquivalence
#print axioms cppSATCorrect
#print axioms cppSuccessfulReturn

end CppEquivalence
end MUMUP
