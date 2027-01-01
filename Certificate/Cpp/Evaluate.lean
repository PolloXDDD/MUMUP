import Certificate.Cpp.Audit

/-! The solver uses the default null assignment. The table contains bytes
    0 and 1 only. Entries are initialized before the loop, and each binary
    node reads strictly earlier entries. -/
namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 4000000
variable {m : Config} {s : Arena} {fuel root j : Nat} {v : List Bool}

private def evalState (root : Nat) (v : List Bool) (s : Arena) :=
  ((v,root,(none : Option (List Bool)),()),s)

private theorem eval_step (hs : s.Inv m.vars) (hj : j < s.len) (hv : j < v.length) :
    perItem m (fuel+1) Source.body_125_32 j (evalState root v s) =
      some (.normal,evalState root (s.fill v j) s) := by
  have hk := node_read hj
  have valid := hs.valid hk
  rcases Key.valid_cases valid with ⟨b,h⟩ | ⟨x,h⟩ | ⟨o,h,ha,hb⟩
  · cpp_eval [perItem,Source.body_125_32,evalState,check_run (fuel:=fuel),
      hk,h,Key.con,hv,Arena.fill,Arena.evalKey]
  · cases hp : x.positive <;>
      cpp_eval [perItem,Source.body_125_32,evalState,check_run (fuel:=fuel),
        hk,h,Key.atm,hp,hv,Arena.fill,Arena.evalKey] <;> rfl
  · have readA := List.getElem?_eq_getElem (l:=v) (Nat.lt_trans ha hv)
    have readB := List.getElem?_eq_getElem (l:=v) (Nat.lt_trans hb hv)
    have node := hk.trans (congrArg some h)
    have fill : s.fill v j = v.set j (Arena.evalKey (.bin o (s.node j).a (s.node j).b) v) :=
      congrArg (fun k => v.set j (Arena.evalKey k v)) h
    cases o <;> cpp_eval [perItem,Source.body_125_32,evalState,check_run (fuel:=fuel),
      node,readA,readB,fill,Arena.evalKey,Key.bin,hv,Option.getD_some]

private theorem eval_prefix (hs : s.Inv m.vars) (hr : root < s.len) (le : j ≤ root+1) :
    Pass (perItem m (fuel+1) Source.body_125_32) (List.range j)
      (evalState root (List.replicate (root+1) false) s)
      (evalState root (s.table (root+1) j) s) := by
  induction j with
  | zero => exact .nil
  | succ j ih =>
    have step : s.table (root+1) (j+1) = s.fill (s.table (root+1) j) j := by
      simp [Arena.table,List.range_succ,List.foldl_append]
    rw [List.range_succ,step]
    exact (ih (by omega)).snoc (eval_step hs (by omega) (by rw [Arena.table_len]; omega))

theorem evaluate_run (hm : m.Valid) (hs : s.Inv m.vars)
    (hr : root < s.len) (room : s.len ≤ m.capacity) :
    run m (fuel+2) .evaluate (root,none,()) s = some (s.evaluate root,s) := by
  have cap := hm.headroom
  have word : root+1 ≤ wordMax := by omega
  have inc : root < wordMax := by omega
  have space : root+1 ≤ m.capacity := by omega
  have loop := (eval_prefix (fuel:=fuel) hs hr (Nat.le_refl _)).done
  have atRoot := List.getElem?_eq_getElem (l:=s.table (root+1) (root+1))
    (i:=root) (by rw [Arena.table_len]; omega)
  rw [enter (fuel:=fuel+1)]
  cpp_eval [Source.f_evaluate,word,inc,space]
  erw [loop]
  cpp_eval [evalState,atRoot,Arena.evaluate,Option.getD_some]

#print axioms evaluate_run
end MUMUP.Native.Cpp
