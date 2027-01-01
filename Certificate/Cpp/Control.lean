import Certificate.Cpp.Expression

namespace MUMUP.Native.Cpp

variable {r t : Ty} {g : Ctx} {α σ : Type}

/-- All flows of a structured iteration. Body and increment belong to the
    same iteration. Only break is consumed. A return leaves the whole nest. -/
def drive (body : α → σ → Option (Flow r × σ)) :
    List α → σ → Option (Flow r × σ)
  | [], state => some (.normal,state)
  | x::xs, state => do
    let (ctl,h) ← body x state
    match ctl with
    | .brk => some (.normal,h)
    | .ret a => some (.ret a,h)
    | .cont | .normal => drive body xs h

def repeatWhile (cond : σ → Option (Bool × σ)) (body : σ → Option (Flow r × σ))
    (state : σ) : Option (Flow r × σ) := do
  let (go,h) ← cond state
  if go then
    let (ctl,s) ← body h
    match ctl with
    | .brk => some (.normal,s)
    | .ret a => some (.ret a,s)
    | .cont | .normal => repeatWhile cond body s
  else some (.normal,h)
partial_fixpoint

/-- Writable ranges visit subobjects left to right. Each body borrows one
    existing element and returns its replacement, never changing the extent. -/
def writeRange (body : α → σ → Option (α × σ)) :
    List α → σ → Option (List α × σ)
  | [], s => some ([],s)
  | x::xs, s => do
    let (y,s) ← body x s
    let (ys,s) ← writeRange body xs s
    return (y::ys,s)

theorem writeRange_map {body : α → σ → Option (α × σ)} {ls : List α} {s : σ} {f : α → α}
    (h : ∀ x ∈ ls, body x s = some (f x,s)) :
    writeRange body ls s = some (ls.map f,s) := by
  induction ls with
  | nil => rfl
  | cons x xs ih =>
    rw [writeRange,h x (by simp)]
    simp [ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

inductive Range (g : Ctx) : Ty → Type
  | clauses (xs : Term g .cnf) : Range g .clause
  | literals (xs : Term g .clause) : Range g .lit
  | revClauses (xs : Term g .cnf) : Range g .clause
  | revLits (xs : Term g .clause) : Range g .lit
  | below (bound : Term g .num) : Range g .num
  | through (fromOne : Bool) (bound : Term g .num) : Range g .num

def Range.run (d : Dispatch) (m : Config) (ρ : Env g) (s : Arena) {t : Ty} :
    Range g t → Option (List t.Val × Arena)
  | .clauses xs | .literals xs => xs.run d m ρ s
  | .revClauses xs | .revLits xs => do
    let (v,s) ← xs.run d m ρ s
    return (v.reverse,s)
  | .below n => do
    let (v,s) ← n.run d m ρ s
    if v ≤ wordMax then return (List.range v,s) else none
  | .through one n => do
    let (v,s) ← n.run d m ρ s
    if v < wordMax then return ((if one then pivots v else List.range (v+1)),s)
    else none

/-- A successful push owns a fresh element. No reference into a growing
    sequence of keys, clauses or literals can be carried in its value type. -/
def appendOne (m : Config) (xs : List α) (x : α) : Option (List α) :=
  if xs.length < m.capacity then some (xs ++ [x]) else none

inductive Mut (g : Ctx) where
  | assign {t : Ty} (p : Loc g t) (e : Term g t)
  | call (e : Term g .unit)
  | pushNode (k : Term g .key)
  | popNode
  | pushFrame (v : Loc g .stack) (f : Term g .frame)
  | popFrame (v : Loc g .stack)
  | frame (v : Loc g .stack) (f : Loc g .ref) (phase : Bool) (e : Term g .num)
  | storeByte (v : Loc g .bytes) (i : Term g .num) (b : Term g .bool)
  | pushLit (v : Loc g .clause) (e : Term g .lit)
  | pushC (v : Loc g .cnf) (e : Term g .clause)
  | inc (v : Loc g .occ) (pol : Bool)
  | last (v : Loc g .occ) (pol : Bool) (e : Term g .num)

def Mut.run (d : Dispatch) (m : Config) (ρ : Env g) (s : Arena) :
    Mut g → Option (Env g × Arena)
  | .assign p e => do
    let (v,s) ← e.run d m ρ s
    return (p.put v ρ,s)
  | .call e => do
    let (_,s) ← e.run d m ρ s
    return (ρ,s)
  | .pushNode k => do
    let (v,s) ← k.run d m ρ s
    let ns ← appendOne m s.nodes v
    return (ρ,{s with nodes := ns})
  | .popNode =>
    if s.nodes.isEmpty then none else some (ρ,{s with nodes := s.nodes.dropLast})
  | .pushFrame v f => do
    let (q,s) ← f.run d m ρ s
    let fs ← (v.read ρ).push m q
    return (v.put fs ρ,s)
  | .popFrame v => do
    let fs ← (v.read ρ).pop
    return (v.put fs ρ,s)
  | .frame v f phase e => do
    let (z,s) ← e.run d m ρ s
    let fs ← (v.read ρ).modify (f.read ρ)
      (fun r => if phase then {r with phase := z} else {r with left := z})
    return (v.put fs ρ,s)
  | .storeByte v i b => do
    let (a,s) ← b.run d m ρ s
    let (j,s) ← i.run d m ρ s
    if j < (v.read ρ).length then return (v.put ((v.read ρ).set j a) ρ,s)
    else none
  | .pushLit v e | .pushC v e => do
    let (x,s) ← e.run d m ρ s
    let l ← appendOne m (v.read ρ) x
    return (v.put l ρ,s)
  | .inc v pol => do
    let h := v.read ρ pol
    if h.count < wordMax then
      let o := fun b => if b = pol then {h with count := h.count+1} else v.read ρ b
      return (v.put o ρ,s)
    else none
  | .last v pol e => do
    let (k,s) ← e.run d m ρ s
    let o := fun b => if b = pol then {v.read ρ pol with last := k} else v.read ρ b
    return (v.put o ρ,s)

end MUMUP.Native.Cpp
