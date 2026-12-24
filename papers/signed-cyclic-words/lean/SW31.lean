import Mathlib

/-!
# AMR-2026-067, Lemma 2.1 and Theorem 3.1

Cyclic words of odd integers indexed by `ZMod ℓ`, the rule (1)
`u_n ↦ u_n + sgn u_{n+1} - sgn u_n` applied to all entries at once,
the excess, `J₊`, `J₋`, conversions and the time of the last conversion.
The upper bound is `Thm31Upper` (a `Prop`), proved in `thm31_upper`; the equality case is
`Thm31Eq`, proved in `thm31_eq`; both together are `thm31`. Lemma 2.1 (a) is `conv_iff`,
`conv_effect` and `sign_of_not_conv`. Lemma 2.1 (b) is `Lemma21b` (a `Prop`), proved in
`lemma21b` (added in the second version of the file). The only subtraction of natural numbers
in the statements is `ℓ - 2` with `ℓ ≥ 2`, which is exact.
-/

namespace SW31

variable {ℓ : ℕ} [NeZero ℓ]

/-- One step of the rule (1): `u_n ↦ u_n + sgn u_{n+1} - sgn u_n`, at all places at once. -/
def step (u : ZMod ℓ → ℤ) : ZMod ℓ → ℤ :=
  fun n => u n + Int.sign (u (n + 1)) - Int.sign (u n)

/-- The word at the time `t`. -/
def traj (u : ZMod ℓ → ℤ) (t : ℕ) : ZMod ℓ → ℤ := step^[t] u

/-- The excess of an odd integer `x = s (1 + 2 e)`: `e = (|x| - 1) / 2`. -/
def excess (x : ℤ) : ℕ := (x.natAbs - 1) / 2

/-- `J₊`: the sum of the excess over the places of sign `+1` (of the start word). -/
def Jplus (u : ZMod ℓ → ℤ) : ℕ :=
  ∑ n ∈ Finset.univ.filter (fun n => 0 < u n), excess (u n)

/-- `J₋`: the sum of the excess over the places of sign `-1` (of the start word). -/
def Jminus (u : ZMod ℓ → ℤ) : ℕ :=
  ∑ n ∈ Finset.univ.filter (fun n => u n < 0), excess (u n)

/-- A conversion at the place `n` at the time `t`: the excess of the place falls
between the times `t - 1` and `t` (so `t ≥ 1`). By Lemma 2.1 (a) this is the
moment when the token that comes to `n` changes its sign. -/
def IsConv (u : ZMod ℓ → ℤ) (t : ℕ) (n : ZMod ℓ) : Prop :=
  1 ≤ t ∧ excess (traj u t n) < excess (traj u (t - 1) n)

/-- The time of the last conversion (`0` if there is none). -/
noncomputable def lastConv (u : ZMod ℓ → ℤ) : ℕ :=
  sSup {t | ∃ n, IsConv u t n}

/-- **Theorem 3.1, upper bound** (statement only). For `ℓ ≥ 2`, a word of odd integers
with `|σ| < ℓ` and `(J₊, J₋) ≠ (0, 0)`: every conversion happens at a time
`≤ ℓ - 2 + min J₊ J₋`, and so does the last one. (`ℓ - 2` is natural-number
subtraction; it is exact because `ℓ ≥ 2`.) -/
def Thm31Upper : Prop :=
  ∀ (ℓ : ℕ) [NeZero ℓ], 2 ≤ ℓ → ∀ u : ZMod ℓ → ℤ,
    (∀ n, Odd (u n)) → |∑ n, u n| < (ℓ : ℤ) → (Jplus u ≠ 0 ∨ Jminus u ≠ 0) →
      (∀ t n, IsConv u t n → t ≤ ℓ - 2 + min (Jplus u) (Jminus u)) ∧
      lastConv u ≤ ℓ - 2 + min (Jplus u) (Jminus u)

/-! ## Basic facts on one step -/

lemma traj_succ (u : ZMod ℓ → ℤ) (t : ℕ) : traj u (t + 1) = step (traj u t) :=
  Function.iterate_succ_apply' step t u

lemma sgn_cases (x : ℤ) (hx : Odd x) :
    (0 < x ∧ x.sign = 1 ∧ (x.natAbs : ℤ) = x) ∨ (x < 0 ∧ x.sign = -1 ∧ (x.natAbs : ℤ) = -x) := by
  rcases lt_trichotomy x 0 with h | h | h
  · exact Or.inr ⟨h, Int.sign_eq_neg_one_of_neg h, by omega⟩
  · subst h; exact absurd hx (by decide)
  · exact Or.inl ⟨h, Int.sign_eq_one_of_pos h, by omega⟩

lemma sign_pm {x : ℤ} (hx : Odd x) : x.sign = 1 ∨ x.sign = -1 := by
  rcases sgn_cases x hx with h | h
  · exact Or.inl h.2.1
  · exact Or.inr h.2.1

lemma excess_spec (x : ℤ) (hx : Odd x) :
    (0 < x ∧ x.sign = 1 ∧ 2 * (excess x : ℤ) + 1 = x) ∨
      (x < 0 ∧ x.sign = -1 ∧ 2 * (excess x : ℤ) + 1 = -x) := by
  have hx2 := Int.odd_iff.mp hx
  rcases sgn_cases x hx with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · exact Or.inl ⟨h1, h2, by unfold excess; omega⟩
  · exact Or.inr ⟨h1, h2, by unfold excess; omega⟩

/-- The three cases in the proof of Lemma 2.1 (a), for one place: `a` is the entry,
`b` the entry of the next place, `a + sgn b - sgn a` the new entry. -/
lemma step_core {a b : ℤ} (ha : Odd a) (hb : Odd b) :
    Odd (a + b.sign - a.sign) ∧
    excess (a + b.sign - a.sign) ≤ excess a ∧
    (excess (a + b.sign - a.sign) < excess a ↔ (1 ≤ excess a ∧ b.sign ≠ a.sign)) ∧
    (excess (a + b.sign - a.sign) < excess a →
      excess (a + b.sign - a.sign) + 1 = excess a ∧ (a + b.sign - a.sign).sign = a.sign) ∧
    (¬ excess (a + b.sign - a.sign) < excess a → (a + b.sign - a.sign).sign = b.sign) ∧
    (1 ≤ excess a → (a + b.sign - a.sign).sign = a.sign) := by
  have hodd : Odd (a + b.sign - a.sign) := by
    rw [Int.odd_iff] at ha ⊢
    rcases sign_pm hb with h1 | h1 <;> rcases sign_pm (Int.odd_iff.mpr ha) with h2 | h2 <;>
      rw [h1, h2] <;> omega
  refine ⟨hodd, ?_⟩
  have k1 := excess_spec a ha
  have k2 := sgn_cases b hb
  have k3 := excess_spec _ hodd
  generalize ha' : a + b.sign - a.sign = a' at k3 ⊢
  rcases k1 with ⟨p1, s1, n1⟩ | ⟨p1, s1, n1⟩ <;>
  rcases k2 with ⟨p2, s2, n2⟩ | ⟨p2, s2, n2⟩ <;>
  rcases k3 with ⟨p3, s3, n3⟩ | ⟨p3, s3, n3⟩ <;>
  · rw [s1, s2] at ha'
    rw [s1, s2, s3]
    omega

variable {u : ZMod ℓ → ℤ}

lemma odd_traj (hodd : ∀ n, Odd (u n)) : ∀ t n, Odd (traj u t n) := by
  intro t
  induction t with
  | zero => exact hodd
  | succ t ih =>
    intro n
    rw [traj_succ]
    exact (step_core (ih n) (ih (n + 1))).1

lemma excess_succ_le (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ) :
    excess (traj u (t + 1) p) ≤ excess (traj u t p) := by
  rw [traj_succ]
  exact (step_core (odd_traj hodd t p) (odd_traj hodd t (p + 1))).2.1

lemma excess_anti (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) {t₁ t₂ : ℕ} (h : t₁ ≤ t₂) :
    excess (traj u t₂ p) ≤ excess (traj u t₁ p) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact (excess_succ_le hodd _ p).trans ih

/-- **Lemma 2.1 (a)**, the condition: there is a conversion at the place `p` at the time
`t + 1` if and only if at the time `t` the place has excess and the next place `p + 1`
(where the token comes from) has the opposite sign. -/
theorem conv_iff (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ) :
    IsConv u (t + 1) p ↔
      1 ≤ excess (traj u t p) ∧ (traj u t (p + 1)).sign ≠ (traj u t p).sign := by
  unfold IsConv
  rw [Nat.add_sub_cancel, traj_succ]
  have := (step_core (odd_traj hodd t p) (odd_traj hodd t (p + 1))).2.2.1
  simp only [step]
  constructor
  · exact fun h => this.1 h.2
  · exact fun h => ⟨by omega, this.2 h⟩

/-- **Lemma 2.1 (a)**, the effect: at a conversion the excess of the place falls by exactly
one and the place keeps its sign, so the token that comes to it takes the sign of the place. -/
theorem conv_effect (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ) (h : IsConv u (t + 1) p) :
    excess (traj u (t + 1) p) + 1 = excess (traj u t p) ∧
      (traj u (t + 1) p).sign = (traj u t p).sign := by
  unfold IsConv at h
  rw [Nat.add_sub_cancel, traj_succ] at h
  rw [traj_succ]
  exact (step_core (odd_traj hodd t p) (odd_traj hodd t (p + 1))).2.2.2.1 h.2

/-- **Lemma 2.1 (a)**, without conversion: the token that comes from `p + 1` to `p`
keeps its sign. -/
theorem sign_of_not_conv (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ) (h : ¬ IsConv u (t + 1) p) :
    (traj u (t + 1) p).sign = (traj u t (p + 1)).sign := by
  unfold IsConv at h
  rw [Nat.add_sub_cancel, traj_succ] at h
  rw [traj_succ]
  exact (step_core (odd_traj hodd t p) (odd_traj hodd t (p + 1))).2.2.2.2.1
    (fun h' => h ⟨by omega, h'⟩)

lemma sign_succ_of_excess (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ)
    (h : 1 ≤ excess (traj u t p)) : (traj u (t + 1) p).sign = (traj u t p).sign := by
  rw [traj_succ]
  exact (step_core (odd_traj hodd t p) (odd_traj hodd t (p + 1))).2.2.2.2.2 h

/-- A place that still has excess at the time `t` has had the sign of the start word
up to the time `t + 1`. -/
lemma sign_persist (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) (t : ℕ)
    (h : 1 ≤ excess (traj u t p)) : ∀ t' ≤ t + 1, (traj u t' p).sign = (u p).sign := by
  intro t' ht'
  induction t' with
  | zero => rfl
  | succ t' ih =>
    rw [sign_succ_of_excess hodd t' p
      (h.trans (excess_anti hodd p (by omega)))]
    exact ih (by omega)

/-- The place of a conversion at the time `t` has had its start sign up to the time `t`. -/
lemma conv_persist (hodd : ∀ n, Odd (u n)) {t : ℕ} {p : ZMod ℓ} (h : IsConv u t p) :
    ∀ t' ≤ t, (traj u t' p).sign = (u p).sign := by
  obtain ⟨t0, rfl⟩ : ∃ t0, t = t0 + 1 := ⟨t - 1, by have := h.1; omega⟩
  have h2 := h.2
  rw [Nat.add_sub_cancel] at h2
  exact sign_persist hodd p t0 (by omega)

lemma sum_step (w : ZMod ℓ → ℤ) : ∑ n, step w n = ∑ n, w n := by
  simp only [step, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  have : ∑ n : ZMod ℓ, (w (n + 1)).sign = ∑ n, (w n).sign :=
    Equiv.sum_comp (Equiv.addRight (1 : ZMod ℓ)) (fun n => (w n).sign)
  rw [this]; ring

lemma sum_traj (u : ZMod ℓ → ℤ) : ∀ t, ∑ n, traj u t n = ∑ n, u n := by
  intro t
  induction t with
  | zero => rfl
  | succ t ih => rw [traj_succ, sum_step, ih]

/-! ## Counting conversions -/

open Classical in
/-- The times `≤ T` of the conversions at the place `p`. -/
noncomputable def convTimesAt (u : ZMod ℓ → ℤ) (p : ZMod ℓ) (T : ℕ) : Finset ℕ :=
  (Finset.range (T + 1)).filter (fun t => IsConv u t p)

lemma count_le (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) :
    ∀ T, excess (traj u T p) + (convTimesAt u p T).card ≤ excess (u p) := by
  classical
  intro T
  induction T with
  | zero =>
    have : convTimesAt u p 0 = ∅ := by
      unfold convTimesAt
      ext t
      simp only [Finset.mem_filter, Finset.mem_range, Finset.notMem_empty, iff_false, not_and]
      intro ht hc; have := hc.1; omega
    rw [this]; simp [traj]
  | succ T ih =>
    have hrange : Finset.range (T + 1 + 1) = insert (T + 1) (Finset.range (T + 1)) :=
      Finset.range_add_one
    by_cases hc : IsConv u (T + 1) p
    · have hset : convTimesAt u p (T + 1) = insert (T + 1) (convTimesAt u p T) := by
        unfold convTimesAt
        rw [hrange, Finset.filter_insert, if_pos hc]
      have hnot : T + 1 ∉ convTimesAt u p T := by
        unfold convTimesAt; simp
      rw [hset, Finset.card_insert_of_notMem hnot]
      have := (conv_effect hodd T p hc).1
      omega
    · have hset : convTimesAt u p (T + 1) = convTimesAt u p T := by
        unfold convTimesAt
        rw [hrange, Finset.filter_insert, if_neg hc]
      rw [hset]
      have := excess_succ_le hodd T p
      omega

open Classical in
/-- The conversions `(place, time)` with time `≤ T` at places whose start sign is `η`. -/
noncomputable def convPairs (u : ZMod ℓ → ℤ) (η : ℤ) (T : ℕ) : Finset (ZMod ℓ × ℕ) :=
  (Finset.univ ×ˢ Finset.range (T + 1)).filter (fun x => IsConv u x.2 x.1 ∧ (u x.1).sign = η)

lemma convPairs_card_le (hodd : ∀ n, Odd (u n)) (η : ℤ) (T : ℕ) :
    (convPairs u η T).card ≤
      ∑ p ∈ Finset.univ.filter (fun p => (u p).sign = η), excess (u p) := by
  classical
  have hsub : convPairs u η T ⊆ (Finset.univ.filter (fun p => (u p).sign = η)).biUnion
      (fun p => (convTimesAt u p T).image (fun t => (p, t))) := by
    intro x hx
    unfold convPairs at hx
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_univ, true_and] at hx
    simp only [Finset.mem_biUnion, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_image]
    refine ⟨x.1, hx.2.2, x.2, ?_, rfl⟩
    unfold convTimesAt
    simp only [Finset.mem_filter]
    exact ⟨hx.1, hx.2.1⟩
  refine (Finset.card_le_card hsub).trans (Finset.card_biUnion_le.trans ?_)
  refine Finset.sum_le_sum (fun p _ => Finset.card_image_le.trans ?_)
  have := count_le hodd p T
  omega

lemma Jplus_eq (u : ZMod ℓ → ℤ) :
    Jplus u = ∑ p ∈ Finset.univ.filter (fun p => (u p).sign = 1), excess (u p) := by
  unfold Jplus
  congr 1
  ext p
  simp [Int.sign_eq_one_iff_pos]

lemma Jminus_eq (u : ZMod ℓ → ℤ) :
    Jminus u = ∑ p ∈ Finset.univ.filter (fun p => (u p).sign = -1), excess (u p) := by
  unfold Jminus
  congr 1
  ext p
  simp [Int.sign_eq_neg_one_iff_neg]

/-! ## Following a token -/

/-- If the token that is at the place `q` at the time `r` has another sign at the time
`r + L` (when it is at `q - L`), then it is converted on the way: there is a conversion at
the place `q - i` at the time `r + i` for some `1 ≤ i ≤ L`, by a place whose start sign is
not the sign that the token had at the time `r`. -/
lemma cross (hodd : ∀ n, Odd (u n)) (q : ZMod ℓ) (r L : ℕ)
    (h : (traj u r q).sign ≠ (traj u (r + L) (q - (L : ZMod ℓ))).sign) :
    ∃ i, 1 ≤ i ∧ i ≤ L ∧ IsConv u (r + i) (q - (i : ZMod ℓ)) ∧
      (u (q - (i : ZMod ℓ))).sign ≠ (traj u r q).sign := by
  classical
  have hex : ∃ i, (traj u (r + i) (q - (i : ZMod ℓ))).sign ≠ (traj u r q).sign :=
    ⟨L, fun e => h e.symm⟩
  have hi := Nat.find_spec hex
  have hile : Nat.find hex ≤ L := Nat.find_min' hex (fun e => h e.symm)
  have hi0 : Nat.find hex ≠ 0 := by
    intro e; rw [e] at hi; simp at hi
  obtain ⟨j, hj⟩ : ∃ j, Nat.find hex = j + 1 := ⟨Nat.find hex - 1, by omega⟩
  have hprev : (traj u (r + j) (q - (j : ZMod ℓ))).sign = (traj u r q).sign := by
    by_contra hc
    exact Nat.find_min hex (by omega : j < Nat.find hex) hc
  rw [hj] at hi hile
  have hnb : q - ((j + 1 : ℕ) : ZMod ℓ) + 1 = q - (j : ZMod ℓ) := by push_cast; ring
  have hconv : IsConv u (r + j + 1) (q - ((j + 1 : ℕ) : ZMod ℓ)) := by
    by_contra hc
    have hs := sign_of_not_conv hodd (r + j) _ hc
    rw [hnb, hprev] at hs
    exact hi (by rw [← add_assoc]; exact hs)
  refine ⟨j + 1, by omega, hile, by rw [← add_assoc]; exact hconv, ?_⟩
  have hp := conv_persist hodd hconv (r + j + 1) le_rfl
  rw [← hp, add_assoc]
  exact hi

omit [NeZero ℓ] in
lemma natCast_inj_of_lt {a b : ℕ} (ha : a < ℓ) (hb : b < ℓ)
    (h : (a : ZMod ℓ) = (b : ZMod ℓ)) : a = b := by
  rw [ZMod.natCast_eq_natCast_iff'] at h
  rwa [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at h

/-! ## Theorem 3.1, upper bound -/

lemma sign_eq_neg {x ε : ℤ} (hx : Odd x) (hε : ε = 1 ∨ ε = -1) (h : x.sign ≠ ε) :
    x.sign = -ε := by
  rcases sign_pm hx with h1 | h1 <;> rcases hε with h2 | h2 <;> rw [h1] at h ⊢ <;> omega

/-- Every conversion happens at a time `≤ ℓ - 2 + min J₊ J₋`. -/
theorem conv_time_le (hℓ : 2 ≤ ℓ) (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ))
    {t : ℕ} {n : ZMod ℓ} (hc : IsConv u t n) : t ≤ ℓ - 2 + min (Jplus u) (Jminus u) := by
  classical
  by_cases ht : t ≤ ℓ - 2
  · exact ht.trans (Nat.le_add_right _ _)
  push_neg at ht
  set ε := (u n).sign with hεdef
  have hε : ε = 1 ∨ ε = -1 := sign_pm (hodd n)
  have hε0 : -ε ≠ ε := by rcases hε with h | h <;> rw [h] <;> decide
  have P1 : ∀ t' ≤ t, (traj u t' n).sign = ε := conv_persist hodd hc
  -- a place of the other sign at the time `t`
  obtain ⟨p, hp⟩ : ∃ p, (traj u t p).sign ≠ ε := by
    by_contra hall
    push_neg at hall
    have hsum := sum_traj u t
    have hcard : ∑ _p : ZMod ℓ, (1 : ℤ) = ℓ := by simp [Finset.card_univ, ZMod.card]
    rcases hε with h1 | h1
    · have : ∑ _p : ZMod ℓ, (1 : ℤ) ≤ ∑ p, traj u t p := by
        refine Finset.sum_le_sum (fun p _ => ?_)
        have := hall p; rw [h1, Int.sign_eq_one_iff_pos] at this; omega
      rw [hcard, hsum] at this
      have := le_abs_self (∑ n, u n); omega
    · have : ∑ p, traj u t p ≤ ∑ _p : ZMod ℓ, (-1 : ℤ) := by
        refine Finset.sum_le_sum (fun p _ => ?_)
        have := hall p; rw [h1, Int.sign_eq_neg_one_iff_neg] at this; omega
      have hcard' : ∑ _p : ZMod ℓ, (-1 : ℤ) = -ℓ := by simp [Finset.card_univ, ZMod.card]
      rw [hcard', hsum] at this
      have := neg_abs_le (∑ n, u n); omega
  -- the time `s` at which the token that is at `p` at the time `t` was at `n`
  set d := (n - p).val with hddef
  have hd : ((d : ℕ) : ZMod ℓ) = n - p := ZMod.natCast_zmod_val _
  have hdlt : d < ℓ := ZMod.val_lt _
  have hd0 : d ≠ 0 := by
    intro e
    have : n = p := by rw [e, Nat.cast_zero] at hd; exact (sub_eq_zero.mp hd.symm)
    exact hp (this ▸ P1 t le_rfl)
  set s := t - d with hsdef
  have hs : s + d = t := by omega
  have hnp : n - (d : ZMod ℓ) = p := by rw [hd]; ring
  obtain ⟨δ, hδ1, hδd, hck, hk⟩ := cross hodd n s d (by
    rw [hs, hnp, P1 s (by omega)]; exact fun e => hp e.symm)
  rw [P1 s (by omega)] at hk
  set k := n - (δ : ZMod ℓ) with hkdef
  have P2 : ∀ t' ≤ s + δ, (traj u t' k).sign = (u k).sign := conv_persist hodd hck
  have hkε : (u k).sign = -ε := sign_eq_neg (hodd k) hε hk
  -- Part A: `s + 1` conversions at places of start sign `-ε`
  have hA : s + 1 ≤ (convPairs u (-ε) t).card := by
    have hex : ∀ s' ∈ Finset.range (s + 1), ∃ i, 1 ≤ i ∧ i ≤ δ ∧
        IsConv u (s' + i) (n - (i : ZMod ℓ)) ∧
        (u (n - (i : ZMod ℓ))).sign ≠ (traj u s' n).sign := by
      intro s' hs'
      rw [Finset.mem_range] at hs'
      apply cross hodd n s' δ
      rw [P1 s' (by omega), P2 (s' + δ) (by omega), hkε]
      exact fun e => hε0 e.symm
    choose! i hi1 hi2 hi3 hi4 using hex
    have := Finset.card_le_card_of_injOn (s := Finset.range (s + 1)) (t := convPairs u (-ε) t)
      (fun s' => (n - (i s' : ZMod ℓ), s' + i s')) (by
        intro s' hs'
        have hs'' := Finset.mem_range.mp hs'
        simp only [Finset.mem_coe, convPairs, Finset.mem_filter, Finset.mem_product,
          Finset.mem_univ, true_and, Finset.mem_range]
        refine ⟨by have := hi2 s' hs'; omega, hi3 s' hs', ?_⟩
        have h4 := hi4 s' hs'
        rw [P1 s' (by omega)] at h4
        exact sign_eq_neg (hodd _) hε h4) (by
        intro a ha b hb hab
        simp only [Prod.mk.injEq] at hab
        have hia : i a < ℓ := by have := hi2 a ha; omega
        have hib : i b < ℓ := by have := hi2 b hb; omega
        have hii : i a = i b :=
          natCast_inj_of_lt hia hib (by have := hab.1; exact sub_right_injective this)
        omega)
    simpa using this
  -- Part B: `t + δ + 1 - ℓ` conversions at places of start sign `ε`
  have hB : t + δ + 1 - ℓ ≤ (convPairs u ε t).card := by
    have hkn : k - ((ℓ - δ : ℕ) : ZMod ℓ) = n := by
      rw [hkdef, Nat.cast_sub (by omega), ZMod.natCast_self]; ring
    have hex : ∀ r ∈ Finset.range (t + δ + 1 - ℓ), ∃ i, 1 ≤ i ∧ i ≤ ℓ - δ ∧
        IsConv u (r + i) (k - (i : ZMod ℓ)) ∧
        (u (k - (i : ZMod ℓ))).sign ≠ (traj u r k).sign := by
      intro r hr
      rw [Finset.mem_range] at hr
      apply cross hodd k r (ℓ - δ)
      rw [hkn, P2 r (by omega), P1 (r + (ℓ - δ)) (by omega), hkε]
      exact hε0
    choose! i hi1 hi2 hi3 hi4 using hex
    have := Finset.card_le_card_of_injOn (s := Finset.range (t + δ + 1 - ℓ))
      (t := convPairs u ε t)
      (fun r => (k - (i r : ZMod ℓ), r + i r)) (by
        intro r hr
        have hr' := Finset.mem_range.mp hr
        simp only [Finset.mem_coe, convPairs, Finset.mem_filter, Finset.mem_product,
          Finset.mem_univ, true_and, Finset.mem_range]
        refine ⟨by have := hi2 r hr; omega, hi3 r hr, ?_⟩
        have h4 := hi4 r hr
        rw [P2 r (by omega), hkε] at h4
        have := sign_eq_neg (hodd _) (by rcases hε with h | h <;> rw [h] <;> simp) h4
        rwa [neg_neg] at this) (by
        intro a ha b hb hab
        simp only [Prod.mk.injEq] at hab
        have hia : i a < ℓ := by have := hi2 a ha; have := hi1 a ha; omega
        have hib : i b < ℓ := by have := hi2 b hb; have := hi1 b hb; omega
        have hii : i a = i b :=
          natCast_inj_of_lt hia hib (by have := hab.1; exact sub_right_injective this)
        omega)
    simpa using this
  have cA := convPairs_card_le hodd (-ε) t
  have cB := convPairs_card_le hodd ε t
  rcases hε with h1 | h1
  · rw [h1] at cA cB hA hB
    rw [← Jminus_eq] at cA
    rw [← Jplus_eq] at cB
    omega
  · rw [h1, neg_neg] at cA hA
    rw [h1] at cB hB
    rw [← Jplus_eq] at cA
    rw [← Jminus_eq] at cB
    omega

/-- **Theorem 3.1, upper bound.** -/
theorem thm31_upper : Thm31Upper := by
  intro ℓ _ hℓ u hodd hσ _
  refine ⟨fun t n hc => conv_time_le hℓ hodd hσ hc, ?_⟩
  unfold lastConv
  apply csSup_le'
  rintro t ⟨n, hc⟩
  exact conv_time_le hℓ hodd hσ hc

/-! ## Theorem 3.1, equality -/

/-- **Theorem 3.1, equality** (statement). For `ℓ ≥ 2` and every pair `(J₊, J₋) ≠ (0, 0)`
that occurs for the length `ℓ` (that is, for some word `w` of odd integers with `|σ| < ℓ`),
there is a word `u` with the same `J₊` and `J₋` whose last conversion is at the time
`ℓ - 2 + min J₊ J₋`. -/
def Thm31Eq : Prop :=
  ∀ (ℓ : ℕ) [NeZero ℓ], 2 ≤ ℓ → ∀ w : ZMod ℓ → ℤ,
    (∀ n, Odd (w n)) → |∑ n, w n| < (ℓ : ℤ) → (Jplus w ≠ 0 ∨ Jminus w ≠ 0) →
      ∃ u : ZMod ℓ → ℤ, (∀ n, Odd (u n)) ∧ |∑ n, u n| < (ℓ : ℤ) ∧
        Jplus u = Jplus w ∧ Jminus u = Jminus w ∧
        lastConv u = ℓ - 2 + min (Jplus u) (Jminus u)

/-! ### More facts on the excess -/

lemma excess_succ_ge (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ) :
    excess (traj u t p) ≤ excess (traj u (t + 1) p) + 1 := by
  by_cases hc : IsConv u (t + 1) p
  · have := (conv_effect hodd t p hc).1; omega
  · unfold IsConv at hc
    rw [Nat.add_sub_cancel] at hc
    push_neg at hc
    have := hc (by omega); omega

lemma excess_ge_sub (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) :
    ∀ t, excess (u p) ≤ excess (traj u t p) + t := by
  intro t
  induction t with
  | zero => simp [traj]
  | succ t ih => have := excess_succ_ge hodd t p; omega

/-- A place without excess at the start never converts. -/
lemma not_conv_of_excess_zero (hodd : ∀ n, Odd (u n)) {p : ZMod ℓ} (hp : excess (u p) = 0)
    (t : ℕ) : ¬ IsConv u t p := by
  intro h
  have h2 := h.2
  have := excess_anti hodd p (Nat.zero_le (t - 1))
  have e0 : traj u 0 p = u p := rfl
  rw [e0, hp] at this
  omega

/-- A token that passes only places without excess keeps its sign. -/
lemma nocross (hodd : ∀ n, Odd (u n)) (q : ZMod ℓ) (r L : ℕ)
    (h0 : ∀ i, 1 ≤ i → i ≤ L → excess (u (q - (i : ZMod ℓ))) = 0) :
    (traj u (r + L) (q - (L : ZMod ℓ))).sign = (traj u r q).sign := by
  by_contra hc
  obtain ⟨i, hi1, hiL, hconv, -⟩ := cross hodd q r L (fun e => hc e.symm)
  exact not_conv_of_excess_zero hodd (h0 i hi1 hiL) _ hconv

/-- Lower bound for the excess of a place `p` of sign `+`: it converts only when the token
that comes from `p + 1` is negative. -/
lemma excess_lower (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) (hp : 0 < u p) :
    ∀ t, excess (u p) ≤ excess (traj u t p) +
      ((Finset.range t).filter (fun t' => traj u t' (p + 1) < 0)).card := by
  classical
  intro t
  induction t with
  | zero => simp [traj]
  | succ t ih =>
    rw [Finset.range_add_one, Finset.filter_insert]
    by_cases hneg : traj u t (p + 1) < 0
    · rw [if_pos hneg, Finset.card_insert_of_notMem (by simp)]
      have := excess_succ_ge hodd t p
      omega
    · rw [if_neg hneg]
      have hnc : ¬ IsConv u (t + 1) p := by
        intro hc
        obtain ⟨h1, h2⟩ := (conv_iff hodd t p).1 hc
        have hs := sign_persist hodd p t h1 t (by omega)
        rw [hs, Int.sign_eq_one_of_pos hp] at h2
        rcases sgn_cases _ (odd_traj hodd t (p + 1)) with ⟨_, h3, _⟩ | ⟨h4, _, _⟩
        · exact h2 h3
        · exact hneg h4
      unfold IsConv at hnc
      rw [Nat.add_sub_cancel] at hnc
      push_neg at hnc
      have := hnc (by omega)
      omega

/-! ### Negation of a word -/

lemma step_neg (w : ZMod ℓ → ℤ) : step (fun n => -w n) = fun n => -step w n := by
  funext n; simp only [step, Int.sign_neg]; ring

lemma traj_neg (u : ZMod ℓ → ℤ) : ∀ t, traj (fun n => -u n) t = fun n => -traj u t n := by
  intro t
  induction t with
  | zero => rfl
  | succ t ih => rw [traj_succ, ih, step_neg, traj_succ]

lemma excess_neg (x : ℤ) : excess (-x) = excess x := by simp [excess]

lemma isConv_neg (u : ZMod ℓ → ℤ) (t : ℕ) (n : ZMod ℓ) :
    IsConv (fun n => -u n) t n ↔ IsConv u t n := by
  unfold IsConv; rw [traj_neg, traj_neg]; simp only [excess_neg]

lemma lastConv_neg (u : ZMod ℓ → ℤ) : lastConv (fun n => -u n) = lastConv u := by
  unfold lastConv; simp only [isConv_neg]

lemma Jplus_neg (u : ZMod ℓ → ℤ) : Jplus (fun n => -u n) = Jminus u := by
  unfold Jplus Jminus
  simp only [excess_neg, Left.neg_pos_iff]

lemma Jminus_neg (u : ZMod ℓ → ℤ) : Jminus (fun n => -u n) = Jplus u := by
  unfold Jplus Jminus
  simp only [excess_neg, Left.neg_neg_iff]

/-! ### The words that occur -/

/-- `σ = P - M + 2 J₊ - 2 J₋` gives `J₊ - J₋ ≤ ℓ - 2`. -/
lemma diff_le (hℓ : 2 ≤ ℓ) (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ)) :
    Jplus u - Jminus u ≤ ℓ - 2 := by
  classical
  have hsplit := Finset.sum_filter_add_sum_filter_not Finset.univ (fun n => 0 < u n) u
  have hneg : Finset.univ.filter (fun n => ¬ 0 < u n) = Finset.univ.filter (fun n => u n < 0) := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_lt]
    rcases sgn_cases _ (hodd n) with ⟨h, _⟩ | ⟨h, _⟩ <;> constructor <;> intro <;> omega
  rw [hneg] at hsplit
  have hpos : ∑ n ∈ Finset.univ.filter (fun n => 0 < u n), u n =
      ∑ n ∈ Finset.univ.filter (fun n => 0 < u n), (2 * (excess (u n) : ℤ) + 1) := by
    refine Finset.sum_congr rfl (fun n hn => ?_)
    rw [Finset.mem_filter] at hn
    rcases excess_spec _ (hodd n) with ⟨_, _, h⟩ | ⟨h1, _, _⟩
    · exact h.symm
    · exact absurd hn.2 (by omega)
  have hng : ∑ n ∈ Finset.univ.filter (fun n => u n < 0), u n =
      ∑ n ∈ Finset.univ.filter (fun n => u n < 0), (-(2 * (excess (u n) : ℤ) + 1)) := by
    refine Finset.sum_congr rfl (fun n hn => ?_)
    rw [Finset.mem_filter] at hn
    rcases excess_spec _ (hodd n) with ⟨h1, _, _⟩ | ⟨_, _, h⟩
    · exact absurd hn.2 (by omega)
    · omega
  rw [hpos, hng, Finset.sum_add_distrib, Finset.sum_neg_distrib, Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.mul_sum] at hsplit
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one] at hsplit
  have hcard := Finset.card_filter_add_card_filter_not
    (s := (Finset.univ : Finset (ZMod ℓ))) (fun n => 0 < u n)
  rw [hneg, Finset.card_univ, ZMod.card] at hcard
  have hJp : (Jplus u : ℤ) = ∑ n ∈ Finset.univ.filter (fun n => 0 < u n), (excess (u n) : ℤ) := by
    unfold Jplus; push_cast; rfl
  have hJm : (Jminus u : ℤ) = ∑ n ∈ Finset.univ.filter (fun n => u n < 0), (excess (u n) : ℤ) := by
    unfold Jminus; push_cast; rfl
  rw [← hJp, ← hJm] at hsplit
  have hP0 : (Finset.univ.filter (fun n => 0 < u n)).card = 0 → Jplus u = 0 := by
    intro h0
    rw [Finset.card_eq_zero] at h0
    unfold Jplus; rw [h0]; rfl
  rw [abs_lt] at hσ
  rcases Nat.eq_zero_or_pos (Finset.univ.filter (fun n => 0 < u n)).card with h0 | h0
  · have := hP0 h0; omega
  · omega

/-! ### The words of the proof of equality -/

/-- The entries of the word in the proof of equality, as a function of the place
`0 ≤ k < ℓ`: `-1 - 2j` at `0`, `1 + 2(j + c)` at `1`, `-1` at the last `c` places and
`1` at the others. -/
def wv (ℓ j c k : ℕ) : ℤ :=
  if k = 0 then -1 - 2 * j else if k = 1 then 1 + 2 * (j + c) else if ℓ - c ≤ k then -1 else 1

/-- The word of the proof of equality. -/
def eqWord (ℓ j c : ℕ) (n : ZMod ℓ) : ℤ := wv ℓ j c n.val

lemma eqWord_cast {j c k : ℕ} (hk : k < ℓ) : eqWord ℓ j c (k : ZMod ℓ) = wv ℓ j c k := by
  unfold eqWord; rw [ZMod.val_natCast, Nat.mod_eq_of_lt hk]

lemma eqWord_odd (j c : ℕ) (n : ZMod ℓ) : Odd (eqWord ℓ j c n) := by
  unfold eqWord wv
  rw [Int.odd_iff]
  split_ifs <;> omega

lemma eqWord_mid {j c k : ℕ} (hk2 : 2 ≤ k) (hk : k < ℓ) :
    excess (eqWord ℓ j c (k : ZMod ℓ)) = 0 := by
  rw [eqWord_cast hk]; unfold wv
  rw [if_neg (by omega), if_neg (by omega)]
  split_ifs <;> decide

lemma sum_val (f : ℕ → ℤ) : ∑ n : ZMod ℓ, f n.val = ∑ k ∈ Finset.range ℓ, f k := by
  refine Finset.sum_nbij (fun n => n.val) (fun n _ => Finset.mem_range.mpr (ZMod.val_lt n))
    (fun a _ b _ h => ZMod.val_injective ℓ h) ?_ (fun _ _ => rfl)
  intro k hk
  rw [Finset.coe_range, Set.mem_Iio] at hk
  exact ⟨(k : ZMod ℓ), Finset.mem_coe.mpr (Finset.mem_univ _),
    by simp only; rw [ZMod.val_natCast, Nat.mod_eq_of_lt hk]⟩

lemma eqWord_sum (hℓ : 2 ≤ ℓ) {j c : ℕ} (hc : c ≤ ℓ - 2) :
    ∑ n, eqWord ℓ j c n = (ℓ : ℤ) - 2 := by
  classical
  unfold eqWord
  rw [sum_val (wv ℓ j c)]
  have hw : ∀ k ∈ Finset.range ℓ, wv ℓ j c k =
      (1 - 2 * (if ℓ - c ≤ k then 1 else 0)) + (if k = 0 then -2 - 2 * (j : ℤ) else 0) +
        (if k = 1 then 2 * ((j : ℤ) + c) else 0) := by
    intro k hk
    unfold wv
    split_ifs <;> omega
  rw [Finset.sum_congr rfl hw, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.sum_ite_eq', if_pos (Finset.mem_range.mpr (by omega)),
    if_pos (Finset.mem_range.mpr (by omega)), Finset.sum_sub_distrib, ← Finset.mul_sum]
  have hcnt : ∑ k ∈ Finset.range ℓ, (if ℓ - c ≤ k then (1 : ℤ) else 0) = c := by
    rw [Finset.sum_boole]
    have : (Finset.range ℓ).filter (fun k => ℓ - c ≤ k) = Finset.Ico (ℓ - c) ℓ := by
      ext k; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]; omega
    rw [this, Nat.card_Ico]; push_cast; omega
  rw [hcnt]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  ring

lemma eqWord_zero (hℓ : 2 ≤ ℓ) (j c : ℕ) : eqWord ℓ j c 0 = -1 - 2 * j := by
  have : eqWord ℓ j c ((0 : ℕ) : ZMod ℓ) = wv ℓ j c 0 := eqWord_cast (by omega)
  rw [Nat.cast_zero] at this; rw [this]; rfl

lemma eqWord_one (hℓ : 2 ≤ ℓ) (j c : ℕ) : eqWord ℓ j c 1 = 1 + 2 * (j + c) := by
  have : eqWord ℓ j c ((1 : ℕ) : ZMod ℓ) = wv ℓ j c 1 := eqWord_cast (by omega)
  rw [Nat.cast_one] at this; rw [this]; rfl

lemma val_eq_of_ne {n : ZMod ℓ} (hℓ : 2 ≤ ℓ) (h0 : n ≠ 0) (h1 : n ≠ 1) : 2 ≤ n.val := by
  by_contra h
  have hv : n = ((n.val : ℕ) : ZMod ℓ) := (ZMod.natCast_zmod_val n).symm
  interval_cases hn : n.val
  · exact h0 (by rw [hv]; simp)
  · exact h1 (by rw [hv]; simp)

lemma eqWord_Jplus (hℓ : 2 ≤ ℓ) (j c : ℕ) : Jplus (eqWord ℓ j c) = j + c := by
  classical
  unfold Jplus
  have h01 : (0 : ZMod ℓ) ≠ 1 := by
    intro h
    have := congrArg ZMod.val h
    rw [ZMod.val_zero, show (1 : ZMod ℓ) = ((1 : ℕ) : ZMod ℓ) by simp, ZMod.val_natCast,
      Nat.mod_eq_of_lt (by omega)] at this
    omega
  rw [Finset.sum_eq_single (1 : ZMod ℓ)]
  · rw [eqWord_one hℓ]; unfold excess; omega
  · intro n hn hn1
    rw [Finset.mem_filter] at hn
    by_cases hn0 : n = 0
    · rw [hn0, eqWord_zero hℓ] at hn; omega
    · have h2 := val_eq_of_ne hℓ hn0 hn1
      have := eqWord_mid (j := j) (c := c) h2 (ZMod.val_lt n)
      rwa [ZMod.natCast_zmod_val] at this
  · intro h; exfalso; apply h
    rw [Finset.mem_filter, eqWord_one hℓ]; exact ⟨Finset.mem_univ _, by omega⟩

lemma eqWord_Jminus (hℓ : 2 ≤ ℓ) (j c : ℕ) : Jminus (eqWord ℓ j c) = j := by
  classical
  unfold Jminus
  rw [Finset.sum_eq_single (0 : ZMod ℓ)]
  · rw [eqWord_zero hℓ]; unfold excess; omega
  · intro n hn hn0
    rw [Finset.mem_filter] at hn
    by_cases hn1 : n = 1
    · rw [hn1, eqWord_one hℓ] at hn; omega
    · have h2 := val_eq_of_ne hℓ hn0 hn1
      have := eqWord_mid (j := j) (c := c) h2 (ZMod.val_lt n)
      rwa [ZMod.natCast_zmod_val] at this
  · intro h; exfalso; apply h
    rw [Finset.mem_filter, eqWord_zero hℓ]; exact ⟨Finset.mem_univ _, by omega⟩

/-- The word of the proof of equality has a conversion at the place `1` at the time
`ℓ - 2 + j`. -/
theorem eqWord_conv (hℓ : 2 ≤ ℓ) {j c : ℕ} (hc : c ≤ ℓ - 2) (hj : j = 0 → 1 ≤ c) :
    IsConv (eqWord ℓ j c) (ℓ - 2 + j) 1 := by
  classical
  set u := eqWord ℓ j c with hu
  have hodd : ∀ n, Odd (u n) := eqWord_odd j c
  have hT : ℓ - 2 + j = (ℓ + j - 3) + 1 := by
    rcases Nat.eq_zero_or_pos j with h | h
    · have := hj h; omega
    · omega
  -- the place 2 is negative at the time ℓ + j - 3
  have hneg2 : (traj u (ℓ + j - 3) 2).sign = -1 := by
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · -- j = 0: the token from the place ℓ - 1
      have hc1 := hj h0
      have h3 : 3 ≤ ℓ := by omega
      have hns := nocross hodd ((ℓ - 1 : ℕ) : ZMod ℓ) 0 (ℓ - 3) (by
        intro i hi1 hiL
        have : ((ℓ - 1 : ℕ) : ZMod ℓ) - (i : ZMod ℓ) = ((ℓ - 1 - i : ℕ) : ZMod ℓ) := by
          rw [Nat.cast_sub (by omega : i ≤ ℓ - 1)]
        rw [this]; exact eqWord_mid (by omega) (by omega))
      have htgt : ((ℓ - 1 : ℕ) : ZMod ℓ) - ((ℓ - 3 : ℕ) : ZMod ℓ) = 2 := by
        rw [Nat.cast_sub (by omega : 1 ≤ ℓ), Nat.cast_sub (by omega : 3 ≤ ℓ)] <;> ring
      rw [htgt, zero_add] at hns
      rw [h0, add_zero, hns]
      simp only [traj, Function.iterate_zero, id]
      rw [hu, eqWord_cast (by omega)]; unfold wv
      rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]; rfl
    · -- j ≥ 1: the token that is at the place 0 at the time j - 1
      have hns := nocross hodd (0 : ZMod ℓ) (j - 1) (ℓ - 2) (by
        intro i hi1 hiL
        have : (0 : ZMod ℓ) - (i : ZMod ℓ) = ((ℓ - i : ℕ) : ZMod ℓ) := by
          rw [Nat.cast_sub (by omega : i ≤ ℓ), ZMod.natCast_self] <;> ring
        rw [this]; exact eqWord_mid (by omega) (by omega))
      have htgt : (0 : ZMod ℓ) - ((ℓ - 2 : ℕ) : ZMod ℓ) = 2 := by
        rw [Nat.cast_sub hℓ, ZMod.natCast_self] <;> ring
      rw [htgt, show j - 1 + (ℓ - 2) = ℓ + j - 3 by omega] at hns
      rw [hns]
      have hex : 1 ≤ excess (traj u (j - 1) 0) := by
        have := excess_ge_sub hodd 0 (j - 1)
        rw [hu, eqWord_zero hℓ] at this
        have h' : excess (-1 - 2 * (j : ℤ)) = j := by unfold excess; omega
        rw [h'] at this; rw [hu]; omega
      rw [sign_persist hodd 0 (j - 1) hex (j - 1) (by omega), hu, eqWord_zero hℓ]
      exact Int.sign_eq_neg_one_of_neg (by omega)
  -- the place 1 still has excess at the time ℓ + j - 3
  have hex1 : 1 ≤ excess (traj u (ℓ + j - 3) 1) := by
    have hlow := excess_lower hodd 1 (by rw [hu, eqWord_one hℓ]; omega) (ℓ + j - 3)
    have h11 : (1 : ZMod ℓ) + 1 = 2 := by norm_num
    have hu1 : u 1 = 1 + 2 * ((j : ℤ) + c) := by rw [hu, eqWord_one hℓ]
    rw [h11, hu1] at hlow
    have he : excess (1 + 2 * ((j : ℤ) + c)) = j + c := by unfold excess; omega
    rw [he] at hlow
    have hsub : (Finset.range (ℓ + j - 3)).filter (fun t' => traj u t' 2 < 0) ⊆
        Finset.Ico (ℓ - c - 2) (ℓ + j - 3) := by
      intro t' ht'
      rw [Finset.mem_filter, Finset.mem_range] at ht'
      rw [Finset.mem_Ico]
      refine ⟨?_, ht'.1⟩
      by_contra hlt
      push_neg at hlt
      -- the token at the place 2 at the time t' started at the place 2 + t' with +1
      have hns := nocross hodd ((2 + t' : ℕ) : ZMod ℓ) 0 t' (by
        intro i hi1 hiL
        have : ((2 + t' : ℕ) : ZMod ℓ) - (i : ZMod ℓ) = ((2 + t' - i : ℕ) : ZMod ℓ) := by
          rw [Nat.cast_sub (by omega : i ≤ 2 + t')]
        rw [this]; exact eqWord_mid (by omega) (by omega))
      have htgt : ((2 + t' : ℕ) : ZMod ℓ) - (t' : ZMod ℓ) = 2 := by push_cast; ring
      rw [htgt, zero_add] at hns
      have e0 : traj u 0 ((2 + t' : ℕ) : ZMod ℓ) = u ((2 + t' : ℕ) : ZMod ℓ) := rfl
      rw [e0, hu, eqWord_cast (by omega)] at hns
      unfold wv at hns
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)] at hns
      have := ht'.2
      rcases sgn_cases _ (odd_traj hodd t' 2) with ⟨h1, _⟩ | ⟨_, h2, _⟩
      · omega
      · rw [hu] at h2; rw [h2] at hns; exact absurd hns (by decide)
    have hcard := Finset.card_le_card hsub
    rw [Nat.card_Ico] at hcard
    rcases Nat.eq_zero_or_pos j with h0 | h0
    · have := hj h0; omega
    · omega
  rw [hT]
  refine (conv_iff hodd (ℓ + j - 3) 1).2 ⟨hex1, ?_⟩
  have h11 : (1 : ZMod ℓ) + 1 = 2 := by norm_num
  rw [h11, hneg2, sign_persist hodd 1 (ℓ + j - 3) hex1 (ℓ + j - 3) (by omega), hu,
    eqWord_one hℓ, Int.sign_eq_one_of_pos (by omega)]
  decide

lemma lastConv_eq_of_conv (hℓ : 2 ≤ ℓ) (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ))
    {n : ZMod ℓ} (hc : IsConv u (ℓ - 2 + min (Jplus u) (Jminus u)) n) :
    lastConv u = ℓ - 2 + min (Jplus u) (Jminus u) := by
  apply le_antisymm
  · unfold lastConv
    apply csSup_le'
    rintro t ⟨m, hm⟩
    exact conv_time_le hℓ hodd hσ hm
  · unfold lastConv
    apply le_csSup
    · exact ⟨_, fun t ⟨m, hm⟩ => conv_time_le hℓ hodd hσ hm⟩
    · exact ⟨n, hc⟩

/-- **Theorem 3.1, equality.** -/
theorem thm31_eq : Thm31Eq := by
  intro ℓ _ hℓ w hodd hσ hJ
  rcases le_total (Jminus w) (Jplus w) with hle | hle
  · -- `j = J₋ ≤ J₊`, `c = J₊ - J₋`
    set j := Jminus w
    set c := Jplus w - Jminus w
    have hc : c ≤ ℓ - 2 := diff_le hℓ hodd hσ
    have hj : j = 0 → 1 ≤ c := by intro h0; rcases hJ with h | h <;> omega
    refine ⟨eqWord ℓ j c, eqWord_odd j c, ?_, ?_, ?_, ?_⟩
    · rw [eqWord_sum hℓ hc, abs_lt]; constructor <;> omega
    · rw [eqWord_Jplus hℓ]; omega
    · exact eqWord_Jminus hℓ j c
    · apply lastConv_eq_of_conv hℓ (eqWord_odd j c) (by rw [eqWord_sum hℓ hc, abs_lt]; constructor <;> omega)
      rw [eqWord_Jplus hℓ, eqWord_Jminus hℓ, min_eq_right (by omega)]
      exact eqWord_conv hℓ hc hj
  · -- `j = J₊ ≤ J₋`: the negative of the word for `c = J₋ - J₊`
    set j := Jplus w
    set c := Jminus w - Jplus w
    have hc : c ≤ ℓ - 2 := by
      have := diff_le hℓ (u := fun n => -w n) (fun n => (hodd n).neg)
        (by rw [Finset.sum_neg_distrib, abs_neg]; exact hσ)
      rwa [Jplus_neg, Jminus_neg] at this
    have hj : j = 0 → 1 ≤ c := by intro h0; rcases hJ with h | h <;> omega
    have hsum : |∑ n, (fun n => -eqWord ℓ j c n) n| < (ℓ : ℤ) := by
      rw [Finset.sum_neg_distrib, abs_neg, eqWord_sum hℓ hc, abs_lt]; constructor <;> omega
    refine ⟨fun n => -eqWord ℓ j c n, fun n => (eqWord_odd j c n).neg, hsum, ?_, ?_, ?_⟩
    · rw [Jplus_neg, eqWord_Jminus hℓ]
    · rw [Jminus_neg, eqWord_Jplus hℓ]; omega
    · apply lastConv_eq_of_conv hℓ (fun n => (eqWord_odd j c n).neg) hsum (n := 1)
      rw [Jplus_neg, Jminus_neg, eqWord_Jplus hℓ, eqWord_Jminus hℓ, min_eq_left (by omega),
        isConv_neg]
      exact eqWord_conv hℓ hc hj

/-- **Theorem 3.1**, both parts. -/
theorem thm31 : Thm31Upper ∧ Thm31Eq := ⟨thm31_upper, thm31_eq⟩

/-! ## Lemma 2.1 (b) -/

/-- **Lemma 2.1 (b)** (statement only). For a word of odd integers with `|σ| < ℓ`: the
conversions `(t, n)` are finitely many, exactly `J₊ + J₋`; after the last one all entries are
`±1`; and then the word has both signs. -/
def Lemma21b : Prop :=
  ∀ (ℓ : ℕ) [NeZero ℓ], ∀ u : ZMod ℓ → ℤ, (∀ n, Odd (u n)) → |∑ n, u n| < (ℓ : ℤ) →
    {x : ℕ × ZMod ℓ | IsConv u x.1 x.2}.Finite ∧
    {x : ℕ × ZMod ℓ | IsConv u x.1 x.2}.ncard = Jplus u + Jminus u ∧
    ∀ t, lastConv u ≤ t →
      (∀ n, |traj u t n| = 1) ∧ (∃ n, traj u t n = 1) ∧ ∃ n, traj u t n = -1

/-- `|σ| < ℓ` with odd entries forces `ℓ ≥ 2`. -/
lemma two_le_of (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ)) : 2 ≤ ℓ := by
  by_contra h
  have h1 : ℓ = 1 := by have := NeZero.ne ℓ; omega
  subst h1
  have e : ∑ n : ZMod 1, u n = u 0 := by
    show ∑ n : Fin 1, u n = u 0
    exact Fin.sum_univ_one u
  rw [e, abs_lt] at hσ
  rcases sgn_cases _ (hodd 0) with h | h
  · have := Int.odd_iff.mp (hodd 0); push_cast at hσ; omega
  · have := Int.odd_iff.mp (hodd 0); push_cast at hσ; omega

lemma excess_const_of_not_conv (hodd : ∀ n, Odd (u n)) (t : ℕ) (p : ZMod ℓ)
    (h : ¬ IsConv u (t + 1) p) : excess (traj u (t + 1) p) = excess (traj u t p) := by
  have h1 := excess_succ_le hodd t p
  unfold IsConv at h
  rw [Nat.add_sub_cancel] at h
  have : ¬ excess (traj u (t + 1) p) < excess (traj u t p) := fun h' => h ⟨by omega, h'⟩
  omega

lemma no_conv_after (hℓ : 2 ≤ ℓ) (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ))
    {s : ℕ} {q : ZMod ℓ} (hs : ℓ - 2 + min (Jplus u) (Jminus u) < s) : ¬ IsConv u s q :=
  fun h => absurd (conv_time_le hℓ hodd hσ h) (by omega)

lemma sum_one : ∑ _q : ZMod ℓ, (1 : ℤ) = ℓ := by
  simp [Finset.card_univ, ZMod.card]

/-- **All excess is used**: at the time `ℓ - 2 + min J₊ J₋` (after which there is no
conversion) no place has excess left. If a place had excess left, every token would pass it
without conversion, so all tokens would get its sign, and `|σ| ≥ ℓ`. -/
theorem excess_zero_late (hℓ : 2 ≤ ℓ) (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ))
    (p : ZMod ℓ) : excess (traj u (ℓ - 2 + min (Jplus u) (Jminus u)) p) = 0 := by
  set B := ℓ - 2 + min (Jplus u) (Jminus u) with hB
  by_contra hne
  have h1 : 1 ≤ excess (traj u B p) := by omega
  have hstay : ∀ t, 1 ≤ excess (traj u (B + t) p) := by
    intro t
    induction t with
    | zero => simpa using h1
    | succ t ih =>
      have hnc : ¬ IsConv u (B + t + 1) p := no_conv_after hℓ hodd hσ (by omega)
      rw [← add_assoc, excess_const_of_not_conv hodd _ p hnc]
      exact ih
  have hnext : ∀ t, (traj u (B + t) (p + 1)).sign = (u p).sign := by
    intro t
    have hnc : ¬ IsConv u (B + t + 1) p := no_conv_after hℓ hodd hσ (by omega)
    rw [conv_iff hodd] at hnc
    have hs : (traj u (B + t) (p + 1)).sign = (traj u (B + t) p).sign := by
      by_contra hc
      exact hnc ⟨hstay t, hc⟩
    rw [hs]
    exact sign_persist hodd p (B + t) (hstay t) (B + t) (by omega)
  have hprop : ∀ j t, (traj u (B + t + j) (p + 1 - (j : ZMod ℓ))).sign = (u p).sign := by
    intro j
    induction j with
    | zero => intro t; simpa using hnext t
    | succ j ih =>
      intro t
      have hnc : ¬ IsConv u (B + t + j + 1) (p + 1 - ((j + 1 : ℕ) : ZMod ℓ)) :=
        no_conv_after hℓ hodd hσ (by omega)
      have hs := sign_of_not_conv hodd (B + t + j) _ hnc
      have e : p + 1 - ((j + 1 : ℕ) : ZMod ℓ) + 1 = p + 1 - (j : ZMod ℓ) := by push_cast; ring
      rw [e, ih t] at hs
      rw [show B + t + (j + 1) = B + t + j + 1 by omega]
      exact hs
  have hall : ∀ q, (traj u (B + ℓ) q).sign = (u p).sign := by
    intro q
    have hjl : (p + 1 - q).val < ℓ := ZMod.val_lt _
    have h := hprop (p + 1 - q).val (ℓ - (p + 1 - q).val)
    have e1 : B + (ℓ - (p + 1 - q).val) + (p + 1 - q).val = B + ℓ := by omega
    have e2 : p + 1 - (((p + 1 - q).val : ℕ) : ZMod ℓ) = q := by
      rw [ZMod.natCast_zmod_val]; ring
    rw [e1, e2] at h
    exact h
  have hsum := sum_traj u (B + ℓ)
  have hσ' := abs_lt.mp hσ
  rcases sign_pm (hodd p) with he | he
  · have hge : ∀ q, (1 : ℤ) ≤ traj u (B + ℓ) q := by
      intro q
      have hq := hall q
      rw [he] at hq
      rcases sgn_cases _ (odd_traj hodd (B + ℓ) q) with h | h
      · omega
      · rw [h.2.1] at hq; norm_num at hq
    have := Finset.sum_le_sum (fun q (_ : q ∈ Finset.univ) => hge q)
    rw [sum_one, hsum] at this
    linarith
  · have hle : ∀ q, traj u (B + ℓ) q ≤ (-1 : ℤ) := by
      intro q
      have hq := hall q
      rw [he] at hq
      rcases sgn_cases _ (odd_traj hodd (B + ℓ) q) with h | h
      · rw [h.2.1] at hq; norm_num at hq
      · omega
    have := Finset.sum_le_sum (fun q (_ : q ∈ Finset.univ) => hle q)
    have e : ∑ _q : ZMod ℓ, (-1 : ℤ) = -ℓ := by
      rw [Finset.sum_neg_distrib, sum_one]
    rw [e, hsum] at this
    linarith

/-- The excess of a place falls by exactly the number of its conversions. -/
lemma count_eq (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) :
    ∀ T, excess (traj u T p) + (convTimesAt u p T).card = excess (u p) := by
  classical
  intro T
  induction T with
  | zero =>
    have : convTimesAt u p 0 = ∅ := by
      unfold convTimesAt
      ext t
      simp only [Finset.mem_filter, Finset.mem_range, Finset.notMem_empty, iff_false, not_and]
      intro ht hc; have := hc.1; omega
    rw [this]; simp [traj]
  | succ T ih =>
    have hrange : Finset.range (T + 1 + 1) = insert (T + 1) (Finset.range (T + 1)) :=
      Finset.range_add_one
    by_cases hc : IsConv u (T + 1) p
    · have hset : convTimesAt u p (T + 1) = insert (T + 1) (convTimesAt u p T) := by
        unfold convTimesAt
        rw [hrange, Finset.filter_insert, if_pos hc]
      have hnot : T + 1 ∉ convTimesAt u p T := by
        unfold convTimesAt; simp
      rw [hset, Finset.card_insert_of_notMem hnot]
      have := (conv_effect hodd T p hc).1
      omega
    · have hset : convTimesAt u p (T + 1) = convTimesAt u p T := by
        unfold convTimesAt
        rw [hrange, Finset.filter_insert, if_neg hc]
      rw [hset, excess_const_of_not_conv hodd T p hc]
      exact ih

open Classical in
/-- The conversions `(time, place)` with time `≤ T`. -/
noncomputable def convSet (u : ZMod ℓ → ℤ) (T : ℕ) : Finset (ℕ × ZMod ℓ) :=
  (Finset.range (T + 1) ×ˢ Finset.univ).filter (fun x => IsConv u x.1 x.2)

lemma convSet_card (T : ℕ) : (convSet u T).card = ∑ p, (convTimesAt u p T).card := by
  classical
  unfold convSet convTimesAt
  rw [Finset.card_filter, Finset.sum_product, Finset.sum_comm]
  refine Finset.sum_congr rfl (fun p _ => ?_)
  rw [Finset.card_filter]

lemma sum_excess (hodd : ∀ n, Odd (u n)) : ∑ p, excess (u p) = Jplus u + Jminus u := by
  classical
  unfold Jplus Jminus
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun n => 0 < u n)]
  congr 1
  refine Finset.sum_congr ?_ (fun _ _ => rfl)
  ext n
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_lt]
  rcases sgn_cases _ (hodd n) with h | h <;> constructor <;> intro <;> omega

/-- **Lemma 2.1 (b)**, the number of conversions: finitely many, exactly `J₊ + J₋`. -/
theorem conv_finite_card (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ)) :
    {x : ℕ × ZMod ℓ | IsConv u x.1 x.2}.Finite ∧
      {x : ℕ × ZMod ℓ | IsConv u x.1 x.2}.ncard = Jplus u + Jminus u := by
  classical
  have hℓ := two_le_of hodd hσ
  have hset : {x : ℕ × ZMod ℓ | IsConv u x.1 x.2} =
      ↑(convSet u (ℓ - 2 + min (Jplus u) (Jminus u))) := by
    ext x
    simp only [convSet, Finset.coe_filter, Set.mem_ofPred_eq, Finset.mem_product,
      Finset.mem_range, Finset.mem_univ, and_true]
    constructor
    · intro h
      exact ⟨by have := conv_time_le hℓ hodd hσ h; omega, h⟩
    · exact fun h => h.2
  rw [hset]
  refine ⟨Finset.finite_toSet _, ?_⟩
  rw [Set.ncard_coe_finset, convSet_card, ← sum_excess hodd]
  refine Finset.sum_congr rfl (fun p _ => ?_)
  have := count_eq hodd p (ℓ - 2 + min (Jplus u) (Jminus u))
  rw [excess_zero_late hℓ hodd hσ p] at this
  omega

/-- If the excess of a place falls between two times, there is a conversion in between. -/
lemma conv_between (hodd : ∀ n, Odd (u n)) (p : ZMod ℓ) {t₁ t₂ : ℕ} (h12 : t₁ ≤ t₂)
    (h : excess (traj u t₂ p) < excess (traj u t₁ p)) :
    ∃ s, t₁ < s ∧ s ≤ t₂ ∧ IsConv u s p := by
  induction t₂, h12 using Nat.le_induction with
  | base => omega
  | succ t₂ h12 ih =>
    by_cases hc : IsConv u (t₂ + 1) p
    · exact ⟨t₂ + 1, by omega, le_rfl, hc⟩
    · rw [excess_const_of_not_conv hodd t₂ p hc] at h
      obtain ⟨s, h1, h2, h3⟩ := ih h
      exact ⟨s, h1, by omega, h3⟩

/-- **Lemma 2.1 (b)**, the final word: after the last conversion all entries are `±1`. -/
theorem final_pm (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ)) {t : ℕ}
    (ht : lastConv u ≤ t) (n : ZMod ℓ) : |traj u t n| = 1 := by
  have hℓ := two_le_of hodd hσ
  have hz : excess (traj u t n) = 0 := by
    by_contra hne
    have h0 := excess_zero_late hℓ hodd hσ n
    by_cases htB : ℓ - 2 + min (Jplus u) (Jminus u) ≤ t
    · have := excess_anti hodd n htB
      omega
    · obtain ⟨s, hs1, -, hs3⟩ := conv_between hodd n (by omega : t ≤ ℓ - 2 + min (Jplus u) (Jminus u))
        (by omega)
      have hbdd : BddAbove {t | ∃ n, IsConv u t n} :=
        ⟨ℓ - 2 + min (Jplus u) (Jminus u), fun s ⟨q, hq⟩ => conv_time_le hℓ hodd hσ hq⟩
      have := le_csSup hbdd ⟨n, hs3⟩
      unfold lastConv at ht
      omega
  rcases excess_spec _ (odd_traj hodd t n) with h | h
  · rw [hz] at h; rw [abs_of_pos h.1]; omega
  · rw [hz] at h; rw [abs_of_neg h.1]; omega

/-- **Lemma 2.1 (b)**, both signs: after the last conversion the word has both signs. -/
theorem final_both (hodd : ∀ n, Odd (u n)) (hσ : |∑ n, u n| < (ℓ : ℤ)) {t : ℕ}
    (ht : lastConv u ≤ t) : (∃ n, traj u t n = 1) ∧ ∃ n, traj u t n = -1 := by
  have hpm : ∀ n, traj u t n = 1 ∨ traj u t n = -1 := fun n =>
    (abs_eq (by norm_num : (0 : ℤ) ≤ 1)).mp (final_pm hodd hσ ht n)
  have hsum := sum_traj u t
  have hσ' := abs_lt.mp hσ
  constructor
  · by_contra hno
    push Not at hno
    have hall : ∀ n, traj u t n = -1 := fun n => (hpm n).resolve_left (hno n)
    have e : ∑ n, traj u t n = -(ℓ : ℤ) := by
      rw [Finset.sum_congr rfl (fun n _ => hall n), Finset.sum_neg_distrib, sum_one]
    linarith
  · by_contra hno
    push Not at hno
    have hall : ∀ n, traj u t n = 1 := fun n => (hpm n).resolve_right (hno n)
    have e : ∑ n, traj u t n = (ℓ : ℤ) := by
      rw [Finset.sum_congr rfl (fun n _ => hall n), sum_one]
    linarith

/-- **Lemma 2.1 (b)**, all parts. -/
theorem lemma21b : Lemma21b := by
  intro ℓ _ u hodd hσ
  obtain ⟨h1, h2⟩ := conv_finite_card hodd hσ
  exact ⟨h1, h2, fun t ht => ⟨final_pm hodd hσ ht, final_both hodd hσ ht⟩⟩

/-! Sanity checks by evaluation (not part of any proof). `traj` is not memoized, so the
cost grows like `2 ^ t`; only small times are evaluated. -/

/-- Conversion times up to `tmax`, computably. -/
def convTimes (u : ZMod ℓ → ℤ) (tmax : ℕ) : List ℕ :=
  (List.range (tmax + 1)).filter fun t =>
    1 ≤ t ∧ (Finset.univ.filter fun n : ZMod ℓ =>
      excess (traj u t n) < excess (traj u (t - 1) n)).Nonempty

-- The example of the proof of equality with ℓ = 5, j = 2, c = 1:
-- u_0 = -1-2j = -5, u_1 = 1+2(j+c) = 7, one of the places 2..4 is -1 (place 4), others +1.
-- σ = 3 = ℓ - 2, J₊ = 3, J₋ = 2; the bound is ℓ - 2 + 2 = 5.
#eval let u : ZMod 5 → ℤ := ![-5, 7, 1, 1, -1]; (Jplus u, Jminus u, convTimes u 8)

end SW31

#print axioms SW31.thm31
#print axioms SW31.thm31_upper
#print axioms SW31.thm31_eq
#print axioms SW31.conv_iff
#print axioms SW31.conv_effect
#print axioms SW31.sign_of_not_conv
#print axioms SW31.lemma21b
