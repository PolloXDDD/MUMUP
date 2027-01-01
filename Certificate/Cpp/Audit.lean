import Certificate.Cpp.Combine
import Certificate.Cpp.Loops

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel i : Nat}

theorem Config.Valid.vars_lt (hm : m.Valid) : m.vars < wordMax :=
  Nat.lt_of_le_of_lt hm.signed (by decide)

private theorem audit_step (hs : s.Inv m.vars) (hi : i < s.len) :
    perItem m (fuel+1) Source.body_137_39 i ((),s) = some (.normal,(),s) := by
  have hk := node_read hi
  have hv := hs.valid hk
  have hf := hs.forward hk
  cpp_eval [perItem,Source.body_137_39,hk,valid_run (fuel:=fuel),hv,
    require_ok (fuel:=fuel),hf,Iterator.read,eq_self]

/-- Every require in the full scan succeeds, including the lookup of the
    last node. The half-open loop is safe even for an empty arena. -/
theorem invariant_run (hs : s.Inv m.vars) (bound : s.len ≤ wordMax) :
    run m (fuel+2) .invariant () s = some ((),s) := by
  have loop := drive_stable (xs:=List.range s.nodes.length) (s:=((),s))
    (b:=perItem m (fuel+1) Source.body_137_39)
    (fun _ hi => audit_step hs (List.mem_range.mp hi))
  have sz : s.index.length = s.nodes.length := hs.sizes
  have lim : s.nodes.length ≤ wordMax := bound
  rw [enter (fuel:=fuel+1)]
  cpp_eval [Source.f_invariant,sz,lim,require_ok (fuel:=fuel)]
  erw [loop]
  rfl

#print axioms invariant_run
end MUMUP.Native.Cpp
