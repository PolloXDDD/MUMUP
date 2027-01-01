import Certificate.Cpp.Frame

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel gen root j n : Nat}
  {d : Mode} {v w : Cursor}

private theorem at_most_one (s : Arena) (k : Key) : (s.intern k).2.len ≤ s.len+1 := by
  unfold Arena.intern
  split <;> simp

private theorem combine_cost (s : Arena) (o : Bool) (p q : Nat) :
    (s.compressed o p q).2.len ≤ s.len+1 := by
  unfold Arena.compressed Arena.smart Arena.constant
  dsimp only
  repeat' first | exact at_most_one .. | exact Nat.le_succ _ | split

theorem step_cost (v : Cursor) (d : Mode) :
    (v.step d).heap.len ≤ v.heap.len + 1 ∧ (v.step d).stack.length ≤ v.stack.length + 1 := by
  rcases v with ⟨s,_ | ⟨f,fs⟩,r⟩
  · exact ⟨Nat.le_succ _,Nat.le_succ _⟩
  simp only [Cursor.step]
  split
  · simp only [List.length_cons,Cursor.leaf,Arena.constant]
    split <;> constructor
    · exact at_most_one ..
    · omega
    · exact Nat.le_succ _
    · omega
  · split
    · exact ⟨Nat.le_succ _,Nat.le_refl _⟩
    · split
      · exact ⟨Nat.le_succ _,Nat.le_refl _⟩
      · exact ⟨combine_cost ..,by simp; omega⟩

theorem loop_run (trace : Steps (Cursor.step d) (Cursor.ready m.vars) n v w)
    (done : w.stack = []) (room : v.heap.len+n ≤ m.capacity)
    (space : v.stack.length+n ≤ m.capacity) :
    repeatWhile nonempty (iterate m (fuel+4)) (state root gen d v) =
      some (.normal,state root (gen+n) d w) := by
  induction trace generalizing gen with
  | nil v =>
    have stop : nonempty (state root gen d v) = some (false,state root gen d v) := by
      simp [state,nonempty,done]
    rw [repeatWhile,stop]; rfl
  | @cons v w k safe trace ih =>
    have live : nonempty (state root gen d v) = some (true,state root gen d v) := by
      rcases v with ⟨a,_ | ⟨f,fs⟩,r⟩
      · exact False.elim safe.2
      · rfl
    obtain ⟨heap,frames⟩ := step_cost v d
    have go := iterate_run (fuel:=fuel) (gen:=gen) (root:=root) (d:=d) safe
      (by omega) (by omega)
    rw [repeatWhile,live]
    simp only [Option.bind_eq_bind,Option.bind_some,ite_true,go]
    rw [show gen+(k+1) = gen+1+k by omega]
    exact ih done (by omega) (by omega)

theorem rewrite_run {x : Expr m.vars} (hs : s.Inv m.vars) (hx : s.Rep j x)
    (a : Action m.vars) (room : s.len + visits x ≤ m.capacity) :
    ∃ z, run m (fuel+5) .rewrite (j,(Mode.of a).i,(Mode.of a).value,(Mode.of a).subst,()) s =
      some z ∧ s.rewriteD j (.of a) = some z ∧ s.Out (transform a x) (visits x) z := by
  obtain ⟨z,hz,trace⟩ := Cursor.handles hx a (.refl s) hs [] 0
  refine ⟨z,?_,?_,hz⟩
  · have bound := hx.bound
    have space : 1 + visits x ≤ m.capacity := by omega
    have start : 1 ≤ m.capacity := by omega
    have go := loop_run (fuel:=fuel) (gen:=0) (root:=j) trace rfl room space
    rw [enter (fuel:=fuel+4)]
    unfold state Cursor.start at go
    cpp_eval [Source.f_rewrite,start]
    erw [go]
    rfl
  · rw [Arena.rewriteD,Cursor.steps_walk trace,Cursor.walk]; rfl

#print axioms rewrite_run
end MUMUP.Native.Cpp
