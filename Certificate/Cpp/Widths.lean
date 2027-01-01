import Certificate.Cpp.Values
import Certificate.Cpp.Source

/-!
Validate the syntactic side of implicit and explicit conversions. The
numeric constructors use C++ decimal literals fitting int. A small value
certificate is required at every unsigned field and unsigned parameter.
-/
namespace MUMUP.Native.Cpp.Memory

variable {g : Ctx}

def literal : {t : Ty} → Nullary t → Bool
  | _, .num n | _, .int n => decide (n ≤ intMax)
  | _, _ => true

def shortConst : {t : Ty} → Nullary t → Bool
  | _, .num _ => true
  | _, _ => false

def shortOp : {a b : Ty} → Un a b → Bool
  | _, _, .tag | _, _, .phase => true
  | _, _, _ => false

def narrow : {t : Ty} → Term g t → Bool
  | _, .localVar p => p.name == "t"
  | _, .zero z => shortConst z
  | _, .unary op _ => shortOp op
  | _, _ => false

mutual
def expr : {t : Ty} → Term g t → Bool
  | _, .localVar _ => true
  | _, .zero z => literal z
  | _, .unary _ x | _, .tick x | _, .evaluateDefault x => expr x
  | _, .binary _ x y | _, .conj x y | _, .disj x y => expr x && expr y
  | _, .ite c x y => expr c && expr x && expr y
  | _, .key k x y => expr k && expr x && expr y && narrow k
  | _, .frame i x p => expr i && expr x && expr p && narrow p
  | _, .call _ xs => actual xs

def actual : {ts : Ctx} → Actual g ts → Bool
  | _, .nil => true
  | _, @Actual.cons _ n _ _ x xs =>
      expr x && actual xs && (n != "t" || narrow x)
end

def rhs : {t : Ty} → RHS g t → Bool
  | _, .expr e | _, .decideOn _ e => expr e

def mutation : Mut g → Bool
  | .assign p e => expr e && (p.name != "t")
  | .call e | .pushNode e | .pushFrame _ e | .pushLit _ e | .pushC _ e
  | .last _ _ e => expr e
  | .storeByte _ i b => expr i && expr b
  | .frame _ _ phase e => expr e && (!phase || narrow e)
  | .popNode | .popFrame _ | .inc _ _ => true

def range : {t : Ty} → Range g t → Bool
  | _, .clauses e | _, .literals e | _, .revClauses e | _, .revLits e
  | _, .below e | _, .through _ e => expr e

def stmt : {g : Ctx} → {t : Ty} → Stmt g t → Bool
  | _, _, .seq p q => stmt p && stmt q
  | _, _, .block p => stmt p
  | _, _, .decl _ name e b => rhs e && stmt b && (name != "t")
  | _, _, .mut op => mutation op
  | _, _, .ret e => rhs e
  | _, _, .branch e p q => expr e && stmt p && stmt q
  | _, _, .switch _ e a b c d o => expr e && stmt a && stmt b && stmt c && stmt d && stmt o
  | _, _, .iter name dom p => range dom && stmt p && (name != "t")
  | _, _, .entries i _ _ p => stmt p && (i != "t")
  | _, _, .mutLits _ _ _ p => stmt p
  | _, _, .entryRef _ _ e p | _, _, .whileDo e p => expr e && stmt p
  | _, _, .tryRethrow p op => stmt p && mutation op
  | _, _, .skip | _, _, .localType _ | _, _, .brk | _, _, .cont | _, _, .throwE _ => true

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
theorem source_widths (f : Fn) : stmt (Source.program f) = true := by
  cases f <;> rfl

end MUMUP.Native.Cpp.Memory
