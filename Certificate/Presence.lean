import Certificate.Encoding

namespace MUMUP.Native
variable {n : Nat} {b : Bool} {i : Fin n} {l : Literal n} {c : Clause n}

def has (c : RawClause) (x : Int) := c.any (fun l => l == x)
def clean (f : Raw) := f.filter (fun c => !(c.any (fun x => has c (-x))))

def flip (x : Literal n) : Literal n := ⟨x.var,!x.positive⟩

theorem lit_flip (x : Literal n) : lit (flip x) = -lit x := by
  rcases x with ⟨i,_|_⟩ <;> simp [lit,flip]

theorem has_mem (c : RawClause) (x : Int) : has c x = true ↔ x ∈ c := by
  simp [has,List.any_eq_true]

theorem signed_iff : hasSignedLiteral c i b = true ↔ (⟨i,b⟩ : Literal n) ∈ c := by
  rw [hasSignedLiteral,List.any_eq_true]
  constructor
  · rintro ⟨⟨v,p⟩,h,e⟩
    simp at e
    obtain ⟨rfl,rfl⟩ := e
    exact h
  · exact fun h => ⟨_,h,by simp⟩

theorem has_enc (c : Clause n) (x : Literal n) :
    has (encC c) (lit x) = hasSignedLiteral c x.var x.positive := by
  rw [Bool.eq_iff_iff,has_mem,signed_iff]
  constructor
  · intro h
    obtain ⟨l,hl,e⟩ := List.mem_map.mp h
    exact lit_inj e ▸ hl
  · exact fun h => List.mem_map.mpr ⟨x,h,rfl⟩

theorem has_neg (c : Clause n) (x : Literal n) :
    has (encC c) (-lit x) = hasSignedLiteral c x.var (!x.positive) := by
  rw [←lit_flip,has_enc]; rfl

theorem clean_spec (φ : CNF n) :
    clean (enc φ) = enc (removeTautologies φ) := by
  simp [enc,clean,encC,List.filter_map,Function.comp_def,List.any_map]
  change List.map (fun c => c.map lit) (List.filter _ φ) = _
  apply congrArg (List.map _)
  apply List.filter_congr
  intro c _
  have he : (fun x : Literal n => has (encC c) (-lit x)) =
      (fun x : Literal n => hasSignedLiteral c x.var (!x.positive)) :=
    funext (has_neg c)
  exact congrArg (!·) (congrArg (fun g => c.any g) he)

theorem clean_mem_iff (φ : CNF n) :
    c ∈ removeTautologies φ ↔ c ∈ φ ∧ isTautologicalClause c = false := by
  simp [removeTautologies]

theorem clean_disjoint {φ : CNF n} (h : c ∈ removeTautologies φ)
    (i : Fin n) (hp : hasSignedLiteral c i true) (hq : hasSignedLiteral c i false) : False := by
  have hg := (clean_mem_iff φ).mp h |>.2
  exact List.any_eq_false.mp hg (⟨i,true⟩ : Literal n) (signed_iff.mp hp) hq

end MUMUP.Native
