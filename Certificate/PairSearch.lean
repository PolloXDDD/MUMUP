import Certificate.Partners

namespace MUMUP.Native.Pair

variable {n : Nat} {α β γ : Type}

abbrev Early (β : Type) := Option (Option β) × Unit

def stop (z : Option β) : Early β := (z.map some,())

def resumeLoop (z : Early β) : ForInStep (Early β) :=
  Break.runK z.1 (fun _ => .yield (none,())) (fun r => .done (some r,()))

def loop (l : List α) (body : α → ForInStep (Early β)) : Early β :=
  forIn (m := Id) l (none,()) (fun x _ => body x)

def finish (z : Early β) : Option β :=
  Break.runK z.1 (fun _ => none) (fun r => r)

@[simp] theorem finish_stop (o : Option β) : finish (stop o) = o := by
  cases o <;> rfl

theorem loop_spec {l : List α} {g : α → Option β} {b : α → ForInStep (Early β)}
    (h : ∀ x ∈ l, b x = resumeLoop (stop (g x))) :
    loop l b = stop (l.findSome? g) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have hb := h a (by simp)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    unfold loop
    rw [List.forIn_cons,List.findSome?_cons]
    simp only [hb]
    cases g a
    · exact ht
    · rfl

def attempt (e : Bool) (p q : Clause n) (x : Literal n) :=
  (chosen e p q x).map (fun j => (x.var,j))

def test (e : Bool) (p q : Clause n) (x : Literal n) : ForInStep (Early (Fin n × Fin n)) :=
  if x.positive then
    match (List.finRange n).find? (condition e p q x.var) with
    | some j => .done (some (some (x.var,j)),())
    | none => .yield (none,())
  else .yield (none,())

def findPair (e : Bool) (φ : CNF n) :=
  φ.findSome? (fun p => φ.findSome? (fun q => p.findSome? (attempt e p q)))

theorem findPair_spec (e : Bool) (φ : CNF n) :
    (if e then findGlobalEquality φ else findGlobalComplement φ) = findPair e φ := by
  have H : (if e then findGlobalEquality φ else findGlobalComplement φ) =
      finish (loop φ (fun p => resumeLoop (loop φ (fun q =>
        resumeLoop (loop p (test e p q)))))) := by
    cases e <;> rfl
  rw [H,←finish_stop (findPair e φ)]
  apply congrArg finish
  apply loop_spec; intro p _
  apply congrArg resumeLoop
  apply loop_spec; intro q _
  apply congrArg resumeLoop
  apply loop_spec; intro l _
  unfold test attempt chosen
  cases l.positive
  · rfl
  · cases (List.finRange n).find? (condition e p q l.var) <;> rfl

theorem findSome_transport {l : List α} {g : α → Option β} {k : α → Option γ}
    (f : β → γ) (h : ∀ x ∈ l, k x = (g x).map f) :
    l.findSome? k = (l.findSome? g).map f := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.findSome?_cons,List.findSome?_cons,h a (by simp)]
    cases g a with
    | none => exact ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    | some _ => rfl

def probe (e : Bool) (p q : RawClause) (x : Int) : Option (Nat × Nat) :=
  let z := partner e p q x
  if z = 0 then none else some (x.natAbs,z)

def selectPair (e : Bool) (f : Raw) :=
  f.findSome? (fun p => f.findSome? (fun q => p.findSome? (probe e p q)))

def pairId (p : Fin n × Fin n) := (p.1.val+1,p.2.val+1)

theorem selectPair_spec (e : Bool) (φ : CNF n) :
    selectPair e (enc φ) =
      (if e then findGlobalEquality φ else findGlobalComplement φ).map pairId := by
  rw [findPair_spec]
  simp only [selectPair,enc,List.findSome?_map,findPair,Function.comp_def]
  apply findSome_transport
  intro p _
  apply findSome_transport
  intro q _
  rw [encC,List.findSome?_map]
  apply findSome_transport
  intro x hx
  change probe e (encC p) (encC q) (lit x) = _
  rw [probe,partner_spec hx,lit_var,attempt]
  cases chosen e p q x <;> rfl

#print axioms selectPair_spec

end MUMUP.Native.Pair
