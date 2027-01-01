import Certificate.Cpp.Clean

namespace MUMUP.Native.Cpp
open Triangle

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
set_option linter.unusedSimpArgs false
variable {m : Config} {s : Arena} {fuel a k : Nat} {f c : Raw}
  {t : Table} {x : Int} {xs : RawClause}

/-- The map has a unique entry for each live key. Unallocated cells in
    the total representation are exactly the C++ default initializer. -/
structure TableOK (t : Table) (a : Nat) : Prop where
  nodup : t.keys.Nodup
  init : ∀ i, i ∉ t.keys → ∀ b, t.atSign i b = ⟨0,0⟩
  keys : t.keys.length ≤ a
  count : ∀ i b, (t.atSign i b).count ≤ a

theorem TableOK.empty : TableOK base 0 := ⟨.nil,fun _ _ _ => rfl,Nat.le_refl _,
  fun _ _ => Nat.le_refl _⟩

theorem TableOK.next (h : TableOK t a) (k : Nat) (x : Int) :
    TableOK (update k t x) (a+1) := by
  constructor
  · simp only [update]
    split
    · exact h.nodup
    · exact List.nodup_cons.mpr ⟨by assumption,h.nodup⟩
  · intro i hi b
    have ne : x.natAbs ≠ i := by
      intro he
      apply hi
      simp only [update,← he]; split <;> simp_all
    have miss : i ∉ t.keys := by
      intro hi'; apply hi
      simp only [update]; split <;> simp [hi']
    simp [update,occurs,ne,h.init _ miss]
  · have := h.keys; simp only [update]; split <;> simp <;> omega
  · intro i b
    have := h.count i b
    simp only [update,Hit.bump]
    split
    · split <;> simp <;> omega
    · omega

theorem TableOK.row_bound (h : TableOK t a) (xs : RawClause) (k : Nat) :
    TableOK (row t (xs,k)) (a+xs.length) := by
  unfold row
  dsimp only
  induction xs generalizing t a with
  | nil => exact h
  | cons x xs ih =>
    rw [List.foldl_cons,List.length_cons,show a+(xs.length+1) = a+1+xs.length by omega]
    exact ih (h.next k x)

theorem tally_ok (f : Raw) : TableOK (tally f) (weight f) := by
  induction f using snocInduction with
  | nil => exact .empty
  | snoc l c ih =>
    rw [tally_snoc,weight_snoc]
    have h := ih.row_bound c l.length
    exact ⟨h.nodup,h.init,Nat.le_succ_of_le h.keys,fun i b => Nat.le_succ_of_le (h.count i b)⟩

private def writeOcc (o : Bool → Hit) (pol : Bool) (k : Nat) (b : Bool) :=
  if b = pol then (o pol).bump k else o b

private theorem update_eq (t : Table) (k : Nat) (x : Int) :
    update k t x = storeEntry t (update k t x).keys x.natAbs
      (writeOcc (t.atSign x.natAbs) (decide (x > 0)) k) := by
  unfold update storeEntry
  congr 1
  funext i b
  by_cases he : x.natAbs = i
  · subst i
    cases b <;> cases hp : decide (x > 0) <;> simp [occurs,writeOcc,hp]
  · simp [occurs,he]

private theorem extend_ok (room : t.keys.length < m.capacity) :
    extendDomain m t.keys x.natAbs = some (update k t x).keys := by
  unfold extendDomain update
  dsimp only
  split <;> simp_all

private def rowState (k : Nat) (c f : Raw) (s : Arena) (t : Table) := ((k,t,c,f,(),()),s)

private theorem count_step (hm : m.Valid) (ht : TableOK t a) (hx : validLit m.vars x)
    (room : a < m.capacity) :
    perItem m (fuel+1) Source.body_57_46 x (rowState k c f s t) =
      some (.normal,rowState k c f s (update k t x)) := by
  have dom := extend_ok (k:=k) (x:=x) (t:=t) (m:=m) (Nat.lt_of_le_of_lt ht.keys room)
  have safe (b : Bool) : (t.atSign x.natAbs b).count < wordMax :=
    Nat.lt_of_le_of_lt (ht.count _ _) (Nat.lt_trans room hm.headroom)
  have idx := var_run (fuel:=fuel) (m:=m) (s:=s) (valid_signed hm hx)
  rw [update_eq]
  cases pol : decide (x > 0) <;>
    cpp_eval [perItem,rowState,Source.body_57_46,idx,check_run (fuel:=fuel),dom,
      Int.natCast_zero,pol,safe,eq_self]
  all_goals
    split
    all_goals
      cpp_eval []
      congr 6
      funext b
      cases b <;> simp [writeOcc,Hit.bump, *]

private theorem row_run (hm : m.Valid) (ht : TableOK t a) (hv : validClause m.vars xs)
    (room : a + xs.length ≤ m.capacity) :
    drive (perItem m (fuel+1) Source.body_57_46) xs (rowState k c f s t) =
      some (.normal,rowState k c f s (row t (xs,k))) := by
  unfold row
  dsimp only
  induction xs generalizing t a with
  | nil => rfl
  | cons x xs ih =>
    rw [List.length_cons] at room
    rw [drive,count_step hm ht (hv x (by simp)) (by omega)]
    exact ih (ht.next k x) (fun y hy => hv y (List.mem_cons_of_mem x hy)) (by omega)

/-- A counted loop over a stable vector. Prefixes supply the induction
    invariant. The body sees the actual next element at prefix.length. -/
theorem indexed_run {σ : Type} {r : Ty} {body : Nat → σ → Option (Flow r × σ)}
    {state : Raw → σ} {v : Raw}
    (step : ∀ l x u, v = l ++ x :: u →
      body l.length (state l) = some (.normal,state (l++[x]))) :
    drive body (List.range v.length) (state []) = some (.normal,state v) := by
  have go (l : Raw) : ∀ u, v = l ++ u →
      Pass body (List.range l.length) (state []) (state l) := by
    induction l using snocInduction with
    | nil => exact fun _ _ => .nil
    | snoc l x ih =>
      intro u h
      rw [List.append_assoc,List.singleton_append] at h
      rw [List.length_append,List.length_singleton,List.range_succ]
      exact (ih (x::u) h).snoc (step _ _ _ h)
  exact (go v [] (List.append_nil _).symm).done

theorem weight_append (l u : Raw) : weight (l++u) = weight l + weight u := by
  simp [weight]; omega

def countState (c f : Raw) (s : Arena) (t : Table) := ((t,c,f,(),()),s)

theorem count_run (hm : m.Valid) (hc : validRaw m.vars c)
    (room : weight c ≤ m.capacity) :
    drive (perItem m (fuel+1) Source.body_57_31) (List.range c.length) (countState c f s base) =
      some (.normal,countState c f s (tally c)) := by
  apply indexed_run (state:=fun l => countState c f s (tally l))
  intro l xs u eq
  have read : c[l.length]? = some xs := by simp [eq]
  have valid := hc xs (List.mem_of_getElem? read)
  have bound := room
  rw [eq,weight_append,weight_cons] at bound
  have loop := row_run (fuel:=fuel) (k:=l.length) (c:=c) (f:=f) (s:=s)
    hm (tally_ok l) valid (by omega)
  rw [tally_snoc]
  cpp_eval [perItem,countState,Source.body_57_31,read]
  erw [loop]
  rfl

#print axioms tally_ok
#print axioms count_run
end MUMUP.Native.Cpp
