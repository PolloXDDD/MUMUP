import Certificate.Cpp.Pair
import Certificate.Cpp.Triangle

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel : Nat}

/-- The two ordered substitutions cannot increase either the number of
    clauses or their combined length. The original build allowance thus
    covers all temporary vectors and occurrence counts in the reduction. -/
theorem reduction_run (hm : m.Valid) (φ : CNF m.vars)
    (room : buildCost φ ≤ m.capacity) :
    run m (fuel+4) .reduce (enc φ,(),()) s = some (enc (unifiedReduction φ),s) := by
  rw [←weight_enc] at room
  have w₁ := weight_pair false (enc φ)
  rw [Pair.reduce_complement] at w₁
  have w₂ := weight_pair true (enc (automaticComplementReduction φ))
  rw [Pair.reduce_equality] at w₂
  have first := pair_run (s:=s) (fuel:=fuel) hm (enc_valid φ)
    (by have := length_le_weight (enc φ); omega) false
  rw [Pair.reduce_complement] at first
  have second := pair_run (s:=s) (fuel:=fuel) hm (enc_valid (automaticComplementReduction φ))
    (by have := length_le_weight (enc (automaticComplementReduction φ)); omega) true
  rw [Pair.reduce_equality] at second
  have third := triangle_run (s:=s) (fuel:=fuel) hm
    (enc_valid (automaticEqualityReduction (automaticComplementReduction φ))) (by omega)
  rw [Triangle.triangle_spec] at third
  rw [enter (fuel:=fuel+3)]
  cpp_eval [Source.f_reduce,first,second,third,unifiedReduction]

#print axioms reduction_run
end MUMUP.Native.Cpp
