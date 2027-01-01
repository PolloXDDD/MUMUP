import Certificate.Cpp.Source

/-! The renderer is independent of the syntax producer. Every operation
    comes from the same indexed tree to which the execution rules apply.
    The Boolean print mode additionally parenthesizes computed expressions
    for an independent precedence comparison using the C++ front end. -/
namespace MUMUP.Native.Cpp
abbrev Tokens := List String

def parens (x : Tokens) : Tokens := ["("] ++ x ++ [")"]
def braces (x : Tokens) : Tokens := ["{"] ++ x ++ ["}"]
def bracket (v i : Tokens) := v ++ ["["] ++ i ++ ["]"]
def protect (full : Bool) (x : Tokens) := if full then parens x else x

def member (v : Tokens) (name : String) : Tokens :=
  if v == ["*this"] then [name] else v ++ [".",name]

def Nullary.tokens {t : Ty} : Nullary t → Tokens
  | .num n | .int n => [toString n]
  | .bit v => [if v then "true" else "false"]
  | .sizeNodes => ["nodes",".","size","(",")"]
  | .sizeIndex => ["index",".","size","(",")"]
  | .vars => ["n"]
  | .maxNodes => ["budget",".","maxNodes"]
  | .audit => ["budget",".","audit"]
  | .expired => ["++","ticks","%","1024","==","0","&&","ms","&&","std","::","chrono",
      "::","duration","<","double",",","std","::","milli",">","(","Clock","::","now",
      "(",")","-","start",")",".","count","(",")",">=","ms"]
  | .budget => ["budget"]
  | .emptyC | .emptyF | .emptyMap => []
  | .nullPtr => ["nullptr"]

def Un.tokens {a t : Ty} (full : Bool) (x : Tokens) : Un a t → Tokens
  | .neg => protect full (["-"] ++ x)
  | .toId => ["static_cast","<","Id",">"] ++ parens x
  | .toLit => ["static_cast","<","Lit",">"] ++ parens x
  | .fromBool => ["Id"] ++ parens x
  | .toBool | .boolCopy => ["bool"] ++ parens x
  | .notB | .notN => protect full (["!"] ++ x)
  | .nz | .nonnull | .implicitNum | .idem | .copyC => x
  | .tag => member x "tag"
  | .a => member x "a"
  | .b => member x "b"
  | .node => bracket ["nodes"] x
  | .atNode => ["nodes",".","at"] ++ parens x
  | .find => ["index",".","find"] ++ parens x
  | .hit => protect full (x ++ ["!=","index",".","end","(",")"])
  | .itSecond => x ++ ["->","second"]
  | .first => member x "first"
  | .second => member x "second"
  | .inN => member x "n"
  | .inF => member x "f"
  | .sizeF => x ++ [".","size","(",")"]
  | .endStack => x ++ [".","empty","(",")"]
  | .top => x ++ [".","back","(",")"]
  | .frameId => member x "id"
  | .left => member x "left"
  | .phase => member x "phase"
  | .ocCount pol => member x (if pol then "p" else "q")
  | .ocLast pol => member x (if pol then "pi" else "qi")
  | .derefL => protect full (["*"] ++ x)
  | .singleC | .initStack => braces x
  | .initBytes | .par => parens x

def tie (x : Tokens) := ["std","::","tie"] ++
  parens (member x "tag" ++ [","] ++ member x "a" ++ [","] ++ member x "b")

def Bin.tokens {a b c : Ty} (full : Bool) (x y : Tokens) : Bin a b c → Tokens
  | .eqN | .eqL | .eqB => protect full (x ++ ["=="] ++ y)
  | .neN | .neL => protect full (x ++ ["!="] ++ y)
  | .ltN | .ltL => protect full (x ++ ["<"] ++ y)
  | .gtN | .gtL => protect full (x ++ [">"] ++ y)
  | .leN | .leL => protect full (x ++ ["<="] ++ y)
  | .geN | .geL => protect full (x ++ [">="] ++ y)
  | .plus => protect full (x ++ ["+"] ++ y)
  | .frameAt => if x == ["stack"] then y else ["invalid-ref"]
  | .byte | .clause => bracket x y
  | .bitAt => x ++ ["->","at"] ++ parens y
  | .findElt => protect full (["std","::","find","("] ++ x ++ [".","begin","(",")",","] ++
      x ++ [".","end","(",")",","] ++ y ++ [")","!="] ++ x ++ [".","end","(",")"])
  | .lessTuple => protect full (tie x ++ ["<"] ++ tie y)
  | .newArena => parens (x ++ [","] ++ y)
  | .ins => ["index",".","emplace"] ++ parens (x ++ [","] ++ y)

def callTokens (full : Bool) (f : Fn) (args : List Tokens) : Tokens :=
  match f,args with
  | .eq,[x,y] => protect full (x ++ ["=="] ++ y)
  | _,_ => [f.label] ++ parens (List.intercalate [","] args)

mutual
def Term.tokens {g : Ctx} {t : Ty} (full : Bool) : Term g t → Tokens
  | .localVar p => [p.name]
  | .zero z => z.tokens
  | .unary op x => op.tokens full (x.tokens full)
  | .binary op x y => op.tokens full (x.tokens full) (y.tokens full)
  | .conj x y => protect full (x.tokens full ++ ["&&"] ++ y.tokens full)
  | .disj x y => protect full (x.tokens full ++ ["||"] ++ y.tokens full)
  | .ite c x y => protect full (c.tokens full ++ ["?"] ++ x.tokens full ++ [":"] ++ y.tokens full)
  | .key k x y | .frame k x y =>
    braces (k.tokens full ++ [","] ++ x.tokens full ++ [","] ++ y.tokens full)
  | .call f args => callTokens full f (args.tokens full)
  | .tick b => b.tokens full ++ [".","check","(",")"]
  | .evaluateDefault x => ["evaluate"] ++ parens (x.tokens full)

def Actual.tokens {g ts : Ctx} (full : Bool) : Actual g ts → List Tokens
  | .nil => []
  | .cons x xs => x.tokens full :: xs.tokens full
end

def RHS.tokens {g : Ctx} {t : Ty} (full : Bool) : RHS g t → Tokens
  | .expr e => e.tokens full
  | .decideOn p e => [p.name,".","decide"] ++ parens (e.tokens full)

def Mut.tokens {g : Ctx} (full : Bool) : Mut g → Tokens
  | .assign p e => [p.name,"="] ++ e.tokens full
  | .call e => e.tokens full
  | .pushNode k => ["nodes",".","push_back"] ++ parens (k.tokens full)
  | .popNode => ["nodes",".","pop_back","(",")"]
  | .pushFrame p f => [p.name,".","push_back"] ++ parens (f.tokens full)
  | .popFrame p => [p.name,".","pop_back","(",")"]
  | .frame v f phase e =>
    [if v.name == "stack" then f.name else "invalid-ref",".",if phase then "phase" else "left","="] ++ e.tokens full
  | .storeByte v i b => bracket [v.name] (i.tokens full) ++ ["="] ++ b.tokens full
  | .pushLit p e | .pushC p e => [p.name,".","push_back"] ++ parens (e.tokens full)
  | .inc v pol => ["++",v.name,".",if pol then "p" else "q"]
  | .last v pol e => [v.name,".",if pol then "pi" else "qi","="] ++ e.tokens full

end MUMUP.Native.Cpp
