import Bars037.Lower

/-!
# Contacts and empty runs of a periodic maximal packing (AMR-2026-037, Section 3, Proposition 1)

The lattice of the paper is here `Λ = Lℤ × Lℤ`. Every periodic packing is invariant under such a lattice (`exists_period`). Orbits are
counted by representatives in the square `box L` of `L × L` cells: a bar by its first cell, a contact by its left or upper cell, and an
empty run by its last cell.
-/

namespace Bars037

open Finset

/-! ### Definitions -/

/-- The representatives of the cells modulo `Lℤ × Lℤ`. -/
noncomputable def box (L : ℕ) : Finset (ℤ × ℤ) := square 0 0 L

open Classical in
/-- The number `n` of bars. -/
noncomputable def nBars (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) : ℕ :=
  ((box L).filter fun z => hbar m z.1 z.2 ∈ P).card + ((box L).filter fun z => vbar m z.1 z.2 ∈ P).card

/-- The two cells belong to different bars. -/
def Touch (P : Set (Set (ℤ × ℤ))) (z z' : ℤ × ℤ) : Prop := ∃ B ∈ P, ∃ B' ∈ P, z ∈ B ∧ z' ∈ B' ∧ B ≠ B'

open Classical in
/-- The number `c` of contacts: pairs of cells with a common side that belong to different bars. -/
noncomputable def nContacts (P : Set (Set (ℤ × ℤ))) (L : ℕ) : ℕ :=
  ((box L).filter fun z => Touch P z (z.1, z.2 + 1)).card + ((box L).filter fun z => Touch P z (z.1 + 1, z.2)).card

/-- `a, …, b` is a maximal set of consecutive integers without the property `A`. -/
def Run (A : ℤ → Prop) (a b : ℤ) : Prop := a ≤ b ∧ (∀ x, a ≤ x → x ≤ b → ¬ A x) ∧ A (a - 1) ∧ A (b + 1)

open Classical in
/-- The sum of `M - length` over the runs that end at `b` (there is at most one), with `M = m - 1`. -/
noncomputable def deficit (m : ℕ) (A : ℤ → Prop) (b : ℤ) : ℤ := ∑ a ∈ Ioc (b - m) b, if Run A a b then ((m : ℤ) - 1) - (b - a + 1) else 0

/-- The sum `δ` of `M - length` over all empty runs in the rows and in the columns. -/
noncomputable def delta (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) : ℤ :=
  ∑ z ∈ box L, (deficit m (fun x => (z.1, x) ∈ covered P) z.2 + deficit m (fun x => (x, z.2) ∈ covered P) z.1)

/-- `T = Mc + δ - 2Mn` with `M = m - 1`. -/
noncomputable def T (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) : ℤ :=
  ((m : ℤ) - 1) * nContacts P L + delta m P L - 2 * ((m : ℤ) - 1) * nBars m P L

/-! ### The translations of a packing -/

section
variable {P : Set (Set (ℤ × ℤ))}

theorem shift_zero (B : Set (ℤ × ℤ)) : shift 0 B = B := by ext z; simp [shift]

/-- The translations that preserve the packing. -/
def invGroup (P : Set (Set (ℤ × ℤ))) : AddSubgroup (ℤ × ℤ) where
  carrier := {t | Inv P t}
  zero_mem' := fun B => by rw [shift_zero]
  add_mem' := fun {a b} ha hb B => by rw [← shift_shift]; exact (ha _).trans (hb B)
  neg_mem' := fun {a} ha B => by rw [← ha (shift (-a) B), shift_shift, add_neg_cancel, shift_zero]

/-- Every periodic packing is invariant under `Lℤ × Lℤ` for some `L ≥ 1`. -/
theorem exists_period (h : IsPeriodic P) : ∃ L : ℕ, 0 < L ∧ Inv P (L, 0) ∧ Inv P (0, L) := by
  obtain ⟨a, b, hd, ha, hb⟩ := h
  have ha' : a ∈ invGroup P := ha
  have hb' : b ∈ invGroup P := hb
  have h1 : ((a.1 * b.2 - a.2 * b.1, 0) : ℤ × ℤ) ∈ invGroup P := by
    have := sub_mem (zsmul_mem ha' b.2) (zsmul_mem hb' a.2)
    convert this using 1; ext <;> simp <;> ring
  have h2 : ((0, a.1 * b.2 - a.2 * b.1) : ℤ × ℤ) ∈ invGroup P := by
    have := sub_mem (zsmul_mem hb' a.1) (zsmul_mem ha' b.1)
    convert this using 1; ext <;> simp <;> ring
  refine ⟨(a.1 * b.2 - a.2 * b.1).natAbs, Int.natAbs_pos.2 hd, ?_, ?_⟩
  · rcases Int.natAbs_eq (a.1 * b.2 - a.2 * b.1) with h | h
    · rw [← h]; exact h1
    · have := neg_mem h1
      rw [show (((a.1 * b.2 - a.2 * b.1).natAbs : ℤ)) = -(a.1 * b.2 - a.2 * b.1) by omega]
      rw [Prod.neg_mk, neg_zero] at this; exact this
  · rcases Int.natAbs_eq (a.1 * b.2 - a.2 * b.1) with h | h
    · rw [← h]; exact h2
    · have := neg_mem h2
      rw [show (((a.1 * b.2 - a.2 * b.1).natAbs : ℤ)) = -(a.1 * b.2 - a.2 * b.1) by omega]
      rw [Prod.neg_mk, neg_zero] at this; exact this

theorem Inv.cov {t : ℤ × ℤ} (h : Inv P t) (z : ℤ × ℤ) : z + t ∈ covered P ↔ z ∈ covered P := by
  constructor
  · rintro ⟨B, hB, hz⟩
    have h' : -t ∈ invGroup P := neg_mem (show t ∈ invGroup P from h)
    exact ⟨shift (-t) B, (h' B).2 hB, by simp only [shift, Set.mem_ofPred_eq, Prod.fst_neg, Prod.snd_neg, sub_neg_eq_add]; exact hz⟩
  · rintro ⟨B, hB, hz⟩
    exact ⟨shift t B, (h B).2 hB, by simpa [shift] using hz⟩

end

/-! ### Empty runs on a line -/

section
variable {A : ℤ → Prop} {M : ℕ}

open Classical in
/-- `k + 1` empty cells end at `b`, and then comes a covered cell. -/
noncomputable def e (A : ℤ → Prop) (k : ℕ) (b : ℤ) : ℤ := if (∀ i : ℕ, i ≤ k → ¬ A (b - i)) ∧ A (b + 1) then 1 else 0

open Classical in
/-- Each empty cell belongs to one empty run. -/
theorem line1 (h : ∀ x, ∃ i < M + 1, A (x + (i : ℕ))) (c : ℤ) : 1 - (if A c then (1 : ℤ) else 0) = ∑ k ∈ range M, e A k (c + k) := by
  by_cases hc : A c
  · rw [if_pos hc, sub_self, eq_comm]
    refine sum_eq_zero fun k _ => if_neg fun h' => h'.1 k le_rfl (by simpa using hc)
  · rw [if_neg hc, sub_zero]
    have f1 := Nat.find_spec (h c); have f3 := fun k => Nat.find_min (h c) (m := k)
    generalize Nat.find (h c) = i at *
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by
      rcases Nat.eq_zero_or_pos i with h' | h'
      · rw [h'] at f1; exact absurd (by simpa using f1.2) hc
      · omega⟩
    have f4 : ∀ k : ℕ, k ≤ j → ¬ A (c + k) := fun k hk hA => f3 k (by omega) ⟨by omega, hA⟩
    rw [sum_eq_single_of_mem j (mem_range.2 (by omega)) ?_, e, if_pos]
    · refine ⟨fun i hi => ?_, by have := f1.2; push_cast at this; rwa [add_assoc]⟩
      have := f4 (j - i) (by omega)
      rwa [Nat.cast_sub hi, ← add_sub_assoc] at this
    · intro k hk hne
      refine if_neg fun h' => ?_
      rcases lt_or_gt_of_ne hne with h1 | h1
      · exact f4 (k + 1) (by omega) (by push_cast; rw [← add_assoc]; exact h'.2)
      · refine h'.1 (k - (j + 1)) (by omega) ?_
        rw [Nat.cast_sub (by omega), show c + (k : ℤ) - ((k : ℤ) - ((j + 1 : ℕ) : ℤ)) = c + ((j + 1 : ℕ) : ℤ) by ring]
        exact f1.2

open Classical in
/-- The run that ends at `b` has the length `∑ e A k b`. -/
theorem line2 (h : ∀ x, ∃ i < M + 1, A (x + (i : ℕ))) (b : ℤ) : deficit (M + 1) A b =
    M * ((1 - (if A b then (1 : ℤ) else 0)) * (if A (b + 1) then 1 else 0)) - ∑ k ∈ range M, e A k b := by
  unfold deficit
  by_cases hb : A b
  · have h1 : ∑ k ∈ range M, e A k b = 0 := sum_eq_zero fun k _ => if_neg fun h' => h'.1 0 (Nat.zero_le _) (by simpa using hb)
    rw [if_pos hb, h1, sum_eq_zero fun a ha => if_neg fun h' => h'.2.1 b h'.1 le_rfl hb]
    ring
  by_cases hb' : A (b + 1)
  swap
  · have h1 : ∑ k ∈ range M, e A k b = 0 := sum_eq_zero fun k _ => if_neg fun h' => hb' h'.2
    rw [if_neg hb', h1, sum_eq_zero fun a ha => if_neg fun h' => hb' h'.2.2.2]
    ring
  rw [if_neg hb, if_pos hb']
  have hl : ∃ i : ℕ, i < M + 1 ∧ A (b - i) := by
    obtain ⟨i, hi, h'⟩ := h (b - M)
    exact ⟨M - i, by omega, by rwa [Nat.cast_sub (by omega), ← sub_add]⟩
  have f1 := Nat.find_spec hl; have f3 := fun k => Nat.find_min hl (m := k)
  generalize Nat.find hl = l at *
  have f4 : ∀ k : ℕ, k < l → ¬ A (b - k) := fun k hk hA => f3 k hk ⟨by omega, hA⟩
  have l0 : 0 < l := by
    rcases Nat.eq_zero_or_pos l with h' | h'
    · rw [h'] at f1; exact absurd (by simpa using f1.2) hb
    · exact h'
  have h1 : ∑ k ∈ range M, e A k b = l := by
    have : ∀ k ∈ range M, e A k b = if k < l then 1 else 0 := fun k _ => by
      unfold e
      refine if_congr ⟨fun h' => ?_, fun h' => ⟨fun i hi => f4 i (by omega), hb'⟩⟩ rfl rfl
      by_contra hk; exact h'.1 l (by omega) f1.2
    rw [sum_congr rfl this, sum_boole]
    congr 1
    rw [show (range M).filter (· < l) = range l by ext k; simp only [mem_filter, mem_range]; omega, card_range]
  rw [h1, sum_eq_single_of_mem (b - l + 1) (mem_Ioc.2 (by push_cast; omega)) ?_, if_pos]
  · push_cast; ring
  · refine ⟨by omega, fun x h2 h3 hA => f4 (b - x).toNat (by omega) ?_, by rw [add_sub_cancel_right]; exact f1.2, hb'⟩
    rwa [Int.toNat_of_nonneg (by omega), sub_sub_cancel]
  · intro a ha hne
    refine if_neg fun h' => ?_
    rcases lt_or_gt_of_ne hne with h2 | h2
    · exact h'.2.1 (b - l) (by omega) (by omega) f1.2
    · have h3 := h'.1
      refine f4 (b - a + 1).toNat (by omega) ?_
      rw [Int.toNat_of_nonneg (by omega), show b - (b - a + 1) = a - 1 by ring]; exact h'.2.2.1

/-- The length of an empty run is between `1` and `M`. -/
theorem Run.length (h : ∀ x, ∃ i < M + 1, A (x + (i : ℕ))) {a b : ℤ} (hr : Run A a b) : 1 ≤ b - a + 1 ∧ b - a + 1 ≤ M := by
  obtain ⟨i, hi, hA⟩ := h a
  have := hr.1
  refine ⟨by omega, ?_⟩
  by_contra hc
  exact hr.2.1 _ (by omega) (by omega) hA

theorem deficit_nonneg (h : ∀ x, ∃ i < M + 1, A (x + (i : ℕ))) (b : ℤ) : 0 ≤ deficit (M + 1) A b := by
  classical
  refine sum_nonneg fun a _ => ?_
  split_ifs with hr
  · have := (hr.length h).2; push_cast; linarith
  · exact le_rfl

end

/-! ### Sums over a period -/

section
variable {L : ℕ}

theorem S_per {f : ℤ → ℤ → ℤ} (h : ∀ r c, f r (c + L) = f r c) (k : ℕ) : S 0 0 L (fun r c => f r (c + k)) = S 0 0 L f := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← ih]
    refine sum_congr rfl fun i _ => ?_
    have h2 := sum_range_succ (fun j : ℕ => f (0 + i) (0 + j + k)) L
    have h3 := sum_range_succ' (fun j : ℕ => f (0 + i) (0 + j + k)) L
    have h4 : ∀ j : ℕ, f (0 + i) (0 + ((j + 1 : ℕ) : ℤ) + k) = f (0 + i) (0 + j + ((k + 1 : ℕ) : ℤ)) := fun j => by
      congr 1; push_cast; ring
    simp only [h4] at h3
    have h5 : f (0 + i) (0 + (L : ℤ) + k) = f (0 + i) (0 + ((0 : ℕ) : ℤ) + k) := by
      rw [← h (0 + i) (0 + ((0 : ℕ) : ℤ) + k)]; congr 1; push_cast; ring
    simp only at *; linarith

theorem S_per_sub {f : ℤ → ℤ → ℤ} (h : ∀ r c, f r (c + L) = f r c) (k : ℕ) : S 0 0 L (fun r c => f r (c - k)) = S 0 0 L f := by
  rw [← S_per (f := fun r c => f r (c - k)) (fun r c => by rw [← h r (c - k)]; congr 1; ring) k]
  simp only [add_sub_cancel_right]

open Classical in
theorem card_box (p : ℤ × ℤ → Prop) : (((box L).filter p).card : ℤ) = S 0 0 L (fun r c => if p (r, c) then 1 else 0) := by
  unfold box S square
  rw [card_filter]; push_cast
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ 0 L

theorem sum_box (f : ℤ → ℤ → ℤ) : ∑ z ∈ box L, f z.1 z.2 = S 0 0 L f := by
  unfold box S square
  rw [sum_product, sum_Ico_int]
  exact sum_congr rfl fun i _ => sum_Ico_int _ 0 L

open Classical in
/-- The empty cells of the rows, counted by the runs. `a` is the indicator of the covered cells. -/
theorem rows_eq {A : ℤ → ℤ → Prop} {M : ℕ} (h : ∀ r x, ∃ i < M + 1, A r (x + (i : ℕ))) (hp : ∀ r x, A r (x + L) ↔ A r x) :
    (L * L : ℤ) - S 0 0 L (fun r c => if A r c then 1 else 0) =
      M * (S 0 0 L (fun r c => if A r c then 1 else 0) - S 0 0 L (fun r c => (if A r c then 1 else 0) * (if A r (c + 1) then 1 else 0))) -
        S 0 0 L (fun r c => deficit (M + 1) (A r) c) := by
  have h1 : S 0 0 L (fun r c => 1 - (if A r c then (1 : ℤ) else 0)) = S 0 0 L (fun r c => ∑ k ∈ range M, e (A r) k c) := by
    simp only [line1 (h _)]
    rw [S_sum 0 0 L (range M) (fun k r c => e (A r) k (c + k)), S_sum 0 0 L (range M) (fun k r c => e (A r) k c)]
    refine sum_congr rfl fun k _ => S_per (f := fun r c => e (A r) k c) (fun r c => ?_) k
    unfold e
    refine if_congr (and_congr (forall_congr' fun i => imp_congr_right fun _ => not_congr ?_) ?_) rfl rfl
    · rw [← hp r (c - i)]; ring_nf
    · rw [← hp r (c + 1)]; ring_nf
  have h2 : S 0 0 L (fun r c => deficit (M + 1) (A r) c) =
      M * (S 0 0 L (fun r c => if A r c then 1 else 0) - S 0 0 L (fun r c => (if A r c then 1 else 0) * (if A r (c + 1) then 1 else 0))) -
        S 0 0 L (fun r c => ∑ k ∈ range M, e (A r) k c) := by
    have h3 := S_per (L := L) (f := fun r c => if A r c then 1 else 0) (fun r c => by simp only [hp]) 1
    simp only [Nat.cast_one] at h3
    simp only [line2 (h _)]
    rw [S_sub, ← h3]
    congr 1
    rw [← S_sub]
    simp only [S, mul_sum]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    ring
  have h3 : S 0 0 L (fun r c => 1 - (if A r c then (1 : ℤ) else 0)) = (L * L : ℤ) - S 0 0 L (fun r c => if A r c then 1 else 0) := by
    rw [S_sub 0 0 L (fun _ _ => 1)]; simp [S]
  linarith

end

/-! ### Proposition 1 -/

section
variable {M : ℕ} {P : Set (Set (ℤ × ℤ))}

theorem IsPacking.unique {m : ℕ} (hP : IsPacking m P) {B B' : Set (ℤ × ℤ)} {z : ℤ × ℤ} (h : B ∈ P) (h' : B' ∈ P) (z1 : z ∈ B)
    (z2 : z ∈ B') : B = B' := by
  by_contra hne; exact Set.disjoint_left.1 (hP.2 B h B' h' hne) z1 z2

theorem touch_iff {m : ℕ} (hP : IsPacking m P) (z z' : ℤ × ℤ) :
    Touch P z z' ↔ z ∈ covered P ∧ z' ∈ covered P ∧ ¬ ∃ B ∈ P, z ∈ B ∧ z' ∈ B := by
  constructor
  · rintro ⟨B, hB, B', hB', h1, h2, hne⟩
    exact ⟨⟨B, hB, h1⟩, ⟨B', hB', h2⟩, fun ⟨C, hC, h3, h4⟩ => hne ((hP.unique hB hC h1 h3).trans (hP.unique hC hB' h4 h2))⟩
  · rintro ⟨⟨B, hB, h1⟩, ⟨B', hB', h2⟩, h⟩
    exact ⟨B, hB, B', hB', h1, h2, fun hne => h ⟨B, hB, h1, hne ▸ h2⟩⟩

open Classical in
/-- The pairs of neighbours in a row that belong to one bar. -/
theorem inner_right (hP : IsPacking (M + 1) P) (r c : ℤ) :
    ∑ i ∈ range M, (if hbar (M + 1) r (c - (i : ℕ)) ∈ P then (1 : ℤ) else 0) =
      if ∃ B ∈ P, (r, c) ∈ B ∧ (r, c + 1) ∈ B then 1 else 0 := by
  have mem : ∀ i ∈ range M, (r, c) ∈ hbar (M + 1) r (c - (i : ℕ)) ∧ (r, c + 1) ∈ hbar (M + 1) r (c - (i : ℕ)) := fun i hi => by
    have := mem_range.1 hi
    refine ⟨⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩ <;> simp only <;> push_cast <;> omega
  split_ifs with h
  · obtain ⟨B, hB, h1, h2⟩ := h
    obtain ⟨r1, c1, rfl | rfl⟩ := hP.1 B hB
    · obtain ⟨z1, z2, z3⟩ := id h1; obtain ⟨-, y2, y3⟩ := id h2
      simp only at z1 z2 z3 y2 y3; subst z1; push_cast at *
      rw [sum_eq_single_of_mem (c - c1).toNat (mem_range.2 (by omega))
        (fun i hi hne => if_neg fun h => hne (by have := (hbar_inj (by omega) (hP.unique hB h h1 (mem i hi).1)).2; omega))]
      rw [if_pos (by rw [Int.toNat_of_nonneg (by omega), sub_sub_cancel]; exact hB)]
    · obtain ⟨z1, -⟩ := h1; obtain ⟨y1, -⟩ := h2; simp only at z1 y1; omega
  · exact sum_eq_zero fun i hi => if_neg fun h' => h ⟨_, h', mem i hi⟩

open Classical in
/-- The pairs of neighbours in a column that belong to one bar. -/
theorem inner_down (hP : IsPacking (M + 1) P) (r c : ℤ) :
    ∑ i ∈ range M, (if vbar (M + 1) (r - (i : ℕ)) c ∈ P then (1 : ℤ) else 0) =
      if ∃ B ∈ P, (r, c) ∈ B ∧ (r + 1, c) ∈ B then 1 else 0 := by
  have mem : ∀ i ∈ range M, (r, c) ∈ vbar (M + 1) (r - (i : ℕ)) c ∧ (r + 1, c) ∈ vbar (M + 1) (r - (i : ℕ)) c := fun i hi => by
    have := mem_range.1 hi
    refine ⟨⟨rfl, ?_, ?_⟩, rfl, ?_, ?_⟩ <;> simp only <;> push_cast <;> omega
  split_ifs with h
  · obtain ⟨B, hB, h1, h2⟩ := h
    obtain ⟨r1, c1, rfl | rfl⟩ := hP.1 B hB
    · obtain ⟨z1, -⟩ := h1; obtain ⟨y1, -⟩ := h2; simp only at z1 y1; omega
    · obtain ⟨z1, z2, z3⟩ := id h1; obtain ⟨-, y2, y3⟩ := id h2
      simp only at z1 z2 z3 y2 y3; subst z1; push_cast at *
      rw [sum_eq_single_of_mem (r - r1).toNat (mem_range.2 (by omega))
        (fun i hi hne => if_neg fun h => hne (by have := (vbar_inj (by omega) (hP.unique hB h h1 (mem i hi).1)).1; omega))]
      rw [if_pos (by rw [Int.toNat_of_nonneg (by omega), sub_sub_cancel]; exact hB)]
  · exact sum_eq_zero fun i hi => if_neg fun h' => h ⟨_, h', mem i hi⟩

open Classical in
theorem touch_ind {m : ℕ} (hP : IsPacking m P) (z z' : ℤ × ℤ) : (if Touch P z z' then (1 : ℤ) else 0) =
    (if z ∈ covered P then 1 else 0) * (if z' ∈ covered P then 1 else 0) - if ∃ B ∈ P, z ∈ B ∧ z' ∈ B then 1 else 0 := by
  by_cases h3 : ∃ B ∈ P, z ∈ B ∧ z' ∈ B
  · obtain ⟨B, hB, h1, h2⟩ := id h3
    rw [if_neg (fun h => ((touch_iff hP z z').1 h).2.2 h3), if_pos ⟨B, hB, h1⟩, if_pos ⟨B, hB, h2⟩, if_pos h3]; rfl
  · by_cases h1 : z ∈ covered P <;> by_cases h2 : z' ∈ covered P <;> simp only [touch_iff hP, h1, h2, h3] <;> simp

theorem IsMaximal.row {m : ℕ} (hm : 1 ≤ m) (h : IsMaximal m P) (r c : ℤ) : ∃ i < m, (r, c + (i : ℕ)) ∈ covered P := by
  obtain ⟨⟨r', c'⟩, ⟨h1, h2, h3⟩, h⟩ := h.meets hm ⟨r, c, Or.inl rfl⟩
  simp only at h1 h2 h3; subst h1
  exact ⟨(c' - c).toNat, by omega, by rwa [Int.toNat_of_nonneg (by omega), add_sub_cancel]⟩

theorem IsMaximal.col {m : ℕ} (hm : 1 ≤ m) (h : IsMaximal m P) (r c : ℤ) : ∃ i < m, (r + (i : ℕ), c) ∈ covered P := by
  obtain ⟨⟨r', c'⟩, ⟨h1, h2, h3⟩, h⟩ := h.meets hm ⟨r, c, Or.inr rfl⟩
  simp only at h1 h2 h3; subst h1
  exact ⟨(r' - r).toNat, by omega, by rwa [Int.toNat_of_nonneg (by omega), add_sub_cancel]⟩

theorem S_along {L : ℕ} {f : ℤ → ℤ → ℤ} (h : ∀ r c, f r (c + L) = f r c) (K : ℕ) :
    S 0 0 L (fun r c => ∑ i ∈ range K, f r (c - (i : ℕ))) = K * S 0 0 L f := by
  rw [S_sum 0 0 L (range K) (fun i r c => f r (c - (i : ℕ))), sum_congr rfl fun i _ => S_per_sub h i]; simp

theorem S_down_along {L : ℕ} {f : ℤ → ℤ → ℤ} (h : ∀ r c, f (r + L) c = f r c) (K : ℕ) :
    S 0 0 L (fun r c => ∑ i ∈ range K, f (r - (i : ℕ)) c) = K * S 0 0 L f := by
  rw [S_sum 0 0 L (range K) (fun i r c => f (r - (i : ℕ)) c), sum_congr rfl fun i _ =>
    (S_swap 0 0 L (fun r c => f (r - (i : ℕ)) c)).symm.trans ((S_per_sub (f := fun r c => f c r) (fun r c => h c r) i).trans
      (S_swap 0 0 L f))]
  simp

open Classical in
/-- The number of covered cells is `mn`. -/
theorem covered_sum {L : ℕ} (hm : 2 ≤ M + 1) (hP : IsPacking (M + 1) P) (h1 : Inv P (L, 0)) (h2 : Inv P (0, L)) :
    S 0 0 L (fun r c => if (r, c) ∈ covered P then 1 else 0) = (M + 1) * nBars (M + 1) P L := by
  have a1 := S_along (L := L) (f := fun r c => if hbar (M + 1) r c ∈ P then 1 else 0)
    (fun r c => if_congr (by rw [← h2 (hbar (M + 1) r c), shift_hbar]; simp) rfl rfl) (M + 1)
  have a2 := S_down_along (L := L) (f := fun r c => if vbar (M + 1) r c ∈ P then 1 else 0)
    (fun r c => if_congr (by rw [← h1 (vbar (M + 1) r c), shift_vbar]; simp) rfl rfl) (M + 1)
  rw [← (show S 0 0 L _ = _ from congrArg _ (funext fun r => funext fun c => cover_eq hm hP r c)), S_add]
  unfold hc vc nBars; rw [a1, a2]; push_cast; rw [card_box, card_box]; ring

/-- **Proposition 1 of AMR-2026-037**: `T = (m²+1) n - 2C`, where `C = L²` is the number of cells. -/
theorem prop1 {m L : ℕ} (hm : 2 ≤ m) (hP : IsPacking m P) (hmax : IsMaximal m P) (h1 : Inv P (L, 0)) (h2 : Inv P (0, L)) :
    T m P L = (m ^ 2 + 1) * nBars m P L - 2 * (L : ℤ) ^ 2 := by
  classical
  obtain ⟨M, rfl⟩ : ∃ M, m = M + 1 := ⟨m - 1, by omega⟩
  have hr := hmax.row (by omega); have hc' := hmax.col (by omega)
  have p1 : ∀ r x, (r, x + (L : ℤ)) ∈ covered P ↔ (r, x) ∈ covered P := fun r x => by
    have := h2.cov (r, x); simpa using this
  have p2 : ∀ r x, (r + (L : ℤ), x) ∈ covered P ↔ (r, x) ∈ covered P := fun r x => by
    have := h1.cov (r, x); simpa using this
  -- the bars
  obtain ⟨hs, hhs⟩ : ∃ hs : ℤ → ℤ → ℤ, hs = fun r c => if hbar (M + 1) r c ∈ P then 1 else 0 := ⟨_, rfl⟩
  obtain ⟨vs, hvs⟩ : ∃ vs : ℤ → ℤ → ℤ, vs = fun r c => if vbar (M + 1) r c ∈ P then 1 else 0 := ⟨_, rfl⟩
  have q1 : ∀ r c, hs r (c + L) = hs r c := fun r c => by
    rw [hhs]; refine if_congr ?_ rfl rfl; rw [← h2 (hbar (M + 1) r c), shift_hbar]; simp
  have q2 : ∀ r c, vs (r + L) c = vs r c := fun r c => by
    rw [hvs]; refine if_congr ?_ rfl rfl; rw [← h1 (vbar (M + 1) r c), shift_vbar]; simp
  have hn : (nBars (M + 1) P L : ℤ) = S 0 0 L hs + S 0 0 L vs := by
    unfold nBars; push_cast; rw [card_box, card_box, hhs, hvs]
  have sh := S_along q1; have sv := S_down_along q2
  have hC := covered_sum hm hP h1 h2
  -- the contacts
  have hc2 : (nContacts P L : ℤ) = S 0 0 L (fun r c => (if (r, c) ∈ covered P then 1 else 0) * (if (r, c + 1) ∈ covered P then 1 else 0)) +
      S 0 0 L (fun r c => (if (r, c) ∈ covered P then 1 else 0) * (if (r + 1, c) ∈ covered P then 1 else 0)) -
        M * nBars (M + 1) P L := by
    unfold nContacts; push_cast; rw [card_box, card_box, hn]
    simp only [touch_ind hP, ← inner_right hP, ← inner_down hP]
    have a1 := sh M; have a2 := sv M; rw [hhs] at a1; rw [hvs] at a2
    rw [S_sub, S_sub, a1, a2, hhs, hvs]; ring
  -- the runs
  have r1 := rows_eq (L := L) (A := fun r c => (r, c) ∈ covered P) hr p1
  have r2 := rows_eq (L := L) (A := fun r c => (c, r) ∈ covered P) (fun r c => hc' c r) (fun r c => p2 c r)
  rw [S_swap 0 0 L (fun r c => if (r, c) ∈ covered P then 1 else 0),
    S_swap 0 0 L (fun r c => (if (r, c) ∈ covered P then 1 else 0) * (if (r + 1, c) ∈ covered P then 1 else 0)),
    S_swap 0 0 L (fun r c => deficit (M + 1) (fun x => (x, c) ∈ covered P) r)] at r2
  have hd : delta (M + 1) P L = S 0 0 L (fun r c => deficit (M + 1) (fun x => (r, x) ∈ covered P) c) +
      S 0 0 L (fun r c => deficit (M + 1) (fun x => (x, c) ∈ covered P) r) := by
    unfold delta
    rw [sum_box (fun r c => deficit (M + 1) (fun x => (r, x) ∈ covered P) c + deficit (M + 1) (fun x => (x, c) ∈ covered P) r), S_add]
  unfold T
  rw [hd, hc2]
  rw [hC] at r1 r2
  push_cast
  linear_combination r1 + r2

theorem delta_nonneg {m L : ℕ} (hm : 1 ≤ m) (hmax : IsMaximal m P) : 0 ≤ delta m P L := by
  obtain ⟨M, rfl⟩ : ∃ M, m = M + 1 := ⟨m - 1, by omega⟩
  exact sum_nonneg fun z _ => add_nonneg (deficit_nonneg (hmax.row hm z.1) _) (deficit_nonneg (fun x => hmax.col hm x z.2) _)

end

end Bars037

#print axioms Bars037.prop1
#print axioms Bars037.exists_period
