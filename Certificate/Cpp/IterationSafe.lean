import Certificate.Cpp.MutationsSafe

namespace MUMUP.Native.Cpp.Memory

variable {d : Dispatch} {m : Config} {g : Ctx} {ρ τ : Env g} {s u : Arena}
  {t r : Ty} {α σ : Type} {ctl : Flow r} {a b : σ} {xs : List α}
set_option maxHeartbeats 1200000

theorem range_ok (hm : m.Valid) (hd : calls m d) (hr : locals m ρ)
    {dom : Range g t} {vs : List t.Val} (ok : range dom) (hs : Heap m s)
    (h : dom.run d m ρ s = some (vs,u)) :
    (∀ x ∈ vs, value m t x) ∧ Heap m u := by
  cases dom <;> rw [Range.run] at h <;> rw [range] at ok
  case clauses | literals =>
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs h
    exact ⟨hv.2,hu⟩
  case revClauses | revLits =>
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    exact ⟨fun _ mem => hv.2 _ (List.mem_reverse.mp mem),hu⟩
  case below =>
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    dsimp only at last
    split at last <;> cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    exact ⟨fun _ e => Nat.le_trans (Nat.le_of_lt (List.mem_range.mp e)) hv,hu⟩
  case through one e =>
    obtain ⟨⟨v,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    dsimp only at last
    split at last <;> cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    refine ⟨?_,hu⟩
    intro i mem
    cases one
    · exact Nat.le_trans (Nat.le_of_lt_succ (List.mem_range.mp mem)) hv
    · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp mem
      exact Nat.le_trans (List.mem_range.mp hj) hv

theorem drive_ok {action : α → σ → Option (Flow r × σ)} {I : σ → Prop}
    (step : ∀ x ∈ xs, ∀ a b c, I a → action x a = some (c,b) → control m c ∧ I b)
    (ha : I a) (h : drive action xs a = some (ctl,b)) : control m ctl ∧ I b := by
  induction xs generalizing a with
  | nil => cases h; exact ⟨trivial,ha⟩
  | cons x xs ih =>
    rw [drive] at h
    obtain ⟨⟨c,w⟩,hw,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨hc,hi⟩ := step _ List.mem_cons_self _ _ _ ha hw
    have recStep := ih (fun y hy => step y (List.mem_cons_of_mem _ hy)) hi
    cases c
    · exact recStep last
    · cases last; exact ⟨trivial,hi⟩
    · exact recStep last
    · cases last; exact ⟨hc,hi⟩

/-- The induction principle for the least partial fixed point covers
    arbitrarily long successful executions. No maximum iteration count
    is assumed. Totality of rewrite is proved separately by the cursor. -/
theorem while_ok {c : σ → Option (Bool × σ)} {body : σ → Option (Flow r × σ)}
    {I : σ → Prop}
    (test : ∀ a b go, I a → c a = some (go,b) → I b)
    (step : ∀ a b ctl, I a → body a = some (ctl,b) → control m ctl ∧ I b)
    (ha : I a) (h : repeatWhile c body a = some (ctl,b)) : control m ctl ∧ I b := by
  refine repeatWhile.partial_correctness c body
    (fun st out => I st → control m out.1 ∧ I out.2) ?_ a _ h ha
  intro f ih st z he hi
  obtain ⟨⟨go,w⟩,hw,rest⟩ := Option.bind_eq_some_iff.mp he
  have hw' := test _ _ _ hi hw
  dsimp only at rest
  split at rest
  · obtain ⟨⟨flow,v⟩,hv,last⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨hf,hv'⟩ := step _ _ _ hw' hv
    cases flow
    · exact ih _ _ last hv'
    · cases last; exact ⟨trivial,hv'⟩
    · exact ih _ _ last hv'
    · cases last; exact ⟨hf,hv'⟩
  · cases rest; exact ⟨trivial,hw'⟩

theorem writes_ok {action : α → σ → Option (α × σ)} {ys : List α}
    {I : σ → Prop} {P : α → Prop}
    (step : ∀ x a b y, P x → I a → action x a = some (y,b) → P y ∧ I b)
    (hx : buffer m P xs) (ha : I a) (h : writeRange action xs a = some (ys,b)) :
    buffer m P ys ∧ I b ∧ ys.length = xs.length := by
  induction xs generalizing a ys with
  | nil => cases h; exact ⟨buffer.nil,ha,rfl⟩
  | cons x xs ih =>
    rw [writeRange] at h
    obtain ⟨⟨y,w⟩,hw,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨zs,_⟩,hz,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨px,pxs⟩ := List.forall_mem_cons.mp hx.2
    obtain ⟨py,hi⟩ := step _ _ _ _ px ha hw
    obtain ⟨pz,hb,e⟩ := ih ⟨Nat.le_trans (Nat.le_succ _) hx.1,pxs⟩ hi hz
    have eq : (y::zs).length = (x::xs).length := congrArg Nat.succ e
    exact ⟨⟨eq.symm ▸ hx.1,List.forall_mem_cons.mpr ⟨py,pz.2⟩⟩,hb,eq⟩

theorem TableOK.store {z : Triangle.Table} {ks : List Nat} {i : Nat} {o : Bool → Triangle.Hit}
    (hz : TableOK m z) (hi : word i) (ho : occ o)
    (he : extendDomain m z.keys i = some ks) : TableOK m (storeEntry z ks i o) := by
  have dom : buffer m word ks ∧ ks.Nodup ∧ i ∈ ks ∧ z.keys ⊆ ks := by
    unfold extendDomain at he
    split at he
    next mem =>
      cases he
      exact ⟨hz.keys,hz.unique,mem,List.Subset.refl _⟩
    next miss =>
      split at he
      next room =>
        cases he
        exact ⟨⟨room,List.forall_mem_cons.mpr ⟨hi,hz.keys.2⟩⟩,
          List.nodup_cons.mpr ⟨miss,hz.unique⟩,List.mem_cons_self,List.subset_cons_of_subset _
            (List.Subset.refl _)⟩
      contradiction
  refine ⟨dom.1,dom.2.1,?_,?_⟩
  · intro j
    simp only [storeEntry]
    split
    · exact ho
    · exact hz.cells j
  · intro j hj b
    have ne : i ≠ j := fun e => hj (e ▸ dom.2.2.1)
    simp only [storeEntry,ite_eq_right ne]
    exact hz.absent j (fun mem => hj (dom.2.2.2 mem)) b

end MUMUP.Native.Cpp.Memory
