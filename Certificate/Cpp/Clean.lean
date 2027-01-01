import Certificate.Cpp.Storage

namespace MUMUP.Native.Cpp

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel : Nat} {f r : Raw} {c xs : RawClause}

private def scanState (c : RawClause) (r f : Raw) (s : Arena) (taut : Bool) :=
  ((taut,c,r,f,(),()),s)

private theorem scan_run (hm : m.Valid) (hc : validClause m.vars xs) :
    drive (perItem m (fuel+1) Source.body_37_67) xs (scanState c r f s false) =
      some (.normal,scanState c r f s (xs.any (fun x => has c (-x)))) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have h := negate_spec (valid_signed hm (hc x (by simp)))
    have tail := ih (fun y hy => hc y (List.mem_cons_of_mem x hy))
    have step : perItem m (fuel+1) Source.body_37_67 x (scanState c r f s false) =
        some ((if has c (-x) then .brk else .normal),scanState c r f s (has c (-x))) := by
      cases b : has c (-x) <;>
        cpp_eval [perItem,scanState,Source.body_37_67,check_run (fuel:=fuel),
          has_run (fuel:=fuel),h,b]
    rw [drive,step,List.any_cons]
    cases has c (-x)
    · exact tail
    · rfl

private def cleanState (f : Raw) (s : Arena) (r : Raw) := ((r,f,(),()),s)

private theorem clean_step (hm : m.Valid) (hc : validClause m.vars c)
    (space : r.length < m.capacity) :
    perItem m (fuel+1) Source.body_37_34 c (cleanState f s r) =
      some (.normal,cleanState f s (if !(c.any (fun x => has c (-x))) then r++[c] else r)) := by
  have loop := scan_run (fuel:=fuel) (c:=c) (f:=f) (r:=r) (s:=s) hm hc
  cpp_eval [perItem,Source.body_37_34,cleanState]
  erw [loop]
  cases b : c.any (fun x => has c (-x)) <;>
    cpp_eval [scanState,appendOne,space,Bool.not_true,Bool.not_false]

theorem clean_run (hm : m.Valid) (hf : validRaw m.vars f) (room : f.length ≤ m.capacity) :
    run m (fuel+2) .clean (f,(),()) s = some (clean f,s) := by
  have loop := filter_run (m:=m) (xs:=f) (acc:=[]) (put:=cleanState f s)
    (body:=perItem m (fuel+1) Source.body_37_34)
    (test:=fun c => !(c.any (fun x => has c (-x)))) (by simpa using room)
    (fun c hc _ space => clean_step hm (hf c hc) space)
  rw [enter (fuel:=fuel+1)]
  cpp_eval [Source.f_clean]
  erw [loop]
  rfl

#print axioms clean_run
end MUMUP.Native.Cpp
