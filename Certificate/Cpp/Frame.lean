import Certificate.Cpp.Combine

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 6000000

abbrev walkCtx : Ctx := [("result",.num),("stack",.stack),("root",.num),("i",.num),
  ("value",.bool),("substitution",.bool)]
abbrev WState := Env walkCtx × Arena

def state (root gen : Nat) (d : Mode) (v : Cursor) : WState :=
  ((v.result,⟨v.stack,gen⟩,root,d.i,d.value,d.subst,()),v.heap)

def iterate (m : Config) (k : Nat) (x : WState) : Option (Flow .num × WState) :=
  Source.body_113_30.run (run m k) m x.1 x.2

def nonempty (x : WState) : Option (Bool × WState) :=
  some (!x.1.2.1.frames.isEmpty,x)

variable {m : Config} {s : Arena} {fuel gen root : Nat}
  {f : Frame} {fs : List Frame} {res : Nat} {d : Mode} {v : Cursor}

theorem tag_of_branch {j : Nat} (hs : s.Inv m.vars) (hj : j < s.len)
    (h : ¬ (s.node j).tag < 2) : tag ((s.node j).tag == 3) = (s.node j).tag := by
  have hk := hs.valid (node_read hj)
  rcases Key.valid_cases hk with ⟨b,q⟩ | ⟨l,q⟩ | ⟨o,q,_⟩
  · rw [q] at h; exact False.elim (h (by simp [Key.con]))
  · rw [q] at h; exact False.elim (h (by simp [Key.atm]))
  · have e := congrArg Key.tag q
    change (s.node j).tag = tag o at e
    rw [e,tag_three]

theorem iterate_run (safe : Cursor.ready m.vars v)
    (room : v.heap.len < m.capacity) (space : v.stack.length < m.capacity) :
    iterate m (fuel+4) (state root gen d v) =
      some (.normal,state root (gen+1) d (Cursor.step d v)) := by
  rcases v with ⟨s,_ | ⟨⟨j,l,p⟩,fs⟩,r⟩
  · exact False.elim safe.2
  rcases safe with ⟨hs,hj,hp,hl⟩
  change s.Inv m.vars at hs
  change j < s.len at hj
  change p ≤ 2 at hp
  change p = 2 → l < s.len ∧ r < s.len at hl
  change s.len < m.capacity at room
  change fs.length + 1 < m.capacity at space
  have read := node_read hj
  have tick := check_run (s:=s) (m:=m) (fuel:=fuel+3)
  cpp_eval [iterate,Source.body_113_30,state,tick,Stack.back,Stack.read,Stack.mark,
    List.isEmpty_cons,List.length_cons,Nat.add_sub_cancel,eq_self,and_self,List.head?_cons,
    read,Cursor.step,decide_eq_true_eq]

  split
  · have hc := constant_run (fuel:=fuel+1) hs room
    cases hb : (d.subst && (s.node j).tag == 1 && (s.node j).a == d.i) <;>
      cpp_eval [Cursor.leaf,hb,ite_pure,hc,Stack.pop,List.isEmpty_cons,List.tail_cons]
  next branch =>
    rcases p with _ | _ | p
    · cpp_eval [Stack.modify,Stack.read,Stack.push,List.head?_cons,List.tail_cons,
        List.length_cons,eq_self,and_self,space]
    · have e : ((1:Nat) == 0) = false := rfl
      cpp_eval [Stack.modify,Stack.read,Stack.push,List.head?_cons,List.tail_cons,
        List.length_cons,eq_self,and_self,space,e,Nat.succ_ne_zero]
    · have z : p = 0 := by omega
      subst p
      obtain ⟨lb,rb⟩ := hl rfl
      have hc := compressed_run (fuel:=fuel) hs room lb rb ((s.node j).tag == 3)
      rw [tag_of_branch hs hj branch] at hc
      have e : ((2:Nat) == 0) = false := rfl
      have e' : ((2:Nat) == 1) = false := rfl
      cpp_eval [hc,Stack.pop,List.isEmpty_cons,List.tail_cons,e,e',Nat.succ_ne_zero]
      rfl

#print axioms iterate_run
end MUMUP.Native.Cpp
