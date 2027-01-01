import Certificate.Cpp.RenderExpr

namespace MUMUP.Native.Cpp

def Range.tokens {g : Ctx} {t : Ty} (full : Bool) (x : String) : Range g t → Tokens
  | .clauses xs => ["const","auto","&",x,":"] ++ xs.tokens full
  | .literals xs => ["Lit",x,":"] ++ xs.tokens full
  | .revClauses xs =>
    ["auto",x,"="] ++ xs.tokens full ++ [".","rbegin","(",")",";",x,"!="] ++
    xs.tokens full ++ [".","rend","(",")",";","++",x]
  | .revLits xs =>
    ["auto",x,"="] ++ xs.tokens full ++ ["->","rbegin","(",")",";",x,"!="] ++
    xs.tokens full ++ ["->","rend","(",")",";","++",x]
  | .below n => ["Id",x,"=","0",";",x,"<"] ++ n.tokens full ++ [";","++",x]
  | .through one n =>
    ["Id",x,"=",if one then "1" else "0",";",x,"<="] ++ n.tokens full ++ [";","++",x]

def Throw.tokens : Throw → Tokens
  | .logic => ["throw","std","::","logic_error","(","\"arena invariant failure\"",")",";"]
  | .badTag => ["throw","std","::","logic_error","(","\"bad tag\"",")",";"]
  | .limit => ["throw","Limit","(","\"node limit\"",")",";"]
  | .timeout => ["throw","Limit","(","\"time limit\"",")",";"]
  | .rethrow => ["throw",";"]

def Ty.tokens : Ty → Tokens
  | .num => ["Id"]
  | .lit => ["Lit"]
  | .bool => ["bool"]
  | .key => ["Key"]
  | .cnf => ["CNF"]
  | .clause => ["Clause"]
  | .stack => ["std","::","vector","<","Frame",">"]
  | .bytes => ["std","::","vector","<","unsigned","char",">"]
  | .table => ["std","::","map","<","Id",",","Occ",">"]
  | .instanceA => ["Arena"]
  | .unit => ["void"]
  | .input => ["Input"]
  | .budget => ["Budget"]
  | .assignment => ["std","::","vector","<","unsigned","char",">"]
  | .frame => ["Frame"]
  | .occ => ["Occ"]
  | .ref | .it | .insertion => ["auto"]

def LocalType.tokens : LocalType → Tokens
  | .occ => ["struct","Occ","{","Id","p","=","0",",","q","=","0",",","pi","=","0",",",
      "qi","=","0",";","}",";"]
  | .frame => ["struct","Frame","{","Id","id",",","left",";","unsigned","phase",";","}",";"]

def declHead (style : Style) (ty : Ty) (x : String) : Tokens :=
  match style with
  | .normal => ty.tokens ++ [x,"="]
  | .comma => [",",x,"="]
  | .autoVar => ["auto",x,"="]
  | .reference => ["auto","&",x,"="]
  | _ => ty.tokens ++ [x]

def endDecl {g : Ctx} {t : Ty} : Stmt g t → Tokens
  | .decl .comma .. => []
  | _ => [";"]

def Stmt.tokens (full : Bool) {g : Ctx} {r : Ty} : Stmt g r → Tokens
  | .skip => []
  | .seq f s => f.tokens full ++ s.tokens full
  | .block body => braces (body.tokens full)
  | .localType t => t.tokens
  | @decl _ _ t fmt name init body =>
    declHead fmt t name ++ init.tokens full ++ endDecl body ++ body.tokens full
  | .mut op => op.tokens full ++ [";"]
  | .ret e => ["return"] ++ e.tokens full ++ [";"]
  | .branch c y n =>
    let a := n.tokens full
    ["if"] ++ parens (c.tokens full) ++ y.tokens full ++
      (if a.isEmpty then [] else ["else"] ++ a)
  | .switch shared e z o t h other =>
    ["switch"] ++ parens (e.tokens full) ++ braces (
      ["case","0",":"] ++ z.tokens full ++ ["case","1",":"] ++ o.tokens full ++
      ["case","2",":"] ++ (if shared then [] else t.tokens full) ++
      ["case","3",":"] ++ h.tokens full ++ ["default",":"] ++ other.tokens full)
  | .iter name dom body => ["for"] ++ parens (dom.tokens full name) ++ body.tokens full
  | .entries i o p body =>
    ["for","(","auto","[",i,",",o,"]",":",p.name,")"] ++ body.tokens full
  | .mutLits c x p body =>
    ["for","(","auto","&",c,":",p.name,")","for","(","Lit","&",x,":",c,")"] ++ body.tokens full
  | .entryRef name p e body =>
    ["auto","&",name,"=",p.name,"["] ++ e.tokens full ++ ["]",";"] ++ body.tokens full
  | .whileDo c body => ["while"] ++ parens (c.tokens full) ++ body.tokens full
  | .brk => ["break",";"]
  | .cont => ["continue",";"]
  | .throwE e => e.tokens
  | .tryRethrow body cleanup =>
    ["try"] ++ body.tokens full ++ ["catch","(","...",")"] ++
      braces (cleanup.tokens full ++ [";","throw",";"])

def formalTokens (f : Fn) (x : String × Ty) : Tokens :=
  match x.2 with
  | .clause | .cnf | .input => ["const"] ++ x.2.tokens ++ ["&",x.1]
  | .key => if f == .eq || f == .less then ["const","Key","&",x.1] else ["Key",x.1]
  | .num => [if x.1 == "t" then "unsigned" else "Id",x.1]
  | .budget => ["Budget","&",x.1]
  | .assignment => ["const"] ++ x.2.tokens ++ ["*",x.1,"=","nullptr"]
  | _ => x.2.tokens ++ [x.1]

def header (f : Fn) : Tokens :=
  let staticPart := match f with
    | .var | .has | .clean | .pair | .triangle | .reduce | .require | .solve => ["static"]
    | _ => []
  let constPart := match f with
    | .eq | .less | .valid | .invariant => ["const"]
    | _ => []
  let n := match f with
    | .eq => ["operator","=="]
    | .less => ["operator","<"]
    | _ => [f.label]
  let ps := (f.args.filter (fun x => x.1 != "*this")).map (formalTokens f)
  staticPart ++ f.result.tokens ++ n ++ parens (List.intercalate [","] ps) ++ constPart

def render (p : Program) (full : Bool) (f : Fn) : Tokens :=
  header f ++ (p f).tokens full

end MUMUP.Native.Cpp
