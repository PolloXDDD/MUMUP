import Certificate.Cpp.Access

namespace MUMUP.Native.Cpp.Order

variable {g ts : Ctx}

def jobs (m : Config) (k : Nat) (ρ : Env g) :
    {ts : Ctx} → Actual g ts → Env ts → List Job
  | _, .nil, _ => []
  | _, .cons x xs, vs => job m k ρ x vs.1 :: jobs m k ρ xs vs.2

def modes : {ts : Ctx} → Actual g ts → List Access
  | _, .nil => []
  | _, .cons x xs => access x :: modes xs

def allowed : List Access → Bool
  | [] => true
  | c::cs => cs.all c.compatible && allowed cs

theorem jobs_sound (m : Config) (k : Nat) (ρ : Env g) (xs : Actual g ts) (vs : Env ts)
    (a : Job) (ha : a ∈ jobs m k ρ xs vs) : ∃ c ∈ modes xs, c.spec a := by
  induction xs using Actual.rec (motive_1:=fun _ _ => True) with
  | nil => contradiction
  | cons x xs _ ih =>
    rw [jobs] at ha
    rw [modes]
    rcases List.mem_cons.mp ha with rfl|h
    · exact ⟨_,List.mem_cons_self,access_spec ..⟩
    · obtain ⟨c,hc,spec⟩ := ih vs.2 h
      exact ⟨c,List.mem_cons_of_mem _ hc,spec⟩
  | _ => trivial

theorem jobs_compatible (m : Config) (k : Nat) (ρ : Env g) (xs : Actual g ts) (vs : Env ts)
    (ok : allowed (modes xs)) : (jobs m k ρ xs vs).Pairwise compatible := by
  induction xs using Actual.rec (motive_1:=fun _ _ => True) with
  | nil => exact .nil
  | cons x xs _ ih =>
    simp only [modes,allowed,Bool.and_eq_true,List.all_eq_true] at ok
    rw [jobs]
    refine .cons ?_ (ih vs.2 ok.2)
    intro a ha
    obtain ⟨c,hc,spec⟩ := jobs_sound _ _ _ _ _ _ ha
    exact ⟨access x,c,access_spec ..,spec,ok.1 _ hc⟩
  | _ => trivial

/-- The jobs represent precisely the interpreter's argument computation. -/
theorem jobs_iff (m : Config) (k : Nat) (ρ : Env g) (xs : Actual g ts) (vs : Env ts)
    (s t : Arena) :
    xs.run (run m k) m ρ s = some (vs,t) ↔ sequence (jobs m k ρ xs vs) s t := by
  induction xs using Actual.rec (motive_1:=fun _ _ => True) generalizing s with
  | nil => cases vs; simp [jobs,sequence,Actual.run]
  | cons x xs _ ih =>
    rcases vs with ⟨v,vs⟩
    rw [Actual.run,jobs,sequence]
    constructor
    · intro h
      obtain ⟨⟨a,u⟩,ha,rest⟩ := Option.bind_eq_some_iff.mp h
      obtain ⟨⟨as,w⟩,hs,last⟩ := Option.bind_eq_some_iff.mp rest
      simp only [Option.pure_def,Option.some.injEq,Prod.mk.injEq] at last
      obtain ⟨⟨rfl,rfl⟩,rfl⟩ := last
      exact ⟨u,ha,(ih as u).mp hs⟩
    · rintro ⟨u,ha,rest⟩
      unfold job at ha
      have hs := (ih vs u).mpr rest
      simp [ha,hs]
  | _ => trivial

theorem arguments (m : Config) (k : Nat) (ρ : Env g) (xs : Actual g ts)
    (ok : allowed (modes xs)) (vs : Env ts) (s t : Arena) (ys : List Job)
    (p : (jobs m k ρ xs vs).Perm ys) :
    xs.run (run m k) m ρ s = some (vs,t) ↔ sequence ys s t :=
  (jobs_iff ..).trans (reorder (jobs_compatible _ _ _ _ _ ok) _ _ p)

end MUMUP.Native.Cpp.Order
