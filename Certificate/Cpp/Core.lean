import Certificate.Model

/-!
Sequential source semantics for the fragment in the translation unit.
A local environment is a typed nested product. A variable is an address
within that product. Member data of the current Arena are separate. A
function has no access to its caller's private variables. Inputs observed
through const references are immutable values. Capacity is in elements,
not bytes. 'none' never means UNSAT: it means there is no normal result.
-/
namespace MUMUP.Native.Cpp

def wordMax := 18446744073709551615
def litMax := 9223372036854775807
def litMin : Int := -9223372036854775808

structure Config where
  vars : Nat
  capacity : Nat
  audit : Bool
  deriving Repr

structure Config.Valid (m : Config) : Prop where
  signed : m.vars ≤ litMax
  headroom : m.capacity < wordMax
  nonzero : 0 < m.capacity

def ensure (p : Prop) [Decidable p] : Option Unit := if p then some () else none

@[simp] theorem ensure_of {p : Prop} [Decidable p] (h : p) : ensure p = some () := by
  simp [ensure,h]

def negate (x : Int) : Option Int :=
  if x = litMin then none else some (-x)

def castLit (x : Nat) : Option Int :=
  if x ≤ litMax then some (x : Int) else none

def signed (x : Int) : Prop := -(litMax : Int) ≤ x ∧ x ≤ (litMax : Int)
instance (x : Int) : Decidable (signed x) := by unfold signed; infer_instance

theorem valid_signed {m : Config} (hm : m.Valid) {x : Int} (h : validLit m.vars x) :
    signed x := by
  have h₁ := hm.signed; have h₂ := h.2
  unfold signed; omega

theorem negate_spec {x : Int} (h : signed x) : negate x = some (-x) := by
  have hn : x ≠ litMin := by unfold signed litMax at h; unfold litMin; omega
  simp [negate,hn]

/-- Vector of Frame. The top of the logical stack denotes back(). A fresh
    generation on every structural change is a conservative invalidation
    policy even for pushes that can reuse storage. Element writes preserve it. -/
structure Stack where
  frames : List Frame
  generation : Nat
  deriving Repr

structure Ref where
  generation : Nat
  pos : Nat
  deriving Repr

namespace Stack

def mark (s : Stack) : Ref := ⟨s.generation,s.frames.length-1⟩
def back (s : Stack) : Option Ref := if s.frames.isEmpty then none else some s.mark

def read (s : Stack) (r : Ref) : Option Frame :=
  if s.generation = r.generation ∧ s.frames.length = r.pos + 1
  then s.frames.head? else none

def modify (s : Stack) (r : Ref) (f : Frame → Frame) : Option Stack := do
  let h ← s.read r
  return ⟨f h::s.frames.tail,s.generation⟩

def push (m : Config) (s : Stack) (f : Frame) : Option Stack :=
  if s.frames.length < m.capacity then some ⟨f::s.frames,s.generation+1⟩ else none

def pop (s : Stack) : Option Stack :=
  if s.frames.isEmpty then none else some ⟨s.frames.tail,s.generation+1⟩

theorem invalidate_push {m : Config} {s t : Stack} {f : Frame} (h : push m s f = some t) :
    t.read s.mark = none := by
  unfold push at h
  split at h <;> cases h
  simp [read,mark]

theorem invalidate_pop {s t : Stack} (h : s.pop = some t) : t.read s.mark = none := by
  unfold pop at h
  split at h <;> cases h
  simp [read,mark]

end Stack

/-- A map iterator retains the association at its acquisition. Reading end()
    is refused. An emplace never removes an existing association. -/
structure Iterator where
  key : Key
  found : Option Nat
  deriving Repr

def Iterator.read (it : Iterator) (s : Arena) : Option Nat :=
  if s.find it.key = it.found then it.found else none

abbrev Result (α : Type) := Option (α × Arena)

inductive Ty where
  | unit | bool | num | lit | key | clause | cnf | bytes | stack | frame | ref
  | it | insertion | occ | table | budget | input | instanceA | assignment
  deriving DecidableEq, Repr

abbrev Ty.Val : Ty → Type
  | .unit | .budget => Unit
  | .bool => Bool
  | .num => Nat
  | .lit => Int
  | .key => Key
  | .clause => RawClause
  | .cnf => Raw
  | .bytes => List Bool
  | .stack => Stack
  | .frame => Frame
  | .ref => Ref
  | .it => Iterator
  | .insertion => Iterator × Bool
  | .occ => Bool → Triangle.Hit
  | .table => Triangle.Table
  | .input => Nat × Raw
  | .instanceA => Nat × Arena
  | .assignment => Option (List Bool)

abbrev Ctx := List (String × Ty)

abbrev Env : Ctx → Type
  | [] => Unit
  | (_,t)::gs => t.Val × Env gs

/-- A typed de Bruijn address. The label is fixed by the declaration,
    not supplied independently by each use. -/
inductive Loc : Ctx → Ty → Type
  | here {x : String} {t : Ty} {g : Ctx} : Loc ((x,t)::g) t
  | up {x : String} {a t : Ty} {g : Ctx} : Loc g t → Loc ((x,a)::g) t

variable {g : Ctx} {t a b : Ty}

namespace Loc

def name {g : Ctx} {t : Ty} : Loc g t → String
  | @here x .. => x
  | up l => l.name

def read {g : Ctx} {t : Ty} : Loc g t → Env g → t.Val
  | here, s => s.1
  | up p, s => p.read s.2

def put {g : Ctx} {t : Ty} : Loc g t → t.Val → Env g → Env g
  | here, v, s => (v,s.2)
  | up p, v, s => (s.1,p.put v s.2)

@[simp] theorem read_put (p : Loc g t) (v : t.Val) (s : Env g) :
    p.read (p.put v s) = v := by
  induction p <;> simp [read,put, *]

end Loc

inductive Flow (r : Ty) where
  | normal | brk | cont | ret (value : r.Val)

/-- Parameters are ordered as in the function's C++ signature. All calls
    use the associated declaration and an isolated activation. -/
inductive Fn where
  | check | var | has | clean | pair | triangle | reduce | less | eq | require
  | valid | intern | constant | atom | smart | compressed | rewrite | evaluate
  | invariant | build | compress | project | decide | solve
  deriving Repr, DecidableEq

namespace Fn

abbrev args : Fn → Ctx
  | .check | .invariant => []
  | .var => [("x",.lit)]
  | .has => [("c",.clause),("x",.lit)]
  | .clean | .triangle | .reduce => [("f",.cnf),("b",.budget)]
  | .pair => [("f",.cnf),("equal",.bool),("b",.budget)]
  | .less | .eq => [("*this",.key),("x",.key)]
  | .require => [("h",.bool)]
  | .valid => [("k",.key),("id",.num)]
  | .intern => [("k",.key)]
  | .constant => [("b",.bool)]
  | .atom => [("l",.lit)]
  | .smart | .compressed => [("t",.num),("p",.num),("q",.num)]
  | .rewrite => [("root",.num),("i",.num),("value",.bool),("substitution",.bool)]
  | .evaluate => [("root",.num),("assignment",.assignment)]
  | .build | .decide => [("f",.cnf)]
  | .compress => [("e",.num)]
  | .project => [("e",.num),("i",.num)]
  | .solve => [("in",.input),("b",.budget)]

abbrev result : Fn → Ty
  | .check | .invariant | .require => .unit
  | .has | .less | .eq | .valid | .evaluate | .decide | .solve => .bool
  | .clean | .pair | .triangle | .reduce => .cnf
  | _ => .num

def label : Fn → String
  | .check => "check"
  | .var => "var"
  | .has => "has"
  | .clean => "clean"
  | .pair => "pairReduce"
  | .triangle => "triangle"
  | .reduce => "unifiedReduction"
  | .less => "operator<"
  | .eq => "operator=="
  | .require => "require"
  | .valid => "valid"
  | .intern => "intern"
  | .constant => "constant"
  | .atom => "atom"
  | .smart => "smart"
  | .compressed => "compressed"
  | .rewrite => "rewrite"
  | .evaluate => "evaluate"
  | .invariant => "checkInvariant"
  | .build => "build"
  | .compress => "compress"
  | .project => "project"
  | .decide => "decide"
  | .solve => "solve"
end Fn

abbrev Dispatch := (f : Fn) → Env f.args → Arena → Result f.result.Val

end MUMUP.Native.Cpp
