import Mathlib.Data.List.FinRange
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.NodupEquivFin
import Mathlib.Logic.Equiv.Basic
import Mathlib.Order.Bounds.Basic
import Mathlib.Tactic.SplitIfs
import Lean.Elab.Tactic.Omega

/-! Comparator networks that repair one displaced element (AMR-2026-083).
The wires are zero based. The main results are `main_theorem`,
`main_theorem_any_direction`, `corollary_class` and `corollary_bounded`. -/

namespace OneDisplaced

abbrev State := ℕ → ℕ
abbrev Comparator := ℕ × ℕ
abbrev Network := List Comparator

def step (c : Comparator) (v : State) : State := fun i =>
  if i = c.1 then min (v c.1) (v c.2)
  else if i = c.2 then max (v c.1) (v c.2) else v i

def run : Network → State → State
  | [], v => v
  | c :: cs, v => run cs (step c v)

def Valid (n : ℕ) (cs : Network) : Prop :=
  ∀ c ∈ cs, c.1 < c.2 ∧ c.2 < n

def adjacent (k : ℕ) : State := fun i =>
  if i = k then k + 1 else if i = k + 1 then k else i

def RepairsAdjacent (n : ℕ) (cs : Network) : Prop :=
  run cs id = id ∧ ∀ k, k + 1 < n → run cs (adjacent k) = id

theorem step_fixed (c : Comparator) (v : State)
    (_hab : c.1 < c.2) (hv : v c.1 ≤ v c.2) : step c v = v := by
  funext i
  simp only [step, min_eq_left hv, max_eq_right hv]
  split_ifs <;> subst_vars <;> rfl

theorem step_id (c : Comparator) (hab : c.1 < c.2) : step c id = id :=
  step_fixed c id hab (Nat.le_of_lt hab)

theorem run_id (cs : Network) (hv : ∀ c ∈ cs, c.1 < c.2) : run cs id = id := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [run, step_id c (hv c (by simp))]
    exact ih (fun d hd => hv d (by simp [hd]))

theorem adjacent_ordered (k a b : ℕ) (hab : a < b)
    (hne : (a,b) ≠ (k,k+1)) : adjacent k a ≤ adjacent k b := by
  have hbad : ¬(a = k ∧ b = k+1) := by
    rintro ⟨rfl, rfl⟩
    exact hne rfl
  simp only [adjacent]
  split_ifs <;> omega

theorem step_adjacent (c : Comparator) (k : ℕ) (hc : c.1 < c.2) :
    step c (adjacent k) = if c = (k,k+1) then id else adjacent k := by
  split_ifs with h
  · subst c
    funext i
    simp only [step, adjacent]
    split_ifs <;> simp_all
  · exact step_fixed c (adjacent k) hc (adjacent_ordered k c.1 c.2 hc h)

theorem adjacent_ne_id (k : ℕ) : adjacent k ≠ id := by
  intro h
  have := congrFun h k
  simp [adjacent] at this

theorem run_adjacent (cs : Network) (k : ℕ)
    (hv : ∀ c ∈ cs, c.1 < c.2) :
    run cs (adjacent k) = if (k,k+1) ∈ cs then id else adjacent k := by
  induction cs with
  | nil => simp [run]
  | cons c cs ih =>
    have hc := hv c (by simp)
    have ht : ∀ d ∈ cs, d.1 < d.2 := fun d hd => hv d (by simp [hd])
    simp only [run, step_adjacent c k hc]
    by_cases he : c = (k,k+1)
    · simp [he, run_id cs ht]
    · simp only [he, ↓reduceIte, ih ht, List.mem_cons]
      simp [Ne.symm he]

theorem repairsAdjacent_iff (n : ℕ) (cs : Network) (hv : Valid n cs) :
    RepairsAdjacent n cs ↔ ∀ k, k+1 < n → (k,k+1) ∈ cs := by
  have ho : ∀ c ∈ cs, c.1 < c.2 := fun c hc => (hv c hc).1
  constructor
  · intro h k hk
    have hh := h.2 k hk
    rw [run_adjacent cs k ho] at hh
    by_contra hn
    simp only [hn, ↓reduceIte] at hh
    exact adjacent_ne_id k hh
  · intro h
    exact ⟨run_id cs ho, fun k hk => by rw [run_adjacent cs k ho]; simp [h k hk]⟩

theorem adjacent_lower_bound (n : ℕ) (cs : Network)
    (hv : Valid n cs) (hs : RepairsAdjacent n cs) : n - 1 ≤ cs.length := by
  have hm := (repairsAdjacent_iff n cs hv).mp hs
  let es : Finset Comparator := (Finset.range (n-1)).image (fun k => (k,k+1))
  have he : es.card = n-1 := by
    rw [Finset.card_image_of_injective _ (by intro a b h; exact Prod.mk.inj h |>.1)]
    exact Finset.card_range _
  have hsub : es ⊆ cs.toFinset := by
    intro c hc
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hc
    exact List.mem_toFinset.mpr (hm k (by have := Finset.mem_range.mp hk; omega))
  calc
    n-1 = es.card := he.symm
    _ ≤ cs.toFinset.card := Finset.card_le_card hsub
    _ ≤ cs.length := List.toFinset_card_le _

def edges (n : ℕ) : Network := (List.range (n-1)).map (fun k => (k,k+1))

theorem edges_valid (n : ℕ) : Valid n (edges n) := by
  intro c hc
  obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hc
  have := List.mem_range.mp hk
  exact ⟨by omega, by omega⟩

theorem edges_length (n : ℕ) : (edges n).length = n-1 := by simp [edges]

theorem edges_repairs (n : ℕ) : RepairsAdjacent n (edges n) := by
  apply (repairsAdjacent_iff n (edges n) (edges_valid n)).mpr
  intro k hk
  apply List.mem_map.mpr
  exact ⟨k, List.mem_range.mpr (by omega), rfl⟩

theorem adjacent_exact (n : ℕ) :
    (∃ cs : Network, Valid n cs ∧ RepairsAdjacent n cs ∧ cs.length = n-1) ∧
    (∀ cs : Network, Valid n cs → RepairsAdjacent n cs → n-1 ≤ cs.length) := by
  exact ⟨⟨edges n, edges_valid n, edges_repairs n, edges_length n⟩,
    fun cs hv hs => adjacent_lower_bound n cs hv hs⟩

/-! Explicit left and right insertion permutations. -/

def moveLeft (c z : ℕ) : State := fun i =>
  if i = c then z else if c < i ∧ i ≤ z then i-1 else i

def moveRight (x c : ℕ) : State := fun i =>
  if i = c then x else if x ≤ i ∧ i < c then i+1 else i

theorem moveLeft_self (z : ℕ) : moveLeft z z = id := by
  funext i
  simp only [moveLeft, id_eq]
  split_ifs <;> omega

theorem moveRight_self (z : ℕ) : moveRight z z = id := by
  funext i
  simp only [moveRight, id_eq]
  split_ifs <;> omega

theorem moveLeft_ordered (c z k : ℕ) (hc : c ≤ z) (hk : k ≠ c) :
    moveLeft c z k ≤ moveLeft c z (k+1) := by
  simp only [moveLeft]
  split_ifs <;> omega

theorem moveRight_ordered (x c k : ℕ) (hc : x ≤ c) (hk : k+1 ≠ c) :
    moveRight x c k ≤ moveRight x c (k+1) := by
  simp only [moveRight]
  split_ifs <;> omega

theorem step_moveLeft (c z : ℕ) (hc : c < z) :
    step (c,c+1) (moveLeft c z) = moveLeft (c+1) z := by
  funext i
  simp only [step, moveLeft, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem step_moveRight (x c : ℕ) (hc : x < c+1) :
    step (c,c+1) (moveRight x (c+1)) = moveRight x c := by
  funext i
  simp only [step, moveRight, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem run_append (xs ys : Network) (v : State) :
    run (xs ++ ys) v = run ys (run xs v) := by
  induction xs generalizing v with
  | nil => rfl
  | cons c cs ih => exact ih (step c v)

theorem run_fixed (cs : Network) (v : State)
    (hv : ∀ c ∈ cs, step c v = v) : run cs v = v := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp only [run, hv c (by simp)]
    exact ih (fun d hd => hv d (by simp [hd]))

def up : ℕ → ℕ → Network
  | _, 0 => []
  | a, m+1 => (a,a+1) :: up (a+1) m

def down : ℕ → ℕ → Network
  | _, 0 => []
  | a, m+1 => (a+m,a+m+1) :: down a m

theorem up_mem (a m : ℕ) (c : Comparator) (h : c ∈ up a m) :
    ∃ k, a ≤ k ∧ k < a+m ∧ c = (k,k+1) := by
  induction m generalizing a with
  | zero => simp [up] at h
  | succ m ih =>
    simp only [up, List.mem_cons] at h
    rcases h with rfl | h
    · exact ⟨a, by omega, by omega, rfl⟩
    · obtain ⟨k, hk, hkm, rfl⟩ := ih (a+1) h
      exact ⟨k, by omega, by omega, rfl⟩

theorem down_mem (a m : ℕ) (c : Comparator) (h : c ∈ down a m) :
    ∃ k, a ≤ k ∧ k < a+m ∧ c = (k,k+1) := by
  induction m with
  | zero => simp [down] at h
  | succ m ih =>
    simp only [down, List.mem_cons] at h
    rcases h with rfl | h
    · exact ⟨a+m, by omega, by omega, rfl⟩
    · obtain ⟨k, hk, hkm, rfl⟩ := ih h
      exact ⟨k, hk, by omega, rfl⟩

theorem up_id (a m : ℕ) : run (up a m) id = id := by
  apply run_id
  intro c hc
  obtain ⟨k, _, _, rfl⟩ := up_mem a m c hc
  omega

theorem down_id (a m : ℕ) : run (down a m) id = id := by
  apply run_id
  intro c hc
  obtain ⟨k, _, _, rfl⟩ := down_mem a m c hc
  omega

theorem up_sorts_moveLeft (a m c z : ℕ)
    (ha : a ≤ c) (hc : c ≤ z) (hz : z ≤ a+m) :
    run (up a m) (moveLeft c z) = id := by
  induction m generalizing a c with
  | zero =>
    have he : c = z := by omega
    subst c
    simp [up, run, moveLeft_self]
  | succ m ih =>
    by_cases he : c = z
    · subst c
      rw [moveLeft_self, up_id]
    · simp only [up, run]
      by_cases heq : a = c
      · subst a
        rw [step_moveLeft c z (by omega)]
        exact ih (c+1) (c+1) (by omega) (by omega) (by omega)
      · rw [step_fixed (a,a+1) _ (by omega) (moveLeft_ordered c z a hc heq)]
        exact ih (a+1) c (by omega) hc (by omega)

theorem down_sorts_moveRight (a m x c : ℕ)
    (ha : a ≤ x) (hx : x ≤ c) (hc : c ≤ a+m) :
    run (down a m) (moveRight x c) = id := by
  induction m generalizing c with
  | zero =>
    have he : x = c := by omega
    subst c
    simp [down, run, moveRight_self]
  | succ m ih =>
    by_cases he : x = c
    · subst c
      rw [moveRight_self, down_id]
    · simp only [down, run]
      by_cases heq : c = a+m+1
      · subst c
        rw [step_moveRight x (a+m) (by omega)]
        exact ih (a+m) (by omega) (by omega)
      · rw [step_fixed (a+m,a+m+1) _ (by omega)
          (moveRight_ordered x c (a+m) hx (by omega))]
        exact ih c hx (by omega)

theorem up_fixed_moveRight (a m x c : ℕ) (hx : x ≤ c) (hc : c ≤ a) :
    run (up a m) (moveRight x c) = moveRight x c := by
  apply run_fixed
  intro d hd
  obtain ⟨k, hk, _, rfl⟩ := up_mem a m d hd
  apply step_fixed _ _ (by omega)
  exact moveRight_ordered x c k hx (by omega)

theorem up_moves_moveRight (a m x c : ℕ)
    (hx : x < c) (ha : a < c) (hc : c ≤ a+m) :
    run (up a m) (moveRight x c) = moveRight x (c-1) := by
  induction m generalizing a with
  | zero => omega
  | succ m ih =>
    simp only [up, run]
    by_cases he : a+1 = c
    · subst c
      rw [step_moveRight x a hx]
      simpa using up_fixed_moveRight (a+1) m x a (by omega) (by omega)
    · rw [step_fixed (a,a+1) _ (by omega)
        (moveRight_ordered x c a (by omega) he)]
      exact ih (a+1) (by omega) (by omega)

def twoSweep (n : ℕ) : Network := up 0 (n-1) ++ down 0 (n-2)

theorem up_length (a m : ℕ) : (up a m).length = m := by
  induction m generalizing a with
  | zero => rfl
  | succ m ih => simp [up, ih]

theorem down_length (a m : ℕ) : (down a m).length = m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [down, ih]

theorem twoSweep_length (n : ℕ) (hn : 2 ≤ n) :
    (twoSweep n).length = 2*n-3 := by
  simp only [twoSweep, List.length_append, up_length, down_length]
  omega

theorem twoSweep_valid (n : ℕ) : Valid n (twoSweep n) := by
  intro c hc
  simp only [twoSweep, List.mem_append] at hc
  rcases hc with h | h
  · obtain ⟨k, _, hk, rfl⟩ := up_mem 0 (n-1) c h
    exact ⟨by omega, by omega⟩
  · obtain ⟨k, _, hk, rfl⟩ := down_mem 0 (n-2) c h
    exact ⟨by omega, by omega⟩

def Displaced (n d : ℕ) (v : State) : Prop :=
  v = id ∨ ∃ x z, x < z ∧ z < n ∧ z-x ≤ d ∧
    (v = moveLeft x z ∨ v = moveRight x z)

def RepairsDisplaced (n d : ℕ) (cs : Network) : Prop :=
  ∀ v, Displaced n d v → run cs v = id

theorem twoSweep_repairs (n d : ℕ) : RepairsDisplaced n d (twoSweep n) := by
  intro v hv
  rw [twoSweep, run_append]
  rcases hv with rfl | ⟨x,z,hxz,hzn,_, rfl | rfl⟩
  · rw [up_id, down_id]
  · rw [up_sorts_moveLeft 0 (n-1) x z (by omega) (by omega) (by omega), down_id]
  · rw [up_moves_moveRight 0 (n-1) x z hxz (by omega) (by omega)]
    exact down_sorts_moveRight 0 (n-2) x (z-1) (by omega) (by omega) (by omega)

theorem displaced_upper_bound (n d : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧ RepairsDisplaced n d cs ∧ cs.length = 2*n-3 := by
  exact ⟨twoSweep n, twoSweep_valid n, twoSweep_repairs n d, twoSweep_length n hn⟩

theorem moveLeft_adjacent (x : ℕ) : moveLeft x (x+1) = adjacent x := by
  funext i
  simp only [moveLeft, adjacent]
  split_ifs <;> omega

theorem moveRight_adjacent (x : ℕ) : moveRight x (x+1) = adjacent x := by
  funext i
  simp only [moveRight, adjacent]
  split_ifs <;> omega

theorem displaced_one_iff (n : ℕ) (v : State) :
    Displaced n 1 v ↔ v = id ∨ ∃ k, k+1 < n ∧ v = adjacent k := by
  constructor
  · rintro (h | ⟨x,z,hxz,hzn,hd,hv⟩)
    · exact Or.inl h
    · have hz : z = x+1 := by omega
      subst z
      exact Or.inr ⟨x, hzn, by simpa [moveLeft_adjacent, moveRight_adjacent] using hv⟩
  · rintro (h | ⟨k,hk,rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨k,k+1,by omega,hk,by omega,Or.inl (moveLeft_adjacent k).symm⟩

theorem repairsDisplaced_one_iff (n : ℕ) (cs : Network) :
    RepairsDisplaced n 1 cs ↔ RepairsAdjacent n cs := by
  constructor
  · intro h
    exact ⟨h id (Or.inl rfl), fun k hk => h (adjacent k)
      ((displaced_one_iff n _).mpr (Or.inr ⟨k,hk,rfl⟩))⟩
  · intro h v hv
    rcases (displaced_one_iff n v).mp hv with rfl | ⟨k,hk,rfl⟩
    · exact h.1
    · exact h.2 k hk

theorem displaced_one_exact (n : ℕ) :
    (∃ cs : Network, Valid n cs ∧ RepairsDisplaced n 1 cs ∧ cs.length = n-1) ∧
    (∀ cs : Network, Valid n cs → RepairsDisplaced n 1 cs → n-1 ≤ cs.length) := by
  obtain ⟨⟨cs,hv,hs,hl⟩,hmin⟩ := adjacent_exact n
  exact ⟨⟨cs,hv,(repairsDisplaced_one_iff n cs).mpr hs,hl⟩,
    fun cs hv hs => hmin cs hv ((repairsDisplaced_one_iff n cs).mp hs)⟩

theorem displaced_lower_bound (n d : ℕ) (hd : 1 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsDisplaced n d cs) : n-1 ≤ cs.length := by
  apply adjacent_lower_bound n cs hv
  refine ⟨hs id (Or.inl rfl), ?_⟩
  intro k hk
  apply hs
  exact Or.inr ⟨k,k+1,by omega,hk,by omega,Or.inl (moveLeft_adjacent k).symm⟩

/-! Monotone maps commute with networks; threshold separation is proved directly. -/

theorem step_map (c : Comparator) (v : State) (f : ℕ → ℕ) (hf : Monotone f) :
    step c (f ∘ v) = f ∘ step c v := by
  funext i
  simp only [step, Function.comp_apply]
  split_ifs <;> first | rfl | exact hf.map_min.symm | exact hf.map_max.symm

theorem run_map (cs : Network) (v : State) (f : ℕ → ℕ) (hf : Monotone f) :
    run cs (f ∘ v) = f ∘ run cs v := by
  induction cs generalizing v with
  | nil => rfl
  | cons c cs ih =>
    simp only [run, step_map c v f hf, ih]

def threshold (t : ℕ) (v : ℕ) : ℕ := if t ≤ v then 1 else 0

theorem threshold_monotone (t : ℕ) : Monotone (threshold t) := by
  intro a b hab
  simp only [threshold]
  split_ifs <;> omega

theorem threshold_separates (v w : State)
    (h : ∀ t, threshold t ∘ v = threshold t ∘ w) : v = w := by
  funext i
  have h1 := congrFun (h (v i)) i
  have h2 := congrFun (h (w i)) i
  simp only [Function.comp_apply, threshold] at h1 h2
  split_ifs at h1 h2 <;> omega

theorem threshold_run_iff (cs : Network) (v w : State) :
    run cs v = w ↔ ∀ t, run cs (threshold t ∘ v) = threshold t ∘ w := by
  constructor
  · intro h t
    rw [run_map cs v _ (threshold_monotone t), h]
  · intro h
    apply threshold_separates
    intro t
    rw [← run_map cs v _ (threshold_monotone t)]
    exact h t

/-! A third state tracks the ascending sweep on a transposition. -/

def transposition (x z : ℕ) : State := fun i =>
  if i = x then z else if i = z then x else i

def movingSwap (x c z : ℕ) : State := fun i =>
  if i = c then z else if i = z then x
  else if x ≤ i ∧ i < c then i+1 else i

theorem movingSwap_start (x z : ℕ) : movingSwap x x z = transposition x z := by
  funext i
  simp only [movingSwap, transposition]
  split_ifs <;> omega

theorem movingSwap_ordered_before (x c z k : ℕ)
    (_hx : x ≤ c) (hc : c < z) (hk : k < c) :
    movingSwap x c z k ≤ movingSwap x c z (k+1) := by
  simp only [movingSwap]
  split_ifs <;> omega

theorem step_movingSwap (x c z : ℕ) (hx : x ≤ c) (hc : c+1 < z) :
    step (c,c+1) (movingSwap x c z) = movingSwap x (c+1) z := by
  funext i
  simp only [step, movingSwap, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem step_movingSwap_finish (x c : ℕ) (hx : x ≤ c) :
    step (c,c+1) (movingSwap x c (c+1)) = moveRight x c := by
  funext i
  simp only [step, movingSwap, moveRight, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem up_moves_swap (a m x c z : ℕ)
    (ha : a ≤ c) (hx : x ≤ c) (hc : c < z) (hz : z ≤ a+m) :
    run (up a m) (movingSwap x c z) = moveRight x (z-1) := by
  induction m generalizing a c with
  | zero => omega
  | succ m ih =>
    simp only [up, run]
    by_cases he : a = c
    · subst a
      by_cases hend : c+1 = z
      · subst z
        rw [step_movingSwap_finish x c hx]
        simpa using up_fixed_moveRight (c+1) m x c hx (by omega)
      · rw [step_movingSwap x c z hx (by omega)]
        exact ih (c+1) (c+1) (by omega) (by omega) (by omega) (by omega)
    · rw [step_fixed (a,a+1) _ (by omega)
        (movingSwap_ordered_before x c z a hx hc (by omega))]
      exact ih (a+1) c (by omega) hx hc (by omega)

def Transposed (n d : ℕ) (v : State) : Prop :=
  v = id ∨ ∃ x z, x < z ∧ z < n ∧ z-x ≤ d ∧ v = transposition x z

def RepairsTransposed (n d : ℕ) (cs : Network) : Prop :=
  ∀ v, Transposed n d v → run cs v = id

theorem twoSweep_repairs_transposed (n d : ℕ) :
    RepairsTransposed n d (twoSweep n) := by
  intro v hv
  rw [twoSweep, run_append]
  rcases hv with rfl | ⟨x,z,hxz,hzn,_,rfl⟩
  · rw [up_id, down_id]
  · rw [← movingSwap_start x z,
      up_moves_swap 0 (n-1) x x z (by omega) (by omega) hxz (by omega)]
    exact down_sorts_moveRight 0 (n-2) x (z-1) (by omega) (by omega) (by omega)

theorem union_upper_bound (n d : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧
      (∀ v, Displaced n d v ∨ Transposed n d v → run cs v = id) ∧
      cs.length = 2*n-3 := by
  refine ⟨twoSweep n, twoSweep_valid n, ?_, twoSweep_length n hn⟩
  intro v hv
  rcases hv with h | h
  · exact twoSweep_repairs n d v h
  · exact twoSweep_repairs_transposed n d v h

theorem transposition_adjacent (x : ℕ) : transposition x (x+1) = adjacent x := rfl

theorem transposed_one_iff (n : ℕ) (v : State) :
    Transposed n 1 v ↔ v = id ∨ ∃ k, k+1 < n ∧ v = adjacent k := by
  constructor
  · rintro (h | ⟨x,z,hxz,hzn,hd,hv⟩)
    · exact Or.inl h
    · have hz : z = x+1 := by omega
      subst z
      exact Or.inr ⟨x,hzn,hv⟩
  · rintro (h | ⟨k,hk,rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨k,k+1,by omega,hk,by omega,rfl⟩

theorem repairsTransposed_one_iff (n : ℕ) (cs : Network) :
    RepairsTransposed n 1 cs ↔ RepairsAdjacent n cs := by
  constructor
  · intro h
    exact ⟨h id (Or.inl rfl), fun k hk => h (adjacent k)
      ((transposed_one_iff n _).mpr (Or.inr ⟨k,hk,rfl⟩))⟩
  · intro h v hv
    rcases (transposed_one_iff n v).mp hv with rfl | ⟨k,hk,rfl⟩
    · exact h.1
    · exact h.2 k hk

theorem transposed_one_exact (n : ℕ) :
    (∃ cs : Network, Valid n cs ∧ RepairsTransposed n 1 cs ∧ cs.length = n-1) ∧
    (∀ cs : Network, Valid n cs → RepairsTransposed n 1 cs → n-1 ≤ cs.length) := by
  obtain ⟨⟨cs,hv,hs,hl⟩,hmin⟩ := adjacent_exact n
  exact ⟨⟨cs,hv,(repairsTransposed_one_iff n cs).mpr hs,hl⟩,
    fun cs hv hs => hmin cs hv ((repairsTransposed_one_iff n cs).mp hs)⟩

theorem transposed_lower_bound (n d : ℕ) (hd : 1 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsTransposed n d cs) : n-1 ≤ cs.length := by
  apply adjacent_lower_bound n cs hv
  refine ⟨hs id (Or.inl rfl), ?_⟩
  intro k hk
  apply hs
  exact Or.inr ⟨k,k+1,by omega,hk,by omega,rfl⟩

/-! The three parity layers for displacement at most two. -/

theorem run_trigger (cs : Network) (v w : State) (t : Comparator)
    (hs : ∀ c ∈ cs, step c v = if c = t then w else v)
    (hw : ∀ c ∈ cs, step c w = w) :
    run cs v = if t ∈ cs then w else v := by
  induction cs with
  | nil => simp [run]
  | cons c cs ih =>
    have hs' := fun d hd => hs d (List.mem_cons_of_mem c hd)
    have hw' := fun d hd => hw d (List.mem_cons_of_mem c hd)
    rw [run, hs c (by simp)]
    by_cases he : c = t
    · simp [he, run_fixed cs w hw']
    · simp only [he, ↓reduceIte, ih hs' hw', List.mem_cons]
      simp [Ne.symm he]

def layer (n p : ℕ) : Network :=
  (List.range ((n-p)/2)).map (fun k => (2*k+p,2*k+p+1))

theorem layer_mem (n p : ℕ) (c : Comparator) (h : c ∈ layer n p) :
    ∃ k, k < (n-p)/2 ∧ c = (2*k+p,2*k+p+1) := by
  obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
  exact ⟨k,List.mem_range.mp hk,rfl⟩

theorem edge_mem_layer (n p k : ℕ) (hp : p < 2) :
    (k,k+1) ∈ layer n p ↔ k+1 < n ∧ k%2 = p := by
  constructor
  · intro h
    obtain ⟨j,hj,he⟩ := layer_mem n p (k,k+1) h
    have he' := congrArg Prod.fst he
    change k = 2*j+p at he'
    constructor <;> omega
  · rintro ⟨hk,hp'⟩
    apply List.mem_map.mpr
    refine ⟨k/2,List.mem_range.mpr (by omega),?_⟩
    have he : 2*(k/2)+p = k := by omega
    simp [he]

theorem layer_valid (n p : ℕ) : Valid n (layer n p) := by
  intro c hc
  obtain ⟨k,hk,rfl⟩ := layer_mem n p c hc
  exact ⟨by omega,by omega⟩

theorem layer_ordered (n p : ℕ) : ∀ c ∈ layer n p, c.1 < c.2 :=
  fun c hc => (layer_valid n p c hc).1

theorem layer_id (n p : ℕ) : run (layer n p) id = id :=
  run_id _ (layer_ordered n p)

theorem layer_left_two (n p x : ℕ) (hp : p < 2) (hx : x+2 < n) :
    run (layer n p) (moveLeft x (x+2)) =
      if x%2 = p then adjacent (x+1) else moveLeft x (x+2) := by
  by_cases he : x%2 = p
  · have hm : (x,x+1) ∈ layer n p := (edge_mem_layer n p x hp).mpr ⟨by omega,he⟩
    have hn : (x+1,x+1+1) ∉ layer n p := by
      intro h
      have := ((edge_mem_layer n p (x+1) hp).mp h).2
      omega
    rw [show (if x%2=p then adjacent (x+1) else moveLeft x (x+2)) =
      adjacent (x+1) by simp [he]]
    have hr := run_trigger (layer n p) (moveLeft x (x+2)) (adjacent (x+1)) (x,x+1)
    rw [hr, if_pos hm]
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      by_cases hk : 2*k+p = x
      · simp only [hk, ↓reduceIte]
        simpa [moveLeft_adjacent] using step_moveLeft x (x+2) (by omega)
      · rw [if_neg (by intro hh; exact hk (congrArg Prod.fst hh))]
        apply step_fixed _ _ (by omega)
        exact moveLeft_ordered x (x+2) (2*k+p) (by omega) hk
    · intro c hc
      rw [step_adjacent c (x+1) (layer_ordered n p c hc), if_neg]
      intro hh
      exact hn (hh ▸ hc)
  · rw [if_neg he]
    apply run_fixed
    intro c hc
    obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
    apply step_fixed _ _ (by omega)
    apply moveLeft_ordered x (x+2) (2*k+p) (by omega)
    intro hh
    apply he
    omega

theorem layer_right_two (n p x : ℕ) (hp : p < 2) (hx : x+2 < n) :
    run (layer n p) (moveRight x (x+2)) =
      if (x+1)%2 = p then adjacent x else moveRight x (x+2) := by
  by_cases he : (x+1)%2 = p
  · have hm : (x+1,x+1+1) ∈ layer n p :=
      (edge_mem_layer n p (x+1) hp).mpr ⟨by omega,he⟩
    have hn : (x,x+1) ∉ layer n p := by
      intro h
      have := ((edge_mem_layer n p x hp).mp h).2
      omega
    rw [if_pos he]
    have hr := run_trigger (layer n p) (moveRight x (x+2)) (adjacent x) (x+1,x+2)
    rw [hr, if_pos hm]
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      by_cases hk : 2*k+p = x+1
      · simp only [hk, ↓reduceIte]
        simpa [moveRight_adjacent] using step_moveRight x (x+1) (by omega)
      · rw [if_neg (by intro hh; exact hk (congrArg Prod.fst hh))]
        apply step_fixed _ _ (by omega)
        exact moveRight_ordered x (x+2) (2*k+p) (by omega) (by omega)
    · intro c hc
      rw [step_adjacent c x (layer_ordered n p c hc), if_neg]
      intro hh
      exact hn (hh ▸ hc)
  · rw [if_neg he]
    apply run_fixed
    intro c hc
    obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
    apply step_fixed _ _ (by omega)
    apply moveRight_ordered x (x+2) (2*k+p) (by omega)
    intro hh
    apply he
    omega

def parityNetwork (n : ℕ) : Network := layer n 1 ++ layer n 0 ++ layer n 1

theorem parityNetwork_valid (n : ℕ) : Valid n (parityNetwork n) := by
  intro c hc
  simp only [parityNetwork, List.mem_append] at hc
  rcases hc with (h | h) | h
  · exact layer_valid n 1 c h
  · exact layer_valid n 0 c h
  · exact layer_valid n 1 c h

theorem parityNetwork_length (n : ℕ) (hn : 1 ≤ n) :
    (parityNetwork n).length = n-1+(n-1)/2 := by
  simp only [parityNetwork, List.length_append, layer, List.length_map, List.length_range]
  omega

theorem parityNetwork_adjacent (n : ℕ) : RepairsAdjacent n (parityNetwork n) := by
  apply (repairsAdjacent_iff n _ (parityNetwork_valid n)).mpr
  intro k hk
  simp only [parityNetwork, List.mem_append]
  by_cases hp : k%2=0
  · exact Or.inl (Or.inr ((edge_mem_layer n 0 k (by omega)).mpr ⟨hk,hp⟩))
  · have hp' : k%2=1 := by omega
    exact Or.inr ((edge_mem_layer n 1 k (by omega)).mpr ⟨hk,hp'⟩)

theorem parityNetwork_left_two (n x : ℕ) (hx : x+2 < n) :
    run (parityNetwork n) (moveLeft x (x+2)) = id := by
  simp only [parityNetwork, run_append]
  rw [layer_left_two n 1 x (by omega) hx]
  by_cases hp : x%2=1
  · rw [if_pos hp, run_adjacent _ (x+1) (layer_ordered n 0)]
    have hm := (edge_mem_layer n 0 (x+1) (by omega)).mpr ⟨by omega,by omega⟩
    rw [if_pos hm, layer_id]
  · rw [if_neg hp, layer_left_two n 0 x (by omega) hx, if_pos (by omega)]
    rw [run_adjacent _ (x+1) (layer_ordered n 1)]
    exact if_pos ((edge_mem_layer n 1 (x+1) (by omega)).mpr ⟨by omega,by omega⟩)

theorem parityNetwork_right_two (n x : ℕ) (hx : x+2 < n) :
    run (parityNetwork n) (moveRight x (x+2)) = id := by
  simp only [parityNetwork, run_append]
  rw [layer_right_two n 1 x (by omega) hx]
  by_cases hp : (x+1)%2=1
  · rw [if_pos hp, run_adjacent _ x (layer_ordered n 0)]
    have hm := (edge_mem_layer n 0 x (by omega)).mpr ⟨by omega,by omega⟩
    rw [if_pos hm, layer_id]
  · rw [if_neg hp, layer_right_two n 0 x (by omega) hx, if_pos (by omega)]
    rw [run_adjacent _ x (layer_ordered n 1)]
    exact if_pos ((edge_mem_layer n 1 x (by omega)).mpr ⟨by omega,by omega⟩)

theorem parityNetwork_repairs (n : ℕ) : RepairsDisplaced n 2 (parityNetwork n) := by
  intro v hv
  rcases hv with rfl | ⟨x,z,hxz,hzn,hd,hv⟩
  · exact (parityNetwork_adjacent n).1
  · have hz : z=x+1 ∨ z=x+2 := by omega
    rcases hz with rfl | rfl
    · rcases hv with rfl | rfl
      · rw [moveLeft_adjacent]; exact (parityNetwork_adjacent n).2 x hzn
      · rw [moveRight_adjacent]; exact (parityNetwork_adjacent n).2 x hzn
    · rcases hv with rfl | rfl
      · exact parityNetwork_left_two n x hzn
      · exact parityNetwork_right_two n x hzn

theorem displaced_two_upper_bound (n : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧ RepairsDisplaced n 2 cs ∧
      cs.length = n-1+(n-1)/2 := by
  exact ⟨parityNetwork n,parityNetwork_valid n,parityNetwork_repairs n,
    parityNetwork_length n (by omega)⟩

theorem trans_two_ordered (x k : ℕ) (hk : k ≠ x) (hk' : k ≠ x+1) :
    transposition x (x+2) k ≤ transposition x (x+2) (k+1) := by
  simp only [transposition]
  split_ifs <;> omega

theorem step_trans_two_left (x : ℕ) :
    step (x,x+1) (transposition x (x+2)) = moveRight x (x+2) := by
  funext i
  simp only [step, transposition, moveRight, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem step_trans_two_right (x : ℕ) :
    step (x+1,x+2) (transposition x (x+2)) = moveLeft x (x+2) := by
  funext i
  simp only [step, transposition, moveLeft, Nat.min_def, Nat.max_def]
  split_ifs <;> omega

theorem layer_trans_two (n p x : ℕ) (hp : p < 2) (hx : x+2 < n) :
    run (layer n p) (transposition x (x+2)) =
      if x%2 = p then moveRight x (x+2) else moveLeft x (x+2) := by
  by_cases he : x%2=p
  · rw [if_pos he]
    have hm := (edge_mem_layer n p x hp).mpr ⟨by omega,he⟩
    have hr := run_trigger (layer n p) (transposition x (x+2))
      (moveRight x (x+2)) (x,x+1)
    rw [hr,if_pos hm]
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      by_cases hk : 2*k+p=x
      · simp only [hk,↓reduceIte]; exact step_trans_two_left x
      · rw [if_neg (by intro hh; exact hk (congrArg Prod.fst hh))]
        apply step_fixed _ _ (by omega)
        exact trans_two_ordered x (2*k+p) hk (by omega)
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      apply step_fixed _ _ (by omega)
      exact moveRight_ordered x (x+2) (2*k+p) (by omega) (by omega)
  · rw [if_neg he]
    have hm := (edge_mem_layer n p (x+1) hp).mpr ⟨by omega,by omega⟩
    have hr := run_trigger (layer n p) (transposition x (x+2))
      (moveLeft x (x+2)) (x+1,x+2)
    rw [hr,if_pos hm]
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      by_cases hk : 2*k+p=x+1
      · simp only [hk,↓reduceIte]; exact step_trans_two_right x
      · rw [if_neg (by intro hh; exact hk (congrArg Prod.fst hh))]
        apply step_fixed _ _ (by omega)
        exact trans_two_ordered x (2*k+p) (by omega) hk
    · intro c hc
      obtain ⟨k,_,rfl⟩ := layer_mem n p c hc
      apply step_fixed _ _ (by omega)
      exact moveLeft_ordered x (x+2) (2*k+p) (by omega) (by omega)

theorem parityNetwork_trans_two (n x : ℕ) (hx : x+2 < n) :
    run (parityNetwork n) (transposition x (x+2)) = id := by
  simp only [parityNetwork,run_append]
  rw [layer_trans_two n 1 x (by omega) hx]
  by_cases hp : x%2=1
  · rw [if_pos hp,layer_right_two n 0 x (by omega) hx,if_pos (by omega)]
    rw [run_adjacent _ x (layer_ordered n 1)]
    exact if_pos ((edge_mem_layer n 1 x (by omega)).mpr ⟨by omega,hp⟩)
  · rw [if_neg hp,layer_left_two n 0 x (by omega) hx,if_pos (by omega)]
    rw [run_adjacent _ (x+1) (layer_ordered n 1)]
    exact if_pos ((edge_mem_layer n 1 (x+1) (by omega)).mpr ⟨by omega,by omega⟩)

theorem parityNetwork_repairs_transposed (n : ℕ) :
    RepairsTransposed n 2 (parityNetwork n) := by
  intro v hv
  rcases hv with rfl | ⟨x,z,hxz,hzn,hd,rfl⟩
  · exact (parityNetwork_adjacent n).1
  · have hz : z=x+1 ∨ z=x+2 := by omega
    rcases hz with rfl | rfl
    · exact (parityNetwork_adjacent n).2 x hzn
    · exact parityNetwork_trans_two n x hzn

theorem union_two_upper_bound (n : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧
      (∀ v, Displaced n 2 v ∨ Transposed n 2 v → run cs v = id) ∧
      cs.length = n-1+(n-1)/2 := by
  refine ⟨parityNetwork n,parityNetwork_valid n,?_,parityNetwork_length n (by omega)⟩
  intro v hv
  rcases hv with h | h
  · exact parityNetwork_repairs n v h
  · exact parityNetwork_repairs_transposed n v h

theorem threshold_moveLeft_inside (x z t : ℕ) (hx : x < t) (hz : t ≤ z) :
    threshold t ∘ moveLeft x z = threshold t ∘ transposition x t := by
  funext i
  simp only [Function.comp_apply,threshold,moveLeft,transposition]
  split_ifs <;> omega

theorem threshold_moveRight_inside (x z t : ℕ) (hx : x < t) (hz : t ≤ z) :
    threshold t ∘ moveRight x z = threshold t ∘ transposition (t-1) z := by
  funext i
  simp only [Function.comp_apply,threshold,moveRight,transposition]
  split_ifs <;> omega

theorem threshold_moveLeft_outside (x z t : ℕ) (hxz : x ≤ z)
    (ht : t ≤ x ∨ z < t) : threshold t ∘ moveLeft x z = threshold t ∘ id := by
  funext i
  simp only [Function.comp_apply,threshold,moveLeft,id_eq]
  split_ifs <;> omega

theorem threshold_moveRight_outside (x z t : ℕ) (hxz : x ≤ z)
    (ht : t ≤ x ∨ z < t) : threshold t ∘ moveRight x z = threshold t ∘ id := by
  funext i
  simp only [Function.comp_apply,threshold,moveRight,id_eq]
  split_ifs <;> omega

theorem repairsTransposed_implies_displaced (n d : ℕ) (cs : Network)
    (hs : RepairsTransposed n d cs) : RepairsDisplaced n d cs := by
  intro v hv
  rcases hv with rfl | ⟨x,z,hxz,hzn,hd,rfl | rfl⟩
  · exact hs id (Or.inl rfl)
  · apply (threshold_run_iff cs _ id).mpr
    intro t
    by_cases ht : x < t ∧ t ≤ z
    · rw [threshold_moveLeft_inside x z t ht.1 ht.2,
        run_map cs _ _ (threshold_monotone t)]
      rw [hs (transposition x t) (Or.inr ⟨x,t,ht.1,by omega,by omega,rfl⟩)]
    · rw [threshold_moveLeft_outside x z t (by omega) (by omega),
        run_map cs _ _ (threshold_monotone t),hs id (Or.inl rfl)]
  · apply (threshold_run_iff cs _ id).mpr
    intro t
    by_cases ht : x < t ∧ t ≤ z
    · rw [threshold_moveRight_inside x z t ht.1 ht.2,
        run_map cs _ _ (threshold_monotone t)]
      rw [hs (transposition (t-1) z)
        (Or.inr ⟨t-1,z,by omega,hzn,by omega,rfl⟩)]
    · rw [threshold_moveRight_outside x z t (by omega) (by omega),
        run_map cs _ _ (threshold_monotone t),hs id (Or.inl rfl)]

/-! Temporal obstruction for two consecutive adjacent edges. -/

def Before (a b : Comparator) : Network → Prop
  | [] => False
  | c :: cs => (c = a ∧ b ∈ cs) ∨ Before a b cs

theorem before_mem_left (a b : Comparator) (cs : Network) (h : Before a b cs) : a ∈ cs := by
  induction cs with
  | nil => exact h.elim
  | cons c cs ih =>
    rcases h with ⟨rfl,_⟩ | h
    · simp
    · exact List.mem_cons_of_mem c (ih h)

theorem before_mem_right (a b : Comparator) (cs : Network) (h : Before a b cs) : b ∈ cs := by
  induction cs with
  | nil => exact h.elim
  | cons c cs ih =>
    rcases h with ⟨_,hb⟩ | h
    · exact List.mem_cons_of_mem c hb
    · exact List.mem_cons_of_mem c (ih h)

theorem both_before_repeat (a b : Comparator) (cs : Network) (hne : a ≠ b)
    (hab : Before a b cs) (hba : Before b a cs) :
    2 ≤ cs.count a ∨ 2 ≤ cs.count b := by
  induction cs with
  | nil => exact hab.elim
  | cons c cs ih =>
    by_cases ha : c=a
    · subst c
      have hr : Before b a cs := by
        rcases hba with ⟨h,_⟩ | h
        · exact (hne h).elim
        · exact h
      have hm := List.count_pos_iff.mpr (before_mem_right b a cs hr)
      exact Or.inl (by simp only [List.count_cons_self]; omega)
    · by_cases hb : c=b
      · subst c
        have hr : Before a b cs := by
          rcases hab with ⟨h,_⟩ | h
          · exact (ha h).elim
          · exact h
        have hm := List.count_pos_iff.mpr (before_mem_right a b cs hr)
        exact Or.inr (by simp only [List.count_cons_self]; omega)
      · have hab' : Before a b cs := by
          rcases hab with ⟨h,_⟩ | h
          · exact (ha h).elim
          · exact h
        have hba' : Before b a cs := by
          rcases hba with ⟨h,_⟩ | h
          · exact (hb h).elim
          · exact h
        simpa only [List.count_cons_of_ne ha,List.count_cons_of_ne hb] using ih hab' hba'

theorem moveLeft_two_ordered (c : Comparator) (x : ℕ) (hc : c.1 < c.2)
    (h0 : c ≠ (x,x+1)) (h1 : c ≠ (x,x+2)) :
    moveLeft x (x+2) c.1 ≤ moveLeft x (x+2) c.2 := by
  have hn0 : ¬(c.1=x ∧ c.2=x+1) := by rintro ⟨ha,hb⟩; exact h0 (Prod.ext ha hb)
  have hn1 : ¬(c.1=x ∧ c.2=x+2) := by rintro ⟨ha,hb⟩; exact h1 (Prod.ext ha hb)
  simp only [moveLeft]
  split_ifs <;> omega

theorem moveRight_two_ordered (c : Comparator) (x : ℕ) (hc : c.1 < c.2)
    (h0 : c ≠ (x+1,x+2)) (h1 : c ≠ (x,x+2)) :
    moveRight x (x+2) c.1 ≤ moveRight x (x+2) c.2 := by
  have hn0 : ¬(c.1=x+1 ∧ c.2=x+2) := by rintro ⟨ha,hb⟩; exact h0 (Prod.ext ha hb)
  have hn1 : ¬(c.1=x ∧ c.2=x+2) := by rintro ⟨ha,hb⟩; exact h1 (Prod.ext ha hb)
  simp only [moveRight]
  split_ifs <;> omega

theorem left_two_ne_id (x : ℕ) : moveLeft x (x+2) ≠ id := by
  intro h
  have hi := congrFun h x
  simp [moveLeft] at hi

theorem right_two_ne_id (x : ℕ) : moveRight x (x+2) ≠ id := by
  intro h
  have hi := congrFun h (x+2)
  simp [moveRight] at hi

theorem run_left_two_before (cs : Network) (x : ℕ)
    (ho : ∀ c ∈ cs, c.1 < c.2) (hl : (x,x+2) ∉ cs)
    (hs : run cs (moveLeft x (x+2)) = id) :
    Before (x,x+1) (x+1,x+2) cs := by
  induction cs with
  | nil => exact (left_two_ne_id x hs).elim
  | cons c cs ih =>
    have ho' : ∀ d ∈ cs, d.1 < d.2 := fun d hd => ho d (by simp [hd])
    have hl' : (x,x+2) ∉ cs := fun hh => hl (by simp [hh])
    by_cases he : c=(x,x+1)
    · subst c
      simp only [run,step_moveLeft x (x+2) (by omega)] at hs
      rw [moveLeft_adjacent,run_adjacent cs (x+1) ho'] at hs
      have hm : (x+1,x+1+1) ∈ cs := by
        by_contra hn
        rw [if_neg hn] at hs
        exact adjacent_ne_id (x+1) hs
      exact Or.inl ⟨rfl,hm⟩
    · have hc : c ≠ (x,x+2) := fun hh => hl (by simp [← hh])
      rw [run,step_fixed c _ (ho c (by simp)) (moveLeft_two_ordered c x
        (ho c (by simp)) he hc)] at hs
      exact Or.inr (ih ho' hl' hs)

theorem run_right_two_before (cs : Network) (x : ℕ)
    (ho : ∀ c ∈ cs, c.1 < c.2) (hl : (x,x+2) ∉ cs)
    (hs : run cs (moveRight x (x+2)) = id) :
    Before (x+1,x+2) (x,x+1) cs := by
  induction cs with
  | nil => exact (right_two_ne_id x hs).elim
  | cons c cs ih =>
    have ho' : ∀ d ∈ cs, d.1 < d.2 := fun d hd => ho d (by simp [hd])
    have hl' : (x,x+2) ∉ cs := fun hh => hl (by simp [hh])
    by_cases he : c=(x+1,x+2)
    · subst c
      simp only [run,step_moveRight x (x+1) (by omega)] at hs
      rw [moveRight_adjacent,run_adjacent cs x ho'] at hs
      have hm : (x,x+1) ∈ cs := by
        by_contra hn
        rw [if_neg hn] at hs
        exact adjacent_ne_id x hs
      exact Or.inl ⟨rfl,hm⟩
    · have hc : c ≠ (x,x+2) := fun hh => hl (by simp [← hh])
      rw [run,step_fixed c _ (ho c (by simp)) (moveRight_two_ordered c x
        (ho c (by simp)) he hc)] at hs
      exact Or.inr (ih ho' hl' hs)

theorem local_two_obstruction (n d x : ℕ) (hd : 2 ≤ d) (hx : x+2 < n)
    (cs : Network) (hv : Valid n cs) (hs : RepairsDisplaced n d cs) :
    (x,x+2) ∈ cs ∨ 2 ≤ cs.count (x,x+1) ∨ 2 ≤ cs.count (x+1,x+2) := by
  by_cases hl : (x,x+2) ∈ cs
  · exact Or.inl hl
  · apply Or.inr
    have ho : ∀ c ∈ cs, c.1 < c.2 := fun c hc => (hv c hc).1
    have hleft := hs (moveLeft x (x+2))
      (Or.inr ⟨x,x+2,by omega,hx,by omega,Or.inl rfl⟩)
    have hright := hs (moveRight x (x+2))
      (Or.inr ⟨x,x+2,by omega,hx,by omega,Or.inr rfl⟩)
    exact both_before_repeat _ _ cs (by intro hh; have := congrArg Prod.fst hh; omega)
      (run_left_two_before cs x ho hl hleft) (run_right_two_before cs x ho hl hright)

/-! Counting disjoint two-edge blocks proves the complete d=2 lower bound. -/

def Inside (x : ℕ) (c : Comparator) : Prop := x ≤ c.1 ∧ c.1 < c.2 ∧ c.2 ≤ x+2

instance (x : ℕ) (c : Comparator) : Decidable (Inside x c) :=
  inferInstanceAs (Decidable (x ≤ c.1 ∧ c.1 < c.2 ∧ c.2 ≤ x+2))

def localCount (cs : Network) (x : ℕ) : ℕ := (cs.filter (fun c => decide (Inside x c))).length

theorem localCount_cons (c : Comparator) (cs : Network) (x : ℕ) :
    localCount (c::cs) x = localCount cs x + if Inside x c then 1 else 0 := by
  by_cases h : Inside x c <;> simp [localCount,h]

def blockWeight : ℕ → Comparator → ℕ
  | 0, _ => 0
  | m+1, c => blockWeight m c + if Inside (2*m) c then 1 else 0

def blockTotal (cs : Network) : ℕ → ℕ
  | 0 => 0
  | m+1 => blockTotal cs m + localCount cs (2*m)

theorem blockWeight_zero (m : ℕ) (c : Comparator) (h : 2*m ≤ c.1) :
    blockWeight m c = 0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have hp : ¬Inside (2*m) c := by simp only [Inside]; omega
    simp only [blockWeight,if_neg hp,Nat.add_zero]
    exact ih (by omega)

theorem blockWeight_le_one (m : ℕ) (c : Comparator) : blockWeight m c ≤ 1 := by
  induction m with
  | zero => simp [blockWeight]
  | succ m ih =>
    simp only [blockWeight]
    by_cases h : Inside (2*m) c
    · rw [if_pos h,blockWeight_zero m c h.1]
    · rw [if_neg h,Nat.add_zero]; exact ih

theorem blockTotal_cons (c : Comparator) (cs : Network) (m : ℕ) :
    blockTotal (c::cs) m = blockTotal cs m + blockWeight m c := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [blockTotal,blockWeight,localCount_cons,ih]
    omega

theorem blockTotal_nil (m : ℕ) : blockTotal [] m = 0 := by
  induction m with
  | zero => rfl
  | succ m ih => simp [blockTotal,localCount,ih]

theorem blockTotal_count_le_length (cs : Network) (m : ℕ) :
    blockTotal cs m + cs.count (2*m,2*m+1) ≤ cs.length := by
  induction cs with
  | nil => simp [blockTotal_nil]
  | cons c cs ih =>
    rw [blockTotal_cons]
    by_cases he : c=(2*m,2*m+1)
    · subst c
      rw [List.count_cons_self,blockWeight_zero m (2*m,2*m+1) (by omega)]
      simp only [List.length_cons]
      omega
    · rw [List.count_cons_of_ne he]
      have hw := blockWeight_le_one m c
      simp only [List.length_cons]
      omega

theorem localCount_ge_counts (cs : Network) (x : ℕ) :
    cs.count (x,x+1) + cs.count (x+1,x+2) + cs.count (x,x+2) ≤ localCount cs x := by
  have h01 : (x,x+1) ≠ (x+1,x+2) := by intro h; have := congrArg Prod.fst h; omega
  have h02 : (x,x+1) ≠ (x,x+2) := by intro h; have := congrArg Prod.snd h; omega
  have h12 : (x+1,x+2) ≠ (x,x+2) := by intro h; have := congrArg Prod.fst h; omega
  induction cs with
  | nil => simp [localCount]
  | cons c cs ih =>
    rw [localCount_cons]
    by_cases h0 : c=(x,x+1)
    · subst c
      have hi : Inside x (x,x+1) := by simp only [Inside]; omega
      simp only [List.count_cons_self,List.count_cons_of_ne h01,
        List.count_cons_of_ne h02,if_pos hi]
      omega
    · by_cases h1 : c=(x+1,x+2)
      · subst c
        have hi : Inside x (x+1,x+2) := by simp only [Inside]; omega
        simp only [List.count_cons_self,List.count_cons_of_ne (Ne.symm h01),
          List.count_cons_of_ne h12,if_pos hi]
        omega
      · by_cases h2 : c=(x,x+2)
        · subst c
          have hi : Inside x (x,x+2) := by simp only [Inside]; omega
          simp only [List.count_cons_self,List.count_cons_of_ne (Ne.symm h02),
            List.count_cons_of_ne (Ne.symm h12),if_pos hi]
          omega
        · simp only [List.count_cons_of_ne h0,List.count_cons_of_ne h1,
            List.count_cons_of_ne h2]
          split_ifs <;> omega

theorem localCount_ge_three (n d x : ℕ) (hd : 2 ≤ d) (hx : x+2 < n)
    (cs : Network) (hv : Valid n cs) (hs : RepairsDisplaced n d cs) :
    3 ≤ localCount cs x := by
  have ha : RepairsAdjacent n cs := by
    refine ⟨hs id (Or.inl rfl),?_⟩
    intro k hk
    apply hs
    exact Or.inr ⟨k,k+1,by omega,hk,by omega,Or.inl (moveLeft_adjacent k).symm⟩
  have hm := (repairsAdjacent_iff n cs hv).mp ha
  have h0 := List.count_pos_iff.mpr (hm x (by omega))
  have h1 : 0 < cs.count (x+1,x+2) := by
    simpa [Nat.add_assoc] using List.count_pos_iff.mpr (hm (x+1) (by omega))
  have hc := localCount_ge_counts cs x
  rcases local_two_obstruction n d x hd hx cs hv hs with hl | hl | hl
  · have h2 := List.count_pos_iff.mpr hl
    omega
  · omega
  · omega

theorem blockTotal_ge_three (cs : Network) (m : ℕ)
    (h : ∀ t, t < m → 3 ≤ localCount cs (2*t)) : 3*m ≤ blockTotal cs m := by
  induction m with
  | zero => simp [blockTotal]
  | succ m ih =>
    have hp := ih (fun t ht => h t (by omega))
    have hh := h m (by omega)
    simp only [blockTotal]
    omega

theorem displaced_two_lower_bound (n d : ℕ) (hd : 2 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsDisplaced n d cs) :
    n-1+(n-1)/2 ≤ cs.length := by
  let m := (n-1)/2
  have hb : 3*m ≤ blockTotal cs m := by
    apply blockTotal_ge_three
    intro t ht
    exact localCount_ge_three n d (2*t) hd (by dsimp [m] at ht; omega) cs hv hs
  have hu := blockTotal_count_le_length cs m
  have hr : (n-1)%2 ≤ cs.count (2*m,2*m+1) := by
    by_cases he : (n-1)%2=0
    · omega
    · have hk : 2*m+1 < n := by dsimp [m]; omega
      have ha := hs (adjacent (2*m))
        (Or.inr ⟨2*m,2*m+1,by omega,hk,by omega,
          Or.inl (moveLeft_adjacent (2*m)).symm⟩)
      have ho : ∀ c ∈ cs, c.1 < c.2 := fun c hc => (hv c hc).1
      rw [run_adjacent cs (2*m) ho] at ha
      have hm : (2*m,2*m+1) ∈ cs := by
        by_contra hn
        rw [if_neg hn] at ha
        exact adjacent_ne_id (2*m) ha
      have hp := List.count_pos_iff.mpr hm
      omega
  dsimp [m] at hb hu hr
  omega

theorem transposed_two_lower_bound (n d : ℕ) (hd : 2 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsTransposed n d cs) :
    n-1+(n-1)/2 ≤ cs.length :=
  displaced_two_lower_bound n d hd cs hv (repairsTransposed_implies_displaced n d cs hs)

theorem displaced_two_exact (n : ℕ) (hn : 2 ≤ n) :
    (∃ cs : Network, Valid n cs ∧ RepairsDisplaced n 2 cs ∧
      cs.length = n-1+(n-1)/2) ∧
    (∀ cs : Network, Valid n cs → RepairsDisplaced n 2 cs →
      n-1+(n-1)/2 ≤ cs.length) := by
  exact ⟨displaced_two_upper_bound n hn,fun cs hv hs =>
    displaced_two_lower_bound n 2 (by omega) cs hv hs⟩

theorem transposed_two_exact (n : ℕ) (hn : 2 ≤ n) :
    (∃ cs : Network, Valid n cs ∧ RepairsTransposed n 2 cs ∧
      cs.length = n-1+(n-1)/2) ∧
    (∀ cs : Network, Valid n cs → RepairsTransposed n 2 cs →
      n-1+(n-1)/2 ≤ cs.length) := by
  refine ⟨⟨parityNetwork n,parityNetwork_valid n,parityNetwork_repairs_transposed n,
    parityNetwork_length n (by omega)⟩,?_⟩
  exact fun cs hv hs => transposed_two_lower_bound n 2 (by omega) cs hv hs

/-! The nesting argument from the d>=3 window lemma, at the timestamp level.
The link from network execution to these hypotheses is in `window_lemma` below. -/

def Occurs (e f : ℕ → ℕ) (k t : ℕ) : Prop := t = e k ∨ t = f k

def ForwardTriple (e f : ℕ → ℕ) (k : ℕ) : Prop :=
  ∃ a b c, Occurs e f k a ∧ Occurs e f (k+1) b ∧ Occurs e f (k+2) c ∧ a < b ∧ b < c

def BackwardTriple (e f : ℕ → ℕ) (k : ℕ) : Prop :=
  ∃ a b c, Occurs e f k a ∧ Occurs e f (k+1) b ∧ Occurs e f (k+2) c ∧ c < b ∧ b < a

def Nested (e f : ℕ → ℕ) (k : ℕ) : Prop := e (k+1) < e k ∧ f k < f (k+1)

def LeftBoundary (e f : ℕ → ℕ) (t : ℕ) : Prop :=
  (∃ a b, Occurs e f 0 a ∧ Occurs e f 1 b ∧ t < a ∧ a < b) ∧
  (∃ a b, Occurs e f 0 a ∧ Occurs e f 1 b ∧ b < a ∧ a < t)

def RightBoundary (e f : ℕ → ℕ) (k u : ℕ) : Prop :=
  (∃ a b, Occurs e f k a ∧ Occurs e f (k+1) b ∧ a < b ∧ b < u) ∧
  (∃ a b, Occurs e f k a ∧ Occurs e f (k+1) b ∧ u < b ∧ b < a)

theorem nested_step (e f : ℕ → ℕ) (k : ℕ)
    (h0 : e k < f k) (_h1 : e (k+1) < f (k+1)) (h2 : e (k+2) < f (k+2))
    (hn : Nested e f k) (hf : ForwardTriple e f k) (hb : BackwardTriple e f k) :
    Nested e f (k+1) := by
  obtain ⟨a,b,c,ha,hb',hc,hab,hbc⟩ := hf
  obtain ⟨a',b',c',ha',hb'',hc',hcb',hba'⟩ := hb
  have hea : e k ≤ a := by rcases ha with rfl | rfl <;> omega
  have hcf : c ≤ f (k+2) := by rcases hc with rfl | rfl <;> omega
  have haf : a' ≤ f k := by rcases ha' with rfl | rfl <;> omega
  have hec : e (k+2) ≤ c' := by rcases hc' with rfl | rfl <;> omega
  have hbf : b = f (k+1) := by
    rcases hb' with h | h
    · have := hn.1; omega
    · exact h
  have hbe : b' = e (k+1) := by
    rcases hb'' with h | h
    · exact h
    · have := hn.2; omega
  change e (k+1+1) < e (k+1) ∧ f (k+1) < f (k+1+1)
  simpa only [Nat.add_assoc] using (show e (k+2) < e (k+1) ∧ f (k+1) < f (k+2) by omega)

theorem left_boundary_nested (e f : ℕ → ℕ) (t : ℕ)
    (h0 : e 0 < f 0) (h1 : e 1 < f 1) (h : LeftBoundary e f t) : Nested e f 0 := by
  obtain ⟨⟨a,b,ha,hb,hta,hab⟩,⟨a',b',ha',hb',hba',hat⟩⟩ := h
  change e 1 < e 0 ∧ f 0 < f 1
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;> omega

theorem right_boundary_not_nested (e f : ℕ → ℕ) (k u : ℕ)
    (h0 : e k < f k) (_h1 : e (k+1) < f (k+1))
    (h : RightBoundary e f k u) : ¬Nested e f k := by
  obtain ⟨⟨a,b,ha,hb,hab,hbu⟩,⟨a',b',ha',hb',hub',hba'⟩⟩ := h
  intro hn
  have hn0 := hn.1
  have hn1 := hn.2
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl <;> omega

theorem two_time_window_impossible (m : ℕ) (hm : 2 ≤ m)
    (e f : ℕ → ℕ) (t u : ℕ)
    (hv : ∀ k, k < m → e k < f k)
    (hl : LeftBoundary e f t)
    (hr : RightBoundary e f (m-2) u)
    (ht : ∀ k, k+2 < m → ForwardTriple e f k ∧ BackwardTriple e f k) : False := by
  have hstart := left_boundary_nested e f t (hv 0 (by omega)) (hv 1 (by omega)) hl
  have hall : ∀ k, k+1 < m → Nested e f k := by
    intro k
    induction k with
    | zero => intro _; exact hstart
    | succ k ih =>
      intro hk
      have hprev := ih (by omega)
      have hf := (ht k (by omega)).1
      have hb := (ht k (by omega)).2
      exact nested_step e f k (hv k (by omega)) (hv (k+1) (by omega))
        (hv (k+2) (by omega)) hprev hf hb
  exact right_boundary_not_nested e f (m-2) u (hv (m-2) (by omega))
    (hv (m-2+1) (by omega)) hr (hall (m-2) (by omega))

/-! Model fidelity and consolidated statements. -/

theorem moveLeft_moveRight (x z i : ℕ) (h : x ≤ z) :
    moveLeft x z (moveRight x z i) = i := by
  simp only [moveLeft,moveRight]
  split_ifs <;> omega

theorem moveRight_moveLeft (x z i : ℕ) (h : x ≤ z) :
    moveRight x z (moveLeft x z i) = i := by
  simp only [moveLeft,moveRight]
  split_ifs <;> omega

theorem moveLeft_bijective (x z : ℕ) (h : x ≤ z) : Function.Bijective (moveLeft x z) := by
  constructor
  · intro a b he
    have hh := congrArg (moveRight x z) he
    simpa only [moveRight_moveLeft x z _ h] using hh
  · intro i
    exact ⟨moveRight x z i,moveLeft_moveRight x z i h⟩

theorem moveRight_bijective (x z : ℕ) (h : x ≤ z) : Function.Bijective (moveRight x z) := by
  constructor
  · intro a b he
    have hh := congrArg (moveLeft x z) he
    simpa only [moveLeft_moveRight x z _ h] using hh
  · intro i
    exact ⟨moveLeft x z i,moveRight_moveLeft x z i h⟩

theorem moveLeft_bounded (n x z i : ℕ) (_hx : x ≤ z) (hz : z < n) (hi : i < n) :
    moveLeft x z i < n := by
  simp only [moveLeft]
  split_ifs <;> omega

theorem moveRight_bounded (n x z i : ℕ) (hx : x ≤ z) (hz : z < n) (hi : i < n) :
    moveRight x z i < n := by
  simp only [moveRight]
  split_ifs <;> omega

theorem run_outside (n : ℕ) (cs : Network) (hv : Valid n cs) (v : State)
    (i : ℕ) (hi : n ≤ i) : run cs v i = v i := by
  induction cs generalizing v with
  | nil => rfl
  | cons c cs ih =>
    have hc := hv c (by simp)
    have ht : Valid n cs := fun d hd => hv d (by simp [hd])
    rw [run,ih ht]
    simp only [step]
    rw [if_neg (by omega),if_neg (by omega)]

def RepairsUnion (n d : ℕ) (cs : Network) : Prop :=
  ∀ v, Displaced n d v ∨ Transposed n d v → run cs v = id

def claimedSize (n d : ℕ) : ℕ :=
  if d = 1 then n-1 else if d = 2 then n-1+(n-1)/2 else 2*n-3

theorem all_upper_bounds (n d : ℕ) (hn : 2 ≤ n) :
    ∃ cs : Network, Valid n cs ∧ RepairsUnion n d cs ∧ cs.length = claimedSize n d := by
  by_cases h1 : d=1
  · subst d
    refine ⟨edges n,edges_valid n,?_,?_⟩
    · intro v hv
      rcases hv with h | h
      · exact (repairsDisplaced_one_iff n _).mpr (edges_repairs n) v h
      · exact (repairsTransposed_one_iff n _).mpr (edges_repairs n) v h
    · simpa [claimedSize] using edges_length n
  · by_cases h2 : d=2
    · subst d
      simpa only [claimedSize,show (2:ℕ) ≠ 1 by omega,↓reduceIte,RepairsUnion]
        using union_two_upper_bound n hn
    · simpa only [claimedSize,h1,h2,↓reduceIte,RepairsUnion] using union_upper_bound n d hn

theorem union_one_exact (n : ℕ) :
    (∃ cs : Network, Valid n cs ∧ RepairsUnion n 1 cs ∧ cs.length = n-1) ∧
    (∀ cs : Network, Valid n cs → RepairsUnion n 1 cs → n-1 ≤ cs.length) := by
  refine ⟨⟨edges n,edges_valid n,?_,edges_length n⟩,?_⟩
  · intro v hv
    rcases hv with h | h
    · exact (repairsDisplaced_one_iff n _).mpr (edges_repairs n) v h
    · exact (repairsTransposed_one_iff n _).mpr (edges_repairs n) v h
  · intro cs hv hs
    exact displaced_lower_bound n 1 (by omega) cs hv (fun v h => hs v (Or.inl h))

theorem union_two_exact (n : ℕ) (hn : 2 ≤ n) :
    (∃ cs : Network, Valid n cs ∧ RepairsUnion n 2 cs ∧ cs.length = n-1+(n-1)/2) ∧
    (∀ cs : Network, Valid n cs → RepairsUnion n 2 cs → n-1+(n-1)/2 ≤ cs.length) := by
  refine ⟨union_two_upper_bound n hn,?_⟩
  intro cs hv hs
  exact displaced_two_lower_bound n 2 (by omega) cs hv (fun v h => hs v (Or.inl h))

theorem small_displacement_exact (n d : ℕ) (hn : 2 ≤ n)
    (hd : 1 ≤ d) (hd' : d ≤ 2) :
    (∃ cs : Network, Valid n cs ∧ RepairsUnion n d cs ∧ cs.length = claimedSize n d) ∧
    (∀ cs : Network, Valid n cs →
      (RepairsDisplaced n d cs ∨ RepairsTransposed n d cs) →
      claimedSize n d ≤ cs.length) := by
  refine ⟨all_upper_bounds n d hn,?_⟩
  intro cs hv hs
  have hdCases : d=1 ∨ d=2 := by omega
  rcases hdCases with rfl | rfl
  · simp only [claimedSize,↓reduceIte]
    rcases hs with h | h
    · exact displaced_lower_bound n 1 (by omega) cs hv h
    · exact transposed_lower_bound n 1 (by omega) cs hv h
  · simp only [claimedSize,show (2:ℕ) ≠ 1 by omega,↓reduceIte]
    rcases hs with h | h
    · exact displaced_two_lower_bound n 2 (by omega) cs hv h
    · exact transposed_two_lower_bound n 2 (by omega) cs hv h

theorem all_d_ge_two_lower_bound (n d : ℕ) (hd : 2 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsDisplaced n d cs ∨ RepairsTransposed n d cs) :
    n-1+(n-1)/2 ≤ cs.length := by
  rcases hs with h | h
  · exact displaced_two_lower_bound n d hd cs hv h
  · exact transposed_two_lower_bound n d hd cs hv h

/-! The lower bound `2n-3` for `d ≥ 3`: from the execution of a network to time stamps. -/

/-- The only comparators that change `moveLeft x z` start at `x` and end inside `(x,z]`. -/
theorem moveLeft_step_fixed (c : Comparator) (x z : ℕ) (hc : c.1 < c.2) (hxz : x ≤ z)
    (h : ¬(c.1 = x ∧ c.2 ≤ z)) : step c (moveLeft x z) = moveLeft x z := by
  apply step_fixed c _ hc
  simp only [moveLeft]
  split_ifs <;> omega

/-- The only comparators that change `moveRight x z` end at `z` and start inside `[x,z)`. -/
theorem moveRight_step_fixed (c : Comparator) (x z : ℕ) (hc : c.1 < c.2) (hxz : x ≤ z)
    (h : ¬(c.2 = z ∧ x ≤ c.1)) : step c (moveRight x z) = moveRight x z := by
  apply step_fixed c _ hc
  simp only [moveRight]
  split_ifs <;> omega

/-- No comparator of `cs` with both ends in `[x,z]` is long. -/
def NoLong (cs : Network) (x z : ℕ) : Prop :=
  ∀ c ∈ cs, x ≤ c.1 → c.2 ≤ z → c.2 = c.1+1

theorem moveLeft_ne_id (x l : ℕ) : moveLeft x (x+(l+1)) ≠ id := by
  intro h
  have hi := congrFun h x
  simp [moveLeft] at hi

theorem moveRight_ne_id (x l : ℕ) : moveRight x (x+(l+1)) ≠ id := by
  intro h
  have hi := congrFun h (x+(l+1))
  simp [moveRight] at hi

/-- Repairing `moveLeft x (x+l)` without long comparators uses the edges
`x, x+1, …, x+l-1` in this order in time. -/
theorem up_sublist (cs : Network) (x l : ℕ) (ho : ∀ c ∈ cs, c.1 < c.2)
    (hn : NoLong cs x (x+l)) (hs : run cs (moveLeft x (x+l)) = id) :
    (up x l).Sublist cs := by
  induction cs generalizing x l with
  | nil =>
    cases l with
    | zero => simp [up]
    | succ l => exact (moveLeft_ne_id x l hs).elim
  | cons c cs ih =>
    have ho' : ∀ d ∈ cs, d.1 < d.2 := fun d hd => ho d (by simp [hd])
    have hc := ho c (by simp)
    cases l with
    | zero => simp [up]
    | succ l =>
      by_cases he : c.1 = x ∧ c.2 ≤ x+(l+1)
      · have h2 := hn c (by simp) (by omega) he.2
        have hce : c = (x,x+1) := Prod.ext he.1 (by omega)
        subst hce
        rw [run,step_moveLeft x (x+(l+1)) (by omega),
          show x+(l+1) = x+1+l by omega] at hs
        refine List.Sublist.cons_cons _ (ih (x+1) l ho' ?_ hs)
        intro d hd h1 h3
        exact hn d (by simp [hd]) (by omega) (by omega)
      · rw [run,moveLeft_step_fixed c x _ hc (by omega) he] at hs
        exact List.Sublist.cons c (ih x (l+1) ho'
          (fun d hd => hn d (by simp [hd])) hs)

/-- Repairing `moveRight x (x+l)` without long comparators uses the same edges in the
opposite order. -/
theorem down_sublist (cs : Network) (x l : ℕ) (ho : ∀ c ∈ cs, c.1 < c.2)
    (hn : NoLong cs x (x+l)) (hs : run cs (moveRight x (x+l)) = id) :
    (down x l).Sublist cs := by
  induction cs generalizing l with
  | nil =>
    cases l with
    | zero => simp [down]
    | succ l => exact (moveRight_ne_id x l hs).elim
  | cons c cs ih =>
    have ho' : ∀ d ∈ cs, d.1 < d.2 := fun d hd => ho d (by simp [hd])
    have hc := ho c (by simp)
    cases l with
    | zero => simp [down]
    | succ l =>
      by_cases he : c.2 = x+(l+1) ∧ x ≤ c.1
      · have h2 := hn c (by simp) he.2 (by omega)
        have hce : c = (x+l,x+l+1) := Prod.ext (by omega) (by omega)
        subst hce
        rw [run,← Nat.add_assoc,step_moveRight x (x+l) (by omega)] at hs
        refine List.Sublist.cons_cons _ (ih l ho' ?_ hs)
        intro d hd h1 h3
        exact hn d (by simp [hd]) h1 (by omega)
      · rw [run,moveRight_step_fixed c x _ hc (by omega) he] at hs
        exact List.Sublist.cons c (ih (l+1) ho'
          (fun d hd => hn d (by simp [hd])) hs)

/-! Times are positions in the list. -/

theorem sublist_two_times (A B : Comparator) (cs : Network) (h : [A,B].Sublist cs) :
    ∃ p q : ℕ, p < q ∧ cs[p]? = some A ∧ cs[q]? = some B := by
  obtain ⟨g,hg⟩ := List.sublist_iff_exists_orderEmbedding_getElem?_eq.mp h
  exact ⟨g 0,g 1,g.strictMono (by omega),(hg 0).symm,(hg 1).symm⟩

theorem sublist_three_times (A B C : Comparator) (cs : Network) (h : [A,B,C].Sublist cs) :
    ∃ p q r : ℕ, p < q ∧ q < r ∧ cs[p]? = some A ∧ cs[q]? = some B ∧ cs[r]? = some C := by
  obtain ⟨g,hg⟩ := List.sublist_iff_exists_orderEmbedding_getElem?_eq.mp h
  exact ⟨g 0,g 1,g 2,g.strictMono (by omega),g.strictMono (by omega),
    (hg 0).symm,(hg 1).symm,(hg 2).symm⟩

theorem count_one_time (A : Comparator) (cs : Network) (h : cs.count A = 1) :
    ∃ t : ℕ, ∀ p : ℕ, cs[p]? = some A → p = t := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    by_cases he : c = A
    · subst c
      rw [List.count_cons_self] at h
      have h0 : A ∉ cs := List.count_eq_zero.mp (by omega)
      refine ⟨0,fun p hp => ?_⟩
      cases p with
      | zero => rfl
      | succ p =>
        rw [List.getElem?_cons_succ] at hp
        exact (h0 (List.mem_of_getElem? hp)).elim
    · rw [List.count_cons_of_ne he] at h
      obtain ⟨t,ht⟩ := ih h
      refine ⟨t+1,fun p hp => ?_⟩
      cases p with
      | zero => simp at hp; exact (he hp).elim
      | succ p => rw [List.getElem?_cons_succ] at hp; rw [ht p hp]

theorem count_two_times (A : Comparator) (cs : Network) (h : cs.count A = 2) :
    ∃ e f : ℕ, e < f ∧ ∀ p : ℕ, cs[p]? = some A → p = e ∨ p = f := by
  induction cs with
  | nil => simp at h
  | cons c cs ih =>
    by_cases he : c = A
    · subst c
      rw [List.count_cons_self] at h
      obtain ⟨t,ht⟩ := count_one_time A cs (by omega)
      refine ⟨0,t+1,by omega,fun p hp => ?_⟩
      cases p with
      | zero => exact Or.inl rfl
      | succ p => rw [List.getElem?_cons_succ] at hp; exact Or.inr (by rw [ht p hp])
    · rw [List.count_cons_of_ne he] at h
      obtain ⟨e,f,hef,ht⟩ := ih h
      refine ⟨e+1,f+1,by omega,fun p hp => ?_⟩
      cases p with
      | zero => simp at hp; exact (he hp).elim
      | succ p =>
        rw [List.getElem?_cons_succ] at hp
        rcases ht p hp with h | h <;> omega

/-- The window lemma of Section 3. If the edges `i < j` occur once and all edges between
them at least twice, then the window `[i,j+1]` contains a long comparator, or some edge
strictly between occurs at least three times. -/
theorem window_lemma (n d i j : ℕ) (hd : 3 ≤ d) (hij : i < j) (hj : j+1 < n)
    (cs : Network) (hv : Valid n cs) (hs : RepairsDisplaced n d cs)
    (hi1 : cs.count (i,i+1) = 1) (hj1 : cs.count (j,j+1) = 1)
    (hmid : ∀ k, i < k → k < j → 2 ≤ cs.count (k,k+1)) :
    (∃ c ∈ cs, i ≤ c.1 ∧ c.2 ≤ j+1 ∧ c.2 ≠ c.1+1) ∨
      ∃ k, i < k ∧ k < j ∧ 3 ≤ cs.count (k,k+1) := by
  by_contra hcon
  have hnl : NoLong cs i (j+1) := by
    intro c hc h1 h2
    by_contra h3
    exact hcon (Or.inl ⟨c,hc,h1,h2,h3⟩)
  have h2 : ∀ k, i < k → k < j → cs.count (k,k+1) = 2 := by
    intro k hk hk'
    have ha := hmid k hk hk'
    by_contra hne
    exact hcon (Or.inr ⟨k,hk,hk',by omega⟩)
  have ho : ∀ c ∈ cs, c.1 < c.2 := fun c hc => (hv c hc).1
  have hup : ∀ x l, i ≤ x → 1 ≤ l → l ≤ 3 → x+l ≤ j+1 → (up x l).Sublist cs := by
    intro x l hx hl hl3 hxl
    refine up_sublist cs x l ho (fun c hc h1 h2 => hnl c hc (by omega) (by omega)) ?_
    exact hs _ (Or.inr ⟨x,x+l,by omega,by omega,by omega,Or.inl rfl⟩)
  have hdown : ∀ x l, i ≤ x → 1 ≤ l → l ≤ 3 → x+l ≤ j+1 → (down x l).Sublist cs := by
    intro x l hx hl hl3 hxl
    refine down_sublist cs x l ho (fun c hc h1 h2 => hnl c hc (by omega) (by omega)) ?_
    exact hs _ (Or.inr ⟨x,x+l,by omega,by omega,by omega,Or.inr rfl⟩)
  have hup3 : ∀ x, i ≤ x → x+2 ≤ j → ∃ p q r : ℕ, p < q ∧ q < r ∧
      cs[p]? = some (x,x+1) ∧ cs[q]? = some (x+1,x+1+1) ∧ cs[r]? = some (x+2,x+2+1) :=
    fun x h1 h2 => sublist_three_times _ _ _ cs (hup x 3 h1 (by omega) (by omega) (by omega))
  have hdown3 : ∀ x, i ≤ x → x+2 ≤ j → ∃ p q r : ℕ, p < q ∧ q < r ∧
      cs[p]? = some (x+2,x+2+1) ∧ cs[q]? = some (x+1,x+1+1) ∧ cs[r]? = some (x,x+1) :=
    fun x h1 h2 => sublist_three_times _ _ _ cs (hdown x 3 h1 (by omega) (by omega) (by omega))
  obtain ⟨t,ht⟩ := count_one_time _ cs hi1
  obtain ⟨u,hu⟩ := count_one_time _ cs hj1
  by_cases g1 : j = i+1
  · subst j
    obtain ⟨p,q,hpq,hp,hq⟩ := sublist_two_times _ _ cs
      (hup i 2 (by omega) (by omega) (by omega) (by omega))
    obtain ⟨p',q',hpq',hp',hq'⟩ := sublist_two_times _ _ cs
      (hdown i 2 (by omega) (by omega) (by omega) (by omega))
    have a1 := ht p hp
    have a2 := hu q hq
    have a3 := hu p' hp'
    have a4 := ht q' hq'
    omega
  by_cases g2 : j = i+2
  · subst j
    obtain ⟨p,q,r,hpq,hqr,hp,_,hr⟩ := hup3 i (by omega) (by omega)
    obtain ⟨p',q',r',hpq',hqr',hp',_,hr'⟩ := hdown3 i (by omega) (by omega)
    have a1 := ht p hp
    have a2 := hu r hr
    have a3 := hu p' hp'
    have a4 := ht r' hr'
    omega
  have htimes : ∀ k, ∃ e f : ℕ, k < j-i-1 → e < f ∧
      ∀ p : ℕ, cs[p]? = some (i+1+k,i+1+k+1) → p = e ∨ p = f := by
    intro k
    by_cases hk : k < j-i-1
    · obtain ⟨e,f,hef,hall⟩ := count_two_times _ cs (h2 (i+1+k) (by omega) (by omega))
      exact ⟨e,f,fun _ => ⟨hef,hall⟩⟩
    · exact ⟨0,0,fun h => (hk h).elim⟩
  choose e f hef using htimes
  refine two_time_window_impossible (j-i-1) (by omega) e f t u
    (fun k hk => (hef k hk).1) ⟨?_,?_⟩ ⟨?_,?_⟩ ?_
  · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hup3 i (by omega) (by omega)
    have a1 := ht p hp
    exact ⟨q,r,(hef 0 (by omega)).2 q hq,(hef 1 (by omega)).2 r hr,by omega,hqr⟩
  · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hdown3 i (by omega) (by omega)
    have a1 := ht r hr
    exact ⟨q,p,(hef 0 (by omega)).2 q hq,(hef 1 (by omega)).2 p hp,hpq,by omega⟩
  · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hup3 (j-2) (by omega) (by omega)
    rw [show j-2+2 = j by omega] at hr
    have a1 := hu r hr
    refine ⟨p,q,(hef (j-i-1-2) (by omega)).2 p ?_,
      (hef (j-i-1-2+1) (by omega)).2 q ?_,hpq,by omega⟩
    · rw [show i+1+(j-i-1-2) = j-2 by omega]; exact hp
    · rw [show i+1+(j-i-1-2+1) = j-2+1 by omega]; exact hq
  · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hdown3 (j-2) (by omega) (by omega)
    rw [show j-2+2 = j by omega] at hp
    have a1 := hu p hp
    refine ⟨r,q,(hef (j-i-1-2) (by omega)).2 r ?_,
      (hef (j-i-1-2+1) (by omega)).2 q ?_,by omega,hqr⟩
    · rw [show i+1+(j-i-1-2) = j-2 by omega]; exact hr
    · rw [show i+1+(j-i-1-2+1) = j-2+1 by omega]; exact hq
  · intro k hk
    constructor
    · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hup3 (i+1+k) (by omega) (by omega)
      exact ⟨p,q,r,(hef k (by omega)).2 p hp,(hef (k+1) (by omega)).2 q hq,
        (hef (k+2) (by omega)).2 r hr,hpq,hqr⟩
    · obtain ⟨p,q,r,hpq,hqr,hp,hq,hr⟩ := hdown3 (i+1+k) (by omega) (by omega)
      exact ⟨r,q,p,(hef k (by omega)).2 r hr,(hef (k+1) (by omega)).2 q hq,
        (hef (k+2) (by omega)).2 p hp,hpq,hqr⟩

/-! Counting by the larger wire of a comparator. -/

/-- The number of comparators with both ends in `[0,k]` (for comparators with `c.1 < c.2`). -/
def upTo (cs : Network) (k : ℕ) : ℕ := cs.countP (fun c => decide (c.2 ≤ k))

theorem upTo_cons (c : Comparator) (cs : Network) (k : ℕ) :
    upTo (c::cs) k = upTo cs k + if c.2 ≤ k then 1 else 0 := by
  simp [upTo,List.countP_cons]

theorem upTo_le_length (cs : Network) (k : ℕ) : upTo cs k ≤ cs.length :=
  List.countP_le_length

theorem upTo_step (cs : Network) (k : ℕ) :
    upTo cs k + cs.count (k,k+1) ≤ upTo cs (k+1) := by
  induction cs with
  | nil => simp [upTo]
  | cons c cs ih =>
    rw [upTo_cons,upTo_cons]
    by_cases he : c = (k,k+1)
    · subst c
      rw [List.count_cons_self,if_neg (by simp),if_pos (by simp)]
      omega
    · rw [List.count_cons_of_ne he]
      split_ifs <;> omega

theorem upTo_step_long (cs : Network) (k : ℕ) (c : Comparator) (hc : c ∈ cs)
    (h2 : c.2 = k+1) (hne : c ≠ (k,k+1)) :
    upTo cs k + cs.count (k,k+1) + 1 ≤ upTo cs (k+1) := by
  induction cs with
  | nil => simp at hc
  | cons b cs ih =>
    rw [upTo_cons,upTo_cons]
    by_cases hb : c = b
    · subst b
      have := upTo_step cs k
      rw [List.count_cons_of_ne hne,if_neg (by omega),if_pos (by omega)]
      omega
    · have hm : c ∈ cs := by
        rcases List.mem_cons.mp hc with h | h
        · exact (hb h).elim
        · exact h
      have := ih hm
      by_cases he : b = (k,k+1)
      · subst b
        rw [List.count_cons_self,if_neg (by simp),if_pos (by simp)]
        omega
      · rw [List.count_cons_of_ne he]
        split_ifs <;> omega

theorem upTo_double (cs : Network) (a b : ℕ) (hab : a ≤ b)
    (h : ∀ k, a ≤ k → k < b → 2 ≤ cs.count (k,k+1)) :
    upTo cs a + 2*(b-a) ≤ upTo cs b := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    simp
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; simp
    · have h1 := ih (by omega) (fun k hk hk' => h k hk (by omega))
      have h2 := h b (by omega) (by omega)
      have h3 := upTo_step cs b
      omega

theorem last_single (p : ℕ → Prop) (j : ℕ) :
    (∀ k, k < j → ¬p k) ∨ ∃ i, i < j ∧ p i ∧ ∀ k, i < k → k < j → ¬p k := by
  induction j with
  | zero => exact Or.inl (fun k hk => by omega)
  | succ j ih =>
    by_cases hp : p j
    · exact Or.inr ⟨j,by omega,hp,fun k h1 h2 => by omega⟩
    · rcases ih with h | ⟨i,hi,hpi,h⟩
      · refine Or.inl (fun k hk => ?_)
        by_cases he : k = j
        · subst k; exact hp
        · exact h k (by omega)
      · refine Or.inr ⟨i,by omega,hpi,fun k h1 h2 => ?_⟩
        by_cases he : k = j
        · subst k; exact hp
        · exact h k h1 (by omega)

theorem edge_count_pos (n d : ℕ) (hd : 1 ≤ d) (cs : Network) (hv : Valid n cs)
    (hs : RepairsDisplaced n d cs) (k : ℕ) (hk : k+1 < n) : 1 ≤ cs.count (k,k+1) := by
  have ha : RepairsAdjacent n cs := by
    refine ⟨hs id (Or.inl rfl),fun k hk => hs _ ?_⟩
    exact Or.inr ⟨k,k+1,by omega,hk,by omega,Or.inl (moveLeft_adjacent k).symm⟩
  exact List.count_pos_iff.mpr ((repairsAdjacent_iff n cs hv).mp ha k hk)

/-- Up to and including a single edge `j` there are at least `2j+1` comparators. -/
theorem upTo_single (n d : ℕ) (hd : 3 ≤ d) (cs : Network) (hv : Valid n cs)
    (hs : RepairsDisplaced n d cs) (j : ℕ) (hj : j+1 < n)
    (hj1 : cs.count (j,j+1) = 1) : 2*j+1 ≤ upTo cs (j+1) := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have hpos := edge_count_pos n d (by omega) cs hv hs
    have hlast := upTo_step cs j
    rcases last_single (fun k => cs.count (k,k+1) = 1) j with h | ⟨i,hij,hi1,h⟩
    · have := upTo_double cs 0 j (by omega) (fun k _ hk => by
        have h1 := h k hk
        have h2 := hpos k (by omega)
        omega)
      omega
    · have hmid : ∀ k, i < k → k < j → 2 ≤ cs.count (k,k+1) := by
        intro k hk hk'
        have h1 := h k hk hk'
        have h2 := hpos k (by omega)
        omega
      have hI := ih i hij (by omega) hi1
      -- a surplus comparator whose larger wire is `y+1`, with `i < y`
      have key : ∀ y, i < y → y < j → upTo cs y + 3 ≤ upTo cs (y+1) →
          2*j+1 ≤ upTo cs (j+1) := by
        intro y hy hy' h3
        have b1 := upTo_double cs (i+1) y (by omega)
          (fun k hk hk' => hmid k (by omega) (by omega))
        have b2 := upTo_double cs (y+1) j (by omega)
          (fun k hk hk' => hmid k (by omega) (by omega))
        omega
      rcases window_lemma n d i j hd hij hj cs hv hs hi1 hj1 hmid with
        ⟨c,hc,hc1,hc2,hc3⟩ | ⟨k,hk,hk',hk3⟩
      · have hlt := (hv c hc).1
        obtain ⟨y,hy⟩ : ∃ y, c.2 = y+1 := ⟨c.2-1,by omega⟩
        have hne : c ≠ (y,y+1) := by
          intro he
          have := congrArg Prod.fst he
          change c.1 = y at this
          omega
        have hstep := upTo_step_long cs y c hc hy hne
        by_cases hyj : y < j
        · have := hmid y (by omega) hyj
          exact key y (by omega) hyj (by omega)
        · have : y = j := by omega
          subst y
          have b1 := upTo_double cs (i+1) j (by omega)
            (fun k hk hk' => hmid k (by omega) hk')
          omega
      · have := upTo_step cs k
        exact key k hk hk' (by omega)

/-- The lower bound of the Theorem for `d ≥ 3`. -/
theorem displaced_three_lower_bound (n d : ℕ) (hd : 3 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsDisplaced n d cs) : 2*n-3 ≤ cs.length := by
  have hlen := upTo_le_length cs (n-1)
  have hpos := edge_count_pos n d (by omega) cs hv hs
  rcases last_single (fun k => cs.count (k,k+1) = 1) (n-1) with h | ⟨j,hj,hj1,h⟩
  · have := upTo_double cs 0 (n-1) (by omega) (fun k _ hk => by
      have h1 := h k hk
      have h2 := hpos k (by omega)
      omega)
    omega
  · have hI := upTo_single n d hd cs hv hs j (by omega) hj1
    have := upTo_double cs (j+1) (n-1) (by omega) (fun k hk hk' => by
      have h1 := h k (by omega) hk'
      have h2 := hpos k (by omega)
      omega)
    omega

theorem transposed_three_lower_bound (n d : ℕ) (hd : 3 ≤ d) (cs : Network)
    (hv : Valid n cs) (hs : RepairsTransposed n d cs) : 2*n-3 ≤ cs.length :=
  displaced_three_lower_bound n d hd cs hv (repairsTransposed_implies_displaced n d cs hs)

theorem all_lower_bounds (n d : ℕ) (hd : 1 ≤ d) (cs : Network) (hv : Valid n cs)
    (hs : RepairsDisplaced n d cs ∨ RepairsTransposed n d cs) :
    claimedSize n d ≤ cs.length := by
  have hs' : RepairsDisplaced n d cs :=
    hs.elim id (repairsTransposed_implies_displaced n d cs)
  simp only [claimedSize]
  split_ifs with h1 h2
  · exact displaced_lower_bound n d hd cs hv hs'
  · exact displaced_two_lower_bound n d (by omega) cs hv hs'
  · exact displaced_three_lower_bound n d (by omega) cs hv hs'

/-! Comparators in either direction: `(a,b)` with `a ≠ b` puts the minimum on `a`. -/

def ValidAny (n : ℕ) (gs : Network) : Prop :=
  ∀ c ∈ gs, c.1 ≠ c.2 ∧ c.1 < n ∧ c.2 < n

theorem valid_validAny (n : ℕ) (cs : Network) (h : Valid n cs) : ValidAny n cs := by
  intro c hc
  have := h c hc
  omega

theorem relabel_step (a b : ℕ) (σ : Equiv.Perm ℕ) (v : State) : step (a,b) (v ∘ σ) = step (σ a,σ b) v ∘ σ := by
  funext i
  simp only [step,Function.comp_apply,σ.injective.eq_iff]

theorem relabel_step_swap (a b : ℕ) (σ : Equiv.Perm ℕ) (v : State) (hab : a ≠ b) :
    step (a,b) (v ∘ σ) = step (σ b,σ a) v ∘ ((Equiv.swap a b).trans σ) := by
  funext i
  simp only [step,Function.comp_apply,Equiv.trans_apply,σ.injective.eq_iff]
  by_cases ha : i = a
  · subst i
    simp [min_comm]
  · by_cases hb : i = b
    · subst i
      simp [hab,Ne.symm hab,max_comm]
    · simp [Equiv.swap_apply_of_ne_of_ne ha hb,ha,hb]

theorem relabel (n : ℕ) (gs : Network) (σ : Equiv.Perm ℕ) (hg : ValidAny n gs)
    (hσ : ∀ i, i < n → σ i < n) :
    ∃ cs : Network, Valid n cs ∧ cs.length = gs.length ∧
      ∃ τ : Equiv.Perm ℕ, ∀ v : State, run gs (v ∘ σ) = run cs v ∘ τ := by
  induction gs generalizing σ with
  | nil => exact ⟨[],by simp [Valid],rfl,σ,fun v => rfl⟩
  | cons c gs ih =>
    obtain ⟨a,b⟩ := c
    have hg' : ValidAny n gs := fun d hd => hg d (by simp [hd])
    obtain ⟨hab,ha,hb⟩ := hg (a,b) (by simp)
    change a ≠ b at hab
    change a < n at ha
    change b < n at hb
    have hne : σ a ≠ σ b := fun h => hab (σ.injective h)
    by_cases hlt : σ a < σ b
    · obtain ⟨cs,hv,hl,τ,hτ⟩ := ih σ hg' hσ
      refine ⟨(σ a,σ b)::cs,?_,by simp [hl],τ,fun v => ?_⟩
      · intro d hd
        rcases List.mem_cons.mp hd with rfl | hd
        · exact ⟨hlt,hσ b hb⟩
        · exact hv d hd
      · rw [run,run,relabel_step a b σ v,hτ]
    · obtain ⟨cs,hv,hl,τ,hτ⟩ := ih ((Equiv.swap a b).trans σ) hg' (by
        intro i hi
        rw [Equiv.trans_apply]
        apply hσ
        rw [Equiv.swap_apply_def]
        split_ifs <;> omega)
      refine ⟨(σ b,σ a)::cs,?_,by simp [hl],τ,fun v => ?_⟩
      · intro d hd
        rcases List.mem_cons.mp hd with rfl | hd
        · exact ⟨by change σ b < σ a; omega,hσ a ha⟩
        · exact hv d hd
      · rw [run,run,relabel_step_swap a b σ v hab,hτ]

/-- A network with comparators in either direction that leaves the identity unchanged has
the same action as a standard network of the same size. -/
theorem any_direction_reduction (n : ℕ) (gs : Network) (hg : ValidAny n gs)
    (hid : run gs id = id) :
    ∃ cs : Network, Valid n cs ∧ cs.length = gs.length ∧ ∀ v, run cs v = run gs v := by
  obtain ⟨cs,hv,hl,τ,hτ⟩ := relabel n gs (Equiv.refl ℕ) hg (fun i hi => hi)
  have h1 : run gs id = run cs id ∘ τ := hτ id
  rw [hid,run_id cs (fun c hc => (hv c hc).1)] at h1
  refine ⟨cs,hv,hl,fun v => ?_⟩
  have h2 : run gs v = run cs v ∘ τ := hτ v
  rw [h2]
  funext i
  have h3 : i = τ i := congrFun h1 i
  simp only [Function.comp_apply,← h3]

theorem any_direction_lower_bounds (n d : ℕ) (hd : 1 ≤ d) (gs : Network)
    (hg : ValidAny n gs) (hs : RepairsDisplaced n d gs ∨ RepairsTransposed n d gs) :
    claimedSize n d ≤ gs.length := by
  have hid : run gs id = id := hs.elim (fun h => h id (Or.inl rfl)) (fun h => h id (Or.inl rfl))
  obtain ⟨cs,hv,hl,hr⟩ := any_direction_reduction n gs hg hid
  rw [← hl]
  apply all_lower_bounds n d hd cs hv
  rcases hs with h | h
  · exact Or.inl (fun v hvv => by rw [hr v]; exact h v hvv)
  · exact Or.inr (fun v hvv => by rw [hr v]; exact h v hvv)

/-! The Theorem and the Corollary. -/

/-- The Theorem for standard comparators, for all three classes. -/
theorem main_theorem (n d : ℕ) (hn : 2 ≤ n) (hd : 1 ≤ d) :
    IsLeast {s | ∃ cs : Network, Valid n cs ∧ RepairsDisplaced n d cs ∧ cs.length = s}
      (claimedSize n d) ∧
    IsLeast {s | ∃ cs : Network, Valid n cs ∧ RepairsTransposed n d cs ∧ cs.length = s}
      (claimedSize n d) ∧
    IsLeast {s | ∃ cs : Network, Valid n cs ∧ RepairsUnion n d cs ∧ cs.length = s}
      (claimedSize n d) := by
  obtain ⟨cs,hv,hs,hl⟩ := all_upper_bounds n d hn
  refine ⟨⟨⟨cs,hv,fun v h => hs v (Or.inl h),hl⟩,?_⟩,
    ⟨⟨cs,hv,fun v h => hs v (Or.inr h),hl⟩,?_⟩,⟨⟨cs,hv,hs,hl⟩,?_⟩⟩
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact all_lower_bounds n d hd cs hv (Or.inl hs)
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact all_lower_bounds n d hd cs hv (Or.inr hs)
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact all_lower_bounds n d hd cs hv (Or.inl (fun v h => hs v (Or.inl h)))

/-- The Theorem when comparators in either direction are allowed. -/
theorem main_theorem_any_direction (n d : ℕ) (hn : 2 ≤ n) (hd : 1 ≤ d) :
    IsLeast {s | ∃ gs : Network, ValidAny n gs ∧ RepairsDisplaced n d gs ∧ gs.length = s}
      (claimedSize n d) ∧
    IsLeast {s | ∃ gs : Network, ValidAny n gs ∧ RepairsTransposed n d gs ∧ gs.length = s}
      (claimedSize n d) ∧
    IsLeast {s | ∃ gs : Network, ValidAny n gs ∧ RepairsUnion n d gs ∧ gs.length = s}
      (claimedSize n d) := by
  obtain ⟨cs,hv',hs,hl⟩ := all_upper_bounds n d hn
  have hv := valid_validAny n cs hv'
  refine ⟨⟨⟨cs,hv,fun v h => hs v (Or.inl h),hl⟩,?_⟩,
    ⟨⟨cs,hv,fun v h => hs v (Or.inr h),hl⟩,?_⟩,⟨⟨cs,hv,hs,hl⟩,?_⟩⟩
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact any_direction_lower_bounds n d hd cs hv (Or.inl hs)
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact any_direction_lower_bounds n d hd cs hv (Or.inr hs)
  · rintro s ⟨cs,hv,hs,rfl⟩
    exact any_direction_lower_bounds n d hd cs hv (Or.inl (fun v h => hs v (Or.inl h)))

/-- The Corollary, first sentence: every class that contains `D(n,3)` or `T(n,3)` needs at
least `2n-3` comparators. -/
theorem corollary_class (n : ℕ) (P : State → Prop)
    (hP : (∀ v, Displaced n 3 v → P v) ∨ (∀ v, Transposed n 3 v → P v))
    (gs : Network) (hg : ValidAny n gs) (hs : ∀ v, P v → run gs v = id) :
    2*n-3 ≤ gs.length := by
  have := any_direction_lower_bounds n 3 (by omega) gs hg
    (hP.imp (fun h v hv => hs v (h v hv)) (fun h v hv => hs v (h v hv)))
  simpa [claimedSize] using this

/-- The Corollary, second sentence: the permutations of the wires below `n` that move every
wire by at most `d ≥ 3`. -/
theorem corollary_bounded (n d : ℕ) (hd : 3 ≤ d) (gs : Network) (hg : ValidAny n gs)
    (hs : ∀ p : Equiv.Perm ℕ, (∀ i, n ≤ i → p i = i) →
      (∀ i, p i ≤ i+d ∧ i ≤ p i+d) → run gs p = id) :
    2*n-3 ≤ gs.length := by
  refine corollary_class n (fun v => ∃ p : Equiv.Perm ℕ, (∀ i, n ≤ i → p i = i) ∧
    (∀ i, p i ≤ i+d ∧ i ≤ p i+d) ∧ v = p) (Or.inr ?_) gs hg ?_
  · rintro v (rfl | ⟨x,z,hxz,hzn,hd3,rfl⟩)
    · exact ⟨Equiv.refl ℕ,fun _ _ => rfl,fun i => ⟨by simp,by simp⟩,rfl⟩
    · have he : ∀ i, Equiv.swap x z i = transposition x z i := by
        intro i
        rw [Equiv.swap_apply_def,transposition]
      refine ⟨Equiv.swap x z,fun i hi => ?_,fun i => ?_,funext fun i => (he i).symm⟩
      · rw [he,transposition]; split_ifs <;> omega
      · rw [he,transposition]; split_ifs <;> omega
  · rintro v ⟨p,h1,h2,rfl⟩
    exact hs p h1 h2

end OneDisplaced

#print axioms OneDisplaced.adjacent_exact
#print axioms OneDisplaced.displaced_upper_bound
#print axioms OneDisplaced.displaced_one_exact
#print axioms OneDisplaced.displaced_lower_bound
#print axioms OneDisplaced.threshold_run_iff
#print axioms OneDisplaced.union_upper_bound
#print axioms OneDisplaced.transposed_one_exact
#print axioms OneDisplaced.transposed_lower_bound
#print axioms OneDisplaced.displaced_two_upper_bound
#print axioms OneDisplaced.union_two_upper_bound
#print axioms OneDisplaced.repairsTransposed_implies_displaced
#print axioms OneDisplaced.local_two_obstruction
#print axioms OneDisplaced.displaced_two_exact
#print axioms OneDisplaced.transposed_two_exact
#print axioms OneDisplaced.two_time_window_impossible
#print axioms OneDisplaced.all_upper_bounds
#print axioms OneDisplaced.union_one_exact
#print axioms OneDisplaced.union_two_exact
#print axioms OneDisplaced.moveLeft_bijective
#print axioms OneDisplaced.moveRight_bijective
#print axioms OneDisplaced.run_outside
#print axioms OneDisplaced.small_displacement_exact
#print axioms OneDisplaced.all_d_ge_two_lower_bound
#print axioms OneDisplaced.window_lemma
#print axioms OneDisplaced.displaced_three_lower_bound
#print axioms OneDisplaced.transposed_three_lower_bound
#print axioms OneDisplaced.all_lower_bounds
#print axioms OneDisplaced.any_direction_reduction
#print axioms OneDisplaced.any_direction_lower_bounds
#print axioms OneDisplaced.main_theorem
#print axioms OneDisplaced.main_theorem_any_direction
#print axioms OneDisplaced.corollary_class
#print axioms OneDisplaced.corollary_bounded
