import Certificate.Cpp.Primitives

namespace MUMUP.Native.Cpp.Memory

variable {d : Dispatch} {m : Config} {g : Ctx} {ρ : Env g} {s u : Arena} {t : Ty}
set_option maxHeartbeats 1500000
set_option maxRecDepth 4096

/-- Every successful expression, including each actual argument and the
    receiver after a call, preserves the machine representation invariant. -/
theorem expr_ok (hm : m.Valid) (hd : calls m d) (hr : locals m ρ)
    {e : Term g t} {v : t.Val} (ok : expr e) (hs : Heap m s)
    (h : e.run d m ρ s = some (v,u)) :
    value m t v ∧ Heap m u ∧ (narrow e → small t v) := by
  induction e using Term.rec (motive_2:=fun ts xs => ∀ {s u : Arena} {vs : Env ts},
      actual xs → Heap m s → xs.run d m ρ s = some (vs,u) → locals m vs ∧ Heap m u)
      generalizing s u with
  | localVar p =>
    rw [Term.run] at h
    cases h
    exact ⟨(hr.read p).1,hs,fun e => (hr.read p).2 (beq_iff_eq.mp e)⟩
  | zero z =>
    rw [Term.run] at h
    cases h
    have hz := const_ok hm hs (z:=z) ok
    exact ⟨hz.1,hs,hz.2⟩
  | unary op x ih =>
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,he,last⟩ := Option.map_eq_some_iff.mp rest
    cases last
    obtain ⟨vx,hx',_⟩ := ih ok hs hx
    have hu := un_ok hm hx' vx he
    exact ⟨hu.1,hx',hu.2⟩
  | binary op x y ix iy =>
    simp only [expr,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hy,last⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨vx,hx',_⟩ := ix ok.1 hs hx
    obtain ⟨vy,hy',_⟩ := iy ok.2 hx' hy
    obtain ⟨hv,hu⟩ := bin_ok hy' vx vy last
    exact ⟨hv,hu,by simp [narrow]⟩
  | conj x y ix iy | disj x y ix iy =>
    simp only [expr,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨b,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    have hw := (ix ok.1 hs hx).2.1
    refine ⟨trivial,?_,fun _ => trivial⟩
    cases b <;> first | exact (iy ok.2 hw last).2.1 | (cases last; exact hw)
  | ite c x y ic ix iy =>
    simp only [expr,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨b,_⟩,hc,last⟩ := Option.bind_eq_some_iff.mp h
    have hw := (ic ok.1.1 hs hc).2.1
    cases b
    · obtain ⟨hv,hu,_⟩ := iy ok.2 hw last
      exact ⟨hv,hu,by simp [narrow]⟩
    · obtain ⟨hv,hu,_⟩ := ix ok.1.2 hw last
      exact ⟨hv,hu,by simp [narrow]⟩
  | key k x y ik ix iy | frame k x y ik ix iy =>
    simp only [expr,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hk,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp rest
    obtain ⟨⟨_,_⟩,hy,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨vk,hk',sk⟩ := ik ok.1.1.1 hs hk
    obtain ⟨vx,hx',_⟩ := ix ok.1.1.2 hk' hx
    obtain ⟨vy,hy',sy⟩ := iy ok.1.2 hx' hy
    first
      | exact ⟨⟨sk ok.2,vx,vy⟩,hy',fun _ => trivial⟩
      | exact ⟨⟨vk,vx,sy ok.2⟩,hy',fun _ => trivial⟩
  | call f xs ih =>
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨hr',hs'⟩ := ih ok hs hx
    obtain ⟨hv,hu⟩ := hd f hr' hs' last
    exact ⟨hv,hu,by simp [narrow]⟩
  | tick x ih =>
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    have hw := (ih ok hs hx).2.1
    exact ⟨trivial,(hd .check (ρ:=()) trivial hw last).2,fun _ => trivial⟩
  | evaluateDefault x ih =>
    rw [Term.run] at h
    obtain ⟨⟨a,_⟩,hx,last⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨va,hw,_⟩ := ih ok hs hx
    have args : locals m (g:=Fn.args .evaluate) (a,none,()) :=
      ⟨⟨va,by simp⟩,⟨⟨fun _ e => by contradiction,fun _ => trivial⟩,trivial⟩⟩
    exact ⟨trivial,(hd .evaluate args hw last).2,fun _ => trivial⟩
  | nil =>
    rename_i s u vs ok hs h
    cases h
    exact ⟨trivial,hs⟩
  | cons x xs ih jh =>
    rename_i s u vs ok hs h
    simp only [actual,Bool.and_eq_true,Bool.or_eq_true,bne_iff_ne] at ok
    rw [Actual.run] at h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hy,last⟩ := Option.bind_eq_some_iff.mp rest
    cases last
    obtain ⟨vx,hx',sn⟩ := ih ok.1.1 hs hx
    obtain ⟨vy,hy'⟩ := jh ok.1.2 hx' hy
    exact ⟨⟨⟨vx,fun e => sn (ok.2.resolve_left (fun ne => ne e))⟩,vy⟩,hy'⟩

end MUMUP.Native.Cpp.Memory
