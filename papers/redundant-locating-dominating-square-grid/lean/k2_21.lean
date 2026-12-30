-- Redundant locating-dominating sets in the square grid have minimum density 7/16 — Theorem 1, inequality (2).
import Mathlib

abbrev GridPoint := ℤ × ℤ

def gridReports (S : Set GridPoint) (v : GridPoint) :=
  {u ∈ S | |u.1 - v.1| + |u.2 - v.2| = 1}

def gridLD (S : Set GridPoint) : Prop :=
  (∀ v ∉ S, (gridReports S v).Nonempty) ∧
    ∀ u ∉ S, ∀ v ∉ S, u ≠ v → gridReports S u ≠ gridReports S v

set_option linter.unusedSimpArgs false
set_option maxHeartbeats 900000
set_option maxHeartbeats 4000000 in
private theorem grWindow (a b c d p x y z u w t q : ℤ)
    (ha : a = 0 ∨ a = 1)
    (hb : b = 0 ∨ b = 1)
    (hc : c = 0 ∨ c = 1)
    (hd : d = 0 ∨ d = 1)
    (hp : p = 0 ∨ p = 1)
    (hx : x = 0 ∨ x = 1)
    (hy : y = 0 ∨ y = 1)
    (hz : z = 0 ∨ z = 1)
    (hu : u = 0 ∨ u = 1)
    (hw : w = 0 ∨ w = 1)
    (ht : t = 0 ∨ t = 1)
    (hq : q = 0 ∨ q = 1)
    (h0 : 2 ≤ a + p + x + b + d)
    (h1 : 2 ≤ b + y + z + a + c)
    (h2 : 2 ≤ c + u + w + b + d)
    (h3 : 2 ≤ d + t + q + a + c)
    (h4 : 2 ≤ a + p + x + c + u + w)
    (h5 : 2 ≤ b + y + z + d + t + q)
    : 14 ≤ 8 * (a + b + c + d)
      + (x * (1 - a + b + y) - a * (1 - d + c + b) + p * d * t - x * b * c)
      + (p * (1 - a + d + q) - a * (1 - b + c + d) + x * b * z - p * d * c)
      + (z * (1 - b + c + u) - b * (1 - a + d + c) + y * a * p - z * c * d)
      + (y * (1 - b + a + x) - b * (1 - c + d + a) + z * c * w - y * a * d)
      + (w * (1 - c + d + t) - c * (1 - b + a + d) + u * b * y - w * d * a)
      + (u * (1 - c + b + z) - c * (1 - d + a + b) + w * d * q - u * b * a)
      + (q * (1 - d + a + p) - d * (1 - c + b + a) + t * c * u - q * a * b)
      + (t * (1 - d + c + w) - d * (1 - a + b + c) + q * a * x - t * c * b) := by
  have np : 0 ≤ p := by omega
  have nx : 0 ≤ x := by omega
  have ny : 0 ≤ y := by omega
  have nz : 0 ≤ z := by omega
  have nu : 0 ≤ u := by omega
  have nw : 0 ≤ w := by omega
  have nt : 0 ≤ t := by omega
  have nq : 0 ≤ q := by omega
  have hpy := mul_nonneg np ny
  have hpz := mul_nonneg np nz
  have hxy := mul_nonneg nx ny
  have hxz := mul_nonneg nx nz
  have hyu := mul_nonneg ny nu
  have hyw := mul_nonneg ny nw
  have hzu := mul_nonneg nz nu
  have hzw := mul_nonneg nz nw
  have hut := mul_nonneg nu nt
  have huq := mul_nonneg nu nq
  have hwt := mul_nonneg nw nt
  have hwq := mul_nonneg nw nq
  have htp := mul_nonneg nt np
  have htx := mul_nonneg nt nx
  have hqp := mul_nonneg nq np
  have hqx := mul_nonneg nq nx
  have lxy : 1 ≤ p + x → y ≤ p * y + x * y := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h ny
  have lxq : 1 ≤ p + x → q ≤ p * q + x * q := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nq
  have lzu : 1 ≤ y + z → u ≤ y * u + z * u := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nu
  have lzx : 1 ≤ y + z → x ≤ y * x + z * x := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nx
  have lwt : 1 ≤ u + w → t ≤ u * t + w * t := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nt
  have lwz : 1 ≤ u + w → z ≤ u * z + w * z := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nz
  have lqp : 1 ≤ t + q → p ≤ t * p + q * p := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h np
  have lqw : 1 ≤ t + q → w ≤ t * w + q * w := by
    intro h
    simpa only [add_mul, one_mul] using mul_le_mul_of_nonneg_right h nw
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;> rcases hd with rfl | rfl
  · have ep : p = 1 := by omega
    subst p
    have ex : x = 1 := by omega
    subst x
    have ey : y = 1 := by omega
    subst y
    have ez : z = 1 := by omega
    subst z
    have eu : u = 1 := by omega
    subst u
    have ew : w = 1 := by omega
    subst w
    have et : t = 1 := by omega
    subst t
    have eq : q = 1 := by omega
    subst q
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have ey : y = 1 := by omega
    subst y
    have ez : z = 1 := by omega
    subst z
    have zqp := lqp (by omega)
    have zqw := lqw (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have ep : p = 1 := by omega
    subst p
    have ex : x = 1 := by omega
    subst x
    have zwt := lwt (by omega)
    have zwz := lwz (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have et : t = 1 := by omega
    subst t
    have eq : q = 1 := by omega
    subst q
    have zzu := lzu (by omega)
    have zzx := lzx (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have zzu := lzu (by omega)
    have zzx := lzx (by omega)
    have zqp := lqp (by omega)
    have zqw := lqw (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have eu : u = 1 := by omega
    subst u
    have ew : w = 1 := by omega
    subst w
    have zxy := lxy (by omega)
    have zxq := lxq (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · have zxy := lxy (by omega)
    have zxq := lxq (by omega)
    have zwt := lwt (by omega)
    have zwz := lwz (by omega)
    simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega
  · simp only [mul_add, add_mul, mul_comm, zero_mul, mul_zero, one_mul, mul_one, sub_zero, add_zero, zero_add, sub_self] at *
    omega

open scoped Classical
open Finset
private theorem grGet {S : Set GridPoint} (h : gridLD S)
    (red : ∀ v ∈ S, gridLD (S \ {v})) (P : GridPoint → Prop)
    (test : ∀ T : Set GridPoint, gridLD T → ∃ v ∈ T, P v) :
    ∃ u ∈ S, ∃ v ∈ S, u ≠ v ∧ P u ∧ P v := by
  obtain ⟨u, hu, pu⟩ := test S h
  obtain ⟨v, ⟨hv, hne⟩, pv⟩ := test _ (red u hu)
  exact ⟨u, hu, v, hv, fun e => hne e.symm, pu, pv⟩

private theorem grOutside (T : Set GridPoint) (h : gridLD T) (v : GridPoint) :
    ∃ u ∈ T, u = v ∨ |u.1 - v.1| + |u.2 - v.2| = 1 := by
  by_cases hv : v ∈ T
  · exact ⟨v, hv, Or.inl rfl⟩
  obtain ⟨u, hu, e⟩ := h.1 v hv
  exact ⟨u, hu, Or.inr e⟩

private theorem grDist (T : Set GridPoint) (h : gridLD T) (v w : GridPoint) (hne : v ≠ w) :
    ∃ u ∈ T, u = v ∨ u = w ∨
      ((|u.1 - v.1| + |u.2 - v.2| = 1 ∧ |u.1 - w.1| + |u.2 - w.2| ≠ 1) ∨
       (|u.1 - v.1| + |u.2 - v.2| ≠ 1 ∧ |u.1 - w.1| + |u.2 - w.2| = 1)) := by
  by_cases hv : v ∈ T
  · exact ⟨v, hv, .inl rfl⟩
  by_cases hw : w ∈ T
  · exact ⟨w, hw, .inr (.inl rfl)⟩
  by_contra! hn
  apply h.2 v hv w hw hne
  ext u
  simp only [gridReports, Set.mem_ofPred_eq]
  by_cases hu : u ∈ T
  · have e := hn u hu
    tauto
  · simp [hu]

private theorem grGather5 (S : Set GridPoint) (a b c d e : GridPoint)
    (h : ∃ u ∈ S, ∃ v ∈ S, u ≠ v ∧ (u = a ∨ u = b ∨ u = c ∨ u = d ∨ u = e) ∧ (v = a ∨ v = b ∨ v = c ∨ v = d ∨ v = e)) :
    2 ≤ (if a ∈ S then (1 : ℤ) else 0) + (if b ∈ S then (1 : ℤ) else 0) + (if c ∈ S then (1 : ℤ) else 0) + (if d ∈ S then (1 : ℤ) else 0) + (if e ∈ S then (1 : ℤ) else 0) := by
  obtain ⟨u, hu, v, hv, hne, p, q⟩ := h
  have na : (0 : ℤ) ≤ (if a ∈ S then 1 else 0) := by split <;> decide
  have nb : (0 : ℤ) ≤ (if b ∈ S then 1 else 0) := by split <;> decide
  have nc : (0 : ℤ) ≤ (if c ∈ S then 1 else 0) := by split <;> decide
  have nd : (0 : ℤ) ≤ (if d ∈ S then 1 else 0) := by split <;> decide
  have ne : (0 : ℤ) ≤ (if e ∈ S then 1 else 0) := by split <;> decide
  rcases p with rfl | rfl | rfl | rfl | rfl <;> rcases q with rfl | rfl | rfl | rfl | rfl <;> first | exact (hne rfl).elim | (rw [if_pos hu, if_pos hv]; omega)

private theorem grGather6 (S : Set GridPoint) (a b c d e f : GridPoint)
    (h : ∃ u ∈ S, ∃ v ∈ S, u ≠ v ∧ (u = a ∨ u = b ∨ u = c ∨ u = d ∨ u = e ∨ u = f) ∧ (v = a ∨ v = b ∨ v = c ∨ v = d ∨ v = e ∨ v = f)) :
    2 ≤ (if a ∈ S then (1 : ℤ) else 0) + (if b ∈ S then (1 : ℤ) else 0) + (if c ∈ S then (1 : ℤ) else 0) + (if d ∈ S then (1 : ℤ) else 0) + (if e ∈ S then (1 : ℤ) else 0) + (if f ∈ S then (1 : ℤ) else 0) := by
  obtain ⟨u, hu, v, hv, hne, p, q⟩ := h
  have na : (0 : ℤ) ≤ (if a ∈ S then 1 else 0) := by split <;> decide
  have nb : (0 : ℤ) ≤ (if b ∈ S then 1 else 0) := by split <;> decide
  have nc : (0 : ℤ) ≤ (if c ∈ S then 1 else 0) := by split <;> decide
  have nd : (0 : ℤ) ≤ (if d ∈ S then 1 else 0) := by split <;> decide
  have ne : (0 : ℤ) ≤ (if e ∈ S then 1 else 0) := by split <;> decide
  have nf : (0 : ℤ) ≤ (if f ∈ S then 1 else 0) := by split <;> decide
  rcases p with rfl | rfl | rfl | rfl | rfl | rfl <;> rcases q with rfl | rfl | rfl | rfl | rfl | rfl <;> first | exact (hne rfl).elim | (rw [if_pos hu, if_pos hv]; omega)

private theorem grRaw0 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if (i, j) ∈ S then (1 : ℤ) else 0) + (if ((i - 1), j) ∈ S then (1 : ℤ) else 0) + (if (i, (j - 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), j) ∈ S then (1 : ℤ) else 0) + (if (i, (j + 1)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather5
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grOutside T ht (i, j)
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega

private theorem grRaw1 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if ((i + 1), j) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j - 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 2), j) ∈ S then (1 : ℤ) else 0) + (if (i, j) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j + 1)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather5
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grOutside T ht ((i + 1), j)
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega

private theorem grRaw2 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if ((i + 1), (j + 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 2), (j + 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j + 2)) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), j) ∈ S then (1 : ℤ) else 0) + (if (i, (j + 1)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather5
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grOutside T ht ((i + 1), (j + 1))
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega

private theorem grRaw3 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if (i, (j + 1)) ∈ S then (1 : ℤ) else 0) + (if (i, (j + 2)) ∈ S then (1 : ℤ) else 0) + (if ((i - 1), (j + 1)) ∈ S then (1 : ℤ) else 0) + (if (i, j) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j + 1)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather5
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grOutside T ht (i, (j + 1))
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega

private theorem grRaw4 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if (i, j) ∈ S then (1 : ℤ) else 0) + (if ((i - 1), j) ∈ S then (1 : ℤ) else 0) + (if (i, (j - 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j + 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 2), (j + 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j + 2)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather6
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grDist T ht (i, j) ((i + 1), (j + 1)) (by simp)
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega

private theorem grRaw5 (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v})) (i j : ℤ) :
    2 ≤ (if ((i + 1), j) ∈ S then (1 : ℤ) else 0) + (if ((i + 1), (j - 1)) ∈ S then (1 : ℤ) else 0) + (if ((i + 2), j) ∈ S then (1 : ℤ) else 0) + (if (i, (j + 1)) ∈ S then (1 : ℤ) else 0) + (if (i, (j + 2)) ∈ S then (1 : ℤ) else 0) + (if ((i - 1), (j + 1)) ∈ S then (1 : ℤ) else 0) := by
  apply grGather6
  apply grGet h red
  intro T ht
  obtain ⟨⟨r,s⟩, hu, e⟩ := grDist T ht ((i + 1), j) (i, (j + 1)) (by simp)
  refine ⟨(r,s), hu, ?_⟩
  simp only [Prod.mk.injEq, abs_eq_max_neg] at e ⊢
  omega


set_option maxHeartbeats 1500000 in
private theorem grPad (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v}))
    (a b M N : ℤ) (hm : 0 < M) (hn : 0 < N)
    (F : ℤ → ℤ → ℤ)
    (hf : ∀ i j, F i j = if i % M = M - 1 ∨ j % N = N - 1 ∨
      (a + i % M, b + j % N) ∈ S then 1 else 0)
    (i j : ℤ) :
    14 ≤ 8 * (F i j + F (i + 1) j + F (i + 1) (j + 1) + F i (j + 1))
      + (F i (j - 1) * (1 - F i j + F (i + 1) j + F (i + 1) (j - 1)) - F i j * (1 - F i (j + 1) + F (i + 1) (j + 1) + F (i + 1) j) + F (i - 1) j * F i (j + 1) * F i (j + 2) - F i (j - 1) * F (i + 1) j * F (i + 1) (j + 1))
      + (F (i - 1) j * (1 - F i j + F i (j + 1) + F (i - 1) (j + 1)) - F i j * (1 - F (i + 1) j + F (i + 1) (j + 1) + F i (j + 1)) + F i (j - 1) * F (i + 1) j * F (i + 2) j - F (i - 1) j * F i (j + 1) * F (i + 1) (j + 1))
      + (F (i + 2) j * (1 - F (i + 1) j + F (i + 1) (j + 1) + F (i + 2) (j + 1)) - F (i + 1) j * (1 - F i j + F i (j + 1) + F (i + 1) (j + 1)) + F (i + 1) (j - 1) * F i j * F (i - 1) j - F (i + 2) j * F (i + 1) (j + 1) * F i (j + 1))
      + (F (i + 1) (j - 1) * (1 - F (i + 1) j + F i j + F i (j - 1)) - F (i + 1) j * (1 - F (i + 1) (j + 1) + F i (j + 1) + F i j) + F (i + 2) j * F (i + 1) (j + 1) * F (i + 1) (j + 2) - F (i + 1) (j - 1) * F i j * F i (j + 1))
      + (F (i + 1) (j + 2) * (1 - F (i + 1) (j + 1) + F i (j + 1) + F i (j + 2)) - F (i + 1) (j + 1) * (1 - F (i + 1) j + F i j + F i (j + 1)) + F (i + 2) (j + 1) * F (i + 1) j * F (i + 1) (j - 1) - F (i + 1) (j + 2) * F i (j + 1) * F i j)
      + (F (i + 2) (j + 1) * (1 - F (i + 1) (j + 1) + F (i + 1) j + F (i + 2) j) - F (i + 1) (j + 1) * (1 - F i (j + 1) + F i j + F (i + 1) j) + F (i + 1) (j + 2) * F i (j + 1) * F (i - 1) (j + 1) - F (i + 2) (j + 1) * F (i + 1) j * F i j)
      + (F (i - 1) (j + 1) * (1 - F i (j + 1) + F i j + F (i - 1) j) - F i (j + 1) * (1 - F (i + 1) (j + 1) + F (i + 1) j + F i j) + F i (j + 2) * F (i + 1) (j + 1) * F (i + 2) (j + 1) - F (i - 1) (j + 1) * F i j * F (i + 1) j)
      + (F i (j + 2) * (1 - F i (j + 1) + F (i + 1) (j + 1) + F (i + 1) (j + 2)) - F i (j + 1) * (1 - F i j + F (i + 1) j + F (i + 1) (j + 1)) + F (i - 1) (j + 1) * F i j * F i (j - 1) - F i (j + 2) * F (i + 1) (j + 1) * F (i + 1) j) := by
  have bit (r s : ℤ) : F r s = 0 ∨ F r s = 1 := by rw [hf]; split <;> simp
  have line (r s : ℤ) (hl : r % M = M - 1 ∨ s % N = N - 1) : F r s = 1 := by
    rw [hf, if_pos]; tauto
  have near (r s : ℤ) (hr : r % M ≠ M - 1) (hs : s % N ≠ N - 1)
      (x y : ℤ) (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1) :
      (if (a + r % M + x, b + s % N + y) ∈ S then (1 : ℤ) else 0) ≤ F (r+x) (s+y) := by
    have ex := Int.emod_nonneg r hm.ne'
    have fx := Int.emod_lt_of_pos r hm
    have ey := Int.emod_nonneg s hn.ne'
    have fy := Int.emod_lt_of_pos s hn
    rw [hf, ← Int.emod_add_emod r M x, ← Int.emod_add_emod s N y]
    by_cases h1 : r % M + x < 0
    · have he : (r % M + x) % M = M - 1 := by
        rw [show r % M + x = -1 by omega, ← Int.add_emod_right (-1) M, Int.emod_eq_of_lt (by omega) (by omega)]; omega
      simp only [he, true_or, or_true, if_true]; split <;> decide
    by_cases h2 : s % N + y < 0
    · have he : (s % N + y) % N = N - 1 := by
        rw [show s % N + y = -1 by omega, ← Int.add_emod_right (-1) N, Int.emod_eq_of_lt (by omega) (by omega)]; omega
      simp only [he, true_or, or_true, if_true]; split <;> decide
    rw [Int.emod_eq_of_lt (a := r % M + x) (by omega) (by omega), Int.emod_eq_of_lt (a := s % N + y) (by omega) (by omega),
      ← add_assoc a (r % M) x, ← add_assoc b (s % N) y]
    split <;> split <;> first | decide | tauto
  apply grWindow (F i j) (F (i + 1) j) (F (i + 1) (j + 1)) (F i (j + 1)) (F (i - 1) j) (F i (j - 1)) (F (i + 1) (j - 1)) (F (i + 2) j) (F (i + 2) (j + 1)) (F (i + 1) (j + 2)) (F i (j + 2)) (F (i - 1) (j + 1))
    (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _) (bit _ _)
  · by_cases ha0 : (i) % M = M - 1
    · have e1 : F i j = 1 := line _ _ (Or.inl ha0)
      have e2 : F i (j - 1) = 1 := line _ _ (Or.inl ha0)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      omega
    by_cases ha1 : (j) % N = N - 1
    · have e1 : F i j = 1 := line _ _ (Or.inr ha1)
      have e2 : F (i - 1) j = 1 := line _ _ (Or.inr ha1)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      omega
    have raw := grRaw0 S h red (a + i % M) (b + j % N)
    have ea := near _ _ ha0 ha1 (0) (0) (by decide) (by decide)
    have ep := near _ _ ha0 ha1 (-1) (0) (by decide) (by decide)
    have ex := near _ _ ha0 ha1 (0) (-1) (by decide) (by decide)
    have eb := near _ _ ha0 ha1 (1) (0) (by decide) (by decide)
    have ed := near _ _ ha0 ha1 (0) (1) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide] at raw ea ep ex eb ed ⊢
    linarith only [raw, ea, ep, ex, eb, ed]
  · by_cases hb0 : (i + 1) % M = M - 1
    · have e1 : F (i + 1) j = 1 := line _ _ (Or.inl hb0)
      have e2 : F (i + 1) (j - 1) = 1 := line _ _ (Or.inl hb0)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have na : 0 ≤ F i j := by have := bit i j; omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      omega
    by_cases hb1 : (j) % N = N - 1
    · have e1 : F (i + 1) j = 1 := line _ _ (Or.inr hb1)
      have e2 : F (i + 2) j = 1 := line _ _ (Or.inr hb1)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have na : 0 ≤ F i j := by have := bit i j; omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      omega
    have raw := grRaw1 S h red (a + (i + 1) % M - 1) (b + j % N)
    have eb := near _ _ hb0 hb1 (0) (0) (by decide) (by decide)
    have ey := near _ _ hb0 hb1 (0) (-1) (by decide) (by decide)
    have ez := near _ _ hb0 hb1 (1) (0) (by decide) (by decide)
    have ea := near _ _ hb0 hb1 (-1) (0) (by decide) (by decide)
    have ec := near _ _ hb0 hb1 (0) (1) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide] at raw eb ey ez ea ec ⊢
    linarith only [raw, eb, ey, ez, ea, ec]
  · by_cases hc0 : (i + 1) % M = M - 1
    · have e1 : F (i + 1) (j + 1) = 1 := line _ _ (Or.inl hc0)
      have e2 : F (i + 1) (j + 2) = 1 := line _ _ (Or.inl hc0)
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      omega
    by_cases hc1 : (j + 1) % N = N - 1
    · have e1 : F (i + 1) (j + 1) = 1 := line _ _ (Or.inr hc1)
      have e2 : F (i + 2) (j + 1) = 1 := line _ _ (Or.inr hc1)
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      omega
    have raw := grRaw2 S h red (a + (i + 1) % M - 1) (b + (j + 1) % N - 1)
    have ec := near _ _ hc0 hc1 (0) (0) (by decide) (by decide)
    have eu := near _ _ hc0 hc1 (1) (0) (by decide) (by decide)
    have ew := near _ _ hc0 hc1 (0) (1) (by decide) (by decide)
    have eb := near _ _ hc0 hc1 (0) (-1) (by decide) (by decide)
    have ed := near _ _ hc0 hc1 (-1) (0) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide] at raw ec eu ew eb ed ⊢
    linarith only [raw, ec, eu, ew, eb, ed]
  · by_cases hd0 : (i) % M = M - 1
    · have e1 : F i (j + 1) = 1 := line _ _ (Or.inl hd0)
      have e2 : F i (j + 2) = 1 := line _ _ (Or.inl hd0)
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      have na : 0 ≤ F i j := by have := bit i j; omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      omega
    by_cases hd1 : (j + 1) % N = N - 1
    · have e1 : F i (j + 1) = 1 := line _ _ (Or.inr hd1)
      have e2 : F (i - 1) (j + 1) = 1 := line _ _ (Or.inr hd1)
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      have na : 0 ≤ F i j := by have := bit i j; omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      omega
    have raw := grRaw3 S h red (a + i % M) (b + (j + 1) % N - 1)
    have ed := near _ _ hd0 hd1 (0) (0) (by decide) (by decide)
    have et := near _ _ hd0 hd1 (0) (1) (by decide) (by decide)
    have eq := near _ _ hd0 hd1 (-1) (0) (by decide) (by decide)
    have ea := near _ _ hd0 hd1 (0) (-1) (by decide) (by decide)
    have ec := near _ _ hd0 hd1 (1) (0) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide] at raw ed et eq ea ec ⊢
    linarith only [raw, ed, et, eq, ea, ec]
  · by_cases ha0 : (i) % M = M - 1
    · have e1 : F i j = 1 := line _ _ (Or.inl ha0)
      have e2 : F i (j - 1) = 1 := line _ _ (Or.inl ha0)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      omega
    by_cases ha1 : (j) % N = N - 1
    · have e1 : F i j = 1 := line _ _ (Or.inr ha1)
      have e2 : F (i - 1) j = 1 := line _ _ (Or.inr ha1)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      omega
    by_cases hc0 : (i + 1) % M = M - 1
    · have e1 : F (i + 1) (j + 1) = 1 := line _ _ (Or.inl hc0)
      have e2 : F (i + 1) (j + 2) = 1 := line _ _ (Or.inl hc0)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      omega
    by_cases hc1 : (j + 1) % N = N - 1
    · have e1 : F (i + 1) (j + 1) = 1 := line _ _ (Or.inr hc1)
      have e2 : F (i + 2) (j + 1) = 1 := line _ _ (Or.inr hc1)
      have na : 0 ≤ F i j := by have := bit i j; omega
      have np : 0 ≤ F (i - 1) j := by have := bit (i - 1) j; omega
      have nx : 0 ≤ F i (j - 1) := by have := bit i (j - 1); omega
      have nc : 0 ≤ F (i + 1) (j + 1) := by have := bit (i + 1) (j + 1); omega
      have nu : 0 ≤ F (i + 2) (j + 1) := by have := bit (i + 2) (j + 1); omega
      have nw : 0 ≤ F (i + 1) (j + 2) := by have := bit (i + 1) (j + 2); omega
      omega
    have raw := grRaw4 S h red (a + i % M) (b + j % N)
    have ix : (i+1) % M = i % M + 1 := by
      rw [← Int.emod_add_emod i M 1, Int.emod_eq_of_lt (a := i % M + 1) (by have := Int.emod_nonneg i hm.ne'; omega) (by have := Int.emod_lt_of_pos i hm; omega)]
    have jy : (j+1) % N = j % N + 1 := by
      rw [← Int.emod_add_emod j N 1, Int.emod_eq_of_lt (a := j % N + 1) (by have := Int.emod_nonneg j hn.ne'; omega) (by have := Int.emod_lt_of_pos j hn; omega)]
    have ea := near _ _ ha0 ha1 (0) (0) (by decide) (by decide)
    have ep := near _ _ ha0 ha1 (-1) (0) (by decide) (by decide)
    have ex := near _ _ ha0 ha1 (0) (-1) (by decide) (by decide)
    have ec := near _ _ hc0 hc1 (0) (0) (by decide) (by decide)
    have eu := near _ _ hc0 hc1 (1) (0) (by decide) (by decide)
    have ew := near _ _ hc0 hc1 (0) (1) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide, ix, jy] at raw ea ep ex ec eu ew ⊢
    linarith only [raw, ea, ep, ex, ec, eu, ew]
  · by_cases hb0 : (i + 1) % M = M - 1
    · have e1 : F (i + 1) j = 1 := line _ _ (Or.inl hb0)
      have e2 : F (i + 1) (j - 1) = 1 := line _ _ (Or.inl hb0)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      omega
    by_cases hb1 : (j) % N = N - 1
    · have e1 : F (i + 1) j = 1 := line _ _ (Or.inr hb1)
      have e2 : F (i + 2) j = 1 := line _ _ (Or.inr hb1)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      omega
    by_cases hd0 : (i) % M = M - 1
    · have e1 : F i (j + 1) = 1 := line _ _ (Or.inl hd0)
      have e2 : F i (j + 2) = 1 := line _ _ (Or.inl hd0)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      omega
    by_cases hd1 : (j + 1) % N = N - 1
    · have e1 : F i (j + 1) = 1 := line _ _ (Or.inr hd1)
      have e2 : F (i - 1) (j + 1) = 1 := line _ _ (Or.inr hd1)
      have nb : 0 ≤ F (i + 1) j := by have := bit (i + 1) j; omega
      have ny : 0 ≤ F (i + 1) (j - 1) := by have := bit (i + 1) (j - 1); omega
      have nz : 0 ≤ F (i + 2) j := by have := bit (i + 2) j; omega
      have nd : 0 ≤ F i (j + 1) := by have := bit i (j + 1); omega
      have nt : 0 ≤ F i (j + 2) := by have := bit i (j + 2); omega
      have nq : 0 ≤ F (i - 1) (j + 1) := by have := bit (i - 1) (j + 1); omega
      omega
    have raw := grRaw5 S h red (a + i % M) (b + j % N)
    have ix : (i+1) % M = i % M + 1 := by
      rw [← Int.emod_add_emod i M 1, Int.emod_eq_of_lt (a := i % M + 1) (by have := Int.emod_nonneg i hm.ne'; omega) (by have := Int.emod_lt_of_pos i hm; omega)]
    have jy : (j+1) % N = j % N + 1 := by
      rw [← Int.emod_add_emod j N 1, Int.emod_eq_of_lt (a := j % N + 1) (by have := Int.emod_nonneg j hn.ne'; omega) (by have := Int.emod_lt_of_pos j hn; omega)]
    have eb := near _ _ hb0 hb1 (0) (0) (by decide) (by decide)
    have ey := near _ _ hb0 hb1 (0) (-1) (by decide) (by decide)
    have ez := near _ _ hb0 hb1 (1) (0) (by decide) (by decide)
    have ed := near _ _ hd0 hd1 (0) (0) (by decide) (by decide)
    have et := near _ _ hd0 hd1 (0) (1) (by decide) (by decide)
    have eq := near _ _ hd0 hd1 (-1) (0) (by decide) (by decide)
    simp only [add_zero, sub_eq_add_neg, add_assoc, add_neg_cancel, neg_add_cancel, show (-1 : ℤ) + 2 = 1 by decide, show (1 : ℤ) + 1 = 2 by decide, ix, jy] at raw eb ey ez ed et eq ⊢
    linarith only [raw, eb, ey, ez, ed, et, eq]

private theorem grShift (M : ℤ) (hm : 0 < M) (f : ℤ → ℤ)
    (hp : ∀ i, f (i % M) = f i) (k : ℤ) :
    ∑ i ∈ Ico 0 M, f (i+k) = ∑ i ∈ Ico 0 M, f i := by
  have inv (i : ℤ) (hi : i ∈ Ico 0 M) (z : ℤ) :
      ((i + z) % M - z) % M = i := by
    rw [Int.emod_sub_emod, add_sub_cancel_right, Int.emod_eq_of_lt (mem_Ico.mp hi).1 (mem_Ico.mp hi).2]
  apply sum_bij (fun i _ => (i+k) % M)
  · exact fun i _ => mem_Ico.mpr ⟨Int.emod_nonneg _ hm.ne', Int.emod_lt_of_pos _ hm⟩
  · intro i hi j hj e
    rw [← inv i hi k, ← inv j hj k, e]
  · intro i hi
    refine ⟨(i + -k) % M, mem_Ico.mpr ⟨Int.emod_nonneg _ hm.ne', Int.emod_lt_of_pos _ hm⟩, ?_⟩
    rw [Int.emod_add_emod, neg_add_cancel_right, Int.emod_eq_of_lt (mem_Ico.mp hi).1 (mem_Ico.mp hi).2]
  · exact fun i _ => (hp _).symm

private theorem grMove (M N : ℤ) (hm : 0 < M) (hn : 0 < N) (g : ℤ → ℤ → ℤ)
    (hp : ∀ i j, g (i % M) (j % N) = g i j) (x y : ℤ) :
    ∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, g (i+x) (j+y) =
    ∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, g i j := by
  have hx (i j : ℤ) : g (i % M) j = g i j := by
    have e := hp (i % M) j
    rw [Int.emod_emod] at e
    exact e.symm.trans (hp i j)
  have hy (i j : ℤ) : g i (j % N) = g i j := by
    have e := hp i (j % N)
    rw [Int.emod_emod] at e
    exact e.symm.trans (hp i j)
  calc
    _ = ∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, g (i+x) j := by
      exact sum_congr rfl fun i _ => grShift N hn _ (hy (i+x)) y
    _ = _ := grShift M hm (fun i => ∑ j ∈ Ico 0 N, g i j)
      (fun i => sum_congr rfl fun j _ => hx i j) x

set_option maxHeartbeats 4000000 in
private theorem grTotal (S : Set GridPoint) (h : gridLD S) (red : ∀ v ∈ S, gridLD (S \ {v}))
    (a b M N : ℤ) (hm : 0 < M) (hn : 0 < N)
    (F : ℤ → ℤ → ℤ)
    (hf : ∀ i j, F i j = if i % M = M - 1 ∨ j % N = N - 1 ∨
      (a + i % M, b + j % N) ∈ S then 1 else 0) :
    14 * M * N ≤ 32 * ∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j := by
  have bound := sum_le_sum (s := Ico 0 M) fun i _ =>
    sum_le_sum (s := Ico 0 N) fun j _ => grPad S h red a b M N hm hn F hf i j
  have size : (↑(Ico (0 : ℤ) M).card : ℤ) = M := by simp [Int.card_Ico, hm.le]
  have size' : (↑(Ico (0 : ℤ) N).card : ℤ) = N := by simp [Int.card_Ico, hn.le]
  simp only [sum_add_distrib, sum_sub_distrib, ← Finset.mul_sum, sum_const, nsmul_eq_mul, size, size'] at bound
  have move0 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) j) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j) := by
    have he := grMove M N hm hn (fun i j => F i j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (0)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero, show ∀ z : ℤ, z + (0) = z by intro z; ring] using he
  have move1 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j) := by
    have he := grMove M N hm hn (fun i j => F i j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero] using he
  have move2 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j) := by
    have he := grMove M N hm hn (fun i j => F i j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (0) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (0) = z by intro z; ring, add_zero] using he
  have move3 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j - 1) * (1 - F i j + F (i + 1) j + F (i + 1) (j - 1))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j * (1 - F i (j + 1) + F (i + 1) (j + 1) + F (i + 1) j)) := by
    have he := grMove M N hm hn (fun i j => F i j * (1 - F i (j + 1) + F (i + 1) (j + 1) + F (i + 1) j)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (0) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring] using he
  have move4 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) j * F i (j + 1) * F i (j + 2)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j - 1) * F (i + 1) j * F (i + 1) (j + 1)) := by
    have he := grMove M N hm hn (fun i j => F i (j - 1) * F (i + 1) j * F (i + 1) (j + 1)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (1) - 1 = z by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring] using he
  have move5 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) j * (1 - F i j + F i (j + 1) + F (i - 1) (j + 1))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j * (1 - F (i + 1) j + F (i + 1) (j + 1) + F i (j + 1))) := by
    have he := grMove M N hm hn (fun i j => F i j * (1 - F (i + 1) j + F (i + 1) (j + 1) + F i (j + 1))) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (0)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring] using he
  have move6 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j - 1) * F (i + 1) j * F (i + 2) j) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) j * F i (j + 1) * F (i + 1) (j + 1)) := by
    have he := grMove M N hm hn (fun i j => F (i - 1) j * F i (j + 1) * F (i + 1) (j + 1)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (1) - 1 = z by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring] using he
  have move7 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) j * (1 - F (i + 1) j + F (i + 1) (j + 1) + F (i + 2) (j + 1))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) j * (1 - F i j + F i (j + 1) + F (i + 1) (j + 1))) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) j * (1 - F i j + F i (j + 1) + F (i + 1) (j + 1))) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (0)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring] using he
  have move8 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j - 1) * F i j * F (i - 1) j) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) j * F (i + 1) (j + 1) * F i (j + 1)) := by
    have he := grMove M N hm hn (fun i j => F (i + 2) j * F (i + 1) (j + 1) * F i (j + 1)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (-1) + 2 = z + 1 by intro z; ring] using he
  have move9 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j - 1) * (1 - F (i + 1) j + F i j + F i (j - 1))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) j * (1 - F (i + 1) (j + 1) + F i (j + 1) + F i j)) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) j * (1 - F (i + 1) (j + 1) + F i (j + 1) + F i j)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (0) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring] using he
  have move10 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) j * F (i + 1) (j + 1) * F (i + 1) (j + 2)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j - 1) * F i j * F i (j + 1)) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) (j - 1) * F i j * F i (j + 1)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring, show ∀ z : ℤ, z + (1) - 1 = z by intro z; ring] using he
  have move11 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 2) * (1 - F (i + 1) (j + 1) + F i (j + 1) + F i (j + 2))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 1) * (1 - F (i + 1) j + F i j + F i (j + 1))) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) (j + 1) * (1 - F (i + 1) j + F i j + F i (j + 1))) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (0) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring] using he
  have move12 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) (j + 1) * F (i + 1) j * F (i + 1) (j - 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 2) * F i (j + 1) * F i j) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) (j + 2) * F i (j + 1) * F i j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (-1) + 2 = z + 1 by intro z; ring] using he
  have move13 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) (j + 1) * (1 - F (i + 1) (j + 1) + F (i + 1) j + F (i + 2) j)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 1) * (1 - F i (j + 1) + F i j + F (i + 1) j)) := by
    have he := grMove M N hm hn (fun i j => F (i + 1) (j + 1) * (1 - F i (j + 1) + F i j + F (i + 1) j)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (0)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring] using he
  have move14 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 1) (j + 2) * F i (j + 1) * F (i - 1) (j + 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i + 2) (j + 1) * F (i + 1) j * F i j) := by
    have he := grMove M N hm hn (fun i j => F (i + 2) (j + 1) * F (i + 1) j * F i j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (-1) + 2 = z + 1 by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring] using he
  have move15 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) (j + 1) * (1 - F i (j + 1) + F i j + F (i - 1) j)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 1) * (1 - F (i + 1) (j + 1) + F (i + 1) j + F i j)) := by
    have he := grMove M N hm hn (fun i j => F i (j + 1) * (1 - F (i + 1) (j + 1) + F (i + 1) j + F i j)) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (0)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring] using he
  have move16 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 2) * F (i + 1) (j + 1) * F (i + 2) (j + 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) (j + 1) * F i j * F (i + 1) j) := by
    have he := grMove M N hm hn (fun i j => F (i - 1) (j + 1) * F i j * F (i + 1) j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (1) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (1) - 1 = z by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring] using he
  have move17 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 2) * (1 - F i (j + 1) + F (i + 1) (j + 1) + F (i + 1) (j + 2))) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 1) * (1 - F i j + F (i + 1) j + F (i + 1) (j + 1))) := by
    have he := grMove M N hm hn (fun i j => F i (j + 1) * (1 - F i j + F (i + 1) j + F (i + 1) (j + 1))) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (0) (1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (0) = z by intro z; ring, show ∀ z : ℤ, z + (0) + 1 = z + 1 by intro z; ring, add_zero, show ∀ z : ℤ, z + (1) + 1 = z + 2 by intro z; ring] using he
  have move18 : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F (i - 1) (j + 1) * F i j * F i (j - 1)) = (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i (j + 2) * F (i + 1) (j + 1) * F (i + 1) j) := by
    have he := grMove M N hm hn (fun i j => F i (j + 2) * F (i + 1) (j + 1) * F (i + 1) j) (by intro i j; simp only [hf, Int.emod_emod, Int.emod_add_emod, Int.emod_sub_emod]) (-1) (-1)
    simpa only [show ∀ z : ℤ, z - 1 + 2 = z + 1 by intro z; ring, sub_add_cancel, add_sub_cancel_right, show ∀ z : ℤ, z + (-1) = z - 1 by intro z; ring, show ∀ z : ℤ, z + (-1) + 1 = z by intro z; ring, show ∀ z : ℤ, z + (-1) + 2 = z + 1 by intro z; ring] using he
  linarith only [bound, move0, move1, move2, move3, move4, move5, move6, move7, move8, move9, move10, move11, move12, move13, move14, move15, move16, move17, move18]

theorem gridRectangleBound (S : Set GridPoint) (h : gridLD S)
    (red : ∀ v ∈ S, gridLD (S \ {v})) (a b : ℤ) (m n : ℕ)
    (hm : 0 < m) (hn : 0 < n) :
    let R := Set.Ico a (a + (m : ℤ)) ×ˢ Set.Ico b (b + (n : ℤ))
    7 * m * n ≤ 16 * (S ∩ R).ncard + 9 * (m + n + 1) := by

  classical
  let M : ℤ := m + 1
  let N : ℤ := n + 1
  have hM : 0 < M := by unfold M; omega
  have hN : 0 < N := by unfold N; omega
  let F : ℤ → ℤ → ℤ := fun i j =>
    if i % M = M - 1 ∨ j % N = N - 1 ∨ (a + i % M, b + j % N) ∈ S then 1 else 0
  have bound := grTotal S h red a b M N hM hN F (fun _ _ => rfl)
  let U := Ico (0 : ℤ) (m : ℤ)
  let V := Ico (0 : ℤ) (n : ℤ)
  let R := Set.Ico a (a + (m : ℤ)) ×ˢ Set.Ico b (b + (n : ℤ))
  let D := ((Ico a (a + (m : ℤ))) ×ˢ (Ico b (b + (n : ℤ)))).filter (fun p => p ∈ S)
  have hd : (D : Set GridPoint) = S ∩ R := by
    ext p
    simp [D, R]; tauto
  have count : (∑ i ∈ U, ∑ j ∈ V, F i j) = ((S ∩ R).ncard : ℤ) := by
    rw [← hd, Set.ncard_coe_finset]
    calc
      _ = ∑ i ∈ U, ∑ j ∈ V, if (a+i,b+j) ∈ S then (1 : ℤ) else 0 := by
        apply sum_congr rfl
        intro i hi
        apply sum_congr rfl
        intro j hj
        obtain ⟨hi1,hi2⟩ := mem_Ico.mp hi
        obtain ⟨hj1,hj2⟩ := mem_Ico.mp hj
        simp only [F, Int.emod_eq_of_lt hi1 (show i < M by unfold M; omega),
          Int.emod_eq_of_lt hj1 (show j < N by unfold N; omega),
          show i ≠ M-1 by unfold M; omega, show j ≠ N-1 by unfold N; omega, false_or]
      _ = ∑ i ∈ Ico a (a + (m : ℤ)), ∑ j ∈ Ico b (b + (n : ℤ)), if (i,j) ∈ S then (1 : ℤ) else 0 := by
        have col (r : ℤ) := sum_Ico_add (fun j => if (r,j) ∈ S then (1 : ℤ) else 0) 0 (n : ℤ) b
        simp only [zero_add, add_comm (n : ℤ) b] at col
        simp only [U, V, col]
        simpa only [zero_add, add_comm (m : ℤ) a] using
          sum_Ico_add (fun r => ∑ j ∈ Ico b (b + (n : ℤ)), if (r,j) ∈ S then (1 : ℤ) else 0) 0 (m : ℤ) a
      _ = _ := by
        rw [← sum_product' _ _ (fun i j => if (i,j) ∈ S then (1 : ℤ) else 0)]
        simp [D, Finset.sum_boole]
  have top (t : ℤ) (ht : 0 ≤ t) : Ico 0 (t+1) = insert t (Ico 0 t) := by
    ext i
    simp only [mem_Ico, mem_insert]
    omega
  have rows : (∑ j ∈ Ico 0 N, F (m : ℤ) j) = (n : ℤ) + 1 := by
    have e (j : ℤ) : F (m : ℤ) j = 1 := by
      simp [F, show (m : ℤ) % M = M - 1 by rw [Int.emod_eq_of_lt (by omega) (by unfold M; omega)]; unfold M; omega]
    simp [e, N, Int.card_Ico]
  have cols (i : ℤ) : F i (n : ℤ) = 1 := by
    simp [F, show (n : ℤ) % N = N - 1 by rw [Int.emod_eq_of_lt (by omega) (by unfold N; omega)]; unfold N; omega]
  have tot : (∑ i ∈ Ico 0 M, ∑ j ∈ Ico 0 N, F i j) =
      (n : ℤ) + 1 + ((m : ℤ) + ((S ∩ R).ncard : ℤ)) := by
    rw [top m (by omega), sum_insert (by simp), rows, top n (by omega)]
    have onecol (i : ℤ) : (∑ j ∈ insert (n : ℤ) V, F i j) = 1 + ∑ j ∈ V, F i j := by
      rw [sum_insert (by simp [V]), cols]
    change (n : ℤ) + 1 + (∑ i ∈ U, ∑ j ∈ insert (n : ℤ) V, F i j) = _
    simp only [onecol, sum_add_distrib, count]
    simp [U, Int.card_Ico]
  rw [tot] at bound
  unfold M N at bound
  change 7 * m * n ≤ 16 * (S ∩ R).ncard + 9 * (m + n + 1)
  zify
  linarith

#print axioms gridRectangleBound
