import Certificate.Presence

namespace MUMUP.Native
variable {n : Nat}

/-- Predicate on one-based identifiers. Zero represents absence. -/
structure Minimum (P : Nat → Prop) (r : Nat) : Prop where
  member : r ≠ 0 → P r
  least : ∀ j, P j → 0 < r ∧ r ≤ j

namespace Minimum
variable {P Q : Nat → Prop} {r z : Nat}

theorem eq (a : Minimum P r) (b : Minimum P z) : r = z := by
  by_cases hr : r = 0
  · by_cases hz : z = 0
    · omega
    · have := a.least z (b.member hz); omega
  · obtain ⟨hp,hz⟩ := b.least r (a.member hr)
    have := a.least z (b.member (by omega)); omega

theorem congr (a : Minimum P r) (h : ∀ j, P j ↔ Q j) : Minimum Q r :=
  ⟨fun g => (h r).mp (a.member g),fun j p => a.least j ((h j).mpr p)⟩

theorem empty : Minimum (fun _ => False) 0 := by constructor <;> simp

def step (r z : Nat) : Nat := if z != 0 && (r == 0 || z < r) then z else r

theorem insert (a : Minimum P r) (z : Nat) :
    Minimum (fun j => P j ∨ (z ≠ 0 ∧ z = j)) (step r z) := by
  simp only [step,Bool.and_eq_true,Bool.or_eq_true,bne_iff_ne,beq_iff_eq,decide_eq_true_eq]
  split
  next h =>
    refine ⟨fun _ => .inr ⟨h.1,rfl⟩,?_⟩
    rintro j (hj|⟨_,rfl⟩)
    · have := a.least j hj; omega
    · omega
  next h =>
    refine ⟨fun hr => .inl (a.member hr),?_⟩
    rintro j (hj|⟨_,rfl⟩)
    · exact a.least j hj
    · omega

theorem foldAux {α : Type} (f : α → Nat) (l : List α) (a : Minimum P r) :
    Minimum (fun j => P j ∨ (j ≠ 0 ∧ ∃ x ∈ l, f x = j))
      (l.foldl (fun acc x => step acc (f x)) r) := by
  induction l generalizing P r with
  | nil => exact a.congr (by simp)
  | cons x xs ih =>
    apply (ih (a.insert (f x))).congr
    intro j; simp only [List.mem_cons]
    constructor
    · rintro ((hj|⟨hne,e⟩)|⟨hne,y,hy,e⟩)
      · exact .inl hj
      · exact .inr ⟨e ▸ hne,x,.inl rfl,e⟩
      · exact .inr ⟨hne,y,.inr hy,e⟩
    · rintro (hj|⟨hne,y,hmem,e⟩)
      · exact .inl (.inl hj)
      · rcases hmem with rfl|hy
        · exact .inl (.inr ⟨e.symm ▸ hne,e⟩)
        · exact .inr ⟨hne,y,hy,e⟩

theorem fold {α : Type} (f : α → Nat) (l : List α) :
    Minimum (fun j => j ≠ 0 ∧ ∃ x ∈ l, f x = j)
      (l.foldl (fun acc x => step acc (f x)) 0) :=
  (foldAux f l empty).congr (by simp)

def oneBased (o : Option (Fin n)) := (o.map (fun i => i.val+1)).getD 0

theorem fin (f : Fin n → Bool) :
    Minimum (fun r => ∃ j : Fin n, f j = true ∧ j.val+1 = r)
      (oneBased ((List.finRange n).find? f)) := by
  cases h : (List.finRange n).find? f with
  | none =>
    refine ⟨by simp [oneBased],?_⟩
    rintro r ⟨j,hj,_⟩
    exact False.elim (List.find?_eq_none.mp h j (List.mem_finRange _) hj)
  | some i =>
    obtain ⟨hi,k,hk,e,hn⟩ := List.find?_eq_some_iff_getElem.mp h
    refine ⟨fun _ => ⟨i,hi,rfl⟩,?_⟩
    rintro r ⟨j,hj,rfl⟩
    have hei : i.val = k := by rw [←e,List.getElem_finRange]; rfl
    refine ⟨Nat.succ_pos _,Nat.succ_le_succ ?_⟩
    apply Classical.byContradiction; intro hneg
    have ht := hn j.val (by omega)
    have he : (List.finRange n)[j.val]'(by simp) = j := by
      rw [List.getElem_finRange]; rfl
    simp [he,hj] at ht

end Minimum
end MUMUP.Native
