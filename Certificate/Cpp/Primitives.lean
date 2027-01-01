import Certificate.Cpp.Widths

namespace MUMUP.Native.Cpp.Memory

variable {m : Config} {s u : Arena} {a b t : Ty}
set_option maxHeartbeats 1200000

theorem const_ok (hm : m.Valid) (hs : Heap m s) {z : Nullary t} (ok : literal z) :
    value m t (z.run m s) ∧ (shortConst z → small t (z.run m s)) := by
  cases z with
  | num n =>
    have le := of_decide_eq_true (show decide (n ≤ intMax) = true from ok)
    exact ⟨Nat.le_trans le (by decide : intMax ≤ wordMax),
      fun _ => Nat.le_trans le (by decide : intMax ≤ unsignedMax)⟩
  | int n =>
    have le : n ≤ litMax := Nat.le_trans (of_decide_eq_true
      (show decide (n ≤ intMax) = true from ok)) (by decide : intMax ≤ litMax)
    exact ⟨show signed (n:Int) by unfold signed; omega,fun _ => trivial⟩
  | sizeNodes => exact ⟨cap_word hm hs.nodes.1,by simp [shortConst]⟩
  | sizeIndex => exact ⟨cap_word hm hs.entries.1,by simp [shortConst]⟩
  | vars => exact ⟨vars_word hm,by simp [shortConst]⟩
  | emptyMap =>
    exact ⟨⟨buffer.nil,List.nodup_nil,fun _ _ => ⟨Nat.zero_le _,Nat.zero_le _⟩,
      fun _ _ _ => rfl⟩,fun _ => trivial⟩
  | emptyC | emptyF => exact ⟨buffer.nil,fun _ => trivial⟩
  | _ => simp [value,word,small,shortConst,Nullary.run]

theorem un_ok (hm : m.Valid) (hs : Heap m s) {op : Un a t} {x : a.Val} {v : t.Val}
    (hx : value m a x) (h : op.run m s x = some v) :
    value m t v ∧ (shortOp op → small t v) := by
  cases op <;> rw [Un.run] at h
  case tag =>
    cases h
    exact ⟨Nat.le_trans hx.1 (by decide : unsignedMax ≤ wordMax),fun _ => hx.1⟩
  case phase =>
    cases h
    exact ⟨Nat.le_trans hx.2.2 (by decide : unsignedMax ≤ wordMax),fun _ => hx.2.2⟩
  all_goals refine ⟨?_,by simp [shortOp]⟩
  case neg =>
    rw [negate_spec hx] at h
    cases h
    change signed x at hx
    change signed (-x)
    unfold signed at *
    omega
  case toId =>
    split at h
    next hl => cases h; exact Int.toNat_le.mpr hl.2
    contradiction
  case toLit =>
    unfold castLit at h
    split at h
    next hl => cases h; change signed (x:Int); unfold signed; omega
    contradiction
  case node | atNode => exact hs.nodes.get h
  case itSecond =>
    unfold Iterator.read at h
    split at h
    · exact hx.2 _ h
    · contradiction
  case top => exact stack_back hm hx h
  case singleC | initStack =>
    split at h
    next le => cases h; exact buffer.singleton le hx
    contradiction
  case initBytes =>
    split at h
    next le => cases h; simpa [value] using le
    contradiction
  all_goals cases h
  case fromBool | implicitNum => exact Nat.le_trans x.toNat_le (by decide : 1 ≤ wordMax)
  case a => exact hx.2.1
  case b => exact hx.2.2
  case find => exact ⟨hx,fun _ e => hs.find e⟩
  case inN | frameId => exact hx.1
  case inF => exact hx.2
  case sizeF => exact cap_word hm hx.1
  case left => exact hx.2.1
  case ocCount pol => exact (hx pol).1
  case ocLast pol => exact (hx pol).2
  all_goals first | exact hx | trivial

theorem bin_ok (hs : Heap m s) {op : Bin a b t} {x : a.Val} {y : b.Val} {v : t.Val}
    (hx : value m a x) (hy : value m b y) (h : op.run m s x y = some (v,u)) :
    value m t v ∧ Heap m u := by
  cases op <;> rw [Bin.run] at h
  case plus =>
    split at h
    next le => cases h; exact ⟨le,hs⟩
    contradiction
  case frameAt =>
    obtain ⟨_,rd,e⟩ := Option.map_eq_some_iff.mp h
    cases e
    exact ⟨stack_read hx rd,hs⟩
  case clause =>
    obtain ⟨_,rd,e⟩ := Option.map_eq_some_iff.mp h
    cases e
    exact ⟨buffer.get hx rd,hs⟩
  case byte | bitAt =>
    obtain ⟨_,_,e⟩ := Option.map_eq_some_iff.mp h
    cases e
    exact ⟨trivial,hs⟩
  case newArena => cases h; exact ⟨⟨hx,Heap.empty m⟩,hs⟩
  case ins =>
    split at h
    next j hit =>
      cases h
      exact ⟨⟨hx,fun _ eq => by cases eq; exact hs.find hit⟩,hs⟩
    next miss =>
      split at h
      next room =>
        cases h
        exact ⟨⟨hx,fun _ eq => by cases eq; exact hy⟩,hs.insert miss room hx hy⟩
      contradiction
  all_goals cases h; exact ⟨trivial,hs⟩

end MUMUP.Native.Cpp.Memory
