import Mathlib

/-!
# The transpose of a non-trivial quad array is not a quad array

Definitions: A. Gordeev, L.-D. Öhman, *Resolvable triple arrays*, arXiv:2512.08681v2, Definitions 2.5, 3.1 and 5.8 and equation (2).
-/

namespace QuadTranspose

open Finset

/-! ## Parameters -/

/-- The parameter set `(r × c, v)` is admissible for triple arrays; here `e = r * c / v`. -/
structure AdmissibleTriple (r c v : ℕ) : Prop where
  replication : v ∣ r * c
  rows : (r - 1) ∣ c * (r * c / v - 1)
  cols : (c - 1) ∣ r * (r * c / v - 1)

/-- The parameter set `(r × c, v)` is admissible for quad arrays: moreover `e * (e - 1) / (r - 1)` is an integer. -/
structure AdmissibleQuad (r c v : ℕ) : Prop extends AdmissibleTriple r c v where
  quad : (r - 1) ∣ (r * c / v) * (r * c / v - 1)

/-- Non-trivial parameters: `max (r, c) < v < r c`. -/
def Nontrivial (r c v : ℕ) : Prop := max r c < v ∧ v < r * c

/-- Steps 2 to 4 of the proof, for one of the two sides. -/
theorem factor_lt {a b r : ℕ} (he : 1 < a * b) (har : a ∣ r) (her : a * b < r) (h : (r - 1) ∣ a * b * (a * b - 1)) : a < b := by
  obtain ⟨n, hn⟩ : ∃ n, a * b = n + 1 := ⟨a * b - 1, by omega⟩
  obtain ⟨m, rfl⟩ : ∃ m, r = m + 1 := ⟨r - 1, by omega⟩
  have hb : 0 < b := by
    rcases Nat.eq_zero_or_pos b with h0 | h0
    · simp [h0] at he
    · exact h0
  have hcop : Nat.Coprime m a := by
    have h1 : Nat.Coprime m (m + 1) := by simp
    exact h1.coprime_dvd_right har
  have h2 : m ∣ b * n := by
    have h3 : m ∣ a * (b * n) := by
      have h4 : a * b * (a * b - 1) = a * (b * n) := by rw [hn, Nat.add_sub_cancel, ← hn, mul_assoc]
      rw [← h4]; simpa using h
    exact hcop.dvd_of_dvd_mul_left h3
  obtain ⟨X, hX⟩ := h2
  have hnm : n < m := by omega
  have hX0 : 0 < X := by
    rcases Nat.eq_zero_or_pos X with h0 | h0
    · have : 0 < b * n := Nat.mul_pos hb (by omega)
      simp [h0] at hX; omega
    · exact h0
  have hXb : X < b := by
    by_contra hcon
    have h5 : m * b ≤ m * X := Nat.mul_le_mul_left m (by omega)
    have h6 : b * n < b * m := Nat.mul_lt_mul_of_pos_left hnm hb
    have h7 : m * b = b * m := mul_comm _ _
    omega
  have hdiv : a ∣ b - X := by
    have h8 : b * (a * b) - X * (m + 1) = b - X := by
      rw [hn]
      have h9 : b * (n + 1) = m * X + b := by rw [mul_add, hX, mul_one]
      have h10 : X * (m + 1) = m * X + X := by ring
      omega
    rw [← h8]
    exact Nat.dvd_sub ((Dvd.intro b rfl).mul_left b) (har.mul_left X)
  have := Nat.le_of_dvd (by omega) hdiv
  omega

/-- **Theorem 1.** -/
theorem theorem_1 (r c e : ℕ) (h1 : 1 < e) (h2 : e < min r c) (h3 : e ∣ r * c) (h4 : (r - 1) ∣ e * (e - 1))
    (h5 : (c - 1) ∣ e * (e - 1)) : False := by
  obtain ⟨b, r', hcop, hb, hr⟩ := Nat.exists_coprime e r
  set a := Nat.gcd e r with ha
  have hrpos : 0 < r := by omega
  have ha0 : 0 < a := Nat.gcd_pos_of_pos_right _ hrpos
  have hbc : b ∣ c := by
    have h6 : a * b ∣ a * (r' * c) := by
      have h7 : a * (r' * c) = r * c := by rw [← mul_assoc, mul_comm a r', ← hr]
      rw [h7, mul_comm a b, ← hb]; exact h3
    exact hcop.dvd_of_dvd_mul_left (Nat.dvd_of_mul_dvd_mul_left ha0 h6)
  have hab : e = a * b := by rw [mul_comm]; exact hb
  have hba : e = b * a := hb
  have hlt1 : a < b := by
    refine factor_lt (r := r) ?_ (Nat.gcd_dvd_right e r) ?_ ?_ <;> rw [← hab]
    · exact h1
    · omega
    · exact h4
  have hlt2 : b < a := by
    refine factor_lt (r := c) ?_ hbc ?_ ?_ <;> rw [← hba]
    · exact h1
    · omega
    · exact h5
  omega

/-- **Corollary 2**, on parameters. -/
theorem corollary_2 (r c v : ℕ) (hv : Nontrivial r c v) : ¬ (AdmissibleQuad r c v ∧ AdmissibleQuad c r v) := by
  rintro ⟨h1, h2⟩
  obtain ⟨hmax, hlt⟩ := hv
  obtain ⟨e, he⟩ := h1.replication
  have hv0 : 0 < v := by omega
  have hdiv : r * c / v = e := by rw [he]; exact Nat.mul_div_cancel_left e hv0
  have hdiv' : c * r / v = e := by rw [mul_comm]; exact hdiv
  have h4 := h1.quad
  have h5 := h2.quad
  rw [hdiv] at h4
  rw [hdiv'] at h5
  have he1 : 1 < e := by
    by_contra hcon
    have : v * e ≤ v * 1 := Nat.mul_le_mul_left v (by omega)
    omega
  have hr : e < r := by
    by_contra hcon
    have h6 : c * r ≤ c * e := Nat.mul_le_mul_left c (by omega)
    have h7 : c * e < v * e := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
    have h8 : c * r = r * c := mul_comm _ _
    omega
  have hc : e < c := by
    by_contra hcon
    have h6 : r * c ≤ r * e := Nat.mul_le_mul_left r (by omega)
    have h7 : r * e < v * e := Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
    omega
  exact theorem_1 r c e he1 (lt_min hr hc) ⟨v, by rw [he, mul_comm]⟩ h4 h5

/-! ## Arrays -/

section Arrays
variable {V : Type*} [Fintype V] [DecidableEq V] {r c : ℕ}

/-- An unordered triple array with the row-sets `R i` and the column-sets `C j` (Definition 3.1). The number of symbols is `Fintype.card V`. -/
def IsUnorderedTripleArray (R : Fin r → Finset V) (C : Fin c → Finset V) : Prop :=
  (∀ i, #(R i) = c) ∧ (∀ j, #(C j) = r) ∧
  (∃ e, (∀ x, #{i | x ∈ R i} = e) ∧ ∀ x, #{j | x ∈ C j} = e) ∧
  (∃ l, ∀ i j, #(R i ∩ C j) = l) ∧
  (∃ l, ∀ i s, i ≠ s → #(R i ∩ R s) = l) ∧
  (∃ l, ∀ j t, j ≠ t → #(C j ∩ C t) = l)

/-- An unordered quad array (Definition 5.8). -/
def IsUnorderedQuadArray (R : Fin r → Finset V) (C : Fin c → Finset V) : Prop :=
  IsUnorderedTripleArray R C ∧ ∃ l, ∀ i s j, i ≠ s → #(R i ∩ R s ∩ C j) = l

/-- The set of the symbols in row `i`. -/
def rowSet (T : Matrix (Fin r) (Fin c) V) (i : Fin r) : Finset V := univ.image fun j => T i j

/-- The set of the symbols in column `j`. -/
def colSet (T : Matrix (Fin r) (Fin c) V) (j : Fin c) : Finset V := univ.image fun i => T i j

/-- A triple array (Definition 2.5): binary, equireplicate, (RC), (RR), (CC). The number of symbols is `Fintype.card V`. -/
def IsTripleArray (T : Matrix (Fin r) (Fin c) V) : Prop :=
  ((∀ i, Function.Injective fun j => T i j) ∧ ∀ j, Function.Injective fun i => T i j) ∧
  (∃ e, ∀ x, #{p : Fin r × Fin c | T p.1 p.2 = x} = e) ∧
  (∃ l, ∀ i j, #(rowSet T i ∩ colSet T j) = l) ∧
  (∃ l, ∀ i s, i ≠ s → #(rowSet T i ∩ rowSet T s) = l) ∧
  (∃ l, ∀ j t, j ≠ t → #(colSet T j ∩ colSet T t) = l)

/-- A quad array (Definition 5.8): a triple array with (RRC). -/
def IsQuadArray (T : Matrix (Fin r) (Fin c) V) : Prop :=
  IsTripleArray T ∧ ∃ l, ∀ i s j, i ≠ s → #(rowSet T i ∩ rowSet T s ∩ colSet T j) = l

omit [Fintype V] in
/-- Double counting of the pairs `(i, x)` with `i ∈ I`, `x ∈ S` and `x ∈ R i`. -/
theorem sum_card_inter (R : Fin r → Finset V) (I : Finset (Fin r)) (S : Finset V) (n : ℕ) (h : ∀ x ∈ S, #{i ∈ I | x ∈ R i} = n) :
    ∑ i ∈ I, #(S ∩ R i) = #S * n := by
  have h1 := Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow (s := I) (t := S) (fun i x => x ∈ R i)
  simp only [Finset.bipartiteAbove, Finset.bipartiteBelow, Finset.filter_mem_eq_inter] at h1
  rw [h1, Finset.sum_congr rfl h, Finset.sum_const, smul_eq_mul]

omit [Fintype V] in
/-- For a fixed row `i`: the number of pairs `(s, x)` with `s ≠ i` and `x` in the rows `i` and `s` and in `S`. -/
theorem card_pairs (R : Fin r → Finset V) (S : Finset V) (e l : ℕ) (h : ∀ x, #{i | x ∈ R i} = e) (i : Fin r)
    (hl : ∀ s, i ≠ s → #(R i ∩ R s ∩ S) = l) : (r - 1) * l = #(R i ∩ S) * (e - 1) := by
  have h1 := sum_card_inter R (univ.erase i) (R i ∩ S) (e - 1) (by
    intro x hx
    have h2 : ({s ∈ univ.erase i | x ∈ R s} : Finset (Fin r)) = ({s | x ∈ R s} : Finset (Fin r)).erase i := by
      ext s; simp
    rw [h2, Finset.card_erase_of_mem (by simpa using (Finset.mem_inter.mp hx).1), h])
  rw [← h1, Finset.sum_congr rfl (g := fun _ => l), Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i)]
  · simp
  · intro s hs
    rw [Finset.inter_right_comm]
    exact hl s (Finset.ne_of_mem_erase hs).symm

omit [Fintype V] in
/-- The transpose of an unordered triple array. -/
theorem IsUnorderedTripleArray.swap {R : Fin r → Finset V} {C : Fin c → Finset V} (h : IsUnorderedTripleArray R C) :
    IsUnorderedTripleArray C R := by
  obtain ⟨h1, h2, ⟨e, h3, h4⟩, ⟨l, h5⟩, h6, h7⟩ := h
  exact ⟨h2, h1, ⟨e, h4, h3⟩, ⟨l, fun j i => by rw [Finset.inter_comm]; exact h5 i j⟩, h7, h6⟩

/-- The parameters of an unordered triple array: `r c = v e`, and a row and a column have `e` common symbols. -/
theorem IsUnorderedTripleArray.params {R : Fin r → Finset V} {C : Fin c → Finset V} (h : IsUnorderedTripleArray R C) (hr : 0 < r)
    (hc : 0 < c) : ∃ e, 0 < e ∧ 0 < Fintype.card V ∧ r * c = Fintype.card V * e ∧ (∀ x, #{i | x ∈ R i} = e) ∧
      (∀ i j, #(R i ∩ C j) = e) := by
  obtain ⟨h1, h2, ⟨e, h3, -⟩, ⟨l, h5⟩, -, -⟩ := h
  have hrc : r * c = Fintype.card V * e := by
    have h6 := sum_card_inter R univ univ e (fun x _ => h3 x)
    simpa [h1] using h6
  have hpos : 0 < Fintype.card V * e := hrc ▸ Nat.mul_pos hr hc
  refine ⟨e, Nat.pos_of_mul_pos_left hpos, Nat.pos_of_mul_pos_right hpos, hrc, h3, fun i j => ?_⟩
  have h7 := sum_card_inter R univ (C j) e (fun x _ => h3 x)
  have h8 : ∀ i ∈ (univ : Finset (Fin r)), #(C j ∩ R i) = l := fun i _ => by rw [Finset.inter_comm]; exact h5 i j
  rw [Finset.sum_congr rfl h8, Finset.sum_const, h2] at h7
  simp only [Finset.card_univ, Fintype.card_fin, smul_eq_mul] at h7
  rw [h5, Nat.eq_of_mul_eq_mul_left hr h7]

/-- The parameters of an unordered triple array are admissible for triple arrays. -/
theorem IsUnorderedTripleArray.admissible {R : Fin r → Finset V} {C : Fin c → Finset V} (h : IsUnorderedTripleArray R C) (hr : 0 < r)
    (hc : 0 < c) : AdmissibleTriple r c (Fintype.card V) := by
  obtain ⟨e, -, hv, hrc, h3, -⟩ := h.params hr hc
  obtain ⟨e', -, -, hrc', h3', -⟩ := h.swap.params hc hr
  have hdiv : r * c / Fintype.card V = e := by rw [hrc]; exact Nat.mul_div_cancel_left e hv
  have hee : e' = e := Nat.eq_of_mul_eq_mul_left hv (by rw [← hrc, ← hrc', mul_comm])
  subst hee
  obtain ⟨h1, h2, -, -, ⟨l, h6⟩, ⟨m, h7⟩⟩ := h
  refine ⟨⟨_, hrc⟩, ?_, ?_⟩ <;> rw [hdiv]
  · have := card_pairs R univ _ l h3 ⟨0, hr⟩ (fun s hs => by rw [Finset.inter_univ]; exact h6 _ _ hs)
    rw [Finset.inter_univ, h1] at this
    exact ⟨l, this.symm⟩
  · have := card_pairs C univ _ m h3' ⟨0, hc⟩ (fun s hs => by rw [Finset.inter_univ]; exact h7 _ _ hs)
    rw [Finset.inter_univ, h2] at this
    exact ⟨m, this.symm⟩

/-- The parameters of an unordered quad array are admissible for quad arrays. -/
theorem IsUnorderedQuadArray.admissible {R : Fin r → Finset V} {C : Fin c → Finset V} (h : IsUnorderedQuadArray R C) (hr : 0 < r)
    (hc : 0 < c) : AdmissibleQuad r c (Fintype.card V) := by
  refine ⟨h.1.admissible hr hc, ?_⟩
  obtain ⟨e, -, hv, hrc, h3, h4⟩ := h.1.params hr hc
  have hdiv : r * c / Fintype.card V = e := by rw [hrc]; exact Nat.mul_div_cancel_left e hv
  obtain ⟨l, h5⟩ := h.2
  have := card_pairs R (C ⟨0, hc⟩) e l h3 ⟨0, hr⟩ (fun s hs => h5 _ _ _ hs)
  rw [h4] at this
  rw [hdiv]
  exact ⟨l, this.symm⟩

theorem Nontrivial.pos {v : ℕ} (h : Nontrivial r c v) : 0 < r ∧ 0 < c := by
  have h1 : 0 < r * c := lt_of_le_of_lt (Nat.zero_le _) h.2
  exact ⟨Nat.pos_of_mul_pos_right h1, Nat.pos_of_mul_pos_left h1⟩

/-- **Corollary 2** for unordered arrays: the transpose of a non-trivial unordered quad array is not an unordered quad array. -/
theorem corollary_2_unordered (R : Fin r → Finset V) (C : Fin c → Finset V) (hv : Nontrivial r c (Fintype.card V))
    (h : IsUnorderedQuadArray R C) : ¬ IsUnorderedQuadArray C R := fun h' =>
  corollary_2 r c _ hv ⟨h.admissible hv.pos.1 hv.pos.2, h'.admissible hv.pos.2 hv.pos.1⟩

/-- **Remark 3** for unordered arrays: a trivial unordered triple array is an unordered quad array. -/
theorem remark_3_unordered (R : Fin r → Finset V) (C : Fin c → Finset V) (hr : 0 < r) (hc : 0 < c)
    (hv : ¬ Nontrivial r c (Fintype.card V)) (h : IsUnorderedTripleArray R C) : IsUnorderedQuadArray R C := by
  refine ⟨h, ?_⟩
  obtain ⟨e, he, hv0, hrc, h3, -⟩ := h.params hr hc
  obtain ⟨h1, h2, -, -, ⟨l, h6⟩, -⟩ := h
  have hcv : c ≤ Fintype.card V := by rw [← h1 ⟨0, hr⟩]; exact Finset.card_le_univ _
  have hrv : r ≤ Fintype.card V := by rw [← h2 ⟨0, hc⟩]; exact Finset.card_le_univ _
  have hle : Fintype.card V ≤ r * c := by rw [hrc]; exact Nat.le_mul_of_pos_right _ he
  have hcases : Fintype.card V = r * c ∨ Fintype.card V = c ∨ Fintype.card V = r := by
    unfold Nontrivial at hv
    omega
  rcases hcases with h0 | h0 | h0
  · have he1 : e = 1 := by
      rw [← h0] at hrc
      exact (Nat.eq_of_mul_eq_mul_left hv0 (by rw [mul_one]; exact hrc)).symm
    refine ⟨0, fun i s j his => ?_⟩
    rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
    intro x hx
    simp only [Finset.mem_inter] at hx
    have h8 := h3 x
    rw [he1, Finset.card_eq_one] at h8
    obtain ⟨k, hk⟩ := h8
    have hi : i ∈ ({k} : Finset (Fin r)) := by rw [← hk]; simpa using hx.1.1
    have hs : s ∈ ({k} : Finset (Fin r)) := by rw [← hk]; simpa using hx.1.2
    exact his ((Finset.mem_singleton.mp hi).trans (Finset.mem_singleton.mp hs).symm)
  · have hR : ∀ i, R i = univ := fun i => Finset.eq_univ_of_card _ (by rw [h1, h0])
    exact ⟨r, fun i s j _ => by simp [hR, h2]⟩
  · have hC : ∀ j, C j = univ := fun j => Finset.eq_univ_of_card _ (by rw [h2, h0])
    exact ⟨l, fun i s j his => by rw [hC, Finset.inter_univ]; exact h6 i s his⟩

/-! ### From arrays to unordered arrays -/

omit [Fintype V] in
theorem mem_rowSet (T : Matrix (Fin r) (Fin c) V) (i : Fin r) (x : V) : x ∈ rowSet T i ↔ ∃ j, T i j = x := by
  simp [rowSet]

omit [Fintype V] in
/-- If no symbol is repeated in a row, then the number of cells with `x` is the number of rows with `x`. -/
theorem card_cells (T : Matrix (Fin r) (Fin c) V) (h : ∀ i, Function.Injective fun j => T i j) (x : V) :
    #{p : Fin r × Fin c | T p.1 p.2 = x} = #{i | x ∈ rowSet T i} := by
  refine Finset.card_bij (fun p _ => p.1) ?_ ?_ ?_
  · intro p hp
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
    exact (mem_rowSet T p.1 x).mpr ⟨p.2, hp⟩
  · intro p hp q hq hpq
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp hq
    refine Prod.ext hpq (h p.1 ?_)
    change T p.1 p.2 = T p.1 q.2
    rw [hp, hpq, hq]
  · intro i hi
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
    obtain ⟨j, hj⟩ := (mem_rowSet T i x).mp hi
    exact ⟨(i, j), by simpa using hj, rfl⟩

omit [Fintype V] in
/-- A symbol occurs in the transpose as often as in the array. -/
theorem card_cells_transpose (T : Matrix (Fin r) (Fin c) V) (x : V) :
    #{p : Fin c × Fin r | T.transpose p.1 p.2 = x} = #{p : Fin r × Fin c | T p.1 p.2 = x} := by
  refine Finset.card_bij (fun p _ => (p.2, p.1)) ?_ ?_ ?_
  · intro p hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hp).2⟩
  · intro p _ q _ hpq
    exact Prod.ext (congrArg Prod.snd hpq) (congrArg Prod.fst hpq)
  · intro p hp
    exact ⟨(p.2, p.1), Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hp).2⟩, rfl⟩

omit [Fintype V] in
/-- The transpose of a triple array is a triple array. -/
theorem IsTripleArray.transpose {T : Matrix (Fin r) (Fin c) V} (h : IsTripleArray T) : IsTripleArray T.transpose := by
  obtain ⟨⟨h1, h2⟩, ⟨e, h3⟩, ⟨l, h4⟩, h5, h6⟩ := h
  refine ⟨⟨h2, h1⟩, ⟨e, fun x => ?_⟩, ⟨l, fun j i => ?_⟩, h6, h5⟩
  · rw [card_cells_transpose, h3]
  · rw [Finset.inter_comm]; exact h4 i j

omit [Fintype V] in
/-- The row-sets and the column-sets of a triple array form an unordered triple array. -/
theorem IsTripleArray.unordered {T : Matrix (Fin r) (Fin c) V} (h : IsTripleArray T) :
    IsUnorderedTripleArray (rowSet T) (colSet T) := by
  obtain ⟨e', h3'⟩ := h.transpose.2.1
  obtain ⟨⟨h1, h2⟩, ⟨e, h3⟩, h4, h5, h6⟩ := h
  refine ⟨fun i => ?_, fun j => ?_, ⟨e, fun x => ?_, fun x => ?_⟩, h4, h5, h6⟩
  · rw [rowSet, Finset.card_image_of_injective _ (h1 i)]; simp
  · rw [colSet, Finset.card_image_of_injective _ (h2 j)]; simp
  · rw [← card_cells T h1, h3]
  · have h7 : #{p : Fin c × Fin r | T.transpose p.1 p.2 = x} = #{j | x ∈ colSet T j} := card_cells T.transpose h2 x
    rw [← h7, card_cells_transpose, h3]

/-- **Corollary 2** for arrays: the transpose of a non-trivial quad array is not a quad array. -/
theorem corollary_2_array (T : Matrix (Fin r) (Fin c) V) (hv : Nontrivial r c (Fintype.card V)) (h : IsQuadArray T) :
    ¬ IsQuadArray T.transpose := fun h' =>
  corollary_2_unordered (rowSet T) (colSet T) hv ⟨h.1.unordered, h.2⟩ ⟨h.1.unordered.swap, h'.2⟩

/-- **Remark 3**: a triple array with at least one row and one column is a quad array in both orientations if and only if it is trivial. -/
theorem remark_3 (T : Matrix (Fin r) (Fin c) V) (hr : 0 < r) (hc : 0 < c) (h : IsTripleArray T) :
    (IsQuadArray T ∧ IsQuadArray T.transpose) ↔ ¬ Nontrivial r c (Fintype.card V) := by
  constructor
  · rintro ⟨h1, h2⟩ hv
    exact corollary_2_array T hv h1 h2
  · intro hv
    have hv' : ¬ Nontrivial c r (Fintype.card V) := by
      unfold Nontrivial at hv ⊢
      rwa [max_comm, mul_comm]
    exact ⟨⟨h, (remark_3_unordered _ _ hr hc hv h.unordered).2⟩,
      ⟨h.transpose, (remark_3_unordered _ _ hc hr hv' h.unordered.swap).2⟩⟩

end Arrays

/-! ## Controls -/

/-- **Remark 4**: the condition `e ∣ r * c` in Theorem 1 cannot be dropped. -/
theorem remark_4 : ∃ r c e : ℕ, 1 < e ∧ e < min r c ∧ (r - 1) ∣ e * (e - 1) ∧ (c - 1) ∣ e * (e - 1) := ⟨7, 4, 3, by decide⟩

/-- The `(4 × 9, 12)`-triple array of Figure 1 of the source, with the symbols `0, …, 11` instead of `1, …, 12`. -/
def figure1 : Matrix (Fin 4) (Fin 9) (Fin 12) :=
  !![4, 6, 5, 7, 10, 8, 3, 11, 9; 2, 7, 6, 4, 1, 0, 11, 5, 10; 3, 2, 9, 1, 6, 4, 0, 8, 11; 5, 8, 0, 9, 3, 10, 7, 1, 2]

/-- Non-trivial quad arrays exist. -/
theorem figure1_quad : Nontrivial 4 9 (Fintype.card (Fin 12)) ∧ IsQuadArray figure1 := by
  refine ⟨by simp [Nontrivial], ⟨⟨?_, ⟨3, ?_⟩, ⟨3, ?_⟩, ⟨6, ?_⟩, ⟨1, ?_⟩⟩, ⟨2, ?_⟩⟩⟩
  all_goals decide +kernel

end QuadTranspose

#print axioms QuadTranspose.theorem_1
#print axioms QuadTranspose.corollary_2
#print axioms QuadTranspose.corollary_2_unordered
#print axioms QuadTranspose.corollary_2_array
#print axioms QuadTranspose.IsUnorderedTripleArray.admissible
#print axioms QuadTranspose.IsUnorderedQuadArray.admissible
#print axioms QuadTranspose.remark_3_unordered
#print axioms QuadTranspose.remark_3
#print axioms QuadTranspose.remark_4
#print axioms QuadTranspose.figure1_quad
