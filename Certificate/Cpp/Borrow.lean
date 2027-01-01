import Certificate.Cpp.Domain
import Certificate.Cpp.Audit

/-!
Enumerate every range and borrowed-container obligation on the program.
A precomputed range agrees with re-reading the source after each body.
The writable loops also require that the body contain no use of the
container name except for the implicit access through the element.
-/
namespace MUMUP.Native.Cpp.Borrow

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

inductive Duty where
  | range {g : Ctx} {a r : Ty} {x : String}
      (dom : Range g a) (body : Stmt ((x,a)::g) r)
  | held {g : Ctx} {r : Ty} (exclusive : Bool) (name : String) (body : Stmt g r)

def duties : {g : Ctx} → {r : Ty} → Stmt g r → List Duty
  | _, _, .skip | _, _, .brk | _, _, .cont | _, _, .throwE _ | _, _, .localType _
  | _, _, .mut _ | _, _, .ret _ => []
  | _, _, .seq a b | _, _, .branch _ a b => duties a ++ duties b
  | _, _, .block a | _, _, .decl _ _ _ a | _, _, .whileDo _ a
  | _, _, .tryRethrow a _ => duties a
  | _, _, .switch _ _ a b c d e => duties a ++ duties b ++ duties c ++ duties d ++ duties e
  | _, _, .iter _ dom body => .range dom body :: duties body
  | _, _, .entries _ _ p body => .held false p.name body :: duties body
  | _, _, .mutLits _ _ p body | _, _, .entryRef _ p _ body =>
    .held true p.name body :: duties body

def simple : Duty → Bool
  | .range dom body => fixedDomain (fun x => frozen x body) dom
  | .held exclusive name body =>
    frozen name body && (!exclusive || !(body.tokens false).contains name)

def sound : Duty → Prop
  | @Duty.range g a r _ dom body =>
    ∀ (m : Config) (k : Nat) (ρ τ : Env g) (s t : Arena) (xs : List a.Val)
      (x : a.Val) (flow : Flow r), s.Inv m.vars →
      dom.run (run m (k+1)) m ρ s = some (xs,s) → x ∈ xs →
      perItem m (k+1) body x (ρ,s) = some (flow,τ,t) →
      dom.run (run m (k+1)) m τ t = some (xs,t)
  | @Duty.held g r exclusive name body =>
    (exclusive = true → name ∉ body.tokens false) ∧
    ∀ {a : Ty} (p : Loc g a), p.name = name →
      ∀ {d m ρ s τ t} {flow : Flow r}, body.run d m ρ s = some (flow,τ,t) →
        p.read ρ = p.read τ

private theorem simple_sound {duty : Duty} (h : simple duty) : sound duty := by
  cases duty with
  | range dom body =>
    intro m k ρ τ s t xs x flow _ hd _ step
    unfold perItem at step
    obtain ⟨⟨_,⟨y,σ⟩,w⟩,hb,last⟩ := Option.map_eq_some_iff.mp step
    cases last
    have agree : agrees (fun name => frozen name body) ρ σ :=
      fun {_} p ok => preserves body (.up p) ok hb
    exact (domain_stable agree dom h hd).2
  | held exclusive name body =>
    simp only [simple,Bool.and_eq_true,Bool.or_eq_true,Bool.not_eq_true'] at h
    refine ⟨?_,?_⟩
    · intro he
      simpa [he] using h.2
    · intro _ p hp _ _ _ _ _ _ _ hb
      exact preserves body p (by rw [hp]; exact h.1) hb

private def audit : Duty := .range (.below (.zero .sizeNodes)) Source.body_137_39

private theorem audit_sound : sound audit := by
  intro m k ρ τ s t xs x flow hs hd hx step
  cases ρ; cases τ
  simp only [Range.run,Term.run,Nullary.run,Option.bind_eq_bind,Option.bind_some,
    Option.pure_def] at hd ⊢
  split at hd
  · cases hd
    have runStep := audit_step (fuel:=k) hs (List.mem_range.mp hx)
    rw [runStep] at step
    cases step
    simp_all
  · contradiction

private theorem exceptions (f : Fn) :
    (duties (Source.program f)).filter (fun x => !(simple x)) =
      if f == .invariant then [audit] else [] := by
  cases f <;> rfl

theorem source_borrows (f : Fn) : ∀ d ∈ duties (Source.program f), sound d := by
  intro d hd
  cases h : simple d with
  | true => exact simple_sound h
  | false =>
    have bad : d ∈ (duties (Source.program f)).filter (fun x => !(simple x)) :=
      List.mem_filter.mpr ⟨hd,by simp [h]⟩
    rw [exceptions] at bad
    split at bad
    · rw [List.mem_singleton.mp bad]; exact audit_sound
    · contradiction

#print axioms source_borrows
end MUMUP.Native.Cpp.Borrow
