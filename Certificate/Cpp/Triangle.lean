import Certificate.Cpp.Resolve
import Certificate.Cpp.Search

namespace MUMUP.Native.Cpp
open Triangle

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
set_option linter.unusedSimpArgs false

variable {m : Config} {s : Arena} {fuel i : Nat} {f c : Raw} {b : Bool}

private theorem read_hit (h : ((tally c).atSign i b).count = 1) :
    ∃ p, c[((tally c).atSign i b).last]? = some p := by
  rw [tally_at] at h ⊢
  have len : (rows c i b).length = 1 := h
  have idx := last_lt (f:=c) (i:=i) (b:=b) (by omega)
  exact ⟨_,List.getElem?_eq_getElem idx⟩

private theorem entries_run (hm : m.Valid) (hc : validRaw m.vars c)
    (room : 1 + 2 * weight c ≤ m.capacity) (ks : List Nat) :
    drive (entry m (fuel+2) (tally c)) ks (countState c f s (tally c)) =
      some (searchFlow (resolution c (tally c)) (ks.find? (eligible (tally c))),
        countState c f s (tally c)) := by
  induction ks with
  | nil => rfl
  | cons i ks ih =>
    rw [drive,List.find?_cons]
    cases ok : eligible (tally c) i with
    | false =>
      have step : entry m (fuel+2) (tally c) i (countState c f s (tally c)) =
          some (.normal,countState c f s (tally c)) := by
        unfold eligible at ok
        cpp_eval [entry,Source.body_60_32,countState,ok]
      rw [step]
      exact ih
    | true =>
      have h := ok
      simp only [eligible,Bool.and_eq_true,beq_iff_eq] at h
      obtain ⟨p,hp⟩ := read_hit h.1
      obtain ⟨q,hq⟩ := read_hit h.2
      rw [resolve_run hm hc room ok hp hq]
      rfl

theorem triangle_run (hm : m.Valid) (hf : validRaw m.vars f)
    (room : 1 + 2 * weight f ≤ m.capacity) :
    run m (fuel+3) .triangle (f,(),()) s = some (triangle f,s) := by
  have cap := weight_clean f
  have hc := clean_valid hf
  have hsize := length_le_weight (clean f)
  have limit : (clean f).length ≤ wordMax := by have := hm.headroom; omega
  have start := clean_run (s:=s) (fuel:=fuel) hm hf (by have := length_le_weight f; omega)
  have count := count_run (fuel:=fuel+1) (f:=f) (s:=s) hm hc (by omega)
  have scan := entries_run (fuel:=fuel) (f:=f) (s:=s) hm hc (by omega)
    ((tally (clean f)).keys.mergeSort cmp)
  rw [enter (fuel:=fuel+2)]
  cpp_eval [Source.f_triangle,start,limit]
  erw [count]
  cpp_eval [countState]
  erw [scan]
  unfold triangle stage pivot
  dsimp only
  cases hit : ((tally (clean f)).keys.mergeSort cmp).find? (eligible (tally (clean f))) with
  | none => rfl
  | some i =>
    have pos := (valid_key hc (List.mem_mergeSort.mp (List.mem_of_find?_eq_some hit))).1
    have ne := Nat.ne_of_gt pos
    cpp_eval [searchFlow,countState,Option.getD_some,ne,resolution]

#print axioms triangle_run
end MUMUP.Native.Cpp
