-- Transparent rectangle visibility graphs: every graph with at most 14 edges, and complements of cycle powers — Theorem 2 (Conjecture 12).
import Mathlib

def overlaps (l r : ℕ → ℝ) (u v : ℕ) : Prop :=
  ∃ t, l u < t ∧ t < r u ∧ l v < t ∧ t < r v

def transparent (n : ℕ) (adj : ℕ → ℕ → Prop) : Prop :=
  ∃ l r b t : ℕ → ℝ, (∀ i < n, l i < r i ∧ b i < t i) ∧
    ∀ u < n, ∀ v < n, u ≠ v →
      ¬ (overlaps l r u v ∧ overlaps b t u v) ∧
      (adj u v ↔ overlaps l r u v ∨ overlaps b t u v)

private theorem ovSym {l r : ℕ → ℝ} {i j : ℕ} (h : overlaps l r i j) :
    overlaps l r j i := by
  obtain ⟨x,h1,h2,h3,h4⟩ := h
  exact ⟨x,h3,h4,h1,h2⟩

private theorem ovClique {l r : ℕ → ℝ} {i j k : ℕ} (hj : overlaps l r i j)
    (hk : overlaps l r i k) (hj' : r i ≤ r j) (hk' : r i ≤ r k) : overlaps l r j k := by
  obtain ⟨x,_,hx,hx',_⟩ := hj
  obtain ⟨y,_,hy,hy',_⟩ := hk
  exact ⟨max x y, hx'.trans_le (le_max_left _ _), (max_lt hx hy).trans_le hj',
    hy'.trans_le (le_max_right _ _), (max_lt hx hy).trans_le hk'⟩

open Finset in
private theorem triInsert (s : Finset ℕ) (i : ℕ) (hi : i ∉ s)
    (A : ℕ → ℕ → ℕ) (sym : ∀ x y, A x y = A y x) (diag : ∀ x, A x x = 0) :
    (∑ x ∈ insert i s, ∑ y ∈ insert i s, ∑ z ∈ insert i s, A x y * A x z * A y z) =
    (∑ x ∈ s, ∑ y ∈ s, ∑ z ∈ s, A x y * A x z * A y z) +
      3 * (∑ y ∈ s, ∑ z ∈ s, A i y * A i z * A y z) := by
  simp only [sum_insert hi, diag, zero_mul, mul_zero, sum_const_zero, zero_add, sum_add_distrib]
  have h1 : (∑ x ∈ s, ∑ y ∈ s, A x y * A x i * A y i) =
      ∑ x ∈ s, ∑ y ∈ s, A i x * A i y * A x y := by
    apply sum_congr rfl
    intro x _
    apply sum_congr rfl
    intro y _
    rw [sym x i, sym y i]
    ring
  have h2 : (∑ x ∈ s, ∑ z ∈ s, A x i * A x z * A i z) =
      ∑ x ∈ s, ∑ z ∈ s, A i x * A i z * A x z := by
    apply sum_congr rfl
    intro x _
    apply sum_congr rfl
    intro z _
    rw [sym x i]
    ring
  rw [h1, h2]
  ring

open Finset in
open scoped Classical in
private theorem projectionBound (l r : ℕ → ℝ) (A : ℕ → ℕ → ℕ)
    (hA : ∀ x y, A x y = if x ≠ y ∧ overlaps l r x y then 1 else 0)
    (s : Finset ℕ) (hs : s.Nonempty) :
    3 * (∑ x ∈ s, ∑ y ∈ s, A x y) + 6 ≤ 6*s.card +
      (∑ x ∈ s, ∑ y ∈ s, ∑ z ∈ s, A x y * A x z * A y z) := by
  have sym (x y) : A x y = A y x := by
    rw [hA,hA]
    have hov : overlaps l r x y ↔ overlaps l r y x := ⟨ovSym,ovSym⟩
    simp only [hov, ne_comm]
  have diag (x) : A x x = 0 := by simp [hA]
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    obtain ⟨i,hi,hmin⟩ := s.exists_min_image r hs
    let t := s.erase i
    have hnot : i ∉ t := notMem_erase _ _
    have he : insert i t = s := insert_erase hi
    by_cases ht : t.Nonempty
    · have hind := ih t (erase_ssubset hi) ht
      have hd : (∑ y ∈ t, A i y) * 2 ≤ 2 + ∑ y ∈ t, ∑ z ∈ t, A i y * A i z * A y z := by
        let U := t.filter fun y => i ≠ y ∧ overlaps l r i y
        have hc : (∑ y ∈ t, A i y) = U.card := by simp [hA,U, Finset.sum_boole]
        rw [hc]
        by_cases hu : U.Nonempty
        · obtain ⟨z,hz⟩ := hu
          have hmem (x) (hx : x ∈ U) : x ∈ s :=
            mem_of_mem_erase (mem_filter.mp hx).1
          have hone (x) (hx : x ∈ U) : A i x = 1 := by
            rw [hA, if_pos (mem_filter.mp hx).2]
          have hl : (U.erase z).card ≤ ∑ y ∈ t.erase z, ∑ w ∈ t, A i y * A i w * A y w := by
            calc
              _ = ∑ _y ∈ U.erase z, (1:ℕ) := by simp
              _ ≤ ∑ y ∈ U.erase z, ∑ w ∈ t, A i y * A i w * A y w := by
                apply sum_le_sum
                intro y hy
                obtain ⟨hne,hy'⟩ := mem_erase.mp hy
                have hyz := ovClique (mem_filter.mp hy').2.2 (mem_filter.mp hz).2.2
                  (hmin y (hmem y hy')) (hmin z (hmem z hz))
                apply le_trans _ (single_le_sum (f := fun w => A i y * A i w * A y w)
                  (fun _ _ => Nat.zero_le _) (mem_filter.mp hz).1)
                rw [hone y hy', hone z hz, hA y z, if_pos ⟨hne,hyz⟩]
              _ ≤ _ := sum_le_sum_of_subset_of_nonneg
                (erase_subset_erase _ (filter_subset _ _)) (fun _ _ _ => Nat.zero_le _)
          have hr : (U.erase z).card ≤ ∑ w ∈ t, A i z * A i w * A z w := by
            calc
              _ = ∑ _w ∈ U.erase z, (1:ℕ) := by simp
              _ ≤ ∑ w ∈ U.erase z, A i z * A i w * A z w := by
                apply sum_le_sum
                intro w hw
                obtain ⟨hne,hw'⟩ := mem_erase.mp hw
                have hzw := ovClique (mem_filter.mp hz).2.2 (mem_filter.mp hw').2.2
                  (hmin z (hmem z hz)) (hmin w (hmem w hw'))
                rw [hone z hz, hone w hw', hA z w, if_pos ⟨hne.symm,hzw⟩]
              _ ≤ _ := sum_le_sum_of_subset_of_nonneg
                ((erase_subset _ _).trans (filter_subset _ _)) (fun _ _ _ => Nat.zero_le _)
          rw [← add_sum_erase t (fun y => ∑ w ∈ t, A i y * A i w * A y w) (mem_filter.mp hz).1]
          rw [card_erase_of_mem hz] at hl hr
          omega
        · simp [Finset.not_nonempty_iff_eq_empty.mp hu]
      rw [← he, triInsert t i hnot A sym diag, card_insert_of_notMem hnot,
        sum_insert hnot]
      simp only [sum_insert hnot, diag, zero_add, sum_add_distrib, show (∑ x ∈ t, A x i) =
        ∑ x ∈ t, A i x from sum_congr rfl fun x _ => sym x i]
      omega
    · have ht' := Finset.not_nonempty_iff_eq_empty.mp ht
      rw [← he, ht']
      simp [diag]

open Finset in
private theorem degreeLower (a n i : ℕ) (hl : 2*a+5 ≤ n) (hi : i < n) :
    n - 2*a - 1 ≤ ∑ j ∈ range n, if a < min (max i j - min i j)
      (n - (max i j - min i j)) then (1:ℕ) else 0 := by
  let f := fun d : ℕ => if i+d < n then i+d else i+d-n
  rw [Finset.sum_boole]
  have hc : (Ioo a (n-a)).card = n-2*a-1 := by rw [Nat.card_Ioo]; omega
  rw [← hc]
  apply card_le_card_of_injOn f
  · intro d hd
    obtain ⟨h1,h2⟩ := mem_Ioo.mp hd
    apply mem_filter.mpr
    unfold f
    rw [mem_range]
    split <;> omega
  · intro d hd e he hh
    obtain ⟨h1,h2⟩ := mem_Ioo.mp hd
    obtain ⟨h3,h4⟩ := mem_Ioo.mp he
    unfold f at hh
    split at hh <;> split at hh <;> omega

open Finset in
set_option maxHeartbeats 4000000 in
private theorem triUpper (a n i : ℕ) (ha : 3 ≤ a) (hl : 2*a+5 ≤ n) (hu : n ≤ 2*a+7)
    (hi : i < n) :
    (∑ j ∈ range n, ∑ k ∈ range n,
      (if a < min (max i j - min i j) (n - (max i j - min i j)) then (1:ℕ) else 0) *
      (if a < min (max i k - min i k) (n - (max i k - min i k)) then (1:ℕ) else 0) *
      (if a < min (max j k - min j k) (n - (max j k - min j k)) then (1:ℕ) else 0)) ≤
      3 * (n-2*a-5) := by
  let G := fun x y : ℕ => if a < min (max x y - min x y) (n - (max x y - min x y))
    then (1:ℕ) else 0
  let R := (range n).filter fun j => a < min (max i j - min i j) (n - (max i j - min i j))
  let d := fun j : ℕ => if i ≤ j then j-i else n+j-i
  have hd (j) (hj : j ∈ R) : a < d j ∧ d j < n-a := by
    obtain ⟨hj',h⟩ := mem_filter.mp hj
    rw [mem_range] at hj'
    unfold d
    split <;> omega
  have hinj : Set.InjOn d R := by
    intro j hj k hk he
    have hj' := mem_range.mp (mem_filter.mp hj).1
    have hk' := mem_range.mp (mem_filter.mp hk).1
    unfold d at he
    split at he <;> split at he <;> omega
  have hsub : R.image d ⊆ Ioo a (n-a) := by
    intro x hx
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hx
    exact mem_Ioo.mpr (hd j hj)
  let F := fun x y : ℕ => if a < max x y - min x y then (1:ℕ) else 0
  have hle (j) (hj : j ∈ R) (k) (hk : k ∈ R) : G j k ≤ F (d j) (d k) := by
    have hj' := mem_range.mp (mem_filter.mp hj).1
    have hk' := mem_range.mp (mem_filter.mp hk).1
    unfold G F d
    split_ifs <;> omega
  have hsum : (∑ j ∈ range n, ∑ k ∈ range n, G i j * G i k * G j k) =
      ∑ j ∈ R, ∑ k ∈ R, G j k := by
    have hrow (f : ℕ → ℕ) : (∑ j ∈ range n, G i j * f j) = ∑ j ∈ R, f j := by
      simp only [R, sum_filter, G, ite_mul, one_mul, zero_mul]
    rw [← hrow (fun j => ∑ k ∈ R, G j k)]
    apply sum_congr rfl
    intro j _
    rw [← hrow (fun k => G j k), mul_sum]
    exact sum_congr rfl fun _ _ => mul_assoc _ _ _
  change (∑ j ∈ range n, ∑ k ∈ range n, G i j * G i k * G j k) ≤ _
  rw [hsum]
  calc
    _ ≤ ∑ j ∈ R, ∑ k ∈ R, F (d j) (d k) :=
      sum_le_sum fun j hj => sum_le_sum fun k hk => hle j hj k hk
    _ = ∑ j ∈ R.image d, ∑ k ∈ R.image d, F j k := by
      rw [sum_image hinj]
      exact sum_congr rfl fun j _ => (sum_image hinj).symm
    _ ≤ ∑ j ∈ Ioo a (n-a), ∑ k ∈ Ioo a (n-a), F j k := by
      apply le_trans (sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _))
      exact sum_le_sum fun _ _ => sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
    _ ≤ _ := by
      by_cases h : n < 3*(a+1)
      · apply le_trans (b := 0) _ (Nat.zero_le _)
        apply le_of_eq
        apply sum_eq_zero
        intro j hj
        apply sum_eq_zero
        intro k hk
        rw [mem_Ioo] at hj hk
        unfold F
        rw [if_neg (by omega)]
      · have hcases : a = 3 ∧ n = 12 ∨ a = 3 ∧ n = 13 ∨ a = 4 ∧ n = 15 := by omega
        rcases hcases with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> unfold F <;> decide +kernel

theorem cyclePowerObstruction (a n : ℕ) (ha : 3 ≤ a)
    (hl : 2*a+5 ≤ n) (hu : n ≤ 2*a+7) :
    ¬ transparent n (fun u v => a < min (max u v - min u v)
      (n - (max u v - min u v))) := by
  classical
  rintro ⟨l,r,b,t,_,hh⟩
  let A := fun x y : ℕ => if x ≠ y ∧ overlaps l r x y then (1:ℕ) else 0
  let B := fun x y : ℕ => if x ≠ y ∧ overlaps b t x y then (1:ℕ) else 0
  let G := fun x y : ℕ => if a < min (max x y - min x y) (n - (max x y - min x y))
    then (1:ℕ) else 0
  let s := Finset.range n
  have hne : s.Nonempty := ⟨0, Finset.mem_range.mpr (by omega)⟩
  have he (x : ℕ) (hx : x ∈ s) (y : ℕ) (hy : y ∈ s) : A x y + B x y = G x y := by
    by_cases h : x = y
    · subst y
      simp [A,B,G]
    obtain ⟨hd,hg⟩ := hh x (Finset.mem_range.mp hx) y (Finset.mem_range.mp hy) h
    unfold A B G
    dsimp only at hg
    by_cases h1 : overlaps l r x y <;> by_cases h2 : overlaps b t x y <;>
      simp [hg,h,h1,h2] at hd ⊢
  have h1 := projectionBound l r A (fun _ _ => rfl) s hne
  have h2 := projectionBound b t B (fun _ _ => rfl) s hne
  have hdeg : n * (n-2*a-1) ≤ (∑ x ∈ s, ∑ y ∈ s, A x y) + (∑ x ∈ s, ∑ y ∈ s, B x y) := by
    rw [← Finset.sum_add_distrib]
    calc
      _ = ∑ _x ∈ s, (n-2*a-1) := by simp [s]
      _ ≤ _ := by
        apply Finset.sum_le_sum
        intro x hx
        rw [← Finset.sum_add_distrib]
        exact (degreeLower a n x hl (Finset.mem_range.mp hx)).trans
          (le_of_eq (Finset.sum_congr rfl fun y hy => (he x hx y hy).symm))
  have htri : (∑ x ∈ s, ∑ y ∈ s, ∑ z ∈ s, A x y * A x z * A y z) +
      (∑ x ∈ s, ∑ y ∈ s, ∑ z ∈ s, B x y * B x z * B y z) ≤ n * (3 * (n-2*a-5)) := by
    rw [← Finset.sum_add_distrib]
    calc
      _ ≤ ∑ _x ∈ s, 3*(n-2*a-5) := by
        apply Finset.sum_le_sum
        intro x hx
        apply le_trans _ (triUpper a n x ha hl hu (Finset.mem_range.mp hx))
        rw [← Finset.sum_add_distrib]
        apply Finset.sum_le_sum
        intro y hy
        rw [← Finset.sum_add_distrib]
        apply Finset.sum_le_sum
        intro z hz
        change _ ≤ G x y * G x z * G y z
        rw [← he x hx y hy, ← he x hx z hz, ← he y hy z hz]
        simp only [add_mul, mul_add]
        omega
      _ = _ := by simp [s]
  have hcard : s.card = n := Finset.card_range n
  have heq : n-2*a-1 = n-2*a-5+4 := by omega
  rw [heq, mul_add] at hdeg
  rw [mul_left_comm n] at htri
  omega

#print axioms cyclePowerObstruction
