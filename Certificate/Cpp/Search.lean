import Certificate.Cpp.Loops

namespace MUMUP.Native.Cpp

variable {α β σ : Type} {r : Ty}

/-- A search may explicitly continue or fall through on a miss. In either
    case the outer state is unchanged. A hit returns through every loop. -/
def searchFlow (emit : β → r.Val) : Option β → Flow r
  | none => .normal
  | some x => .ret (emit x)

def SearchStep (emit : β → r.Val) (result : Option β) (s : σ)
    (got : Option (Flow r × σ)) : Prop :=
  got = some (searchFlow emit result,s) ∨ (result = none ∧ got = some (.cont,s))

theorem search_run {emit : β → r.Val} {xs : List α} {test : α → Option β}
    {body : α → σ → Option (Flow r × σ)} {s : σ}
    (step : ∀ x ∈ xs, SearchStep emit (test x) s (body x s)) :
    drive body xs s = some (searchFlow emit (xs.findSome? test),s) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have go := ih (fun y hy => step y (List.mem_cons_of_mem x hy))
    rw [drive,List.findSome?_cons]
    rcases step x (by simp) with h|⟨miss,h⟩
    · rw [h]
      cases test x
      · exact go
      · rfl
    · rw [h,miss]
      exact go

end MUMUP.Native.Cpp
