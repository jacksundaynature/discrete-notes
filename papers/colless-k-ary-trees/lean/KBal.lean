import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Lattice
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import KBalFin

/-! For `k = 3, 4` the balanced `k`-ary tree has the least sum over the vertices of the difference
between the largest and the smallest child. -/

set_option Elab.async false

namespace KBal

/-! ### The cost of the balanced tree -/

/-- cost of the balanced `k`-ary tree with `m` inner vertices: the inner vertices are distributed
as evenly as possible to the `k` children -/
def B (k : ℕ) (m : ℕ) : ℤ :=
  if h : m = 0 ∨ k = 0 then 0
  else (∑ j : Fin k, B k ((m - 1 + j) / k)) + if (m - 1) % k = 0 then 0 else 1
termination_by m
decreasing_by
  have := j.2
  rw [Nat.div_lt_iff_lt_mul (by omega)]
  have : m * 1 ≤ m * k := Nat.mul_le_mul_left m (by omega)
  have : m - 1 + k ≤ m * k := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : m ≠ 0)
    have : m * 1 ≤ m * k := Nat.mul_le_mul_left m (by omega)
    rw [Nat.succ_mul]; omega
  omega

/-- extension to `-1`, with the value `-1` -/
def G (k : ℕ) (n : ℤ) : ℤ := if n < 0 then -1 else B k n.toNat

variable {k : ℕ}

lemma B_zero : B k 0 = 0 := by rw [B]; simp

lemma G_neg : G k (-1) = -1 := by simp [G]
lemma G_zero : G k 0 = 0 := by simp [G, B_zero]
lemma G_nat (m : ℕ) : G k m = B k m := by simp [G]

/-- the children of the balanced tree -/
lemma B_rec (hk : 0 < k) (q r : ℕ) (hr : r < k) :
    B k (k * q + r + 1) = (k - r) * B k q + r * B k (q + 1) + if r = 0 then 0 else 1 := by
  rw [B, dif_neg (by omega)]
  have h1 : (k * q + r + 1 - 1) % k = r := by
    rw [Nat.add_sub_cancel, Nat.mul_add_mod, Nat.mod_eq_of_lt hr]
  rw [h1]
  congr 1
  have h2 : ∀ j : Fin k, B k ((k * q + r + 1 - 1 + j) / k) =
      B k q + if k ≤ r + j then B k (q + 1) - B k q else 0 := by
    intro j
    have := j.2
    rw [Nat.add_sub_cancel, add_assoc, Nat.mul_add_div hk]
    split_ifs with h
    · rw [Nat.div_eq_of_lt_le (k := 1) (by omega) (by omega)]; ring
    · rw [Nat.div_eq_of_lt (by omega)]; simp
  rw [Finset.sum_congr rfl (fun j _ => h2 j), Finset.sum_add_distrib, ← Finset.sum_filter,
    Finset.sum_const, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  have h3 : (Finset.univ.filter (fun j : Fin k => k ≤ r + j)).card = r := by
    rw [Finset.card_filter, Fin.sum_univ_eq_sum_range (fun j => if k ≤ r + j then 1 else 0) k,
      ← Finset.card_filter]
    have : (Finset.range k).filter (fun j => k ≤ r + j) = Finset.Ico (k - r) k := by
      ext a; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]; omega
    rw [this, Nat.card_Ico]; omega
  rw [h3]; simp only [nsmul_eq_mul]; ring

/-- the same for `G`; it also holds for `0` and `-1` if `3 ≤ k` -/
lemma G_rec (hk : 3 ≤ k) (x q : ℤ) (r : ℕ) (hr : r < k) (hx : -1 ≤ x) (e : x = k * q + r + 1) :
    G k x = (k - r) * G k q + r * G k (q + 1) + if r = 0 then 0 else 1 := by
  rcases le_or_gt 0 q with h | h
  · lift q to ℕ using h
    have := B_rec (by omega) q r hr
    rw [show x = ((k * q + r + 1 : ℕ) : ℤ) by push_cast; exact e, G_nat, G_nat,
      show (q : ℤ) + 1 = ((q + 1 : ℕ) : ℤ) by push_cast; rfl, G_nat, this]
  · have hq : q = -1 := by
      by_contra c
      have : (k : ℤ) * q ≤ k * (-2) := by
        apply mul_le_mul_of_nonneg_left <;> omega
      omega
    subst hq
    rw [show (-1 : ℤ) + 1 = 0 by norm_num, G_neg, G_zero]
    have : x = 0 ∨ x = -1 := by omega
    rcases this with rfl | rfl
    · rw [G_zero, if_neg (by omega)]; have : (r : ℤ) = k - 1 := by omega
      rw [this]; ring
    · rw [G_neg, if_neg (by omega)]; have : (r : ℤ) = k - 2 := by omega
      rw [this]; ring

lemma B_nonneg (hk : 0 < k) (m : ℕ) : 0 ≤ B k m := by
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  rcases m with _ | m
  · rw [B_zero]
  · have h := B_rec hk (m / k) (m % k) (Nat.mod_lt _ hk)
    rw [Nat.div_add_mod] at h
    rw [h]
    have hr : ((m % k : ℕ) : ℤ) ≤ k := by exact_mod_cast (Nat.mod_lt _ hk).le
    have h1 : m / k < m + 1 := lt_of_le_of_lt (Nat.div_le_self _ _) (by omega)
    have a1 := IH _ h1
    have a3 : (0 : ℤ) ≤ (k - (m % k : ℕ)) * B k (m / k) := mul_nonneg (by linarith) a1
    have a4 : (0 : ℤ) ≤ (m % k : ℕ) * B k (m / k + 1) := by
      by_cases c : m % k = 0
      · rw [c]; simp
      · have : m / k + 1 < m + 1 := by
          have : m / k < m := by
            rcases Nat.lt_or_ge k 2 with h2 | h2
            · have : k = 1 := by omega
              subst this; omega
            · exact Nat.div_lt_self (by by_contra c'; simp at c'; subst c'; simp at c) h2
          omega
        exact mul_nonneg (by positivity) (IH _ this)
    split_ifs <;> linarith

/-- the inequality for the splits with sum `n - 1` -/
def Ineq (k : ℕ) (n : ℤ) : Prop := ∀ x : Fin k → ℤ, (∀ i, -1 ≤ x i) → ∑ i, x i + 1 = n →
  ∀ R : ℤ, (∀ i j, x i - x j ≤ R) → G k n ≤ ∑ i, G k (x i) + R

lemma G_ge (hk : 0 < k) (x : ℤ) : -1 ≤ G k x ∧ (0 ≤ x → 0 ≤ G k x) := by
  unfold G; split_ifs with h
  · exact ⟨le_rfl, fun h' => by omega⟩
  · have := B_nonneg hk x.toNat; exact ⟨by linarith, fun _ => this⟩

lemma base3 (n : ℤ) (hn : n = -1 ∨ n = 0) : Ineq 3 n := by
  intro x hx e R hR
  have g := fun i => G_ge (k := 3) (by norm_num) (x i)
  have hG : G 3 n = n := by rcases hn with rfl | rfl; exacts [G_neg, G_zero]
  rw [hG]
  simp only [Fin.sum_univ_three] at *
  have a0 := g 0; have a1 := g 1; have a2 := g 2
  have b0 := hx 0; have b1 := hx 1; have b2 := hx 2
  have := hR 0 1; have := hR 0 2; have := hR 1 0; have := hR 1 2; have := hR 2 0; have := hR 2 1
  omega

lemma base4 (n : ℤ) (hn : n = -1 ∨ n = 0) : Ineq 4 n := by
  intro x hx e R hR
  have g := fun i => G_ge (k := 4) (by norm_num) (x i)
  have hG : G 4 n = n := by rcases hn with rfl | rfl; exacts [G_neg, G_zero]
  rw [hG]
  simp only [Fin.sum_univ_four] at *
  have a0 := g 0; have a1 := g 1; have a2 := g 2; have a3 := g 3
  have b0 := hx 0; have b1 := hx 1; have b2 := hx 2; have b3 := hx 3
  have := hR 0 1; have := hR 0 2; have := hR 0 3; have := hR 1 0; have := hR 1 2; have := hR 1 3
  have := hR 2 0; have := hR 2 1; have := hR 2 3; have := hR 3 0; have := hR 3 1; have := hR 3 2
  omega

lemma card_lt (ρ : ℕ) (h : ρ < k) : (∑ j : Fin k, if (j : ℕ) < ρ then (1 : ℤ) else 0) = ρ := by
  rw [Fin.sum_univ_eq_sum_range (fun j => if j < ρ then (1 : ℤ) else 0) k, ← Finset.sum_filter,
    show (Finset.range k).filter (fun j => j < ρ) = Finset.range ρ by
      ext a; simp only [Finset.mem_filter, Finset.mem_range]; omega]
  simp

/-- the induction step: the children of the children are rearranged -/
theorem step (hk : 3 ≤ k) (g1 : ∀ r : Fin k → Fin k, P r) (g2 : Good' k) (n : ℤ) (hn : 1 ≤ n)
    (IH : ∀ n', -1 ≤ n' → n' < n → Ineq k n') : Ineq k n := by
  intro x hx e R hR
  have k0 : (0 : ℤ) < k := by exact_mod_cast (by omega : 0 < k)
  have k3 : (3 : ℤ) ≤ k := by exact_mod_cast hk
  have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  let q : Fin k → ℤ := fun i => (x i - 1) / k
  let r : Fin k → Fin k := fun i => ⟨((x i - 1) % k).toNat, by
    have := Int.emod_lt_of_pos (x i - 1) k0; have := Int.emod_nonneg (x i - 1) k0.ne'; omega⟩
  have hr : ∀ i, ((r i : ℕ) : ℤ) = (x i - 1) % k := fun i =>
    Int.toNat_of_nonneg (Int.emod_nonneg (x i - 1) k0.ne')
  have hxq : ∀ i, x i = k * q i + (r i : ℕ) + 1 := fun i => by
    rw [hr]; have := Int.mul_ediv_add_emod (x i - 1) k; simp only [q]; linarith
  have hq : ∀ i, -1 ≤ q i := fun i => by
    simp only [q]; rw [Int.le_ediv_iff_mul_le k0]; have := hx i; linarith
  obtain ⟨iM, hM⟩ := Finite.exists_max q
  obtain ⟨im, hm⟩ := Finite.exists_min q
  obtain ⟨i, i', ti, bi, H⟩ := g1 r (fun i => decide (q i = q iM)) (fun i => decide (q i = q im))
    ⟨iM, by simp⟩ ⟨im, by simp⟩ (by
      by_cases c : q iM = q im
      · right; intro i; have := hM i; have := hm i
        exact ⟨decide_eq_true (by omega), decide_eq_true (by omega)⟩
      · left; rintro i ⟨h1, h2⟩
        exact c ((of_decide_eq_true h1).symm.trans (of_decide_eq_true h2)))
  have ti := of_decide_eq_true ti
  have bi := of_decide_eq_true bi
  simp only [decide_eq_true_eq] at H
  obtain ⟨rows, cols⟩ := g2 r
  set S : ℕ := ∑ l, (r l : ℕ) with hS
  let ε : Fin k → Fin k → ℤ := fun i j => if E r i j = true then 1 else 0
  have rows' : ∀ i, ∑ j, ε i j = (r i : ℕ) := fun i => by
    rw [← rows i]; simp only [ε]; push_cast; rfl
  have cols' : ∀ j, ∑ i, ε i j = (S / k : ℕ) + if (j : ℕ) < S % k then 1 else 0 := fun j => by
    have := cols j
    have : ((∑ i, if E r i j = true then 1 else 0 : ℕ) : ℤ) = _ := congrArg Nat.cast this
    push_cast at this ⊢; simp only [ε]; exact this
  let u : Fin k → ℕ := fun j => if ∃ l, q l = q iM ∧ E r l j = true then 1 else 0
  let l : Fin k → ℕ := fun j => if ∀ l, q l = q im → E r l j = true then 1 else 0
  -- the balanced children of `n`
  let w : ℤ := ∑ i, q i + (S / k : ℕ) + 1
  have hSk : (S : ℤ) = k * (S / k : ℕ) + (S % k : ℕ) := by exact_mod_cast (Nat.div_add_mod S k).symm
  have hρ : S % k < k := Nat.mod_lt _ (by omega)
  have hnw : n = k * w + (S % k : ℕ) + 1 := by
    rw [← e, Finset.sum_congr rfl (fun i _ => hxq i), Finset.sum_add_distrib,
      Finset.sum_add_distrib, ← Finset.mul_sum]
    have : ∑ i, ((r i : ℕ) : ℤ) = S := by rw [hS]; push_cast; rfl
    rw [this, hSk]; simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, w]
    ring
  have hw : 0 ≤ w := by
    by_contra c
    have : (k : ℤ) * w ≤ k * (-1) := mul_le_mul_of_nonneg_left (by omega) k0.le
    have : ((S % k : ℕ) : ℤ) < k := by exact_mod_cast hρ
    linarith
  have hkw : 3 * w ≤ k * w := mul_le_mul_of_nonneg_right k3 hw
  have col : ∀ j : Fin k, G k (w + if (j : ℕ) < S % k then 1 else 0) ≤
      ∑ i, G k (q i + ε i j) + ((q iM - q im) + u j - l j) := by
    intro j
    refine IH _ (by split_ifs <;> omega) ?_ (fun i => q i + ε i j) ?_ ?_ _ ?_
    · rw [hnw]; split_ifs with c <;> omega
    · intro i; have := hq i; simp only [ε]; split_ifs <;> omega
    · rw [Finset.sum_add_distrib, cols']; simp only [w]; ring
    · intro a b
      have h1 : q a + ε a j ≤ q iM + u j := by
        have := hM a
        simp only [ε, u]
        by_cases c : E r a j = true
        · rw [if_pos c]
          by_cases d : q a = q iM
          · rw [if_pos ⟨a, d, c⟩, d]; simp
          · split_ifs <;> push_cast <;> omega
        · rw [if_neg c]; split_ifs <;> push_cast <;> omega
      have h2 : q im + l j ≤ q b + ε b j := by
        have := hm b
        simp only [ε, l]
        by_cases c : E r b j = true
        · rw [if_pos c]; split_ifs <;> push_cast <;> omega
        · rw [if_neg c]
          by_cases d : q b = q im
          · rw [if_neg (fun h => c (h b d)), d]; simp
          · split_ifs <;> push_cast <;> omega
      linarith
  have sumcol := Finset.sum_le_sum (fun j (_ : j ∈ Finset.univ) => col j)
  have lin : ∀ (a : ℤ) (p : Prop) [Decidable p], G k (a + if p then 1 else 0) =
      G k a + (if p then 1 else 0) * (G k (a + 1) - G k a) := by
    intro a p _; split_ifs <;> simp
  have left : ∑ j : Fin k, G k (w + if (j : ℕ) < S % k then 1 else 0) =
      (k - (S % k : ℕ)) * G k w + (S % k : ℕ) * G k (w + 1) := by
    rw [Finset.sum_congr rfl (fun j _ => lin w _), Finset.sum_add_distrib, ← Finset.sum_mul,
      card_lt _ hρ]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
  have right : ∀ i, ∑ j, G k (q i + ε i j) = G k (x i) - if (r i : ℕ) = 0 then 0 else 1 := by
    intro i
    rw [Finset.sum_congr rfl (fun j _ => lin (q i) _), Finset.sum_add_distrib, ← Finset.sum_mul]
    have := rows' i
    simp only [ε] at this
    rw [this, G_rec hk (x i) (q i) (r i) (r i).2 (hx i) (hxq i)]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
  rw [left, Finset.sum_add_distrib, Finset.sum_comm, Finset.sum_congr rfl (fun i _ => right i),
    Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_add_distrib] at sumcol
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at sumcol
  have hG := G_rec hk n w (S % k) hρ (by omega) hnw
  have hR' := hR i i'
  rw [hxq i, hxq i', ti, bi] at hR'
  have H' : (∑ j, (u j : ℤ)) + (if S % k = 0 then 0 else 1) + (r i' : ℕ) ≤
      (r i : ℕ) + (∑ l, if (r l : ℕ) = 0 then 0 else 1) + ∑ j, (l j : ℤ) := by
    simp only [u, l]; exact_mod_cast H
  rw [hG]
  linarith

theorem ineq (h : k = 3 ∨ k = 4) : ∀ n : ℤ, -1 ≤ n → Ineq k n := by
  have key : ∀ N : ℕ, ∀ n : ℤ, -1 ≤ n → n < N → Ineq k n := by
    intro N
    induction N with
    | zero =>
      intro n h1 h2
      rcases h with rfl | rfl
      · exact base3 n (by push_cast at h2; omega)
      · exact base4 n (by push_cast at h2; omega)
    | succ N IH =>
      intro n h1 h2
      by_cases c : n ≤ 0
      · rcases h with rfl | rfl
        · exact base3 n (by omega)
        · exact base4 n (by omega)
      · have IH' : ∀ n', -1 ≤ n' → n' < n → Ineq k n' := fun n' a b =>
          IH n' a (by push_cast at h2; omega)
        rcases h with rfl | rfl
        · exact step le_rfl good3 good3' n (by omega) IH'
        · exact step (by norm_num) good4 good4' n (by omega) IH'
  intro n hn
  exact key (n + 1).toNat n hn (by rw [Int.toNat_of_nonneg (by omega)]; omega)

/-! ### Trees -/

/-- `k`-ary trees: every inner vertex has exactly `k` children (ordered; the order does not matter
below) -/
inductive KT (k : ℕ) where
  | leaf : KT k
  | node : (Fin k → KT k) → KT k

/-- largest minus smallest value -/
def rg (x : Fin k → ℕ) : ℕ := Finset.univ.sup fun p : Fin k × Fin k => x p.1 - x p.2

lemma le_rg (x : Fin k → ℕ) (i j : Fin k) : x i ≤ x j + rg x := by
  have := Finset.le_sup (f := fun p : Fin k × Fin k => x p.1 - x p.2) (Finset.mem_univ (i, j))
  unfold rg; simp only at this; omega

lemma rg_le {x : Fin k → ℕ} {c : ℕ} (h : ∀ i j, x i ≤ x j + c) : rg x ≤ c :=
  Finset.sup_le fun p _ => by have := h p.1 p.2; omega

namespace KT

/-- number of inner vertices -/
def inn : KT k → ℕ
  | leaf => 0
  | node c => 1 + ∑ i, inn (c i)

/-- number of leaves -/
def leaves : KT k → ℕ
  | leaf => 1
  | node c => ∑ i, leaves (c i)

lemma leaves_eq (hk : 1 ≤ k) : ∀ t : KT k, t.leaves = (k - 1) * t.inn + 1
  | leaf => by simp [leaves, inn]
  | node c => by
    simp only [leaves, inn]
    rw [Finset.sum_congr rfl (fun i _ => leaves_eq hk (c i)), Finset.sum_add_distrib,
      ← Finset.mul_sum, mul_add]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]; omega

/-- the difference of the numbers of leaves is `k - 1` times the difference of the numbers of inner
vertices -/
lemma rg_leaves (hk : 1 ≤ k) (c : Fin k → KT k) :
    rg (fun i => (c i).leaves) = (k - 1) * rg (fun i => (c i).inn) := by
  apply le_antisymm
  · refine rg_le fun i j => ?_
    have := Nat.mul_le_mul_left (k - 1) (le_rg (fun i => (c i).inn) i j)
    simp only [leaves_eq hk]; rw [mul_add] at this; omega
  · unfold rg
    rcases (Finset.univ : Finset (Fin k × Fin k)).eq_empty_or_nonempty with h | h
    · rw [h]; simp
    · obtain ⟨p, _, hp⟩ := Finset.exists_mem_eq_sup _ h
        (fun p : Fin k × Fin k => (c p.1).inn - (c p.2).inn)
      rw [hp, Nat.mul_sub]
      refine le_trans (le_of_eq ?_) (Finset.le_sup (f := fun p : Fin k × Fin k =>
        (c p.1).leaves - (c p.2).leaves) (Finset.mem_univ p))
      simp only [leaves_eq hk]; omega

/-- `∑_v f(d_v)`, where `d_v` is the largest minus the smallest number of inner vertices in the
subtrees at the children of `v` -/
noncomputable def cost (f : ℕ → ℝ) : KT k → ℝ
  | leaf => 0
  | node c => ∑ i, cost f (c i) + f (rg fun i => (c i).inn)

/-- balanced: `d_v ≤ 1` for every inner vertex `v` -/
def IsBal : KT k → Prop
  | leaf => True
  | node c => (∀ i, IsBal (c i)) ∧ rg (fun i => (c i).inn) ≤ 1

/-- equality up to permutations of the children -/
inductive Iso : KT k → KT k → Prop
  | leaf : Iso leaf leaf
  | node {c c' : Fin k → KT k} (σ : Equiv.Perm (Fin k)) :
      (∀ i, Iso (c i) (c' (σ i))) → Iso (node c) (node c')

theorem B_le (h : k = 3 ∨ k = 4) : ∀ t : KT k, (B k t.inn : ℝ) ≤ cost (fun d => d) t
  | leaf => by simp [inn, cost, B_zero]
  | node c => by
    simp only [inn, cost]
    have h1 := ineq h ((1 + ∑ i, (c i).inn : ℕ) : ℤ) (by omega)
      (fun i => ((c i).inn : ℤ)) (fun i => by omega) (by push_cast; ring)
      (rg fun i => (c i).inn) (fun i j => by
        have := le_rg (fun i => (c i).inn) i j; omega)
    simp only [G_nat] at h1
    have h2 : (B k (1 + ∑ i, (c i).inn) : ℝ) ≤
        ∑ i, (B k (c i).inn : ℝ) + ((rg fun i => (c i).inn : ℕ) : ℝ) := by exact_mod_cast h1
    refine h2.trans ?_
    gcongr with i
    exact B_le h (c i)

/-- the numbers of inner vertices at the children of a balanced vertex -/
lemma bal_split (hk : 0 < k) {x : Fin k → ℕ} (h : rg x ≤ 1) :
    ∃ q r : ℕ, r < k ∧ (∑ i, x i = k * q + r) ∧ (∀ i, x i = q ∨ x i = q + 1) ∧
      (Finset.univ.filter fun i => x i = q + 1).card = r ∧ rg x = if r = 0 then 0 else 1 := by
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  obtain ⟨im, hm⟩ := Finite.exists_min x
  have h1 : ∀ i, x i = x im ∨ x i = x im + 1 := fun i => by
    have := le_rg x i im; have := hm i; omega
  have h2 : ∀ i, x i = x im + if x i = x im + 1 then 1 else 0 := fun i => by
    rcases h1 i with h | h <;> rw [h] <;> simp
  refine ⟨x im, (Finset.univ.filter fun i => x i = x im + 1).card, ?_, ?_, h1, rfl, ?_⟩
  · have : (Finset.univ.filter fun i => x i = x im + 1) ⊂ Finset.univ :=
      Finset.filter_ssubset.2 ⟨im, Finset.mem_univ _, by omega⟩
    simpa using Finset.card_lt_card this
  · rw [Finset.sum_congr rfl (fun i _ => h2 i), Finset.sum_add_distrib, Finset.card_filter]
    simp
  · split_ifs with c
    · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff] at c
      refine Nat.le_zero.1 (rg_le fun i j => ?_)
      have a := h1 i; have b := hm j; have := c (Finset.mem_univ i); omega
    · obtain ⟨i, hi⟩ := Finset.card_pos.1 (Nat.pos_of_ne_zero c)
      have := (Finset.mem_filter.1 hi).2; have := le_rg x i im; omega

theorem cost_bal (hk : 0 < k) {f : ℕ → ℝ} (f0 : f 0 = 0) : ∀ t : KT k, IsBal t →
    cost f t = f 1 * B k t.inn
  | leaf, _ => by simp [inn, cost, B_zero]
  | node c, ⟨h1, h2⟩ => by
    simp only [inn, cost]
    obtain ⟨q, r, hr, hs, hx, hc, hg⟩ := bal_split hk h2
    rw [Finset.sum_congr rfl (fun i _ => cost_bal hk f0 (c i) (h1 i)), hg, hs, add_comm 1,
      B_rec hk q r hr, ← Finset.mul_sum]
    have h3 : ∀ i, (B k (c i).inn : ℝ) =
        B k q + (if (c i).inn = q + 1 then 1 else 0) * ((B k (q + 1) : ℝ) - B k q) := fun i => by
      rcases hx i with h | h <;> rw [h] <;> simp
    rw [Finset.sum_congr rfl (fun i _ => h3 i), Finset.sum_add_distrib, ← Finset.sum_mul,
      ← Finset.sum_filter, Finset.sum_const, Finset.sum_const, hc]
    simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    push_cast
    split_ifs
    · rw [f0]; push_cast; ring
    · push_cast; ring

variable {f : ℕ → ℝ}

lemma lin_le (f0 : f 0 = 0) (hf : ∀ d, 2 ≤ d → d * f 1 ≤ f d) (d : ℕ) : d * f 1 ≤ f d := by
  rcases Nat.lt_or_ge d 2 with h | h
  · interval_cases d <;> simp [f0]
  · exact hf d h

lemma cost_ge (f0 : f 0 = 0) (hf : ∀ d, 2 ≤ d → d * f 1 ≤ f d) : ∀ t : KT k,
    f 1 * cost (fun d => d) t ≤ cost f t
  | leaf => by simp [cost]
  | node c => by
    simp only [cost]
    rw [mul_add, Finset.mul_sum]
    have := lin_le f0 hf (rg fun i => (c i).inn)
    have := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => cost_ge f0 hf (c i))
    linarith

/-- **Theorem 1.** Let `k = 3` or `k = 4`, `f 0 = 0`, `0 ≤ f 1` and `d f(1) ≤ f(d)` for `d ≥ 2`.
The balanced tree `b` has the least cost among the `k`-ary trees with the same number of inner
vertices. -/
theorem thm1 (h : k = 3 ∨ k = 4) (f0 : f 0 = 0) (f1 : 0 ≤ f 1)
    (hf : ∀ d, 2 ≤ d → d * f 1 ≤ f d) {b t : KT k} (hb : IsBal b) (e : t.inn = b.inn) :
    cost f b ≤ cost f t := by
  rw [cost_bal (by omega) f0 b hb, ← e]
  exact (mul_le_mul_of_nonneg_left (B_le h t) f1).trans (cost_ge f0 hf t)

lemma bal_of_eq (f0 : f 0 = 0) (hf : ∀ d, 2 ≤ d → d * f 1 < f d) : ∀ t : KT k,
    cost f t = f 1 * cost (fun d => d) t → IsBal t
  | leaf, _ => trivial
  | node c, q => by
    have hf' := fun d h => (hf d h).le
    simp only [cost] at q
    rw [mul_add, Finset.mul_sum] at q
    have a := lin_le f0 hf' (rg fun i => (c i).inn)
    have s := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => cost_ge f0 hf' (c i))
    have s' : ∑ i, f 1 * cost (fun d => d) (c i) = ∑ i, cost f (c i) := by linarith
    have s'' := (Finset.sum_eq_sum_iff_of_le (fun i _ => cost_ge f0 hf' (c i))).1 s'
    refine ⟨fun i => bal_of_eq f0 hf (c i) (s'' i (Finset.mem_univ i)).symm, ?_⟩
    by_contra hc
    have := hf (rg fun i => (c i).inn) (by omega)
    linarith

/-- two functions with fibres of the same sizes differ by a permutation -/
lemma exists_perm {x y : Fin k → ℕ} (h : ∀ a, (Finset.univ.filter fun i => x i = a).card =
    (Finset.univ.filter fun i => y i = a).card) : ∃ σ : Equiv.Perm (Fin k), ∀ i, y (σ i) = x i := by
  let e : ∀ a, {i // x i = a} ≃ {i // y i = a} := fun a =>
    Fintype.equivOfCardEq (by rw [Fintype.card_subtype, Fintype.card_subtype, h a])
  refine ⟨(Equiv.sigmaFiberEquiv x).symm.trans ((Equiv.sigmaCongrRight e).trans
    (Equiv.sigmaFiberEquiv y)), fun i => ?_⟩
  exact (e (x i) ⟨i, rfl⟩).2

theorem bal_iso (hk : 0 < k) : ∀ b t : KT k, IsBal b → IsBal t → t.inn = b.inn → Iso b t
  | leaf, leaf, _, _, _ => Iso.leaf
  | leaf, node c, _, _, e => by simp only [inn] at e; omega
  | node c, leaf, _, _, e => by simp only [inn] at e; omega
  | node c, node c', ⟨h1, h2⟩, ⟨h1', h2'⟩, e => by
    simp only [inn] at e
    obtain ⟨q, r, hr, hs, hx, hc, _⟩ := bal_split hk h2
    obtain ⟨q', r', hr', hs', hx', hc', _⟩ := bal_split hk h2'
    have e' : k * q' + r' = k * q + r := by omega
    have hq : q' = q := by
      have := congrArg (· / k) e'
      simpa [Nat.mul_add_div hk, Nat.div_eq_of_lt hr, Nat.div_eq_of_lt hr'] using this
    subst hq
    have hrr : r' = r := by omega
    subst hrr
    have other : ∀ (y : Fin k → ℕ), (∀ i, y i = q' ∨ y i = q' + 1) →
        (Finset.univ.filter fun i => y i = q' + 1).card = r' →
        ∀ a, (Finset.univ.filter fun i => y i = a).card =
          if a = q' + 1 then r' else if a = q' then k - r' else 0 := by
      intro y hy hcy a
      split_ifs with h3 h4
      · rw [h3, hcy]
      · subst h4
        have h5 := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin k)))
          (fun i => y i = a + 1)
        rw [hcy, Finset.card_univ, Fintype.card_fin] at h5
        have : (Finset.univ.filter fun i => y i = a) = Finset.univ.filter fun i => ¬ y i = a + 1 := by
          ext i; simp only [Finset.mem_filter, Finset.mem_univ, true_and]
          have := hy i; omega
        rw [this]; omega
      · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
        intro i _; have := hy i; omega
    obtain ⟨σ, hσ⟩ := exists_perm (x := fun i => (c i).inn) (y := fun i => (c' i).inn)
      (fun a => by rw [other _ hx hc a, other _ hx' hc' a])
    exact Iso.node σ fun i => bal_iso hk (c i) (c' (σ i)) (h1 i) (h1' _) (hσ i)

lemma Iso.bal {b t : KT k} (i : Iso b t) : b.inn = t.inn ∧ (IsBal b → IsBal t) := by
  induction i with
  | leaf => exact ⟨rfl, fun _ => trivial⟩
  | @node c c' σ _ ih =>
    have e : (fun i => (c i).inn) = (fun i => (c' (σ i)).inn) := funext fun i => (ih i).1
    refine ⟨?_, fun ⟨h1, h2⟩ => ⟨fun i => ?_, ?_⟩⟩
    · simp only [inn]
      rw [Finset.sum_congr rfl (fun i _ => (ih i).1), Equiv.sum_comp σ (fun i => (c' i).inn)]
    · have := (ih (σ.symm i)).2 (h1 _); rwa [Equiv.apply_symm_apply] at this
    · refine rg_le fun i j => ?_
      have h3 := le_rg (fun i => (c i).inn) (σ.symm i) (σ.symm j)
      simp only [(ih _).1, Equiv.apply_symm_apply] at h3
      have h4 : rg (fun i => (c i).inn) ≤ 1 := h2
      simp only [(ih _).1] at h4
      omega

/-- **Theorem 1**, uniqueness: if `d f(1) < f(d)` for `d ≥ 2`, only the balanced tree has the least
cost (up to permutations of children). -/
theorem thm1_unique (h : k = 3 ∨ k = 4) (f0 : f 0 = 0) (f1 : 0 ≤ f 1)
    (hf : ∀ d, 2 ≤ d → d * f 1 < f d) {b t : KT k} (hb : IsBal b) (e : t.inn = b.inn) :
    cost f t = cost f b ↔ Iso b t := by
  have hf' := fun d h => (hf d h).le
  constructor
  · intro q
    refine bal_iso (by omega) b t hb (bal_of_eq f0 hf t (le_antisymm ?_ (cost_ge f0 hf' t))) e
    rw [q, cost_bal (by omega) f0 b hb, ← e]
    exact mul_le_mul_of_nonneg_left (B_le h t) f1
  · intro i
    exact le_antisymm (thm1 h f0 f1 hf' (i.bal.2 hb) i.bal.1) (thm1 h f0 f1 hf' hb e)

theorem exists_bal (hk : 0 < k) (m : ℕ) : ∃ t : KT k, t.inn = m ∧ IsBal t := by
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  rcases m with _ | m
  · exact ⟨leaf, rfl, trivial⟩
  · have hr := Nat.mod_lt m hk
    have hd := Nat.div_add_mod m k
    have h1 : ∀ i : Fin k, (m / k + if (i : ℕ) < m % k then 1 else 0) < m + 1 := by
      intro i
      have h2 : m / k ≤ k * (m / k) := Nat.le_mul_of_pos_left _ hk
      split_ifs with c <;> omega
    choose c hc using fun i => IH _ (h1 i)
    refine ⟨node c, ?_, fun i => (hc i).2, rg_le fun i j => ?_⟩
    · simp only [inn]
      rw [Finset.sum_congr rfl (fun i _ => (hc i).1), Finset.sum_add_distrib]
      have := card_lt (k := k) (m % k) hr
      have h3 : (∑ i : Fin k, if (i : ℕ) < m % k then 1 else 0) = m % k := by exact_mod_cast this
      rw [h3]; simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]; omega
    · simp only [(hc _).1]; split_ifs <;> omega

end KT
end KBal

#print axioms KBal.KT.thm1
#print axioms KBal.KT.thm1_unique
#print axioms KBal.KT.exists_bal
#print axioms KBal.KT.rg_leaves
