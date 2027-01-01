import Certificate.Cpp.Core

namespace MUMUP.Native.Cpp

/-! Primitive lvalue-to-rvalue conversions, arithmetic and library expressions.
    The unsigned expressions below are in the non-wrapping fragment. A
    checked overflow has no normal derivation. A signed minimum cannot be
    negated. The only intentionally wrapping arithmetic is Budget::ticks. -/

inductive Nullary : Ty → Type
  | num (value : Nat) : Nullary .num
  | int (value : Nat) : Nullary .lit
  | bit (value : Bool) : Nullary .bool
  | sizeNodes : Nullary .num
  | sizeIndex : Nullary .num
  | vars : Nullary .num
  | maxNodes : Nullary .num
  | audit : Nullary .bool
  | expired : Nullary .bool
  | budget : Nullary .budget
  | emptyC : Nullary .clause
  | emptyF : Nullary .cnf
  | emptyMap : Nullary .table
  | nullPtr : Nullary .assignment

inductive Un : Ty → Ty → Type
  | neg : Un .lit .lit
  | toId : Un .lit .num
  | toLit : Un .num .lit
  | fromBool : Un .bool .num
  | implicitNum : Un .bool .num
  | toBool : Un .num .bool
  | notB : Un .bool .bool
  | notN : Un .num .bool
  | nz : Un .num .bool
  | tag : Un .key .num
  | a : Un .key .num
  | b : Un .key .num
  | node : Un .num .key
  | atNode : Un .num .key
  | find : Un .key .it
  | hit : Un .it .bool
  | itSecond : Un .it .num
  | first : Un .insertion .it
  | second : Un .insertion .bool
  | inN : Un .input .num
  | inF : Un .input .cnf
  | sizeF : Un .cnf .num
  | endStack : Un .stack .bool
  | top : Un .stack .ref
  | frameId : Un .frame .num
  | left : Un .frame .num
  | phase : Un .frame .num
  | ocCount (pol : Bool) : Un .occ .num
  | ocLast (pol : Bool) : Un .occ .num
  | nonnull : Un .assignment .bool
  | boolCopy : Un .bool .bool
  | derefL : Un .lit .lit
  | copyC : Un .clause .clause
  | singleC : Un .clause .cnf
  | initStack : Un .frame .stack
  | initBytes : Un .num .bytes
  | idem : Un .num .num
  | par {a : Ty} : Un a a

inductive Bin : Ty → Ty → Ty → Type
  | eqN : Bin .num .num .bool
  | neN : Bin .num .num .bool
  | ltN : Bin .num .num .bool
  | leN : Bin .num .num .bool
  | gtN : Bin .num .num .bool
  | geN : Bin .num .num .bool
  | eqL : Bin .lit .lit .bool
  | neL : Bin .lit .lit .bool
  | ltL : Bin .lit .lit .bool
  | leL : Bin .lit .lit .bool
  | gtL : Bin .lit .lit .bool
  | geL : Bin .lit .lit .bool
  | eqB : Bin .bool .bool .bool
  | plus : Bin .num .num .num
  | frameAt : Bin .stack .ref .frame
  | byte : Bin .bytes .num .bool
  | clause : Bin .cnf .num .clause
  | bitAt : Bin .assignment .num .bool
  | findElt : Bin .clause .lit .bool
  | lessTuple : Bin .key .key .bool
  | newArena : Bin .num .budget .instanceA
  | ins : Bin .key .num .insertion

variable {a b c : Ty}

/-- The target abstraction observes no ticks. When ms = 0 the second
    operand of && is false for every postincrement counter. -/
def budgetGuard (ticks timeout : Nat) (clockExpired : Bool) : Bool :=
  ((ticks + 1) % (wordMax+1)) % 1024 == 0 && timeout != 0 && clockExpired

theorem clock_irrelevant (ticks : Nat) (expired : Bool) :
    budgetGuard ticks 0 expired = false := by simp [budgetGuard]

def Nullary.run (m : Config) (s : Arena) {a : Ty} : Nullary a → a.Val
  | .num n => n
  | .int n => (n : Int)
  | .bit v => v
  | .sizeNodes => s.nodes.length
  | .sizeIndex => s.index.length
  | .vars => m.vars
  | .maxNodes => 0
  | .audit => m.audit
  | .expired => false
  | .budget => ()
  | .emptyC => []
  | .emptyF => []
  | .emptyMap => Triangle.base
  | .nullPtr => none

def Un.run (m : Config) (s : Arena) {a b : Ty} : Un a b → a.Val → Option b.Val
  | .neg, x => negate x
  | .toId, x => if 0 ≤ x ∧ x ≤ (wordMax:Int) then some x.toNat else none
  | .toLit, x => castLit x
  | .fromBool, x | .implicitNum, x => some x.toNat
  | .toBool, x => some (x != 0)
  | .notB, x => some (!x)
  | .notN, x => some (x == 0)
  | .nz, x => some (x != 0)
  | .tag, k => some k.tag
  | .a, k => some k.a
  | .b, k => some k.b
  | .node, i | .atNode, i => s.nodes[i]?
  | .find, k => some ⟨k,s.find k⟩
  | .hit, it => some it.found.isSome
  | .itSecond, it => it.read s
  | .first, p => some p.1
  | .second, p => some p.2
  | .inN, u => some u.1
  | .inF, u => some u.2
  | .sizeF, f => some f.length
  | .endStack, fs => some fs.frames.isEmpty
  | .top, fs => fs.back
  | .frameId, f => some f.id
  | .left, f => some f.left
  | .phase, f => some f.phase
  | .ocCount pol, o => some (o pol).count
  | .ocLast pol, o => some (o pol).last
  | .nonnull, p => some p.isSome
  | .boolCopy, x => some x
  | .derefL, l => some l
  | .copyC, v => some v
  | .singleC, c => if 1 ≤ m.capacity then some [c] else none
  | .initStack, f => if 1 ≤ m.capacity then some ⟨[f],0⟩ else none
  | .initBytes, n => if n ≤ m.capacity then some (List.replicate n false) else none
  | .idem, x => some x
  | .par, x => some x

def embed (s : Arena) {α : Type} (x : Option α) : Result α :=
  x.map (fun v => (v,s))

def Bin.run (m : Config) (s : Arena) {a b c : Ty} :
    Bin a b c → a.Val → b.Val → Result c.Val
  | .eqN, x, y | .eqL, x, y | .eqB, x, y => some (x == y,s)
  | .neN, x, y | .neL, x, y => some (x != y,s)
  | .ltN, x, y | .ltL, x, y => some (decide (x < y),s)
  | .leN, x, y | .leL, x, y => some (decide (x ≤ y),s)
  | .gtN, x, y | .gtL, x, y => some (decide (x > y),s)
  | .geN, x, y | .geL, x, y => some (decide (x ≥ y),s)
  | .plus, x, y => if x+y ≤ wordMax then some (x+y,s) else none
  | .frameAt, fs, r => embed s (fs.read r)
  | .byte, vs, i => embed s vs[i]?
  | .clause, f, i => embed s f[i]?
  | .bitAt, p, i => embed s (p.bind (fun vs => vs[i]?))
  | .findElt, c, x => some (Native.has c x,s)
  | .lessTuple, k, l => some (k.lt l,s)
  | .newArena, n, _ => some ((n,Arena.empty),s)
  | .ins, k, i =>
    match s.find k with
    | some j => some ((⟨k,some j⟩,false),s)
    | none =>
      if s.index.length < m.capacity then
        some ((⟨k,some i⟩,true),{s with index := (k,i)::s.index})
      else none

end MUMUP.Native.Cpp
