import Certificate.Reduction

namespace MUMUP.Native.Triangle
variable {n : Nat} {φ : CNF n} {i : Fin n} {p q : Clause n}

theorem split_clause (a : Assignment n) (i : Fin n) (v : Bool) (c : Clause n) :
    evalClause (setVariable a i v) c =
      (hasSignedLiteral c i v || evalClause a (removePivot c i)) := by
  rw [Bool.eq_iff_iff, Bool.or_eq_true, signed_iff]
  simp only [evalClause,List.any_eq_true,removePivot,List.mem_filter,bne_iff_ne]
  constructor
  · rintro ⟨⟨j,b⟩,hl,he⟩
    by_cases e : j = i
    · left; subst j
      cases b <;> cases v <;> first | exact hl | simp [evalLiteral,setVariable] at he
    · exact .inr ⟨⟨j,b⟩,⟨hl,e⟩,by simpa [evalLiteral,setVariable,e] using he⟩
  · rintro (h | ⟨l,⟨hl,hne⟩,he⟩)
    · exact ⟨⟨i,v⟩,h,by cases v <;> simp [evalLiteral,setVariable]⟩
    · exact ⟨l,hl,by simpa [evalLiteral,setVariable,hne] using he⟩

theorem partition (a : Assignment n)
    (hp : φ.filter (fun c => hasSignedLiteral c i true) = [p])
    (hq : φ.filter (fun c => hasSignedLiteral c i false) = [q]) :
    evalCNF a φ = (evalClause a p && evalClause a q && evalCNF a (unaffected φ i)) := by
  rw [Bool.eq_iff_iff]
  simp only [evalCNF,List.all_eq_true,Bool.and_eq_true]
  constructor
  · intro h
    have pp : p ∈ φ.filter (fun c => hasSignedLiteral c i true) := by rw [hp]; simp
    have qq : q ∈ φ.filter (fun c => hasSignedLiteral c i false) := by rw [hq]; simp
    exact ⟨⟨h p (List.mem_filter.mp pp).1,h q (List.mem_filter.mp qq).1⟩,
      fun c hc => h c (List.mem_filter.mp hc).1⟩
  · rintro ⟨⟨ap,aq⟩,ha⟩ c hc
    by_cases b : hasSignedLiteral c i true
    · have m : c ∈ φ.filter (fun d => hasSignedLiteral d i true) := List.mem_filter.mpr ⟨hc,b⟩
      rw [hp,List.mem_singleton] at m
      exact m.symm ▸ ap
    by_cases d : hasSignedLiteral c i false
    · have m : c ∈ φ.filter (fun d => hasSignedLiteral d i false) := List.mem_filter.mpr ⟨hc,d⟩
      rw [hq,List.mem_singleton] at m
      exact m.symm ▸ aq
    exact ha c (List.mem_filter.mpr ⟨hc,by simp [b,d]⟩)

theorem untouched (a : Assignment n) (φ : CNF n) (i : Fin n) (v : Bool) :
    evalCNF (setVariable a i v) (unaffected φ i) = evalCNF a (unaffected φ i) := by
  have h (c : Clause n) (hc : c ∈ unaffected φ i) :
      evalClause (setVariable a i v) c = evalClause a c := by
    have g := (List.mem_filter.mp hc).2
    simp at g
    have aux (b : Bool) : evalClause (setVariable a i b) c = evalClause a (removePivot c i) := by
      rw [split_clause]
      cases b <;> simp [g]
    exact (aux v).trans (by rw [←aux (a i), setVariableIdentity])
  rw [Bool.eq_iff_iff]
  simp only [evalCNF,List.all_eq_true]
  exact ⟨fun f c hc => (h c hc).symm.trans (f c hc), fun f c hc => (h c hc).trans (f c hc)⟩

theorem context (a : Assignment n) (v : Bool)
    (hp : (removeTautologies φ).filter (fun c => hasSignedLiteral c i true) = [p])
    (hq : (removeTautologies φ).filter (fun c => hasSignedLiteral c i false) = [q]) :
    evalCNF (setVariable a i v) (removeTautologies φ) =
    ((v || evalClause a (removePivot p i)) &&
      (!v || evalClause a (removePivot q i)) && evalCNF a (unaffected (removeTautologies φ) i)) := by
  have pp : p ∈ (removeTautologies φ).filter (fun c => hasSignedLiteral c i true) := by
    rw [hp]; simp
  have qq : q ∈ (removeTautologies φ).filter (fun c => hasSignedLiteral c i false) := by
    rw [hq]; simp
  obtain ⟨mp,ap⟩ := List.mem_filter.mp pp
  obtain ⟨mq,aq⟩ := List.mem_filter.mp qq
  have np : ¬hasSignedLiteral p i false := clean_disjoint mp i ap
  have nq : ¬hasSignedLiteral q i true := fun g => clean_disjoint mq i g aq
  rw [partition _ hp hq,untouched,split_clause,split_clause]
  cases v <;> simp [ap,aq,np,nq]

theorem resolve_logic (h : singleOccurrencePair (removeTautologies φ) i = true) :
    SAT (triangularReduce (removeTautologies φ) i) ↔ SAT (removeTautologies φ) := by
  simp only [singleOccurrencePair,Bool.and_eq_true,beq_iff_eq] at h
  obtain ⟨p,hp⟩ := List.length_eq_one_iff.mp h.1
  obtain ⟨q,hq⟩ := List.length_eq_one_iff.mp h.2
  simp only [triangularReduce,hp,hq,removeTautologiesSAT]
  let rest := unaffected (removeTautologies φ) i
  have hs (a : Assignment n) :
      evalCNF a ((removePivot p i ++ removePivot q i)::rest) = true ↔
      ∃ v : Bool, evalCNF (setVariable a i v) (removeTautologies φ) = true := by
    simp only [context a _ hp hq,triangularContextIdentity]
    simp [evalCNF,evalClause,rest,List.any_append]
  constructor
  · rintro ⟨a,ha⟩
    obtain ⟨v,hv⟩ := (hs a).mp ha
    exact (removeTautologiesSAT _).mp ⟨_,hv⟩
  · intro hsat
    obtain ⟨a,ha⟩ := (removeTautologiesSAT _).mpr hsat
    exact ⟨a,(hs a).mpr ⟨a i,by rw [setVariableIdentity]; exact ha⟩⟩

theorem triangle_sat (φ : CNF n) :
    SAT (automaticTriangularReduction φ) ↔ SAT φ := by
  simp only [automaticTriangularReduction]
  cases h : findTriangularVariable (removeTautologies φ) with
  | none => exact removeTautologiesSAT φ
  | some i => exact (resolve_logic (i:=i) (List.find?_some h)).trans (removeTautologiesSAT φ)

theorem pipeline_sound (φ : CNF n) : SAT (unifiedReduction φ) → SAT φ := by
  intro h
  exact automaticReductionSound φ (automaticEqualitySound _ ((triangle_sat _).mp h))

#print axioms triangle_sat
#print axioms pipeline_sound
end MUMUP.Native.Triangle
