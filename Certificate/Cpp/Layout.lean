import Certificate.Cpp.Tokens

/-!
The declarations surrounding the 24 function definitions determine the
class layout, reference members, scalar widths, default initializers and
the constructor. Keep their spellings independent of the syntax producer.
-/
namespace MUMUP.Native.Cpp.Source

def declarations (body : Fn → Tokens) : Tokens :=
  ["using","Id","=","std","::","size_t",";",
   "using","Lit","=","std","::","int64_t",";",
   "using","Clause","=","std","::","vector","<","Lit",">",";",
   "using","CNF","=","std","::","vector","<","Clause",">",";",
   "using","Clock","=","std","::","chrono","::","steady_clock",";",
   "struct","Limit",":","std","::","runtime_error","{","using","std","::",
     "runtime_error","::","runtime_error",";","}",";",
   "struct","Input","{","Id","n",";","CNF","f",";","}",";",
   "struct","Budget","{","Id","maxNodes","=","0",";",
     "std","::","uint64_t","ms","=","0",";","bool","audit","=","false",";",
     "Clock","::","time_point","start","=","Clock","::","now","(",")",";",
     "std","::","uint64_t","ticks","=","0",";"] ++
  body .check ++ ["}",";"] ++
  body .var ++ body .has ++ body .clean ++ body .pair ++ body .triangle ++ body .reduce ++
  ["struct","Key","{","unsigned","tag",";","Id","a",",","b",";"] ++
  body .less ++ body .eq ++ ["}",";"] ++
  ["class","Arena","{",
   "std","::","vector","<","Key",">","nodes",";",
   "std","::","map","<","Key",",","Id",">","index",";",
   "Budget","&","budget",";","Id","n",";"] ++
  body .require ++ body .valid ++ body .intern ++ body .constant ++ body .atom ++
  body .smart ++ body .compressed ++ body .rewrite ++ body .evaluate ++
  ["public",":","Arena","(","Id","variables",",","Budget","&","b",")",":",
   "budget","(","b",")",",","n","(","variables",")","{","}"] ++
  body .invariant ++ body .build ++ body .compress ++ body .project ++ body .decide ++
  ["}",";"] ++ body .solve

/-- These are all allowed gaps in the solver core. A producer cannot hide
    extra code in a gap. The comments are literal, including line endings. -/
inductive Gap where
  | tight | space | line (indent : Nat) | pair | walk | eval | decide

def Gap.text : Gap → String
  | .tight => ""
  | .space => " "
  | .line n => "\n" ++ String.ofList (List.replicate n ' ')
  | .pair =>
    "\n// The same p,q,l ordering as findGlobalComplement / findGlobalEquality." ++
    "\n// Choosing the least partner is equivalent to List.finRange.find?.\n"
  | .walk =>
    "\n    // Explicit stack simulates the exact recursive postorder tree traversal." ++
    "\n    // Shared subexpressions are revisited, as in Lean (no substitution memoization).\n    "
  | .eval =>
    "\n        // Topological evaluation is extensionally identical to evalExpr." ++
    "\n        // Limit to IDs <= root: every edge points to a smaller ID.\n        "
  | .decide =>
    "\n    // Both branches of Lean unifiedDecision are compressedDecision phi.\n    "

/-- A balanced tree makes the two kernel reductions independent of the
    length of any individual source line. -/
inductive Layout where
  | word (gap : Gap) (token : String)
  | cat (a b : Layout)

def Layout.tokens : Layout → Tokens
  | .word _ t => [t]
  | .cat a b => a.tokens ++ b.tokens

def Layout.text : Layout → String
  | .word g t => g.text ++ t
  | .cat a b => a.text ++ b.text

def file : String := include_str "../../MUMUP_solver.cpp"

end MUMUP.Native.Cpp.Source
