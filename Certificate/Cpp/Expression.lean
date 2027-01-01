import Certificate.Cpp.Operations

namespace MUMUP.Native.Cpp

/-! Intrinsically typed expressions. Call argument lists carry the precise
    types of the corresponding formals. &&, || and ?: only evaluate the
    selected branch. Parentheses, casts and member syntax are retained. -/
mutual
inductive Term (g : Ctx) : Ty → Type where
  | localVar {t : Ty} (l : Loc g t) : Term g t
  | zero {t : Ty} (z : Nullary t) : Term g t
  | unary {a t : Ty} (op : Un a t) (x : Term g a) : Term g t
  | binary {a b t : Ty} (op : Bin a b t) (x : Term g a) (y : Term g b) : Term g t
  | conj (x y : Term g .bool) : Term g .bool
  | disj (x y : Term g .bool) : Term g .bool
  | ite {a : Ty} (c : Term g .bool) (x y : Term g a) : Term g a
  | key (k x y : Term g .num) : Term g .key
  | frame (k x y : Term g .num) : Term g .frame
  | call (f : Fn) (xs : Actual g f.args) : Term g f.result
  | tick (b : Term g .budget) : Term g .unit
  | evaluateDefault (x : Term g .num) : Term g .bool

inductive Actual (g : Ctx) : Ctx → Type where
  | nil : Actual g []
  | cons {x : String} {a : Ty} {as : Ctx} (h : Term g a) (t : Actual g as) :
      Actual g ((x,a)::as)
end

variable {g : Ctx}

mutual
def Term.run (d : Dispatch) (m : Config) (ρ : Env g) (s : Arena) {t : Ty} :
    Term g t → Option (t.Val × Arena)
  | .localVar v => some (v.read ρ,s)
  | .zero z => some (z.run m s,s)
  | .unary op x => do
    let (u,s) ← x.run d m ρ s
    embed s (op.run m s u)
  | .binary op x y => do
    let (u,s) ← x.run d m ρ s
    let (v,s) ← y.run d m ρ s
    op.run m s u v
  | .conj x y => do
    let (u,s) ← x.run d m ρ s
    if u then y.run d m ρ s else some (false,s)
  | .disj x y => do
    let (u,s) ← x.run d m ρ s
    if u then some (true,s) else y.run d m ρ s
  | .ite c x y => do
    let (u,s) ← c.run d m ρ s
    if u then x.run d m ρ s else y.run d m ρ s
  | .key k x y => do
    let (tag,s) ← k.run d m ρ s
    let (a,s) ← x.run d m ρ s
    let (b,s) ← y.run d m ρ s
    some (⟨tag,a,b⟩,s)
  | .frame k x y => do
    let (id,s) ← k.run d m ρ s
    let (left,s) ← x.run d m ρ s
    let (phase,s) ← y.run d m ρ s
    some (⟨id,left,phase⟩,s)
  | .call f xs => do
    let (args,s) ← xs.run d m ρ s
    d f args s
  | .tick b => do
    let (_,s) ← b.run d m ρ s
    d .check () s
  | .evaluateDefault e => do
    let (root,s) ← e.run d m ρ s
    d .evaluate (root,none,()) s

def Actual.run (d : Dispatch) (m : Config) (ρ : Env g) (s : Arena) {ts : Ctx} :
    Actual g ts → Option (Env ts × Arena)
  | .nil => some ((),s)
  | .cons x xs => do
    let (v,s) ← x.run d m ρ s
    let (vs,s) ← xs.run d m ρ s
    return ((v,vs),s)
end

end MUMUP.Native.Cpp
