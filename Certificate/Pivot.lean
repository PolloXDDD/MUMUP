import Certificate.Occurrences

namespace MUMUP.Native.Triangle
variable {n : Nat} {φ : CNF n} {i : Fin n} {b : Bool}

def cmp (i j : Nat) := decide (i ≤ j)

theorem ordered (l : List Nat) : (l.mergeSort cmp).Pairwise (· ≤ ·) := by
  have h := List.pairwise_mergeSort (le := cmp)
    (by simp [cmp]; omega) (by simp [cmp]; omega) l
  simpa [cmp] using h

theorem first_min {l : List Nat} (h : l.Pairwise (· ≤ ·)) (g : ∀ i ∈ l, 0 < i)
    (f : Nat → Bool) :
    Minimum (fun j => j ∈ l ∧ f j = true) ((l.find? f).getD 0) := by
  cases e : l.find? f with
  | none =>
    exact ⟨by simp,fun j ⟨hj,hf⟩ => False.elim (List.find?_eq_none.mp e _ hj hf)⟩
  | some i =>
    obtain ⟨hi,a,c,rfl,hprev⟩ := List.find?_eq_some_iff_append.mp e
    have mem : i ∈ a ++ i::c := by simp
    refine ⟨fun _ => ⟨mem,hi⟩,?_⟩
    rintro j ⟨hj,hf⟩
    refine ⟨g _ mem,?_⟩
    rcases List.mem_append.mp hj with ha|hc
    · have := hprev j ha; simp [hf] at this
    rcases List.mem_cons.mp hc with rfl|hc
    · exact Nat.le_refl _
    · exact (List.pairwise_cons.mp (List.pairwise_append.mp h).2.1).1 _ hc

theorem occurs_enc (i : Fin n) (b : Bool) (c : Clause n) :
    (encC c).any (occurs (i.val+1) b) = hasSignedLiteral c i b := by
  simp only [encC,List.any_map,hasSignedLiteral,Function.comp_def]
  apply congrArg (fun g => c.any g)
  funext l
  rw [occurs,lit_var,lit_pos]
  rw [Bool.eq_iff_iff]
  simp [Fin.ext_iff]

theorem rows_map (φ : CNF n) (i : Fin n) (b : Bool) :
    (rows (enc φ) (i.val+1) b).map Prod.fst =
      enc (φ.filter (fun c => hasSignedLiteral c i b)) := by
  have h (f : Raw) :
      (rows f (i.val+1) b).map Prod.fst =
        f.filter (fun c => c.any (occurs (i.val+1) b)) := by
    have e := List.filter_map (l := f.zipIdx) (f:=Prod.fst)
      (p := fun c => c.any (occurs (i.val+1) b))
    rw [List.zipIdx_map_fst] at e
    exact e.symm
  rw [h,enc,List.filter_map]
  simp [enc,Function.comp_def,occurs_enc]

theorem count_spec (φ : CNF n) (i : Fin n) (b : Bool) :
    ((tally (enc φ)).atSign (i.val+1) b).count =
      (φ.filter (fun c => hasSignedLiteral c i b)).length := by
  rw [tally_at]
  have h := congrArg List.length (rows_map φ i b)
  simp only [List.length_map,enc_len] at h
  exact h

def eligible (t : Table) (i : Nat) :=
  (t.atSign i true).count == 1 && (t.atSign i false).count == 1

def pivot (t : Table) := ((t.keys.mergeSort cmp).find? (eligible t)).getD 0

theorem eligible_spec (φ : CNF n) (i : Fin n) :
    eligible (tally (enc φ)) (i.val+1) = singleOccurrencePair φ i := by
  simp [eligible,count_spec,singleOccurrencePair]

theorem pivot_spec (φ : CNF n) :
    pivot (tally (enc φ)) = Minimum.oneBased (findTriangularVariable φ) := by
  apply Minimum.eq _ (Minimum.fin _)
  unfold pivot
  have bounds := fun j (h : j ∈ (tally (enc φ)).keys.mergeSort cmp) =>
    valid_key (enc_valid φ) (List.mem_mergeSort.mp h)
  apply (first_min (ordered _) (fun i h => (bounds i h).1) _).congr
  intro j
  constructor
  · rintro ⟨hm,hq⟩
    have hb := bounds j hm
    let i : Fin n := ⟨j-1,by omega⟩
    have hi : i.val + 1 = j := by dsimp [i]; omega
    exact ⟨i,by rw [←eligible_spec,hi]; exact hq,hi⟩
  · rintro ⟨i,hi,rfl⟩
    rw [←eligible_spec] at hi
    refine ⟨List.mem_mergeSort.mpr ?_,hi⟩
    simp only [eligible,Bool.and_eq_true,beq_iff_eq] at hi
    exact present_key hi.1

#print axioms pivot_spec
end MUMUP.Native.Triangle
