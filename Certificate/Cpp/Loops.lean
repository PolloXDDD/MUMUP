import Certificate.Cpp.Automation

namespace MUMUP.Native.Cpp

variable {r t : Ty} {g : Ctx} {name : String} {α σ : Type}

/-- One iteration of a range loop, with the range variable scoped to its body. -/
def perItem (m : Config) (k : Nat) (body : Stmt ((name,t)::g) r)
    (x : t.Val) (st : Env g × Arena) : Option (Flow r × Env g × Arena) :=
  unscope (body.run (run m k) m (x,st.1) st.2)

/-- A prefix that reaches its successor. Merely getting normal flow from
    'drive' would be too weak, since a break also produces normal flow. -/
def Pass (b : α → σ → Option (Flow r × σ)) (xs : List α) (s u : σ) : Prop :=
  ∀ ys, drive b (xs ++ ys) s = drive b ys u

namespace Pass

variable {b : α → σ → Option (Flow r × σ)} {xs : List α} {x : α} {s u v : σ}

theorem nil : Pass b [] s s := fun _ => rfl

theorem snoc (h : Pass b xs s u) (step : b x u = some (.normal,v)) :
    Pass b (xs ++ [x]) s v := by
  intro ys
  rw [List.append_assoc,h]
  simp only [List.singleton_append,drive,step,Option.bind_eq_bind,Option.bind_some]

theorem done (h : Pass b xs s u) : drive b xs s = some (.normal,u) := by
  simpa only [List.append_nil,drive] using h []

end Pass

theorem drive_stable {xs : List α} {b : α → σ → Option (Flow r × σ)} {s : σ}
    (step : ∀ x ∈ xs, b x s = some (.normal,s)) :
    drive b xs s = some (.normal,s) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [drive,step x (by simp)]
    exact ih (fun y h => step y (List.mem_cons_of_mem _ h))

end MUMUP.Native.Cpp
