import Certificate.Cpp.Intern

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 4000000
variable {m : Config} {s : Arena} {fuel p q : Nat}

def tag (o : Bool) : Nat := if o then 3 else 2

theorem tag_three (o : Bool) : (tag o == 3) = o := by cases o <;> rfl

theorem tag_ok (o : Bool) : ((tag o == 2) || o) = true := by cases o <;> rfl

theorem node_read (hp : p < s.len) : s.nodes[p]? = some (s.node p) := by
  simp [Arena.node,List.getElem?_eq_getElem (l:=s.nodes) hp]

theorem smart_run (hs : s.Inv m.vars) (room : s.len < m.capacity)
    (hp : p < s.len) (hq : q < s.len) (o : Bool) :
    run m (fuel+3) .smart (tag o,p,q,()) s = some (s.smart o p q) := by
  rw [enter (fuel:=fuel+2)]
  have hi : run m (fuel+2) .intern (⟨tag o,p,q⟩,()) s = some (s.intern (.bin o p q)) :=
    intern_run (fuel:=fuel) hs (Key.bin_valid hp hq) room
  cpp_eval [Source.f_smart,hi,node_read hp,node_read hq,tag_three,tag_ok,require_ok (fuel:=fuel+1),
    Arena.smart]
  split
  · rfl
  · cpp_eval [hi]
    split
    · rfl
    · cpp_eval [hi]
      split
      · rfl
      · cpp_eval [hi]
        split
        · rfl
        · cpp_eval [hi]

theorem compressed_run (hs : s.Inv m.vars) (room : s.len < m.capacity)
    (hp : p < s.len) (hq : q < s.len) (o : Bool) :
    run m (fuel+4) .compressed (tag o,p,q,()) s = some (s.compressed o p q) := by
  rw [enter (fuel:=fuel+3)]
  have hi := smart_run (fuel:=fuel) hs room hp hq o
  have hc := constant_run (fuel:=fuel) hs room o
  cpp_eval [Source.f_compressed,hi,hc,node_read hp,node_read hq,tag_three,check_run (fuel:=fuel+2),
    Arena.compressed]
  simp only [beq_iff_eq (a:=p) (b:=q)]
  split
  · rfl
  · cases h : Arena.opposite (s.node p) (s.node q) <;>
      unfold Arena.opposite at h <;>
      cpp_eval [hi,hc,node_read hp,node_read hq,tag_three,h]

#print axioms smart_run
#print axioms compressed_run
end MUMUP.Native.Cpp
