import Certificate.Cpp.IterationSafe

namespace MUMUP.Native.Cpp.Memory

variable {d : Dispatch} {m : Config} {g : Ctx} {ρ τ : Env g} {s u : Arena}
  {r : Ty} {ctl : Flow r}
set_option maxHeartbeats 2400000
set_option maxRecDepth 5000

def state (m : Config) {g : Ctx} (st : Env g × Arena) := locals m st.1 ∧ Heap m st.2

private theorem unbreak {σ : Type} {v : σ} {x : Option (Flow r × σ)}
    (h : consumeBreak x = some (ctl,v)) :
    ∃ c, x = some (c,v) ∧ (control m c → control m ctl) := by
  cases x with
  | none => contradiction
  | some z =>
    rcases z with ⟨_|_|_|_,_⟩ <;> cases h <;> exact ⟨_,rfl,fun h => h⟩

theorem stmt_ok (hm : m.Valid) (hd : calls m d) {p : Stmt g r}
    (ok : stmt p) (hr : locals m ρ) (hs : Heap m s)
    (h : p.run d m ρ s = some (ctl,τ,u)) :
    control m ctl ∧ locals m τ ∧ Heap m u := by
  induction p generalizing s u with
  | skip | localType _ | brk | cont | throwE _ => cases h <;> exact ⟨trivial,hr,hs⟩
  | block _ ih => exact ih ok hr hs h
  | tryRethrow _ _ ih => exact ih (Bool.and_eq_true_iff.mp ok).1 hr hs h
  | seq _ _ ih jh =>
    simp only [stmt,Bool.and_eq_true] at ok
    rw [Stmt.run] at h
    obtain ⟨⟨flow,v,w⟩,he,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨hf,hv,hw⟩ := ih ok.1 hr hs he
    cases flow
    · exact jh ok.2 hv hw last
    all_goals cases last; exact ⟨hf,hv,hw⟩
  | decl _ name e _ ih =>
    simp only [stmt,Bool.and_eq_true,bne_iff_ne] at ok
    rw [Stmt.run] at h
    obtain ⟨⟨v,σ,w⟩,he,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,last⟩ := Option.map_eq_some_iff.mp rest
    cases last
    obtain ⟨hv,hσ,hw⟩ := rhs_ok hm hd hr ok.1.1 hs he
    obtain ⟨hc,hr',hu⟩ := ih ok.1.2 ⟨⟨hv,fun e => False.elim (ok.2 e)⟩,hσ⟩ hw body
    exact ⟨hc,hr'.2,hu⟩
  | «mut» op =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_⟩,he,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    exact ⟨trivial,mut_ok hm hd hr (op:=op) ok hs he⟩
  | ret e =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_,_⟩,he,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    exact rhs_ok hm hd hr (e:=e) ok hs he
  | branch c _ _ ih jh =>
    simp only [stmt,Bool.and_eq_true] at ok
    rw [Stmt.run] at h
    obtain ⟨⟨b,_⟩,he,rest⟩ := Option.bind_eq_some_iff.mp h
    have hw := (expr_ok hm hd hr ok.1.1 hs he).2.1
    cases b
    · exact jh ok.2 hr hw rest
    · exact ih ok.1.2 hr hw rest
  | switch sh _ _ _ _ _ _ iz io it ih ix =>
    simp only [stmt,Bool.and_eq_true] at ok
    obtain ⟨⟨⟨⟨⟨e,z⟩,o⟩,tt⟩,hh⟩,x⟩ := ok
    rw [Stmt.run] at h
    obtain ⟨⟨v,w⟩,he,rest⟩ := Option.bind_eq_some_iff.mp h
    have hw := (expr_ok hm hd hr e hs he).2.1
    obtain ⟨c,hb,tf⟩ := unbreak (m:=m) rest
    suffices control m c ∧ locals m τ ∧ Heap m u from ⟨tf this.1,this.2⟩
    rcases v with _ | _ | _ | _ | v
    · exact iz z hr hw hb
    · exact io o hr hw hb
    · cases sh
      · exact it tt hr hw hb
      · exact ih hh hr hw hb
    · exact ih hh hr hw hb
    · exact ix x hr hw hb
  | iter name dom _ ih =>
    simp only [stmt,Bool.and_eq_true,bne_iff_ne] at ok
    rw [Stmt.run] at h
    obtain ⟨⟨_,_⟩,he,loop⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨helt,hw⟩ := range_ok hm hd hr ok.1.1 hs he
    refine drive_ok (I:=state m) ?_ ⟨hr,hw⟩ loop
    intro x hx a b c ha step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,last⟩ := Option.map_eq_some_iff.mp step
    cases last
    have hv := helt _ hx
    obtain ⟨hc,hb,hu⟩ := ih ok.1.2 ⟨⟨hv,fun e => False.elim (ok.2 e)⟩,ha.1⟩ ha.2 body
    exact ⟨hc,hb.2,hu⟩
  | entries i _ p _ ih =>
    simp only [stmt,Bool.and_eq_true,bne_iff_ne] at ok
    rw [Stmt.run] at h
    have hp : TableOK m (p.read ρ) := (hr.read p).1
    refine drive_ok (I:=state m) ?_ ⟨hr,hs⟩ h
    intro x hx a b c ha step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,inner,last⟩ := Option.map_eq_some_iff.mp step
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,mid⟩ := Option.map_eq_some_iff.mp inner
    cases last; cases mid
    have hv := hp.keys.2 x (List.mem_mergeSort.mp hx)
    obtain ⟨hc,hb,hu⟩ := ih (ρ:=((p.read ρ).atSign x,x,a.1)) ok.1 ⟨⟨hp.cells x,fun _ => trivial⟩,
      ⟨⟨hv,fun e => False.elim (ok.2 e)⟩,ha.1⟩⟩ ha.2 body
    exact ⟨hc,hb.2.2,hu⟩
  | mutLits _ _ p _ ih =>
    rw [Stmt.run] at h
    obtain ⟨⟨_,_,_⟩,loop,last⟩ := Option.bind_eq_some_iff.mp h
    cases last
    have hp : formula m (p.read ρ) := (hr.read p).1
    suffices ∀ {f : Raw} {st : Env _ × Arena}, formula m f → state m st →
        locals m (p.put f st.1) ∧ Heap m st.2 by
      refine ⟨trivial,?_⟩
      refine (fun e => this e.1 e.2.1) (writes_ok (I:=state m) ?_ hp ⟨hr,hs⟩ loop)
      intro x a b y hx ha row
      refine (fun e => And.intro e.1 e.2.1) (writes_ok (I:=state m) ?_ hx ha row)
      intro l c w z hl hc step
      obtain ⟨⟨flow,⟨_,_⟩,_⟩,he,last⟩ := Option.bind_eq_some_iff.mp step
      cases flow <;> cases last
      have ok' := ih (ρ:=(l,c.1)) ok ⟨⟨hl,fun _ => trivial⟩,hc.1⟩ hc.2 he
      exact ⟨ok'.2.1.1.1,ok'.2.1.2,ok'.2.2⟩
    exact fun hf hst => ⟨hst.1.put p ⟨hf,fun _ => trivial⟩,hst.2⟩
  | entryRef _ p _ _ ih =>
    simp only [stmt,Bool.and_eq_true] at ok
    rw [Stmt.run] at h
    obtain ⟨⟨i,_⟩,he,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,ins,rest⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨⟨_,⟨_,_⟩,_⟩,body,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    have hp : TableOK m (p.read ρ) := (hr.read p).1
    obtain ⟨hi,hw,_⟩ := expr_ok hm hd hr ok.1 hs he
    obtain ⟨hc,hb,hu⟩ := ih (ρ:=((p.read ρ).atSign i,ρ)) ok.2 ⟨⟨hp.cells i,fun _ => trivial⟩,hr⟩ hw body
    exact ⟨hc,hb.2.put p ⟨hp.store hi hb.1.1 ins,fun _ => trivial⟩,hu⟩
  | whileDo c p ih =>
    simp only [stmt,Bool.and_eq_true] at ok
    rw [Stmt.run] at h
    refine while_ok (I:=state m) ?_ ?_ ⟨hr,hs⟩ h
    · intro a b go ha test
      obtain ⟨⟨_,_⟩,he,last⟩ := Option.map_eq_some_iff.mp test
      cases last
      exact ⟨ha.1,(expr_ok hm hd ha.1 ok.1 ha.2 he).2.1⟩
    · intro a b ctl ha step
      exact ih ok.2 ha.1 ha.2 step

end MUMUP.Native.Cpp.Memory
