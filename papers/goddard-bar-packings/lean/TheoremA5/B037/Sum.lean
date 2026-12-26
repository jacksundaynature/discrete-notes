import B037.Plane

/-!
# From the steps to the plane (AMR-2026-037, Section 6): the costs

`row_identity`: the cost of one row of a step is `g(next type) + 2 (ψ(next) - ψ(present))`, where `ψ` is the length of
the run of empty cells that ends at the cell. `vert_identity`: `m [the cell is an end of a vertical bar]` is
`2 [the cell is in a vertical bar]` plus a difference in the column. Together they replace the counting in the proof of
Lemma 7 by identities between functions on the cells.
-/

set_option maxRecDepth 100000

namespace Bars037B

open Finset

/-- `g` of the next type: `2M` for a cell of a vertical bar, `-M` more for its ends, and `-2` for an empty cell. -/
def gT (M n : ℕ) : ℤ :=
  (if n = 4 ∨ n = 5 ∨ n = 6 then 2 * (M : ℤ) else 0) - (if n = 4 ∨ n = 6 then (M : ℤ) else 0) -
    (if n = 0 then 2 else 0)

/-- `ψ`: the length `M - x` of the run of empty cells that ends at an empty cell, `0` at a covered cell. -/
def psiT (M t : ℕ) (x : Option ℕ) : ℤ := if t = 0 then (M : ℤ) - ((x.getD 0 : ℕ) : ℤ) else 0

theorem row_identity {M : ℕ} {w : Row} (hM : 2 ≤ M) (h : w.ok M) :
    w.pay = gT M w.n + 2 * (psiT M w.n w.y - psiT M w.c w.x) := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, hn⟩ := h
  simp only [rowState, afterBar] at hs hn ⊢
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc, hp, rfl⟩
  · by_cases hv1 : 1 ≤ v
    · simp [rowNext, hv1] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        simp [gT, psiT] <;> omega
    · simp [rowNext, hv1] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        simp [gT, psiT] <;> omega
  · have hv1 : 1 ≤ M - 1 := by omega
    simp [rowNext, hv1] at hn
    rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
      simp [gT, psiT] <;> omega
  · simp [rowNext] at hn
    obtain ⟨rfl, rfl, rfl⟩ := hn
    simp [gT, psiT]
    split_ifs <;> simp_all
  · simp [rowNext] at hn
    obtain ⟨rfl, rfl, rfl⟩ := hn
    simp [gT, psiT]
    split_ifs <;> simp_all
  · simp [rowNext] at hn
    obtain ⟨rfl, rfl, rfl⟩ := hn
    simp [gT, psiT]
    split_ifs <;> simp_all
  · simp [rowNext] at hn
    rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
      simp [gT, psiT] <;> omega
  · rcases hc with rfl | rfl | rfl <;>
    · simp [rowNext] at hn
      rcases hn with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ <;>
        simp [gT, psiT] <;> omega

theorem psi_bounds {M : ℕ} {w : Row} (hM : 2 ≤ M) (h : w.ok M) : 0 ≤ psiT M w.c w.x ∧ psiT M w.c w.x ≤ M := by
  obtain ⟨p, c, n, x, y, pay⟩ := w
  obtain ⟨hs, -⟩ := h
  simp only [rowState, afterBar] at hs ⊢
  rcases hs with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc, hp, rfl⟩
  all_goals simp [psiT]
  all_goals omega

theorem gT_bounds (M n : ℕ) : -2 ≤ gT M n ∧ gT M n ≤ 2 * M := by
  unfold gT; split_ifs <;> omega

section Vertical

open Classical

variable {m : ℕ} (P : Packing m m)

/-- The function `χ` of a column: `m - 2k` for the cell number `k ≥ 1` of a vertical bar, `0` otherwise. -/
noncomputable def chiP (r c : ℤ) : ℤ :=
  if h : ∃ k, voff P r c k then (if Nat.find h = 0 then 0 else (m : ℤ) - 2 * (Nat.find h : ℤ)) else 0

variable {P}

theorem chi_v {r c : ℤ} {k : ℕ} (hk : voff P r c k) : chiP P r c = if k = 0 then 0 else (m : ℤ) - 2 * (k : ℤ) := by
  unfold chiP; rw [dif_pos ⟨k, hk⟩, find_eq_of_voff hk]

theorem chi_nv {r c : ℤ} (h : ¬ ∃ k, voff P r c k) : chiP P r c = 0 := by
  unfold chiP; rw [dif_neg h]

theorem chi_bounds (hm : 2 ≤ m) (r c : ℤ) : 2 - (m : ℤ) ≤ chiP P r c ∧ chiP P r c ≤ (m : ℤ) - 2 := by
  by_cases h : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := h
    have := hk.1
    rw [chi_v hk]; split_ifs <;> omega
  · rw [chi_nv h]; omega

/-- Below a cell that is not the cell number `k < m - 1` of a vertical bar, `χ` is `0`. -/
theorem chi_below {r c : ℤ} (h : ∀ k, voff P r c k → k + 1 = m) : chiP P (r + 1) c = 0 := by
  by_cases h' : ∃ k, voff P (r + 1) c k
  · obtain ⟨k, hk⟩ := h'
    rcases k with _ | k
    · rw [chi_v hk]; simp
    · have h2 := voff_pred hk
      rw [add_sub_cancel_right] at h2
      have := h _ h2
      have := hk.1
      omega
  · exact chi_nv h'

theorem vert_identity (hm : 2 ≤ m) (r c : ℤ) :
    (m : ℤ) * (if ty P r c = 4 ∨ ty P r c = 6 then 1 else 0) =
      2 * (if ty P r c = 4 ∨ ty P r c = 5 ∨ ty P r c = 6 then 1 else 0) + chiP P (r + 1) c - chiP P r c := by
  by_cases h : ∃ k, voff P r c k
  · obtain ⟨k, hk⟩ := h
    have hk1 := hk.1
    by_cases h0 : k = 0
    · subst h0
      rw [ty_v hk, chi_v hk, chi_v (voff_succ hk (by omega))]
      simp
    · by_cases hl : k + 1 = m
      · rw [ty_v hk, chi_v hk, chi_below (fun k' hk' => by rw [← voff_unique hk hk']; exact hl)]
        rw [if_neg h0, if_pos hl, if_neg h0]
        have e : (m : ℤ) = k + 1 := by exact_mod_cast hl.symm
        simp [e]
        ring
      · rw [ty_v hk, chi_v hk, chi_v (voff_succ hk (by omega))]
        rw [if_neg h0, if_neg hl, if_neg h0, if_neg (by omega : k + 1 ≠ 0)]
        simp
        ring
  · have h45 := (ty45 (P := P) hm r c)
    have h56 := (ty56 (P := P) hm r c)
    have hn4 : ¬ (ty P r c = 4 ∨ ty P r c = 5) := fun e => h (by obtain ⟨k, hk, -⟩ := h45.1 e; exact ⟨k, hk⟩)
    have hn6 : ¬ (ty P r c = 5 ∨ ty P r c = 6) := fun e => h (by obtain ⟨k, hk, -⟩ := h56.1 e; exact ⟨k, hk⟩)
    rw [chi_nv h, chi_below (fun k hk => (h ⟨k, hk⟩).elim)]
    rw [if_neg (by omega), if_neg (by omega)]
    ring

end Vertical

/-! ## Sums over a square -/

section Ranges

variable {r0 c0 : ℤ} {N : ℕ}

theorem S_right_range {f : ℤ → ℤ → ℤ} {lo hi : ℤ} (hf : ∀ r c, lo ≤ f r c ∧ f r c ≤ hi) :
    |S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f| ≤ N * (hi - lo) := by
  have e : S r0 c0 N (fun r c => f r (c + 1)) - S r0 c0 N f = ∑ i ∈ range N, (f (r0 + i) (c0 + N) - f (r0 + i) c0) := by
    unfold S
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i _ => by rw [← sum_sub_distrib]; exact tele (fun c => f (r0 + i) c) c0 N
  rw [e]
  calc |∑ i ∈ range N, (f (r0 + i) (c0 + N) - f (r0 + i) c0)| ≤ ∑ i ∈ range N, |f (r0 + i) (c0 + N) - f (r0 + i) c0| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i ∈ range N, (hi - lo) := sum_le_sum fun i _ => by
        have h1 := hf (r0 + i) (c0 + N); have h2 := hf (r0 + i) c0
        exact abs_le.2 ⟨by linarith, by linarith⟩
    _ = N * (hi - lo) := by rw [sum_const, card_range, nsmul_eq_mul]

theorem S_down_range {f : ℤ → ℤ → ℤ} {lo hi : ℤ} (hf : ∀ r c, lo ≤ f r c ∧ f r c ≤ hi) :
    |S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f| ≤ N * (hi - lo) := by
  have e : S r0 c0 N (fun r c => f (r + 1) c) - S r0 c0 N f = ∑ j ∈ range N, (f (r0 + N) (c0 + j) - f r0 (c0 + j)) := by
    unfold S
    rw [← sum_sub_distrib]
    simp_rw [← sum_sub_distrib]
    rw [sum_comm]
    exact sum_congr rfl fun j _ => tele (fun r => f r (c0 + j)) r0 N
  rw [e]
  calc |∑ j ∈ range N, (f (r0 + N) (c0 + j) - f r0 (c0 + j))| ≤ ∑ j ∈ range N, |f (r0 + N) (c0 + j) - f r0 (c0 + j)| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j ∈ range N, (hi - lo) := sum_le_sum fun j _ => by
        have h1 := hf (r0 + N) (c0 + j); have h2 := hf r0 (c0 + j)
        exact abs_le.2 ⟨by linarith, by linarith⟩
    _ = N * (hi - lo) := by rw [sum_const, card_range, nsmul_eq_mul]

end Ranges

section Costs

variable {m : ℕ} (P : Packing m m)

/-- The cost of the row `r` of a step at the column `c`: `γ` of Section 6. -/
noncomputable def gam (r c : ℤ) : ℤ := (rowAt P r c).pay

noncomputable def gP (r c : ℤ) : ℤ := gT (m - 1) (ty P r c)

noncomputable def psP (r c : ℤ) : ℤ := psiT (m - 1) (ty P r c) (clk P r c)

/-- The cells of vertical bars, of horizontal bars, and the empty cells. -/
noncomputable def vI (r c : ℤ) : ℤ := if ty P r c = 4 ∨ ty P r c = 5 ∨ ty P r c = 6 then 1 else 0
noncomputable def hI (r c : ℤ) : ℤ := if ty P r c = 1 ∨ ty P r c = 2 ∨ ty P r c = 3 then 1 else 0
noncomputable def eI (r c : ℤ) : ℤ := if ty P r c = 0 then 1 else 0

variable {P}

theorem gam_eq (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) :
    gam P r c = gP P r (c + 1) + 2 * (psP P r (c + 1) - psP P r c) :=
  row_identity (by omega) (rowAt_ok hP hm r c)

theorem psP_bounds (hP : P.IsMaximal) (hm : 5 ≤ m) (r c : ℤ) :
    0 ≤ psP P r c ∧ psP P r c ≤ ((m - 1 : ℕ) : ℤ) :=
  psi_bounds (by omega) (rowAt_ok hP hm r c)

theorem mg_eq (hm : 5 ≤ m) (r c : ℤ) :
    (m : ℤ) * gP P r c = 2 * ((m - 1 : ℕ) : ℤ) ^ 2 * vI P r c - 2 * m * eI P r c -
      ((m - 1 : ℕ) : ℤ) * (chiP P (r + 1) c - chiP P r c) := by
  have hv := vert_identity (P := P) (by omega) r c
  have hm1 : (m : ℤ) = ((m - 1 : ℕ) : ℤ) + 1 := by omega
  unfold gP gT vI eI
  generalize ((m - 1 : ℕ) : ℤ) = Mz at hm1 ⊢
  rw [hm1] at hv ⊢
  generalize ty P r c = t at hv ⊢
  split_ifs at hv ⊢ <;> first | (exfalso; omega) | linear_combination (-Mz) * hv

theorem mg_bounds (hm : 5 ≤ m) (r c : ℤ) :
    -2 * (m : ℤ) ≤ m * gP P r c ∧ m * gP P r c ≤ 2 * m * ((m - 1 : ℕ) : ℤ) := by
  have h := gT_bounds (m - 1) (ty P r c)
  unfold gP
  have hm0 : (0 : ℤ) ≤ m := by positivity
  constructor <;> nlinarith [h.1, h.2]

variable {r0 c0 : ℤ} {N : ℕ}

/-- The costs of one packing (the local form of Lemma 7). -/
theorem gam_sum (hP : P.IsMaximal) (hm : 5 ≤ m) :
    |(m : ℤ) * S r0 c0 N (gam P) - (2 * ((m - 1 : ℕ) : ℤ) ^ 2 * S r0 c0 N (vI P) - 2 * m * S r0 c0 N (eI P))| ≤
      N * (2 * m * ((m - 1 : ℕ) : ℤ) + 2 * m + 2 * m * ((m - 1 : ℕ) : ℤ) + 2 * ((m - 1 : ℕ) : ℤ) * (m - 2)) := by
  set Mz : ℤ := ((m - 1 : ℕ) : ℤ) with hMz
  have hm1 : (m : ℤ) = Mz + 1 := by omega
  -- the three error terms
  have E1 := S_right_range (r0 := r0) (c0 := c0) (N := N) (f := fun r c => (m : ℤ) * gP P r c) (mg_bounds hm)
  have E2 := S_right_range (r0 := r0) (c0 := c0) (N := N) (f := psP P) (psP_bounds hP hm)
  have E3 := S_down_range (r0 := r0) (c0 := c0) (N := N) (f := chiP P) (chi_bounds (by omega))
  have A : (m : ℤ) * S r0 c0 N (gam P) = S r0 c0 N (fun r c => (m : ℤ) * gP P r (c + 1)) +
      2 * m * (S r0 c0 N (fun r c => psP P r (c + 1)) - S r0 c0 N (psP P)) := by
    rw [← S_mul, S_congr (fun r c => by rw [gam_eq hP hm r c])]
    rw [show (fun r c => (m : ℤ) * (gP P r (c + 1) + 2 * (psP P r (c + 1) - psP P r c))) =
      (fun r c => (m : ℤ) * gP P r (c + 1) + 2 * m * (psP P r (c + 1) - psP P r c)) by funext r c; ring]
    rw [S_add, S_mul, S_mul, S_sub]
  have B : S r0 c0 N (fun r c => (m : ℤ) * gP P r c) = 2 * Mz ^ 2 * S r0 c0 N (vI P) - 2 * m * S r0 c0 N (eI P) -
      Mz * (S r0 c0 N (fun r c => chiP P (r + 1) c) - S r0 c0 N (chiP P)) := by
    rw [S_congr (fun r c => mg_eq hm r c)]
    rw [S_sub, S_sub, S_mul, S_mul, S_mul, S_sub]
  rw [A]
  rw [abs_le] at E1 E2 E3 ⊢
  have hN : (0 : ℤ) ≤ N := by positivity
  have hM0 : (0 : ℤ) ≤ Mz := by positivity
  have hm0 : (0 : ℤ) ≤ m := by positivity
  constructor <;> nlinarith [E1.1, E1.2, E2.1, E2.2, E3.1, E3.2, B]

end Costs

end Bars037B
