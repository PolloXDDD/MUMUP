import Certificate.Build

namespace MUMUP.Native.Arena
variable {n m i j : Nat} {x y : Expr n} {s : Arena}

/-- A byte known to be either 0 or 1 is represented by a Boolean.
    This is the null assignment branch taken by decide. -/
def evalKey (k : Key) (v : List Bool) : Bool :=
  match k.tag with
  | 0 => k.a != 0
  | 1 => k.b == 0
  | 2 => v[k.a]?.getD false && v[k.b]?.getD false
  | 3 => v[k.a]?.getD false || v[k.b]?.getD false
  | _ => false

def fill (s : Arena) (v : List Bool) (i : Nat) :=
  v.set i (evalKey (s.node i) v)

def table (s : Arena) (m j : Nat) :=
  (List.range j).foldl s.fill (List.replicate m false)

def evaluate (s : Arena) (root : Nat) : Bool :=
  (s.table (root+1) (root+1))[root]?.getD false

def PrefixOK (s : Arena) (n j : Nat) (v : List Bool) : Prop :=
  ∀ ⦃i : Nat⦄ ⦃e : Expr n⦄, i < j → s.Rep i e → v[i]? = some (evalExpr (fun _ => false) e)

theorem evalKey_spec {v : List Bool} (hs : s.Inv n) (hv : s.PrefixOK n j v) (h : s.Rep j x) :
    evalKey (s.node j) v = evalExpr (fun _ => false) x := by
  cases h with
  | con hk =>
    rename_i b
    rw [read_node hk]; cases b <;> rfl
  | atm hk =>
    rename_i l
    rw [read_node hk]; cases l with | mk i b => cases b <;> rfl
  | and hk hp hq | or hk hp hq =>
    have hi := hs.valid hk
    simp [Key.valid,Key.bin] at hi
    rw [read_node hk]
    simp [evalKey, Key.bin, hv hi.1 hp, hv hi.2 hq, evalExpr]

@[simp] theorem table_len : (s.table m j).length = m := by
  induction j with
  | zero => simp [table]
  | succ j ih =>
    rw [table,List.range_succ,List.foldl_append,List.foldl_cons,List.foldl_nil,fill,List.length_set]
    exact ih

theorem table_spec (hs : s.Inv n) (b : j ≤ m) : s.PrefixOK n j (s.table m j) := by
  induction j with
  | zero => intro i e h; omega
  | succ j ih =>
    have hp := ih (by omega)
    intro i e hi h
    have hl : j < (s.table m j).length := by rw [table_len]; omega
    have heq : s.table m (j+1) = s.fill (s.table m j) j := by
      simp [table,List.range_succ,List.foldl_append]
    rw [heq,fill,List.getElem?_set]
    by_cases hji : j = i
    · subst i
      rw [ite_eq_left rfl,ite_eq_left hl,evalKey_spec hs hp h]
    · rw [ite_eq_right hji]
      exact hp (by omega) h

theorem evaluate_spec (hs : s.Inv n) (he : s.Rep i x) :
    s.evaluate i = evalExpr (fun _ => false) x := by
  have h := table_spec hs (Nat.le_refl (i+1))
  rw [evaluate,h (Nat.lt_succ_self _) he]; rfl

def auditNode (s : Arena) (n i : Nat) : Bool :=
  let k := s.node i
  Key.valid n k i && s.find k == some i

def checkInvariant (s : Arena) (n : Nat) : Bool :=
  s.index.length == s.len && (List.range s.len).all (auditNode s n)

theorem auditNode_spec (hs : s.Inv n) (hi : i < s.len) : s.auditNode n i = true := by
  obtain ⟨_,h⟩ := hs.rep hi
  have hk := h.read_node_eq
  simp [auditNode,hs.valid hk,hs.forward hk]

theorem audit_spec (hs : s.Inv n) : s.checkInvariant n = true := by
  simp only [checkInvariant,hs.sizes,beq_self_eq_true,Bool.true_and,List.all_eq_true]
  exact fun _ h => auditNode_spec hs (List.mem_range.mp h)

def decision (n : Nat) (f : Raw) : Option Bool := do
  let e ← empty.eliminate n f
  if e.2.checkInvariant n then return e.2.evaluate e.1
  else none

theorem decision_spec (φ : CNF n) :
    decision n (enc φ) = some (compressedDecision φ) := by
  obtain ⟨r,hr,ho⟩ := eliminate_spec (empty_inv n) φ
  simp [decision,hr,audit_spec ho.grows.inv,evaluate_spec ho.grows.inv ho.rep,compressedDecision]

#print axioms table_spec
#print axioms decision_spec

end MUMUP.Native.Arena
