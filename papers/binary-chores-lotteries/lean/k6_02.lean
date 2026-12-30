-- Fair lotteries for binary chores: exact envy-freeness and equitability in expectation, EFX and EQX in every outcome — Theorem 2.
import Mathlib

open Finset
def choreCost {n m : ℕ} (D : Fin n → Finset (Fin m)) (A : Fin m → Fin n)
    (i j : Fin n) : ℕ := ((D i).filter fun e => A e = j).card

def fairOutcome {n m : ℕ} (D : Fin n → Finset (Fin m)) (A : Fin m → Fin n) : Prop :=
  ∀ i j, i ≠ j → ∀ e, A e = i →
    let r := ((D i).erase e |>.filter fun x => A x = i).card
    r ≤ choreCost D A i j ∧ r ≤ choreCost D A j j

def meanCost {n m : ℕ} (D : Fin n → Finset (Fin m)) (p : (Fin m → Fin n) → ℝ)
    (i j : Fin n) : ℝ := ∑ A, p A * choreCost D A i j

open Matrix

private theorem completeRows {m n : ℕ} (Y : Fin m → Fin n → ℝ)
    (nonneg : ∀ e j, 0 ≤ Y e j) (row : ∀ e, ∑ j, Y e j ≤ 1)
    (col : ∀ j, ∑ e, Y e j ≤ 1) :
    ∃ w : Equiv.Perm (Fin m ⊕ Fin n) → ℝ, (∀ σ, 0 ≤ w σ) ∧ (∑ σ, w σ) = 1 ∧
      (∀ e j, (∑ σ, if σ (.inl e) = .inr j then w σ else 0) = Y e j) ∧
      ∀ σ, 0 < w σ → ∀ e, (∑ j, Y e j) = 1 → ∃ j, σ (.inl e) = .inr j := by
  classical
  let M : Matrix (Fin m ⊕ Fin n) (Fin m ⊕ Fin n) ℝ := Matrix.of fun a b =>
    match a, b with
    | .inl e, .inl f => if e = f then 1 - ∑ j, Y e j else 0
    | .inl e, .inr j => Y e j
    | .inr j, .inl e => Y e j
    | .inr j, .inr i => if j = i then 1 - ∑ e, Y e j else 0
  have hM : M ∈ doublyStochastic ℝ (Fin m ⊕ Fin n) := by
    rw [mem_doublyStochastic_iff_sum]
    refine ⟨?_, ?_, ?_⟩
    · rintro (e|j) (f|i) <;> simp only [M, of_apply]
      · exact ite_nonneg (sub_nonneg.mpr (row e)) le_rfl
      · exact nonneg e i
      · exact nonneg f j
      · exact ite_nonneg (sub_nonneg.mpr (col j)) le_rfl
    · rintro (e|j) <;> simp [M, Fintype.sum_sum_type]
    · rintro (e|j) <;> simp [M, Fintype.sum_sum_type]
  obtain ⟨w, hw, hs, he⟩ := exists_eq_sum_perm_of_mem_doublyStochastic hM
  have entry (a b) : (∑ σ, if σ a = b then w σ else 0) = M a b := by
    have he' := congrArg (fun N => N a b) he
    simpa [Matrix.sum_apply, Equiv.toPEquiv_apply] using he'
  refine ⟨w, hw, hs, fun e j => entry (.inl e) (.inr j), ?_⟩
  intro σ hσ e hrow
  cases hx : σ (.inl e) with
  | inr j => exact ⟨j,rfl⟩
  | inl f =>
    have hu := entry (.inl e) (.inl f)
    have hz : M (.inl e) (.inl f) = 0 := by simp [M,hrow]
    rw [hz, sum_eq_zero_iff_of_nonneg (fun τ _ => ite_nonneg (hw τ) le_rfl)] at hu
    exact False.elim (hσ.ne' (by simpa [hx] using hu σ (mem_univ _)))

private theorem aggregatePlans {n m : ℕ} {Ω : Type} [Fintype Ω]
    (D : Fin n → Finset (Fin m)) (A : Ω → Fin m → Fin n) (w : Ω → ℝ)
    (hw : ∀ x, 0 ≤ w x) (hs : ∑ x, w x = 1)
    (hf : ∀ x, 0 < w x → fairOutcome D (A x)) :
    ∃ p : (Fin m → Fin n) → ℝ, (∀ B, 0 ≤ p B) ∧ (∑ B, p B) = 1 ∧
      (∀ B, 0 < p B → fairOutcome D B) ∧
      ∀ e j, (∑ B, if B e = j then p B else 0) = ∑ x, if A x e = j then w x else 0 := by
  classical
  let p := fun B => ∑ x, if A x = B then w x else 0
  refine ⟨p, fun B => sum_nonneg fun x _ => ite_nonneg (hw x) le_rfl, ?_, ?_, ?_⟩
  · unfold p
    rw [sum_comm]
    simpa using hs
  · intro B hb
    by_contra hbad
    have hz : p B ≤ 0 := by
      refine sum_nonpos fun x _ => ?_
      split
      next he => exact le_of_not_gt fun hx => hbad (he ▸ hf x hx)
      next => exact le_rfl
    exact hb.not_ge hz
  · intro e j
    rw [← sum_filter, ← sum_filter]
    unfold p
    rw [sum_comm]
    simp [← sum_filter]

private theorem designRows {n m K : ℕ} (hn : 2 ≤ n) (D : Fin n → Finset (Fin m))
    (hnorm : ∀ i, (D i).card = K)
    (h : m ≤ n ∨ (∀ i j, i ≠ j → (D i ∪ D j).card ≤ n - 1) ∨
      2 * K - (univ.filter fun e => ∀ i, e ∈ D i).card ≤ n - 1) :
    ∃ Y : Fin n → Fin m → Fin n → ℝ, (∀ l e j, 0 ≤ Y l e j) ∧
      (∀ l e, ∑ j, Y l e j ≤ 1) ∧ (∀ l j, ∑ e, Y l e j ≤ 1) ∧
      (∀ l e, e ∈ D l → ∑ j, Y l e j = 1) ∧
      (∀ l, (∀ e, (∑ j, Y l e j) = 1) ∨ ∀ e, Y l e l = 0) ∧
      ∀ l e j, Y l e j = Y j e l := by
  classical
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  by_cases small : m ≤ n
  · refine ⟨fun _ _ _ => 1 / (n : ℝ), fun _ _ _ => by positivity, ?_, ?_, ?_, ?_, fun _ _ _ => rfl⟩
    · intros
      simp [hn'.ne']
    · intros
      simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
      rw [← mul_div_assoc, mul_one, div_le_iff₀ hn', one_mul]
      exact_mod_cast small
    · intros
      simp [hn'.ne']
    · intros
      left
      simp [hn'.ne']
  have pair : ∀ i j, i ≠ j → (D i ∪ D j).card ≤ n - 1 := by
    rcases h with hm|hp|hu
    · contradiction
    · exact hp
    intro i j _
    have hb : (univ.filter fun e => ∀ i, e ∈ D i) ⊆ D i ∩ D j := by
      intro e he
      exact mem_inter.mpr ⟨(mem_filter.mp he).2 i,(mem_filter.mp he).2 j⟩
    have hi := card_le_card hb
    have hc := card_union_add_card_inter (D i) (D j)
    rw [hnorm, hnorm] at hc
    omega
  let z : ℝ := 1 / ((n : ℝ)-1)
  have hpos : 0 < (n : ℝ)-1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hz : 0 ≤ z := by unfold z; positivity
  have full (l : Fin n) : (∑ j : Fin n, if l = j then (0 : ℝ) else z) = 1 := by
    have hsum : (∑ j : Fin n, if l = j then (0 : ℝ) else z) + z = ∑ _ : Fin n, z := by
      conv_lhs => rhs; rw [← show (∑ j : Fin n, if l = j then z else 0) = z by simp]
      rw [← sum_add_distrib]
      apply sum_congr rfl
      intro j _
      split <;> simp
    simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at hsum
    have hprod : ((n : ℝ)-1)*z = 1 := by exact mul_one_div_cancel hpos.ne'
    linarith
  refine ⟨fun l e j => if l = j then 0 else if e ∈ D l ∪ D j then z else 0, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro l e j
    simp only
    split_ifs <;> first | exact hz | exact le_rfl
  · intro l e
    rw [← full l]
    apply sum_le_sum
    intro j _
    simp only
    split_ifs <;> first | exact hz | exact le_rfl
  · intro l j
    by_cases he : l = j
    · simp [he]
    simp only [if_neg he, ← sum_filter, filter_mem_eq_inter, univ_inter, sum_const, nsmul_eq_mul]
    unfold z
    rw [← mul_div_assoc, mul_one, div_le_iff₀ hpos, one_mul]
    have hh : ((D l ∪ D j).card : ℝ) ≤ ((n-1 : ℕ) : ℝ) := by exact_mod_cast pair l j he
    rwa [Nat.cast_sub (by omega : 1 ≤ n), Nat.cast_one] at hh
  · intro l e he
    simpa [he] using full l
  · intro l
    right
    simp
  · intro l e j
    simp only [union_comm (D l) (D j), eq_comm (a := l) (b := j)]

theorem binaryChoreLottery (n m K : ℕ) (hn : 2 ≤ n) (D : Fin n → Finset (Fin m))
    (hnorm : ∀ i, (D i).card = K)
    (h : m ≤ n ∨ (∀ i j, i ≠ j → (D i ∪ D j).card ≤ n - 1) ∨
      2 * K - (univ.filter fun e => ∀ i, e ∈ D i).card ≤ n - 1) :
    ∃ p : (Fin m → Fin n) → ℝ, (∀ A, 0 ≤ p A) ∧ (∑ A, p A) = 1 ∧
      (∀ A, 0 < p A → fairOutcome D A) ∧
      ∀ i j, meanCost D p i i ≤ meanCost D p i j ∧ meanCost D p i i = meanCost D p j j := by
  classical
  obtain ⟨Y, hy, hr, hc, hd, diag, symm⟩ := designRows hn D hnorm h
  choose w hw hs he hf using fun l => completeRows (Y l) (hy l) (hr l) (hc l)
  let A := fun (l : Fin n) (σ : Equiv.Perm (Fin m ⊕ Fin n)) (e : Fin m) =>
    Sum.elim (fun _ => l) id (σ (.inl e))
  have off (l σ e j) (hjl : j ≠ l) : A l σ e = j ↔ σ (.inl e) = .inr j := by
    unfold A
    cases σ (.inl e) <;> simp [Ne.symm hjl]
  have fair (l σ) (hp : 0 < w l σ) : fairOutcome D (A l σ) := by
    intro i j _ e hei
    have empty : ((D i).erase e |>.filter fun x => A l σ x = i) = ∅ := by
      apply eq_empty_of_forall_notMem
      intro x hx
      obtain ⟨hm, hxi⟩ := mem_filter.mp hx
      obtain ⟨hne, hmem⟩ := mem_erase.mp hm
      have realEdge (y : Fin m) (hyi : A l σ y = i) (hyD : y ∈ D i) :
          σ (.inl y) = .inr i := by
        by_cases hil : i = l
        · subst hil
          rename' i => l
          obtain ⟨t, ht⟩ := hf l σ hp y (hd l y hyD)
          have het : t = l := by simpa [A, ht] using hyi
          rw [ht, het]
        · exact (off l σ y i hil).mp hyi
      have hx' := realEdge x hxi hmem
      by_cases hil : i = l
      · subst hil
        rename' i => l
        rcases diag l with hall|hzero
        · obtain ⟨t, ht⟩ := hf l σ hp e (hall e)
          have het : t = l := by simpa [A, ht] using hei
          rw [het] at ht
          exact hne (Sum.inl.inj (σ.injective (hx'.trans ht.symm)))
        · have heq := he l x l
          rw [hzero x, sum_eq_zero_iff_of_nonneg (fun τ _ => ite_nonneg (hw l τ) le_rfl)] at heq
          exact hp.ne' (by simpa [hx'] using heq σ (mem_univ _))
      · exact hne (Sum.inl.inj (σ.injective (hx'.trans ((off l σ e i hil).mp hei).symm)))
    simp [empty]
  choose p hp hsum hfair hmarg using fun l => aggregatePlans D (A l) (w l) (hw l) (hs l) (fair l)
  have other (l e j) (hne : j ≠ l) :
      (∑ B, if B e = j then p l B else 0) = Y l e j := by
    rw [hmarg, ← he l e j]
    simp only [off l _ e j hne]
  have unit (e j) : (∑ l, ∑ B, if B e = j then p l B else 0) = 1 := by
    rw [← sum_erase_add _ _ (mem_univ j)]
    have hdiag : (∑ i, ∑ B, if B e = i then p j B else 0) = 1 := by
      rw [sum_comm]
      simpa using hsum j
    rw [← hdiag, ← sum_erase_add _ _ (mem_univ j)]
    congr 1
    apply sum_congr rfl
    intro l hl
    have hlj := (mem_erase.mp hl).1
    rw [other l e j (Ne.symm hlj), other j e l hlj, symm]
  have hnr : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  let q := fun B => (∑ l, p l B) / (n : ℝ)
  refine ⟨q, fun B => div_nonneg (sum_nonneg fun l _ => hp l B) hnr.le, ?_, ?_, ?_⟩
  · unfold q
    rw [← sum_div, sum_comm]
    simp [hsum, hnr.ne']
  · intro B hb
    by_contra bad
    have hzero : ∑ l, p l B ≤ 0 := sum_nonpos fun l _ =>
      le_of_not_gt fun hl => bad (hfair l B hl)
    exact hb.not_ge (div_nonpos_of_nonpos_of_nonneg hzero hnr.le)
  · have marginal (e j) : (∑ B, if B e = j then q B else 0) = 1 / (n : ℝ) := by
      rw [← sum_filter]
      unfold q
      rw [← sum_div, sum_comm]
      simp only [sum_filter, unit]
    have cost (i j) : meanCost D q i j = (K : ℝ) * (1 / n) := by
      unfold meanCost choreCost
      simp only [← sum_boole, mul_sum, mul_ite, mul_one, mul_zero]
      rw [sum_comm]
      simp [marginal, hnorm]
    intro i j
    simp [cost]

#print axioms binaryChoreLottery
