import Certificate.Traversal
import Certificate.Encoding

namespace MUMUP.Native
variable {n : Nat}

def clauseCost (c : Clause n) := 1 + 2*c.length
def buildCost (φ : CNF n) := 1 + 2 * (size φ + φ.length)

theorem buildCost_cons (c : Clause n) (cs : CNF n) :
    buildCost (c::cs) = buildCost cs + clauseCost c + 1 := by
  simp [buildCost,clauseCost,size]; omega

namespace Arena
variable {s t : Arena} {i j : Nat} {e : Expr n} {r : Nat × Arena}

def pushLit (r : Nat × Arena) (l : Int) :=
  let a := r.2.atom l.natAbs (decide (l > 0))
  a.2.smart true a.1 r.1

def buildClause (s : Arena) (c : RawClause) :=
  c.reverse.foldl pushLit (s.constant false)

def pushClause (r : Nat × Arena) (c : RawClause) :=
  let a := r.2.buildClause c
  a.2.smart false a.1 r.1

def build (s : Arena) (f : Raw) :=
  f.reverse.foldl pushClause (s.constant true)

theorem pushLit_spec (h : r.2.Inv n) (he : r.2.Rep r.1 e) (l : Literal n) :
    Out r.2 (smartOr (.atom l) e) 2 (pushLit r (lit l)) := by
  simp only [pushLit,lit_var,lit_pos]
  have hl := atom_spec h l
  exact .chain hl.grows (smart_spec hl.grows.inv hl.rep (he.keep hl.grows.ext) true)

theorem buildClause_spec (hs : s.Inv n) (c : Clause n) :
    Out s (clauseExpr c) (clauseCost c) (s.buildClause (encC c)) := by
  induction c with
  | nil => exact constant_spec hs false
  | cons l c ih =>
    have hc : s.buildClause (encC (l::c)) = pushLit (s.buildClause (encC c)) (lit l) := by
      simp [encC,buildClause,List.foldl_append]
    rw [hc,show clauseCost (l::c) = clauseCost c + 2 by simp [clauseCost]; omega]
    exact .chain ih.grows (pushLit_spec ih.grows.inv ih.rep l)

theorem pushClause_spec (h : r.2.Inv n) (he : r.2.Rep r.1 e) (c : Clause n) :
    Out r.2 (smartAnd (clauseExpr c) e) (clauseCost c + 1) (pushClause r (encC c)) := by
  have hc := buildClause_spec h c
  exact .chain hc.grows (smart_spec hc.grows.inv hc.rep (he.keep hc.grows.ext) false)

theorem build_spec (hs : s.Inv n) (φ : CNF n) :
    Out s (cnfExpr φ) (buildCost φ) (s.build (enc φ)) := by
  induction φ with
  | nil => exact constant_spec hs true
  | cons c cs ih =>
    have hc : s.build (enc (c::cs)) = pushClause (s.build (enc cs)) (encC c) := by
      simp [enc,build,List.foldl_append]
    rw [hc,buildCost_cons,Nat.add_assoc]
    exact .chain ih.grows (pushClause_spec ih.grows.inv ih.rep c)

def project (s : Arena) (e i : Nat) : Option (Nat × Arena) := do
  let p ← s.rewriteD e ⟨i,false,true⟩
  let q ← p.2.rewriteD e ⟨i,true,true⟩
  return q.2.compressed true p.1 q.1

def projCost (e : Expr n) := visits e + visits e + 1

theorem project_spec (hs : s.Inv n) (he : s.Rep j e) (v : Fin n) :
    ∃ z, s.project j (v.val+1) = some z ∧
      Out s (compressedProjection e v) (projCost e) z := by
  obtain ⟨p,ep,hp⟩ := rewrite_spec hs he (some (v,false))
  obtain ⟨q,eq,hq⟩ := rewrite_spec hp.grows.inv (he.keep hp.grows.ext) (some (v,true))
  have hj := compressed_spec hq.grows.inv (hp.rep.keep hq.grows.ext) hq.rep true
  refine ⟨_,?_,.chain (hp.grows.trans hq.grows) hj⟩
  simp only [Mode.of] at ep eq
  simp [project,ep,eq]

def sweep (r : Nat × Arena) (ids : List Nat) :=
  ids.foldlM (fun v i => v.2.project v.1 i) r

def sweepCost (e : Expr n) : List (Fin n) → Nat
  | [] => 0
  | i :: is => projCost e + sweepCost (compressedProjection e i) is

theorem sweep_spec (hs : r.2.Inv n) (he : r.2.Rep r.1 e) (ids : List (Fin n)) :
    ∃ u, sweep r (ids.map (fun i => i.val+1)) = some u ∧
      Out r.2 (ids.foldl compressedProjection e) (sweepCost e ids) u := by
  induction ids generalizing r e with
  | nil => exact ⟨r,rfl,.stay hs he⟩
  | cons i is ih =>
    obtain ⟨u,hp,hu⟩ := project_spec hs he i
    obtain ⟨v,hv,hw⟩ := ih hu.grows.inv hu.rep
    refine ⟨v,?_,.chain hu.grows hw⟩
    simp only [sweep,List.map_cons,List.foldlM_cons,hp]
    exact hv

def eliminate (s : Arena) (n : Nat) (f : Raw) : Option (Nat × Arena) := do
  let b := s.build f
  let r ← b.2.rewriteD b.1 ⟨0,false,false⟩
  sweep r (pivots n)

def demand (φ : CNF n) : Nat :=
  buildCost φ + visits (cnfExpr φ) +
    sweepCost (compressExpr (cnfExpr φ)) (List.finRange n)

theorem eliminate_spec (hs : s.Inv n) (φ : CNF n) :
    ∃ z, s.eliminate n (enc φ) = some z ∧
      Out s (compressedElimination φ) (demand φ) z := by
  have hb := build_spec hs φ
  obtain ⟨r,hr,he⟩ := rewrite_spec hb.grows.inv hb.rep none
  obtain ⟨z,hz,hu⟩ := sweep_spec he.grows.inv he.rep (List.finRange n)
  refine ⟨z,?_,.chain (hb.grows.trans he.grows) hu⟩
  simp only [Mode.of] at hr
  simp only [eliminate,hr,pivots_eq]
  exact hz

#print axioms build_spec
#print axioms project_spec
#print axioms eliminate_spec
end Arena
end MUMUP.Native
