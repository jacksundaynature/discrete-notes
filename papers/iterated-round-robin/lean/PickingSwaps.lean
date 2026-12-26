import Mathlib.Data.Fintype.List
import Mathlib.Data.List.Lex
import Mathlib.Data.Real.Basic
import Mathlib.Logic.Relation
import Mathlib.Tactic

/-!
# Two agents: iterated picking sequences converge under adjacent swaps

- `no_cycle`: for two agents, every picking sequence and all additive values, there is no cyclic sequence of profitable adjacent
  swaps. The proof gives an order `Below` on the pairs of bids that increases with each profitable adjacent swap (`step_below`).
- `no_infinite`, `equilibrium_of_stuck`: each sequence of profitable adjacent swaps is finite, and if it cannot be continued, it
  ends at an equilibrium with respect to adjacent swaps.
- `conjecture_3_15`: Conjecture 3.15 of M. Lucet, H. Surugue, N. Benabbou, A. Beynier, N. Maudet and A. Novaro, *On the convergence of
  iterated Round Robin*, arXiv:2610.23040.
-/

namespace PickingSwaps

open Finset

/-! ## The model -/

section
variable {α : Type*} [DecidableEq α]

/-- A bid: a list that contains every item exactly once, from the most to the least preferred item. -/
def Bid (α : Type*) : Type _ := {l : List α // l.Nodup ∧ ∀ g, g ∈ l}

/-- Remove the item `g` from a list. -/
def rem (g : α) (l : List α) : List α := l.filter fun t => t ≠ g

/-- The picking sequence mechanism for the agents `true` and `false`: in each turn the agent named in the sequence receives the first
item of her list, and this item is removed from both lists. If her list is empty, nothing happens. -/
def alloc : List Bool → (Bool → List α) → Bool → Finset α
  | [], _ => fun _ => ∅
  | i :: π, b => match b i with
    | [] => alloc π b
    | g :: _ => fun j => if j = i then insert g (alloc π (fun k => rem g (b k)) j) else alloc π (fun k => rem g (b k)) j

/-- The value of the bundle that agent `i` receives, for the values `v i` of the items. -/
def util (v : Bool → α → ℝ) (π : List Bool) (p : Bool → Bid α) (i : Bool) : ℝ := ∑ g ∈ alloc π (fun j => (p j).1) i, v i g

/-- `l'` arises from `l` by an adjacent swap. -/
def AdjSwap (l l' : List α) : Prop := ∃ (L R : List α) (g g' : α), g ≠ g' ∧ l = L ++ g :: g' :: R ∧ l' = L ++ g' :: g :: R

/-- Agent `i` changes her bid in `p` by an adjacent swap, and the result is `q`. -/
def Move (p : Bool → Bid α) (i : Bool) (q : Bool → Bid α) : Prop := q (!i) = p (!i) ∧ AdjSwap (p i).1 (q i).1

/-- A profitable adjacent swap of one of the agents. -/
def Step (v : Bool → α → ℝ) (π : List Bool) (p q : Bool → Bid α) : Prop := ∃ i, Move p i q ∧ util v π p i < util v π q i

/-- No agent has a profitable adjacent swap. -/
def IsEquilibrium (v : Bool → α → ℝ) (π : List Bool) (p : Bool → Bid α) : Prop := ∀ i q, Move p i q → util v π q i ≤ util v π p i

/-- A step of the iterated mechanism of the paper: an agent with a profitable adjacent swap changes to a best response among her
adjacent swaps. -/
def BestStep (v : Bool → α → ℝ) (π : List Bool) (p q : Bool → Bid α) : Prop :=
  ∃ i, Move p i q ∧ util v π p i < util v π q i ∧ ∀ q', Move p i q' → util v π q' i ≤ util v π q i

/-- The iterated mechanism with the steps `S` converges from `p`: there is no infinite sequence of steps, and each sequence that
cannot be continued ends at an equilibrium. -/
def Converges (v : Bool → α → ℝ) (π : List Bool) (S : (Bool → Bid α) → (Bool → Bid α) → Prop) (p : Bool → Bid α) : Prop :=
  (¬ ∃ f : ℕ → Bool → Bid α, f 0 = p ∧ ∀ t, S (f t) (f (t + 1))) ∧
    ∀ q, Relation.ReflTransGen S p q → (∀ q', ¬ S q q') → IsEquilibrium v π q

end

/-- The round-robin sequence with `m` turns; the agent `true` begins. -/
def roundRobin (m : ℕ) : List Bool := (List.range m).map fun t => t % 2 = 0

/-- Conjecture 3.15 of arXiv:2610.23040: two agents, `m ≥ 5` items, values that are nonnegative and different for different items, and
the true rankings as the first bids. -/
def Conjecture315 : Prop := ∀ m, 5 ≤ m → ∀ v : Bool → Fin m → ℝ, (∀ i g, 0 ≤ v i g) → (∀ i, Function.Injective (v i)) →
  ∀ p : Bool → Bid (Fin m), (∀ i, (p i).1.Pairwise fun g g' => v i g' < v i g) → Converges v (roundRobin m) (BestStep v (roundRobin m)) p

/-! ## Lists -/

section
variable {α : Type*} [DecidableEq α]

theorem rem_cons_self (g : α) (l : List α) : rem g (g :: l) = rem g l := by simp [rem]

theorem rem_cons_ne {g x : α} (h : x ≠ g) (l : List α) : rem g (x :: l) = x :: rem g l := by simp [rem, h]

theorem rem_append (g : α) (l l' : List α) : rem g (l ++ l') = rem g l ++ rem g l' := List.filter_append ..

theorem mem_rem {g x : α} {l : List α} : x ∈ rem g l ↔ x ∈ l ∧ x ≠ g := by simp [rem]

theorem rem_of_notMem {g : α} {l : List α} (h : g ∉ l) : rem g l = l :=
  List.filter_eq_self.2 fun t ht => by simpa using fun h' : t = g => h (h' ▸ ht)

theorem rem_comm (g x : α) (l : List α) : rem g (rem x l) = rem x (rem g l) := by
  unfold rem
  rw [List.filter_filter, List.filter_filter]
  exact List.filter_congr fun t _ => Bool.and_comm _ _

theorem nodup_rem {l : List α} (g : α) (h : l.Nodup) : (rem g l).Nodup := h.filter _

/-- Remove the items of `Y` from a list. -/
def out (Y : Finset α) (l : List α) : List α := l.filter fun t => t ∉ Y

theorem out_empty (l : List α) : out ∅ l = l := by simp [out]

theorem out_rem {Y : Finset α} {g : α} (hg : g ∈ Y) (l : List α) : out (Y.erase g) (rem g l) = out Y l := by
  unfold out rem
  rw [List.filter_filter]
  refine List.filter_congr fun t _ => ?_
  by_cases h : t = g
  · subst h; simp [hg]
  · simp [h]

/-- The value that the agent with the turns `true` and the bid `a` receives, if the other bid is `b`. -/
def val (v : α → ℝ) : List Bool → List α → List α → ℝ
  | [], _, _ => 0
  | true :: s, [], b => val v s [] b
  | true :: s, g :: a, b => v g + val v s (rem g a) (rem g b)
  | false :: s, a, [] => val v s a []
  | false :: s, a, g :: b => val v s (rem g a) (rem g b)

theorem alloc_nil {i : Bool} {b : Bool → List α} (π : List Bool) (h : b i = []) : alloc (i :: π) b = alloc π b := by
  simp only [alloc, h]

theorem alloc_cons {i : Bool} {b : Bool → List α} {g : α} {a : List α} (π : List Bool) (h : b i = g :: a) (j : Bool) :
    alloc (i :: π) b j = if j = i then insert g (alloc π (fun k => rem g (b k)) j) else alloc π (fun k => rem g (b k)) j := by
  simp only [alloc, h]

theorem alloc_sub : ∀ (π : List Bool) (b : Bool → List α) (j : Bool), ∀ g ∈ alloc π b j, g ∈ b j
  | [], _, _, g, hg => by simp [alloc] at hg
  | i :: π, b, j, g, hg => by
    rcases hb : b i with _ | ⟨x, a⟩
    · rw [alloc_nil π hb] at hg
      exact alloc_sub π b j g hg
    · rw [alloc_cons π hb] at hg
      split_ifs at hg with hj
      · rcases mem_insert.1 hg with rfl | h
        · rw [hj, hb]; exact List.mem_cons_self
        · exact (mem_rem.1 (alloc_sub π _ j g h)).1
      · exact (mem_rem.1 (alloc_sub π _ j g hg)).1

theorem sum_alloc (v : α → ℝ) (i : Bool) : ∀ (π : List Bool) (b : Bool → List α),
    ∑ g ∈ alloc π b i, v g = val v (π.map fun j => j == i) (b i) (b (!i))
  | [], _ => by simp [alloc, val]
  | j :: π, b => by
    by_cases hj : j = i
    · subst hj
      rw [List.map_cons, beq_self_eq_true]
      rcases hb : b j with _ | ⟨x, a⟩
      · rw [alloc_nil π hb, sum_alloc v j π b, hb]
        rfl
      · have hx : x ∉ alloc π (fun k => rem x (b k)) j := fun h => (mem_rem.1 (alloc_sub π _ j x h)).2 rfl
        rw [alloc_cons π hb, if_pos rfl, sum_insert hx, sum_alloc v j π, hb, rem_cons_self]
        rfl
    · obtain rfl : j = !i := by cases i <;> cases j <;> simp_all
      have h1 : ((!i) == i) = false := by cases i <;> rfl
      have h2 : i ≠ !i := by cases i <;> simp
      rw [List.map_cons, h1]
      rcases hb : b (!i) with _ | ⟨x, a⟩
      · rw [alloc_nil π hb, sum_alloc v i π b, hb]
        cases b i <;> rfl
      · rw [alloc_cons π hb, if_neg h2, sum_alloc v i π, hb, rem_cons_self]
        cases b i <;> rfl

theorem util_eq (v : Bool → α → ℝ) (π : List Bool) (p : Bool → Bid α) (i : Bool) :
    util v π p i = val (v i) (π.map fun j => j == i) (p i).1 (p (!i)).1 := sum_alloc (v i) i π _

/-! ## Lemma 2 -/

variable {v : α → ℝ} {x z : α}

/-- After the mover has taken `x` or `z`. -/
theorem late (hxz : x ≠ z) : ∀ (s : List Bool) (r β β' : List α), x ∉ r → z ∉ r → x ∉ β → z ∉ β → x ∉ β' →
    β.toFinset.card < s.length →
    v x + val v s (z :: r) (β ++ β') = v z + val v s (x :: r) (β ++ x :: rem z β') ∨
      (s[β.toFinset.card]? = some false ∧
        (v z + val v s (x :: r) (β ++ x :: rem z β')) - (v x + val v s (z :: r) (β ++ β')) =
          (v z + val v (s.drop β.toFinset.card) (out β.toFinset (x :: r)) (out β.toFinset (β ++ x :: rem z β'))) -
            (v x + val v (s.drop β.toFinset.card) (out β.toFinset (z :: r)) (out β.toFinset (β ++ β'))))
  | [], _, _, _, _, _, _, _, _, hs => absurd hs (Nat.not_lt_zero _)
  | true :: s, r, β, β', h1, h2, h3, h4, h5, _ => by
    left
    simp only [val]
    rw [rem_append, rem_of_notMem h4, rem_append, rem_cons_self, rem_of_notMem h3, rem_of_notMem h1, rem_of_notMem h2,
      rem_of_notMem (g := x) (l := rem z β') fun h => h5 (mem_rem.1 h).1]
    ring
  | false :: s, r, [], β', _, _, _, _, _, _ => by
    right
    refine ⟨rfl, ?_⟩
    simp only [List.toFinset_nil, card_empty, List.drop_zero, out_empty]
  | false :: s, r, g :: β, β', h1, h2, h3, h4, h5, hs => by
    have gx : x ≠ g := fun h => h3 (h ▸ List.mem_cons_self)
    have gz : z ≠ g := fun h => h4 (h ▸ List.mem_cons_self)
    have hX : (rem g β).toFinset = (g :: β).toFinset.erase g := by
      ext t
      simp only [List.mem_toFinset, mem_rem, mem_erase, List.mem_cons]
      tauto
    have hg : g ∈ (g :: β).toFinset := by simp
    have hc : (g :: β).toFinset.card = (rem g β).toFinset.card + 1 := by rw [hX, card_erase_add_one hg]
    have ih := late hxz s (rem g r) (rem g β) (rem g β') (fun h => h1 (mem_rem.1 h).1) (fun h => h2 (mem_rem.1 h).1)
      (fun h => h3 (List.mem_cons_of_mem _ (mem_rem.1 h).1)) (fun h => h4 (List.mem_cons_of_mem _ (mem_rem.1 h).1))
      (fun h => h5 (mem_rem.1 h).1) (by rw [hc, List.length_cons] at hs; omega)
    have e1 : rem g (g :: β ++ β') = rem g β ++ rem g β' := by rw [List.cons_append, rem_cons_self, rem_append]
    have e2 : rem g (g :: β ++ x :: rem z β') = rem g β ++ x :: rem z (rem g β') := by
      rw [List.cons_append, rem_cons_self, rem_append, rem_cons_ne gx, rem_comm]
    have v1 : val v (false :: s) (z :: r) (g :: β ++ β') = val v s (z :: rem g r) (rem g β ++ rem g β') := by
      rw [List.cons_append, val, rem_cons_ne gz, rem_append]
    have v2 : val v (false :: s) (x :: r) (g :: β ++ x :: rem z β') = val v s (x :: rem g r) (rem g β ++ x :: rem z (rem g β')) := by
      rw [List.cons_append, val, rem_cons_ne gx, rem_append, rem_cons_ne gx, rem_comm]
    rw [v1, v2, hc, List.drop_succ_cons, List.getElem?_cons_succ, ← out_rem hg (x :: r), ← out_rem hg (z :: r), ← out_rem hg (g :: β ++ β'),
      ← out_rem hg (g :: β ++ x :: rem z β'), e1, e2, rem_cons_ne gx, rem_cons_ne gz, ← hX]
    exact ih

/-- Lemma 2 of the report; here `X = (l ++ β).toFinset`. -/
theorem swap_val (hxz : x ≠ z) : ∀ (s : List Bool) (l r β β' : List α), x ∉ l → z ∉ l → x ∉ r → z ∉ r → x ∉ β → z ∉ β → x ∉ β' →
    (l ++ β).toFinset.card + 1 < s.length →
    val v s (l ++ x :: z :: r) (β ++ x :: β') = val v s (l ++ z :: x :: r) (β ++ x :: β') ∨
      (s[(l ++ β).toFinset.card + 1]? = some false ∧
        val v s (l ++ z :: x :: r) (β ++ x :: β') - val v s (l ++ x :: z :: r) (β ++ x :: β') =
          (v z + val v (s.drop ((l ++ β).toFinset.card + 1)) (out (insert z (l ++ β).toFinset) (l ++ z :: x :: r))
            (out (insert z (l ++ β).toFinset) (β ++ x :: β'))) -
          (v x + val v (s.drop ((l ++ β).toFinset.card + 1)) (out (insert x (l ++ β).toFinset) (l ++ x :: z :: r))
            (out (insert x (l ++ β).toFinset) (β ++ x :: β'))))
  | [], _, _, _, _, _, _, _, _, _, _, _, hs => absurd hs (Nat.not_lt_zero _)
  | true :: s, [], r, β, β', _, _, h1, h2, h3, h4, h5, hs => by
    have zx := hxz.symm
    have hx : x ∉ β.toFinset := fun h => h3 (List.mem_toFinset.1 h)
    have hz : z ∉ β.toFinset := fun h => h4 (List.mem_toFinset.1 h)
    have e1 : rem x (x :: z :: r) = z :: r := by rw [rem_cons_self, rem_cons_ne zx, rem_of_notMem h1]
    have e2 : rem z (z :: x :: r) = x :: r := by rw [rem_cons_self, rem_cons_ne hxz, rem_of_notMem h2]
    have e3 : rem x (β ++ x :: β') = β ++ β' := by rw [rem_append, rem_cons_self, rem_of_notMem h3, rem_of_notMem h5]
    have e4 : rem z (β ++ x :: β') = β ++ x :: rem z β' := by rw [rem_append, rem_cons_ne hxz, rem_of_notMem h4]
    have v1 : val v (true :: s) (x :: z :: r) (β ++ x :: β') = v x + val v s (z :: r) (β ++ β') := by
      rw [val, e3, ← rem_cons_self x, e1]
    have v2 : val v (true :: s) (z :: x :: r) (β ++ x :: β') = v z + val v s (x :: r) (β ++ x :: rem z β') := by
      rw [val, e4, ← rem_cons_self z, e2]
    have o1 : ∀ m, out (insert x β.toFinset) m = out β.toFinset (rem x m) := fun m => by
      rw [← out_rem (mem_insert_self x β.toFinset), erase_insert hx]
    have o2 : ∀ m, out (insert z β.toFinset) m = out β.toFinset (rem z m) := fun m => by
      rw [← out_rem (mem_insert_self z β.toFinset), erase_insert hz]
    simp only [List.nil_append] at hs ⊢
    rw [v1, v2, List.drop_succ_cons, List.getElem?_cons_succ, o1, o1, o2, o2, e1, e2, e3, e4]
    exact late hxz s r β β' h1 h2 h3 h4 h5 (by rw [List.length_cons] at hs; omega)
  | true :: s, g :: l, r, β, β', h1, h2, h3, h4, h5, h6, h7, hs => by
    have gx : x ≠ g := fun h => h1 (h ▸ List.mem_cons_self)
    have gz : z ≠ g := fun h => h2 (h ▸ List.mem_cons_self)
    have hX : (rem g l ++ rem g β).toFinset = (g :: l ++ β).toFinset.erase g := by
      ext t
      simp only [List.mem_toFinset, List.mem_append, mem_rem, mem_erase, List.mem_cons]
      tauto
    have hg : g ∈ (g :: l ++ β).toFinset := by simp
    have hc : (g :: l ++ β).toFinset.card = (rem g l ++ rem g β).toFinset.card + 1 := by rw [hX, card_erase_add_one hg]
    have ih := swap_val hxz s (rem g l) (rem g r) (rem g β) (rem g β') (fun h => h1 (List.mem_cons_of_mem _ (mem_rem.1 h).1))
      (fun h => h2 (List.mem_cons_of_mem _ (mem_rem.1 h).1)) (fun h => h3 (mem_rem.1 h).1) (fun h => h4 (mem_rem.1 h).1)
      (fun h => h5 (mem_rem.1 h).1) (fun h => h6 (mem_rem.1 h).1) (fun h => h7 (mem_rem.1 h).1)
      (by rw [hc, List.length_cons] at hs; omega)
    have e1 : rem g (g :: l ++ x :: z :: r) = rem g l ++ x :: z :: rem g r := by
      rw [List.cons_append, rem_cons_self, rem_append, rem_cons_ne gx, rem_cons_ne gz]
    have e2 : rem g (g :: l ++ z :: x :: r) = rem g l ++ z :: x :: rem g r := by
      rw [List.cons_append, rem_cons_self, rem_append, rem_cons_ne gz, rem_cons_ne gx]
    have e3 : rem g (β ++ x :: β') = rem g β ++ x :: rem g β' := by rw [rem_append, rem_cons_ne gx]
    have v1 : val v (true :: s) (g :: l ++ x :: z :: r) (β ++ x :: β') =
        v g + val v s (rem g l ++ x :: z :: rem g r) (rem g β ++ x :: rem g β') := by
      rw [← e1, ← e3, List.cons_append, rem_cons_self, val]
    have v2 : val v (true :: s) (g :: l ++ z :: x :: r) (β ++ x :: β') =
        v g + val v s (rem g l ++ z :: x :: rem g r) (rem g β ++ x :: rem g β') := by
      rw [← e2, ← e3, List.cons_append, rem_cons_self, val]
    have o : ∀ u, u ≠ g → ∀ m, out (insert u (g :: l ++ β).toFinset) m = out (insert u (rem g l ++ rem g β).toFinset) (rem g m) :=
      fun u hu m => by rw [← out_rem (mem_insert_of_mem hg), erase_insert_of_ne hu, hX]
    rw [v1, v2, hc, List.drop_succ_cons, List.getElem?_cons_succ, o x gx, o x gx, o z gz, o z gz, e1, e2, e3, add_sub_add_left_eq_sub]
    exact ih.imp_left fun h => by rw [h]
  | false :: s, l, r, [], β', h1, h2, h3, h4, _, _, _, _ => by
    left
    have e1 : rem x (l ++ x :: z :: r) = rem x (l ++ z :: x :: r) := by
      rw [rem_append, rem_append, rem_cons_self, rem_cons_ne hxz.symm, rem_cons_ne hxz.symm, rem_cons_self]
    rw [List.nil_append, val, val, e1]
  | false :: s, l, r, g :: β, β', h1, h2, h3, h4, h5, h6, h7, hs => by
    have gx : x ≠ g := fun h => h5 (h ▸ List.mem_cons_self)
    have gz : z ≠ g := fun h => h6 (h ▸ List.mem_cons_self)
    have hX : (rem g l ++ rem g β).toFinset = (l ++ g :: β).toFinset.erase g := by
      ext t
      simp only [List.mem_toFinset, List.mem_append, mem_rem, mem_erase, List.mem_cons]
      tauto
    have hg : g ∈ (l ++ g :: β).toFinset := by simp
    have hc : (l ++ g :: β).toFinset.card = (rem g l ++ rem g β).toFinset.card + 1 := by rw [hX, card_erase_add_one hg]
    have ih := swap_val hxz s (rem g l) (rem g r) (rem g β) (rem g β') (fun h => h1 (mem_rem.1 h).1)
      (fun h => h2 (mem_rem.1 h).1) (fun h => h3 (mem_rem.1 h).1) (fun h => h4 (mem_rem.1 h).1)
      (fun h => h5 (List.mem_cons_of_mem _ (mem_rem.1 h).1)) (fun h => h6 (List.mem_cons_of_mem _ (mem_rem.1 h).1))
      (fun h => h7 (mem_rem.1 h).1) (by rw [hc, List.length_cons] at hs; omega)
    have e1 : rem g (l ++ x :: z :: r) = rem g l ++ x :: z :: rem g r := by
      rw [rem_append, rem_cons_ne gx, rem_cons_ne gz]
    have e2 : rem g (l ++ z :: x :: r) = rem g l ++ z :: x :: rem g r := by
      rw [rem_append, rem_cons_ne gz, rem_cons_ne gx]
    have e3 : rem g (g :: β ++ x :: β') = rem g β ++ x :: rem g β' := by
      rw [List.cons_append, rem_cons_self, rem_append, rem_cons_ne gx]
    have v1 : val v (false :: s) (l ++ x :: z :: r) (g :: β ++ x :: β') =
        val v s (rem g l ++ x :: z :: rem g r) (rem g β ++ x :: rem g β') := by
      rw [← e1, ← e3, List.cons_append, rem_cons_self, val]
    have v2 : val v (false :: s) (l ++ z :: x :: r) (g :: β ++ x :: β') =
        val v s (rem g l ++ z :: x :: rem g r) (rem g β ++ x :: rem g β') := by
      rw [← e2, ← e3, List.cons_append, rem_cons_self, val]
    have o : ∀ u, u ≠ g → ∀ m, out (insert u (l ++ g :: β).toFinset) m = out (insert u (rem g l ++ rem g β).toFinset) (rem g m) :=
      fun u hu m => by rw [← out_rem (mem_insert_of_mem hg), erase_insert_of_ne hu, hX]
    rw [v1, v2, hc, List.drop_succ_cons, List.getElem?_cons_succ, o x gx, o x gx, o z gz, o z gz, e1, e2, e3]
    exact ih

/-! ## The families of sets -/

/-- The sets with `N` elements that are the union of a first part of `a` and a first part of `b`, from the first part of `a` to the
first part of `b`. The recursion removes the first item of `b`. -/
def fam : ℕ → List α → List α → List (Finset α)
  | 0, _, _ => [∅]
  | _ + 1, _, [] => []
  | N + 1, a, y :: b =>
    (if y ∈ a.take (N + 1) then [] else [(a.take (N + 1)).toFinset]) ++ (fam N (rem y a) b).map (insert y)

theorem take_rem {a : List α} {y : α} {N : ℕ} (ha : a.Nodup) (hy : y ∈ a.take (N + 1)) :
    (a.take (N + 1)).toFinset = insert y ((rem y a).take N).toFinset := by
  obtain ⟨c, e, hce⟩ := List.append_of_mem hy
  have h1 : a = c ++ y :: (e ++ a.drop (N + 1)) := by
    conv_lhs => rw [← List.take_append_drop (N + 1) a, hce]
    simp
  have h2 : rem y a = (c ++ e) ++ a.drop (N + 1) := by
    have h3 : (c ++ y :: (e ++ a.drop (N + 1))).Nodup := h1 ▸ ha
    have h4 : y ∉ c := fun h => (List.nodup_append.1 h3).2.2 y h y List.mem_cons_self rfl
    have h5 : y ∉ e ++ a.drop (N + 1) := (List.nodup_cons.1 (List.nodup_append.1 h3).2.1).1
    conv_lhs => rw [h1]
    rw [rem_append, rem_cons_self, rem_of_notMem h4, rem_of_notMem h5, List.append_assoc]
  have h3 := congrArg List.length hce
  rw [List.length_take, List.length_append, List.length_cons] at h3
  have h4 : (rem y a).take N = c ++ e := by
    rw [h2]
    rcases Nat.lt_or_ge a.length (N + 1) with h | h
    · rw [List.drop_eq_nil_of_le h.le, List.append_nil]
      exact List.take_of_length_le (by rw [List.length_append]; omega)
    · exact List.take_left' (by rw [List.length_append]; omega)
  rw [h4, hce]
  ext t
  simp only [List.mem_toFinset, List.mem_append, List.mem_cons, mem_insert]
  tauto

/-- The first set of the family is the first part of `a`. -/
theorem fam_head : ∀ (N : ℕ) (a b : List α), a.Nodup → N ≤ b.length → ∃ Q, fam N a b = (a.take N).toFinset :: Q
  | 0, a, b, _, _ => ⟨[], by simp [fam]⟩
  | N + 1, a, [], _, h => by simp at h
  | N + 1, a, y :: b, ha, h => by
    unfold fam
    by_cases hy : y ∈ a.take (N + 1)
    · obtain ⟨Q, hQ⟩ := fam_head N (rem y a) b (nodup_rem y ha) (by simpa using h)
      exact ⟨Q.map (insert y), by rw [if_pos hy, hQ, List.nil_append, List.map_cons, take_rem ha hy]⟩
    · exact ⟨_, by rw [if_neg hy]; rfl⟩

omit [DecidableEq α] in
theorem mem_take_swap {l r : List α} {y : α} (h1 : y ≠ x) (h2 : y ≠ z) (N : ℕ) :
    y ∈ (l ++ x :: z :: r).take N ↔ y ∈ (l ++ z :: x :: r).take N := by
  rw [List.take_append, List.take_append]
  rcases N - l.length with _ | _ | k <;> simp [h1, h2]

theorem take_swap {l r : List α} {N : ℕ} (h : l.length + 2 ≤ N) :
    ((l ++ x :: z :: r).take N).toFinset = ((l ++ z :: x :: r).take N).toFinset := by
  rw [List.take_append, List.take_append]
  obtain ⟨k, hk⟩ : ∃ k, N - l.length = k + 2 := ⟨N - l.length - 2, by omega⟩
  rw [hk]
  ext t
  simp only [List.take_succ_cons, List.mem_toFinset, List.mem_append, List.mem_cons]
  tauto

omit [DecidableEq α] in
theorem mem_take {l r : List α} {N : ℕ} (h : l.length < N) : x ∈ (l ++ x :: r).take N := by
  rw [List.take_append]
  obtain ⟨k, hk⟩ : ∃ k, N - l.length = k + 1 := ⟨N - l.length - 1, by omega⟩
  rw [hk, List.take_succ_cons]
  simp

omit [DecidableEq α] in
theorem mem_take_left {l r : List α} {y : α} {N : ℕ} (hy : y ∈ l) (h : l.length ≤ N) : y ∈ (l ++ r).take N := by
  rw [List.take_append, List.take_of_length_le h]
  exact List.mem_append_left _ hy

theorem level_cons {l β : List α} {y : α} (hy : y ∉ β) :
    (l ++ y :: β).toFinset = insert y (rem y l ++ β).toFinset ∧ (l ++ y :: β).toFinset.card = (rem y l ++ β).toFinset.card + 1 := by
  have h1 : (l ++ y :: β).toFinset = insert y (rem y l ++ β).toFinset := by
    ext t
    simp only [List.mem_toFinset, List.mem_append, List.mem_cons, mem_insert, mem_rem]
    tauto
  refine ⟨h1, ?_⟩
  rw [h1, card_insert_of_notMem]
  simp [mem_rem, hy]

theorem length_le_level {l β : List α} (hl : l.Nodup) : l.length ≤ (l ++ β).toFinset.card := by
  rw [← List.toFinset_card_of_nodup hl]
  exact card_le_card fun t ht => List.mem_toFinset.2 (List.mem_append_left _ (List.mem_toFinset.1 ht))

theorem length_lt_level {l β : List α} {y : α} (hl : l.Nodup) (hy : y ∉ l) : l.length < (l ++ y :: β).toFinset.card := by
  rw [← List.toFinset_card_of_nodup hl]
  refine card_lt_card ⟨fun t ht => List.mem_toFinset.2 (List.mem_append_left _ (List.mem_toFinset.1 ht)), fun h => ?_⟩
  exact hy (List.mem_toFinset.1 (h (by simp)))

omit [DecidableEq α] in
theorem nodup_left {l r : List α} (h : (l ++ r).Nodup) : l.Nodup := (List.nodup_append.1 h).1

theorem rem_swap {l r : List α} {y : α} (h1 : x ≠ y) (h2 : z ≠ y) : rem y (l ++ x :: z :: r) = rem y l ++ x :: z :: rem y r := by
  rw [rem_append, rem_cons_ne h1, rem_cons_ne h2]

/-- Lemma 3 (a) for a swap in the first list. -/
theorem fam_swap_left (hxz : x ≠ z) {β' : List α} : ∀ (β l r : List α) (N : ℕ), (l ++ x :: z :: r).Nodup → β.Nodup → x ∉ β → z ∉ β →
    (l ++ β).toFinset.card + 2 ≤ N →
    fam N (l ++ x :: z :: r) (β ++ x :: β') = fam N (l ++ z :: x :: r) (β ++ x :: β') ∧
      ∀ Y ∈ fam N (l ++ x :: z :: r) (β ++ x :: β'), x ∈ Y
  | _, _, _, 0, _, _, _, _, hN => absurd hN (by omega)
  | [], l, r, N + 1, ha, _, _, _, hN => by
    have hl := length_le_level (β := []) (nodup_left ha)
    have m1 : x ∈ (l ++ x :: z :: r).take (N + 1) := mem_take (by omega)
    have m2 : x ∈ (l ++ z :: x :: r).take (N + 1) := by
      rw [← List.mem_toFinset, ← take_swap (by omega), List.mem_toFinset]
      exact m1
    have e1 : rem x (l ++ x :: z :: r) = rem x (l ++ z :: x :: r) := by
      rw [rem_append, rem_append, rem_cons_self, rem_cons_ne hxz.symm, rem_cons_ne hxz.symm, rem_cons_self]
    rw [List.nil_append, fam, fam, if_pos m1, if_pos m2, e1]
    refine ⟨rfl, fun Y hY => ?_⟩
    obtain ⟨Y', -, rfl⟩ := List.mem_map.1 (by simpa using hY)
    exact mem_insert_self _ _
  | y :: β, l, r, N + 1, ha, hβ, hx, hz, hN => by
    have yx : x ≠ y := fun h => hx (h ▸ List.mem_cons_self)
    have yz : z ≠ y := fun h => hz (h ▸ List.mem_cons_self)
    obtain ⟨hyβ, hβ'⟩ := List.nodup_cons.1 hβ
    have hl := length_le_level (β := y :: β) (nodup_left ha)
    obtain ⟨-, hc⟩ := level_cons (l := l) hyβ
    have hr := nodup_rem y ha
    rw [rem_swap yx yz] at hr
    obtain ⟨i1, i2⟩ := fam_swap_left hxz (β' := β') β (rem y l) (rem y r) N hr hβ' (fun h => hx (List.mem_cons_of_mem _ h))
      (fun h => hz (List.mem_cons_of_mem _ h)) (by omega)
    have hm := mem_take_swap (l := l) (r := r) yx.symm yz.symm (N + 1)
    rw [List.cons_append, fam, fam, rem_swap yx yz, rem_swap yz yx, ← i1]
    have htail : ∀ Y ∈ (fam N (rem y l ++ x :: z :: rem y r) (β ++ x :: β')).map (insert y), x ∈ Y := by
      intro Y hY
      obtain ⟨Y', h, rfl⟩ := List.mem_map.1 hY
      exact mem_insert_of_mem (i2 Y' h)
    by_cases h : y ∈ (l ++ x :: z :: r).take (N + 1)
    · rw [if_pos h, if_pos (hm.1 h)]
      exact ⟨rfl, htail⟩
    · rw [if_neg h, if_neg fun h' => h (hm.2 h'), take_swap (by omega)]
      refine ⟨rfl, fun Y hY => ?_⟩
      rcases List.mem_append.1 hY with h' | h'
      · rw [List.mem_singleton.1 h', ← take_swap (by omega)]
        exact List.mem_toFinset.2 (mem_take (by omega))
      · exact htail Y h'

/-- Lemma 3 (b): the families on the level of the swap. -/
theorem fam_level (hxz : x ≠ z) {β' : List α} : ∀ (β l r : List α) (N : ℕ), (l ++ x :: z :: r).Nodup → β.Nodup → x ∉ β → z ∉ β →
    (l ++ β).toFinset.card + 1 = N → N ≤ (β ++ x :: β').length →
    ∃ P Q, fam N (l ++ x :: z :: r) (β ++ x :: β') = P ++ insert x (l ++ β).toFinset :: Q ∧
      fam N (l ++ z :: x :: r) (β ++ x :: β') = P ++ insert z (l ++ β).toFinset :: insert x (l ++ β).toFinset :: Q ∧
      (∀ Y ∈ P, x ∈ Y) ∧ ∀ Y ∈ Q, x ∈ Y
  | _, _, _, 0, _, _, _, _, hN, _ => absurd hN (by omega)
  | [], l, r, N + 1, ha, _, _, _, hN, hlen => by
    have hl : l.Nodup := nodup_left ha
    have hx : x ∉ l := fun h => (List.nodup_append.1 ha).2.2 x h x List.mem_cons_self rfl
    have hxr : x ∉ r := fun h => (List.nodup_cons.1 (List.nodup_append.1 ha).2.1).1 (List.mem_cons_of_mem _ h)
    obtain rfl : N = l.length := by
      rw [List.append_nil, List.toFinset_card_of_nodup hl] at hN
      omega
    have m1 : x ∈ (l ++ x :: z :: r).take (l.length + 1) := mem_take (by omega)
    have t2 : (l ++ z :: x :: r).take (l.length + 1) = l ++ [z] := by rw [List.take_append]; simp
    have m2 : x ∉ (l ++ z :: x :: r).take (l.length + 1) := by
      rw [t2]
      simp [hx, hxz]
    have e1 : rem x (l ++ x :: z :: r) = l ++ z :: r := by
      rw [rem_append, rem_cons_self, rem_cons_ne hxz.symm, rem_of_notMem hx, rem_of_notMem hxr]
    have e2 : rem x (l ++ z :: x :: r) = l ++ z :: r := by
      rw [rem_append, rem_cons_ne hxz.symm, rem_cons_self, rem_of_notMem hx, rem_of_notMem hxr]
    obtain ⟨Q, hQ⟩ := fam_head l.length (l ++ z :: r) β' (e1 ▸ nodup_rem x ha) (by simpa using hlen)
    rw [List.take_left' rfl] at hQ
    refine ⟨[], Q.map (insert x), ?_, ?_, by simp, fun Y hY => ?_⟩
    · rw [List.nil_append, fam, if_pos m1, e1, hQ, List.append_nil]
      rfl
    · rw [List.nil_append, fam, if_neg m2, e2, hQ, t2, List.append_nil]
      have : (l ++ [z]).toFinset = insert z l.toFinset := by
        ext t
        simp only [List.mem_toFinset, List.mem_append, List.mem_singleton, mem_insert]
        tauto
      rw [this]
      rfl
    · obtain ⟨Y', -, rfl⟩ := List.mem_map.1 hY
      exact mem_insert_self _ _
  | y :: β, l, r, N + 1, ha, hβ, hx, hz, hN, hlen => by
    have yx : x ≠ y := fun h => hx (h ▸ List.mem_cons_self)
    have yz : z ≠ y := fun h => hz (h ▸ List.mem_cons_self)
    obtain ⟨hyβ, hβ'⟩ := List.nodup_cons.1 hβ
    have hl := length_le_level (β := y :: β) (nodup_left ha)
    obtain ⟨hX, hc⟩ := level_cons (l := l) hyβ
    have hr := nodup_rem y ha
    rw [rem_swap yx yz] at hr
    obtain ⟨P, Q, i1, i2, i3, i4⟩ := fam_level hxz (β' := β') β (rem y l) (rem y r) N hr hβ' (fun h => hx (List.mem_cons_of_mem _ h))
      (fun h => hz (List.mem_cons_of_mem _ h)) (by omega) (by simpa using hlen)
    have hm := mem_take_swap (l := l) (r := r) yx.symm yz.symm (N + 1)
    have hP : ∀ Y ∈ P.map (insert y), x ∈ Y := by
      intro Y hY
      obtain ⟨Y', h, rfl⟩ := List.mem_map.1 hY
      exact mem_insert_of_mem (i3 Y' h)
    have hQ : ∀ Y ∈ Q.map (insert y), x ∈ Y := by
      intro Y hY
      obtain ⟨Y', h, rfl⟩ := List.mem_map.1 hY
      exact mem_insert_of_mem (i4 Y' h)
    rw [List.cons_append, fam, fam, rem_swap yx yz, rem_swap yz yx, i1, i2, List.map_append, List.map_append, List.map_cons, List.map_cons,
      List.map_cons, insert_comm y x, insert_comm y z, ← hX]
    by_cases h : y ∈ (l ++ x :: z :: r).take (N + 1)
    · rw [if_pos h, if_pos (hm.1 h)]
      exact ⟨P.map (insert y), Q.map (insert y), rfl, rfl, hP, hQ⟩
    · have hyl : y ∉ l := fun h' => h (mem_take_left h' (by omega))
      have hlt := length_lt_level (β := β) (nodup_left ha) hyl
      rw [if_neg h, if_neg fun h' => h (hm.2 h'), ← take_swap (x := x) (z := z) (by omega)]
      refine ⟨((l ++ x :: z :: r).take (N + 1)).toFinset :: P.map (insert y), Q.map (insert y), rfl, rfl, fun Y hY => ?_, hQ⟩
      rcases List.mem_cons.1 hY with rfl | h'
      · exact List.mem_toFinset.2 (mem_take (by omega))
      · exact hP Y h'

/-- Lemma 3 (a) for a swap in the second list. -/
theorem fam_swap_right (hxz : x ≠ z) {β' : List α} : ∀ (β l r : List α) (N : ℕ), (l ++ x :: r).Nodup → z ∉ l → β.Nodup → x ∉ β → z ∉ β →
    (l ++ β).toFinset.card + 2 ≤ N →
    fam N (l ++ x :: r) (β ++ x :: z :: β') = fam N (l ++ x :: r) (β ++ z :: x :: β') ∧
      ∀ Y ∈ fam N (l ++ x :: r) (β ++ x :: z :: β'), x ∈ Y
  | _, _, _, 0, _, _, _, _, _, hN => absurd hN (by omega)
  | _, _, _, 1, _, _, _, _, _, hN => absurd hN (by omega)
  | [], l, r, N + 2, ha, hzl, _, _, _, hN => by
    have hl := length_le_level (β := []) (nodup_left ha)
    have hx : x ∉ l := fun h => (List.nodup_append.1 ha).2.2 x h x List.mem_cons_self rfl
    have hxr : x ∉ r := (List.nodup_cons.1 (List.nodup_append.1 ha).2.1).1
    have m1 : x ∈ (l ++ x :: r).take (N + 1 + 1) := mem_take (by omega)
    have m2 : x ∈ (l ++ x :: rem z r).take (N + 1) := mem_take (by omega)
    have e1 : rem x (l ++ x :: r) = l ++ r := by rw [rem_append, rem_cons_self, rem_of_notMem hx, rem_of_notMem hxr]
    have e2 : rem z (l ++ x :: r) = l ++ x :: rem z r := by rw [rem_append, rem_cons_ne hxz, rem_of_notMem hzl]
    have e3 : rem z (l ++ r) = l ++ rem z r := by rw [rem_append, rem_of_notMem hzl]
    have e4 : rem x (l ++ x :: rem z r) = l ++ rem z r := by
      rw [rem_append, rem_cons_self, rem_of_notMem hx, rem_of_notMem fun h => hxr (mem_rem.1 h).1]
    have t := take_rem ha m1
    rw [e1] at t
    have hz : z ∈ (l ++ x :: r).take (N + 1 + 1) ↔ z ∈ (l ++ r).take (N + 1) := by
      rw [← List.mem_toFinset, t, mem_insert, List.mem_toFinset]
      exact or_iff_right hxz.symm
    have c : ∀ F : List (Finset α), (F.map (insert z)).map (insert x) = (F.map (insert x)).map (insert z) := by
      intro F
      rw [List.map_map, List.map_map]
      exact List.map_congr_left fun Y _ => insert_comm x z Y
    have f1 : fam (N + 2) (l ++ x :: r) (x :: z :: β') = (fam (N + 1) (l ++ r) (z :: β')).map (insert x) := by
      rw [fam, if_pos m1, e1, List.nil_append]
    have f2 : fam (N + 1) (l ++ x :: rem z r) (x :: β') = (fam N (l ++ rem z r) β').map (insert x) := by
      rw [fam, if_pos m2, e4, List.nil_append]
    refine ⟨?_, fun Y hY => ?_⟩
    · rw [List.nil_append, List.nil_append, f1]
      conv_rhs => rw [fam, e2, f2]
      rw [fam, e3, List.map_append, c]
      by_cases h : z ∈ (l ++ r).take (N + 1)
      · rw [if_pos h, if_pos (hz.2 h), List.map_nil]
      · rw [if_neg h, if_neg fun h' => h (hz.1 h'), t, List.map_singleton]
    · rw [List.nil_append, f1] at hY
      obtain ⟨Y', -, rfl⟩ := List.mem_map.1 hY
      exact mem_insert_self _ _
  | y :: β, l, r, N + 2, ha, hzl, hβ, hx, hz, hN => by
    have yx : x ≠ y := fun h => hx (h ▸ List.mem_cons_self)
    obtain ⟨hyβ, hβ'⟩ := List.nodup_cons.1 hβ
    have hl := length_le_level (β := y :: β) (nodup_left ha)
    obtain ⟨-, hc⟩ := level_cons (l := l) hyβ
    have e : rem y (l ++ x :: r) = rem y l ++ x :: rem y r := by rw [rem_append, rem_cons_ne yx]
    obtain ⟨i1, i2⟩ := fam_swap_right hxz (β' := β') β (rem y l) (rem y r) (N + 1) (e ▸ nodup_rem y ha) (fun h => hzl (mem_rem.1 h).1) hβ'
      (fun h => hx (List.mem_cons_of_mem _ h)) (fun h => hz (List.mem_cons_of_mem _ h)) (by omega)
    rw [List.cons_append, List.cons_append, fam, fam, e, ← i1]
    refine ⟨rfl, fun Y hY => ?_⟩
    rcases List.mem_append.1 hY with h' | h'
    · split_ifs at h'
      · exact absurd h' List.not_mem_nil
      · rw [List.mem_singleton.1 h']
        exact List.mem_toFinset.2 (mem_take (by omega))
    · obtain ⟨Y', h, rfl⟩ := List.mem_map.1 h'
      exact mem_insert_of_mem (i2 Y' h)

/-! ## The words -/

/-- The number `ψ(Y)`: the value of `Y` and of the bundle for the turns `t`, after `Y` has been removed. -/
def psi (v : α → ℝ) (t : List Bool) (a b : List α) (Y : Finset α) : ℝ := ∑ g ∈ Y, v g + val v t (out Y a) (out Y b)

/-- The agent who does not have turn `N + 1`. -/
def owner (π : List Bool) (N : ℕ) : Bool := !π.getD N false

/-- The word `W_N` of the report, read from the end to the beginning. -/
def word (v : Bool → α → ℝ) (π : List Bool) (p : Bool → List α) (N : ℕ) : List ℝ :=
  (fam N (p (owner π N)) (p (!owner π N))).map
    (psi (v (owner π N)) ((π.drop N).map fun j => j == owner π N) (p (owner π N)) (p (!owner π N)))

/-- The order that increases with each profitable adjacent swap: the words are compared lexicographically, first the words with the
largest `N`. -/
def Below (v : Bool → α → ℝ) (π : List Bool) (p q : Bool → List α) : Prop :=
  ∃ N < π.length, (∀ N' < π.length, N < N' → word v π p N' = word v π q N') ∧ word v π p N < word v π q N

theorem below_irrefl (v : Bool → α → ℝ) (π : List Bool) (p : Bool → List α) : ¬ Below v π p p := fun ⟨_, _, _, h⟩ => lt_irrefl _ h

theorem Below.trans {v : Bool → α → ℝ} {π : List Bool} {p q r : Bool → List α} (h1 : Below v π p q) (h2 : Below v π q r) :
    Below v π p r := by
  obtain ⟨N, a1, a2, a3⟩ := h1
  obtain ⟨M, b1, b2, b3⟩ := h2
  rcases lt_trichotomy N M with h | h | h
  · exact ⟨M, b1, fun N' h1 h2 => (a2 N' h1 (h.trans h2)).trans (b2 N' h1 h2), by rw [a2 M b1 h]; exact b3⟩
  · subst h
    exact ⟨N, a1, fun N' h1 h2 => (a2 N' h1 h2).trans (b2 N' h1 h2), a3.trans b3⟩
  · exact ⟨N, a1, fun N' h1 h2 => (a2 N' h1 h2).trans (b2 N' h1 (h.trans h2)), by rw [← b2 N a1 h]; exact a3⟩

theorem out_swap {Y : Finset α} (hx : x ∈ Y) (l r : List α) : out Y (l ++ x :: z :: r) = out Y (l ++ z :: x :: r) := by
  simp [out, List.filter_append, List.filter_cons, hx]

/-- Lemma 2 and Lemma 3 for the words: `p` has `x` directly above `z` in the bid of agent `i`, and `q` has `z` directly above `x`. -/
theorem word_swap (hxz : x ≠ z) {v : Bool → α → ℝ} {π : List Bool} {p q : Bool → List α} {i : Bool} {l r β β' : List α}
    (hp : p i = l ++ x :: z :: r) (hq : q i = l ++ z :: x :: r) (hp' : p (!i) = β ++ x :: β') (hq' : q (!i) = β ++ x :: β')
    (hn : (p i).Nodup) (hn' : (p (!i)).Nodup) (hz : z ∉ β) (hlen : (p (!i)).length = π.length)
    (hc : (l ++ β).toFinset.card + 2 ≤ π.length)
    (hne : val (v i) (π.map fun j => j == i) (p i) (p (!i)) ≠ val (v i) (π.map fun j => j == i) (q i) (q (!i))) :
    (∀ N < π.length, (l ++ β).toFinset.card + 1 < N → word v π p N = word v π q N) ∧
    ∃ P Q c d, word v π p ((l ++ β).toFinset.card + 1) = P ++ c :: Q ∧ word v π q ((l ++ β).toFinset.card + 1) = P ++ d :: c :: Q ∧
      val (v i) (π.map fun j => j == i) (q i) (q (!i)) - val (v i) (π.map fun j => j == i) (p i) (p (!i)) = d - c := by
  rw [hp] at hn
  rw [hp'] at hn' hlen
  obtain ⟨l1, l2, l3⟩ := List.nodup_append.1 hn
  obtain ⟨b1, b2, b3⟩ := List.nodup_append.1 hn'
  have xl : x ∉ l := fun h => l3 x h x List.mem_cons_self rfl
  have zl : z ∉ l := fun h => l3 z h z (List.mem_cons_of_mem _ List.mem_cons_self) rfl
  have xr : x ∉ r := fun h => (List.nodup_cons.1 l2).1 (List.mem_cons_of_mem _ h)
  have zr : z ∉ r := (List.nodup_cons.1 (List.nodup_cons.1 l2).2).1
  have xb : x ∉ β := fun h => b3 x h x List.mem_cons_self rfl
  have xb' : x ∉ β' := (List.nodup_cons.1 b2).1
  have hcomm : (β ++ l).toFinset = (l ++ β).toFinset := by rw [List.toFinset_append, List.toFinset_append, union_comm]
  constructor
  · intro N hN1 hN2
    unfold word
    by_cases ho : owner π N = i
    · obtain ⟨f1, f2⟩ := fam_swap_left hxz (β' := β') β l r N hn b1 xb hz (by omega)
      rw [ho, hp, hq, hp', hq', ← f1]
      refine List.map_congr_left fun Y hY => ?_
      unfold psi
      rw [out_swap (f2 Y hY)]
    · obtain ho : owner π N = !i := by cases i <;> cases h : owner π N <;> simp_all
      obtain ⟨f1, f2⟩ := fam_swap_right hxz (β' := r) l β β' N hn' hz l1 xl zl (by rw [hcomm]; omega)
      rw [ho, Bool.not_not, hp, hq, hp', hq', ← f1]
      refine List.map_congr_left fun Y hY => ?_
      unfold psi
      rw [out_swap (f2 Y hY)]
  · rw [hp, hq, hp', hq'] at hne ⊢
    rcases swap_val (v := v i) hxz (π.map fun j => j == i) l r β β' xl zl xr zr xb hz xb' (by rw [List.length_map]; omega) with h | ⟨h1, h2⟩
    · exact absurd h hne
    have ho : owner π ((l ++ β).toFinset.card + 1) = i := by
      rw [List.getElem?_map] at h1
      obtain ⟨j, j1, j2⟩ := Option.map_eq_some_iff.1 h1
      unfold owner
      rw [List.getD_eq_getElem?_getD, j1, Option.getD_some]
      cases i <;> cases j <;> simp_all
    obtain ⟨P, Q, f1, f2, f3, f4⟩ := fam_level hxz (β' := β') β l r _ hn b1 xb hz rfl (by omega)
    have xX : x ∉ (l ++ β).toFinset := by simp [xl, xb]
    have zX : z ∉ (l ++ β).toFinset := by simp [zl, hz]
    unfold word
    rw [ho, hp, hq, hp', hq', f1, f2]
    obtain ⟨t, ht⟩ : ∃ t, t = (π.drop ((l ++ β).toFinset.card + 1)).map fun j => j == i := ⟨_, rfl⟩
    rw [← ht]
    have hpsi : ∀ Y : Finset α, x ∈ Y → psi (v i) t (l ++ z :: x :: r) (β ++ x :: β') Y = psi (v i) t (l ++ x :: z :: r) (β ++ x :: β') Y := by
      intro Y hY
      unfold psi
      rw [out_swap hY]
    refine ⟨P.map (psi (v i) t (l ++ x :: z :: r) (β ++ x :: β')), Q.map (psi (v i) t (l ++ x :: z :: r) (β ++ x :: β')),
      psi (v i) t (l ++ x :: z :: r) (β ++ x :: β') (insert x (l ++ β).toFinset),
      psi (v i) t (l ++ z :: x :: r) (β ++ x :: β') (insert z (l ++ β).toFinset), ?_, ?_, ?_⟩
    · rw [List.map_append, List.map_cons]
    · rw [List.map_append, List.map_cons, List.map_cons, hpsi _ (mem_insert_self _ _), List.map_congr_left fun Y hY => hpsi Y (f3 Y hY),
        List.map_congr_left fun Y hY => hpsi Y (f4 Y hY)]
    · rw [h2, ← List.map_drop, ← ht]
      unfold psi
      rw [sum_insert xX, sum_insert zX]
      ring

theorem lt_insert {P Q : List ℝ} {c d : ℝ} (h : c < d) : P ++ c :: Q < P ++ d :: c :: Q :=
  List.append_left_lt (List.cons_lt_cons_iff.2 (Or.inl h))

theorem lt_delete {P Q : List ℝ} {c d : ℝ} (h : d < c) : P ++ d :: c :: Q < P ++ c :: Q :=
  List.append_left_lt (List.cons_lt_cons_iff.2 (Or.inl h))

end

/-! ## Theorem 1 -/

section
variable {α : Type*} [DecidableEq α] [Fintype α] {v : Bool → α → ℝ} {π : List Bool}

theorem Bid.length (b : Bid α) : b.1.length = Fintype.card α := by
  rw [← List.toFinset_card_of_nodup b.2.1, ← card_univ]
  congr 1
  exact eq_univ_iff_forall.2 fun g => List.mem_toFinset.2 (b.2.2 g)

/-- Each profitable adjacent swap increases the pair of bids in the order `Below`. -/
theorem step_below (hπ : π.length = Fintype.card α) {p q : Bool → Bid α} (h : Step v π p q) :
    Below v π (fun j => (p j).1) fun j => (q j).1 := by
  obtain ⟨i, ⟨h1, L, R, g, g', hg, hL, hL'⟩, h2⟩ := h
  rw [util_eq, util_eq] at h2
  have hcard : ∀ (x z : α) (β : List α), x ≠ z → x ∉ L ++ β → z ∉ L ++ β → (L ++ β).toFinset.card + 2 ≤ π.length := by
    intro x z β hxz hx hz
    have e : (insert x (insert z (L ++ β).toFinset)).card = (L ++ β).toFinset.card + 2 := by
      rw [card_insert_of_notMem, card_insert_of_notMem fun h => hz (List.mem_toFinset.1 h)]
      rw [mem_insert]
      exact not_or.2 ⟨hxz, fun h => hx (List.mem_toFinset.1 h)⟩
    rw [hπ, ← e]
    exact card_le_univ _
  have hnL := (p i).2.1
  rw [hL] at hnL
  obtain ⟨n1, n2, n3⟩ := List.nodup_append.1 hnL
  have gL : g ∉ L := fun h => n3 g h g List.mem_cons_self rfl
  have gL' : g' ∉ L := fun h => n3 g' h g' (List.mem_cons_of_mem _ List.mem_cons_self) rfl
  -- the bid of the other agent, split at the item that is higher in it
  obtain ⟨β, β', x, z, hb, hz, hx, hor⟩ : ∃ β β' x z, (p (!i)).1 = β ++ x :: β' ∧ z ∉ β ∧ x ∉ β ∧ ((x = g ∧ z = g') ∨ (x = g' ∧ z = g)) := by
    have hn := (p (!i)).2.1
    obtain ⟨β, β', hb⟩ := List.append_of_mem ((p (!i)).2.2 g)
    rw [hb] at hn
    have hgβ : g ∉ β := fun h => (List.nodup_append.1 hn).2.2 g h g List.mem_cons_self rfl
    by_cases h : g' ∈ β
    · obtain ⟨γ, γ', rfl⟩ := List.append_of_mem h
      refine ⟨γ, γ' ++ g :: β', g', g, by rw [hb]; simp, fun h' => hgβ (by simp [h']), fun h' => ?_, Or.inr ⟨rfl, rfl⟩⟩
      exact (List.nodup_append.1 (List.nodup_append.1 hn).1).2.2 g' h' g' List.mem_cons_self rfl
    · exact ⟨β, β', g, g', hb, h, hgβ, Or.inl ⟨rfl, rfl⟩⟩
  have hb' : (q (!i)).1 = β ++ x :: β' := by rw [h1, hb]
  rcases hor with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have hc := hcard x z β hg (by simp [gL, hx]) (by simp [gL', hz])
    obtain ⟨w1, P, Q, c, d, w2, w3, w4⟩ := word_swap (v := v) (π := π) (p := fun j => (p j).1) (q := fun j => (q j).1) (i := i) hg hL hL' hb hb'
      (p i).2.1 (p (!i)).2.1 hz ((p (!i)).length.trans hπ.symm) hc h2.ne
    refine ⟨_, by omega, fun N' h h' => w1 N' h h', ?_⟩
    rw [w2, w3]
    exact lt_insert (by linarith)
  · have hc := hcard x z β hg.symm (by simp [gL', hx]) (by simp [gL, hz])
    obtain ⟨w1, P, Q, c, d, w2, w3, w4⟩ := word_swap (v := v) (π := π) (p := fun j => (q j).1) (q := fun j => (p j).1) (i := i) hg.symm hL' hL hb' hb
      (q i).2.1 (q (!i)).2.1 hz ((q (!i)).length.trans hπ.symm) hc h2.ne'
    refine ⟨_, by omega, fun N' h h' => (w1 N' h h').symm, ?_⟩
    rw [w2, w3]
    exact lt_delete (by linarith)

theorem below_of_transGen (hπ : π.length = Fintype.card α) {p q : Bool → Bid α} (h : Relation.TransGen (Step v π) p q) :
    Below v π (fun j => (p j).1) fun j => (q j).1 := by
  induction h with
  | single h => exact step_below hπ h
  | tail _ h ih => exact ih.trans (step_below hπ h)

/-- Theorem 1 of the report: there is no cyclic sequence of profitable adjacent swaps. -/
theorem no_cycle (hπ : π.length = Fintype.card α) (p : Bool → Bid α) : ¬ Relation.TransGen (Step v π) p p := fun h =>
  below_irrefl _ _ _ (below_of_transGen hπ h)

instance : Finite (Bid α) :=
  Finite.of_injective (fun b : Bid α => (⟨b.1, b.2.1⟩ : {l : List α // l.Nodup})) fun _ _ h =>
    Subtype.ext (congrArg (fun s : {l : List α // l.Nodup} => s.1) h)

/-- Theorem 1, second part: each sequence of profitable adjacent swaps is finite. -/
theorem no_infinite (hπ : π.length = Fintype.card α) : ¬ ∃ f : ℕ → Bool → Bid α, ∀ t, Step v π (f t) (f (t + 1)) := by
  rintro ⟨f, hf⟩
  have key : ∀ s k, Relation.TransGen (Step v π) (f s) (f (s + k + 1)) := by
    intro s k
    induction k with
    | zero => exact Relation.TransGen.single (hf s)
    | succ k ih => exact ih.tail (hf _)
  obtain ⟨s, t, hst, he⟩ := Finite.exists_ne_map_eq_of_infinite f
  rcases lt_or_gt_of_ne hst with h | h
  · have := key s (t - s - 1)
    rw [show s + (t - s - 1) + 1 = t by omega, ← he] at this
    exact no_cycle hπ _ this
  · have := key t (s - t - 1)
    rw [show t + (s - t - 1) + 1 = s by omega, he] at this
    exact no_cycle hπ _ this

omit [Fintype α] in
/-- Theorem 1, second part: a pair of bids without a further step is an equilibrium with respect to adjacent swaps. -/
theorem equilibrium_of_stuck {p : Bool → Bid α} (h : ∀ q, ¬ Step v π p q) : IsEquilibrium v π p := fun i q hq =>
  not_lt.1 fun h' => h q ⟨i, hq, h'⟩

/-- Theorem 1 in terms of `Converges`: the process with arbitrary profitable adjacent swaps converges from every pair of bids. -/
theorem converges_step (hπ : π.length = Fintype.card α) (p : Bool → Bid α) : Converges v π (Step v π) p :=
  ⟨fun ⟨f, _, hf⟩ => no_infinite hπ ⟨f, hf⟩, fun _ _ h => equilibrium_of_stuck h⟩

/-- The process with best responses among the adjacent swaps converges from every pair of bids. -/
theorem converges_bestStep (hπ : π.length = Fintype.card α) (p : Bool → Bid α) : Converges v π (BestStep v π) p := by
  refine ⟨fun ⟨f, _, hf⟩ => no_infinite (v := v) hπ ⟨f, fun t => ?_⟩, fun q _ h i r hr => ?_⟩
  · obtain ⟨i, h1, h2, -⟩ := hf t
    exact ⟨i, h1, h2⟩
  · by_contra hlt
    obtain ⟨s, hs, hmax⟩ := Set.exists_max_image {s | Move q i s} (fun s => util v π s i) (Set.toFinite _) ⟨r, hr⟩
    exact h s ⟨i, hs, (not_le.1 hlt).trans_le (hmax r hr), fun q' hq' => hmax q' hq'⟩

end

/-- Conjecture 3.15 of arXiv:2610.23040. -/
theorem conjecture_3_15 : Conjecture315 := fun m _ _ _ _ p _ => converges_bestStep (by simp [roundRobin]) p

end PickingSwaps

#print axioms PickingSwaps.step_below
#print axioms PickingSwaps.no_cycle
#print axioms PickingSwaps.no_infinite
#print axioms PickingSwaps.equilibrium_of_stuck
#print axioms PickingSwaps.converges_step
#print axioms PickingSwaps.conjecture_3_15
