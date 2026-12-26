import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Setoid.Basic
import Mathlib.Tactic

/-!
# Fair Shares and Varied Pairs is simple for every number of almonds

- `simple`: for every `n`, equality is the only congruence relation on the positions of Fair Shares and Varied Pairs with `n` almonds.
- `optionPreserving_injective`: every option-preserving map from this optiongraph to an optiongraph is injective.
- `simple_restrict`: the optiongraph on a set of positions that is closed under taking options is simple.

The definitions follow M. Baltushkin, D. C. Ernst, N. Sieben, *Isomorphism theorems for impartial combinatorial games*,
arXiv:2505.04919v2.
-/

namespace FairShares

open Multiset

/-! ## Optiongraphs -/

section
variable {D E : Type*}

/-- An equivalence relation `θ` is a congruence relation of the optiongraph with the option function `Opt` if `p θ q` implies that the
options of `p` and the options of `q` have the same set of classes. -/
def IsCongruence (Opt : D → Set D) (θ : Setoid D) : Prop :=
  ∀ p q, θ p q → (Quotient.mk θ) '' Opt p = (Quotient.mk θ) '' Opt q

/-- An optiongraph is simple if equality is its only congruence relation. -/
def IsSimple (Opt : D → Set D) : Prop := ∀ θ : Setoid D, IsCongruence Opt θ → θ = ⊥

/-- A map `f` is option preserving if the options of `f p` are the images of the options of `p`. -/
def OptionPreserving (OptD : D → Set D) (OptE : E → Set E) (f : D → E) : Prop := ∀ p, OptE (f p) = f '' OptD p

/-- The optiongraph on a set `S` of positions. -/
def restrict (Opt : D → Set D) (S : Set D) : S → Set S := fun p => {q | q.1 ∈ Opt p.1}

end

/-! ## The game -/

/-- A move on the multiset of heap sizes: a heap with `k * m` almonds is divided into `k ≥ 2` heaps with `m` almonds, or two heaps of
different sizes are united. -/
def Move (s t : Multiset ℕ) : Prop :=
  (∃ (k m : ℕ) (u : Multiset ℕ), 2 ≤ k ∧ s = (k * m) ::ₘ u ∧ t = replicate k m + u) ∨
    ∃ (a b : ℕ) (u : Multiset ℕ), a ≠ b ∧ s = a ::ₘ b ::ₘ u ∧ t = (a + b) ::ₘ u

/-- The options of a position. The positions with `n` almonds are the partitions of `n`. -/
def Opt {n : ℕ} (P : n.Partition) : Set n.Partition := {Q | Move P.parts Q.parts}

/-! ## Congruence relations -/

section
variable {D : Type*} {Opt : D → Set D} {θ : Setoid D}

theorem isCongruence_iff : IsCongruence Opt θ ↔ ∀ p q, θ p q → ∀ r ∈ Opt p, ∃ s ∈ Opt q, θ r s := by
  constructor
  · intro h p q hpq r hr
    have h1 : Quotient.mk θ r ∈ (Quotient.mk θ) '' Opt q := by
      rw [← h p q hpq]
      exact ⟨r, hr, rfl⟩
    obtain ⟨s, hs, hsr⟩ := h1
    exact ⟨s, hs, θ.symm (Quotient.exact hsr)⟩
  · intro h p q hpq
    refine Set.Subset.antisymm ?_ ?_
    · rintro _ ⟨r, hr, rfl⟩
      obtain ⟨s, hs, hrs⟩ := h p q hpq r hr
      exact ⟨s, hs, Quotient.sound (θ.symm hrs)⟩
    · rintro _ ⟨r, hr, rfl⟩
      obtain ⟨s, hs, hrs⟩ := h q p (θ.symm hpq) r hr
      exact ⟨s, hs, Quotient.sound (θ.symm hrs)⟩

/-- Equality is a congruence relation in every optiongraph. -/
theorem isCongruence_bot : IsCongruence Opt ⊥ :=
  isCongruence_iff.2 fun p q (hpq : p = q) r hr => ⟨r, hpq ▸ hr, rfl⟩

/-- The kernel of an option-preserving map is a congruence relation. -/
theorem isCongruence_ker {E : Type*} {OptE : E → Set E} {f : D → E} (hf : OptionPreserving Opt OptE f) :
    IsCongruence Opt (Setoid.ker f) :=
  isCongruence_iff.2 fun p q (hpq : f p = f q) r hr => by
    have h1 : f r ∈ f '' Opt q := by
      rw [← hf q, ← hpq, hf p]
      exact ⟨r, hr, rfl⟩
    obtain ⟨s, hs, hsr⟩ := h1
    exact ⟨s, hs, hsr.symm⟩

theorem IsSimple.injective {E : Type*} {OptE : E → Set E} {f : D → E} (h : IsSimple Opt) (hf : OptionPreserving Opt OptE f) :
    Function.Injective f := fun p q hpq => by
  have h1 : (Setoid.ker f) p q := hpq
  rw [h _ (isCongruence_ker hf)] at h1
  exact h1

theorem IsSimple.restrict (h : IsSimple Opt) {S : Set D} (hS : ∀ p ∈ S, Opt p ⊆ S) : IsSimple (restrict Opt S) := by
  intro θ hθ
  rw [isCongruence_iff] at hθ
  let φ : Setoid D :=
    { r := fun p q => p = q ∨ ∃ (hp : p ∈ S) (hq : q ∈ S), θ ⟨p, hp⟩ ⟨q, hq⟩
      iseqv :=
        { refl := fun _ => Or.inl rfl
          symm := by
            rintro p q (rfl | ⟨hp, hq, h⟩)
            · exact Or.inl rfl
            · exact Or.inr ⟨hq, hp, θ.symm h⟩
          trans := by
            rintro p q r (rfl | ⟨hp, hq, h1⟩) (rfl | ⟨hq', hr, h2⟩)
            · exact Or.inl rfl
            · exact Or.inr ⟨hq', hr, h2⟩
            · exact Or.inr ⟨hp, hq, h1⟩
            · exact Or.inr ⟨hp, hr, θ.trans h1 h2⟩ } }
  have hφ : IsCongruence Opt φ := by
    rw [isCongruence_iff]
    rintro p q (rfl | ⟨hp, hq, hpq⟩) r hr
    · exact ⟨r, hr, Or.inl rfl⟩
    · obtain ⟨s, hs, hrs⟩ := hθ _ _ hpq ⟨r, hS p hp hr⟩ hr
      exact ⟨s.1, hs, Or.inr ⟨hS p hp hr, s.2, hrs⟩⟩
  refine Setoid.ext fun p q => ⟨fun hpq => ?_, fun hpq => ?_⟩
  · have h1 : φ p.1 q.1 := Or.inr ⟨p.2, q.2, hpq⟩
    rw [h φ hφ] at h1
    exact Subtype.ext h1
  · have h1 : p = q := hpq
    rw [h1]

end

/-! ## The heaps with more than one almond -/

/-- The multiset of the sizes greater than 1; the report writes it as the tuple `A(P)`. -/
def large (s : Multiset ℕ) : Multiset ℕ := s.filter (1 < ·)

theorem large_cons_big {a : ℕ} (ha : 1 < a) (s : Multiset ℕ) : large (a ::ₘ s) = a ::ₘ large s := filter_cons_of_pos s ha

theorem large_cons_one (s : Multiset ℕ) : large (1 ::ₘ s) = large s := filter_cons_of_neg s (lt_irrefl 1)

theorem large_replicate_one (k : ℕ) (s : Multiset ℕ) : large (replicate k 1 + s) = large s := by
  induction k with
  | zero => rw [replicate_zero, zero_add]
  | succ k ih => rw [replicate_succ, cons_add, large_cons_one, ih]

theorem large_replicate {k m : ℕ} (hm : 1 < m) (s : Multiset ℕ) : large (replicate k m + s) = replicate k m + large s := by
  induction k with
  | zero => rw [replicate_zero, zero_add, zero_add]
  | succ k ih => rw [replicate_succ, cons_add, cons_add, large_cons_big hm, ih]

/-- The four kinds of moves: a large heap disappears, two large heaps are united, a large heap grows by one, or the number of
large heaps increases. -/
theorem Move.cases {s t : Multiset ℕ} (h : Move s t) (hs : ∀ i ∈ s, 0 < i) :
    (∃ a, large s = a ::ₘ large t) ∨ (∃ a b u, large s = a ::ₘ b ::ₘ u ∧ large t = (a + b) ::ₘ u) ∨
      (∃ a u, large s = a ::ₘ u ∧ large t = (a + 1) ::ₘ u) ∨ (large s).card < (large t).card := by
  rcases h with ⟨k, m, u, hk, rfl, rfl⟩ | ⟨a, b, u, hab, rfl, rfl⟩
  · have hm : 0 < m := Nat.pos_of_mul_pos_left (hs _ (mem_cons_self _ _))
    have hkm : 1 < k * m := by nlinarith
    rw [large_cons_big hkm]
    rcases Nat.lt_or_ge 1 m with h1 | h1
    · rw [large_replicate h1, card_cons, card_add, card_replicate]
      exact Or.inr (Or.inr (Or.inr (by omega)))
    · obtain rfl : m = 1 := by omega
      rw [large_replicate_one]
      exact Or.inl ⟨_, rfl⟩
  · have ha : 0 < a := hs _ (mem_cons_self _ _)
    have hb : 0 < b := hs _ (mem_cons_of_mem (mem_cons_self _ _))
    rw [large_cons_big (show 1 < a + b by omega)]
    rcases Nat.lt_or_ge 1 a with h1 | h1 <;> rcases Nat.lt_or_ge 1 b with h2 | h2
    · rw [large_cons_big h1, large_cons_big h2]
      exact Or.inr (Or.inl ⟨a, b, _, rfl, rfl⟩)
    · obtain rfl : b = 1 := by omega
      rw [large_cons_big h1, large_cons_one]
      exact Or.inr (Or.inr (Or.inl ⟨a, _, rfl, rfl⟩))
    · obtain rfl : a = 1 := by omega
      rw [large_cons_one, large_cons_big h2, add_comm 1 b]
      exact Or.inr (Or.inr (Or.inl ⟨b, _, rfl, rfl⟩))
    · exact absurd (by omega) hab

theorem Move.sum_eq {s t : Multiset ℕ} (h : Move s t) : t.sum = s.sum := by
  rcases h with ⟨k, m, u, -, rfl, rfl⟩ | ⟨a, b, u, -, rfl, rfl⟩
  · rw [sum_add, sum_replicate, sum_cons, smul_eq_mul]
  · rw [sum_cons, sum_cons, sum_cons, add_assoc]

theorem Move.pos {s t : Multiset ℕ} (h : Move s t) (hs : ∀ i ∈ s, 0 < i) : ∀ i ∈ t, 0 < i := by
  rcases h with ⟨k, m, u, -, rfl, rfl⟩ | ⟨a, b, u, -, rfl, rfl⟩
  · intro i hi
    rcases mem_add.1 hi with h | h
    · rw [eq_of_mem_replicate h]
      exact Nat.pos_of_mul_pos_left (hs _ (mem_cons_self _ _))
    · exact hs i (mem_cons_of_mem h)
  · intro i hi
    rcases mem_cons.1 hi with rfl | h
    · exact Nat.add_pos_left (hs _ (mem_cons_self _ _)) _
    · exact hs i (mem_cons_of_mem (mem_cons_of_mem h))

theorem exists_max {s : Multiset ℕ} (hs : s ≠ 0) : ∃ x u, s = x ::ₘ u ∧ ∀ c ∈ u, c ≤ x := by
  obtain ⟨x, hx, hmax⟩ := s.toFinset.exists_max_image id (toFinset_nonempty.2 hs)
  obtain ⟨u, rfl⟩ := exists_cons_of_mem (mem_toFinset.1 hx)
  exact ⟨x, u, rfl, fun c hc => hmax c (mem_toFinset.2 (mem_cons_of_mem hc))⟩

section
variable {n : ℕ}

theorem pos_parts (P : n.Partition) : ∀ i ∈ P.parts, 0 < i := fun _ hi => P.parts_pos hi

theorem exists_opt {P : n.Partition} {t : Multiset ℕ} (h : Move P.parts t) : ∃ R ∈ Opt P, R.parts = t :=
  ⟨⟨t, fun {i} hi => h.pos (pos_parts P) i hi, h.sum_eq.trans P.parts_sum⟩, h, rfl⟩

theorem parts_eq (P : n.Partition) : P.parts = large P.parts + replicate (n - (large P.parts).sum) 1 := by
  have h1 : P.parts.filter (fun i => ¬ 1 < i) = replicate (P.parts.filter fun i => ¬ 1 < i).card 1 :=
    eq_replicate_card.2 fun i hi => by
      obtain ⟨h2, h3⟩ := mem_filter.1 hi
      have := pos_parts P i h2
      omega
  have h2 : large P.parts + P.parts.filter (fun i => ¬ 1 < i) = P.parts := filter_add_not _ _
  have h3 := congrArg Multiset.sum h2
  rw [sum_add, P.parts_sum, h1, sum_replicate, smul_eq_mul, mul_one] at h3
  have h4 : (P.parts.filter fun i => ¬ 1 < i).card = n - (large P.parts).sum := by omega
  rw [h4] at h1
  rw [← h1, h2]

theorem sum_large_le (P : n.Partition) : (large P.parts).sum ≤ n := by
  have h := congrArg Multiset.sum (parts_eq P)
  rw [sum_add, P.parts_sum] at h
  omega

/-- A position is determined by its large heaps. -/
theorem eq_of_large {P Q : n.Partition} (h : large P.parts = large Q.parts) : P = Q := by
  refine Nat.Partition.ext ?_
  rw [parts_eq P, parts_eq Q, h]

/-- A large heap can be divided into heaps of size 1. -/
theorem exists_delete {P : n.Partition} {a : ℕ} {u : Multiset ℕ} (h : large P.parts = a ::ₘ u) :
    ∃ R ∈ Opt P, large R.parts = u := by
  obtain ⟨h1, h2⟩ := mem_filter.1 (show a ∈ large P.parts by rw [h]; exact mem_cons_self a u)
  obtain ⟨v, hv⟩ := exists_cons_of_mem h1
  obtain ⟨R, hR, hRt⟩ := exists_opt (P := P) (Or.inl ⟨a, 1, v, h2, by rw [mul_one, hv], rfl⟩)
  refine ⟨R, hR, ?_⟩
  rw [hv, large_cons_big h2] at h
  rw [hRt, large_replicate_one]
  exact (cons_inj_right a).1 h

/-- Two different large heaps can be united. -/
theorem exists_unite {P : n.Partition} {a b : ℕ} {u : Multiset ℕ} (hab : a ≠ b) (h : large P.parts = a ::ₘ b ::ₘ u) :
    ∃ R ∈ Opt P, large R.parts = (a + b) ::ₘ u := by
  have hP := parts_eq P
  rw [h, cons_add, cons_add] at hP
  have ha : 1 < a := (mem_filter.1 (show a ∈ large P.parts by rw [h]; exact mem_cons_self a _)).2
  have hb : 1 < b := (mem_filter.1 (show b ∈ large P.parts by rw [h]; exact mem_cons_of_mem (mem_cons_self b u))).2
  obtain ⟨R, hR, hRt⟩ := exists_opt (P := P) (Or.inr ⟨a, b, _, hab, hP, rfl⟩)
  refine ⟨R, hR, ?_⟩
  rw [hP, large_cons_big ha, large_cons_big hb] at h
  rw [hRt, large_cons_big (by omega), (cons_inj_right b).1 ((cons_inj_right a).1 h)]

/-- A large heap can be united with a heap of size 1, if there is one. -/
theorem exists_grow {P : n.Partition} {a : ℕ} {u : Multiset ℕ} (h : large P.parts = a ::ₘ u) (hn : (a ::ₘ u).sum < n) :
    ∃ R ∈ Opt P, large R.parts = (a + 1) ::ₘ u := by
  have hP := parts_eq P
  obtain ⟨j, hj⟩ : ∃ j, n - (large P.parts).sum = j + 1 := ⟨n - (large P.parts).sum - 1, by rw [h]; omega⟩
  rw [hj, h, replicate_succ, add_cons, cons_add, cons_swap] at hP
  have ha : 1 < a := (mem_filter.1 (show a ∈ large P.parts by rw [h]; exact mem_cons_self a _)).2
  obtain ⟨R, hR, hRt⟩ := exists_opt (P := P) (Or.inr ⟨a, 1, _, by omega, hP, rfl⟩)
  refine ⟨R, hR, ?_⟩
  rw [hP, large_cons_big ha, large_cons_one] at h
  rw [hRt, large_cons_big (by omega), (cons_inj_right a).1 h]

/-- The number `r(P)` of large heaps. -/
def r (P : n.Partition) : ℕ := (large P.parts).card

/-- A move lowers the number of large heaps by at most one. -/
theorem r_le {P R : n.Partition} (h : R ∈ Opt P) : r P ≤ r R + 1 := by
  unfold r
  rcases Move.cases h (pos_parts P) with ⟨a, h1⟩ | ⟨a, b, u, h1, h2⟩ | ⟨a, u, h1, h2⟩ | h1
  · rw [h1, card_cons]
  · rw [h1, h2, card_cons, card_cons, card_cons]
  · rw [h1, h2, card_cons, card_cons]; omega
  · omega

theorem exists_large {P : n.Partition} (h : 0 < r P) : ∃ a u, large P.parts = a ::ₘ u := by
  obtain ⟨a, ha⟩ := card_pos_iff_exists_mem.1 h
  obtain ⟨u, hu⟩ := exists_cons_of_mem ha
  exact ⟨a, u, hu⟩

/-! ## The proof -/

variable {θ : Setoid n.Partition}

/-- Step 1, one inequality. -/
theorem r_le_of_rel (hθ : ∀ P Q, θ P Q → ∀ R ∈ Opt P, ∃ S ∈ Opt Q, θ R S) :
    ∀ (k : ℕ) (P Q : n.Partition), r P = k → θ P Q → r Q ≤ k := by
  intro k
  induction k with
  | zero =>
    intro P Q hP hPQ
    by_contra hQ
    obtain ⟨a, u, hu⟩ := exists_large (P := Q) (by omega)
    obtain ⟨S, hS, -⟩ := exists_delete hu
    obtain ⟨R, hR, -⟩ := hθ Q P (θ.symm hPQ) S hS
    -- a position with heaps of size 1 only has no options
    have h1 : ∀ i ∈ P.parts, i = 1 := by
      intro i hi
      have h2 := pos_parts P i hi
      by_contra h3
      have h4 : i ∈ large P.parts := mem_filter.2 ⟨hi, by omega⟩
      have := card_pos_iff_exists_mem.2 ⟨i, h4⟩
      unfold r at hP
      omega
    rcases hR with ⟨k, m, v, hk, hv, -⟩ | ⟨a, b, v, hab, hv, -⟩
    · have := Nat.eq_one_of_mul_eq_one_right (h1 (k * m) (by rw [hv]; exact mem_cons_self _ _))
      omega
    · exact hab ((h1 a (by rw [hv]; exact mem_cons_self _ _)).trans
        (h1 b (by rw [hv]; exact mem_cons_of_mem (mem_cons_self _ _))).symm)
  | succ k ih =>
    intro P Q hP hPQ
    obtain ⟨a, u, hu⟩ := exists_large (P := P) (by omega)
    obtain ⟨R, hR, hRu⟩ := exists_delete hu
    obtain ⟨S, hS, hRS⟩ := hθ P Q hPQ R hR
    have h1 : r R = k := by
      unfold r at hP ⊢
      rw [hu, card_cons] at hP
      rw [hRu]
      omega
    have := ih R S h1 hRS
    have := r_le hS
    omega

/-- Step 1: related positions have the same number of large heaps. -/
theorem r_eq (hθ : ∀ P Q, θ P Q → ∀ R ∈ Opt P, ∃ S ∈ Opt Q, θ R S) {P Q : n.Partition} (h : θ P Q) : r P = r Q :=
  le_antisymm (r_le_of_rel hθ _ Q P rfl (θ.symm h)) (r_le_of_rel hθ _ P Q rfl h)

/-- Step 2: two positions with one large heap, of sizes `k < l`, are not related. -/
theorem not_rel_of_lt (hθ : ∀ P Q, θ P Q → ∀ R ∈ Opt P, ∃ S ∈ Opt Q, θ R S) : ∀ (m : ℕ) (P Q : n.Partition) (k l : ℕ),
    l + m = n → k < l → large P.parts = {k} → large Q.parts = {l} → ¬ θ P Q := by
  intro m
  induction m with
  | zero =>
    intro P Q k l hl hkl hP hQ hPQ
    obtain ⟨R, hR, hRk⟩ := exists_grow (u := 0) hP (by rw [sum_cons, sum_zero]; omega)
    obtain ⟨S, hS, hRS⟩ := hθ P Q hPQ R hR
    have h1 := r_eq hθ hRS
    unfold r at h1
    rw [hRk] at h1
    have h2 := sum_large_le S
    rcases Move.cases hS (pos_parts Q) with ⟨a, h3⟩ | ⟨a, b, u, h3, h4⟩ | ⟨a, u, h3, h4⟩ | h3
    · rw [hQ] at h3
      have := congrArg card h3
      simp only [card_singleton, card_cons, card_zero] at this h1
      omega
    · rw [hQ] at h3
      have := congrArg card h3
      simp only [card_singleton, card_cons] at this
      omega
    · rw [hQ] at h3
      have h5 := congrArg Multiset.sum h3
      rw [h4] at h2
      simp only [sum_singleton, sum_cons] at h5 h2
      omega
    · rw [hQ] at h3
      simp only [card_singleton, card_cons, card_zero] at h3 h1
      omega
  | succ m ih =>
    intro P Q k l hl hkl hP hQ hPQ
    obtain ⟨R, hR, hRk⟩ := exists_grow (u := 0) hP (by rw [sum_cons, sum_zero]; omega)
    obtain ⟨S, hS, hRS⟩ := hθ P Q hPQ R hR
    have h1 := r_eq hθ hRS
    unfold r at h1
    rw [hRk] at h1
    rcases Move.cases hS (pos_parts Q) with ⟨a, h3⟩ | ⟨a, b, u, h3, h4⟩ | ⟨a, u, h3, h4⟩ | h3
    · rw [hQ] at h3
      have := congrArg card h3
      simp only [card_singleton, card_cons, card_zero] at this h1
      omega
    · rw [hQ] at h3
      have := congrArg card h3
      simp only [card_singleton, card_cons] at this
      omega
    · rw [hQ] at h3
      obtain ⟨rfl, rfl⟩ : l = a ∧ u = 0 := by
        have h5 := congrArg card h3
        simp only [card_singleton, card_cons] at h5
        obtain rfl : u = 0 := card_eq_zero.1 (by omega)
        exact ⟨singleton_inj.1 h3, rfl⟩
      exact ih R S (k + 1) (l + 1) (by omega) (by omega) hRk h4 hRS
    · rw [hQ] at h3
      simp only [card_singleton, card_cons, card_zero] at h3 h1
      omega

/-- The options with one large heap less: such an option arises by deleting a large heap or by uniting two of them. -/
theorem delete_or_unite {P R : n.Partition} (h : R ∈ Opt P) (hr : r R + 1 = r P) :
    (∃ a, large P.parts = a ::ₘ large R.parts) ∨ (large R.parts).sum = (large P.parts).sum := by
  unfold r at hr
  rcases Move.cases h (pos_parts P) with h1 | ⟨a, b, u, h1, h2⟩ | ⟨a, u, h1, h2⟩ | h1
  · exact Or.inl h1
  · right
    rw [h1, h2, sum_cons, sum_cons, sum_cons, add_assoc]
  · rw [h1, h2, card_cons, card_cons] at hr
    omega
  · omega

/-- Steps 3 and 4: all related positions are equal. -/
theorem eq_of_rel (hθ : ∀ P Q, θ P Q → ∀ R ∈ Opt P, ∃ S ∈ Opt Q, θ R S) : ∀ (k : ℕ) (P Q : n.Partition),
    r P = k → θ P Q → P = Q := by
  intro k
  induction k with
  | zero =>
    intro P Q hP hPQ
    have hQ := (r_eq hθ hPQ).symm.trans hP
    unfold r at hP hQ
    exact eq_of_large ((card_eq_zero.1 hP).trans (card_eq_zero.1 hQ).symm)
  | succ k ih =>
    intro P Q hP hPQ
    have hQ := (r_eq hθ hPQ).symm.trans hP
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · -- one large heap
      obtain ⟨a, ha⟩ := card_eq_one.1 hP
      obtain ⟨b, hb⟩ := card_eq_one.1 hQ
      have h1 := sum_large_le P
      have h2 := sum_large_le Q
      rw [ha, sum_singleton] at h1
      rw [hb, sum_singleton] at h2
      rcases lt_trichotomy a b with h | h | h
      · exact absurd hPQ (not_rel_of_lt hθ (n - b) P Q a b (by omega) h ha hb)
      · exact eq_of_large (by rw [ha, hb, h])
      · exact absurd (θ.symm hPQ) (not_rel_of_lt hθ (n - a) Q P b a (by omega) h hb ha)
    · -- at least two large heaps: options with one large heap less are common options
      have common : ∀ P Q : n.Partition, θ P Q → ∀ R ∈ Opt P, r R = k → R ∈ Opt Q := by
        intro P Q hPQ R hR hRk
        obtain ⟨S, hS, hRS⟩ := hθ P Q hPQ R hR
        rw [ih R S hRk hRS]
        exact hS
      -- deleting a largest heap gives the option with the least sum
      have key : ∀ P Q : n.Partition, θ P Q → r P = k + 1 → r Q = k + 1 → ∀ x u y v, large P.parts = x ::ₘ u →
          large Q.parts = y ::ₘ v → (∀ c ∈ v, c ≤ y) →
          v.sum ≤ u.sum ∧ (u.sum = v.sum → u = v) := by
        intro P Q hPQ hP hQ x u y v hx hy hymax
        obtain ⟨R, hR, hRu⟩ := exists_delete hx
        have hRk : r R = k := by
          unfold r at hP ⊢
          rw [hx, card_cons] at hP
          rw [hRu]
          omega
        have hy1 : 1 < y := (mem_filter.1 (show y ∈ large Q.parts by rw [hy]; exact mem_cons_self y v)).2
        rcases delete_or_unite (common P Q hPQ R hR hRk) (by omega) with ⟨a, h1⟩ | h1
        · rw [hRu, hy] at h1
          have h2 := congrArg Multiset.sum h1
          rw [sum_cons, sum_cons] at h2
          have h3 : a ≤ y := by
            rcases mem_cons.1 (show a ∈ y ::ₘ v by rw [h1]; exact mem_cons_self a u) with h | h
            · exact h.le
            · exact hymax a h
          refine ⟨by omega, fun h4 => ?_⟩
          obtain rfl : a = y := by omega
          exact ((cons_inj_right a).1 h1).symm
        · rw [hRu, hy, sum_cons] at h1
          exact ⟨by omega, fun h4 => by omega⟩
      -- the largest heaps are equal
      have key2 : ∀ P Q : n.Partition, θ P Q → r Q = k + 1 → ∀ x y u, large P.parts = x ::ₘ u → large Q.parts = y ::ₘ u →
          (∀ c ∈ u, c ≤ x) → ¬ x < y := by
        intro P Q hPQ hQ x y u hx hy hxmax hxy
        have hu : 0 < u.card := by
          unfold r at hQ
          rw [hy, card_cons] at hQ
          omega
        obtain ⟨c, hc⟩ := card_pos_iff_exists_mem.1 hu
        obtain ⟨w, rfl⟩ := exists_cons_of_mem hc
        have hcx := hxmax c hc
        obtain ⟨S, hS, hSw⟩ := exists_unite (show y ≠ c by omega) hy
        have hSk : r S = k := by
          unfold r at hQ ⊢
          rw [hy, card_cons, card_cons] at hQ
          rw [hSw, card_cons]
          omega
        have hP : r P = k + 1 := (r_eq hθ hPQ).trans hQ
        have h1 : (large S.parts).sum ≤ (large P.parts).sum := by
          rcases delete_or_unite (common Q P (θ.symm hPQ) S hS hSk) (by omega) with ⟨a, h1⟩ | h1
          · rw [h1, sum_cons]; omega
          · exact h1.le
        rw [hSw, hx, sum_cons, sum_cons, sum_cons] at h1
        omega
      have ne0 : ∀ P : n.Partition, r P = k + 1 → large P.parts ≠ 0 := by
        intro P hP h
        unfold r at hP
        rw [h, card_zero] at hP
        omega
      obtain ⟨x, u, hx, hxmax⟩ := exists_max (ne0 P hP)
      obtain ⟨y, v, hy, hymax⟩ := exists_max (ne0 Q hQ)
      have h1 := key P Q hPQ hP hQ x u y v hx hy hymax
      have h2 := key Q P (θ.symm hPQ) hQ hP y v x u hy hx hxmax
      obtain rfl : u = v := h1.2 (le_antisymm h2.1 h1.1)
      have h3 := key2 P Q hPQ hQ x y u hx hy hxmax
      have h4 := key2 Q P (θ.symm hPQ) hP y x u hy hx hymax
      obtain rfl : x = y := by omega
      exact eq_of_large (hx.trans hy.symm)

end

/-! ## The results -/

/-- Theorem 1 of the report: Fair Shares and Varied Pairs with `n` almonds is simple. -/
theorem simple (n : ℕ) : IsSimple (Opt (n := n)) := by
  intro θ hθ
  refine Setoid.ext fun P Q => ⟨fun h => ?_, fun h => ?_⟩
  · exact eq_of_rel (isCongruence_iff.1 hθ) _ P Q rfl h
  · have h1 : P = Q := h
    rw [h1]

/-- Corollary 1: every option-preserving map from this optiongraph to an optiongraph is injective. -/
theorem optionPreserving_injective {n : ℕ} {E : Type*} {OptE : E → Set E} {f : n.Partition → E}
    (hf : OptionPreserving Opt OptE f) : Function.Injective f := (simple n).injective hf

/-- Corollary 2: the optiongraph on a set of positions that is closed under taking options is simple. -/
theorem simple_restrict {n : ℕ} {S : Set n.Partition} (hS : ∀ P ∈ S, Opt P ⊆ S) : IsSimple (restrict Opt S) :=
  (simple n).restrict hS

end FairShares

#print axioms FairShares.simple
#print axioms FairShares.optionPreserving_injective
#print axioms FairShares.simple_restrict
