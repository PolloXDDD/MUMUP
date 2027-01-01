import Certificate.Decode

namespace MUMUP.Native

def smartExpr {n : Nat} (o : Bool) (x y : Expr n) :=
  if o then smartOr x y else smartAnd x y

def zipExpr {n : Nat} (o : Bool) (x y : Expr n) :=
  if o then compressedOr x y else compressedAnd x y

namespace Arena

variable {s t : Arena} {n p q i j c : Nat} {x y : Expr n} {o : Bool}

/-- Result of an arena operation including prefix, size and representation. -/
structure Out (s : Arena) (e : Expr n) (c : Nat) (r : Nat × Arena) : Prop where
  grows : Grows s r.2 n c
  rep : r.2.Rep r.1 e

variable {r u : Nat × Arena}

theorem Out.stay (hs : s.Inv n) (h : s.Rep i x) : Out s x c (i,s) :=
  ⟨hs.stay _,h⟩

theorem Out.chain {a b : Nat} (h : Grows s t n a) (g : Out t x b r) :
    Out s x (a+b) r := ⟨h.trans g.grows,g.rep⟩

theorem Out.weaken {a b : Nat} (h : Out s x a r) (le : a ≤ b) :
    Out s x b r := ⟨h.grows.weaken le, h.rep⟩

def constant (s : Arena) (b : Bool) := s.intern (.con b)
def atom (s : Arena) (v : Nat) (pol : Bool) := s.intern ⟨1,v,pol.toNat⟩

theorem constant_spec (hs : s.Inv n) (b : Bool) :
    Out s (.constant (n := n) b) 1 (s.constant b) :=
  let h := intern_spec hs (Key.con_valid b)
  ⟨h.1,.con h.2⟩

theorem atom_spec (hs : s.Inv n) (l : Literal n) :
    Out s (.atom l) 1 (s.atom (l.var.val+1) l.positive) :=
  let h := intern_spec hs (Key.atm_valid l)
  ⟨h.1,.atm h.2⟩

theorem binary_spec (hs : s.Inv n) (hx : s.Rep p x) (hy : s.Rep q y) (o : Bool) :
    Out s (fork o x y) 1 (s.intern (.bin o p q)) := by
  have h := intern_spec (k := .bin o p q) hs (Key.bin_valid hx.bound hy.bound)
  exact ⟨h.1, .branch h.2 (hx.keep h.1.ext) (hy.keep h.1.ext)⟩

/-- Total access for the abstract calculation. In every use, the separate
    successful read lemma or representation predicate excludes the fallback. -/
def node (s : Arena) (j : Nat) : Key := s.nodes[j]?.getD default

theorem read_node {k : Key} (h : s.nodes[j]? = some k) : s.node j = k := by
  simp [node, h]

theorem Rep.read_node_eq (h : s.Rep i x) : s.nodes[i]? = some (s.node i) := by
  simp [node,List.getElem?_eq_getElem (l:=s.nodes) h.bound]

def smart (s : Arena) (o : Bool) (p q : Nat) : Nat × Arena :=
  let a := s.node p
  let b := s.node q
  if a.tag == 0 && a.a == o.toNat then (p,s)
  else if b.tag == 0 && b.a == o.toNat then (q,s)
  else if a.tag == 0 then (q,s)
  else if b.tag == 0 then (p,s)
  else s.intern (.bin o p q)

def opposite (a b : Key) : Bool :=
  a.tag == 1 && b.tag == 1 && a.a == b.a && a.b != b.b

def compressed (s : Arena) (o : Bool) (p q : Nat) : Nat × Arena :=
  if p = q then (p,s)
  else if opposite (s.node p) (s.node q) then s.constant o
  else s.smart o p q

private def asBit : Expr n → Option Bool
  | .constant b => some b
  | _ => none

private def asAtom : Expr n → Option (Nat × Nat)
  | .atom l => some (l.var.val+1,l.positive.toNat)
  | _ => none

private theorem Rep.atmInfo (h : s.Rep p x) :
    (if (s.node p).tag == 1 then some ((s.node p).a,(s.node p).b) else none) =
      asAtom x := by
  cases h with
  | con k | atm k | and k _ _ | or k _ _ => rw [read_node k]; rfl

theorem opposite_spec (hx : s.Rep p x) (hy : s.Rep q y) :
    opposite (s.node p) (s.node q) = complementary x y := by
  let f : Option (Nat × Nat) → Option (Nat × Nat) → Bool :=
    fun a b => match a,b with
    | some (v,w), some (v',w') => v == v' && w != w'
    | _,_ => false
  have aux (a b : Key) :
      opposite a b = f (if a.tag == 1 then some (a.a,a.b) else none)
                         (if b.tag == 1 then some (b.a,b.b) else none) := by
    unfold opposite
    cases a.tag == 1 <;> cases b.tag == 1 <;> rfl
  rw [aux,hx.atmInfo,hy.atmInfo]
  cases x <;> cases y <;> try rfl
  rename_i a b
  rcases a with ⟨⟨v,hv⟩,s⟩
  rcases b with ⟨⟨w,hw⟩,t⟩
  cases s <;> cases t <;> simp [asAtom,f,complementary, Bool.toNat] <;> rfl

private theorem isCon (h : s.Rep p x) :
    ((s.node p).tag == 0) = (asBit x).isSome := by
  cases h with
  | con k | atm k | and k _ _ | or k _ _ => rw [read_node k]; rfl

private theorem absorbing (h : s.Rep p x) (o : Bool) :
    ((s.node p).tag == 0 && (s.node p).a == o.toNat) = (asBit x == some o) := by
  cases h with
  | con k => rename_i b; rw [read_node k]; cases b <;> cases o <;> rfl
  | atm k | and k _ _ | or k _ _ => rw [read_node k]; rfl

theorem smart_spec (hs : s.Inv n) (hx : s.Rep p x) (hy : s.Rep q y) (o : Bool) :
    Out s (smartExpr o x y) 1 (s.smart o p q) := by
  unfold smart
  dsimp only
  rw [absorbing hx,absorbing hy,isCon hx,isCon hy]
  have hl := Out.stay (c:=1) hs hx
  have hr := Out.stay (c:=1) hs hy
  have hb := binary_spec hs hx hy o
  rcases x with ⟨_ | _⟩ | l | ⟨a,b⟩ | ⟨a,b⟩ <;>
    rcases y with ⟨_ | _⟩ | r | ⟨c,d⟩ | ⟨c,d⟩ <;>
    cases o <;> first | exact hl | exact hr | exact hb

theorem compressed_spec (hs : s.Inv n) (hx : s.Rep p x) (hy : s.Rep q y) (o : Bool) :
    Out s (zipExpr o x y) 1 (s.compressed o p q) := by
  have he : zipExpr o x y =
      (if exprEqual x y then x else if complementary x y then .constant o else smartExpr o x y) := by
    cases o <;> rfl
  rw [he,compressed,opposite_spec hx hy]
  simp only [hs.id_iff hx hy]
  split
  · exact .stay hs hx
  · split
    · exact constant_spec hs o
    · exact smart_spec hs hx hy o

#print axioms compressed_spec

end Arena
end MUMUP.Native
