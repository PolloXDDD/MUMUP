import Certificate.Cpp.Count

namespace MUMUP.Native.Cpp
open Triangle

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel i : Nat} {f c : Raw} {p q r xs : RawClause}
  {t : Table} {o : Bool → Hit}

private def eraseState (o : Bool → Hit) (i : Nat) (t : Table) (c f : Raw)
    (s : Arena) (r : RawClause) := ((r,o,i,t,c,f,(),()),s)

private theorem erase_run (hm : m.Valid) (hx : validClause m.vars xs)
    (room : r.length + xs.length ≤ m.capacity) :
    drive (perItem m (fuel+1) Source.body_61_36) xs (eraseState o i t c f s r) =
      some (.normal,eraseState o i t c f s (r ++ eraseVar i xs)) := by
  unfold eraseVar
  apply filter_run (put:=eraseState o i t c f s) room
  intro x h a space
  have idx := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm (hx x h))
  cases test : x.natAbs != i <;>
    cpp_eval [perItem,Source.body_61_36,eraseState,idx,test,appendOne,space]

-- Both loops have the same body but read different clauses.
private theorem same_erase : Source.body_62_27 = Source.body_61_36 := rfl

theorem skip_size (c : Raw) (a b : Nat) : (Triangle.skip c a b).length ≤ c.length := by
  rw [Triangle.skip,List.length_map]
  exact Nat.le_trans (List.length_filter_le _ _) (Nat.le_of_eq List.length_zipIdx)

private theorem skip_snoc (l : Raw) (x : RawClause) (a b : Nat) :
    Triangle.skip (l++[x]) a b =
      if l.length != a && l.length != b then Triangle.skip l a b ++ [x] else Triangle.skip l a b := by
  simp [Triangle.skip,List.zipIdx_append,List.filter_cons]
  split <;> simp

private def outState (r : RawClause) (o : Bool → Hit) (i : Nat) (t : Table)
    (c f : Raw) (s : Arena) (out : Raw) := ((out,r,o,i,t,c,f,(),()),s)

private theorem keep_run (room : c.length + 1 ≤ m.capacity) :
    drive (perItem m fuel Source.body_63_46) (List.range c.length)
        (outState r o i t c f s [r]) =
      some (.normal,outState r o i t c f s (r::Triangle.skip c (o true).last (o false).last)) := by
  apply indexed_run (state:=fun l =>
    outState r o i t c f s (r::Triangle.skip l (o true).last (o false).last))
  intro l x u eq
  have read : c[l.length]? = some x := by simp [eq]
  have len := skip_size l (o true).last (o false).last
  have space : (r::Triangle.skip l (o true).last (o false).last).length < m.capacity := by
    rw [eq,List.length_append,List.length_cons] at room
    rw [List.length_cons]; omega
  rw [skip_snoc]
  cases test : (l.length != (o true).last && l.length != (o false).last) <;>
    cpp_eval [perItem,Source.body_63_46,outState,test,read,appendOne,space] <;> rfl

private theorem result_valid (hc : validRaw m.vars c) (hp : p ∈ c) (hq : q ∈ c)
    (i a b : Nat) :
    validRaw m.vars ((eraseVar i p ++ eraseVar i q) :: Triangle.skip c a b) := by
  intro xs hx x h
  rcases List.mem_cons.mp hx with rfl | hxs
  · rcases List.mem_append.mp h with hy|hy
    · exact hc p hp x (List.mem_filter.mp hy).1
    · exact hc q hq x (List.mem_filter.mp hy).1
  · obtain ⟨⟨z,k⟩,hz,rfl⟩ := List.mem_map.mp hxs
    exact hc z (List.mem_of_getElem? (List.mem_zipIdx_iff_getElem?.mp
      (List.mem_filter.mp hz).1)) x h

def entry (m : Config) (fuel : Nat) (t : Table) (i : Nat)
    (st : Env [("occurrences",.table),("c",.cnf),("f",.cnf),("b",.budget)] × Arena) :=
  unscope (unscope (Source.body_60_32.run (run m fuel) m (t.atSign i,i,st.1) st.2))

def resolution (c : Raw) (t : Table) (i : Nat) :=
  resolve c i (t.atSign i true).last (t.atSign i false).last

theorem resolve_run (hm : m.Valid) (hc : validRaw m.vars c)
    (room : 1 + 2 * weight c ≤ m.capacity) (ok : eligible t i = true)
    (pos : c[(t.atSign i true).last]? = some p)
    (neg : c[(t.atSign i false).last]? = some q) :
    entry m (fuel+2) t i (countState c f s t) =
      some (.ret (resolution c t i),countState c f s t) := by
  have hp := List.mem_of_getElem? pos
  have hq := List.mem_of_getElem? neg
  have psize := clause_le_weight hp
  have qsize := clause_le_weight hq
  have cap := length_le_weight c
  have len : c.length + 1 ≤ m.capacity := by omega
  have limit : c.length ≤ wordMax := by have := hm.headroom; omega
  have one : 1 ≤ m.capacity := hm.nonzero
  have lenE : (eraseVar i p).length ≤ p.length := List.length_filter_le _ _
  have first := erase_run (fuel:=fuel+1) (s:=s) (r:=[]) (o:=t.atSign i) (i:=i)
    (t:=t) (c:=c) (f:=f) hm (hc p hp) (by simp; omega)
  have second := erase_run (fuel:=fuel+1) (s:=s) (r:=eraseVar i p) (o:=t.atSign i) (i:=i)
    (t:=t) (c:=c) (f:=f) hm (hc q hq) (by omega)
  have rest := keep_run (fuel:=fuel+2) (s:=s) (r:=eraseVar i p ++ eraseVar i q)
    (o:=t.atSign i) (i:=i) (t:=t) (f:=f) len
  have cleanCall := clean_run (fuel:=fuel) (s:=s) hm
    (result_valid hc hp hq i (t.atSign i true).last (t.atSign i false).last)
    (by rw [List.length_cons]; have := skip_size c (t.atSign i true).last (t.atSign i false).last
        omega)
  unfold eligible at ok
  rw [entry]
  cpp_eval [Source.body_60_32,countState,ok,pos,neg,same_erase]
  erw [first]
  cpp_eval [eraseState,List.nil_append,neg,same_erase]
  erw [second]
  cpp_eval [eraseState,one,limit]
  erw [rest]
  cpp_eval [outState,cleanCall,resolution,resolve,pos,neg,Option.getD_some]

#print axioms resolve_run
end MUMUP.Native.Cpp
