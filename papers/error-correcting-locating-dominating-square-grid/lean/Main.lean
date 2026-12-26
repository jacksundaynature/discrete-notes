import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Int.Interval
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.BigOperators.Ring.Finset
import Certificate

/-!
# AMR-2026-209: error-correcting locating-dominating sets of the square grid

A set of detectors is given by `S : V → Bool`. Contents: the two definitions and their
equivalence (`correcting_iff`), the lower bound on every rectangle (`lower_bound`), a periodic
set of density 2/3 (`diag_correcting`, `diag_count`), and the minimum density (`min_density`).
-/

namespace ErrLD

open Finset
open scoped symmDiff

abbrev V := ℤ × ℤ

/-- open neighbourhood in the square grid -/
def N (v : V) : Finset V := {(v.1 + 1, v.2), (v.1 - 1, v.2), (v.1, v.2 + 1), (v.1, v.2 - 1)}

lemma mem_N (v w : V) : w ∈ N v ↔
    (w.1 = v.1 + 1 ∧ w.2 = v.2) ∨ (w.1 = v.1 - 1 ∧ w.2 = v.2) ∨
    (w.1 = v.1 ∧ w.2 = v.2 + 1) ∨ (w.1 = v.1 ∧ w.2 = v.2 - 1) := by
  simp [N, Prod.ext_iff]

lemma self_notMem_N (v : V) : v ∉ N v := by rw [mem_N]; omega

/-- the detectors among `s` -/
def det (S : V → Bool) (s : Finset V) : Finset V := s.filter (fun w => S w = true)

/-- condition i: `|N[v] ∩ S| ≥ 3` -/
def CondI (S : V → Bool) : Prop := ∀ v, 3 ≤ (det S (insert v (N v))).card

/-- condition ii: `|((N(u) ∩ S) △ (N(v) ∩ S)) - {u,v}| ≥ 3 - |{u,v} ∩ S|` -/
def CondII (S : V → Bool) : Prop := ∀ u v, u ≠ v →
  3 - (det S {u, v}).card ≤ ((det S (N u) ∆ det S (N v)) \ {u, v}).card

/-- what the detector at `w` should report; `none` means that there is no intruder -/
def tau : Option V → V → Fin 3
  | none, _ => 0
  | some v, w => if w = v then 2 else if w ∈ N v then 1 else 0

/-- the reports `r` are wrong in at most one detector if the intruder is at `x` -/
def Near (S : V → Bool) (r : V → Fin 3) (x : Option V) : Prop :=
  ∃ w₀, ∀ w, S w = true → w ≠ w₀ → r w = tau x w

/-- the position of the intruder, or its absence, is determined by the reports -/
def Correcting (S : V → Bool) : Prop := ∀ r x y, Near S r x → Near S r y → x = y

def cl : Option V → Finset V
  | none => ∅
  | some v => insert v (N v)

lemma tau_eq_zero (x : Option V) (w : V) (h : w ∉ cl x) : tau x w = 0 := by
  cases x with
  | none => rfl
  | some v =>
    simp only [cl, mem_insert, not_or] at h
    simp [tau, h.1, h.2]

/-- the detectors whose correct reports differ -/
def diff (S : V → Bool) (x y : Option V) : Finset V :=
  (det S (cl x ∪ cl y)).filter (fun w => tau x w ≠ tau y w)

lemma mem_diff (S : V → Bool) (x y : Option V) (w : V) :
    w ∈ diff S x y ↔ S w = true ∧ tau x w ≠ tau y w := by
  simp only [diff, det, mem_filter, mem_union]
  refine ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨?_, h.1⟩, h.2⟩⟩
  by_contra hc
  rw [not_or] at hc
  exact h.2 (by rw [tau_eq_zero x w hc.1, tau_eq_zero y w hc.2])

lemma correcting_iff_diff (S : V → Bool) :
    Correcting S ↔ ∀ x y, x ≠ y → 3 ≤ (diff S x y).card := by
  constructor
  · intro h x y hxy
    by_contra hc
    have h2 : (diff S x y).card ≤ 2 := by omega
    have : ∃ w₀ w₁, ∀ w ∈ diff S x y, w = w₀ ∨ w = w₁ := by
      rcases (diff S x y).eq_empty_or_nonempty with he | ⟨w₀, hw₀⟩
      · exact ⟨0, 0, by simp [he]⟩
      have h1 : ((diff S x y).erase w₀).card ≤ 1 := by
        rw [card_erase_of_mem hw₀]; omega
      rcases ((diff S x y).erase w₀).eq_empty_or_nonempty with he | ⟨w₁, hw₁⟩
      · refine ⟨w₀, w₀, fun w hw => ?_⟩
        by_contra hne
        rw [not_or] at hne
        have : w ∈ (diff S x y).erase w₀ := mem_erase.2 ⟨hne.1, hw⟩
        simp [he] at this
      · refine ⟨w₀, w₁, fun w hw => ?_⟩
        by_cases hw0 : w = w₀
        · exact Or.inl hw0
        · exact Or.inr (card_le_one.1 h1 w (mem_erase.2 ⟨hw0, hw⟩) w₁ hw₁)
    obtain ⟨w₀, w₁, hw⟩ := this
    apply hxy
    apply h (fun w => if w = w₀ then tau y w else tau x w) x y
    · exact ⟨w₀, fun w _ hne => by simp [hne]⟩
    · refine ⟨w₁, fun w hS hne => ?_⟩
      by_cases h0 : w = w₀
      · simp [h0]
      · simp only [h0, if_false]
        by_contra hd
        rcases hw w ((mem_diff S x y w).2 ⟨hS, hd⟩) with h' | h'
        exacts [h0 h', hne h']
  · rintro h r x y ⟨w₀, h0⟩ ⟨w₁, h1⟩
    by_contra hxy
    have hsub : diff S x y ⊆ {w₀, w₁} := by
      intro w hw
      rw [mem_diff] at hw
      rw [mem_insert, mem_singleton]
      by_contra hc
      rw [not_or] at hc
      exact hw.2 ((h0 w hw.1 hc.1).symm.trans (h1 w hw.1 hc.2))
    have := (card_le_card hsub).trans card_le_two
    have := h x y hxy
    omega

lemma diff_none (S : V → Bool) (v : V) : diff S (some v) none = det S (insert v (N v)) := by
  ext w
  rw [mem_diff]
  simp only [det, mem_filter, mem_insert, tau]
  by_cases h1 : w = v
  · simp [h1]
  · by_cases h2 : w ∈ N v <;> simp [h1, h2]

/-- the vertices at which a detector distinguishes `u` and `v` -/
def sep (u v : V) : Finset V := {u, v} ∪ ((N u ∆ N v) \ {u, v})

lemma diff_some (S : V → Bool) (u v : V) (huv : u ≠ v) :
    diff S (some u) (some v) = det S (sep u v) := by
  ext w
  rw [mem_diff]
  simp only [sep, det, mem_filter, mem_union, mem_insert, mem_singleton, mem_sdiff,
    mem_symmDiff, tau]
  rw [and_comm]
  refine and_congr_left' ?_
  by_cases h1 : w = u
  · subst h1
    by_cases h3 : w ∈ N v <;> simp [huv, h3]
  by_cases h2 : w = v
  · subst h2
    by_cases h3 : w ∈ N u <;> simp [Ne.symm huv, h3]
  by_cases h3 : w ∈ N u <;> by_cases h4 : w ∈ N v <;> simp [h1, h2, h3, h4]

lemma card_det_sep (S : V → Bool) (u v : V) :
    (det S (sep u v)).card
      = (det S {u, v}).card + ((det S (N u) ∆ det S (N v)) \ {u, v}).card := by
  have h1 : det S (sep u v) = det S {u, v} ∪ ((det S (N u) ∆ det S (N v)) \ {u, v}) := by
    ext w
    simp only [sep, det, mem_filter, mem_union, mem_sdiff, mem_symmDiff]
    tauto
  rw [h1, card_union_of_disjoint]
  rw [Finset.disjoint_left]
  intro w hw hw'
  exact (mem_sdiff.1 hw').2 (mem_filter.1 hw).1

/-- Lemma 1: the characterization of Jean and Seo -/
theorem correcting_iff (S : V → Bool) : Correcting S ↔ CondI S ∧ CondII S := by
  rw [correcting_iff_diff]
  constructor
  · intro h
    refine ⟨fun v => ?_, fun u v huv => ?_⟩
    · have := h (some v) none (by simp)
      rwa [diff_none] at this
    · have := h (some u) (some v) (by simpa using huv)
      rw [diff_some S u v huv, card_det_sep] at this
      omega
  · rintro ⟨h1, h2⟩ x y hxy
    have hsym : ∀ x y, diff S x y = diff S y x := by
      intro x y; ext w; simp only [mem_diff, ne_comm]
    cases x with
    | none =>
      cases y with
      | none => exact absurd rfl hxy
      | some v => rw [hsym, diff_none]; exact h1 v
    | some u =>
      cases y with
      | none => rw [diff_none]; exact h1 u
      | some v =>
        have huv : u ≠ v := by simpa using hxy
        rw [diff_some S u v huv, card_det_sep]
        have := h2 u v huv
        omega

/-! ## The window -/

def cell : ℕ → V
  | 0 => (1, 0) | 1 => (2, 0) | 2 => (3, 0)
  | 3 => (0, 1) | 4 => (1, 1) | 5 => (2, 1) | 6 => (3, 1) | 7 => (4, 1)
  | 8 => (0, 2) | 9 => (1, 2) | 10 => (2, 2) | 11 => (3, 2) | 12 => (4, 2)
  | 13 => (1, 3) | 14 => (2, 3) | _ => (3, 3)

/-- the pattern of non-detectors seen through the window placed at `t` -/
def code (S : V → Bool) (t : V) : ℕ := Nat.ofBits (fun i : Fin 16 => !S (t + cell i))

lemma code_lt (S : V → Bool) (t : V) : code S t < 65536 := Nat.ofBits_lt_two_pow _

lemma testBit_code (S : V → Bool) (t : V) (i : ℕ) :
    (code S t).testBit i = (decide (i < 16) && !S (t + cell i)) := by
  rw [code, Nat.testBit_ofBits]
  by_cases h : i < 16 <;> simp [h]

lemma bit_code (S : V → Bool) (t : V) (i : ℕ) (h : i < 16) :
    bit (code S t) i = (!S (t + cell i)).toNat := by
  have : bit (code S t) i = ((code S t).testBit i).toNat := by
    rw [Nat.toNat_testBit, bit, Nat.shiftRight_eq_div_pow]
  rw [this, testBit_code]
  simp [h]

/-! ## Translation -/

lemma N_translate (t v : V) : N (t + v) = (N v).image (t + ·) := by
  have e : ∀ a b : ℤ, t + (a, b) = (t.1 + a, t.2 + b) := fun _ _ => rfl
  simp only [N, image_insert, image_singleton, e, add_assoc, add_sub_assoc]

lemma sep_translate (t u v : V) : sep (t + u) (t + v) = (sep u v).image (t + ·) := by
  have inj : Function.Injective (t + · : V → V) := add_right_injective t
  simp only [sep, N_translate, image_union, image_sdiff _ _ inj, image_symmDiff _ _ inj,
    image_insert, image_singleton]

/-! ## Admissibility -/

lemma card_det_insert (S : V → Bool) (a : V) (s : Finset V) (h : a ∉ s) :
    (det S (insert a s)).card = (S a).toNat + (det S s).card := by
  unfold det
  rw [filter_insert]
  cases hS : S a
  · simp
  · rw [if_pos rfl, card_insert_of_notMem (by simp [h])]
    simp [add_comm]

lemma card_det_singleton (S : V → Bool) (a : V) : (det S {a}).card = (S a).toNat := by
  unfold det
  rw [filter_singleton]
  cases hS : S a <;> simp

lemma card5 (S : V → Bool) (a b c d e : V) (h : [a, b, c, d, e].Nodup) :
    (det S {a, b, c, d, e}).card
      = (S a).toNat + (S b).toNat + (S c).toNat + (S d).toNat + (S e).toNat := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or,
    not_false_eq_true, List.nodup_nil, and_true] at h
  obtain ⟨⟨hab, hac, had, hae⟩, ⟨hbc, hbd, hbe⟩, ⟨hcd, hce⟩, hde⟩ := h
  rw [card_det_insert, card_det_insert, card_det_insert, card_det_insert, card_det_singleton]
  · omega
  all_goals simp [*]

lemma card6 (S : V → Bool) (a b c d e f : V) (h : [a, b, c, d, e, f].Nodup) :
    (det S {a, b, c, d, e, f}).card
      = (S a).toNat + (S b).toNat + (S c).toNat + (S d).toNat + (S e).toNat + (S f).toNat := by
  rw [List.nodup_cons] at h
  rw [card_det_insert _ _ _ (by simpa using h.1), card5 S b c d e f h.2]
  omega

lemma not_toNat (b : Bool) : (!b).toNat + b.toNat = 1 := by cases b <;> rfl

/-- a closed neighbourhood of a centre has at most two non-detectors -/
lemma plus_le (S : V → Bool) (h : CondI S) (t : V) (a b c d e : ℕ)
    (ha : a < 16) (hb : b < 16) (hc : c < 16) (hd : d < 16) (he : e < 16)
    (hN : insert (t + cell a) (N (t + cell a))
      = {t + cell a, t + cell b, t + cell c, t + cell d, t + cell e})
    (hnd : [t + cell a, t + cell b, t + cell c, t + cell d, t + cell e].Nodup) :
    sum5 (code S t) a b c d e ≤ 2 := by
  have := h (t + cell a)
  rw [hN, card5 S _ _ _ _ _ hnd] at this
  rw [sum5, bit_code S t a ha, bit_code S t b hb, bit_code S t c hc, bit_code S t d hd,
    bit_code S t e he]
  have := not_toNat (S (t + cell a))
  have := not_toNat (S (t + cell b))
  have := not_toNat (S (t + cell c))
  have := not_toNat (S (t + cell d))
  have := not_toNat (S (t + cell e))
  omega

/-- the six cells of a diagonal pair have at most three non-detectors -/
lemma hex_le (S : V → Bool) (h : CondII S) (t : V) (a b c d e f : ℕ)
    (ha : a < 16) (hb : b < 16) (hc : c < 16) (hd : d < 16) (he : e < 16) (hf : f < 16)
    (hab : t + cell a ≠ t + cell b)
    (hH : sep (t + cell a) (t + cell b)
      = {t + cell a, t + cell b, t + cell c, t + cell d, t + cell e, t + cell f})
    (hnd : [t + cell a, t + cell b, t + cell c, t + cell d, t + cell e, t + cell f].Nodup) :
    sum6 (code S t) a b c d e f ≤ 3 := by
  have h3 := h _ _ hab
  have := card_det_sep S (t + cell a) (t + cell b)
  rw [hH, card6 S _ _ _ _ _ _ hnd] at this
  rw [sum6, sum5, bit_code S t a ha, bit_code S t b hb, bit_code S t c hc, bit_code S t d hd,
    bit_code S t e he, bit_code S t f hf]
  have := not_toNat (S (t + cell a))
  have := not_toNat (S (t + cell b))
  have := not_toNat (S (t + cell c))
  have := not_toNat (S (t + cell d))
  have := not_toNat (S (t + cell e))
  have := not_toNat (S (t + cell f))
  omega

lemma admissible_code (S : V → Bool) (h1 : CondI S) (h2 : CondII S) (t : V) :
    admissible (code S t) = true := by
  have inj : Function.Injective (t + · : V → V) := add_right_injective t
  have P : ∀ a b c d e : ℕ, a < 16 → b < 16 → c < 16 → d < 16 → e < 16 →
      insert (cell a) (N (cell a)) = {cell a, cell b, cell c, cell d, cell e} →
      [cell a, cell b, cell c, cell d, cell e].Nodup →
      Nat.ble (sum5 (code S t) a b c d e) 2 = true := by
    intro a b c d e ha hb hc hd he hN hnd
    rw [Nat.ble_eq]
    refine plus_le S h1 t a b c d e ha hb hc hd he ?_ (hnd.map inj)
    rw [N_translate, ← image_insert (t + ·), hN]
    simp only [image_insert, image_singleton]
  have H : ∀ a b c d e f : ℕ, a < 16 → b < 16 → c < 16 → d < 16 → e < 16 → f < 16 →
      cell a ≠ cell b →
      sep (cell a) (cell b) = {cell a, cell b, cell c, cell d, cell e, cell f} →
      [cell a, cell b, cell c, cell d, cell e, cell f].Nodup →
      Nat.ble (sum6 (code S t) a b c d e f) 3 = true := by
    intro a b c d e f ha hb hc hd he hf hab hH hnd
    rw [Nat.ble_eq]
    refine hex_le S h2 t a b c d e f ha hb hc hd he hf (inj.ne hab) ?_ (hnd.map inj)
    rw [sep_translate, hH]
    simp only [image_insert, image_singleton]
  unfold admissible
  simp only [Bool.and_eq_true]
  refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  iterate 6
    · exact P _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)
        (by decide) (by decide)
  iterate 4
    · exact H _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)
        (by decide) (by decide) (by decide) (by decide)

/-! ## The difference terms -/

lemma shift_code (S : V → Bool) (t e : V) (k m : ℕ)
    (h : ∀ i, m.testBit i = true → i < 16 ∧ i + k < 16 ∧ cell (i + k) = e + cell i) :
    (code S t >>> k) &&& m = code S (t + e) &&& m := by
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and, Nat.testBit_and, Nat.testBit_shiftRight, testBit_code, testBit_code]
  cases hm : m.testBit i with
  | false => simp
  | true =>
    obtain ⟨h1, h2, h3⟩ := h i hm
    have : t + cell (k + i) = t + e + cell i := by rw [Nat.add_comm k i, h3, add_assoc]
    rw [this]
    have h4 : k + i < 16 := by omega
    simp [h1, h4]

lemma mask_lt (m i : ℕ) (hm : m < 2 ^ 16) (h : m.testBit i = true) : i < 16 := by
  by_contra hc
  have : m < 2 ^ i := lt_of_lt_of_le hm (Nat.pow_le_pow_right (by norm_num) (by omega))
  rw [Nat.testBit_lt_two_pow this] at h
  exact Bool.false_ne_true h

lemma shift_mask (m k : ℕ) (e : V) (hm : m < 2 ^ 16)
    (h : ∀ i < 16, m.testBit i = true → i + k < 16 ∧ cell (i + k) = e + cell i) :
    ∀ i, m.testBit i = true → i < 16 ∧ i + k < 16 ∧ cell (i + k) = e + cell i :=
  fun i hi => ⟨mask_lt m i hm hi, h i (mask_lt m i hm hi) hi⟩

lemma shift1_code (S : V → Bool) (t : V) :
    shift1 (code S t) = code S (t + (1, 0)) &&& mL1 :=
  shift_code S t (1, 0) 1 mL1 (shift_mask _ _ _ (by decide) (by decide))

lemma shift2_code (S : V → Bool) (t : V) :
    shift2 (code S t) = code S (t + (0, 1)) &&& mL2 := by
  have h : ∀ X : ℕ, mL2 &&& X = X &&& mL2 := fun X => Nat.and_comm _ _
  unfold shift2
  rw [shift_code S t (0, 1) 4 0x7 (shift_mask _ _ _ (by decide) (by decide)),
    shift_code S t (0, 1) 5 0xf8 (shift_mask _ _ _ (by decide) (by decide)),
    shift_code S t (0, 1) 4 0xe00 (shift_mask _ _ _ (by decide) (by decide)),
    ← Nat.and_or_distrib_left, ← Nat.and_or_distrib_left]
  rfl

def F (X : ℕ) : ℤ := (ind fp X : ℤ) - ind fm X
def G (X : ℕ) : ℤ := (ind gp X : ℤ) - ind gm X

lemma F_bounds (X : ℕ) : -1 ≤ F X ∧ F X ≤ 1 := by
  unfold F ind bit; omega

lemma G_bounds (X : ℕ) : -1 ≤ G X ∧ G X ≤ 1 := by
  unfold G ind bit; omega

def h1 (S : V → Bool) (t : V) : ℤ := F (code S t &&& mL1)
def h2 (S : V → Bool) (t : V) : ℤ := G (code S t &&& mL2)

/-- Lemma 2 for the window at `t` -/
lemma local_ineq (S : V → Bool) (c1 : CondI S) (c2 : CondII S) (t : V) :
    (load (code S t) : ℤ) + (h1 S t - h1 S (t + (1, 0))) + (h2 S t - h2 S (t + (0, 1))) ≤ 2 := by
  have h := lemma2 (code S t) (code_lt S t) (admissible_code S c1 c2 t)
  unfold ineq at h
  rw [Nat.ble_eq, shift1_code, shift2_code] at h
  unfold _root_.ErrLD.h1 _root_.ErrLD.h2 F G
  omega

/-! ## Summation -/

lemma telescope (h : ℕ → ℕ → ℤ) (hb : ∀ i j, -1 ≤ h i j ∧ h i j ≤ 1) (p q : ℕ) :
    -(2 * q : ℤ) ≤ ∑ i ∈ range p, ∑ j ∈ range q, (h i j - h (i + 1) j) := by
  rw [sum_comm]
  have : ∀ j ∈ range q, (-2 : ℤ) ≤ ∑ i ∈ range p, (h i j - h (i + 1) j) := by
    intro j _
    rw [sum_range_sub' (fun i => h i j)]
    have := hb 0 j
    have := hb p j
    omega
  have := sum_le_sum this
  simp only [sum_const, card_range, nsmul_eq_mul] at this
  omega

def pos (a : V) (i j : ℕ) : V := a + ((i : ℤ), (j : ℤ))

lemma sum_load_le (S : V → Bool) (c1 : CondI S) (c2 : CondII S) (a : V) (p q : ℕ) :
    ∑ i ∈ range p, ∑ j ∈ range q, (load (code S (pos a i j)) : ℤ)
      ≤ 2 * p * q + 2 * p + 2 * q := by
  have e1 : ∀ i j, pos a i j + (1, 0) = pos a (i + 1) j := by
    intro i j; simp [pos, add_assoc]
  have e2 : ∀ i j, pos a i j + (0, 1) = pos a i (j + 1) := by
    intro i j; simp [pos, add_assoc]
  have main : ∑ i ∈ range p, ∑ j ∈ range q,
      ((load (code S (pos a i j)) : ℤ)
        + (h1 S (pos a i j) - h1 S (pos a (i + 1) j))
        + (h2 S (pos a i j) - h2 S (pos a i (j + 1))))
      ≤ ∑ i ∈ range p, ∑ j ∈ range q, (2 : ℤ) := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have := local_ineq S c1 c2 (pos a i j)
    rwa [e1, e2] at this
  simp only [sum_add_distrib] at main
  have t1 := telescope (fun i j => h1 S (pos a i j)) (fun i j => F_bounds _) p q
  have t2 := telescope (fun j i => h2 S (pos a i j)) (fun j i => G_bounds _) q p
  rw [sum_comm] at t2
  have c : ∑ i ∈ range p, ∑ j ∈ range q, (2 : ℤ) = 2 * p * q := by
    simp [sum_const]; ring
  omega

/-- the rectangle of `m × n` vertices with lower corner `a` -/
def rect (a : V) (m n : ℕ) : Finset V :=
  (range m ×ˢ range n).image (fun t => pos a t.1 t.2)

lemma pos_injective (a : V) : Function.Injective (fun t : ℕ × ℕ => pos a t.1 t.2) := by
  intro s t h
  simp only [pos, add_right_inj, Prod.mk.injEq, Nat.cast_inj] at h
  exact Prod.ext h.1 h.2

lemma card_rect (a : V) (m n : ℕ) : (rect a m n).card = m * n := by
  rw [rect, card_image_of_injective _ (pos_injective a), card_product, card_range, card_range]

/-- every centre sees each vertex of the smaller rectangle -/
lemma count_centre (S : V → Bool) (a : V) (m n cx cy : ℕ)
    (hx : 1 ≤ cx ∧ cx ≤ 3) (hy : 1 ≤ cy ∧ cy ≤ 2) (k : ℕ) (hk : cell k = ((cx : ℤ), (cy : ℤ)))
    (hk16 : k < 16) :
    ((rect (a + (3, 2)) m n).filter (fun w => S w = false)).card
      ≤ ∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos a i j)) k := by
  rw [← sum_product']
  have : ∀ t : ℕ × ℕ, bit (code S (pos a t.1 t.2)) k
      = if S (pos a t.1 t.2 + cell k) = false then 1 else 0 := by
    intro t
    rw [bit_code S _ k hk16]
    cases S (pos a t.1 t.2 + cell k) <;> simp
  simp only [this]
  rw [← card_filter]
  apply card_le_card_of_surjOn (fun t : ℕ × ℕ => pos a t.1 t.2 + cell k)
  intro w hw
  rw [coe_filter] at hw
  obtain ⟨hw1, hw2⟩ := hw
  rw [rect, mem_image] at hw1
  obtain ⟨⟨u, v⟩, huv, rfl⟩ := hw1
  rw [mem_product, mem_range, mem_range] at huv
  have e : pos a (u + 3 - cx) (v + 2 - cy) + cell k = pos (a + (3, 2)) u v := by
    rw [hk]
    simp only [pos, Prod.ext_iff, Prod.fst_add, Prod.snd_add]
    omega
  refine ⟨(u + 3 - cx, v + 2 - cy), ?_, e⟩
  rw [coe_filter]
  refine ⟨?_, by rw [e]; exact hw2⟩
  rw [mem_product, mem_range, mem_range]
  omega

/-- **Theorem 1**, lower bound: in every `m × n` rectangle -/
theorem lower_bound (S : V → Bool) (c1 : CondI S) (c2 : CondII S) (a : V) (m n : ℕ) :
    (2 * m * n : ℤ) - 2 * m - 3 * n - 5 ≤ 3 * ((det S (rect a m n)).card : ℤ) := by
  obtain ⟨b, rfl⟩ : ∃ b : V, a = b + (3, 2) := ⟨a - (3, 2), by simp⟩
  have key := sum_load_le S c1 c2 b (m + 2) (n + 1)
  have c := fun cx cy hx hy k hk hk16 => count_centre S b m n cx cy hx hy k hk hk16
  have c4 := c 1 1 (by omega) (by omega) 4 rfl (by omega)
  have c5 := c 2 1 (by omega) (by omega) 5 rfl (by omega)
  have c6 := c 3 1 (by omega) (by omega) 6 rfl (by omega)
  have c9 := c 1 2 (by omega) (by omega) 9 rfl (by omega)
  have c10 := c 2 2 (by omega) (by omega) 10 rfl (by omega)
  have c11 := c 3 2 (by omega) (by omega) 11 rfl (by omega)
  have split : ∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), load (code S (pos b i j))
      = (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 4)
      + (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 5)
      + (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 6)
      + (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 9)
      + (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 10)
      + (∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), bit (code S (pos b i j)) 11) := by
    simp only [load, sum6, sum5, sum_add_distrib]
  have part : (det S (rect (b + (3, 2)) m n)).card
      + ((rect (b + (3, 2)) m n).filter (fun w => S w = false)).card = m * n := by
    rw [← card_rect (b + (3, 2)) m n, det]
    have := card_filter_add_card_filter_not (s := rect (b + (3, 2)) m n) (fun w => S w = true)
    simpa only [Bool.not_eq_true] using this
  have cast : ((∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), load (code S (pos b i j)) : ℕ) : ℤ)
      = ∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), (load (code S (pos b i j)) : ℤ) := by
    simp only [Nat.cast_sum]
  rw [← cast] at key
  have part' := congrArg (Nat.cast : ℕ → ℤ) part
  push_cast at part' key
  have key' : ((∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), load (code S (pos b i j)) : ℕ) : ℤ)
      ≤ 2 * (m + 2) * (n + 1) + 2 * (m + 2) + 2 * (n + 1) := by
    push_cast; exact key
  have low : 6 * ((rect (b + (3, 2)) m n).filter (fun w => S w = false)).card
      ≤ ∑ i ∈ range (m + 2), ∑ j ∈ range (n + 1), load (code S (pos b i j)) := by
    rw [split]; omega
  have low' := (Nat.cast_le (α := ℤ)).2 low
  have := low'.trans key'
  push_cast at this
  nlinarith

/-- the form for squares used in the announcement: `3 |S ∩ R| ≥ 2n² - 11n + 6` -/
theorem lower_bound_square (S : V → Bool) (h : Correcting S) (a : V) (n : ℕ) (hn : 2 ≤ n) :
    (2 * n ^ 2 : ℤ) - 11 * n + 6 ≤ 3 * ((det S (rect a (n - 2) (n - 1))).card : ℤ) := by
  obtain ⟨c1, c2⟩ := (correcting_iff S).1 h
  have := lower_bound S c1 c2 a (n - 2) (n - 1)
  have e1 : ((n - 2 : ℕ) : ℤ) = n - 2 := by omega
  have e2 : ((n - 1 : ℕ) : ℤ) = n - 1 := by omega
  rw [e1, e2] at this
  nlinarith

/-! ## The periodic set -/

/-- detectors everywhere except on the diagonals `x - y ≡ 2 (mod 3)` -/
def diag (v : V) : Bool := decide ((v.1 - v.2) % 3 ≠ 2)

lemma diag_translate (u v : V) (h : (u.1 - u.2) % 3 = 0) : diag (u + v) = diag v := by
  unfold diag
  simp only [Prod.fst_add, Prod.snd_add]
  congr 1
  apply propext
  omega

lemma card_det_translate (t : V) (ht : (t.1 - t.2) % 3 = 0) (s : Finset V) :
    (det diag (s.image (t + ·))).card = (det diag s).card := by
  unfold det
  rw [filter_image, card_image_of_injective _ (add_right_injective t)]
  congr 1
  apply filter_congr
  intro w _
  rw [diag_translate t w ht]

lemma diag_near : ∀ r : Fin 3, ∀ dx dy : Fin 5,
    (((r : ℕ) : ℤ), (0 : ℤ)) ≠ (((r : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((dy : ℕ) : ℤ) - 2) →
    3 ≤ (det diag (sep (((r : ℕ) : ℤ), 0)
      (((r : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((dy : ℕ) : ℤ) - 2))).card := by
  decide +kernel

lemma diag_plus : ∀ r : Fin 3, 3 ≤ (det diag (insert (((r : ℕ) : ℤ), 0) (N (((r : ℕ) : ℤ), 0)))).card := by
  decide +kernel

/-- every vertex is a translate of `(0,0)`, `(1,0)` or `(2,0)` that keeps the set -/
lemma reduce (u : V) : ∃ (t : V) (r : Fin 3), (t.1 - t.2) % 3 = 0 ∧ u = t + (((r : ℕ) : ℤ), 0) := by
  refine ⟨(u.1 - (u.1 - u.2) % 3, u.2), ⟨((u.1 - u.2) % 3).toNat, by omega⟩, by dsimp only; omega, ?_⟩
  simp only [Prod.ext_iff, Prod.fst_add, Prod.snd_add, add_zero, and_true]
  omega

lemma diag_condI : CondI diag := by
  intro v
  obtain ⟨t, r, ht, rfl⟩ := reduce v
  have : insert (t + (((r : ℕ) : ℤ), 0)) (N (t + (((r : ℕ) : ℤ), 0)))
      = (insert (((r : ℕ) : ℤ), 0) (N (((r : ℕ) : ℤ), 0))).image (t + ·) := by
    rw [image_insert, N_translate]
  rw [this, card_det_translate t ht]
  exact diag_plus r

/-- pairs more than two steps apart in a coordinate have disjoint closed neighbourhoods -/
lemma far (S : V → Bool) (h : CondI S) (u v : V)
    (hf : 2 < (v.1 - u.1).natAbs ∨ 2 < (v.2 - u.2).natAbs) :
    3 ≤ (det S (sep u v)).card := by
  have huv : u ≠ v := by rintro rfl; simp at hf
  have hsub : det S (insert u (N u)) ⊆ det S (sep u v) := by
    intro w hw
    rw [det, mem_filter] at hw ⊢
    refine ⟨?_, hw.2⟩
    rcases mem_insert.1 hw.1 with rfl | hwu
    · exact mem_union_left _ (mem_insert_self _ _)
    have hu := (mem_N u w).1 hwu
    have hwv : w ∉ N v := by rw [mem_N]; omega
    have h1 : w ≠ u := fun h => self_notMem_N u (h ▸ hwu)
    have h2 : w ≠ v := by
      intro h
      rw [h] at hu
      omega
    refine mem_union_right _ (mem_sdiff.2 ⟨mem_symmDiff.2 (Or.inl ⟨hwu, hwv⟩), ?_⟩)
    rw [mem_insert, mem_singleton, not_or]
    exact ⟨h1, h2⟩
  exact (h u).trans (card_le_card hsub)

lemma diag_condII : CondII diag := by
  intro u v huv
  suffices 3 ≤ (det diag (sep u v)).card by
    rw [card_det_sep] at this
    omega
  by_cases hf : 2 < (v.1 - u.1).natAbs ∨ 2 < (v.2 - u.2).natAbs
  · exact far diag diag_condI u v hf
  obtain ⟨t, r, ht, rfl⟩ := reduce u
  simp only [Prod.fst_add, Prod.snd_add, add_zero] at hf
  obtain ⟨dx, hdx⟩ : ∃ dx : Fin 5, ((dx : ℕ) : ℤ) = v.1 - (t.1 + ((r : ℕ) : ℤ)) + 2 :=
    ⟨⟨(v.1 - (t.1 + ((r : ℕ) : ℤ)) + 2).toNat, by omega⟩, by dsimp only; omega⟩
  obtain ⟨dy, hdy⟩ : ∃ dy : Fin 5, ((dy : ℕ) : ℤ) = v.2 - t.2 + 2 :=
    ⟨⟨(v.2 - t.2 + 2).toNat, by omega⟩, by dsimp only; omega⟩
  have hv : v = t + (((r : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((dy : ℕ) : ℤ) - 2) := by
    simp only [Prod.ext_iff, Prod.fst_add, Prod.snd_add]
    omega
  rw [hv, sep_translate, card_det_translate t ht]
  apply diag_near r dx dy
  intro h
  apply huv
  rw [hv, h]

theorem diag_correcting : Correcting diag :=
  (correcting_iff diag).2 ⟨diag_condI, diag_condII⟩

/-- of three consecutive vertices of a row exactly two carry a detector -/
lemma three (x y : ℤ) :
    (diag (x, y)).toNat + (diag (x + 1, y)).toNat + (diag (x + 1 + 1, y)).toNat = 2 := by
  have h : (x - y) % 3 = 0 ∨ (x - y) % 3 = 1 ∨ (x - y) % 3 = 2 := by omega
  have e1 : (x + 1 - y) % 3 = ((x - y) % 3 + 1) % 3 := by omega
  have e2 : (x + 1 + 1 - y) % 3 = ((x - y) % 3 + 2) % 3 := by omega
  unfold diag
  dsimp only
  rw [e1, e2]
  rcases h with h | h | h <;> rw [h] <;> decide

lemma card_det_rect (S : V → Bool) (a : V) (m n : ℕ) :
    (det S (rect a m n)).card = ∑ j ∈ range n, ∑ i ∈ range m, (S (pos a i j)).toNat := by
  rw [det, rect, filter_image, card_image_of_injective _ (pos_injective a), card_filter,
    sum_product_right]
  refine sum_congr rfl fun j _ => sum_congr rfl fun i _ => ?_
  cases S (pos a i j) <;> rfl

/-- the density of the periodic set is exactly 2/3 -/
theorem diag_count (a : V) (k n : ℕ) : (det diag (rect a (3 * k) n)).card = 2 * k * n := by
  rw [card_det_rect]
  have row : ∀ j k, ∑ i ∈ range (3 * k), (diag (pos a i j)).toNat = 2 * k := by
    intro j k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.mul_succ, sum_range_succ, sum_range_succ, sum_range_succ, ih]
      have := three (a.1 + ((3 * k : ℕ) : ℤ)) (a.2 + (j : ℤ))
      have e : ∀ i : ℕ, pos a i j = (a.1 + (i : ℤ), a.2 + (j : ℤ)) := fun i => rfl
      simp only [e]
      have two : a.1 + 3 * (k : ℤ) + 1 + 1 = a.1 + 3 * (k : ℤ) + 2 := by ring
      push_cast at this ⊢
      simp only [← add_assoc, two] at this ⊢
      omega
  simp only [row, sum_const, card_range, smul_eq_mul]
  ring

/-! ## The minimum density -/

/-- **The minimum density is 2/3.** Every error-correcting locating-dominating set has lower
density at least 2/3, uniformly in the position of the rectangle, and some such set has density
exactly 2/3. -/
theorem min_density :
    (∀ S, Correcting S → ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ a m n, M ≤ m → M ≤ n →
        (2 / 3 - ε) * (m * n) ≤ ((det S (rect a m n)).card : ℝ)) ∧
      (∃ S, Correcting S ∧ ∀ a k n,
        ((det S (rect a (3 * k) n)).card : ℝ) = 2 / 3 * ((3 * k : ℕ) * n)) := by
  constructor
  · intro S hS ε hε
    obtain ⟨c1, c2⟩ := (correcting_iff S).1 hS
    obtain ⟨M, hM⟩ := exists_nat_ge (4 / ε + 1)
    refine ⟨M, fun a m n hm hn => ?_⟩
    have h := lower_bound S c1 c2 a m n
    have h' : (2 * m * n : ℝ) - 2 * m - 3 * n - 5 ≤ 3 * ((det S (rect a m n)).card : ℝ) := by
      exact_mod_cast h
    have hm' : 4 / ε + 1 ≤ (m : ℝ) := hM.trans (by exact_mod_cast hm)
    have hn' : 4 / ε + 1 ≤ (n : ℝ) := hM.trans (by exact_mod_cast hn)
    have h4 : 0 < 4 / ε := by positivity
    have em : 4 ≤ ε * m := by
      have := (div_le_iff₀ hε).1 (show 4 / ε ≤ (m : ℝ) by linarith)
      linarith
    have en : 4 ≤ ε * n := by
      have := (div_le_iff₀ hε).1 (show 4 / ε ≤ (n : ℝ) by linarith)
      linarith
    have m1 : (1 : ℝ) ≤ m := by linarith
    have n1 : (1 : ℝ) ≤ n := by linarith
    nlinarith [mul_le_mul_of_nonneg_right em (by positivity : (0 : ℝ) ≤ n),
      mul_le_mul_of_nonneg_right en (by positivity : (0 : ℝ) ≤ m)]
  · refine ⟨diag, diag_correcting, fun a k n => ?_⟩
    rw [diag_count]
    push_cast
    ring

end ErrLD

#print axioms ErrLD.correcting_iff
#print axioms ErrLD.lemma2
#print axioms ErrLD.lower_bound
#print axioms ErrLD.lower_bound_square
#print axioms ErrLD.min_density
