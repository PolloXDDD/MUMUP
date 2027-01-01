import Certificate.Cpp.Rewrite
import Certificate.Cpp.Loops

/-!
The two reverse iterators are over immutable inputs. An induction over
the forward list extends the executed prefix by one last iteration. Each
step retains the old accumulator's representation across all allocations.
-/
namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false

variable {m : Config} {fuel root : Nat} {s : Arena} {r : Nat × Arena}
  {e : Expr m.vars} {c : RawClause} {f : Raw}

private def litState (c : RawClause) (root : Nat) (f : Raw) (r : Nat × Arena) :=
  ((r.1,c,root,f,()),r.2)

private theorem build_lit (hm : m.Valid) (hs : r.2.Inv m.vars) (hr : r.2.Rep r.1 e)
    (x : Literal m.vars) (room : r.2.len + 2 ≤ m.capacity) :
    perItem m (fuel+3) Source.body_142_53 (lit x) (litState c root f r) =
      some (.normal,litState c root f (Arena.pushLit r (lit x))) := by
  have a := Arena.atom_spec hs x
  have cap := a.grows.cap
  have atom := atom_run (fuel:=fuel) hm hs (by omega) x
  have join := smart_run (fuel:=fuel) a.grows.inv (by omega) a.rep.bound
    (hr.keep a.grows.ext).bound true
  change run m (fuel+3) .smart (3,_,_,()) _ = _ at join
  cpp_eval [perItem,Source.body_142_53,litState,atom,join,Arena.pushLit,lit_var,lit_pos]

private theorem build_lits (hm : m.Valid) (hs : s.Inv m.vars) (xs : Clause m.vars)
    (room : s.len + clauseCost xs ≤ m.capacity) :
    Pass (perItem m (fuel+3) Source.body_142_53) (encC xs).reverse
      (litState c root f (s.constant false)) (litState c root f (s.buildClause (encC xs))) := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih =>
    have cost : clauseCost (x::xs) = clauseCost xs + 2 := by simp [clauseCost]; omega
    rw [cost] at room
    have h := Arena.buildClause_spec hs xs
    have cap := h.grows.cap
    have step : s.buildClause (encC (x::xs)) =
        Arena.pushLit (s.buildClause (encC xs)) (lit x) := by
      simp [Arena.buildClause,encC,List.foldl_append]
    rw [step,show encC (x::xs) = lit x :: encC xs from rfl,List.reverse_cons]
    exact (ih (by omega)).snoc (build_lit hm h.grows.inv h.rep x (by omega))

private def clauseState (f : Raw) (r : Nat × Arena) := ((r.1,f,()),r.2)

private theorem build_clause (hm : m.Valid) (hs : r.2.Inv m.vars) (hr : r.2.Rep r.1 e)
    (xs : Clause m.vars) (room : r.2.len + clauseCost xs + 1 ≤ m.capacity) :
    perItem m (fuel+3) Source.body_141_47 (encC xs) (clauseState f r) =
      some (.normal,clauseState f (Arena.pushClause r (encC xs))) := by
  have h := Arena.buildClause_spec hs xs
  have cap := h.grows.cap
  have init := constant_run (fuel:=fuel) hs (by omega) false
  have loop := (build_lits (fuel:=fuel) (c:=encC xs) (root:=r.1) (f:=f)
    hm hs xs (by omega)).done
  have join := smart_run (fuel:=fuel) h.grows.inv (by omega) h.rep.bound
    (hr.keep h.grows.ext).bound false
  change run m (fuel+3) .smart (2,_,_,()) _ = _ at join
  cpp_eval [perItem,Source.body_141_47,clauseState,init]
  erw [loop]
  cpp_eval [litState,join,Arena.pushClause]

private theorem build_clauses (hm : m.Valid) (hs : s.Inv m.vars) (φ : CNF m.vars)
    (room : s.len + buildCost φ ≤ m.capacity) :
    Pass (perItem m (fuel+3) Source.body_141_47) (enc φ).reverse
      (clauseState f (s.constant true)) (clauseState f (s.build (enc φ))) := by
  induction φ with
  | nil => exact .nil
  | cons xs φ ih =>
    rw [buildCost_cons] at room
    have h := Arena.build_spec hs φ
    have cap := h.grows.cap
    have step : s.build (enc (xs::φ)) = Arena.pushClause (s.build (enc φ)) (encC xs) := by
      simp [Arena.build,enc,List.foldl_append]
    rw [step,show enc (xs::φ) = encC xs :: enc φ from rfl,List.reverse_cons]
    exact (ih (by omega)).snoc (build_clause hm h.grows.inv h.rep xs (by omega))

theorem build_run (hm : m.Valid) (hs : s.Inv m.vars) (φ : CNF m.vars)
    (room : s.len + buildCost φ ≤ m.capacity) :
    run m (fuel+4) .build (enc φ,()) s = some (s.build (enc φ)) := by
  have loop := (build_clauses (fuel:=fuel) (f:=enc φ) hm hs φ room).done
  have init := constant_run (fuel:=fuel) hs (by unfold buildCost at room; omega) true
  rw [enter (fuel:=fuel+3)]
  cpp_eval [Source.f_build,init]
  erw [loop]
  rfl

#print axioms build_run
end MUMUP.Native.Cpp
