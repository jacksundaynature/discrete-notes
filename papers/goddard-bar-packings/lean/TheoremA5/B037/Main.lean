import B037.Sum
import B037.Tables

/-!
# Theorem A (b) for `m ≥ 5` (AMR-2026-037, Section 6)

`bound_main`: for a maximal packing `P : Packing m m` with `m ≥ 5`, every square of `N × N` cells contains at least
`2m/(m²+1) N² - 2864 N` covered cells. The proof adds the values `f ≥ 0` of all steps of the strips of `P` and of its
transpose in the square (Proposition 6, given as the hypothesis `Cert`, which `prop6_cert` proves in `Final.lean`), and
evaluates the three parts of `f` with `gam_sum`
(the costs), `phi_tr` (the table `φ`) and the telescoping of the table `Φ`.
-/

set_option maxRecDepth 100000

namespace Bars037B

open Finset

theorem pay_bounds {M : ℕ} {w : Row} (hM : 2 ≤ M) (h : w.ok M) : -2 * (M : ℤ) ≤ w.pay ∧ w.pay ≤ 2 * M := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, hn⟩ := h
  simp only [rowState, afterBar] at hs hn ⊢
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc, hp, rfl⟩
  · by_cases hv1 : 1 ≤ v
    · simp [rowNext, hv1] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        omega
    · simp [rowNext, hv1] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        omega
  · have hv1 : 1 ≤ M - 1 := by omega
    simp [rowNext, hv1] at hn
    rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
      omega
  · simp [rowNext] at hn
    obtain ⟨-, -, rfl⟩ := hn
    omega
  · simp [rowNext] at hn
    obtain ⟨-, -, rfl⟩ := hn
    omega
  · simp [rowNext] at hn
    obtain ⟨-, -, rfl⟩ := hn
    omega
  · simp [rowNext] at hn
    rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
      omega
  · rcases hc with rfl | rfl | rfl <;>
    · simp [rowNext] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        omega

/-- Proposition 6 for all `m ≥ 5`: the statement of `prop6_cert`. -/
def Cert : Prop := ∀ M (e : Step), 4 ≤ M → e.ok M → ∃ v, e.fv Ft Pt 20000 2 M = some v ∧ 0 ≤ v

section Main

open Classical

variable {m : ℕ} (P : Packing m m)

/-- The pattern of `3 × 3` types with the centre `(r, c)`. -/
noncomputable def patC (r c : ℤ) : List ℕ :=
  [ty P (r - 1) (c - 1), ty P (r - 1) c, ty P (r - 1) (c + 1), ty P r (c - 1), ty P r c, ty P r (c + 1),
    ty P (r + 1) (c - 1), ty P (r + 1) c, ty P (r + 1) (c + 1)]

noncomputable def phiP (r c : ℤ) : ℤ := phi Pt (m - 1) (patC P r c)

/-- `Φ` of the state of the strip of the rows `r, r + 1, r + 2` at the column `c`. -/
noncomputable def PhiS (r c : ℤ) : ℤ :=
  (pot Ft 2 (m - 1) (ty P r (c - 1)) (ty P (r + 1) (c - 1)) (ty P (r + 2) (c - 1)) (ty P r c) (ty P (r + 1) c)
    (ty P (r + 2) c) (clk P r c) (clk P (r + 1) c) (clk P (r + 2) c)).getD 0

/-- The cost of the step at `(r, c)`. -/
noncomputable def costP (r c : ℤ) : ℤ := gam P r c + gam P (r + 1) c + gam P (r + 2) c

/-- The value `f` of the step at `(r, c)`. -/
noncomputable def fP (r c : ℤ) : ℤ := 20000 * costP P r c + phiP P (r + 1) c + (PhiS P r c - PhiS P r (c + 1))

variable {P}

theorem patC_pat (r c : ℤ) : Pat (patC P r c) :=
  ⟨_, _, _, _, _, _, _, _, _, rfl, ty_lt _ _, ty_lt _ _, ty_lt _ _, ty_lt _ _, ty_lt _ _, ty_lt _ _, ty_lt _ _,
    ty_lt _ _, ty_lt _ _⟩

theorem patC_transpose (r c : ℤ) : patC P.transpose r c = trP (patC P c r) := by
  simp only [patC, trP, ty_transpose]

theorem phiP_transpose (r c : ℤ) : phiP P.transpose r c = - phiP P c r := by
  unfold phiP; rw [patC_transpose, phi_tr _ (patC_pat c r)]

theorem clk_le (r c : ℤ) : (clk P r c).getD 0 ≤ m - 1 := by
  unfold clk; split_ifs <;> simp only [Option.getD_some, Option.getD_none] <;> omega

theorem PhiS_bound (hm : 5 ≤ m) (r c : ℤ) : -(60688684 * ((m - 1 : ℕ) : ℤ)) ≤ PhiS P r c ∧
    PhiS P r c ≤ 60688684 * ((m - 1 : ℕ) : ℤ) := by
  have h := pot_bound (K := 2) (M := m - 1) (p0 := ty P r (c - 1)) (p1 := ty P (r + 1) (c - 1))
    (p2 := ty P (r + 2) (c - 1)) (c0 := ty P r c) (c1 := ty P (r + 1) c) (c2 := ty P (r + 2) c) (by omega)
    (clk_le (P := P) r c) (clk_le (P := P) (r + 1) c) (clk_le (P := P) (r + 2) c)
  unfold PhiS
  exact abs_le.1 (by linarith)

theorem phiP_bound (hm : 5 ≤ m) (r c : ℤ) : -(99487401 * ((m - 1 : ℕ) : ℤ)) ≤ 4 * phiP P r c ∧
    4 * phiP P r c ≤ 99487401 * ((m - 1 : ℕ) : ℤ) := by
  have h := phi_bound (M := m - 1) (by omega) (patC P r c)
  unfold phiP
  refine abs_le.1 ?_
  rw [abs_mul]
  simpa using h

theorem gam_bound (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) : -2 * ((m - 1 : ℕ) : ℤ) ≤ gam P r c ∧
    gam P r c ≤ 2 * ((m - 1 : ℕ) : ℤ) :=
  pay_bounds (by omega) (rowAt_ok hP hm r c)

/-- Proposition 6 at every position of the plane. -/
theorem fP_nonneg (hC : Cert) (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) : 0 ≤ fP P r c := by
  unfold Cert at hC
  obtain ⟨v, hv, h0⟩ := hC (m - 1) (stepAt P r c) (by omega) (stepAt_ok hP hm r c)
  have e1 : PhiS P r (c + 1) = (pot Ft 2 (m - 1) (ty P r c) (ty P (r + 1) c) (ty P (r + 2) c) (ty P r (c + 1))
      (ty P (r + 1) (c + 1)) (ty P (r + 2) (c + 1)) (clk P r (c + 1)) (clk P (r + 1) (c + 1))
      (clk P (r + 2) (c + 1))).getD 0 := by
    simp only [PhiS, add_sub_cancel_right]
  have e2 : patC P (r + 1) c = [ty P r (c - 1), ty P r c, ty P r (c + 1), ty P (r + 1) (c - 1), ty P (r + 1) c,
      ty P (r + 1) (c + 1), ty P (r + 2) (c - 1), ty P (r + 2) c, ty P (r + 2) (c + 1)] := by
    simp only [patC, add_sub_cancel_right, add_assoc, show (1 : ℤ) + 1 = 2 by norm_num]
  unfold fP phiP costP gam
  rw [e1, e2]
  unfold PhiS
  simp only [Step.fv, fval, stepAt, rowAt] at hv
  revert hv
  generalize pot Ft 2 (m - 1) (ty P r (c - 1)) (ty P (r + 1) (c - 1)) (ty P (r + 2) (c - 1)) (ty P r c)
    (ty P (r + 1) c) (ty P (r + 2) c) (clk P r c) (clk P (r + 1) c) (clk P (r + 2) c) = A
  generalize pot Ft 2 (m - 1) (ty P r c) (ty P (r + 1) c) (ty P (r + 2) c) (ty P r (c + 1))
      (ty P (r + 1) (c + 1)) (ty P (r + 2) (c + 1)) (clk P r (c + 1)) (clk P (r + 1) (c + 1))
      (clk P (r + 2) (c + 1)) = B
  intro hv
  rcases A with _ | a <;> rcases B with _ | b <;> simp at hv
  subst hv
  simp only [Option.getD_some]
  simp only [rowAt]
  linarith

variable {r0 c0 : ℤ} {N : ℕ}

/-- The sum of the costs over a square, compared with three times the sum of `γ`. -/
theorem cost_sum (hP : P.IsMaximal) (hm : 5 ≤ m) :
    |S r0 c0 N (costP P) - 3 * S r0 c0 N (gam P)| ≤ 12 * ((m - 1 : ℕ) : ℤ) * N := by
  have hb := gam_bound hP hm
  have E1 := S_down_range (r0 := r0) (c0 := c0) (N := N) (f := gam P) hb
  have E2 := S_down_range (r0 := r0) (c0 := c0) (N := N) (f := fun r c => gam P (r + 1) c)
    (fun r c => hb (r + 1) c)
  have e : S r0 c0 N (costP P) = S r0 c0 N (gam P) + S r0 c0 N (fun r c => gam P (r + 1) c) +
      S r0 c0 N (fun r c => gam P (r + 1 + 1) c) := by
    unfold costP
    rw [← S_add, ← S_add]
    exact S_congr fun r c => by rw [add_assoc r 1 1]; norm_num
  rw [e]
  rw [abs_le] at E1 E2 ⊢
  constructor <;> nlinarith [E1.1, E1.2, E2.1, E2.2]

/-- The table `φ` over a square and the transposed square. -/
theorem phi_sum (hm : 5 ≤ m) :
    |4 * (S r0 c0 N (fun r c => phiP P (r + 1) c) + S c0 r0 N (fun r c => phiP P.transpose (r + 1) c))| ≤
      4 * 99487401 * ((m - 1 : ℕ) : ℤ) * N := by
  have e : S c0 r0 N (fun r c => phiP P.transpose (r + 1) c) = - S r0 c0 N (fun r c => phiP P r (c + 1)) := by
    rw [← S_neg, ← S_swap]
    exact S_congr fun r c => phiP_transpose _ _
  rw [e]
  have E1 := S_down_range (r0 := r0) (c0 := c0) (N := N) (f := fun r c => 4 * phiP P r c) (phiP_bound hm)
  have E2 := S_right_range (r0 := r0) (c0 := c0) (N := N) (f := fun r c => 4 * phiP P r c) (phiP_bound hm)
  beta_reduce at E1 E2
  have m1 : S r0 c0 N (fun r c => 4 * phiP P (r + 1) c) = 4 * S r0 c0 N (fun r c => phiP P (r + 1) c) := S_mul _ _
  have m2 : S r0 c0 N (fun r c => 4 * phiP P r (c + 1)) = 4 * S r0 c0 N (fun r c => phiP P r (c + 1)) := S_mul _ _
  have m3 : S r0 c0 N (fun r c => 4 * phiP P r c) = 4 * S r0 c0 N (fun r c => phiP P r c) := S_mul _ _
  rw [m1, m3] at E1
  rw [m2, m3] at E2
  rw [abs_le] at E1 E2 ⊢
  constructor <;> nlinarith [E1.1, E1.2, E2.1, E2.2]

/-- The table `Φ` telescopes in every strip. -/
theorem Phi_sum (hm : 5 ≤ m) :
    |S r0 c0 N (fun r c => PhiS P r c - PhiS P r (c + 1))| ≤ 2 * 60688684 * ((m - 1 : ℕ) : ℤ) * N := by
  have E := S_right_range (r0 := r0) (c0 := c0) (N := N) (f := PhiS P) (PhiS_bound hm)
  rw [S_sub]
  rw [abs_le] at E ⊢
  constructor <;> nlinarith [E.1, E.2]

/-- The cells of the three kinds. -/
theorem vhe_sum (r c : ℤ) : vI P r c + hI P r c + eI P r c = 1 := by
  have := ty_lt (P := P) r c
  unfold vI hI eI
  generalize ty P r c = t at this ⊢
  interval_cases t <;> simp

theorem cov_vh (r c : ℤ) : (if P.covered (r, c) then (1 : ℤ) else 0) = vI P r c + hI P r c := by
  have h := ty_ne_zero_iff (P := P) r c
  have := ty_lt (P := P) r c
  unfold vI hI
  by_cases hc : P.covered (r, c)
  · rw [if_pos hc]
    have h0 := h.2 hc
    generalize ty P r c = t at this h0 ⊢
    interval_cases t <;> simp_all
  · rw [if_neg hc]
    have h0 : ty P r c = 0 := by by_contra h'; exact hc (h.1 h')
    rw [h0]; simp

theorem vI_transpose (r c : ℤ) : vI P.transpose r c = hI P c r := by
  have := ty_lt (P := P) c r
  unfold vI hI; rw [ty_transpose]
  generalize ty P c r = t at this ⊢
  interval_cases t <;> rfl

theorem eI_transpose (r c : ℤ) : eI P.transpose r c = eI P c r := by
  have := ty_lt (P := P) c r
  unfold eI; rw [ty_transpose]
  generalize ty P c r = t at this ⊢
  interval_cases t <;> rfl

/-- **Theorem A (b)** for `m ≥ 5`, in integers: `(m² + 1) X ≥ 2 m N² - 2864 (m² + 1) N`. -/
theorem bound_int (hC : Cert) (hP : P.IsMaximal) (hm : 5 ≤ m) :
    2 * (m : ℤ) * N ^ 2 - 2864 * ((m : ℤ) ^ 2 + 1) * N ≤
      ((m : ℤ) ^ 2 + 1) * S r0 c0 N (fun r c => if P.covered (r, c) then 1 else 0) := by
  have hP' := transpose_maximal P hP
  -- Proposition 6, summed over both squares
  have F1 : 0 ≤ S r0 c0 N (fP P) + S c0 r0 N (fP P.transpose) :=
    add_nonneg (S_nonneg fun r c => fP_nonneg hC hP hm r c) (S_nonneg fun r c => fP_nonneg hC hP' hm r c)
  have eF : ∀ (Q : Packing m m) (a b : ℤ), S a b N (fP Q) = 20000 * S a b N (costP Q) +
      S a b N (fun r c => phiP Q (r + 1) c) + S a b N (fun r c => PhiS Q r c - PhiS Q r (c + 1)) := by
    intro Q a b
    unfold fP
    rw [S_add, S_add, S_mul]
  rw [eF, eF] at F1
  have C1 := cost_sum (r0 := r0) (c0 := c0) (N := N) hP hm
  have C2 := cost_sum (r0 := c0) (c0 := r0) (N := N) hP' hm
  have G1 := gam_sum (r0 := r0) (c0 := c0) (N := N) hP hm
  have G2 := gam_sum (r0 := c0) (c0 := r0) (N := N) hP' hm
  have Ph := phi_sum (P := P) (r0 := r0) (c0 := c0) (N := N) hm
  have T1 := Phi_sum (P := P) (r0 := r0) (c0 := c0) (N := N) hm
  have T2 := Phi_sum (P := P.transpose) (r0 := c0) (c0 := r0) (N := N) hm
  -- the cells
  have eV : S c0 r0 N (vI P.transpose) = S r0 c0 N (hI P) := by
    rw [← S_swap]; exact S_congr fun r c => vI_transpose c r
  have eE : S c0 r0 N (eI P.transpose) = S r0 c0 N (eI P) := by
    rw [← S_swap]; exact S_congr fun r c => eI_transpose c r
  have eX : S r0 c0 N (fun r c => if P.covered (r, c) then 1 else 0) = S r0 c0 N (vI P) + S r0 c0 N (hI P) := by
    rw [← S_add]; exact S_congr fun r c => cov_vh r c
  have eN : S r0 c0 N (vI P) + S r0 c0 N (hI P) + S r0 c0 N (eI P) = N ^ 2 := by
    rw [← S_add, ← S_add, S_congr (fun r c => vhe_sum r c), S_const]; ring
  rw [eV, eE] at G2
  rw [eX]
  have hc : ((m - 1 : ℕ) : ℤ) = (m : ℤ) - 1 := by omega
  rw [hc] at C1 C2 G1 G2 Ph T1 T2
  have hN : (0 : ℤ) ≤ N := by positivity
  have hm0 : (0 : ℤ) ≤ m := by positivity
  rw [abs_le] at C1 C2 G1 G2 Ph T1 T2
  -- multiply by `m`
  have K1 := mul_le_mul_of_nonneg_left F1 hm0
  have KA1 := mul_le_mul_of_nonneg_left C1.2 hm0
  have KA2 := mul_le_mul_of_nonneg_left C2.2 hm0
  have KF := mul_le_mul_of_nonneg_left Ph.2 hm0
  have KT1 := mul_le_mul_of_nonneg_left T1.2 hm0
  have KT2 := mul_le_mul_of_nonneg_left T2.2 hm0
  have KE : (m : ℤ) * (S r0 c0 N (vI P) + S r0 c0 N (hI P) + S r0 c0 N (eI P)) = m * N ^ 2 := by rw [eN]
  have h1 : 0 ≤ (m : ℤ) * N := mul_nonneg hm0 hN
  have h2 : 0 ≤ (m : ℤ) * ((m : ℤ) * N) := mul_nonneg hm0 h1
  linarith [G1.2, G2.2]

end Main

end Bars037B
