import Certificate.Addendum

/-!
El vector se observa en orden de índices. Un mapa finito se representa por una
lista de asociaciones sin claves repetidas. Su orden de representación es
privado. En el índice del arena solo se consulta find, end, size y emplace.
-/
namespace MUMUP.Native

structure Key where
  tag : Nat
  a : Nat
  b : Nat
  deriving Repr, DecidableEq, Inhabited

variable {n i j p q : Nat} {k l : Key}

namespace Key

def lt (k l : Key) : Bool :=
  k.tag < l.tag || (k.tag == l.tag &&
    (k.a < l.a || (k.a == l.a && k.b < l.b)))

def eq (k l : Key) : Bool := k.tag == l.tag && k.a == l.a && k.b == l.b

theorem eq_iff : eq k l = true ↔ k = l := by
  cases k; cases l
  simp [eq, and_assoc]

theorem lt_irrefl (k : Key) : lt k k = false := by simp [lt]

theorem lt_trans {r : Key} (h : lt k l) (g : lt l r) : lt k r := by
  simp [lt] at *
  omega

theorem equiv_iff : (lt k l = false ∧ lt l k = false) ↔ k = l := by
  cases k; cases l
  simp [lt]
  omega

def con (b : Bool) : Key := ⟨0, b.toNat, 0⟩
def atm (x : Literal n) : Key := ⟨1, x.var.val + 1, x.positive.toNat⟩
def bin (o : Bool) (p q : Nat) : Key := ⟨if o then 3 else 2, p, q⟩

def valid (n : Nat) (k : Key) (j : Nat) : Bool :=
  match k.tag with
  | 0 => k.a ≤ 1 && k.b == 0
  | 1 => 1 ≤ k.a && k.a ≤ n && k.b ≤ 1
  | 2 | 3 => k.a < j && k.b < j
  | _ => false

@[simp] theorem con_valid (b : Bool) : valid n (con b) i = true := by
  cases b <;> rfl

@[simp] theorem atm_valid (x : Literal n) : valid n (atm x) i = true := by
  rcases x with ⟨x, p⟩
  cases p <;> simp [valid, atm, Bool.toNat] <;> exact x.isLt

theorem bin_valid {o : Bool} (hp : p < i) (hq : q < i) :
    valid n (bin o p q) i = true := by
  cases o <;> simp [valid, bin, hp, hq]

theorem con_inj {a b : Bool} (h : con a = con b) : a = b := by
  cases a <;> cases b <;> simp [con] at *

theorem atm_inj {x y : Literal n} (h : atm x = atm y) : x = y := by
  rcases x with ⟨⟨x,hx⟩,b⟩
  rcases y with ⟨⟨y,hy⟩,c⟩
  cases b <;> cases c <;> simp [atm] at * <;> exact h

theorem valid_cases (h : valid n k j = true) :
    (∃ b, k = con b) ∨ (∃ x : Literal n, k = atm x) ∨
      ∃ o, k = bin o k.a k.b ∧ k.a < j ∧ k.b < j := by
  rcases k with ⟨_ | _ | _ | _ | t, a,b⟩ <;> simp [valid] at h
  · left
    rcases h with ⟨ha,rfl⟩
    cases a with
    | zero => exact ⟨false, rfl⟩
    | succ a => have : a = 0 := by omega
                exact ⟨true, by subst a; rfl⟩
  · right; left
    have he : a - 1 + 1 = a := by omega
    have hb : (b == 1).toNat = b := by
      have : b = 0 ∨ b = 1 := by omega
      rcases this with rfl | rfl <;> rfl
    exact ⟨⟨⟨a-1,by omega⟩, b == 1⟩, by simp [atm, he, hb]⟩
  · exact .inr (.inr ⟨false,rfl,h⟩)
  · exact .inr (.inr ⟨true,rfl,h⟩)

end Key

structure Arena where
  nodes : List Key
  index : List (Key × Nat)
  deriving Inhabited, Repr

namespace Arena

def empty : Arena := ⟨[],[]⟩
def len (s : Arena) := s.nodes.length
def find (s : Arena) (k : Key) := s.index.lookup k

structure Inv (s : Arena) (n : Nat) : Prop where
  sizes : s.index.length = s.len
  nodup : (s.index.map Prod.fst).Nodup
  valid : ∀ ⦃j k⦄, s.nodes[j]? = some k → Key.valid n k j
  forward : ∀ ⦃j k⦄, s.nodes[j]? = some k → s.find k = some j
  reverse : ∀ ⦃k j⦄, s.find k = some j → s.nodes[j]? = some k

variable {s t u : Arena}

theorem empty_inv (n : Nat) : empty.Inv n := by
  constructor <;> simp [empty, find, len]

theorem bound (h : s.nodes[i]? = some k) : i < s.len :=
  (List.getElem?_eq_some_iff.mp h).choose

theorem Inv.unique (hs : s.Inv n) (hi : s.nodes[i]? = some k)
    (hj : s.nodes[j]? = some k) : i = j :=
  Option.some.inj ((hs.forward hi).symm.trans (hs.forward hj))

structure Ext (s t : Arena) : Prop where
  le : s.len ≤ t.len
  old : ∀ ⦃i : Nat⦄ ⦃k : Key⦄, s.nodes[i]? = some k → t.nodes[i]? = some k

theorem Ext.refl (s : Arena) : Ext s s := ⟨Nat.le_refl _,fun _ _ h => h⟩

theorem Ext.trans (h : Ext s t) (g : Ext t u) : Ext s u :=
  ⟨Nat.le_trans h.le g.le, fun _ _ x => g.old (h.old x)⟩

def add (s : Arena) (k : Key) : Arena :=
  ⟨s.nodes ++ [k], (k,s.len) :: s.index⟩

@[simp] theorem len_add : (s.add k).len = s.len + 1 := by simp [add, len]

@[simp] theorem last_add : (s.add k).nodes[s.len]? = some k := by
  simp [add, len]

theorem ext_add : Ext s (s.add k) := by
  refine ⟨by simp, ?_⟩
  intro i l hi
  exact (List.getElem?_append_left (bound hi)).trans hi

theorem at_add (h : (s.add k).nodes[i]? = some l) :
    s.nodes[i]? = some l ∨ (i = s.len ∧ l = k) := by
  have hi := bound h
  rw [len_add] at hi
  by_cases hx : i < s.len
  · left; exact (List.getElem?_append_left hx).symm.trans h
  · have : i = s.len := by omega
    subst i
    exact .inr ⟨rfl, Option.some.inj (h.symm.trans last_add)⟩

@[simp] theorem find_add : (s.add k).find l = if l = k then some s.len else s.find l := by
  by_cases h : l = k
  · simp [add, find, h]
  · simp [add, find, List.lookup_cons, beq_eq_false_iff_ne.mpr h,h]

theorem missing {xs : List (Key × Nat)} (h : xs.lookup k = none) :
    k ∉ xs.map Prod.fst := by
  intro he
  obtain ⟨x,hx,hk⟩ := List.mem_map.mp he
  exact (bne_iff_ne.mp (List.lookup_eq_none_iff.mp h x hx)) hk.symm

theorem add_inv (hs : s.Inv n) (hk : Key.valid n k s.len) (miss : s.find k = none) :
    (s.add k).Inv n := by
  constructor
  · simp only [add, List.length_cons, hs.sizes, len, List.length_append]
    <;> rfl
  · exact List.nodup_cons.mpr ⟨missing miss,hs.nodup⟩
  · intro i l hl
    rcases at_add hl with h|⟨rfl,rfl⟩
    · exact hs.valid h
    · exact hk
  · intro i l hl
    rw [find_add]
    rcases at_add hl with h|⟨rfl,rfl⟩
    · have hne : l ≠ k := by
        intro hsame
        subst l
        rw [hs.forward h] at miss
        contradiction
      exact (ite_eq_right hne).trans (hs.forward h)
    · simp
  · intro l i hl
    rw [find_add] at hl
    split at hl
    · cases hl; subst l; exact last_add
    · exact ext_add.old (hs.reverse hl)

def intern (s : Arena) (k : Key) : Nat × Arena :=
  match s.find k with
  | some i => (i,s)
  | none => (s.len,s.add k)

/-- Common postcondition, including a bound on new vector elements. -/
structure Grows (s t : Arena) (n cost : Nat) : Prop where
  inv : t.Inv n
  ext : Ext s t
  cap : t.len ≤ s.len + cost

theorem Inv.stay (hs : s.Inv n) (c : Nat) : Grows s s n c :=
  ⟨hs,.refl _,Nat.le_add_right _ _⟩

theorem Grows.trans {a b : Nat} (h : Grows s t n a) (g : Grows t u n b) :
    Grows s u n (a+b) :=
  ⟨g.inv,h.ext.trans g.ext,by have := h.cap; have := g.cap; omega⟩

theorem Grows.weaken {a b : Nat} (h : Grows s t n a) (hle : a ≤ b) : Grows s t n b :=
  ⟨h.inv,h.ext,by have := h.cap; omega⟩

theorem intern_spec (hs : s.Inv n) (hk : Key.valid n k s.len) :
    Grows s (s.intern k).2 n 1 ∧ (s.intern k).2.nodes[(s.intern k).1]? = some k := by
  unfold intern
  split
  next hit => exact ⟨hs.stay 1,hs.reverse hit⟩
  next miss => exact ⟨⟨add_inv hs hk miss,ext_add,Nat.le_of_eq len_add⟩,last_add⟩

end Arena

end MUMUP.Native
