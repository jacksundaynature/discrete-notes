import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! The weighted quadratic Colless index `∑ (a_v - b_v)^2 w(n_v)` with `n w(n)` nondecreasing is
least at the maximally balanced tree. -/

namespace SqBal

/-! ### Identities and inequalities -/

section real
variable {x y : ℝ}

lemma id_ee (h : 0 < x + y) :
    (2 * x - 2 * y) ^ 2 / (2 * x + 2 * y) = 2 * ((x - y) ^ 2 / (x + y)) := by
  rw [show 2 * x + 2 * y = 2 * (x + y) by ring]
  have h1 : x + y ≠ 0 := h.ne'
  field_simp

lemma id_oo (h : 0 < x + y + 1) :
    (2 * x + 1 - (2 * y + 1)) ^ 2 / (2 * x + 1 + (2 * y + 1)) =
      (x + 1 - y) ^ 2 / (x + 1 + y) + (x - (y + 1)) ^ 2 / (x + (y + 1))
        - 4 / (2 * x + 1 + (2 * y + 1)) := by
  rw [show x + 1 + y = x + y + 1 by ring, show x + (y + 1) = x + y + 1 by ring,
    show 2 * x + 1 + (2 * y + 1) = 2 * (x + y + 1) by ring]
  field_simp; ring

/-- the loss `1/n + 4 z^2 / (T (T+1) n)` with `T = x + y`, `n = 2 T + 1` -/
noncomputable def loss (z T : ℝ) : ℝ := (1 + 4 * z ^ 2 / (T * (T + 1))) / (2 * T + 1)

lemma id_oe (h : 0 < x + y) :
    (2 * x + 1 - 2 * y) ^ 2 / (2 * x + 1 + 2 * y) =
      (x - y) ^ 2 / (x + y) + (x + 1 - y) ^ 2 / (x + 1 + y)
        - (loss y (x + y) - 1 / (2 * x + 1 + 2 * y)) := by
  unfold loss
  rw [show x + 1 + y = x + y + 1 by ring, show 2 * x + 1 + 2 * y = 2 * (x + y) + 1 by ring]
  have h1 : x + y ≠ 0 := h.ne'
  have h2 : x + y + 1 ≠ 0 := by linarith
  have h3 : 2 * (x + y) + 1 ≠ 0 := by linarith
  field_simp; ring

lemma id_eo (h : 0 < x + y) :
    (2 * x - (2 * y + 1)) ^ 2 / (2 * x + (2 * y + 1)) =
      (x - y) ^ 2 / (x + y) + (x - (y + 1)) ^ 2 / (x + (y + 1))
        - (loss x (x + y) - 1 / (2 * x + (2 * y + 1))) := by
  unfold loss
  rw [show x + (y + 1) = x + y + 1 by ring, show 2 * x + (2 * y + 1) = 2 * (x + y) + 1 by ring]
  have h1 : x + y ≠ 0 := h.ne'
  have h2 : x + y + 1 ≠ 0 := by linarith
  have h3 : 2 * (x + y) + 1 ≠ 0 := by linarith
  field_simp; ring

lemma loss_le {z T c : ℝ} (hT : 0 < T) (h : 4 * z ^ 2 ≤ c * (T * (T + 1))) :
    loss z T ≤ (1 + c) / (2 * T + 1) := by
  unfold loss
  have : 4 * z ^ 2 / (T * (T + 1)) ≤ c := by rw [div_le_iff₀ (by positivity)]; exact h
  gcongr

/-- if `4 z^2 / (T (T+1)) ≤ c` and `(1 + c) u ≤ 2 T + 1`, the loss is at most `1/u` -/
lemma loss_le_inv {z T u c : ℝ} (hT : 0 < T) (hu : 0 < u) (h : 4 * z ^ 2 ≤ c * (T * (T + 1)))
    (h' : (1 + c) * u ≤ 2 * T + 1) : loss z T ≤ 1 / u := by
  refine (loss_le hT h).trans ?_
  rw [div_le_div_iff₀ (by linarith) hu]; linarith

lemma gain_oe (hy : 0 ≤ y) (hxy : y ≤ x) (h : 0 < x + y) :
    loss y (x + y) ≤ 1 / (2 * x + 1) := by
  have hu : 0 < 2 * x + 1 := by linarith
  refine loss_le_inv (c := 2 * y / (2 * x + 1)) h hu ?_ ?_
  · rw [div_mul_eq_mul_div, le_div_iff₀ hu]
    nlinarith [mul_nonneg hy (mul_nonneg (sub_nonneg.2 hxy) (by linarith : 0 ≤ x - y + 1))]
  · field_simp; linarith

lemma gain_eo (hy : 0 ≤ y) (hxy : y + 1 ≤ x) : loss x (x + y) ≤ 1 / (2 * y + 1) := by
  have hu : 0 < 2 * y + 1 := by linarith
  have hx : 0 ≤ x := by linarith
  refine loss_le_inv (c := 2 * x / (2 * y + 1)) (by linarith) hu ?_ ?_
  · rw [div_mul_eq_mul_div, le_div_iff₀ hu]
    nlinarith [mul_nonneg hx (mul_nonneg (by linarith : 0 ≤ x - y) (by linarith : 0 ≤ x - y - 1))]
  · field_simp; linarith

lemma gain_oo (hx : 0 ≤ x) (hy : 0 ≤ y) :
    4 / (2 * x + 1 + (2 * y + 1)) ≤ 1 / (2 * x + 1) + 1 / (2 * y + 1) := by
  rw [div_add_div _ _ (by linarith) (by linarith), div_le_div_iff₀ (by linarith) (by positivity)]
  nlinarith [sq_nonneg (x - y)]

lemma bound_oe (hy : 0 ≤ y) (hxy : y ≤ x) (h : 1 ≤ x + y) :
    4 / (2 * x + 1 + 2 * y) + loss y (x + y) ≤ 4 / (x + 1 + y) := by
  have := loss_le (z := y) (T := x + y) (c := 1) (by linarith) (by nlinarith)
  have e : 4 / (2 * x + 1 + 2 * y) + (1 + 1) / (2 * (x + y) + 1) = 6 / (2 * (x + y) + 1) := by
    rw [show 2 * x + 1 + 2 * y = 2 * (x + y) + 1 by ring, ← add_div]; norm_num
  have : 6 / (2 * (x + y) + 1) ≤ 4 / (x + 1 + y) := by
    rw [div_le_div_iff₀ (by linarith) (by linarith)]; linarith
  linarith

lemma bound_eo2 (hy : 0 ≤ y) (hxy : x = y + 2) :
    4 / (2 * x + (2 * y + 1)) + loss x (x + y) ≤ 4 / (x + y) := by
  have := loss_le (z := x) (T := x + y) (c := 3) (by linarith) (by subst hxy; nlinarith)
  have e : 4 / (2 * x + (2 * y + 1)) + (1 + 3) / (2 * (x + y) + 1) = 8 / (2 * (x + y) + 1) := by
    rw [show 2 * x + (2 * y + 1) = 2 * (x + y) + 1 by ring, ← add_div]; norm_num
  have : 8 / (2 * (x + y) + 1) ≤ 4 / (x + y) := by
    rw [div_le_div_iff₀ (by linarith) (by linarith)]; linarith
  linarith

lemma bound_eo3 (hy : 0 ≤ y) (hxy : y + 3 ≤ x) :
    4 / (2 * x + (2 * y + 1)) + loss x (x + y) ≤ 4 / (x + y) + 4 / (x + (y + 1)) := by
  have := loss_le (z := x) (T := x + y) (c := 4) (by linarith) (by nlinarith)
  have e : 4 / (2 * x + (2 * y + 1)) + (1 + 4) / (2 * (x + y) + 1) = 9 / (2 * (x + y) + 1) := by
    rw [show 2 * x + (2 * y + 1) = 2 * (x + y) + 1 by ring, ← add_div]; norm_num
  have h1 : 8 / (2 * (x + y) + 1) ≤ 4 / (x + y) := by
    rw [div_le_div_iff₀ (by linarith) (by linarith)]; linarith
  have h2 : 1 / (2 * (x + y) + 1) ≤ 4 / (x + (y + 1)) := by
    rw [div_le_div_iff₀ (by linarith) (by linarith)]; linarith
  have h3 : 9 / (2 * (x + y) + 1) = 8 / (2 * (x + y) + 1) + 1 / (2 * (x + y) + 1) := by
    rw [← add_div]; norm_num
  linarith

end real

/-! ### The cost of the maximally balanced tree for the weight `1/n`, `n ≥ s` -/

/-- sum of `1/m` over the vertices with an odd number `m ≥ s` of leaves in the maximally balanced
tree with `n` leaves -/
noncomputable def M (s n : ℕ) : ℝ :=
  if n < s ∨ n < 2 then 0 else M s (n / 2) + M s ((n + 1) / 2) + ((n % 2 : ℕ) : ℝ) / n
termination_by n
decreasing_by all_goals omega

variable {s : ℕ}

lemma M_small {n : ℕ} (h : n < s) : M s n = 0 := by rw [M, if_pos (Or.inl h)]

lemma M_even (x : ℕ) : M s (2 * x) = 2 * M s x := by
  by_cases h : 2 * x < s
  · rw [M_small h, M_small (by omega)]; ring
  · by_cases h2 : x = 0
    · subst h2; rw [Nat.mul_zero, M, if_pos (Or.inr (by norm_num))]; ring
    · rw [M, if_neg (by omega), show 2 * x / 2 = x by omega, show (2 * x + 1) / 2 = x by omega,
        show 2 * x % 2 = 0 by omega]
      simp; ring

/-- the term `1/m` for odd `m ≥ s` -/
noncomputable def g (s m : ℕ) : ℝ := if s ≤ m then 1 / (m : ℝ) else 0

lemma g_nonneg (m : ℕ) : 0 ≤ g s m := by unfold g; split_ifs <;> positivity

lemma M_odd (hs : 3 ≤ s) (x : ℕ) :
    M s (2 * x + 1) = M s x + M s (x + 1) + g s (2 * x + 1) := by
  unfold g
  split_ifs with h
  · rw [M, if_neg (by omega), show (2 * x + 1) / 2 = x by omega,
      show (2 * x + 1 + 1) / 2 = x + 1 by omega, show (2 * x + 1) % 2 = 1 by omega]
    simp
  · rw [M_small (by omega : 2 * x + 1 < s), M_small (by omega : x < s)]
    by_cases h0 : x = 0
    · subst h0; rw [M_small (by omega)]; ring
    · rw [M_small (by omega)]; ring

lemma M_nonneg (n : ℕ) : 0 ≤ M s n := by
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  rw [M]; split_ifs with h
  · exact le_rfl
  · have := IH (n / 2) (by omega); have := IH ((n + 1) / 2) (by omega); positivity

/-- cost of the split `(a,b)` for the weight `1/n` -/
noncomputable def e (a b : ℕ) : ℝ := ((a : ℝ) - b) ^ 2 / (a + b)

/-- (P) and (Q), by a common induction. -/
theorem PQ (hs : 3 ≤ s) : ∀ n a b : ℕ, a + b = n → b ≤ a →
    M s (a + b) ≤ M s a + M s b + e a b ∧
    (b < s → b + 3 ≤ a → M s (a + b) + 4 / ((a : ℝ) + b) ≤ M s a + M s b + e a b) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH =>
  intro a b hn hab
  have Ma := M_nonneg (s := s) a
  have Mb := M_nonneg (s := s) b
  -- if `M (a+b) = 0`, both statements are clear
  have small : M s (a + b) = 0 → M s (a + b) ≤ M s a + M s b + e a b ∧
      (b + 2 ≤ a → M s (a + b) + 4 / ((a : ℝ) + b) ≤ M s a + M s b + e a b) := by
    intro h0
    have : 0 ≤ e a b := by unfold e; positivity
    refine ⟨by linarith, fun h => ?_⟩
    have h' : (b : ℝ) + 2 ≤ a := by exact_mod_cast h
    have : 4 / ((a : ℝ) + b) ≤ e a b := by
      unfold e; gcongr; nlinarith
    linarith
  by_cases hns : n < s
  · have := small (M_small (by omega)); exact ⟨this.1, fun _ h => this.2 (by omega)⟩
  have IP : ∀ x y, x + y < n → y ≤ x → M s (x + y) ≤ M s x + M s y + e x y :=
    fun x y h1 h2 => (IH _ h1 x y rfl h2).1
  -- (Q) for a difference of at least 2, if `y + 1 < s`
  have IQ : ∀ x y, x + y < n → y + 1 < s → y + 2 ≤ x →
      M s (x + y) + 4 / ((x : ℝ) + y) ≤ M s x + M s y + e x y := by
    intro x y h1 h2 h3
    by_cases d : x = y + 2
    · have h0 : M s (x + y) = 0 := by
        rw [show x + y = 2 * (y + 1) by omega, M_even, M_small h2]; ring
      have h4 := M_nonneg (s := s) x
      have h5 := M_nonneg (s := s) y
      have : e x y = 4 / ((x : ℝ) + y) := by unfold e; subst d; push_cast; ring
      linarith
    · exact (IH _ h1 x y rfl (by omega)).2 (by omega) (by omega)
  obtain ⟨x, hx | hx⟩ := Nat.even_or_odd' a <;> obtain ⟨y, hy | hy⟩ := Nat.even_or_odd' b
  · -- even, even
    have hT : (0 : ℝ) < (x : ℝ) + y := by exact_mod_cast (by omega : 0 < x + y)
    have E : M s (a + b) = 2 * M s (x + y) := by
      rw [show a + b = 2 * (x + y) by omega, M_even]
    have Ea : M s a = 2 * M s x := by rw [hx, M_even]
    have Eb : M s b = 2 * M s y := by rw [hy, M_even]
    have Ee : e a b = 2 * e x y := by
      unfold e; rw [hx, hy]; push_cast; exact id_ee hT
    have p := IP x y (by omega) (by omega)
    refine ⟨by linarith, fun h1 h2 => ?_⟩
    have q := IQ x y (by omega) (by omega) (by omega)
    have : 4 / ((a : ℝ) + b) ≤ 4 / ((x : ℝ) + y) := by
      rw [hx, hy]; push_cast; gcongr <;> linarith [(Nat.cast_nonneg x : (0:ℝ) ≤ x),
        (Nat.cast_nonneg y : (0:ℝ) ≤ y)]
    have : 0 < 4 / ((x : ℝ) + y) := by positivity
    linarith
  · -- even, odd
    have hT : (0 : ℝ) < (x : ℝ) + y := by exact_mod_cast (by omega : 0 < x + y)
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    have E : M s (a + b) = M s (x + y) + M s (x + (y + 1)) + 1 / ((a : ℝ) + b) := by
      rw [show a + b = 2 * (x + y) + 1 by omega, M_odd hs, g, if_pos (by omega), hx, hy]
      push_cast; rw [show x + y + 1 = x + (y + 1) by ring]; congr 2; ring
    have Ea : M s a = 2 * M s x := by rw [hx, M_even]
    have Eb := M_odd hs y
    rw [← hy] at Eb
    by_cases d1 : x = y + 1
    · -- the balanced split
      have h1 : x + y = b := by omega
      have h2 : x + (y + 1) = a := by omega
      have h3 : e a b = 1 / ((a : ℝ) + b) := by
        unfold e; rw [show (a : ℝ) = b + 1 by exact_mod_cast (by omega : a = b + 1)]; ring
      rw [h1, h2] at E
      exact ⟨by linarith, fun _ _ => by omega⟩
    have Ee : e a b = e x y + e x (y + 1) - (loss x (x + y) - 1 / ((a : ℝ) + b)) := by
      unfold e; rw [hx, hy]; push_cast; exact id_eo hT
    have p := IP x y (by omega) (by omega)
    have p' := IP x (y + 1) (by omega) (by omega)
    have Q : b < s → M s (a + b) + 4 / ((a : ℝ) + b) ≤ M s a + M s b + e a b := by
      intro h1
      have q := IQ x y (by omega) (by omega) (by omega)
      have hg := g_nonneg (s := s) b
      by_cases d2 : x = y + 2
      · have := bound_eo2 y0 (by exact_mod_cast d2 : (x : ℝ) = y + 2)
        have e1 : (a : ℝ) + b = 2 * x + (2 * y + 1) := by rw [hx, hy]; push_cast; ring
        rw [← e1] at this
        linarith
      · have q' := IQ x (y + 1) (by omega) (by omega) (by omega)
        have := bound_eo3 y0 (by exact_mod_cast (by omega : y + 3 ≤ x) : (y : ℝ) + 3 ≤ x)
        have e1 : (a : ℝ) + b = 2 * x + (2 * y + 1) := by rw [hx, hy]; push_cast; ring
        rw [← e1] at this
        push_cast at q'
        linarith
    refine ⟨?_, fun h1 _ => Q h1⟩
    by_cases h : s ≤ b
    · have := gain_eo y0 (by exact_mod_cast (by omega : y + 1 ≤ x) : (y : ℝ) + 1 ≤ x)
      have hg : g s b = 1 / (2 * (y : ℝ) + 1) := by
        unfold g; rw [if_pos h, hy]; push_cast; rfl
      linarith
    · have := Q (by omega)
      have : 0 ≤ 4 / ((a : ℝ) + b) := by positivity
      linarith
  · -- odd, even
    have hT : (0 : ℝ) < (x : ℝ) + y := by exact_mod_cast (by omega : 0 < x + y)
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    have xy : (y : ℝ) ≤ x := by exact_mod_cast (by omega : y ≤ x)
    have E : M s (a + b) = M s (x + y) + M s (x + 1 + y) + 1 / ((a : ℝ) + b) := by
      rw [show a + b = 2 * (x + y) + 1 by omega, M_odd hs, g, if_pos (by omega), hx, hy]
      push_cast; rw [show x + y + 1 = x + 1 + y by ring]; congr 2; ring
    have Ea := M_odd hs x
    rw [← hx] at Ea
    have Eb : M s b = 2 * M s y := by rw [hy, M_even]
    have Ee : e a b = e x y + e (x + 1) y - (loss y (x + y) - 1 / ((a : ℝ) + b)) := by
      unfold e; rw [hx, hy]; push_cast; exact id_oe hT
    have p := IP x y (by omega) (by omega)
    have p' := IP (x + 1) y (by omega) (by omega)
    have Q : b < s → y + 1 ≤ x → M s (a + b) + 4 / ((a : ℝ) + b) ≤ M s a + M s b + e a b := by
      intro h1 h2
      have q := IQ (x + 1) y (by omega) (by omega) (by omega)
      have hg := g_nonneg (s := s) a
      have := bound_oe y0 xy (by exact_mod_cast (by omega : 1 ≤ x + y))
      have e1 : (a : ℝ) + b = 2 * x + 1 + 2 * y := by rw [hx, hy]; push_cast; ring
      rw [← e1] at this
      push_cast at q
      linarith
    refine ⟨?_, fun h1 h2 => Q h1 (by omega)⟩
    by_cases h : s ≤ a
    · have := gain_oe y0 xy hT
      have hg : g s a = 1 / (2 * (x : ℝ) + 1) := by
        unfold g; rw [if_pos h, hx]; push_cast; rfl
      linarith
    · by_cases d : x = y
      · have h1 : x + y = b := by omega
        have h2 : x + 1 + y = a := by omega
        have h3 : e a b = 1 / ((a : ℝ) + b) := by
          unfold e; rw [show (a : ℝ) = b + 1 by exact_mod_cast (by omega : a = b + 1)]; ring
        rw [h1, h2] at E
        linarith
      · have := Q (by omega) (by omega)
        have : 0 ≤ 4 / ((a : ℝ) + b) := by positivity
        linarith
  · -- odd, odd
    have x0 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
    have y0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
    have E : M s (a + b) = 2 * M s (x + 1 + y) := by
      rw [show a + b = 2 * (x + 1 + y) by omega, M_even]
    by_cases d : x = y
    · have h1 : x + 1 + y = a := by omega
      have h2 : b = a := by omega
      have : 0 ≤ e a b := by unfold e; positivity
      rw [h1] at E
      refine ⟨by rw [E, h2]; rw [h2] at this; linarith, fun _ _ => by omega⟩
    have Ea := M_odd hs x
    have Eb := M_odd hs y
    rw [← hx] at Ea; rw [← hy] at Eb
    have e1 : (a : ℝ) + b = 2 * x + 1 + (2 * y + 1) := by rw [hx, hy]; push_cast; ring
    have Ee : e a b = e (x + 1) y + e x (y + 1) - 4 / ((a : ℝ) + b) := by
      rw [e1]; unfold e; rw [hx, hy]; push_cast; exact id_oo (by linarith)
    have p := IP (x + 1) y (by omega) (by omega)
    have p' := IP x (y + 1) (by omega) (by omega)
    rw [show x + (y + 1) = x + 1 + y by ring] at p'
    have Q : b < s → y + 2 ≤ x → M s (a + b) + 4 / ((a : ℝ) + b) ≤ M s a + M s b + e a b := by
      intro h1 h2
      have q := IQ (x + 1) y (by omega) (by omega) (by omega)
      have hg := g_nonneg (s := s) a
      have hg' := g_nonneg (s := s) b
      have : 4 / (((x + 1 : ℕ) : ℝ) + y) = 2 * (4 / ((a : ℝ) + b)) := by
        rw [e1, show 2 * (x : ℝ) + 1 + (2 * y + 1) = 2 * (((x + 1 : ℕ) : ℝ) + y) by push_cast; ring]
        have : ((x + 1 : ℕ) : ℝ) + y ≠ 0 := by push_cast; linarith
        field_simp
      linarith
    refine ⟨?_, fun h1 h2 => ?_⟩
    · by_cases h : s ≤ b
      · have := gain_oo x0 y0
        have hg : g s a = 1 / (2 * (x : ℝ) + 1) := by
          unfold g; rw [if_pos (by omega), hx]; push_cast; rfl
        have hg' : g s b = 1 / (2 * (y : ℝ) + 1) := by
          unfold g; rw [if_pos h, hy]; push_cast; rfl
        rw [← e1] at this
        linarith
      · by_cases d2 : x = y + 1
        · refine (small ?_).1
          rw [E, show x + 1 + y = 2 * (y + 1) by omega, M_even, M_small (by omega)]; ring
        · have := Q (by omega) (by omega)
          have : 0 ≤ 4 / ((a : ℝ) + b) := by positivity
          linarith
    · by_cases d2 : x = y + 1
      · omega
      · exact Q h1 (by omega)

/-! ### Trees -/

/-- Rooted binary trees (ordered; the order of the two children does not matter below). -/
inductive BT where
  | leaf : BT
  | node : BT → BT → BT

namespace BT

/-- number of leaves -/
def n : BT → ℕ
  | leaf => 1
  | node l r => l.n + r.n

lemma n_pos : ∀ t : BT, 1 ≤ t.n
  | leaf => le_rfl
  | node l r => by have := n_pos l; simp only [n]; omega

/-- `|a - b|` -/
def dif (a b : ℕ) : ℕ := (a - b) + (b - a)

/-- `∑_v h(|a_v - b_v|, n_v)` over the inner vertices `v` -/
noncomputable def cost (h : ℕ → ℕ → ℝ) : BT → ℝ
  | leaf => 0
  | node l r => cost h l + cost h r + h (dif l.n r.n) (l.n + r.n)

/-- maximally balanced: the two sides of every inner vertex differ by at most one leaf -/
def IsMB : BT → Prop
  | leaf => True
  | node l r => IsMB l ∧ IsMB r ∧ dif l.n r.n ≤ 1

/-- equality of trees up to exchanging the two children at inner vertices -/
inductive Iso : BT → BT → Prop
  | leaf : Iso leaf leaf
  | node {l r l' r' : BT} : Iso l l' → Iso r r' → Iso (node l r) (node l' r')
  | swap {l r l' r' : BT} : Iso l r' → Iso r l' → Iso (node l r) (node l' r')

/-- `∑ (a_v - b_v)^2 / n_v` over the inner vertices with `n_v ≥ s` -/
noncomputable def ci (s : ℕ) : BT → ℝ
  | leaf => 0
  | node l r => ci s l + ci s r +
      if s ≤ l.n + r.n then (dif l.n r.n : ℝ) ^ 2 / ((l.n + r.n : ℕ) : ℝ) else 0

lemma dif_sq (a b : ℕ) : ((dif a b : ℕ) : ℝ) ^ 2 = ((a : ℝ) - b) ^ 2 := by
  unfold dif
  rcases le_total a b with h | h
  · rw [Nat.sub_eq_zero_of_le h, zero_add, Nat.cast_sub h]; ring
  · rw [Nat.sub_eq_zero_of_le h, add_zero, Nat.cast_sub h]

theorem le_ci (hs : 3 ≤ s) : ∀ t : BT, M s t.n ≤ ci s t
  | leaf => by simp only [n, ci]; rw [M_small (by omega)]
  | node l r => by
    have h1 := le_ci hs l; have h2 := le_ci hs r
    simp only [n, ci]
    split_ifs with c
    · rw [dif_sq]; push_cast
      rcases le_total r.n l.n with d | d
      · have := (PQ hs _ l.n r.n rfl d).1; unfold e at this; linarith
      · have := (PQ hs _ r.n l.n rfl d).1
        unfold e at this
        rw [add_comm r.n l.n, add_comm (r.n : ℝ) l.n,
          show ((r.n : ℝ) - l.n) ^ 2 = ((l.n : ℝ) - r.n) ^ 2 by ring] at this
        linarith
    · have := M_nonneg (s := s) l.n; have := M_nonneg (s := s) r.n
      rw [M_small (by omega)]; linarith

theorem ci_mb (hs : 3 ≤ s) : ∀ t : BT, IsMB t → ci s t = M s t.n
  | leaf, _ => by simp only [n, ci]; rw [M_small (by omega)]
  | node l r, ⟨h1, h2, h3⟩ => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n, ci]; rw [ci_mb hs l h1, ci_mb hs r h2]
    split_ifs with c
    · rw [M.eq_1 s (l.n + r.n), if_neg (by omega)]
      have hd : ((dif l.n r.n : ℕ) : ℝ) ^ 2 = (((l.n + r.n) % 2 : ℕ) : ℝ) := by
        have : dif l.n r.n = (l.n + r.n) % 2 := by unfold dif at *; omega
        rw [this]
        rcases Nat.mod_two_eq_zero_or_one (l.n + r.n) with k | k <;> simp [k]
      rw [hd]
      unfold dif at h3
      have : (l.n = (l.n + r.n) / 2 ∧ r.n = (l.n + r.n + 1) / 2) ∨
          (r.n = (l.n + r.n) / 2 ∧ l.n = (l.n + r.n + 1) / 2) := by omega
      rcases this with ⟨e1, e2⟩ | ⟨e1, e2⟩ <;> rw [← e1, ← e2] <;> ring
    · rw [M_small (by omega : l.n < s), M_small (by omega : r.n < s), M_small (by omega)]; ring

/-- A tree that is not maximally balanced is worse for some threshold `s` with `4 ≤ s`. -/
theorem lt_ci : ∀ t : BT, ¬ IsMB t → ∃ s, 4 ≤ s ∧ s ≤ t.n ∧ M s t.n < ci s t
  | leaf, h => absurd trivial h
  | node l r, h => by
    have p1 := n_pos l; have p2 := n_pos r
    -- a strict inequality in one part is kept
    have key : ∀ s, 4 ≤ s → s ≤ l.n + r.n → M s l.n + M s r.n < ci s l + ci s r →
        M s (node l r).n < ci s (node l r) := by
      intro s s4 hs hlt
      simp only [n, ci]
      rw [if_pos hs, dif_sq]; push_cast
      rcases le_total r.n l.n with d | d
      · have := (PQ (s := s) (by omega) _ l.n r.n rfl d).1; unfold e at this; linarith
      · have := (PQ (s := s) (by omega) _ r.n l.n rfl d).1
        unfold e at this
        rw [add_comm r.n l.n, add_comm (r.n : ℝ) l.n,
          show ((r.n : ℝ) - l.n) ^ 2 = ((l.n : ℝ) - r.n) ^ 2 by ring] at this
        linarith
    by_cases h1 : IsMB l
    · by_cases h2 : IsMB r
      · have h3 : 2 ≤ dif l.n r.n := by
          by_contra c; exact h ⟨h1, h2, by omega⟩
        have h4 : 4 ≤ l.n + r.n := by unfold dif at h3; omega
        refine ⟨l.n + r.n, h4, le_rfl, ?_⟩
        simp only [n, ci]
        rw [ci_mb (by omega) l h1, ci_mb (by omega) r h2, if_pos le_rfl,
          M_small (by omega : l.n < l.n + r.n), M_small (by omega : r.n < l.n + r.n),
          M.eq_1 (l.n + r.n) (l.n + r.n), if_neg (by omega),
          M_small (by omega : (l.n + r.n) / 2 < l.n + r.n),
          M_small (by omega : (l.n + r.n + 1) / 2 < l.n + r.n)]
        have h5 : (0 : ℝ) < ((l.n + r.n : ℕ) : ℝ) := by exact_mod_cast (by omega)
        have h6 : (((l.n + r.n) % 2 : ℕ) : ℝ) ≤ 1 := by
          exact_mod_cast (by omega : (l.n + r.n) % 2 ≤ 1)
        have h7 : (2 : ℝ) ≤ (dif l.n r.n : ℕ) := by exact_mod_cast h3
        have h8 : (((l.n + r.n) % 2 : ℕ) : ℝ) / ((l.n + r.n : ℕ) : ℝ) <
            (dif l.n r.n : ℝ) ^ 2 / ((l.n + r.n : ℕ) : ℝ) :=
          div_lt_div_of_pos_right (by nlinarith) h5
        linarith
      · obtain ⟨s, s4, hs, hlt⟩ := lt_ci r h2
        exact ⟨s, s4, by simp only [n]; omega,
          key s s4 (by omega) (by have := le_ci (s := s) (by omega) l; linarith)⟩
    · obtain ⟨s, s4, hs, hlt⟩ := lt_ci l h1
      exact ⟨s, s4, by simp only [n]; omega,
        key s s4 (by omega) (by have := le_ci (s := s) (by omega) r; linarith)⟩

/-! ### From thresholds to weights with `j w(j)` nondecreasing -/

/-- the coefficients of `w` with respect to the thresholds -/
def co (w : ℕ → ℝ) (s : ℕ) : ℝ := if s = 3 then w 3 else w s - w (s - 1)

lemma sum_co (w : ℕ → ℝ) {j : ℕ} (h : 3 ≤ j) : ∑ s ∈ Finset.Ico 3 (j + 1), co w s = w j := by
  induction j, h using Nat.le_induction with
  | base => simp [co]
  | succ j h ih => rw [Finset.sum_Ico_succ_top (by omega), ih, co, if_neg (by omega)]; simp

lemma sum_co' (w : ℕ → ℝ) {j N : ℕ} (h : 3 ≤ j) (hN : j ≤ N) :
    ∑ s ∈ Finset.Ico 3 (N + 1), co w s * (if s ≤ j then 1 else 0) = w j := by
  rw [← sum_co w h]
  symm
  apply Finset.sum_subset_zero_on_sdiff (Finset.Ico_subset_Ico_right (by omega))
  · intro x hx
    simp only [Finset.mem_sdiff, Finset.mem_Ico] at hx
    rw [if_neg (by omega), mul_zero]
  · intro x hx
    simp only [Finset.mem_Ico] at hx
    rw [if_pos (by omega), mul_one]

lemma cost_eq_sum (w : ℕ → ℝ) (N : ℕ) : ∀ t : BT, t.n ≤ N →
    cost (fun d j => (d : ℝ) ^ 2 * w j) t =
      ∑ s ∈ Finset.Ico 3 (N + 1), co (fun j => j * w j) s * ci s t
  | leaf, _ => by simp [cost, ci]
  | node l r, H => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at H
    simp only [cost, ci]
    rw [cost_eq_sum w N l (by omega), cost_eq_sum w N r (by omega), ← Finset.sum_add_distrib]
    by_cases c : 3 ≤ l.n + r.n
    · have h0 : ((l.n + r.n : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (by omega : l.n + r.n ≠ 0)
      have h1 : (dif l.n r.n : ℝ) ^ 2 * w (l.n + r.n) =
          (dif l.n r.n : ℝ) ^ 2 / ((l.n + r.n : ℕ) : ℝ) *
            (((l.n + r.n : ℕ) : ℝ) * w (l.n + r.n)) := by field_simp
      rw [h1, ← sum_co' (fun j => (j : ℝ) * w j) c H, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      split_ifs <;> ring
    · have e : dif l.n r.n = 0 := by unfold dif; omega
      rw [e]; simp only [Nat.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
        zero_mul, add_zero, zero_div, ite_self]
      refine Finset.sum_congr rfl (fun s _ => ?_)
      ring

variable {N : ℕ}

lemma co_nonneg {u : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ u 3)
    (mono : ∀ j, 3 ≤ j → j + 1 ≤ N → u j ≤ u (j + 1)) {s : ℕ} (hs : s ∈ Finset.Ico 3 (N + 1)) :
    0 ≤ co u s := by
  obtain ⟨s1, s2⟩ := Finset.mem_Ico.1 hs
  unfold co; split_ifs with c
  · exact h0 (by omega)
  · have := mono (s - 1) (by omega) (by omega)
    rw [show s - 1 + 1 = s by omega] at this; linarith

/-- **Theorem 1.** If `w(3) ≥ 0` and `j w(j)` is nondecreasing on `{3,…,N}`, the maximally balanced
tree has the least `∑ (a_v - b_v)^2 w(n_v)` among the trees with `N` leaves. -/
theorem thm1 {w : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ w 3)
    (mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → j * w j ≤ (j + 1 : ℕ) * w (j + 1)) {g t : BT}
    (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost (fun d j => (d : ℝ) ^ 2 * w j) g ≤ cost (fun d j => (d : ℝ) ^ 2 * w j) t := by
  rw [cost_eq_sum w N g gN.le, cost_eq_sum w N t tN.le]
  refine Finset.sum_le_sum (fun s hs => mul_le_mul_of_nonneg_left ?_
    (co_nonneg (u := fun j => j * w j) (fun h => by have := h0 h; positivity) mono hs))
  have := le_ci (Finset.mem_Ico.1 hs).1 t
  rwa [tN, ← gN, ← ci_mb (Finset.mem_Ico.1 hs).1 g hg] at this

theorem mb_iso : ∀ g t : BT, IsMB g → IsMB t → t.n = g.n → Iso g t
  | leaf, leaf, _, _, _ => Iso.leaf
  | leaf, node l r, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, leaf, _, _, e => by
    have := n_pos l; have := n_pos r; simp only [n] at e; omega
  | node l r, node l' r', ⟨g1, g2, g3⟩, ⟨t1, t2, t3⟩, e => by
    simp only [n] at e
    unfold dif at g3 t3
    have : (l'.n = l.n ∧ r'.n = r.n) ∨ (r'.n = l.n ∧ l'.n = r.n) := by omega
    rcases this with ⟨a, b⟩ | ⟨a, b⟩
    · exact Iso.node (mb_iso l l' g1 t1 a) (mb_iso r r' g2 t2 b)
    · exact Iso.swap (mb_iso l r' g1 t2 a) (mb_iso r l' g2 t1 b)

theorem exists_mb (m : ℕ) (hm : 1 ≤ m) : ∃ t : BT, t.n = m ∧ IsMB t := by
  induction m using Nat.strong_induction_on with
  | _ m IH =>
  by_cases h1 : m = 1
  · exact ⟨leaf, h1.symm, trivial⟩
  · obtain ⟨t1, e1, g1⟩ := IH (m / 2) (by omega) (by omega)
    obtain ⟨t2, e2, g2⟩ := IH ((m + 1) / 2) (by omega) (by omega)
    exact ⟨node t1 t2, by simp only [n]; omega, g1, g2, by unfold dif; omega⟩

lemma Iso.mb {g t : BT} (i : Iso g t) : g.n = t.n ∧ (IsMB g → IsMB t) := by
  induction i with
  | leaf => exact ⟨rfl, fun _ => trivial⟩
  | node _ _ i1 i2 =>
    refine ⟨by simp only [n]; rw [i1.1, i2.1], fun ⟨a, b, c⟩ => ⟨i1.2 a, i2.2 b, ?_⟩⟩
    rw [← i1.1, ← i2.1]; exact c
  | swap _ _ i1 i2 =>
    refine ⟨by simp only [n]; rw [i1.1, i2.1, add_comm], fun ⟨a, b, c⟩ => ⟨i2.2 b, i1.2 a, ?_⟩⟩
    rw [← i1.1, ← i2.1]; unfold dif at *; omega

/-- **Theorem 1**, uniqueness: if `j w(j)` is strictly increasing on `{3,…,N}`, only the maximally
balanced tree has the least cost (up to exchanging children). -/
theorem thm1_unique {w : ℕ → ℝ} (h0 : 3 ≤ N → 0 ≤ w 3)
    (mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → j * w j < (j + 1 : ℕ) * w (j + 1)) {g t : BT}
    (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost (fun d j => (d : ℝ) ^ 2 * w j) t = cost (fun d j => (d : ℝ) ^ 2 * w j) g ↔ Iso g t := by
  have mono' : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → j * w j ≤ (j + 1 : ℕ) * w (j + 1) :=
    fun j a b => (mono j a b).le
  constructor
  · intro q
    refine mb_iso g t hg ?_ (by omega)
    by_contra c
    obtain ⟨s, s4, hs, hlt⟩ := lt_ci t c
    have : cost (fun d j => (d : ℝ) ^ 2 * w j) g < cost (fun d j => (d : ℝ) ^ 2 * w j) t := by
      rw [cost_eq_sum w N g gN.le, cost_eq_sum w N t tN.le]
      refine Finset.sum_lt_sum (fun s hs => mul_le_mul_of_nonneg_left ?_
        (co_nonneg (u := fun j => j * w j) (fun h => by have := h0 h; positivity) mono' hs))
        ⟨s, Finset.mem_Ico.2 ⟨by omega, by omega⟩, mul_lt_mul_of_pos_left ?_ ?_⟩
      · have := le_ci (Finset.mem_Ico.1 hs).1 t
        rwa [tN, ← gN, ← ci_mb (Finset.mem_Ico.1 hs).1 g hg] at this
      · rwa [tN, ← gN, ← ci_mb (by omega) g hg] at hlt
      · unfold co; rw [if_neg (by omega)]
        have := mono (s - 1) (by omega) (by omega)
        rw [show s - 1 + 1 = s by omega] at this; linarith
    linarith
  · intro i
    exact le_antisymm (thm1 h0 mono' (i.mb.2 hg) tN gN) (thm1 h0 mono' hg gN tN)

/-! ### General costs -/

/-- hypotheses of Theorem 2 -/
structure Hyp (h : ℕ → ℕ → ℝ) (N : ℕ) : Prop where
  zero : ∀ j, 2 ≤ j → j ≤ N → h 0 j = 0
  nonneg : 3 ≤ N → 0 ≤ h 1 3
  mono : ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → j * h 1 j ≤ (j + 1 : ℕ) * h 1 (j + 1)
  quad : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ 2 * h 1 j ≤ h d j

variable {h : ℕ → ℕ → ℝ}

lemma vertex_le (H : Hyp h N) {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (e : a + b ≤ N) :
    (dif a b : ℝ) ^ 2 * h 1 (a + b) ≤ h (dif a b) (a + b) := by
  rcases Nat.lt_or_ge (dif a b) 2 with c | c
  · interval_cases k : dif a b
    · rw [H.zero _ (by omega) e]; simp
    · simp
  · exact H.quad _ _ c (by unfold dif; omega) e

lemma cost_ge (H : Hyp h N) : ∀ t : BT, t.n ≤ N → cost (fun d j => (d : ℝ) ^ 2 * h 1 j) t ≤ cost h t
  | leaf, _ => le_rfl
  | node l r, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have := cost_ge H l (by omega); have := cost_ge H r (by omega)
    have := vertex_le H p1 p2 e
    simp only [cost]; linarith

lemma cost_mb (H : Hyp h N) : ∀ t : BT, IsMB t → t.n ≤ N →
    cost h t = cost (fun d j => (d : ℝ) ^ 2 * h 1 j) t
  | leaf, _, _ => rfl
  | node l r, ⟨h1, h2, h3⟩, e => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    simp only [cost]
    rw [cost_mb H l h1 (by omega), cost_mb H r h2 (by omega)]
    interval_cases k : dif l.n r.n
    · rw [H.zero _ (by omega) e]; simp
    · simp

/-- **Theorem 2.** Costs `h(|a_v - b_v|, n_v)`. -/
theorem thm2 (H : Hyp h N) {g t : BT} (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost h g ≤ cost h t := by
  rw [cost_mb H g hg gN.le]
  exact (thm1 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN).trans (cost_ge H t tN.le)

lemma mb_of_eq (H : Hyp h N) (S : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ 2 * h 1 j < h d j) :
    ∀ t : BT, t.n ≤ N → cost h t = cost (fun d j => (d : ℝ) ^ 2 * h 1 j) t → IsMB t
  | leaf, _, _ => trivial
  | node l r, e, q => by
    have p1 := n_pos l; have p2 := n_pos r
    simp only [n] at e
    have a1 := cost_ge H l (by omega); have a2 := cost_ge H r (by omega)
    have a3 := vertex_le H p1 p2 e
    simp only [cost] at q
    refine ⟨mb_of_eq H S l (by omega) (by linarith), mb_of_eq H S r (by omega) (by linarith), ?_⟩
    by_contra c
    have := S (dif l.n r.n) (l.n + r.n) (by omega) (by unfold dif; omega) e
    linarith

/-- **Theorem 2**, uniqueness: if `h(d,n) > d^2 h(1,n)` for `d ≥ 2`, only the maximally balanced tree
has the least cost (up to exchanging children). -/
theorem thm2_unique (H : Hyp h N) (S : ∀ d j : ℕ, 2 ≤ d → d + 2 ≤ j → j ≤ N → (d : ℝ) ^ 2 * h 1 j < h d j)
    {g t : BT} (hg : IsMB g) (gN : g.n = N) (tN : t.n = N) :
    cost h t = cost h g ↔ Iso g t := by
  constructor
  · intro e
    refine mb_iso g t hg (mb_of_eq H S t tN.le (le_antisymm ?_ (cost_ge H t tN.le))) (by omega)
    rw [e, cost_mb H g hg gN.le]
    exact thm1 (w := fun j => h 1 j) H.nonneg H.mono hg gN tN
  · intro i
    exact le_antisymm (thm2 H (i.mb.2 hg) tN gN) (thm2 H hg gN tN)

end BT

-- `w = 1`: the quadratic Colless index
example (N : ℕ) : (3 ≤ N → (0 : ℝ) ≤ 1) ∧
    ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → (j : ℝ) * 1 < (j + 1 : ℕ) * 1 :=
  ⟨fun _ => zero_le_one, fun j _ _ => by push_cast; linarith⟩

-- `w(j) = 1/j` satisfies the hypotheses of Theorem 1
example (N : ℕ) : (3 ≤ N → (0 : ℝ) ≤ 1 / (3 : ℕ)) ∧
    ∀ j : ℕ, 3 ≤ j → j + 1 ≤ N → (j : ℝ) * (1 / j) ≤ (j + 1 : ℕ) * (1 / (j + 1 : ℕ)) := by
  refine ⟨fun _ => by positivity, fun j h _ => ?_⟩
  have h1 : (j : ℝ) ≠ 0 := by exact_mod_cast (by omega : j ≠ 0)
  have h2 : ((j + 1 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (by omega : j + 1 ≠ 0)
  rw [mul_one_div_cancel h1, mul_one_div_cancel h2]

end SqBal

#print axioms SqBal.BT.thm1
#print axioms SqBal.BT.thm1_unique
#print axioms SqBal.BT.thm2
#print axioms SqBal.BT.thm2_unique
#print axioms SqBal.BT.exists_mb
