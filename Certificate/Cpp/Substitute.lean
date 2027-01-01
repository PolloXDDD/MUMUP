import Certificate.Cpp.Partner

namespace MUMUP.Native.Cpp
open Pair

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel j : Nat} {f : Raw} {p q : RawClause}
  {x y : Int} {e : Bool}

def substState (j : Nat) (x : Int) (q p : RawClause) (f : Raw) (e : Bool) (s : Arena) :=
  ((f,j,x,q,p,f,e,(),()),s)

/-- A writable range element is borrowed until the end of this body.
    Its new value is returned separately from the surrounding scope. -/
def writeOne {name : String} {g : Ctx} {r : Ty} (m : Config) (k : Nat)
    (body : Stmt ((name,.lit)::g) r) (y : Int) (st : Env g × Arena) :
    Option (Int × Env g × Arena) := do
  let (flow,(v,ρ),s) ← body.run (run m k) m (y,st.1) st.2
  match flow with
  | .normal => some (v,ρ,s)
  | _ => none

private theorem subst_step (hm : m.Valid) (hx : validLit m.vars x)
    (hy : validLit m.vars y) (hj : j ≤ m.vars) :
    writeOne m (fuel+1) Source.body_49_53 y (substState j x q p f e s) =
      some (Pair.replace e x.natAbs j y,substState j x q p f e s) := by
  have ix := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm hx)
  have iy := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm hy)
  have bound := Nat.le_trans hj hm.signed
  have plus := negate_spec (x:=(j:Int)) (by unfold signed; omega)
  have minus := negate_spec (x:=-(j:Int)) (by unfold signed; omega)
  cpp_eval [writeOne,Source.body_49_53,substState,ix,iy,check_run (fuel:=fuel),
    beq_iff_eq,Pair.replace,castLit,bound,Int.natCast_zero,decide_eq_true_eq,plus]
  split
  · cases e <;> split <;> cpp_eval [Bool.not_false,Bool.not_true,plus,minus]
  · rfl

theorem subst_run (hm : m.Valid) (hf : validRaw m.vars f) (hx : validLit m.vars x)
    (hj : j ≤ m.vars) :
    writeRange (writeRange (writeOne m (fuel+1) Source.body_49_53)) f
      (substState j x q p f e s) =
      some (substAll e x.natAbs j f,substState j x q p f e s) := by
  unfold substAll
  apply writeRange_map
  intro c hc
  apply writeRange_map
  intro y hy
  exact subst_step hm hx (hf c hc y hy) hj

theorem subst_valid (hf : validRaw m.vars f) (lo : j ≠ 0) (hi : j ≤ m.vars)
    (e : Bool) (i : Nat) : validRaw m.vars (substAll e i j f) := by
  intro c hc y hy
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hc
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
  unfold Pair.replace
  split
  · cases e <;> split <;> simp [validLit] <;> omega
  · exact hf a ha x hx

#print axioms subst_run
end MUMUP.Native.Cpp
