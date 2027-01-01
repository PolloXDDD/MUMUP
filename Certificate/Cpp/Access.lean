import Certificate.Cpp.Permutation
import Certificate.Cpp.Automation

namespace MUMUP.Native.Cpp.Order

set_option maxRecDepth 8192
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false
variable {g ts : Ctx} {a b t : Ty} {s u : Arena} {m : Config} {k : Nat}

/-- A conservative classification. Only literals and local values are
    allowed to cross a sibling that can modify the receiver. -/
def fixed : {t : Ty} → Term g t → Bool
  | _, .localVar _ | _, .zero (.num _) | _, .zero (.int _) | _, .zero (.bit _) => true
  | _, _ => false

def readOp : {a b t : Ty} → Bin a b t → Bool
  | _, _, _, .ins => false
  | _, _, _, _ => true

mutual
def observer : {t : Ty} → Term g t → Bool
  | _, .localVar _ | _, .zero _ => true
  | _, .unary _ e => observer e
  | _, .binary op x y => readOp op && observer x && observer y
  | _, .ite c x y => observer c && observer x && observer y
  | _, .call f xs => f == .var && observers xs
  | _, _ => false

def observers : {ts : Ctx} → Actual g ts → Bool
  | _, .nil => true
  | _, .cons x xs => observer x && observers xs
end

def access (e : Term g t) : Access :=
  if fixed e then .fixed else if observer e then .read else .change

def job (m : Config) (k : Nat) (ρ : Env g) (e : Term g t) (v : t.Val) : Job :=
  fun s u => e.run (run m k) m ρ s = some (v,u)

private theorem bin_read {op : Bin a b t} {x : a.Val} {y : b.Val} {v : t.Val}
    (ok : readOp op) (h : op.run m s x y = some (v,u)) : s = u := by
  cases op <;> simp only [readOp,Bin.run,embed,Option.map_eq_some_iff,Option.some.injEq,
    Prod.mk.injEq] at ok h
  all_goals first | contradiction | exact h.2 |
    (obtain ⟨_,_,_,h⟩ := h; exact h) | (split at h <;> simp_all)

private theorem var_read {vs : Env Fn.var.args} {v : Fn.var.result.Val}
    (h : run m k .var vs s = some (v,u)) : s = u := by
  cases k with
  | zero => contradiction
  | succ k =>
    rw [enter] at h
    rcases vs with ⟨x,_⟩
    simp only [Source.program,Source.f_var,invoke,Stmt.run,RHS.run,Term.run,
      Bin.run,Loc.read,Nullary.run,Un.run,embed,Option.bind_eq_bind,Option.bind_some,
      Option.map_some,Option.pure_def,Option.bind_eq_some_iff,Option.map_eq_some_iff,
      Option.some.injEq,Prod.mk.injEq] at h
    split at h <;> (try simp only [Option.map_eq_some_iff] at h) <;> grind

theorem observe {e : Term g t} {ρ : Env g} {v : t.Val}
    (ok : observer e) (h : e.run (run m k) m ρ s = some (v,u)) : s = u := by
  induction e using Term.rec (motive_2:=fun ts xs => ∀ {s u : Arena} {vs : Env ts},
      observers xs → xs.run (run m k) m ρ s = some (vs,u) → s = u) generalizing s u with
  | localVar l | zero l =>
    simp only [Term.run,Option.some.injEq,Prod.mk.injEq] at h
    exact h.2
  | unary op e ih =>
    rw [Term.run] at h
    obtain ⟨⟨x,middle⟩,hx,hv⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨_,_,hu⟩ := Option.map_eq_some_iff.mp hv
    exact (ih (by simpa only [observer] using ok) hx).trans (congrArg Prod.snd hu)
  | binary op x y ih jh =>
    simp only [observer,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hy,hv⟩ := Option.bind_eq_some_iff.mp rest
    exact (ih ok.1.2 hx).trans ((jh ok.2 hy).trans (bin_read ok.1.1 hv))
  | ite c x y ic ix iy =>
    simp only [observer,Bool.and_eq_true] at ok
    rw [Term.run] at h
    obtain ⟨⟨b,w⟩,hc,rest⟩ := Option.bind_eq_some_iff.mp h
    apply (ic ok.1.1 hc).trans
    cases b
    · exact iy ok.2 rest
    · exact ix ok.1.2 rest
  | call f args ih =>
    simp only [observer,Bool.and_eq_true,beq_iff_eq] at ok
    obtain ⟨rfl,ok⟩ := ok
    rw [Term.run] at h
    obtain ⟨⟨_,_⟩,ha,hv⟩ := Option.bind_eq_some_iff.mp h
    exact (ih ok ha).trans (var_read hv)
  | nil =>
    rename_i s u vs _ h
    simp only [Actual.run,Option.some.injEq,Prod.mk.injEq] at h
    exact h.2
  | cons x xs ih jh =>
    rename_i s u vs ok h
    simp only [observers,Bool.and_eq_true] at ok
    rw [Actual.run] at h
    obtain ⟨⟨_,_⟩,hx,rest⟩ := Option.bind_eq_some_iff.mp h
    obtain ⟨⟨_,_⟩,hy,last⟩ := Option.bind_eq_some_iff.mp rest
    simp only [Option.pure_def,Option.some.injEq,Prod.mk.injEq] at last
    exact (ih ok.1 hx).trans ((jh ok.2 hy).trans last.2)
  | _ => simp [observer] at ok

theorem access_spec (m : Config) (k : Nat) (ρ : Env g) (e : Term g t) (v : t.Val) :
    (access e).spec (job m k ρ e v) := by
  unfold access
  split
  next fx =>
    intro s u h
    cases e <;> try contradiction
    · simp [job,Term.run] at h
      exact ⟨h.2,fun _ => by simp [job,Term.run,h.1]⟩
    · rename_i z
      cases z <;> try contradiction
      all_goals simp [job,Term.run] at h
      all_goals exact ⟨h.2,fun _ => by simp [job,Term.run,Nullary.run] at h ⊢; exact h.1⟩
  split
  next h => exact fun _ _ run => observe h run
  exact True.intro

end MUMUP.Native.Cpp.Order
