import Certificate.Cpp.ExpressionsSafe

namespace MUMUP.Native.Cpp.Memory

variable {d : Dispatch} {m : Config} {g : Ctx} {ρ τ : Env g} {s u : Arena} {t : Ty}
set_option maxHeartbeats 1500000

theorem rhs_ok (hm : m.Valid) (hd : calls m d) (hr : locals m ρ)
    {e : RHS g t} {v : t.Val} (ok : rhs e) (hs : Heap m s)
    (h : e.run d m ρ s = some (v,τ,u)) :
    value m t v ∧ locals m τ ∧ Heap m u := by
  cases e with
  | expr e =>
    rw [RHS.run] at h
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr (e:=e) ok hs hx
    exact ⟨hv,hr,hu⟩
  | decideOn p e =>
    rw [RHS.run] at h
    obtain ⟨⟨f,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr (e:=e) ok hs hx
    have hp := (hr.read p).1
    dsimp only at rest
    split at rest
    · obtain ⟨⟨_,_⟩,hc,last⟩ := Option.bind_eq_some_iff.mp rest
      cases last
      have args : locals m (g:=Fn.args .decide) (f,()) := ⟨⟨hv,fun _ => trivial⟩,trivial⟩
      obtain ⟨_,ha⟩ := hd .decide args hp.2 hc
      exact ⟨trivial,hr.put p ⟨⟨hp.1,ha⟩,fun _ => trivial⟩,hu⟩
    · contradiction

theorem mut_ok (hm : m.Valid) (hd : calls m d) (hr : locals m ρ)
    {op : Mut g} (ok : mutation op) (hs : Heap m s)
    (h : op.run d m ρ s = some (τ,u)) :
    locals m τ ∧ Heap m u := by
  cases op <;> rw [Mut.run] at h <;> simp only [mutation,Bool.and_eq_true] at ok
  case assign p e =>
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok.1 hs hx
    exact ⟨hr.put p ⟨hv,fun eq => False.elim (bne_iff_ne.mp ok.2 eq)⟩,hu⟩
  case call e =>
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    exact ⟨hr,(expr_ok hm hd hr ok hs hx).2.1⟩
  case pushNode e =>
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,hw,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    exact ⟨hr,hu.nodes.push hv hw,hu.entries,hu.unique⟩
  case popNode =>
    split at h <;> cases h
    refine ⟨hr,⟨?_,fun _ mem => hs.nodes.2 _ (List.dropLast_subset _ mem)⟩,
      hs.entries,hs.unique⟩
    rw [List.length_dropLast]
    exact Nat.le_trans (Nat.sub_le _ _) hs.nodes.1
  case pushFrame p e =>
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,hw,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    unfold Stack.push at hw
    split at hw
    next room =>
      cases hw
      exact ⟨hr.put p ⟨⟨room,List.forall_mem_cons.mpr ⟨hv,(hr.read p).1.2⟩⟩,
        fun _ => trivial⟩,hu⟩
    contradiction
  case popFrame p =>
    obtain ⟨_,hw,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    unfold Stack.pop at hw
    split at hw <;> cases hw
    have hp := (hr.read p).1
    refine ⟨hr.put p ⟨⟨?_,fun _ mem => hp.2 _ (List.mem_of_mem_tail mem)⟩,
      fun _ => trivial⟩,hs⟩
    rw [List.length_tail]
    exact Nat.le_trans (Nat.sub_le _ _) hp.1
  case frame p f phase e =>
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,hw,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨hv,hu,sn⟩ := expr_ok hm hd hr ok.1 hs hx
    refine ⟨hr.put p ⟨stack_write (hr.read p).1 ?_ hw,fun _ => trivial⟩,hu⟩
    intro r ready
    cases phase with
    | false => exact ⟨ready.1,hv,ready.2.2⟩
    | true => exact ⟨ready.1,ready.2.1,sn (by simpa using ok.2)⟩
  case storeByte p i b =>
    obtain ⟨⟨_,_⟩,hb,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hi,last⟩ := Option.bind_eq_some_iff.mp rest
    dsimp only at last
    split at last <;> cases last
    have hw := (expr_ok hm hd hr ok.2 hs hb).2.1
    refine ⟨hr.put p ⟨?_,fun _ => trivial⟩,(expr_ok hm hd hr ok.1 hw hi).2.1⟩
    simpa only [value,List.length_set] using (hr.read p).1
  case pushC p e | pushLit p e =>
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,hw,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    exact ⟨hr.put p ⟨buffer.push (hr.read p).1 hv hw,fun _ => trivial⟩,hu⟩
  case inc p pol =>
    dsimp only at h
    split at h
    next room =>
      cases h
      have hp : occ (p.read ρ) := (hr.read p).1
      refine ⟨hr.put p ⟨?_,fun _ => trivial⟩,hs⟩
      intro b
      dsimp only
      split
      · exact ⟨room,(hp pol).2⟩
      · exact hp b
    contradiction
  case last p pol e =>
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    obtain ⟨hv,hu,_⟩ := expr_ok hm hd hr ok hs hx
    have hp : occ (p.read ρ) := (hr.read p).1
    refine ⟨hr.put p ⟨?_,fun _ => trivial⟩,hu⟩
    intro b
    dsimp only
    split
    · exact ⟨(hp pol).1,hv⟩
    · exact hp b

end MUMUP.Native.Cpp.Memory
