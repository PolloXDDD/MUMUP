import Certificate.Pivot

namespace MUMUP.Native.Triangle
variable {n : Nat} {φ : CNF n} {i : Fin n} {b : Bool}

def lastRow (φ : CNF n) (i : Fin n) (b : Bool) :=
  ((tally (enc φ)).atSign (i.val+1) b).last

def onlyRow (φ : CNF n) (i : Fin n) (b : Bool) :=
  (φ.filter (fun c => hasSignedLiteral c i b)).length = 1

theorem single_row (h : onlyRow φ i b) :
    ∃ p : Clause n,
      φ.filter (fun c => hasSignedLiteral c i b) = [p] ∧
      rows (enc φ) (i.val+1) b = [(encC p,lastRow φ i b)] ∧
      (enc φ)[lastRow φ i b]? = some (encC p) := by
  obtain ⟨p,hp⟩ := List.length_eq_one_iff.mp h
  have hm := rows_map φ i b
  rw [hp] at hm
  have he := congrArg List.length hm
  simp only [List.length_map,enc_len,List.length_singleton] at he
  obtain ⟨⟨r,k⟩,hr⟩ := List.length_eq_one_iff.mp he
  rw [hr] at hm
  have hsame : r = encC p := (List.cons.inj hm).1
  subst r
  have hlast : lastRow φ i b = k := by rw [lastRow,tally_at,hr]; rfl
  refine ⟨p,hp,by rw [hlast]; exact hr,?_⟩
  rw [hlast]
  have mem : (encC p,k) ∈ rows (enc φ) (i.val+1) b := by simp [hr]
  exact List.mem_zipIdx_iff_getElem?.mp (List.mem_filter.mp mem).1

theorem single_row_iff (h : onlyRow φ i b) (z : RawClause × Nat)
    (hz : z ∈ (enc φ).zipIdx) :
    z.1.any (occurs (i.val+1) b) = true ↔ z.2 = lastRow φ i b := by
  obtain ⟨p,_,hr,hk⟩ := single_row h
  have hm : z.1.any (occurs (i.val+1) b) = true ↔ z ∈ rows (enc φ) (i.val+1) b :=
    ⟨fun hy => List.mem_filter.mpr ⟨hz,hy⟩, fun h => (List.mem_filter.mp h).2⟩
  rw [hm,hr,List.mem_singleton]
  constructor
  · intro he; rw [he]
  · intro he
    have e := List.mem_zipIdx_iff_getElem?.mp hz
    rw [he,hk] at e
    exact Prod.ext (Option.some.inj e.symm) he

def skip (f : Raw) (p q : Nat) :=
  (f.zipIdx.filter (fun z => z.2 != p && z.2 != q)).map Prod.fst

def unaffected (φ : CNF n) (i : Fin n) :=
  φ.filter (fun c => !hasSignedLiteral c i true && !hasSignedLiteral c i false)

theorem skip_spec (hp : onlyRow φ i true) (hq : onlyRow φ i false) :
    skip (enc φ) (lastRow φ i true) (lastRow φ i false) = enc (unaffected φ i) := by
  let test := fun c : RawClause =>
    !c.any (occurs (i.val+1) true) && !c.any (occurs (i.val+1) false)
  have h : skip (enc φ) (lastRow φ i true) (lastRow φ i false) = (enc φ).filter test := by
    unfold skip
    conv => rhs; rw [←List.zipIdx_map_fst 0 (enc φ),List.filter_map]
    apply congrArg (List.map Prod.fst)
    apply List.filter_congr
    intro z hz
    rw [Bool.eq_iff_iff]
    simp only [Function.comp_def,test,Bool.and_eq_true,bne_iff_ne,Bool.not_eq_true']
    have h1 := single_row_iff hp z hz
    have h2 := single_row_iff hq z hz
    grind
  rw [h,enc,List.filter_map]
  simp [test,Function.comp_def,occurs_enc,enc,unaffected]

def eraseVar (i : Nat) (p : RawClause) := p.filter (fun x => x.natAbs != i)

theorem erase_spec (i : Fin n) (p : Clause n) :
    eraseVar (i.val+1) (encC p) = encC (removePivot p i) := by
  rw [eraseVar,encC,List.filter_map]
  apply congrArg (List.map lit)
  apply List.filter_congr
  intro x _
  rw [Bool.eq_iff_iff]
  simp [Fin.ext_iff]

end MUMUP.Native.Triangle
