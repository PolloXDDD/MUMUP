import Certificate.Cpp.Core

/-!
A job fixes both an expression and the value it delivers to its original
argument slot. Permuting jobs changes the order of evaluation, never the
slot in the callee. The relation is partial, so this also rules out
introducing a failed evaluation by reordering successful jobs.
-/
namespace MUMUP.Native.Cpp.Order

abbrev Job := Arena → Arena → Prop

def sequence : List Job → Job
  | [] => fun s t => s = t
  | a::as => fun s t => ∃ u, a s u ∧ sequence as u t

inductive Access where
  | fixed | read | change
  deriving DecidableEq

def Access.compatible : Access → Access → Bool
  | .fixed, _ | _, .fixed | .read, .read => true
  | _, _ => false

def Access.spec (kind : Access) (a : Job) : Prop :=
  match kind with
  | .fixed => ∀ ⦃s t⦄, a s t → s = t ∧ ∀ u, a u u
  | .read => ∀ ⦃s t⦄, a s t → s = t
  | .change => True

def compatible (a b : Job) : Prop :=
  ∃ k l : Access, k.spec a ∧ l.spec b ∧ k.compatible l

theorem compatible.symm {a b : Job} (h : compatible a b) : compatible b a := by
  obtain ⟨k,l,ha,hb,ok⟩ := h
  refine ⟨l,k,hb,ha,?_⟩
  cases k <;> cases l <;> exact ok

private theorem swap {a b : Job} {s u t : Arena} (h : compatible a b)
    (ha : a s u) (hb : b u t) : ∃ v, b s v ∧ a v t := by
  obtain ⟨k,l,fa,fb,ok⟩ := h
  cases k with
  | fixed =>
    obtain ⟨rfl,all⟩ := fa ha
    exact ⟨t,hb,all t⟩
  | read | change =>
    cases l with
    | fixed =>
      obtain ⟨rfl,all⟩ := fb hb
      exact ⟨s,all s,ha⟩
    | change => contradiction
    | read => first | contradiction | exact ⟨u, (fa ha).symm ▸ (fb hb).symm ▸ hb,
        (fb hb) ▸ (fa ha) ▸ ha⟩

theorem permute {xs ys : List Job} (perm : xs.Perm ys) (ok : xs.Pairwise compatible)
    {s t : Arena} (h : sequence xs s t) : sequence ys s t := by
  induction perm generalizing s with
  | nil => exact h
  | cons x _ ih =>
    obtain ⟨u,hx,rest⟩ := h
    exact ⟨u,hx,ih (List.pairwise_cons.mp ok).2 rest⟩
  | swap a b l =>
    obtain ⟨u,hb,v,ha,rest⟩ := h
    obtain ⟨w,ha,hb⟩ := swap ((List.pairwise_cons.mp ok).1 a (by simp)) hb ha
    exact ⟨w,ha,v,hb,rest⟩
  | trans p _ ih jh =>
    exact jh (p.pairwise ok compatible.symm) (ih ok h)

theorem reorder {xs : List Job} (ok : xs.Pairwise compatible) (s t : Arena)
    {ys : List Job} (perm : xs.Perm ys) : sequence xs s t ↔ sequence ys s t :=
  ⟨permute perm ok,permute perm.symm (perm.pairwise ok compatible.symm)⟩

end MUMUP.Native.Cpp.Order
