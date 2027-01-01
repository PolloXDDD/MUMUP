import Certificate.Minimum

namespace MUMUP.Native.Pair
open Minimum
variable {n : Nat} {p q : Clause n} {x : Literal n} {e : Bool}

def candidate (e : Bool) (q : RawClause) (x y : Int) :=
  y.natAbs != x.natAbs && (if e then decide (y < 0) else decide (y > 0)) && has q (-y)

def proposal (e : Bool) (q : RawClause) (x y : Int) :=
  if candidate e q x y then y.natAbs else 0

def best (e : Bool) (p q : RawClause) (x : Int) :=
  p.foldl (fun r y => Minimum.step r (proposal e q x y)) 0

def partner (e : Bool) (p q : RawClause) (x : Int) :=
  if x ≤ 0 || !has q (-x) then 0 else best e p q x

def condition (e : Bool) (p q : Clause n) (i j : Fin n) :=
  i != j && hasSignedLiteral p i true && hasSignedLiteral q i false &&
  hasSignedLiteral p j (!e) && hasSignedLiteral q j e

def chosen (e : Bool) (p q : Clause n) (x : Literal n) : Option (Fin n) :=
  if x.positive then (List.finRange n).find? (condition e p q x.var) else none

theorem candidate_spec (q : Clause n) (x y : Literal n) (e : Bool) :
    candidate e (encC q) (lit x) (lit y) = true ↔
      x.var ≠ y.var ∧ y.positive = !e ∧ hasSignedLiteral q y.var e = true := by
  have hv : (y.var.val+1 ≠ x.var.val+1) ↔ x.var ≠ y.var := by omega
  rw [candidate,lit_var,lit_var,has_neg,lit_neg,lit_pos]
  rcases y with ⟨i, _|_⟩ <;> cases e <;> simp only [Bool.and_eq_true, bne_iff_ne, hv] <;> simp

theorem best_spec (hp : hasSignedLiteral p x.var true)
    (hq : hasSignedLiteral q x.var false) (e : Bool) :
    best e (encC p) (encC q) (lit x) =
      oneBased ((List.finRange n).find? (condition e p q x.var)) := by
  apply Minimum.eq _ (Minimum.fin _)
  unfold best
  apply (Minimum.fold _ _).congr
  intro j
  constructor
  · rintro ⟨hn,z,hz,hg⟩
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hz
    unfold proposal at hg
    split at hg
    next hm =>
      obtain ⟨hne,hpol,hmem⟩ := (candidate_spec q x y e).mp hm
      have hpy : hasSignedLiteral p y.var (!e) := by
        rw [signed_iff,←hpol]; exact hy
      exact ⟨y.var,by simp [condition, hp,hq,hne,hpy,hmem],by rw [← hg,lit_var]⟩
    next => exact False.elim (hn hg.symm)
  · rintro ⟨v,hc,rfl⟩
    simp only [condition,hp,hq,Bool.and_eq_true,bne_iff_ne] at hc
    have hm := (candidate_spec q x (⟨v,!e⟩ : Literal n) e).mpr
      ⟨hc.1.1.1.1,rfl,hc.2⟩
    exact ⟨Nat.succ_ne_zero _, _, List.mem_map.mpr ⟨_, signed_iff.mp hc.1.2,rfl⟩,
      by rw [proposal,ite_eq_left hm,lit_var]⟩

theorem partner_spec (hx : x ∈ p) (q : Clause n) (e : Bool) :
    partner e (encC p) (encC q) (lit x) = oneBased (chosen e p q x) := by
  have he : decide (lit x ≤ 0) = !x.positive := by
    rcases x with ⟨v,_|_⟩ <;> simp [lit] <;> omega
  simp only [partner,he,has_neg,chosen]
  cases hl : x.positive
  · rfl
  · have hp : hasSignedLiteral p x.var true := by rw [signed_iff,←hl]; exact hx
    cases hq : hasSignedLiteral q x.var false
    · have h : (List.finRange n).find? (condition e p q x.var) = none := by
        apply List.find?_eq_none.mpr
        intro j _; simp [condition,hq]
      simp [hq,h,oneBased]
    · simpa [hq] using best_spec hp hq e

end MUMUP.Native.Pair
