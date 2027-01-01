import Certificate.Cpp.Loops

namespace MUMUP.Native.Cpp

variable {n : Nat} {c : RawClause} {f : Raw} {m : Config}

def validClause (n : Nat) (c : RawClause) := ∀ x ∈ c, validLit n x

theorem clean_valid (h : validRaw n f) : validRaw n (clean f) :=
  fun c hc => h c (List.mem_filter.mp hc).1

/-- A convenient bound shared with the (unreduced) DAG builder. Each
    clause costs one unit plus its literal count. This is a sufficient
    bound on individual sizes, not a bound on total live bytes. -/
def weight (f : Raw) := (f.map List.length).sum + f.length

theorem weight_enc (φ : CNF n) : 1 + 2 * weight (enc φ) = buildCost φ := by
  simp [weight,enc,buildCost,size,List.map_map,Function.comp_def]

theorem length_le_weight (f : Raw) : f.length ≤ weight f := Nat.le_add_left _ _

theorem clause_le_weight (h : c ∈ f) : c.length ≤ weight f := by
  induction f with
  | nil => contradiction
  | cons a l ih =>
    simp only [weight,List.map_cons,List.sum_cons,List.length_cons]
    rcases List.mem_cons.mp h with rfl | h
    · omega
    · have := ih h; unfold weight at this; omega

theorem weight_cons (c : RawClause) (f : Raw) :
    weight (c::f) = weight f + c.length + 1 := by simp [weight]; omega

theorem weight_snoc (f : Raw) (c : RawClause) :
    weight (f++[c]) = weight f + c.length + 1 := by simp [weight]; omega

theorem weight_clean (f : Raw) : weight (clean f) ≤ weight f := by
  unfold clean
  induction f with
  | nil => exact Nat.le_refl _
  | cons c f ih =>
    rw [List.filter_cons,weight_cons]
    split
    · rw [weight_cons]; omega
    · omega

theorem weight_subst (e : Bool) (i j : Nat) (f : Raw) :
    weight (Pair.substAll e i j f) = weight f := by
  simp [weight,Pair.substAll,List.map_map,Function.comp_def]

theorem weight_pair (e : Bool) (f : Raw) : weight (Pair.reduce e f) ≤ weight f := by
  unfold Pair.reduce
  split
  · exact Nat.le_refl _
  · exact Nat.le_trans (weight_clean _) (Nat.le_of_eq (weight_subst ..))

/-- A filtered push loop. The state carries other, untouched locals.
    Checking even the skipped elements against the original size avoids
    any reliance on the number of elements eventually discarded. -/
theorem filter_run {α σ : Type} {r : Ty} {xs acc : List α} {test : α → Bool}
    {body : α → σ → Option (Flow r × σ)} {put : List α → σ}
    (room : acc.length + xs.length ≤ m.capacity)
    (step : ∀ x ∈ xs, ∀ a : List α, a.length < m.capacity →
      body x (put a) = some (.normal,put (if test x then a ++ [x] else a))) :
    drive body xs (put acc) = some (.normal,put (acc ++ xs.filter test)) := by
  induction xs generalizing acc with
  | nil => simp [drive]
  | cons x xs ih =>
    rw [List.length_cons] at room
    rw [drive,step x (by simp) acc (by omega)]
    have tail := fun y hy => step y (List.mem_cons_of_mem x hy)
    cases h : test x
    · simpa only [h,List.filter_cons,ite_false,Bool.false_eq_true,Option.bind_eq_bind,
        Option.bind_some] using ih (acc:=acc) (by omega) tail
    · simpa only [h,List.filter_cons,ite_true,Option.bind_eq_bind,Option.bind_some,
        List.append_assoc,List.singleton_append] using
        ih (acc:=acc++[x]) (by simp; omega) tail

end MUMUP.Native.Cpp
