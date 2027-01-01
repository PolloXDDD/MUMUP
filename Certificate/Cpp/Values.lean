import Certificate.Cpp.Statement

/-!
Representability of all the runtime types, recursively through each vector,
map and local scope. The only named unsigned (as opposed to size_t) parameter
in this translation unit is t. The local type checks in Widths validate
every binding and use of this distinction in the extracted program.
-/
namespace MUMUP.Native.Cpp.Memory

def unsignedMax := 4294967295
def intMax := 2147483647

def buffer (m : Config) {α : Type} (P : α → Prop) (v : List α) :=
  v.length ≤ m.capacity ∧ ∀ x ∈ v, P x

def key (k : Key) := k.tag ≤ unsignedMax ∧ k.a ≤ wordMax ∧ k.b ≤ wordMax
def frame (f : Frame) := f.id ≤ wordMax ∧ f.left ≤ wordMax ∧ f.phase ≤ unsignedMax
def word (n : Nat) := n ≤ wordMax
def clause (m : Config) := buffer m signed
def formula (m : Config) := buffer m (clause m)
def occ (o : Bool → Triangle.Hit) := ∀ b, word (o b).count ∧ word (o b).last

structure TableOK (m : Config) (t : Triangle.Table) : Prop where
  keys : buffer m word t.keys
  unique : t.keys.Nodup
  cells : ∀ i, occ (t.atSign i)
  absent : ∀ i, i ∉ t.keys → ∀ b, t.atSign i b = ⟨0,0⟩

structure Heap (m : Config) (s : Arena) : Prop where
  nodes : buffer m key s.nodes
  entries : buffer m (fun z => key z.1 ∧ word z.2) s.index
  unique : (s.index.map Prod.fst).Nodup

def iter (it : Iterator) := key it.key ∧ ∀ j, it.found = some j → word j

def value (m : Config) : (t : Ty) → t.Val → Prop
  | .num, x => word x
  | .lit, x => signed x
  | .key, k => key k
  | .clause, c => clause m c
  | .cnf, f => formula m f
  | .bytes, v => v.length ≤ m.capacity
  | .frame, f => frame f
  | .stack, fs => buffer m frame fs.frames
  | .ref, r => word r.pos
  | .it, it => iter it
  | .insertion, z => iter z.1
  | .occ, o => occ o
  | .table, t => TableOK m t
  | .input, u => word u.1 ∧ formula m u.2
  | .instanceA, a => word a.1 ∧ Heap m a.2
  | .assignment, v => ∀ l, v = some l → l.length ≤ m.capacity
  | .unit, _ | .bool, _ | .budget, _ => True

def small : (t : Ty) → t.Val → Prop
  | .num, n => n ≤ unsignedMax
  | _, _ => True

def slot (m : Config) (x : String) (t : Ty) (v : t.Val) :=
  value m t v ∧ (x = "t" → small t v)

def locals (m : Config) : {g : Ctx} → Env g → Prop
  | [], _ => True
  | (x,t)::_, (v,ρ) => slot m x t v ∧ locals m ρ

def control (m : Config) {r : Ty} : Flow r → Prop
  | .ret v => value m r v
  | _ => True

def calls (m : Config) (d : Dispatch) := ∀ (f : Fn) {ρ : Env f.args} {s v u},
  locals m ρ → Heap m s → d f ρ s = some (v,u) → value m f.result v ∧ Heap m u

variable {m : Config} {s : Arena} {g : Ctx} {t : Ty} {α : Type} {P : α → Prop}
  {l : List α} {x : α} {j : Nat}

theorem cap_word (hm : m.Valid) (le : j ≤ m.capacity) : word j :=
  Nat.le_trans le (Nat.le_of_lt hm.headroom)

theorem vars_word (hm : m.Valid) : word m.vars :=
  Nat.le_trans hm.signed (by decide : litMax ≤ wordMax)

theorem buffer.get (h : buffer m P l) (e : l[j]? = some x) : P x :=
  h.2 _ (List.mem_of_getElem? e)

theorem buffer.push {r : List α} (h : buffer m P l) (v : P x)
    (e : appendOne m l x = some r) : buffer m P r := by
  unfold appendOne at e
  split at e <;> cases e
  constructor
  · simp only [List.length_append,List.length_singleton]
    assumption
  · simp only [List.forall_mem_append,List.forall_mem_singleton]
    exact ⟨h.2,v⟩

theorem buffer.singleton (pos : 1 ≤ m.capacity) (v : P x) : buffer m P [x] := by
  exact ⟨pos,by simpa using v⟩

theorem buffer.nil : buffer m P [] := ⟨Nat.zero_le _,by simp⟩

theorem Heap.empty (m : Config) : Heap m Arena.empty :=
  ⟨buffer.nil,buffer.nil,List.nodup_nil⟩

theorem Heap.find {k : Key} (h : Heap m s) (r : s.find k = some j) : word j := by
  obtain ⟨xs,ys,he,_⟩ := List.lookup_eq_some_iff.mp r
  exact (h.entries.2 (k,j) (by rw [he]; simp)).2

theorem Heap.insert {k : Key} (h : Heap m s) (miss : s.find k = none)
    (room : s.index.length < m.capacity) (hk : key k) (hj : word j) :
    Heap m {s with index := (k,j)::s.index} := by
  refine ⟨h.nodes,⟨room,?_⟩,List.nodup_cons.mpr ⟨Arena.missing miss,h.unique⟩⟩
  exact List.forall_mem_cons.mpr ⟨⟨hk,hj⟩,h.entries.2⟩

theorem locals.read {ρ : Env g} (h : locals m ρ) (p : Loc g t) :
    slot m p.name t (p.read ρ) := by
  induction p with
  | here => exact h.1
  | up p ih => exact ih h.2

theorem locals.put {ρ : Env g} (h : locals m ρ) (p : Loc g t) {v : t.Val}
    (hv : slot m p.name t v) : locals m (p.put v ρ) := by
  induction p with
  | here => exact ⟨hv,h.2⟩
  | up p ih => exact ⟨h.1,ih h.2 hv⟩

theorem stack_read {fs : Stack} {r : Ref} {f : Frame} (h : buffer m frame fs.frames)
    (he : fs.read r = some f) : frame f := by
  unfold Stack.read at he
  split at he
  · obtain ⟨ls,e⟩ := List.head?_eq_some_iff.mp he
    exact h.2 _ (by rw [e]; simp)
  · contradiction

theorem stack_back {fs : Stack} {r : Ref} (hm : m.Valid) (h : buffer m frame fs.frames)
    (he : fs.back = some r) : word r.pos := by
  unfold Stack.back at he
  split at he <;> cases he
  exact cap_word hm (Nat.le_trans (Nat.sub_le _ _) h.1)

theorem stack_write {fs fs' : Stack} {r : Ref} {fn : Frame → Frame}
    (h : buffer m frame fs.frames) (hf : ∀ f, frame f → frame (fn f))
    (he : fs.modify r fn = some fs') : buffer m frame fs'.frames := by
  obtain ⟨x,rd,last⟩ := Option.bind_eq_some_iff.mp he
  cases last
  have hx := hf x (stack_read h rd)
  unfold Stack.read at rd
  split at rd
  · obtain ⟨ls,e⟩ := List.head?_eq_some_iff.mp rd
    rw [e] at h
    simp only [e,List.tail_cons]
    exact ⟨h.1,List.forall_mem_cons.mpr ⟨hx,(List.forall_mem_cons.mp h.2).2⟩⟩
  · contradiction

end MUMUP.Native.Cpp.Memory
