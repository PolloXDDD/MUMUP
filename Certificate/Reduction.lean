import Certificate.Pairs
import Certificate.Rows

namespace MUMUP.Native
variable {n : Nat}

namespace Triangle

def resolve (f : Raw) (i pi qi : Nat) :=
  let r := eraseVar i (f[pi]?.getD []) ++ eraseVar i (f[qi]?.getD [])
  clean (r :: skip f pi qi)

def stage (f : Raw) :=
  let t := tally f
  let i := pivot t
  if i = 0 then f
  else resolve f i (t.atSign i true).last (t.atSign i false).last

def triangle (f : Raw) := stage (clean f)

theorem resolve_spec (φ : CNF n) (i : Fin n) (h : singleOccurrencePair φ i = true) :
    resolve (enc φ) (i.val+1) (lastRow φ i true) (lastRow φ i false) =
      enc (triangularReduce φ i) := by
  simp only [singleOccurrencePair,Bool.and_eq_true,beq_iff_eq] at h
  obtain ⟨p,hp,_,gp⟩ := single_row h.1
  obtain ⟨q,hq,_,gq⟩ := single_row h.2
  simp only [resolve,gp,gq,Option.getD_some,erase_spec,skip_spec h.1 h.2]
  have he : encC (removePivot p i) ++ encC (removePivot q i) =
      encC (removePivot p i ++ removePivot q i) := by simp [encC]
  rw [he]
  change clean (enc ((removePivot p i ++ removePivot q i)::unaffected φ i)) = _
  rw [clean_spec]
  simp [triangularReduce,hp,hq,unaffected]

theorem stage_spec (φ : CNF n) :
    stage (enc φ) = enc (match findTriangularVariable φ with
      | none => φ
      | some i => triangularReduce φ i) := by
  simp only [stage,pivot_spec]
  cases h : findTriangularVariable φ with
  | none => rfl
  | some i =>
    simp only [Minimum.oneBased,Option.map_some,Option.getD_some,Nat.succ_ne_zero,↓reduceIte]
    exact resolve_spec φ i (List.find?_some h)

theorem triangle_spec (φ : CNF n) :
    triangle (enc φ) = enc (automaticTriangularReduction φ) := by
  rw [triangle,clean_spec,stage_spec]
  rfl

end Triangle

def reduce (f : Raw) := Triangle.triangle (Pair.reduce true (Pair.reduce false f))

theorem reduce_spec (φ : CNF n) : reduce (enc φ) = enc (unifiedReduction φ) := by
  rw [reduce,Pair.reduce_complement,Pair.reduce_equality,Triangle.triangle_spec]
  rfl

#print axioms reduce_spec
end MUMUP.Native
