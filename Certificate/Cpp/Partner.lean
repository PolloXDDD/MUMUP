import Certificate.Cpp.Clean

namespace MUMUP.Native.Cpp
open Pair

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel z : Nat} {f : Raw} {p q xs : RawClause}
  {x y : Int} {e : Bool}

def bestState (x : Int) (q p : RawClause) (f : Raw) (e : Bool) (s : Arena) (z : Nat) :=
  ((z,x,q,p,f,e,(),()),s)

/-- Zero is a sentinel, never the magnitude of a valid signed literal. -/
private theorem update_best (h : y ≠ 0) :
    Minimum.step z (proposal e q x y) =
      if candidate e q x y && (z == 0 || y.natAbs < z) then y.natAbs else z := by
  have hn : (y.natAbs != 0) = true := bne_iff_ne.mpr (by omega)
  cases hc : candidate e q x y <;> simp [proposal,Minimum.step,hc,hn]

private theorem partner_step (hm : m.Valid) (hx : validLit m.vars x) (hy : validLit m.vars y) :
    perItem m (fuel+1) Source.body_47_21 y (bestState x q p f e s z) =
      some (.normal,bestState x q p f e s (Minimum.step z (proposal e q x y))) := by
  have ix := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm hx)
  have iy := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm hy)
  rw [update_best hy.1]
  cases e <;> cpp_eval [perItem,bestState,Source.body_47_21,ix,iy,negate_spec (valid_signed hm hy),
    check_run (fuel:=fuel),has_run (fuel:=fuel),candidate,Int.natCast_zero] <;>
  split <;> rfl

private theorem candidates_run (hm : m.Valid) (hx : validLit m.vars x)
    (hs : validClause m.vars xs) :
    drive (perItem m (fuel+1) Source.body_47_21) xs (bestState x q p f e s z) =
      some (.normal,bestState x q p f e s
        (xs.foldl (fun acc y => Minimum.step acc (proposal e q x y)) z)) := by
  induction xs generalizing z with
  | nil => rfl
  | cons y ys ih =>
    rw [drive,partner_step hm hx (hs y (by simp))]
    exact ih (fun a ha => hs a (List.mem_cons_of_mem y ha))

theorem best_run (hm : m.Valid) (hx : validLit m.vars x) (hp : validClause m.vars p) :
    drive (perItem m (fuel+1) Source.body_47_21) p (bestState x q p f e s 0) =
      some (.normal,bestState x q p f e s (best e p q x)) :=
  candidates_run hm hx hp

theorem best_bound (hp : validClause m.vars p) : best e p q x ≤ m.vars := by
  by_cases h : best e p q x = 0
  · omega
  obtain ⟨_,y,hy,he⟩ := (Minimum.fold (proposal e q x) p).member h
  rw [best,←he]
  unfold proposal
  split
  · exact (hp y hy).2
  · exact Nat.zero_le _

end MUMUP.Native.Cpp
