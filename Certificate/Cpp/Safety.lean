import Certificate.Cpp.StatementsSafe
import Certificate.Cpp.Solve

/-! Simultaneous preservation over the entire call graph, including both
    independent decide receivers. Successful calls return representable
    values. Totality at solve follows from the separate refinement theorem. -/
namespace MUMUP.Native.Cpp.Memory

variable {m : Config} {s : Arena} {f : Raw} {r : Ty}

theorem finish_ok {c : Flow r} {v : r.Val}
    (hc : control m c) (h : finish c = some v) : value m r v := by
  cases c with
  | ret a => cases h; exact hc
  | normal => cases r <;> cases h; trivial
  | _ => contradiction

theorem source_calls (hm : m.Valid) (depth : Nat) : calls m (run m depth) := by
  induction depth with
  | zero =>
    intro f ρ s v u hr hs h
    contradiction
  | succ depth ih =>
    intro f ρ s v u hr hs h
    rw [enter,invoke] at h
    obtain ⟨⟨c,_,_⟩,body,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,endCall,last⟩ := Option.map_eq_some_iff.mp rest
    cases last
    obtain ⟨hc,_,hu⟩ := stmt_ok hm ih (source_widths f) hr hs body
    exact ⟨finish_ok hc endCall,hu⟩

theorem input_ok (hm : m.Valid) (valid : validRaw m.vars f) (space : Fits m f) :
    formula m f := by
  obtain ⟨φ,rfl⟩ := enc_onto valid
  have cap : weight (enc φ) ≤ m.capacity := by
    have b := (Nat.max_le.mp (space φ rfl)).1
    unfold Arena.demand at b
    rw [← weight_enc] at b
    omega
  exact ⟨Nat.le_trans (length_le_weight _) cap,fun _ mem =>
    ⟨Nat.le_trans (clause_le_weight mem) cap,fun _ hx => valid_signed hm (valid _ mem _ hx)⟩⟩

theorem solve_args (hm : m.Valid) (valid : validRaw m.vars f) (space : Fits m f) :
    locals m (g:=Fn.args .solve) ((m.vars,f),(),()) :=
  ⟨⟨⟨vars_word hm,input_ok hm valid space⟩,fun _ => trivial⟩,⟨⟨trivial,fun _ => trivial⟩,trivial⟩⟩

/-- The three large live objects just before solve exits are included in
    the representation theorem, even though the caller sees only a Boolean. -/
theorem objects (hm : m.Valid) (φ : CNF m.vars) (space : required φ ≤ m.capacity)
    (fuel : Nat) :
    formula m (enc (unifiedReduction φ)) ∧
    ∃ red orig : Arena, Heap m red ∧ Heap m orig ∧ red.Inv m.vars ∧ orig.Inv m.vars ∧
      run m (fuel+7) .decide (enc (unifiedReduction φ),()) Arena.empty =
        some (compressedDecision (unifiedReduction φ),red) ∧
      run m (fuel+7) .decide (enc φ,()) Arena.empty = some (unifiedDecision φ,orig) := by
  have bounds := Nat.max_le.mp space
  have origOk := input_ok hm (enc_valid φ) ((fits_enc φ).mpr space)
  have cap : buildCost φ ≤ m.capacity := by
    have b := bounds.1
    unfold Arena.demand at b
    omega
  have calls' := source_calls hm (fuel+7)
  have reduction := reduction_run (s:=Arena.empty) (fuel:=fuel+3) hm φ cap
  have args : locals m (g:=Fn.args .reduce) (enc φ,(),()) :=
    ⟨⟨origOk,fun _ => trivial⟩,⟨⟨trivial,fun _ => trivial⟩,trivial⟩⟩
  have redOk := (calls' .reduce args (Heap.empty _) reduction).1
  obtain ⟨r,hr,_,or⟩ := decide_run (fuel:=fuel) hm (Arena.empty_inv m.vars) (unifiedReduction φ)
    (by simpa [Arena.empty,Arena.len] using bounds.2)
  obtain ⟨q,hq,_,oq⟩ := decide_run (fuel:=fuel) hm (Arena.empty_inv m.vars) φ
    (by simpa [Arena.empty,Arena.len] using bounds.1)
  have decArgs : ∀ v : Raw, formula m v → locals m (g:=Fn.args .decide) (v,()) :=
    fun _ hv => ⟨⟨hv,fun _ => trivial⟩,trivial⟩
  exact ⟨redOk,r.2,q.2,(calls' .decide (decArgs _ redOk) (Heap.empty _) hr).2,
    (calls' .decide (decArgs _ origOk) (Heap.empty _) hq).2,or.grows.inv,oq.grows.inv,
    hr,by simpa only [unifiedDecision,ite_self] using hq⟩

#print axioms source_calls
#print axioms objects
end MUMUP.Native.Cpp.Memory
