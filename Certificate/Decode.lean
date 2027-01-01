import Certificate.Arena

namespace MUMUP.Native

def fork (o : Bool) {n : Nat} (x y : Expr n) : Expr n :=
  if o then .disj x y else .conj x y

namespace Arena
variable {s t : Arena} {n p q i j : Nat} {x y : Expr n}

/-- The graph is read only via a successful, in-range access at every node. -/
inductive Rep (s : Arena) {n : Nat} : Nat → Expr n → Prop
  | con {j : Nat} {b : Bool} (atKey : s.nodes[j]? = some (.con b)) : Rep s j (.constant b)
  | atm {j : Nat} {l : Literal n} (atKey : s.nodes[j]? = some (.atm l)) : Rep s j (.atom l)
  | and {j p q : Nat} {x y : Expr n} (atKey : s.nodes[j]? = some (.bin false p q))
      (left : Rep s p x) (right : Rep s q y) : Rep s j (.conj x y)
  | or {j p q : Nat} {x y : Expr n} (atKey : s.nodes[j]? = some (.bin true p q))
      (left : Rep s p x) (right : Rep s q y) : Rep s j (.disj x y)

theorem Rep.branch {o : Bool} (hk : s.nodes[j]? = some (.bin o p q))
    (hx : Rep s p x) (hy : Rep s q y) : Rep s j (fork o x y) := by
  cases o
  · exact .and hk hx hy
  · exact .or hk hx hy

theorem Rep.bound (h : s.Rep i x) : i < s.len := by
  cases h with
  | con hk | atm hk | and hk _ _ | or hk _ _ => exact Arena.bound hk

theorem Rep.keep (h : s.Rep i x) (e : Ext s t) : t.Rep i x := by
  induction h with
  | con hk => exact .con (e.old hk)
  | atm hk => exact .atm (e.old hk)
  | and hk _ _ hl hr => exact .and (e.old hk) hl hr
  | or hk _ _ hl hr => exact .or (e.old hk) hl hr

theorem Inv.rep (hs : s.Inv n) (hi : i < s.len) : ∃ e : Expr n, s.Rep i e := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have hk := List.getElem?_eq_getElem (l := s.nodes) hi
    rcases Key.valid_cases (hs.valid hk) with ⟨b,h⟩ | ⟨l,h⟩ | ⟨o,h,hp,hq⟩
    · exact ⟨_,.con (hk.trans (congrArg some h))⟩
    · exact ⟨_,.atm (hk.trans (congrArg some h))⟩
    · obtain ⟨x,hx⟩ := ih _ hp (Nat.lt_trans hp hi)
      obtain ⟨y,hy⟩ := ih _ hq (Nat.lt_trans hq hi)
      exact ⟨_,.branch (hk.trans (congrArg some h)) hx hy⟩

/-- Equal *ordered* expressions cannot occupy distinct slots. -/
theorem Rep.inj (hs : s.Inv n) (h : s.Rep i x) (g : s.Rep j x) : i = j := by
  induction h generalizing j with
  | con hk => cases g with | con hl => exact hs.unique hk hl
  | atm hk => cases g with | atm hl => exact hs.unique hk hl
  | and hk _ _ il ir =>
    cases g with
    | and hl hp hq =>
      rw [← il hp, ← ir hq] at hl
      exact hs.unique hk hl
  | or hk _ _ il ir =>
    cases g with
    | or hl hp hq =>
      rw [← il hp, ← ir hq] at hl
      exact hs.unique hk hl

/-- The bound on recursive decoding comes from the parent index. -/
def readTree (s : Arena) (n : Nat) : Nat → Nat → Option (Expr n)
  | 0, _ => none
  | f+1,j => do
      let k ← s.nodes[j]?
      match k.tag with
      | 0 => return .constant (k.a == 1)
      | 1 =>
        if h : k.a - 1 < n then return .atom ⟨⟨k.a-1,h⟩,k.b == 1⟩
        else none
      | 2 => return .conj (← s.readTree n f k.a) (← s.readTree n f k.b)
      | 3 => return .disj (← s.readTree n f k.a) (← s.readTree n f k.b)
      | _ => none

def decode (s : Arena) (n j : Nat) := s.readTree n (j+1) j

theorem Rep.read {f : Nat} (hs : s.Inv n) (h : s.Rep i x) (bound : i < f) :
    s.readTree n f i = some x := by
  induction h generalizing f with
  | con hk =>
    rename_i j b
    cases f with
    | zero => omega
    | succ f => cases b <;> rw [readTree, hk] <;> rfl
  | atm hk =>
    rename_i j l
    cases f with
    | zero => omega
    | succ f =>
      rcases l with ⟨⟨v,hv⟩,b⟩
      cases b <;> simp [readTree, hk, Key.atm, hv]
  | and hk _ _ il ir | or hk _ _ il ir =>
    have hp := hs.valid hk
    simp [Key.valid, Key.bin] at hp
    cases f with
    | zero => omega
    | succ f =>
      have bl := il (f := f) (by omega)
      have br := ir (f := f) (by omega)
      simp [readTree, hk, Key.bin, bl, br]

theorem Rep.decode_eq (hs : s.Inv n) (h : s.Rep i x) : s.decode n i = some x :=
  h.read hs (Nat.lt_succ_self _)

theorem Rep.determ (hs : s.Inv n) (h : s.Rep i x) (g : s.Rep i y) : x = y :=
  Option.some.inj ((h.decode_eq hs).symm.trans (g.decode_eq hs))

theorem Inv.of_decode (hs : s.Inv n) (h : s.decode n i = some x) : s.Rep i x := by
  by_cases b : i < s.len
  · obtain ⟨y,g⟩ := hs.rep b
    have : y = x := Option.some.inj ((g.decode_eq hs).symm.trans h)
    exact this ▸ g
  · have : s.nodes[i]? = none := List.getElem?_eq_none (Nat.le_of_not_lt b)
    simp [decode,readTree,this] at h

theorem Inv.canonical (hs : s.Inv n) : CppEquivalence.CanonicalArena (s.decode n) := by
  intro i j e hi hj
  exact Rep.inj hs (hs.of_decode hi) (hs.of_decode hj)

theorem Inv.id_iff (hs : s.Inv n) (hi : s.Rep i x) (hj : s.Rep j y) :
    i = j ↔ exprEqual x y = true :=
  CppEquivalence.idEquality _ hs.canonical i j x y (hi.decode_eq hs) (hj.decode_eq hs)

#print axioms Inv.canonical
#print axioms Inv.id_iff
end Arena
end MUMUP.Native
