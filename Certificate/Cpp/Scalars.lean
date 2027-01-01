import Certificate.Cpp.Tokens

namespace MUMUP.Native.Cpp

/-- Specialization to the program whose surface tokens were checked. -/
def run (m : Config) (fuel : Nat) : Dispatch := execute m Source.program fuel

variable {m : Config} {s : Arena} {fuel : Nat}

/-- One call unfolds, leaving subcalls opaque for modular proofs. -/
theorem enter (f : Fn) :
    run m (fuel+1) f = invoke m (run m fuel) (f:=f) (Source.program f) := by
  rw [run,execute]; rfl

theorem check_run : run m (fuel+1) .check () s = some ((),s) := by
  rw [enter]; rfl

theorem has_run (xs : RawClause) (x : Int) :
    run m (fuel+1) .has (xs,x,()) s = some (Native.has xs x,s) := by
  rw [enter]; rfl

theorem less_run (k l : Key) :
    run m (fuel+1) .less (k,l,()) s = some (Key.lt k l,s) := by
  rw [enter]; rfl

theorem require_ok : run m (fuel+1) .require (true,()) s = some ((),s) := by
  rw [enter]; rfl

theorem require_failed : run m (fuel+1) .require (false,()) s = none := by
  rw [enter]; rfl

theorem var_run {x : Int} (hx : signed x) :
    run m (fuel+1) .var (x,()) s = some (x.natAbs,s) := by
  rw [enter]
  simp only [Source.program,Source.f_var,invoke,Stmt.run,Term.run,Un.run,Bin.run,
    RHS.run,Loc.read,Nullary.run,embed,finish,Option.map_some,
    Option.bind_eq_bind,Option.bind_some,Option.pure_def,decide_eq_true_eq,negate_spec hx]
  have h := hx
  unfold signed litMax at h
  split
  next neg =>
    have neg' : x < 0 := neg
    have bound : (0 : Int) ≤ -x ∧ -x ≤ (wordMax : Int) := by unfold wordMax; omega
    have eq : (-x).toNat = x.natAbs := by omega
    simp only [Option.bind_some,ite_eq_left bound,eq]
    rfl
  next pos =>
    have pos' : ¬ x < 0 := pos
    have bound : 0 ≤ x ∧ x ≤ (wordMax : Int) := by unfold wordMax; omega
    have eq : x.toNat = x.natAbs := by omega
    simp only [Option.bind_some,ite_eq_left bound,eq]
    rfl

theorem eq_run (k l : Key) :
    run m (fuel+1) .eq (k,l,()) s = some (Key.eq k l,s) := by
  rw [enter]
  simp only [Source.program,Source.f_eq,invoke,Stmt.run,Term.run,Un.run,Bin.run,
    RHS.run,Loc.read,embed,finish,Option.map_some,Option.bind_eq_bind,Option.bind_some,Option.pure_def,Key.eq]
  cases k.tag == l.tag <;> cases k.a == l.a <;> rfl

theorem valid_run (k : Key) (id : Nat) :
    run m (fuel+1) .valid (k,id,()) s = some (Key.valid m.vars k id,s) := by
  rw [enter]
  rcases k with ⟨_ | _ | _ | _ | t,a,b⟩ <;>
    simp only [Source.program,Source.f_valid,invoke,Stmt.run,Term.run,Un.run,Bin.run,
     RHS.run,Loc.read,Nullary.run,embed,finish,Option.map_some,Option.bind_eq_bind,Option.bind_some,Option.pure_def,Key.valid,
     consumeBreak]
  · cases decide (a ≤ 1) <;> rfl
  · cases decide (1 ≤ a) <;> cases decide (a ≤ m.vars) <;> rfl
  · cases decide (a < id) <;> rfl
  · cases decide (a < id) <;> rfl

#print axioms var_run
#print axioms valid_run
end MUMUP.Native.Cpp
