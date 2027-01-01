import Certificate.Cpp.Substitute
import Certificate.Cpp.Search

namespace MUMUP.Native.Cpp
open Pair

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel : Nat} {f : Raw} {p q : RawClause}
  {x : Int} {e : Bool}

private def emit (e : Bool) (f : Raw) (ij : Nat × Nat) : Raw :=
  clean (substAll e ij.1 ij.2 f)

private theorem probe_step (hm : m.Valid) (hf : validRaw m.vars f)
    (room : f.length ≤ m.capacity) (hp : validClause m.vars p) (hx : validLit m.vars x) :
    SearchStep (emit e f) (probe e p q x) ((q,p,f,e,(),()),s)
      (perItem m (fuel+2) Source.body_44_68 x ((q,p,f,e,(),()),s)) := by
  have neg := negate_spec (valid_signed hm hx)
  cases test : (decide (x ≤ 0) || !has q (-x)) with
  | true =>
    right
    constructor
    · simp [probe,partner,test]
    · cpp_eval [perItem,Source.body_44_68,neg,has_run (fuel:=fuel+1),Int.natCast_zero,test]
  | false =>
    left
    have scan := best_run (fuel:=fuel+1) (s:=s) (q:=q) (f:=f) (e:=e) hm hx hp
    cpp_eval [perItem,Source.body_44_68,neg,has_run (fuel:=fuel+1),Int.natCast_zero,
      test,probe,partner]
    erw [scan]
    by_cases h : best e p q x = 0
    · cpp_eval [bestState,h,searchFlow]
      rfl
    · have hi := best_bound (e:=e) (q:=q) (x:=x) hp
      have writes := subst_run (fuel:=fuel+1) (e:=e) (p:=p) (q:=q) (s:=s) hm hf hx hi
      have done := clean_run (fuel:=fuel) (s:=s) hm (subst_valid hf h hi e x.natAbs)
        (by simpa [substAll] using room)
      cpp_eval [bestState,h,bne_iff_ne.mpr h,searchFlow]
      erw [writes]
      cpp_eval [substState,done,emit]

private theorem literals_run (hm : m.Valid) (hf : validRaw m.vars f)
    (room : f.length ≤ m.capacity) (hp : validClause m.vars p) :
    drive (perItem m (fuel+2) Source.body_44_68) p ((q,p,f,e,(),()),s) =
      some (searchFlow (emit e f) (p.findSome? (probe e p q)),(q,p,f,e,(),()),s) :=
  search_run (fun x hx => probe_step hm hf room hp (hp x hx))

private theorem inner_clauses (hm : m.Valid) (hf : validRaw m.vars f)
    (room : f.length ≤ m.capacity) (hp : validClause m.vars p) :
    drive (perItem m (fuel+2) Source.body_44_45) f ((p,f,e,(),()),s) =
      some (searchFlow (emit e f) (f.findSome? (fun q => p.findSome? (probe e p q))),
        (p,f,e,(),()),s) := by
  apply search_run
  intro q _
  left
  have loop := literals_run (fuel:=fuel) (q:=q) (s:=s) (e:=e) hm hf room hp
  cpp_eval [perItem,Source.body_44_45,check_run (fuel:=fuel+1)]
  erw [loop]
  rfl

private theorem outer_clauses (hm : m.Valid) (hf : validRaw m.vars f)
    (room : f.length ≤ m.capacity) :
    drive (perItem m (fuel+2) Source.body_44_25) f ((f,e,(),()),s) =
      some (searchFlow (emit e f) (selectPair e f),(f,e,(),()),s) := by
  unfold selectPair
  apply search_run
  intro p hp
  left
  have loop := inner_clauses (fuel:=fuel) (e:=e) (s:=s) hm hf room (hf p hp)
  cpp_eval [perItem,Source.body_44_25]
  erw [loop]
  rfl

theorem pair_run (hm : m.Valid) (hf : validRaw m.vars f) (room : f.length ≤ m.capacity)
    (e : Bool) : run m (fuel+3) .pair (f,e,(),()) s = some (Pair.reduce e f,s) := by
  have loop := outer_clauses (fuel:=fuel) (e:=e) (s:=s) hm hf room
  rw [enter (fuel:=fuel+2)]
  cpp_eval [Source.f_pair]
  erw [loop]
  unfold Pair.reduce
  cases selectPair e f <;> rfl

#print axioms pair_run
end MUMUP.Native.Cpp
