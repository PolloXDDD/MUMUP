import Certificate.Cpp.Arguments

/-!
C++17 does not impose left-to-right evaluation of ordinary function
arguments. Check every argument list, and both operands of every binary
primitive, including nested sites. Braced initializers and short-circuit
expressions already have a specified order. The callee and the receiver
in this fragment are names or local addresses without side effects.
-/
namespace MUMUP.Native.Cpp.Order

set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

structure Site where
  ctx : Ctx
  params : Ctx
  args : Actual ctx params

variable {g ts : Ctx} {a b t r : Ty}

def operands (x : Term g a) (y : Term g b) : Actual g [("left",a),("right",b)] :=
  .cons x (.cons y .nil)

mutual
def expressions : {t : Ty} → Term g t → List Site
  | _, .localVar _ | _, .zero _ => []
  | _, .unary _ e | _, .tick e | _, .evaluateDefault e => expressions e
  | _, .binary _ x y => ⟨_,_,operands x y⟩ :: (expressions x ++ expressions y)
  | _, .conj x y | _, .disj x y => expressions x ++ expressions y
  | _, .ite c x y | _, .key c x y | _, .frame c x y =>
    expressions c ++ expressions x ++ expressions y
  | _, .call _ xs => ⟨_,_,xs⟩ :: actuals xs

def actuals : {ts : Ctx} → Actual g ts → List Site
  | _, .nil => []
  | _, .cons x xs => expressions x ++ actuals xs
end

def rhs : {t : Ty} → RHS g t → List Site
  | _, .expr e | _, .decideOn _ e => expressions e

def mutations : Mut g → List Site
  | .assign _ e | .call e | .pushNode e | .pushFrame _ e | .frame _ _ _ e
  | .pushLit _ e | .pushC _ e | .last _ _ e => expressions e
  | .storeByte _ i e => expressions i ++ expressions e
  | .popNode | .popFrame _ | .inc _ _ => []

def ranges : {t : Ty} → Range g t → List Site
  | _, .clauses e | _, .literals e | _, .revClauses e | _, .revLits e
  | _, .below e | _, .through _ e => expressions e

def sites : {g : Ctx} → {r : Ty} → Stmt g r → List Site
  | _, _, .skip | _, _, .localType _ | _, _, .brk | _, _, .cont | _, _, .throwE _ => []
  | _, _, .seq a b => sites a ++ sites b
  | _, _, .block s | _, _, .entries _ _ _ s | _, _, .mutLits _ _ _ s => sites s
  | _, _, .decl _ _ e s => rhs e ++ sites s
  | _, _, .mut op => mutations op
  | _, _, .ret e => rhs e
  | _, _, .branch e a b => expressions e ++ sites a ++ sites b
  | _, _, .switch _ e a b c d x =>
    expressions e ++ sites a ++ sites b ++ sites c ++ sites d ++ sites x
  | _, _, .iter _ dom s => ranges dom ++ sites s
  | _, _, .entryRef _ _ e s | _, _, .whileDo e s => expressions e ++ sites s
  | _, _, .tryRethrow s cleanup => sites s ++ mutations cleanup

theorem checked (f : Fn) :
    (sites (Source.program f)).all (fun site => allowed (modes site.args)) = true := by
  cases f <;> rfl

/-- The operational result of any actual argument list or pair of operands
    is independent of all permutations, at every local state and call depth. -/
theorem source_order (f : Fn) (site : Site) (h : site ∈ sites (Source.program f))
    (m : Config) (k : Nat) (ρ : Env site.ctx) (vs : Env site.params) (s t : Arena)
    (ys : List Job) (p : (jobs m k ρ site.args vs).Perm ys) :
    site.args.run (run m k) m ρ s = some (vs,t) ↔ sequence ys s t :=
  arguments m k ρ site.args (List.all_eq_true.mp (checked f) _ h) vs s t ys p

#print axioms source_order
end MUMUP.Native.Cpp.Order
