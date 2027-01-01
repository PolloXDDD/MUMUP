import Certificate.Cpp.Automation

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 4000000
variable {m : Config} {s : Arena} {fuel : Nat} {k : Key}

theorem intern_run (hs : s.Inv m.vars) (hk : k.valid m.vars s.len)
    (room : s.len < m.capacity) :
    run m (fuel+2) .intern (k,()) s = some (s.intern k) := by
  rw [enter (fuel:=fuel+1)]
  have hv : Key.valid m.vars k s.nodes.length = true := hk
  have sz : s.index.length = s.nodes.length := hs.sizes
  have space : s.nodes.length < m.capacity := room
  have findPush : (Arena.mk (s.nodes ++ [k]) s.index).find k = s.find k := rfl
  have after : (Arena.mk (s.nodes ++ [k]) ((k,s.nodes.length)::s.index)).find k =
      some s.nodes.length := by simp [Arena.find]
  have same : Key.eq k k = true := Key.eq_iff.mpr rfl
  cases hit : s.find k with
  | none =>
    have zero : ((0:Nat) != 0) = false := rfl
    cpp_eval [Source.f_intern,check_run (fuel:=fuel),valid_run (fuel:=fuel),hv,sz,
      require_ok (fuel:=fuel),Arena.intern,Iterator.read,appendOne,space,findPush,hit,
      after,zero,List.length_append,List.length_nil,List.length_cons]
    rfl
  | some i =>
    have atI := hs.reverse hit
    have bound : i < s.nodes.length := Arena.bound atI
    cpp_eval [Source.f_intern,check_run (fuel:=fuel),valid_run (fuel:=fuel),hv,sz,
      require_ok (fuel:=fuel),eq_run (fuel:=fuel),Arena.intern,Iterator.read,
      atI,hit,bound,same]

theorem constant_run (hs : s.Inv m.vars) (room : s.len < m.capacity) (b : Bool) :
    run m (fuel+3) .constant (b,()) s = some (s.constant b) := by
  rw [enter (fuel:=fuel+2)]
  have hi := intern_run (fuel:=fuel) hs (Key.con_valid b) room
  unfold Key.con at hi
  cpp_eval [Source.f_constant,hi]
  rfl

theorem atom_run (hm : m.Valid) (hs : s.Inv m.vars) (room : s.len < m.capacity)
    (x : Literal m.vars) :
    run m (fuel+3) .atom (lit x,()) s = some (s.atom (x.var.val+1) x.positive) := by
  rw [enter (fuel:=fuel+2)]
  have hi := intern_run (fuel:=fuel) hs (Key.atm_valid x) room
  unfold Key.atm at hi
  have hv := var_run (fuel:=fuel+1) (s:=s) (m:=m) (valid_signed hm (lit_valid x))
  cpp_eval [Source.f_atom,hv,lit_var,Int.natCast_zero,lit_pos,hi]
  rfl

#print axioms intern_run
end MUMUP.Native.Cpp
