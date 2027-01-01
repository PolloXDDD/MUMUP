import Certificate.Minimum

namespace MUMUP.Native

theorem snocInduction {α : Type} {P : List α → Prop} (nil : P [])
    (snoc : ∀ l x, P l → P (l++[x])) (l : List α) : P l := by
  suffices ∀ l : List α, P l.reverse from by simpa using this l.reverse
  intro xs
  induction xs with
  | nil => exact nil
  | cons x l ih => simpa only [List.reverse_cons] using snoc _ x ih

namespace Triangle
structure Hit where
  count : Nat
  last : Nat
  deriving Inhabited, DecidableEq, Repr

def Hit.bump (h : Hit) (k : Nat) :=
  if h.count == 0 || h.last != k then (⟨h.count+1,k⟩ : Hit) else h

@[simp] theorem Hit.bump_idem (h : Hit) (k : Nat) : (h.bump k).bump k = h.bump k := by
  unfold Hit.bump; split <;> simp_all

/-- An entry at i consists of the two Hit values. The keys list is an
    unordered support. Iteration will use the strict order of map<Id,Occ>. -/
structure Table where
  keys : List Nat
  atSign : Nat → Bool → Hit

def base : Table := ⟨[], fun _ _ => ⟨0,0⟩⟩

def occurs (i : Nat) (b : Bool) (x : Int) : Bool :=
  x.natAbs == i && decide (x > 0) == b

def update (k : Nat) (t : Table) (x : Int) : Table :=
  ⟨if x.natAbs ∈ t.keys then t.keys else x.natAbs :: t.keys,
   fun i b => if occurs i b x then (t.atSign i b).bump k else t.atSign i b⟩

def row (t : Table) (z : RawClause × Nat) := z.1.foldl (update z.2) t
def tally (f : Raw) := f.zipIdx.foldl row base

variable {n i k : Nat} {b : Bool} {t : Table} {c : RawClause} {f : Raw}

theorem row_at (t : Table) (c : RawClause) (k i : Nat) (b : Bool) :
    (row t (c,k)).atSign i b =
      if c.any (occurs i b) then (t.atSign i b).bump k else t.atSign i b := by
  unfold row
  dsimp
  induction c generalizing t with
  | nil => rfl
  | cons x c ih =>
    rw [List.foldl_cons,ih,List.any_cons]
    simp only [update]
    cases c.any (occurs i b) <;> cases occurs i b x <;> simp

theorem row_mem (t : Table) (c : RawClause) (k i : Nat) :
    i ∈ (row t (c,k)).keys ↔ i ∈ t.keys ∨ ∃ x ∈ c, x.natAbs = i := by
  unfold row
  dsimp
  induction c generalizing t with
  | nil => simp
  | cons x c ih =>
    rw [List.foldl_cons,ih]
    simp only [update,List.mem_cons]
    by_cases h : x.natAbs ∈ t.keys
    · simp only [h,↓reduceIte]; grind
    · simp only [h,↓reduceIte,List.mem_cons]; grind

theorem row_nodup (h : t.keys.Nodup) (c : RawClause) (k : Nat) :
    (row t (c,k)).keys.Nodup := by
  unfold row
  dsimp
  induction c generalizing t with
  | nil => exact h
  | cons x c ih =>
    rw [List.foldl_cons]
    apply ih
    simp only [update]
    split <;> simp_all

theorem tally_snoc (f : Raw) (c : RawClause) :
    tally (f++[c]) = row (tally f) (c,f.length) := by
  simp [tally,List.zipIdx_append,List.foldl_append]

theorem tally_mem : i ∈ (tally f).keys ↔ ∃ c ∈ f, ∃ x ∈ c, x.natAbs = i := by
  induction f using snocInduction with
  | nil => simp [tally,base]
  | snoc l c ih =>
    rw [tally_snoc,row_mem,ih]
    simp only [List.mem_append,List.mem_singleton]; grind

theorem tally_nodup (f : Raw) : (tally f).keys.Nodup := by
  induction f using snocInduction with
  | nil => exact .nil
  | snoc l c ih => rw [tally_snoc]; exact row_nodup ih _ _

def rows (f : Raw) (i : Nat) (b : Bool) :=
  f.zipIdx.filter (fun z => z.1.any (occurs i b))

def summary (zs : List (RawClause × Nat)) : Hit :=
  ⟨zs.length,(zs.getLast?.map Prod.snd).getD 0⟩

theorem rows_snoc (f : Raw) (c : RawClause) (i : Nat) (b : Bool) :
    rows (f++[c]) i b =
      if c.any (occurs i b) then rows f i b ++ [(c,f.length)] else rows f i b := by
  cases h : c.any (occurs i b) <;> simp [rows,List.zipIdx_append,h]

theorem last_lt (h : (rows f i b).length ≠ 0) :
    (summary (rows f i b)).last < f.length := by
  have hne : rows f i b ≠ [] := by intro e; simp [e] at h
  have g := List.getLast?_eq_some_getLast hne
  have hh := (List.mem_filter.mp (List.mem_of_getLast? g)).1
  obtain ⟨hget,_⟩ := List.getElem?_eq_some_iff.mp (List.mem_zipIdx_iff_getElem?.mp hh)
  simp only [summary,g,Option.map_some,Option.getD_some]
  exact hget

theorem bump_summary (f : Raw) (c : RawClause) (i : Nat) (b : Bool) :
    (summary (rows f i b)).bump f.length =
      summary (rows f i b ++ [(c,f.length)]) := by
  have hor : (summary (rows f i b)).count == 0 ||
      (summary (rows f i b)).last != f.length := by
    by_cases h : (rows f i b).length = 0
    · simp [summary,h]
    · simp [Nat.ne_of_lt (last_lt h)]
  rw [Hit.bump,ite_eq_left hor]
  simp [summary,List.getLast?_append]

theorem tally_at (f : Raw) (i : Nat) (b : Bool) :
    (tally f).atSign i b = summary (rows f i b) := by
  induction f using snocInduction with
  | nil => rfl
  | snoc l c ih =>
    rw [tally_snoc,row_at,ih,rows_snoc]
    split
    · exact bump_summary _ _ _ _
    · rfl

theorem count_le (f : Raw) (i : Nat) (b : Bool) :
    ((tally f).atSign i b).count ≤ f.length := by
  rw [tally_at]
  exact Nat.le_trans (List.length_filter_le _ _) (Nat.le_of_eq List.length_zipIdx)

theorem valid_key (h : validRaw n f) (g : i ∈ (tally f).keys) :
    0 < i ∧ i ≤ n := by
  obtain ⟨c,hc,x,hx,rfl⟩ := tally_mem.mp g
  exact ⟨Int.natAbs_pos.mpr (h c hc x hx).1,(h c hc x hx).2⟩

theorem present_key (h : ((tally f).atSign i b).count = 1) :
    i ∈ (tally f).keys := by
  rw [tally_at] at h
  obtain ⟨⟨c,k⟩,hc⟩ := List.length_eq_one_iff.mp (show (rows f i b).length = 1 from h)
  have mem : (c,k) ∈ rows f i b := by simp [hc]
  obtain ⟨hz,hy⟩ := List.mem_filter.mp mem
  obtain ⟨x,hx,ho⟩ := List.any_eq_true.mp hy
  have hget := List.mem_zipIdx_iff_getElem?.mp hz
  simp [occurs] at ho
  exact tally_mem.mpr ⟨c,List.mem_of_getElem? hget,x,hx,
    ho.1⟩

#print axioms tally_at
end Triangle
end MUMUP.Native
