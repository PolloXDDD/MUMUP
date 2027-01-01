import Certificate.Cpp.Build
import Certificate.Cpp.Project
import Certificate.Cpp.Evaluate

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {fuel : Nat} {s : Arena} {r : Nat × Arena} {x : Expr m.vars} {f : Raw}

private def sweepState (f : Raw) (r : Nat × Arena) := ((r.1,f,()),r.2)

private theorem sweep_run (hm : m.Valid) (hs : r.2.Inv m.vars) (hx : r.2.Rep r.1 x)
    (ids : List (Fin m.vars)) (room : r.2.len + Arena.sweepCost x ids ≤ m.capacity) :
    ∃ z, drive (perItem m (fuel+6) Source.body_147_29) (ids.map (fun i => i.val+1))
        (sweepState f r) = some (.normal,sweepState f z) ∧
      Arena.sweep r (ids.map (fun i => i.val+1)) = some z ∧
      r.2.Out (ids.foldl compressedProjection x) (Arena.sweepCost x ids) z := by
  induction ids generalizing r x with
  | nil => exact ⟨r,rfl,rfl,.stay hs hx⟩
  | cons i ids ih =>
    rw [Arena.sweepCost] at room
    obtain ⟨u,call,proj,out⟩ := project_run (fuel:=fuel) hs hx i (by omega)
    have cap := out.grows.cap
    have audit := invariant_run (fuel:=fuel+4) out.grows.inv
      (by have := hm.headroom; omega)
    have step : perItem m (fuel+6) Source.body_147_29 (i.val+1) (sweepState f r) =
        some (.normal,sweepState f u) := by
      change run m (fuel+6) .invariant () _ = _ at audit
      cases ht : m.audit <;> cpp_eval [perItem,Source.body_147_29,sweepState,call,ht,audit]
    obtain ⟨z,loop,sw,oz⟩ := ih out.grows.inv out.rep (by omega)
    refine ⟨z,?_,?_,.chain out.grows oz⟩
    · rw [List.map_cons,drive,step]
      exact loop
    · simp only [Arena.sweep,List.map_cons,List.foldlM_cons,proj]
      exact sw

/-- Normal source execution at every sufficiently large call depth. The
    result also identifies the final arena and root of the model execution.
    Optional intermediate audits and the mandatory final audit all succeed. -/
theorem decide_run (hm : m.Valid) (hs : s.Inv m.vars) (φ : CNF m.vars)
    (room : s.len + Arena.demand φ ≤ m.capacity) :
    ∃ z : Nat × Arena,
      run m (fuel+7) .decide (enc φ,()) s = some (compressedDecision φ,z.2) ∧
      s.eliminate m.vars (enc φ) = some z ∧
      s.Out (compressedElimination φ) (Arena.demand φ) z := by
  unfold Arena.demand at room
  have hb := Arena.build_spec hs φ
  have build := build_run (fuel:=fuel+2) hm hs φ (by omega)
  have capB := hb.grows.cap
  obtain ⟨r,compress,er,hr⟩ := compress_run (fuel:=fuel) hb.grows.inv hb.rep (by omega)
  have capR := hr.grows.cap
  have limit := hm.headroom
  have auditR := invariant_run (fuel:=fuel+4) hr.grows.inv (by omega)
  obtain ⟨z,loop,ez,hz⟩ := sweep_run (fuel:=fuel) (f:=enc φ) hm hr.grows.inv hr.rep
    (List.finRange m.vars) (by omega)
  have capZ := hz.grows.cap
  have auditZ := invariant_run (fuel:=fuel+4) hz.grows.inv (by omega)
  have eval := evaluate_run (fuel:=fuel+4) hm hz.grows.inv hz.rep.bound (by omega)
  rw [Arena.evaluate_spec hz.grows.inv hz.rep] at eval
  change run m (fuel+6) .build _ _ = _ at build
  change run m (fuel+6) .invariant _ _ = _ at auditR auditZ
  change run m (fuel+6) .evaluate _ _ = some (compressedDecision φ,z.2) at eval
  refine ⟨z,?_,?_,.chain (hb.grows.trans hr.grows) hz⟩
  · rw [enter (fuel:=fuel+6)]
    rw [← pivots_eq] at loop
    cases ht : m.audit <;> cpp_eval [Source.f_decide,build,compress,ht,auditR,hm.vars_lt] <;>
      erw [loop] <;> cpp_eval [sweepState,auditZ,eval]
  · simp only [Mode.of] at er
    simp only [Arena.eliminate,er,pivots_eq]
    exact ez

#print axioms decide_run
end MUMUP.Native.Cpp
