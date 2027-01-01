import Certificate.Reference

namespace MUMUP.Native
abbrev RawClause := List Int
abbrev Raw := List RawClause

variable {n : Nat}

def lit (x : Literal n) : Int :=
  if x.positive then (↑(x.var.val + 1) : Int) else -(↑(x.var.val + 1) : Int)

def encC (c : Clause n) := c.map lit
def enc (f : CNF n) := f.map encC

def validLit (n : Nat) (x : Int) := x ≠ 0 ∧ x.natAbs ≤ n
def validRaw (n : Nat) (f : Raw) := ∀ c ∈ f, ∀ l ∈ c, validLit n l

@[simp] theorem lit_var (x : Literal n) : (lit x).natAbs = x.var.val+1 := by
  unfold lit; split <;> simp <;> omega

@[simp] theorem lit_pos (x : Literal n) : decide (lit x > 0) = x.positive := by
  rcases x with ⟨v, _ | _⟩ <;> simp [lit] <;> omega

@[simp] theorem lit_neg (x : Literal n) : decide (lit x < 0) = !x.positive := by
  rcases x with ⟨v, _ | _⟩ <;> simp [lit] <;> omega

theorem lit_valid (x : Literal n) : validLit n (lit x) := by
  rw [validLit,← Int.natAbs_pos,lit_var]
  exact ⟨Nat.succ_pos _,x.var.isLt⟩

theorem lit_onto {z : Int} (h : validLit n z) : ∃ x : Literal n, lit x = z := by
  unfold validLit at h
  refine ⟨⟨⟨z.natAbs-1,by omega⟩,decide (z > 0)⟩,?_⟩
  simp [lit]; split <;> omega

theorem lit_inj {x y : Literal n} (h : lit x = lit y) : x = y := by
  have hv := congrArg Int.natAbs h
  rw [lit_var,lit_var] at hv
  have he := congrArg (fun z : Int => decide (z > 0)) h
  simp only [lit_pos] at he
  rcases x with ⟨x,b⟩
  rcases y with ⟨y,c⟩
  have heq : x = y := Fin.ext (Nat.succ.inj hv)
  have hbc : b = c := he
  rw [heq,hbc]

@[simp] theorem enc_len (f : CNF n) : (enc f).length = f.length := List.length_map _
@[simp] theorem encC_len (c : Clause n) : (encC c).length = c.length := List.length_map _

theorem enc_valid (f : CNF n) : validRaw n (enc f) := by
  intro c hc l hl
  obtain ⟨c,_,rfl⟩ := List.mem_map.mp hc
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp hl
  exact lit_valid x

theorem map_onto {α β : Type} (g : α → β) (l : List β)
    (h : ∀ x ∈ l, ∃ y, g y = x) : ∃ ls : List α, ls.map g = l := by
  induction l with
  | nil => exact ⟨[],rfl⟩
  | cons a l ih =>
    obtain ⟨y,rfl⟩ := h a (by simp)
    obtain ⟨ls,rfl⟩ := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    exact ⟨y::ls,rfl⟩

theorem enc_onto {f : Raw} (h : validRaw n f) : ∃ φ : CNF n, enc φ = f := by
  apply map_onto encC
  intro c hc
  apply map_onto lit
  exact fun z hz => lit_onto (h c hc z hz)

theorem map_inj {α β : Type} {g : α → β} {l r : List α}
    (h : ∀ {x y}, g x = g y → x = y) (e : l.map g = r.map g) : l = r := by
  induction l generalizing r with
  | nil => simpa using e.symm
  | cons a l ih =>
    cases r with
    | nil => contradiction
    | cons b r =>
      obtain ⟨he,ht⟩ := List.cons.inj e
      rw [h he, ih ht]

theorem enc_inj {φ ψ : CNF n} (h : enc φ = enc ψ) : φ = ψ :=
  map_inj (g := encC) (fun e => map_inj (g := lit) (fun h => lit_inj h) e) h

def pivots (n : Nat) := (List.range n).map Nat.succ

theorem finRange_val : (List.finRange n).map Fin.val = List.range n := by
  apply List.ext_getElem <;> simp

theorem pivots_eq : pivots n = (List.finRange n).map (fun i => i.val+1) := by
  rw [pivots,← finRange_val,List.map_map]; rfl

end MUMUP.Native
