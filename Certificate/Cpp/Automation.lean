import Certificate.Cpp.Scalars

namespace MUMUP.Native.Cpp

theorem and_pure (a b : Bool) (s : Arena) :
    (if a then some (b,s) else some (false,s)) = some (a && b,s) := by
  cases a <;> rfl

theorem or_pure (a b : Bool) (s : Arena) :
    (if a then some (true,s) else some (b,s)) = some (a || b,s) := by
  cases a <;> rfl

theorem ite_pure {α : Type} (a : Bool) (b c : α) (s : Arena) :
    (if a then some (b,s) else some (c,s)) = some ((if a then b else c),s) := by
  cases a <;> rfl

/-- Symbolic evaluation uses only the defining equations and the proved
    contracts supplied at the call site. Named loop bodies remain opaque. -/
macro "cpp_eval" "[" xs:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| simp only [Source.program,invoke,Stmt.run,Term.run,Un.run,Bin.run,
    RHS.run,Mut.run,Actual.run,Range.run,Loc.read,Loc.put,Nullary.run,embed,finish,unscope,
    consumeBreak,Option.map_some,Option.bind_eq_bind,Option.bind_some,Option.pure_def,
    and_pure,or_pure,Bool.false_and,Bool.true_and,Bool.false_or,Bool.true_or,ite_true,ite_false,Bool.false_eq_true,beq_self_eq_true,
    Option.isSome_some,Option.isSome_none,decide_true,decide_false,$xs,*])

end MUMUP.Native.Cpp
