-- The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs — Theorem 1.1, admissible-order bound and rigidity.
import Mathlib

open SimpleGraph

noncomputable def transmissionRate {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (k : ℕ) : ℝ :=
  ∑ i : Fin n, ∑ j ∈ G.neighborFinset i,
    if i.val < k ∧ k ≤ j.val then (1 : ℝ) / G.degree i + 1 / (G.degree j : ℝ) else 0


open Finset

private lemma dual (a b t u w : ℝ) (ha : 0 < a) (hb : 0 < b) :
    2 * (u+w) * t ≤ u^2 * a + w^2 * b + t^2 * (1/a + 1/b) := by
  have aux (x y : ℝ) (hx : 0 < x) : 2*y*t ≤ y^2*x + t^2/x := by
    field_simp
    nlinarith only [sq_nonneg (y*x-t)]
  rw [mul_add (t^2), ← div_eq_mul_one_div, ← div_eq_mul_one_div]
  linarith [aux a u ha, aux b w hb]

private lemma pay {r z : ℝ} (hr : 0 < r)
    (h : 2 * (1/r) ≤ z + (1/r)^2*r) : 1/r ≤ z := by
  have e : (1/r)^2*r = 1/r := by field_simp
  linarith

private lemma unary {a r : ℝ} (ha : 1 ≤ a) (hg : a ≤ 2 ∨ 3 ≤ a)
    (hi : a = 1 ∨ 2 ≤ a) (hr : 1/2 + 1/a ≤ r) :
    1/r ≤ (a+1)/3 ∧ (1/r = (a+1)/3 → a ≤ 2) := by
  have hp : 0 < a := by linarith
  have h := one_div_le_one_div_of_le (by positivity : (0:ℝ) < 1/2 + 1/a) hr
  rcases hg with h2|h3
  · refine ⟨h.trans ?_, fun _ => h2⟩
    field_simp
    rcases hi with h1|h1 <;> nlinarith
  · have l : 1 / (1/2 + 1/a) < (a+1)/3 := by
      field_simp
      nlinarith
    exact ⟨h.trans l.le, fun he => False.elim ((h.trans_lt l).ne he)⟩

private lemma binary {a b r s : ℝ} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hi : a = 1 ∨ a = 2 ∨ 3 ≤ a) (hj : b = 1 ∨ 2 ≤ b)
    (hr : 1/3 + 1/a ≤ r) (hs : 1/3 + 1/b + (1/3 + 1/a) ≤ s) :
    1/s + 1/r ≤ (b+1)/3 + (a+1)/3 := by
  have ap : 0 < a := by linarith
  have bp : 0 < b := by linarith
  have u := one_div_le_one_div_of_le (by positivity : (0:ℝ) < 1/3 + 1/a) hr
  have v := one_div_le_one_div_of_le (by positivity : (0:ℝ) < 1/3 + 1/b + (1/3 + 1/a)) hs
  have w : 1 / (1/3 + 1/b + (1/3 + 1/a)) ≤ 1 / (1/3 + 1 + (1/3 + 1/a)) + (b-1)/3 := by
    rcases hj with e|e
    · simp [e]
    field_simp
    have h : 0 ≤ (b-1)*(a^2*(10*b-12) + a*(21*b+9) + 9*b) := by
      have : 0 ≤ 10*b-12 := by linarith
      have : 0 ≤ b-1 := by linarith
      positivity
    nlinarith only [h]
  have z : 1 / (1/3 + 1 + (1/3 + 1/a)) + 1 / (1/3 + 1/a) ≤ (a+3)/3 := by
    field_simp
    rcases hi with h|h|h
    · norm_num [h]
    · norm_num [h]
    have he : 0 ≤ (a-3)*(5*a^2-6*a-9) :=
      mul_nonneg (by linarith) (by nlinarith)
    linarith
  linarith

variable {n : ℕ} {D R : Fin n → ℝ} {d : ℝ}

private lemma pop (S : Finset (Fin n)) {m : ℕ} (hc : S.card = m+1)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    ∃ (x : Fin n) (T : Finset (Fin n)), x ∉ T ∧ S = insert x T ∧ T.card = m ∧
      (1/d + 1/D x) + ∑ y ∈ T, (1/d + 1/D y) ≤ R x ∧
      (∀ j ∈ T, ∑ y ∈ T with j ≤ y, (1/d + 1/D y) ≤ R j) := by
  obtain ⟨x,hx,l⟩ := S.exists_min_image id (by exact card_pos.mp (by omega))
  refine ⟨x, S.erase x, notMem_erase _ _, (insert_erase hx).symm, by rw [card_erase_of_mem hx, hc]; omega, ?_, ?_⟩
  · have e := H x hx
    rw [filter_true_of_mem (fun y hy => show x ≤ y from l y hy), ← insert_erase hx,
      sum_insert (notMem_erase _ _)] at e
    exact e
  · intro j hj
    have hj' := mem_of_mem_erase hj
    refine le_of_eq_of_le ?_ (H j hj')
    congr 1
    ext y
    simp only [mem_filter, mem_erase]
    have hne := (mem_erase.mp hj).1
    have hl : x ≤ j := l j hj'
    grind


set_option maxHeartbeats 1600000

private lemma prefix3 (S : Finset (Fin n)) (hc : S.card = 3)
    (hd : 0 < d) (hu : d ≤ 4) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ ∑ j ∈ S, (D j+1)/3 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S (m := 2) hc H
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(91/195)^2*d + (104/195)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (91/195) (104/195) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(91/566)^2*d + (104/566)^2*D x1 + (280/566)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (91/566) (104/566) hd (dp _),
      dual d (D x2) (1/R x2) (91/566) (280/566) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(91/1021)^2*d + (104/1021)^2*D x1 + (280/1021)^2*D x2 + (364/1021)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (91/1021) (104/1021) hd (dp _),
      dual d (D x2) (1/R x3) (91/1021) (280/1021) hd (dp _),
      dual d (D x3) (1/R x3) (91/1021) (364/1021) hd (dp _)]
  rw [eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hu, p1, hp x1, p2, hp x2, p3, hp x3]

private lemma prefix4 (S : Finset (Fin n)) (hc : S.card = 4)
    (hd : 0 < d) (hu : d ≤ 5) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ ∑ j ∈ S, (D j+1)/3 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x4, S3, e4, eq4, c3, r4, H3⟩ := pop S (m := 3) hc H
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S3 (m := 2) c3 H3
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(10/21)^2*d + (11/21)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (10/21) (11/21) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(10/60)^2*d + (11/60)^2*D x1 + (29/60)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (10/60) (11/60) hd (dp _),
      dual d (D x2) (1/R x2) (10/60) (29/60) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(10/135)^2*d + (11/135)^2*D x1 + (29/135)^2*D x2 + (65/135)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (10/135) (11/135) hd (dp _),
      dual d (D x2) (1/R x3) (10/135) (29/135) hd (dp _),
      dual d (D x3) (1/R x3) (10/135) (65/135) hd (dp _)]
  rw [eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r4
  have p4 : 1 / R x4 ≤ 4*(10/264)^2*d + (11/264)^2*D x1 + (29/264)^2*D x2 + (65/264)^2*D x3 + (119/264)^2*D x4 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r4 (sq_nonneg (1/R x4))
    linarith only [l,
      dual d (D x1) (1/R x4) (10/264) (11/264) hd (dp _),
      dual d (D x2) (1/R x4) (10/264) (29/264) hd (dp _),
      dual d (D x3) (1/R x4) (10/264) (65/264) hd (dp _),
      dual d (D x4) (1/R x4) (10/264) (119/264) hd (dp _)]
  rw [eq4, sum_insert e4, sum_insert e4, eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hu, p1, hp x1, p2, hp x2, p3, hp x3, p4, hp x4]

private lemma prefix5 (S : Finset (Fin n)) (hc : S.card = 5)
    (hd : 0 < d) (hu : d ≤ 6) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ ∑ j ∈ S, (D j+1)/3 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x5, S4, e5, eq5, c4, r5, H4⟩ := pop S (m := 4) hc H
  obtain ⟨x4, S3, e4, eq4, c3, r4, H3⟩ := pop S4 (m := 3) c4 H4
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S3 (m := 2) c3 H3
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(10/21)^2*d + (11/21)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (10/21) (11/21) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(10/60)^2*d + (11/60)^2*D x1 + (29/60)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (10/60) (11/60) hd (dp _),
      dual d (D x2) (1/R x2) (10/60) (29/60) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(10/135)^2*d + (11/135)^2*D x1 + (29/135)^2*D x2 + (65/135)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (10/135) (11/135) hd (dp _),
      dual d (D x2) (1/R x3) (10/135) (29/135) hd (dp _),
      dual d (D x3) (1/R x3) (10/135) (65/135) hd (dp _)]
  rw [eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r4
  have p4 : 1 / R x4 ≤ 4*(10/264)^2*d + (11/264)^2*D x1 + (29/264)^2*D x2 + (65/264)^2*D x3 + (119/264)^2*D x4 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r4 (sq_nonneg (1/R x4))
    linarith only [l,
      dual d (D x1) (1/R x4) (10/264) (11/264) hd (dp _),
      dual d (D x2) (1/R x4) (10/264) (29/264) hd (dp _),
      dual d (D x3) (1/R x4) (10/264) (65/264) hd (dp _),
      dual d (D x4) (1/R x4) (10/264) (119/264) hd (dp _)]
  rw [eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r5
  have p5 : 1 / R x5 ≤ 5*(10/465)^2*d + (11/465)^2*D x1 + (29/465)^2*D x2 + (65/465)^2*D x3 + (119/465)^2*D x4 + (191/465)^2*D x5 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r5 (sq_nonneg (1/R x5))
    linarith only [l,
      dual d (D x1) (1/R x5) (10/465) (11/465) hd (dp _),
      dual d (D x2) (1/R x5) (10/465) (29/465) hd (dp _),
      dual d (D x3) (1/R x5) (10/465) (65/465) hd (dp _),
      dual d (D x4) (1/R x5) (10/465) (119/465) hd (dp _),
      dual d (D x5) (1/R x5) (10/465) (191/465) hd (dp _)]
  rw [eq5, sum_insert e5, sum_insert e5, eq4, sum_insert e4, sum_insert e4, eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hu, p1, hp x1, p2, hp x2, p3, hp x3, p4, hp x4, p5, hp x5]

private lemma prefix6 (S : Finset (Fin n)) (hc : S.card = 6)
    (hd : 0 < d) (hu : d ≤ 7) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ ∑ j ∈ S, (D j+1)/3 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x6, S5, e6, eq6, c5, r6, H5⟩ := pop S (m := 5) hc H
  obtain ⟨x5, S4, e5, eq5, c4, r5, H4⟩ := pop S5 (m := 4) c5 H5
  obtain ⟨x4, S3, e4, eq4, c3, r4, H3⟩ := pop S4 (m := 3) c4 H4
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S3 (m := 2) c3 H3
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(10/21)^2*d + (11/21)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (10/21) (11/21) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(10/60)^2*d + (11/60)^2*D x1 + (29/60)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (10/60) (11/60) hd (dp _),
      dual d (D x2) (1/R x2) (10/60) (29/60) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(10/135)^2*d + (11/135)^2*D x1 + (29/135)^2*D x2 + (65/135)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (10/135) (11/135) hd (dp _),
      dual d (D x2) (1/R x3) (10/135) (29/135) hd (dp _),
      dual d (D x3) (1/R x3) (10/135) (65/135) hd (dp _)]
  rw [eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r4
  have p4 : 1 / R x4 ≤ 4*(10/264)^2*d + (11/264)^2*D x1 + (29/264)^2*D x2 + (65/264)^2*D x3 + (119/264)^2*D x4 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r4 (sq_nonneg (1/R x4))
    linarith only [l,
      dual d (D x1) (1/R x4) (10/264) (11/264) hd (dp _),
      dual d (D x2) (1/R x4) (10/264) (29/264) hd (dp _),
      dual d (D x3) (1/R x4) (10/264) (65/264) hd (dp _),
      dual d (D x4) (1/R x4) (10/264) (119/264) hd (dp _)]
  rw [eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r5
  have p5 : 1 / R x5 ≤ 5*(10/465)^2*d + (11/465)^2*D x1 + (29/465)^2*D x2 + (65/465)^2*D x3 + (119/465)^2*D x4 + (191/465)^2*D x5 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r5 (sq_nonneg (1/R x5))
    linarith only [l,
      dual d (D x1) (1/R x5) (10/465) (11/465) hd (dp _),
      dual d (D x2) (1/R x5) (10/465) (29/465) hd (dp _),
      dual d (D x3) (1/R x5) (10/465) (65/465) hd (dp _),
      dual d (D x4) (1/R x5) (10/465) (119/465) hd (dp _),
      dual d (D x5) (1/R x5) (10/465) (191/465) hd (dp _)]
  rw [eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r6
  have p6 : 1 / R x6 ≤ 6*(10/756)^2*d + (11/756)^2*D x1 + (29/756)^2*D x2 + (65/756)^2*D x3 + (119/756)^2*D x4 + (191/756)^2*D x5 + (281/756)^2*D x6 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r6 (sq_nonneg (1/R x6))
    linarith only [l,
      dual d (D x1) (1/R x6) (10/756) (11/756) hd (dp _),
      dual d (D x2) (1/R x6) (10/756) (29/756) hd (dp _),
      dual d (D x3) (1/R x6) (10/756) (65/756) hd (dp _),
      dual d (D x4) (1/R x6) (10/756) (119/756) hd (dp _),
      dual d (D x5) (1/R x6) (10/756) (191/756) hd (dp _),
      dual d (D x6) (1/R x6) (10/756) (281/756) hd (dp _)]
  rw [eq6, sum_insert e6, sum_insert e6, eq5, sum_insert e5, sum_insert e5, eq4, sum_insert e4, sum_insert e4, eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hu, p1, hp x1, p2, hp x2, p3, hp x3, p4, hp x4, p5, hp x5, p6, hp x6]

private lemma prefix7 (S : Finset (Fin n)) (hc : S.card = 7)
    (hd : 0 < d) (hu : d ≤ 8) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ ∑ j ∈ S, (D j+1)/3 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x7, S6, e7, eq7, c6, r7, H6⟩ := pop S (m := 6) hc H
  obtain ⟨x6, S5, e6, eq6, c5, r6, H5⟩ := pop S6 (m := 5) c6 H6
  obtain ⟨x5, S4, e5, eq5, c4, r5, H4⟩ := pop S5 (m := 4) c5 H5
  obtain ⟨x4, S3, e4, eq4, c3, r4, H3⟩ := pop S4 (m := 3) c4 H4
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S3 (m := 2) c3 H3
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(10/21)^2*d + (11/21)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (10/21) (11/21) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(10/60)^2*d + (11/60)^2*D x1 + (29/60)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (10/60) (11/60) hd (dp _),
      dual d (D x2) (1/R x2) (10/60) (29/60) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(10/135)^2*d + (11/135)^2*D x1 + (29/135)^2*D x2 + (65/135)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (10/135) (11/135) hd (dp _),
      dual d (D x2) (1/R x3) (10/135) (29/135) hd (dp _),
      dual d (D x3) (1/R x3) (10/135) (65/135) hd (dp _)]
  rw [eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r4
  have p4 : 1 / R x4 ≤ 4*(10/264)^2*d + (11/264)^2*D x1 + (29/264)^2*D x2 + (65/264)^2*D x3 + (119/264)^2*D x4 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r4 (sq_nonneg (1/R x4))
    linarith only [l,
      dual d (D x1) (1/R x4) (10/264) (11/264) hd (dp _),
      dual d (D x2) (1/R x4) (10/264) (29/264) hd (dp _),
      dual d (D x3) (1/R x4) (10/264) (65/264) hd (dp _),
      dual d (D x4) (1/R x4) (10/264) (119/264) hd (dp _)]
  rw [eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r5
  have p5 : 1 / R x5 ≤ 5*(10/465)^2*d + (11/465)^2*D x1 + (29/465)^2*D x2 + (65/465)^2*D x3 + (119/465)^2*D x4 + (191/465)^2*D x5 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r5 (sq_nonneg (1/R x5))
    linarith only [l,
      dual d (D x1) (1/R x5) (10/465) (11/465) hd (dp _),
      dual d (D x2) (1/R x5) (10/465) (29/465) hd (dp _),
      dual d (D x3) (1/R x5) (10/465) (65/465) hd (dp _),
      dual d (D x4) (1/R x5) (10/465) (119/465) hd (dp _),
      dual d (D x5) (1/R x5) (10/465) (191/465) hd (dp _)]
  rw [eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r6
  have p6 : 1 / R x6 ≤ 6*(10/756)^2*d + (11/756)^2*D x1 + (29/756)^2*D x2 + (65/756)^2*D x3 + (119/756)^2*D x4 + (191/756)^2*D x5 + (281/756)^2*D x6 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r6 (sq_nonneg (1/R x6))
    linarith only [l,
      dual d (D x1) (1/R x6) (10/756) (11/756) hd (dp _),
      dual d (D x2) (1/R x6) (10/756) (29/756) hd (dp _),
      dual d (D x3) (1/R x6) (10/756) (65/756) hd (dp _),
      dual d (D x4) (1/R x6) (10/756) (119/756) hd (dp _),
      dual d (D x5) (1/R x6) (10/756) (191/756) hd (dp _),
      dual d (D x6) (1/R x6) (10/756) (281/756) hd (dp _)]
  rw [eq6, sum_insert e6, eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r7
  have p7 : 1 / R x7 ≤ 7*(10/1155)^2*d + (11/1155)^2*D x1 + (29/1155)^2*D x2 + (65/1155)^2*D x3 + (119/1155)^2*D x4 + (191/1155)^2*D x5 + (281/1155)^2*D x6 + (389/1155)^2*D x7 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r7 (sq_nonneg (1/R x7))
    linarith only [l,
      dual d (D x1) (1/R x7) (10/1155) (11/1155) hd (dp _),
      dual d (D x2) (1/R x7) (10/1155) (29/1155) hd (dp _),
      dual d (D x3) (1/R x7) (10/1155) (65/1155) hd (dp _),
      dual d (D x4) (1/R x7) (10/1155) (119/1155) hd (dp _),
      dual d (D x5) (1/R x7) (10/1155) (191/1155) hd (dp _),
      dual d (D x6) (1/R x7) (10/1155) (281/1155) hd (dp _),
      dual d (D x7) (1/R x7) (10/1155) (389/1155) hd (dp _)]
  rw [eq7, sum_insert e7, sum_insert e7, eq6, sum_insert e6, sum_insert e6, eq5, sum_insert e5, sum_insert e5, eq4, sum_insert e4, sum_insert e4, eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hu, p1, hp x1, p2, hp x2, p3, hp x3, p4, hp x4, p5, hp x5, p6, hp x6, p7, hp x7]

private lemma prefix8 (S : Finset (Fin n)) (hc : S.card = 8)
    (hd : 0 < d) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧
      (∑ j ∈ S, 1/R j) + (D x + 2*D y)/9 ≤ (∑ j ∈ S, (D j+1)/3) + 31*d/100-27/10 := by
  have dp (i) : 0 < D i := by linarith [hp i]
  obtain ⟨x8, S7, e8, eq8, c7, r8, H7⟩ := pop S (m := 7) hc H
  obtain ⟨x7, S6, e7, eq7, c6, r7, H6⟩ := pop S7 (m := 6) c7 H7
  obtain ⟨x6, S5, e6, eq6, c5, r6, H5⟩ := pop S6 (m := 5) c6 H6
  obtain ⟨x5, S4, e5, eq5, c4, r5, H4⟩ := pop S5 (m := 4) c5 H5
  obtain ⟨x4, S3, e4, eq4, c3, r4, H3⟩ := pop S4 (m := 3) c4 H4
  obtain ⟨x3, S2, e3, eq3, c2, r3, H2⟩ := pop S3 (m := 2) c3 H3
  obtain ⟨x2, S1, e2, eq2, c1, r2, H1⟩ := pop S2 (m := 1) c2 H2
  obtain ⟨x1, S0, e1, eq1, c0, r1, H0⟩ := pop S1 (m := 0) c1 H1
  have eq0 := card_eq_zero.mp c0
  rw [eq0, sum_empty, add_zero] at r1
  have p1 : 1 / R x1 ≤ 1*(10/21)^2*d + (11/21)^2*D x1 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r1 (sq_nonneg (1/R x1))
    linarith only [l,
      dual d (D x1) (1/R x1) (10/21) (11/21) hd (dp _)]
  rw [eq1, sum_insert e1, eq0, sum_empty, add_zero] at r2
  have p2 : 1 / R x2 ≤ 2*(10/60)^2*d + (11/60)^2*D x1 + (29/60)^2*D x2 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r2 (sq_nonneg (1/R x2))
    linarith only [l,
      dual d (D x1) (1/R x2) (10/60) (11/60) hd (dp _),
      dual d (D x2) (1/R x2) (10/60) (29/60) hd (dp _)]
  rw [eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r3
  have p3 : 1 / R x3 ≤ 3*(10/135)^2*d + (11/135)^2*D x1 + (29/135)^2*D x2 + (65/135)^2*D x3 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r3 (sq_nonneg (1/R x3))
    linarith only [l,
      dual d (D x1) (1/R x3) (10/135) (11/135) hd (dp _),
      dual d (D x2) (1/R x3) (10/135) (29/135) hd (dp _),
      dual d (D x3) (1/R x3) (10/135) (65/135) hd (dp _)]
  rw [eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r4
  have p4 : 1 / R x4 ≤ 4*(10/264)^2*d + (11/264)^2*D x1 + (29/264)^2*D x2 + (65/264)^2*D x3 + (119/264)^2*D x4 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r4 (sq_nonneg (1/R x4))
    linarith only [l,
      dual d (D x1) (1/R x4) (10/264) (11/264) hd (dp _),
      dual d (D x2) (1/R x4) (10/264) (29/264) hd (dp _),
      dual d (D x3) (1/R x4) (10/264) (65/264) hd (dp _),
      dual d (D x4) (1/R x4) (10/264) (119/264) hd (dp _)]
  rw [eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r5
  have p5 : 1 / R x5 ≤ 5*(10/465)^2*d + (11/465)^2*D x1 + (29/465)^2*D x2 + (65/465)^2*D x3 + (119/465)^2*D x4 + (191/465)^2*D x5 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r5 (sq_nonneg (1/R x5))
    linarith only [l,
      dual d (D x1) (1/R x5) (10/465) (11/465) hd (dp _),
      dual d (D x2) (1/R x5) (10/465) (29/465) hd (dp _),
      dual d (D x3) (1/R x5) (10/465) (65/465) hd (dp _),
      dual d (D x4) (1/R x5) (10/465) (119/465) hd (dp _),
      dual d (D x5) (1/R x5) (10/465) (191/465) hd (dp _)]
  rw [eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r6
  have p6 : 1 / R x6 ≤ 6*(10/756)^2*d + (11/756)^2*D x1 + (29/756)^2*D x2 + (65/756)^2*D x3 + (119/756)^2*D x4 + (191/756)^2*D x5 + (281/756)^2*D x6 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r6 (sq_nonneg (1/R x6))
    linarith only [l,
      dual d (D x1) (1/R x6) (10/756) (11/756) hd (dp _),
      dual d (D x2) (1/R x6) (10/756) (29/756) hd (dp _),
      dual d (D x3) (1/R x6) (10/756) (65/756) hd (dp _),
      dual d (D x4) (1/R x6) (10/756) (119/756) hd (dp _),
      dual d (D x5) (1/R x6) (10/756) (191/756) hd (dp _),
      dual d (D x6) (1/R x6) (10/756) (281/756) hd (dp _)]
  rw [eq6, sum_insert e6, eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r7
  have p7 : 1 / R x7 ≤ 7*(10/1155)^2*d + (11/1155)^2*D x1 + (29/1155)^2*D x2 + (65/1155)^2*D x3 + (119/1155)^2*D x4 + (191/1155)^2*D x5 + (281/1155)^2*D x6 + (389/1155)^2*D x7 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r7 (sq_nonneg (1/R x7))
    linarith only [l,
      dual d (D x1) (1/R x7) (10/1155) (11/1155) hd (dp _),
      dual d (D x2) (1/R x7) (10/1155) (29/1155) hd (dp _),
      dual d (D x3) (1/R x7) (10/1155) (65/1155) hd (dp _),
      dual d (D x4) (1/R x7) (10/1155) (119/1155) hd (dp _),
      dual d (D x5) (1/R x7) (10/1155) (191/1155) hd (dp _),
      dual d (D x6) (1/R x7) (10/1155) (281/1155) hd (dp _),
      dual d (D x7) (1/R x7) (10/1155) (389/1155) hd (dp _)]
  rw [eq7, sum_insert e7, eq6, sum_insert e6, eq5, sum_insert e5, eq4, sum_insert e4, eq3, sum_insert e3, eq2, sum_insert e2, eq1, sum_insert e1, eq0, sum_empty, add_zero] at r8
  have p8 : 1 / R x8 ≤ 8*(10/1680)^2*d + (11/1680)^2*D x1 + (29/1680)^2*D x2 + (65/1680)^2*D x3 + (119/1680)^2*D x4 + (191/1680)^2*D x5 + (281/1680)^2*D x6 + (389/1680)^2*D x7 + (515/1680)^2*D x8 := by
    apply pay (hr _)
    have l := mul_le_mul_of_nonneg_left r8 (sq_nonneg (1/R x8))
    linarith only [l,
      dual d (D x1) (1/R x8) (10/1680) (11/1680) hd (dp _),
      dual d (D x2) (1/R x8) (10/1680) (29/1680) hd (dp _),
      dual d (D x3) (1/R x8) (10/1680) (65/1680) hd (dp _),
      dual d (D x4) (1/R x8) (10/1680) (119/1680) hd (dp _),
      dual d (D x5) (1/R x8) (10/1680) (191/1680) hd (dp _),
      dual d (D x6) (1/R x8) (10/1680) (281/1680) hd (dp _),
      dual d (D x7) (1/R x8) (10/1680) (389/1680) hd (dp _),
      dual d (D x8) (1/R x8) (10/1680) (515/1680) hd (dp _)]
  refine ⟨x7, by simp [eq8,eq7], x8, by simp [eq8], fun e => e8 (e ▸ (show x7 ∈ S7 by simp [eq7])), ?_⟩
  rw [eq8, sum_insert e8, sum_insert e8, eq7, sum_insert e7, sum_insert e7, eq6, sum_insert e6, sum_insert e6, eq5, sum_insert e5, sum_insert e5, eq4, sum_insert e4, sum_insert e4, eq3, sum_insert e3, sum_insert e3, eq2, sum_insert e2, sum_insert e2, eq1, sum_insert e1, sum_insert e1, eq0, sum_empty, sum_empty]
  linarith only [hd, p1, hp x1, p2, hp x2, p3, hp x3, p4, hp x4, p5, hp x5, p6, hp x6, p7, hp x7, p8, hp x8]

private lemma triple {a b c r : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hr : 0 < r) (h : 1/a + 1/b + 1/c ≤ r) : 1/r ≤ (a+b+c)/9 := by
  apply pay hr
  have l := mul_le_mul_of_nonneg_left h (sq_nonneg (1/r))
  have aux (x : ℝ) (hx : 0 < x) : 2 * (1/r) / 3 ≤ x/9 + (1/r)^2 * (1/x) := by
    field_simp
    nlinarith only [sq_nonneg (x*r - 3)]
  linarith only [l, aux a ha, aux b hb, aux c hc]

private lemma large (S : Finset (Fin n)) (hc : 8 ≤ S.card)
    (hd : 0 < d) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/d + 1/D y) ≤ R x) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧
      (∑ j ∈ S, 1/R j) + (D x + 2*D y)/9 ≤
      (∑ j ∈ S, (D j+1)/3) + 31*d/100-27/10-((S.card:ℝ)-8)/3 := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases he : S.card = 8
    · rw [he]
      simpa only [Nat.cast_ofNat, sub_self, zero_div, sub_zero] using prefix8 S he hd hp hr H
    obtain ⟨z,T,hz,rfl,ct,rz,hT⟩ := pop S (m := S.card-1) (by omega) H
    rw [card_insert_of_notMem hz, Nat.cast_add, Nat.cast_one] 
    obtain ⟨x,hx,y,hy,hxy,L⟩ := ih T (ssubset_insert hz) (by omega) hT
    refine ⟨y, mem_insert_of_mem hy, z, mem_insert_self _ _, (ne_of_mem_of_not_mem hy hz), ?_⟩
    have dp (i) : 0 < D i := by linarith [hp i]
    have l : 1/D x + 1/D y ≤ ∑ i ∈ T, (1/d + 1/D i) := by
      have hsub : ({x,y} : Finset (Fin n)) ⊆ T := by intro i hi; simp at hi; rcases hi with rfl|rfl <;> assumption
      have h := sum_le_sum_of_subset_of_nonneg (f := fun i => 1/d + 1/D i) hsub
        (fun i _ _ => by have := dp i; positivity)
      rw [sum_pair hxy] at h
      linarith [show (0:ℝ) < 1/d by positivity]
    have h := triple (dp x) (dp y) (dp z) (hr z) (by linarith [show (0:ℝ) < 1/d by positivity])
    rw [sum_insert hz, sum_insert hz]
    linarith


private lemma branch (S : Finset (Fin n)) (d : ℕ) (hd : 0 < d)
    (hu : d ≤ S.card+1) (D : Fin n → ℕ) (hp : ∀ i, 1 ≤ D i) (hr : ∀ i, 0 < R i)
    (H : ∀ x ∈ S, ∑ y ∈ S with x ≤ y, (1/(d:ℝ) + 1/(D y:ℝ)) ≤ R x) :
    (∑ j ∈ S, 1/R j) ≤ (∑ j ∈ S, ((D j:ℝ)+1)/3) ∧
    ((∑ j ∈ S, 1/R j) = (∑ j ∈ S, ((D j:ℝ)+1)/3) →
      S.card ≤ 1 → ∀ j ∈ S, D j ≤ 2) := by
  have dp : 0 < (d:ℝ) := by positivity
  have up : (d:ℝ) ≤ (S.card:ℝ)+1 := by exact_mod_cast hu
  have pp (i) : (1:ℝ) ≤ D i := by exact_mod_cast hp i
  rcases lt_or_ge S.card 3 with h|h
  · generalize hc : S.card = l at h hu
    interval_cases l
    · simp [card_eq_zero.mp hc]
    ·
      obtain ⟨x,rfl⟩ := card_eq_one.mp hc
      have r := H x (by simp)
      simp only [filter_singleton, le_refl, if_true, sum_singleton, le_refl, true_implies, mem_singleton, forall_eq] at r ⊢
      have hpx := hp x
      have l : (1:ℝ)/2 ≤ 1/d := one_div_le_one_div_of_le dp (by exact_mod_cast (by omega : d ≤ 2))
      have u := unary (pp x) (by exact_mod_cast (by omega : D x ≤ 2 ∨ 3 ≤ D x))
        (by exact_mod_cast (by omega : D x = 1 ∨ 2 ≤ D x)) (by linarith : 1/2 + 1/(D x:ℝ) ≤ R x)
      exact ⟨u.1, fun e => by exact_mod_cast u.2 e⟩
    ·
      obtain ⟨x,T,hx,rfl,ct,rx,hT⟩ := pop S (m := 1) hc H
      obtain ⟨y,rfl⟩ := card_eq_one.mp ct
      have hpx := hp x
      have hpy := hp y
      have ry := hT y (by simp)
      rw [sum_insert hx, sum_insert hx, sum_singleton, sum_singleton]
      simp only [sum_singleton, filter_singleton, le_refl, if_true] at rx ry
      have l : (1:ℝ)/3 ≤ 1/d := one_div_le_one_div_of_le dp (by exact_mod_cast (by omega : d ≤ 3))
      refine ⟨binary (pp y) (pp x) ?_ ?_ (by linarith) (by linarith), by omega⟩
      · exact_mod_cast (by omega : D y = 1 ∨ D y = 2 ∨ 3 ≤ D y)
      · exact_mod_cast (by omega : D x = 1 ∨ 2 ≤ D x)

  refine ⟨?_, by omega⟩
  by_cases he : 8 ≤ S.card
  · obtain ⟨x,_,y,_,_,l⟩ := large S he dp pp hr H
    have hh : (8:ℝ) ≤ S.card := by exact_mod_cast he
    linarith [pp x, pp y]
  have hf : S.card < 8 := by omega
  generalize hcard : S.card = m at h hf up
  interval_cases m
  all_goals norm_num at up
  all_goals first
    | exact prefix3 S hcard dp (by exact_mod_cast up) pp hr H
    | exact prefix4 S hcard dp (by exact_mod_cast up) pp hr H
    | exact prefix5 S hcard dp (by exact_mod_cast up) pp hr H
    | exact prefix6 S hcard dp (by exact_mod_cast up) pp hr H
    | exact prefix7 S hcard dp (by exact_mod_cast up) pp hr H


theorem orderedTreeWaiting (n : ℕ) (hn : 3 ≤ n) (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (ht : G.IsTree)
    (ho : ∀ j : Fin n, 0 < j.val → ∃ i, i < j ∧ G.Adj i j) :
    let t := ∑ k ∈ Finset.Ico 1 n, 1 / transmissionRate G k
    t ≤ (n : ℝ) - 5/3 ∧
    (t = (n : ℝ) - 5/3 → ∀ i j, G.Adj i j ↔ i.val + 1 = j.val ∨ j.val + 1 = i.val) := by
  let o : Fin n := ⟨0, by omega⟩
  let C := fun i => (G.neighborFinset i).filter (fun j => i < j)
  let E := fun j => (G.neighborFinset j).filter (fun i => i < j)
  let D := fun i => (G.degree i : ℝ)
  let R := fun i : Fin n => transmissionRate G i.val
  let B := fun i => (D i + 1) / 3
  have zero (j : Fin n) : j = o ↔ j.val = 0 := by simp [o, Fin.ext_iff]
  have em (j i : Fin n) : i ∈ E j ↔ j ∈ C i := by
    simp [E,C,adj_comm, and_comm]
  have count (f : Fin n → ℝ) :
      ∑ i, ∑ j ∈ C i, f j = ∑ j, (E j).card * f j := by
    have a (i) : C i = univ.filter (fun j => i ∈ E j) := by ext j; simp [em]
    simp_rw [a, sum_filter]
    rw [sum_comm]
    apply sum_congr rfl
    intro j _
    rw [← sum_filter, filter_mem_eq_inter, univ_inter, sum_const, nsmul_eq_mul]
  have deg (i) : (C i).card + (E i).card = G.degree i := by
    have e : E i = (G.neighborFinset i).filter (fun j => ¬ i < j) := by
      ext j
      simp only [E, mem_filter, mem_neighborFinset, not_lt]
      exact and_congr_right fun h => ⟨le_of_lt, fun l => lt_of_le_of_ne l h.ne.symm⟩
    rw [e, card_filter_add_card_filter_not, card_neighborFinset_eq_degree]
  have dg : ∑ j, G.degree j = 2 * (n-1) := by
    have h := ht.card_edgeFinset
    rw [Fintype.card_fin] at h
    rw [G.sum_degrees_eq_twice_card_edges, show G.edgeFinset.card = n-1 by omega]
  have ec : ∑ j, (E j).card = n-1 := by
    have h := count (fun _ => 1)
    simp only [sum_const, nsmul_eq_mul, mul_one] at h
    have l : ∑ i, (C i).card = ∑ i, (E i).card := by exact_mod_cast h
    simp_rw [← deg] at dg
    rw [sum_add_distrib] at dg
    omega
  have earlier (j) : (if j = o then 0 else 1) ≤ (E j).card := by
    split
    · omega
    · rename_i h
      obtain ⟨i,hi,ha⟩ := ho j (by have := (zero j).not.mp h; omega)
      exact card_pos.mpr ⟨i, by simp [E,ha.symm,hi]⟩
  have ee (j) : (E j).card = if j = o then 0 else 1 := by
    have hv : (∑ i : Fin n, if i = o then 0 else 1 : ℕ) = n-1 := by
      rw [← sum_erase_add _ _ (mem_univ o)]
      rw [sum_congr (g := fun _ => 1) rfl (fun i hi => if_neg (mem_erase.mp hi).1)]
      simp
    exact ((sum_eq_sum_iff_of_le (s := univ) (fun i _ => earlier i)).mp
      (hv.trans ec.symm) j (mem_univ _)).symm
  have sumC (f : Fin n → ℝ) : (∑ i, ∑ j ∈ C i, f j) + f o = ∑ j, f j := by
    rw [count]
    simp only [ee, apply_ite Nat.cast, Nat.cast_zero, Nat.cast_one, ite_mul, zero_mul, one_mul]
    rw [← sum_erase_add _ f (mem_univ o), ← sum_erase_add _ (fun x => if x = o then 0 else f x) (mem_univ o)]
    simp only [if_true, add_zero]
    exact congrArg (· + f o) (sum_congr rfl fun i hi => if_neg (mem_erase.mp hi).1)
  have dp (i) : 1 ≤ G.degree i := by
    have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr (by omega)
    exact ht.connected.preconnected.degree_pos_of_nontrivial i
  have pos (i) : 0 < D i := by unfold D; exact_mod_cast (show 0 < G.degree i from dp i)
  have H (i) (x) (hx : x ∈ C i) :
      ∑ y ∈ C i with x ≤ y, (1 / D i + 1 / D y) ≤ R x := by
    have l := (mem_filter.mp hx).2
    let F := fun (a b : Fin n) => if a.val < x.val ∧ x.val ≤ b.val then 1/D a + 1/D b else 0
    have nn (a b) : 0 ≤ F a b := by
      have := pos a
      have := pos b
      unfold F
      split <;> positivity
    change _ ≤ ∑ a, ∑ b ∈ G.neighborFinset a, F a b
    refine le_trans ?_ (single_le_sum (f := fun a => ∑ b ∈ G.neighborFinset a, F a b)
      (fun a _ => sum_nonneg (fun b _ => nn a b)) (mem_univ i))
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg
      (show ((C i).filter (x ≤ ·)) ⊆ G.neighborFinset i from
        (filter_subset _ _).trans (filter_subset _ _)) (fun b _ _ => nn i b))
    exact le_of_eq (sum_congr rfl fun y hy =>
      (if_pos (show i.val < x.val ∧ x.val ≤ y.val from ⟨l, (mem_filter.mp hy).2⟩)).symm)
  have rp (x) (hx : x ≠ o) : 0 < R x := by
    obtain ⟨i,l,a⟩ := ho x (by have := (zero x).not.mp hx; omega)
    have m : x ∈ C i := by simp [C,a,l]
    have h := H i x m
    have := pos i
    have := pos x
    exact lt_of_lt_of_le (sum_pos (fun j _ => by have := pos j; positivity)
      ⟨x, mem_filter.mpr ⟨m,le_rfl⟩⟩) h
  let R' := fun x => if x = o then 1 else R x
  have rp' (x) : 0 < R' x := by
    unfold R'
    split
    · norm_num
    · exact rp x (by assumption)
  have H' (i) (x) (hx : x ∈ C i) :
      ∑ y ∈ C i with x ≤ y, (1 / D i + 1 / D y) ≤ R' x := by
    have l := (mem_filter.mp hx).2
    have h : x ≠ o := by intro e; have := (zero x).mp e; omega
    simpa [R',h] using H i x hx
  have cdeg (i) : (C i).card + (if i = o then 0 else 1) = G.degree i := by rw [← ee, deg]
  have basic (i) := branch (C i) (G.degree i) (dp i) (by have := cdeg i; split at this <;> omega)
    (fun j => G.degree j) dp rp' (H' i)

  let W := fun i => ∑ j ∈ C i, 1/R' j
  let U := fun i => ∑ j ∈ C i, B j
  have bc (i) : W i ≤ U i := (basic i).1
  have root : W o ≤ U o + ((G.degree o:ℝ)-2)/3 ∧
      (W o = U o + ((G.degree o:ℝ)-2)/3 → G.degree o = 1 ∧ ∀ j ∈ C o, G.degree j ≤ 2) := by
    have co := cdeg o
    simp only [if_true] at co
    by_cases h : G.degree o = 1
    · obtain ⟨x,hx⟩ := card_eq_one.mp (show (C o).card = 1 by omega)
      have all (i : Fin n) (hi : 0 < i.val) (a : G.Adj o i) : i = x := by
        have : i ∈ C o := mem_filter.mpr ⟨(mem_neighborFinset G _ _).mpr a, hi⟩
        simpa [hx] using this
      have two : 2 ≤ G.degree x := by
        let j : Fin n := ⟨2, by omega⟩
        obtain ⟨a,l,r⟩ := ho j (by simp [j])
        have pa : 0 < a.val := by
          by_contra! h0
          have ea : a = o := (zero a).mpr (by omega)
          rw [ea] at r
          obtain ⟨w,hw,hw'⟩ := ho (⟨1,by omega⟩ : Fin n) (by simp)
          have ew : w = o := (zero w).mpr (by change w.val < 1 at hw; omega)
          rw [ew] at hw'
          have e := all j (by simp [j]) r
          have e' := all _ (by simp : (0:ℕ) < (⟨1, by omega⟩ : Fin n).val) hw'
          have := e.trans e'.symm
          simp [j,Fin.ext_iff] at this
        obtain ⟨b,m,t⟩ := ho a pa
        have eb : b = o := (zero b).mpr (by change a.val < 2 at l; omega)
        rw [eb] at t
        have ea := all a (by omega) t
        have hj : j ∈ C x := by subst a; exact mem_filter.mpr ⟨(mem_neighborFinset G _ _).mpr r,l⟩
        have := card_pos.mpr (show (C x).Nonempty from ⟨j,hj⟩)
        have := cdeg x
        have ne : x ≠ o := by subst a; exact (zero x).not.mpr (by omega)
        rw [if_neg ne] at this
        omega
      have r := H' o x (by simp [hx])
      simp only [hx, filter_singleton, le_refl, if_true, sum_singleton, h, D, Nat.cast_one, div_one] at r
      have a : (2:ℝ) ≤ G.degree x := by exact_mod_cast two
      have p := pos x
      unfold D at p
      have l := one_div_le_one_div_of_le (by positivity : 0 < (1:ℝ)+1/G.degree x) r
      have q : 1 / (1 + 1/(G.degree x:ℝ)) ≤ (G.degree x:ℝ)/3 := by field_simp; nlinarith
      simp only [W,U,hx,h,B,D,sum_singleton,Nat.cast_one,mem_singleton,forall_eq]
      refine ⟨by linarith, fun e => ⟨trivial, ?_⟩⟩
      have le : (G.degree x:ℝ)/3 ≤ 1 / (1 + 1/(G.degree x:ℝ)) := by linarith
      field_simp at le
      exact_mod_cast (by nlinarith : (G.degree x:ℝ) ≤ 2)
    · have hi : (2:ℝ) ≤ G.degree o := by exact_mod_cast (by have := dp o; omega : 2 ≤ G.degree o)
      refine ⟨by linarith [bc o], fun e => ?_⟩
      have h2 : G.degree o = 2 := by exact_mod_cast (by linarith [bc o] : (G.degree o:ℝ) = 2)
      obtain ⟨x,T,hx,rfl',ct,rx,hT⟩ := pop (C o) (m := 1) (by omega) (H' o)
      obtain ⟨y,rfl⟩ := card_eq_one.mp ct
      have ry := hT y (by simp)
      simp only [sum_singleton, filter_singleton, le_refl, if_true, D, h2] at rx ry
      have px := pos x
      have py := pos y
      unfold D at px py
      norm_num only [Nat.cast_ofNat] at rx ry
      have b := binary (a := G.degree y) (b := G.degree x) (r := 1/3 + 1/(G.degree y:ℝ))
        (s := R' x) (by exact_mod_cast dp y) (by exact_mod_cast dp x)
        (by have := dp y; exact_mod_cast (by omega : G.degree y = 1 ∨ G.degree y = 2 ∨ 3 ≤ G.degree y))
        (by have := dp x; exact_mod_cast (by omega : G.degree x = 1 ∨ 2 ≤ G.degree x))
      simp only [W, U, rfl', B, D, h2, sum_insert hx, sum_singleton] at e
      norm_num only [Nat.cast_ofNat] at e
      have v := one_div_lt_one_div_of_lt (by positivity : (0:ℝ) < 1/3 + 1/(G.degree y:ℝ))
        (by linarith : 1/3 + 1/(G.degree y:ℝ) < R' y)
      have u := one_div_le_one_div_of_le (by positivity : (0:ℝ) < 1/2 + 1/(G.degree y:ℝ))
        (by linarith : 1/2 + 1/(G.degree y:ℝ) ≤ R' y)
      exfalso
      have bb := b le_rfl (by linarith)
      linarith only [bb,v,e]

  have total : ∑ i, B i = ((2:ℝ)*(n-1)+n)/3 := by
    have h : (∑ i, (G.degree i:ℝ)) = 2*((n:ℝ)-1) := by
      exact_mod_cast (show (↑(∑ i, G.degree i):ℝ) = 2*((n:ℝ)-1) by
        rw [dg, Nat.cast_mul, Nat.cast_sub (by omega : 1 ≤ n)]; norm_num)
    simp only [B,D,← sum_div,sum_add_distrib,h,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  have cost : ∑ i, W i = ∑ k ∈ Ico 1 n, 1 / transmissionRate G k := by
    have l := sumC (fun j => 1/R' j)
    change (∑ i, W i) + 1/R' o = _ at l
    rw [← sum_erase_add _ (fun j => 1/R' j) (mem_univ o)] at l
    rw [add_right_cancel l]
    refine sum_bij (fun i _ => i.val) ?_ ?_ ?_ ?_
    · intro i hi
      have := (zero i).not.mp (mem_erase.mp hi).1
      exact mem_Ico.mpr ⟨by omega,i.isLt⟩
    · exact fun _ _ _ _ h => Fin.ext h
    · intro k hk
      obtain ⟨l,u⟩ := mem_Ico.mp hk
      exact ⟨⟨k,u⟩,mem_erase.mpr ⟨by simp [zero]; omega, mem_univ _⟩,rfl⟩
    · intro i hi
      simp [R',(mem_erase.mp hi).1,R]
  let V := fun i => U i + if i = o then ((G.degree o:ℝ)-2)/3 else 0
  have wv (i) : W i ≤ V i := by
    by_cases e : i = o
    · subst i; simpa [V] using root.1
    · simpa [V,e] using bc i
  have vtot : ∑ i, V i = (n:ℝ)-5/3 := by
    have su : (∑ i, U i) + B o = ∑ j, B j := sumC B
    rw [total] at su
    simp only [V,sum_add_distrib,sum_ite_eq',mem_univ,if_true]
    unfold B D at su
    linarith
  dsimp only
  rw [← cost, ← vtot]
  refine ⟨sum_le_sum (fun i _ => wv i), fun ht' => ?_⟩
  have eq := (sum_eq_sum_iff_of_le (s := univ) (fun i _ => wv i)).mp ht'
  obtain ⟨one,low⟩ := root.2 (by simpa [V] using eq o (mem_univ o))
  have small (i) : G.degree i ≤ 2 := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      by_cases e : i = o
      · subst i; omega
      obtain ⟨a,l,r⟩ := ho i (by have := (zero i).not.mp e; omega)
      have m : i ∈ C a := mem_filter.mpr ⟨(mem_neighborFinset G _ _).mpr r,l⟩
      by_cases f : a = o
      · subst a; exact low i m
      have hh := cdeg a
      rw [if_neg f] at hh
      have := ih a l
      exact (basic a).2 (by simpa [V,f,W,U,B,D] using eq a (mem_univ a)) (by omega) i m
  have unique (i j k) (h : j ∈ C i) (g : k ∈ C i) : j = k := by
    have ci := cdeg i
    have si := small i
    have : (C i).card ≤ 1 := by
      by_cases h0 : i = o
      · subst i; simp [one] at ci; omega
      · rw [if_neg h0] at ci; omega
    exact card_le_one.mp this j h k g
  have next (j : Fin n) (p : 0 < j.val) : ∀ i, i < j → G.Adj i j → i.val+1 = j.val := by
    induction j using WellFoundedLT.induction with
    | ind j ih =>
      intro i l a
      by_contra h
      let k : Fin n := ⟨i.val+1, by omega⟩
      obtain ⟨b,t,u⟩ := ho k (by simp [k])
      have kl : k < j := by change i.val + 1 < j.val; omega
      have e := ih k kl (by simp [k]) b t u
      have bi : b = i := Fin.ext (by simp [k] at e; omega)
      subst b
      have := unique i j k (mem_filter.mpr ⟨(mem_neighborFinset G _ _).mpr a,l⟩)
        (mem_filter.mpr ⟨(mem_neighborFinset G _ _).mpr u,t⟩)
      exact kl.ne this.symm
  have step (i j : Fin n) (h : i.val+1 = j.val) : G.Adj i j := by
    have p : 0 < j.val := by omega
    obtain ⟨k,l,r⟩ := ho j p
    have := next j p k l r
    rwa [show i = k from Fin.ext (by omega)]
  intro i j
  constructor
  · intro a
    rcases lt_or_gt_of_ne a.ne with h|h
    · exact Or.inl (next j (by omega) i h a)
    · exact Or.inr (next i (by omega) j h a.symm)
  · rintro (h|h)
    · exact step i j h
    · exact (step j i h).symm

#print axioms orderedTreeWaiting
