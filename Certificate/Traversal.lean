import Certificate.Combine

namespace MUMUP.Native

/-- A finite execution segment. Each iteration must justify all its accesses. -/
inductive Steps {α : Type} (next : α → α) (ok : α → Prop) : Nat → α → α → Prop
  | nil (a : α) : Steps next ok 0 a a
  | cons {a b : α} {m : Nat} (safe : ok a) (rest : Steps next ok m (next a) b) :
      Steps next ok (m+1) a b

namespace Steps

variable {α : Type} {next : α → α} {ok : α → Prop} {a b c : α} {i j : Nat}

theorem one (h : ok a) (e : next a = b) : Steps next ok 1 a b := by
  subst b
  exact .cons h (.nil _)

theorem append (h : Steps next ok i a b) (q : Steps next ok j b c) :
    Steps next ok (i+j) a c := by
  induction h with
  | nil => simpa using q
  | @cons u v m hu _ ih =>
    rw [show m+1+j = m+j+1 by omega]
    exact .cons hu (ih q)

theorem bind {r : Nat} (h : Steps next ok i a b) (q : Steps next ok j b c)
    (he : r = i+j) : Steps next ok r a c := he.symm ▸ h.append q

end Steps

structure Mode where
  i : Nat
  value : Bool
  subst : Bool
  deriving Repr

/-- `Mode.of none` corresponds to compress, one-based pivots to substitution. -/
abbrev Action (n : Nat) := Option (Fin n × Bool)

variable {n : Nat}

def Mode.of : Action n → Mode
  | none => ⟨0,false,false⟩
  | some (i,b) => ⟨i.val+1,b,true⟩

def transform (a : Action n) (x : Expr n) : Expr n :=
  match a with
  | none => compressExpr x
  | some (i,b) => compressedSubstitute i b x

def visits : Expr n → Nat
  | .constant _ | .atom _ => 1
  | .conj x y | .disj x y => 3 + visits x + visits y

theorem transform_fork (a : Action n) (o : Bool) (x y : Expr n) :
    transform a (fork o x y) = zipExpr o (transform a x) (transform a y) := by
  rcases a with _ | ⟨i,b⟩ <;> cases o <;> rfl

theorem visits_fork (o : Bool) (x y : Expr n) :
    visits (fork o x y) = 3 + visits x + visits y := by
  cases o <;> rfl

structure Frame where
  id : Nat
  left : Nat
  phase : Nat
  deriving Repr, DecidableEq, Inhabited

/-- The *head* of stack represents back() of the C++ vector. -/
structure Cursor where
  heap : Arena
  stack : List Frame
  result : Nat
  deriving Repr

namespace Cursor

variable {s t u : Arena} {p q i j r : Nat} {k : Key} {x y : Expr n}
         {a : Action n} {o : Bool} {d : Mode} {v w : Cursor} {tail : List Frame}

def leaf (d : Mode) (s : Arena) (k : Key) (j : Nat) : Nat × Arena :=
  if d.subst && k.tag == 1 && k.a == d.i then
    s.constant (if k.b != 0 then d.value else !d.value)
  else (j,s)

def step (d : Mode) (v : Cursor) : Cursor :=
  match v.stack with
  | [] => v
  | f :: fs =>
    let k := v.heap.node f.id
    if k.tag < 2 then
      let z := leaf d v.heap k f.id
      ⟨z.2, fs, z.1⟩
    else if f.phase = 0 then
      ⟨v.heap,⟨k.a,0,0⟩ :: {f with phase := 1} :: fs,v.result⟩
    else if f.phase = 1 then
      ⟨v.heap,⟨k.b,0,0⟩ :: ⟨f.id,v.result,2⟩ :: fs,v.result⟩
    else
      let z := v.heap.compressed (k.tag == 3) f.left v.result
      ⟨z.2, fs, z.1⟩

/-- Before a step, stack.back and nodes.at(f.id) are live. The combining
    branch alone uses both accumulated IDs. -/
def ready (n : Nat) (v : Cursor) : Prop :=
  v.heap.Inv n ∧
  match v.stack with
  | [] => False
  | f :: _ =>
    f.id < v.heap.len ∧ f.phase ≤ 2 ∧
    (f.phase = 2 → f.left < v.heap.len ∧ v.result < v.heap.len)

def start (s : Arena) (j : Nat) (tail : List Frame) (r : Nat) : Cursor :=
  ⟨s,⟨j,0,0⟩::tail,r⟩

theorem start_ready (hs : s.Inv n) (hj : j < s.len) :
    ready n (start s j tail r) :=
  ⟨hs,hj,by simp,by simp⟩

def walk (d : Mode) (v : Cursor) : Option (Nat × Arena) :=
  if v.stack.isEmpty then some (v.result,v.heap) else walk d (step d v)
partial_fixpoint

theorem steps_walk {m : Nat} (h : Steps (step d) (ready n) m v w) :
    walk d v = walk d w := by
  induction h with
  | nil => rfl
  | @cons v w m hv _ ih =>
    have ne : v.stack.isEmpty = false := by
      obtain ⟨_,hv⟩ := hv
      cases e : v.stack
      · rw [e] at hv; exact False.elim hv
      · rfl
    rw [walk,ne]
    exact ih

theorem leaf_spec (hs : s.Inv n) (hk : s.nodes[j]? = some k)
    (he : s.Rep j x) (h : k.tag < 2) (a : Action n) :
    Arena.Out s (transform a x) 1 (leaf (Mode.of a) s k j) := by
  cases he with
  | con g =>
    have e := Option.some.inj (hk.symm.trans g)
    subst k
    rcases a with _|⟨i,b⟩ <;> exact .stay hs (.con g)
  | atm g =>
    rename_i l
    have e := Option.some.inj (hk.symm.trans g)
    subst k
    rcases a with _|⟨i,b⟩
    · exact .stay hs (.atm g)
    · rcases l with ⟨⟨v,hv⟩,p⟩
      by_cases e : v = i.val
      ·
        cases p <;> simp [leaf,Mode.of,Key.atm,e,transform,compressedSubstitute]
        all_goals exact Arena.constant_spec hs _
      · have ei : (⟨v,hv⟩ : Fin n) ≠ i := fun eq => e (congrArg Fin.val eq)
        simp [leaf,Mode.of,Key.atm,e,transform,compressedSubstitute,ei]
        exact .stay hs (.atm g)
  | and g _ _ | or g _ _ =>
    have e := Option.some.inj (hk.symm.trans g)
    subst k; simp [Key.bin] at h

/-- A frame can be called on any extension of the input arena, with any
    lower stack and incoming result. The result quantifies an actual trace. -/
def Handles (a : Action n) (s : Arena) (j : Nat) (e : Expr n) : Prop :=
  ∀ {t : Arena}, s.Ext t → t.Inv n → ∀ tail r, ∃ z : Nat × Arena,
    Arena.Out t (transform a e) (visits e) z ∧
    Steps (step (.of a)) (ready n) (visits e) (start t j tail r) ⟨z.2,tail,z.1⟩

theorem handles_leaf (hk : s.nodes[j]? = some k) (h : k.tag < 2)
    (hx : s.Rep j x) (cnt : visits x = 1) : Handles a s j x := by
  intro t e ht tail r
  have get := e.old hk
  rw [cnt]
  refine ⟨_,leaf_spec ht get (hx.keep e) h a,.one (start_ready ht (Arena.bound get)) ?_⟩
  simp [step,start,Arena.read_node get,h]

theorem handles_bin (hk : s.nodes[j]? = some (.bin o p q))
    (lx : Handles a s p x) (ry : Handles a s q y) : Handles a s j (fork o x y) := by
  intro t ext ht tail r
  have kt := ext.old hk
  let ltail : List Frame := ⟨j,0,1⟩ :: tail
  have pushL : Steps (step (.of a)) (ready n) 1 (start t j tail r) (start t p ltail r) := by
    apply Steps.one (start_ready ht (Arena.bound kt))
    cases o <;> simp [step,start,Arena.read_node kt,Key.bin,ltail]
  obtain ⟨l,hl,sl⟩ := lx ext ht ltail r
  have el := ext.trans hl.grows.ext
  have kl := el.old hk
  let rtail : List Frame := ⟨j,l.1,2⟩ :: tail
  have pushR : Steps (step (.of a)) (ready n) 1 ⟨l.2,ltail,l.1⟩ (start l.2 q rtail l.1) := by
    refine .one ⟨hl.grows.inv,Arena.bound kl,by simp,by simp⟩ ?_
    cases o <;> simp [step,start,ltail,rtail,Arena.read_node kl,Key.bin]
  obtain ⟨z,hz,sz⟩ := ry el hl.grows.inv rtail l.1
  have kz := (el.trans hz.grows.ext).old hk
  have left := hl.rep.keep hz.grows.ext
  let w := z.2.compressed o l.1 z.1
  have hw := Arena.compressed_spec hz.grows.inv left hz.rep o
  have pop : Steps (step (.of a)) (ready n) 1 ⟨z.2,rtail,z.1⟩ ⟨w.2,tail,w.1⟩ := by
    refine .one ⟨hz.grows.inv,Arena.bound kz,by simp,fun _ => ⟨left.bound,hz.rep.bound⟩⟩ ?_
    cases o <;> simp [w,step,rtail,Arena.read_node kz,Key.bin]
  rw [visits_fork,transform_fork]
  exact ⟨w, (Arena.Out.chain (hl.grows.trans hz.grows) hw).weaken (by omega),
    (((pushL.append sl).append pushR).append sz).bind pop (by omega)⟩

theorem handles (hx : s.Rep j x) (a : Action n) : Handles a s j x := by
  induction hx with
  | con h => exact handles_leaf h (by simp [Key.con]) (.con h) rfl
  | atm h => exact handles_leaf h (by simp [Key.atm]) (.atm h) rfl
  | and h _ _ l r => exact handles_bin h l r
  | or h _ _ l r => exact handles_bin h l r

end Cursor

namespace Arena

def rewriteD (s : Arena) (j : Nat) (d : Mode) : Option (Nat × Arena) :=
  Cursor.walk d (Cursor.start s j [] 0)

theorem rewrite_spec {s : Arena} {j : Nat} {x : Expr n}
    (hs : s.Inv n) (hx : s.Rep j x) (a : Action n) :
    ∃ r, s.rewriteD j (.of a) = some r ∧ s.Out (transform a x) (visits x) r := by
  obtain ⟨r,hr,steps⟩ := Cursor.handles hx a (.refl s) hs [] 0
  refine ⟨r,?_,hr⟩
  rw [rewriteD, Cursor.steps_walk steps,Cursor.walk]
  rfl

#print axioms rewrite_spec
end Arena
end MUMUP.Native
