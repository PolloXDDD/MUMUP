import Certificate.PairSearch

namespace MUMUP.Native.Pair
variable {n : Nat}

def replace (e : Bool) (i j : Nat) (x : Int) :=
  if x.natAbs = i then
    let v := (j : Int)
    let z := if x > 0 then v else -v
    if !e then -z else z
  else x

def substAll (e : Bool) (i j : Nat) (f : Raw) :=
  f.map (fun c => c.map (replace e i j))

def reduce (e : Bool) (f : Raw) : Raw :=
  match selectPair e f with
  | none => f
  | some (i,j) => clean (substAll e i j f)

theorem replace_spec (e : Bool) (x : Literal n) (i j : Fin n) :
    replace e (i.val+1) (j.val+1) (lit x) =
    lit (if e then substituteEqualityLiteral x i j else substituteComplementLiteral x i j) := by
  rw [replace,lit_var]
  by_cases h : x.var = i
  · cases e <;> cases hp : x.positive <;>
      simp [substituteEqualityLiteral,substituteComplementLiteral,h,lit,hp] <;> omega
  · have hn : x.var.val ≠ i.val := fun e => h (Fin.ext e)
    cases e <;> simp [substituteEqualityLiteral,substituteComplementLiteral,h,hn]

theorem subst_spec (e : Bool) (φ : CNF n) (i j : Fin n) :
    substAll e (i.val+1) (j.val+1) (enc φ) =
      enc (if e then substituteEqualityCNF φ i j else substituteComplementCNF φ i j) := by
  cases e <;>
    simp [substAll,enc,encC,substituteEqualityCNF,substituteComplementCNF,
      substituteComplementClause,List.map_map,Function.comp_def,replace_spec]

theorem reduce_complement (φ : CNF n) :
    reduce false (enc φ) = enc (automaticComplementReduction φ) := by
  rw [reduce,selectPair_spec,automaticComplementReduction]
  simp only [Bool.false_eq_true,↓reduceIte]
  cases findGlobalComplement φ with
  | none => rfl
  | some v =>
    rcases v with ⟨i,j⟩
    simp [pairId,subst_spec,clean_spec]

theorem reduce_equality (φ : CNF n) :
    reduce true (enc φ) = enc (automaticEqualityReduction φ) := by
  rw [reduce,selectPair_spec,automaticEqualityReduction]
  simp only [↓reduceIte]
  cases findGlobalEquality φ with
  | none => rfl
  | some v =>
    rcases v with ⟨i,j⟩
    simp [pairId,subst_spec,clean_spec]

#print axioms reduce_complement
#print axioms reduce_equality
end MUMUP.Native.Pair
