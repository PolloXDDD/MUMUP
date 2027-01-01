import Certificate.Cpp.Rewrite

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false

variable {m : Config} {s : Arena} {fuel j : Nat} {x : Expr m.vars}

theorem compress_run (hs : s.Inv m.vars) (hx : s.Rep j x)
    (room : s.len + visits x ≤ m.capacity) :
    ∃ z, run m (fuel+6) .compress (j,()) s = some z ∧
      s.rewriteD j (.of (n:=m.vars) none) = some z ∧
      s.Out (compressExpr x) (visits x) z := by
  obtain ⟨z,hz,hr,ho⟩ := rewrite_run (fuel:=fuel) hs hx none room
  refine ⟨z,?_,hr,ho⟩
  rw [enter (fuel:=fuel+5)]
  simp only [Mode.of] at hz
  cpp_eval [Source.f_compress,hz]

/-- The second rewrite visits the original root in the arena extended
    by the first. Both returned IDs remain valid for the final disjunction. -/
theorem project_run (hs : s.Inv m.vars) (hx : s.Rep j x) (i : Fin m.vars)
    (room : s.len + Arena.projCost x ≤ m.capacity) :
    ∃ z, run m (fuel+6) .project (j,i.val+1,()) s = some z ∧
      s.project j (i.val+1) = some z ∧
      s.Out (compressedProjection x i) (Arena.projCost x) z := by
  unfold Arena.projCost at room
  obtain ⟨p,hp,ep,op⟩ := rewrite_run (fuel:=fuel) hs hx (some (i,false)) (by omega)
  have first := op.grows.cap
  obtain ⟨q,hq,eq,oq⟩ := rewrite_run (fuel:=fuel) op.grows.inv (hx.keep op.grows.ext)
    (some (i,true)) (by omega)
  have second := oq.grows.cap
  have keep := op.rep.keep oq.grows.ext
  have final := compressed_run (fuel:=fuel+1) oq.grows.inv (by omega)
    keep.bound oq.rep.bound true
  have out := Arena.compressed_spec oq.grows.inv keep oq.rep true
  refine ⟨_,?_,?_,.chain (op.grows.trans oq.grows) out⟩
  · rw [enter (fuel:=fuel+5)]
    simp only [Mode.of] at hp hq
    change run m (fuel+5) .compressed (3,_,_,()) _ = _ at final
    cpp_eval [Source.f_project,hp,hq,final]
  · simp only [Mode.of] at ep eq
    simp [Arena.project,ep,eq]

#print axioms compress_run
#print axioms project_run
end MUMUP.Native.Cpp
