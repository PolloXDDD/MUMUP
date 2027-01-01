import Certificate.Cpp.Control

namespace MUMUP.Native.Cpp

variable {g : Ctx} {t r : Ty}

inductive RHS (g : Ctx) : Ty → Type
  | expr {t : Ty} (e : Term g t) : RHS g t
  | decideOn (recv : Loc g .instanceA) (f : Term g .cnf) : RHS g .bool

def RHS.run (d : Dispatch) (m : Config) (ρ : Env g) (s : Arena) {t : Ty} :
    RHS g t → Option (t.Val × Env g × Arena)
  | .expr e => do
    let (v,s) ← e.run d m ρ s
    return (v,ρ,s)
  | .decideOn p f => do
    let (v,s) ← f.run d m ρ s
    let (n,a) := p.read ρ
    if n = m.vars then
      let (ans,a') ← d .decide (v,()) a
      return (ans,p.put (n,a') ρ,s)
    else none

inductive Style where
  | normal | comma | autoVar | reference | implicitInit | directInit | braces
  deriving DecidableEq, Repr

inductive Throw where
  | logic | badTag | limit | timeout | rethrow
  deriving Repr

inductive LocalType where
  | occ | frame

/-! The statement constructors cover the observed C++ fragment. Loops
    with a captured range are restricted to sources stable during the loop.
    The two reference loops over r are represented together as a writable
    nested range. A try block here always has a rethrowing catch(...). -/
inductive Stmt : Ctx → Ty → Type
  | skip {g : Ctx} {r : Ty} : Stmt g r
  | seq {g : Ctx} {r : Ty} (first next : Stmt g r) : Stmt g r
  | block {g : Ctx} {r : Ty} (body : Stmt g r) : Stmt g r
  | localType {g : Ctx} {r : Ty} (ty : LocalType) : Stmt g r
  | decl {g : Ctx} {r t : Ty} (style : Style) (name : String) (init : RHS g t)
      (body : Stmt ((name,t)::g) r) : Stmt g r
  | mut {g : Ctx} {r : Ty} (op : Mut g) : Stmt g r
  | ret {g : Ctx} {r : Ty} (e : RHS g r) : Stmt g r
  | branch {g : Ctx} {r : Ty} (cond : Term g .bool) (yes no : Stmt g r) : Stmt g r
  | switch {g : Ctx} {r : Ty} (shared : Bool) (e : Term g .num) (zero one two three other : Stmt g r) : Stmt g r
  | iter {g : Ctx} {r t : Ty} (name : String) (dom : Range g t)
      (body : Stmt ((name,t)::g) r) : Stmt g r
  | entries {g : Ctx} {r : Ty} (i o : String) (p : Loc g .table)
      (body : Stmt ((o,.occ)::(i,.num)::g) r) : Stmt g r
  | mutLits {g : Ctx} {r : Ty} (c x : String) (p : Loc g .cnf)
      (body : Stmt ((x,.lit)::g) r) : Stmt g r
  | entryRef {g : Ctx} {r : Ty} (name : String) (p : Loc g .table) (e : Term g .num)
      (body : Stmt ((name,.occ)::g) r) : Stmt g r
  | whileDo {g : Ctx} {r : Ty} (cond : Term g .bool) (body : Stmt g r) : Stmt g r
  | brk {g : Ctx} {r : Ty} : Stmt g r
  | cont {g : Ctx} {r : Ty} : Stmt g r
  | throwE {g : Ctx} {r : Ty} (e : Throw) : Stmt g r
  | tryRethrow {g : Ctx} {r : Ty} (body : Stmt g r) (cleanup : Mut g) : Stmt g r

def unscope {α β : Type} (v : Option (Flow r × (α × β) × Arena)) :
    Option (Flow r × β × Arena) := v.map (fun z => (z.1,z.2.1.2,z.2.2))

def extendDomain (m : Config) (ks : List Nat) (i : Nat) : Option (List Nat) :=
  if i ∈ ks then some ks else if ks.length < m.capacity then some (i::ks) else none

def storeEntry (t : Triangle.Table) (keys : List Nat) (i : Nat) (o : Bool → Triangle.Hit) :
    Triangle.Table :=
  ⟨keys,fun j => if i = j then o else t.atSign j⟩

def consumeBreak {σ : Type} : Option (Flow r × σ) → Option (Flow r × σ)
  | some (.brk,s) => some (.normal,s)
  | other => other

def Stmt.run (d : Dispatch) (m : Config) {g : Ctx} {r : Ty} (ρ : Env g) (s : Arena) :
    Stmt g r → Option (Flow r × Env g × Arena)
  | .skip | .localType _ => some (.normal,ρ,s)
  | .seq f l => do
    let (ctl,u,h) ← f.run d m ρ s
    match ctl with
    | .normal => l.run d m u h
    | _ => some (ctl,u,h)
  | .block body => body.run d m ρ s
  | .decl _ _ init body => do
    let (v,ρ,s) ← init.run d m ρ s
    unscope (body.run d m (v,ρ) s)
  | .mut op => do
    let res ← op.run d m ρ s
    return (.normal,res)
  | .ret e => do
    let (v,ρ,s) ← e.run d m ρ s
    return (.ret v,ρ,s)
  | .branch c yes no => do
    let (b,s) ← c.run d m ρ s
    if b then yes.run d m ρ s else no.run d m ρ s
  | .switch shared e z o t h x => do
    let (v,s) ← e.run d m ρ s
    consumeBreak (match v with
      | 0 => z.run d m ρ s
      | 1 => o.run d m ρ s
      | 2 => if shared then h.run d m ρ s else t.run d m ρ s
      | 3 => h.run d m ρ s
      | _ => x.run d m ρ s)
  | .iter _ dom body => do
    let (xs,s) ← dom.run d m ρ s
    drive (fun x st => unscope (body.run d m (x,st.1) st.2)) xs (ρ,s)
  | .entries _ _ p body =>
    let t := p.read ρ
    drive (fun i st => unscope (unscope (body.run d m (t.atSign i,i,st.1) st.2)))
      (t.keys.mergeSort Triangle.cmp) (ρ,s)
  | .mutLits _ _ p body => do
    let (f,ρ,s) ← writeRange (writeRange (fun x st => do
      let (flow,(y,ρ),s) ← body.run d m (x,st.1) st.2
      match flow with
      | .normal => some (y,ρ,s)
      | _ => none)) (p.read ρ) (ρ,s)
    return (.normal,p.put f ρ,s)
  | .entryRef _ p e body => do
    let (i,s) ← e.run d m ρ s
    let t := p.read ρ
    let ks ← extendDomain m t.keys i
    let (flow,(o,ρ),s) ← body.run d m (t.atSign i,ρ) s
    return (flow,p.put (storeEntry t ks i o) ρ,s)
  | .whileDo c body =>
    repeatWhile
      (fun st => (c.run d m st.1 st.2).map (fun z => (z.1,st.1,z.2)))
      (fun st => body.run d m st.1 st.2) (ρ,s)
  | .brk => some (.brk,ρ,s)
  | .cont => some (.cont,ρ,s)
  | .throwE _ => none
  | .tryRethrow body _ => body.run d m ρ s

def finish {r : Ty} : Flow r → Option r.Val
  | .ret a => some a
  | .normal => match r with | .unit => some () | _ => none
  | _ => none

def invoke (m : Config) (d : Dispatch) {f : Fn} (body : Stmt f.args f.result)
    (args : Env f.args) (s : Arena) : Option (f.result.Val × Arena) := do
  let (flow,_,s) ← body.run d m args s
  embed s (finish flow)

abbrev Program := (f : Fn) → Stmt f.args f.result

/-- Call depth only, not a bound on loop iterations. The finite nonrecursive
    call graph is discharged by proofs for every sufficiently large depth. -/
def execute (m : Config) (p : Program) : Nat → Dispatch
  | 0 => fun _ _ _ => none
  | k+1 => fun f => invoke m (execute m p k) (f:=f) (p f)

end MUMUP.Native.Cpp
