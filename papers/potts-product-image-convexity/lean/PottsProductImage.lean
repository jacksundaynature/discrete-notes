import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic

/-!
# When is the image of the product measures convex for the antiferromagnetic Potts model?

"The paper" is K. Liu, N. Mani, F. Pernice, *Counterexamples to a Weitz-Style Reduction for Multispin Systems*,
arXiv:2411.06541v2. Its Question 4 asks whether the set `F^prod_{A,d}` is convex for `q ≥ 3`, `A = 1 1ᵀ - (1 - β) I` and
`max {0, 1 - q/(d+1)} ≤ β ≤ 1`, where `d ≥ 2` by Definition 2.

- `convex_iff`: for `q, d ≥ 2` and `0 ≤ β ≤ 1` the set is convex if and only if `β = 1`, or `q ≤ 3`, or `β = 0` and `d ≥ q - 1`.
- `not_convex`: the set is not convex for `q ≥ 4`, `d ≥ 2`, and `0 < β < 1`, or `β = 0` and `d ≤ q - 2`.
- `not_question4`: so the answer to the question, read as a statement about all its parameters, is negative.
- `FprodDef_zero`: for `β = 0` and `d ≥ q - 1` the set is the whole simplex.
- `FprodDef_three`: for `q = 3` and `0 < β < 1` the set is given by linear inequalities.
-/

namespace PottsBP

open Finset

/-! ## Definitions, for all `q`, `d` and `A` -/

/-- Equation (2) of the paper: `G_{A,d,c}(ν) = E_{τ ∼ ν} [∏ᵢ A_{c,τ(i)}]`. -/
def G {q d : ℕ} (A : Matrix (Fin q) (Fin q) ℝ) (ν : (Fin d → Fin q) → ℝ) (c : Fin q) : ℝ := ∑ τ, ν τ * ∏ i, A c (τ i)

/-- Equation (1) of the paper: `F_{A,d,c}(ν) = G_c(ν) / ∑_b G_b(ν)`. -/
noncomputable def F {q d : ℕ} (A : Matrix (Fin q) (Fin q) ℝ) (ν : (Fin d → Fin q) → ℝ) (c : Fin q) : ℝ :=
  G A ν c / ∑ b, G A ν b

/-- The product of the functions `μ₁, …, μ_d` on `[q]`, as a function on `[q]^d`. -/
def prodMeasure {q d : ℕ} (μ : Fin d → Fin q → ℝ) (τ : Fin d → Fin q) : ℝ := ∏ i, μ i (τ i)

/-- `ν` is a product measure on `[q]^d`: the product of `d` probability distributions on `[q]`, which may be different. The
probability distributions on a finite set are the elements of `stdSimplex`. -/
def IsProductMeasure {q d : ℕ} (ν : (Fin d → Fin q) → ℝ) : Prop :=
  ∃ μ : Fin d → Fin q → ℝ, (∀ i, μ i ∈ stdSimplex ℝ (Fin q)) ∧ ν = prodMeasure μ

/-- Equation (5) of the paper, in Definition 2: `F^prod_{A,d}`. -/
def Fprod {q : ℕ} (A : Matrix (Fin q) (Fin q) ℝ) (d : ℕ) : Set (Fin q → ℝ) :=
  F A '' {ν : (Fin d → Fin q) → ℝ | IsProductMeasure ν}

/-- The matrix of the Potts model: `1 1ᵀ - (1 - β) I`. -/
def potts (q : ℕ) (β : ℝ) : Matrix (Fin q) (Fin q) ℝ := Matrix.vecMulVec 1 1 - (1 - β) • (1 : Matrix (Fin q) (Fin q) ℝ)

/-- The statement that Question 4 of the paper asks about: `F^prod_{A,d}` is convex for all parameters. -/
def Question4 : Prop :=
  ∀ q d : ℕ, 3 ≤ q → 2 ≤ d → ∀ β : ℝ, max 0 (1 - (q : ℝ) / (d + 1)) ≤ β → β ≤ 1 → Convex ℝ (Fprod (potts q β) d)

/-! ## The definitions fit together -/

/-- The entries: `β` on the diagonal and `1` elsewhere. -/
theorem potts_apply (q : ℕ) (β : ℝ) (a b : Fin q) : potts q β a b = if a = b then β else 1 := by
  simp only [potts, Matrix.sub_apply, Matrix.vecMulVec_apply, Matrix.smul_apply, Matrix.one_apply, Pi.one_apply, smul_eq_mul]
  split_ifs <;> ring

/-- A product measure is a probability distribution on `[q]^d`. -/
theorem IsProductMeasure.mem_stdSimplex {q d : ℕ} {ν : (Fin d → Fin q) → ℝ} (h : IsProductMeasure ν) :
    ν ∈ stdSimplex ℝ (Fin d → Fin q) := by
  obtain ⟨μ, hμ, rfl⟩ := h
  refine ⟨fun τ => prod_nonneg fun i _ => (hμ i).1 _, ?_⟩
  have := prod_univ_sum (fun _ : Fin d => (univ : Finset (Fin q))) (fun i b => μ i b)
  rw [Fintype.piFinset_univ] at this
  simp only [prodMeasure]
  rw [← this]
  exact prod_eq_one fun i _ => (hμ i).2

/-! ## The product formula -/

/-- For a product measure, `G` is a product over the factors. -/
theorem G_prod {q d : ℕ} (A : Matrix (Fin q) (Fin q) ℝ) (μ : Fin d → Fin q → ℝ) (c : Fin q) :
    G A (prodMeasure μ) c = ∏ i, ∑ b, μ i b * A c b := by
  have := prod_univ_sum (fun _ : Fin d => (univ : Finset (Fin q))) (fun i b => μ i b * A c b)
  rw [Fintype.piFinset_univ] at this
  rw [this]
  simp only [G, prodMeasure, prod_mul_distrib]

/-! ## Words and their counts -/

/-- The number of the positions with the colour `c` in the word `τ`. -/
def cnt {q d : ℕ} (τ : Fin d → Fin q) (c : Fin q) : ℕ := (univ.filter fun i => τ i = c).card

theorem sum_cnt {q d : ℕ} (τ : Fin d → Fin q) : ∑ c, cnt τ c = d := by
  have := card_eq_sum_card_fiberwise (f := τ) (s := univ) (t := univ) fun _ _ => mem_coe.2 (mem_univ _)
  rw [card_univ, Fintype.card_fin] at this
  exact this.symm

/-- Every function with the sum `d` is the function of counts of a word. -/
theorem exists_word {q d : ℕ} (f : Fin q → ℕ) (h : ∑ c, f c = d) : ∃ τ : Fin d → Fin q, ∀ c, cnt τ c = f c := by
  let e : Fin d ≃ Σ c, Fin (f c) := Fintype.equivOfCardEq (by simp [h])
  refine ⟨fun i => (e i).1, fun c => ?_⟩
  rw [cnt, card_filter, e.sum_comp fun x => if x.1 = c then 1 else 0, Fintype.sum_sigma, sum_eq_single c (fun x _ hx => by simp [hx]) (by simp)]
  simp

/-- The count without the position `i`. -/
def off {q d : ℕ} (τ : Fin d → Fin q) (i : Fin d) (c : Fin q) : ℕ := ∑ j ∈ univ.erase i, if τ j = c then 1 else 0

theorem cnt_update {q d : ℕ} (τ : Fin d → Fin q) (i : Fin d) (x c : Fin q) :
    cnt (Function.update τ i x) c = off τ i c + if x = c then 1 else 0 := by
  rw [cnt, card_filter, ← sum_erase_add univ _ (mem_univ i), Function.update_self, off]
  congr 1
  exact sum_congr rfl fun j hj => by rw [Function.update_of_ne (ne_of_mem_erase hj)]

theorem cnt_eq {q d : ℕ} (τ : Fin d → Fin q) (i : Fin d) (c : Fin q) :
    cnt τ c = off τ i c + if τ i = c then 1 else 0 := by
  rw [← cnt_update, Function.update_eq_self]

theorem prod_potts {q d : ℕ} (β : ℝ) (τ : Fin d → Fin q) (c : Fin q) : ∏ i, potts q β c (τ i) = β ^ cnt τ c := by
  simp only [potts_apply, prod_ite, prod_const, one_pow, mul_one, cnt, eq_comm]

theorem G_eq {q d : ℕ} (β : ℝ) (ν : (Fin d → Fin q) → ℝ) (c : Fin q) :
    G (potts q β) ν c = ∑ τ, ν τ * β ^ cnt τ c := by
  simp only [G, prod_potts]

/-- The point mass at a word is a product measure. -/
def pt {q d : ℕ} (τ : Fin d → Fin q) : (Fin d → Fin q) → ℝ := prodMeasure fun i => Pi.single (τ i) 1

theorem pt_isProductMeasure {q d : ℕ} (τ : Fin d → Fin q) : IsProductMeasure (pt τ) :=
  ⟨_, fun _ => single_mem_stdSimplex ℝ _, rfl⟩

theorem G_pt {q d : ℕ} (β : ℝ) (τ : Fin d → Fin q) (c : Fin q) : G (potts q β) (pt τ) c = β ^ cnt τ c := by
  rw [pt, G_prod, ← prod_potts]
  exact prod_congr rfl fun i _ => by simp [Pi.single_apply]

/-! ## The set `W` of words

`S` is a set of three colours and `k` a function with the sum `d - 2`. The words in `W` have the counts `k c` for the colours `c`
outside of `S`, and `k c` or `k c + 1` for the colours in `S`. The latter occurs for exactly two colours. -/

def W {q d : ℕ} (S : Finset (Fin q)) (k : Fin q → ℕ) (τ : Fin d → Fin q) : Prop :=
  (∀ c ∉ S, cnt τ c = k c) ∧ ∀ c ∈ S, cnt τ c = k c ∨ cnt τ c = k c + 1

/-- For each colour `x`, some colour of `S` other than `x` occurs `k + 1` times. -/
theorem W.exists_ne {q d : ℕ} {S : Finset (Fin q)} {k : Fin q → ℕ} {τ : Fin d → Fin q} (h : W S k τ)
    (hk : ∑ c, k c + 2 = d) (x : Fin q) : ∃ b ∈ S, b ≠ x ∧ cnt τ b = k b + 1 := by
  by_contra hn
  push Not at hn
  have h1 : ∑ c, cnt τ c ≤ ∑ c, (k c + if c = x then 1 else 0) := by
    refine sum_le_sum fun c _ => ?_
    by_cases hc : c ∈ S
    · by_cases hx : c = x
      · rw [if_pos hx]; rcases h.2 c hc with h | h <;> omega
      · have := (h.2 c hc).resolve_right (hn c hc hx); omega
    · have := h.1 c hc; omega
  rw [sum_cnt, sum_add_distrib, sum_ite_eq' univ x, if_pos (mem_univ x)] at h1
  omega

/-- If all words in the support of a product measure belong to `W`, then some colour `b` of `S` occurs `k b + 1` times in all of
them. The support is given by the sets `A i` of the letters in the positions `i`. -/
theorem exists_const {q d : ℕ} {S : Finset (Fin q)} {k : Fin q → ℕ} (hS : S.card = 3) (hk : ∑ c, k c + 2 = d)
    {A : Fin d → Set (Fin q)} (hA : ∀ i, (A i).Nonempty) (hW : ∀ τ : Fin d → Fin q, (∀ i, τ i ∈ A i) → W S k τ) :
    ∃ b ∈ S, ∀ τ : Fin d → Fin q, (∀ i, τ i ∈ A i) → cnt τ b = k b + 1 := by
  choose σ hσ using hA
  have hup : ∀ {τ : Fin d → Fin q} {i x}, (∀ j, τ j ∈ A j) → x ∈ A i → ∀ j, Function.update τ i x j ∈ A j := by
    intro τ i x hτ hx j
    by_cases hj : j = i
    · subst hj; rwa [Function.update_self]
    · rw [Function.update_of_ne hj]; exact hτ j
  -- a position with two letters has only letters of `S`
  have hAS : ∀ {i x y}, x ∈ A i → y ∈ A i → x ≠ y → x ∈ S := by
    intro i x y hx hy hxy
    by_contra h
    have h1 := (hW _ (hup hσ hx)).1 x h
    have h2 := (hW _ (hup hσ hy)).1 x h
    rw [cnt_update, if_pos rfl] at h1
    rw [cnt_update, if_neg hxy.symm] at h2
    omega
  -- two positions do not have a common letter, if both have another letter, too
  have hcom : ∀ {i j c y z}, i ≠ j → c ∈ A i → y ∈ A i → c ≠ y → c ∈ A j → z ∈ A j → c ≠ z → False := by
    intro i j c y z hij hci hy hcy hcj hz hcz
    have hc := hAS hci hy hcy
    have h1 := (hW _ (hup (hup hσ hci) hcj)).2 c hc
    have h2 := (hW _ (hup (hup hσ hy) hz)).2 c hc
    have e1 := cnt_update (Function.update σ i c) j c c
    have e2 := cnt_update (Function.update σ i c) j z c
    have e3 := cnt_update (Function.update σ j z) i c c
    have e4 := cnt_update (Function.update σ j z) i y c
    rw [if_pos rfl] at e1 e3
    rw [if_neg hcz.symm, Function.update_comm hij] at e2
    rw [if_neg hcy.symm, Function.update_comm hij.symm] at e4
    omega
  -- so at most one position has more than one letter
  have hone : ∀ {i j x y x' y'}, i ≠ j → x ∈ A i → y ∈ A i → x ≠ y → x' ∈ A j → y' ∈ A j → x' ≠ y' → False := by
    intro i j x y x' y' hij hx hy hxy hx' hy' hxy'
    by_cases h1 : x = x'
    · subst h1; exact hcom hij hx hy hxy hx' hy' hxy'
    by_cases h2 : x = y'
    · subst h2; exact hcom hij hx hy hxy hy' hx' hxy'.symm
    by_cases h3 : y = x'
    · subst h3; exact hcom hij hy hx hxy.symm hx' hy' hxy'
    by_cases h4 : y = y'
    · subst h4; exact hcom hij hy hx hxy.symm hy' hx' hxy'.symm
    have hsub : ({x, y, x', y'} : Finset (Fin q)) ⊆ S := by
      intro c hc
      simp only [mem_insert, mem_singleton] at hc
      rcases hc with rfl | rfl | rfl | rfl
      exacts [hAS hx hy hxy, hAS hy hx hxy.symm, hAS hx' hy' hxy', hAS hy' hx' hxy'.symm]
    have hcard := card_le_card hsub
    rw [card_insert_of_notMem (by simp [hxy, h1, h2]), card_insert_of_notMem (by simp [h3, h4]), card_pair hxy', hS] at hcard
    omega
  obtain ⟨i, hi⟩ : ∃ i, ∀ j ≠ i, ∀ x ∈ A j, ∀ y ∈ A j, x = y := by
    by_cases h : ∃ i, ∃ x ∈ A i, ∃ y ∈ A i, x ≠ y
    · obtain ⟨i, x, hx, y, hy, hxy⟩ := h
      exact ⟨i, fun j hj x' hx' y' hy' => by_contra fun hn => hone hj.symm hx hy hxy hx' hy' hn⟩
    · push Not at h
      exact ⟨⟨0, by omega⟩, fun j _ => h j⟩
  obtain ⟨b, hb, hbi, hcnt⟩ := (hW σ hσ).exists_ne hk (σ i)
  refine ⟨b, hb, fun τ hτ => ?_⟩
  have h1 : off τ i b = off σ i b :=
    sum_congr rfl fun j hj => by rw [hi j (ne_of_mem_erase hj) _ (hτ j) _ (hσ j)]
  have h2 := cnt_eq τ i b
  have h3 := cnt_eq σ i b
  rw [if_neg hbi.symm] at h3
  rcases (hW τ hτ).2 b hb with h | h <;> omega

/-! ## A sufficient condition

The linear function `Φ = ∑ w_c G_c` is `≥ 0` at all words, with equality exactly for the words in `W`. This follows from bounds
`α_c - r n ≤ w_c β^n` for the single colours, since the counts of a word have the sum `d` and `∑ α_c = r d`. -/

theorem not_convex_of {q d : ℕ} {β : ℝ} (h0 : 0 ≤ β) (h1 : β < 1) {S : Finset (Fin q)} (hS : S.card = 3) {o : Fin q}
    (ho : o ∉ S) {k : Fin q → ℕ} (hk : ∑ c, k c + 2 = d) (hko : k o = 0) (hkS : ∀ b ∈ S, β ^ k b ≠ 0)
    {w α : Fin q → ℝ} {r : ℝ} (hα : ∑ c, α c = r * d) (hle : ∀ c (n : ℕ), α c - r * n ≤ w c * β ^ n)
    (hout : ∀ c ∉ S, ∀ n : ℕ, w c * β ^ n = α c - r * n ↔ n = k c)
    (hin : ∀ c ∈ S, ∀ n : ℕ, w c * β ^ n = α c - r * n ↔ n = k c ∨ n = k c + 1) :
    ¬ Convex ℝ (Fprod (potts q β) d) := by
  intro hc
  -- the linear function at the words
  have hsum : ∀ τ : Fin d → Fin q, ∑ c, (α c - r * cnt τ c) = 0 := fun τ => by
    have : (∑ c, (cnt τ c : ℝ)) = d := by exact_mod_cast sum_cnt τ
    rw [sum_sub_distrib, ← mul_sum, this, hα, sub_self]
  have hΦ0 : ∀ τ : Fin d → Fin q, 0 ≤ ∑ c, w c * β ^ cnt τ c := fun τ =>
    (hsum τ).symm.le.trans (sum_le_sum fun c _ => hle c _)
  have hΦW : ∀ τ : Fin d → Fin q, ∑ c, w c * β ^ cnt τ c = 0 ↔ W S k τ := by
    intro τ
    rw [← hsum τ, eq_comm, sum_eq_sum_iff_of_le fun c _ => hle c _]
    constructor
    · intro h
      exact ⟨fun c hc => (hout c hc _).1 (h c (mem_univ c)).symm, fun c hc => (hin c hc _).1 (h c (mem_univ c)).symm⟩
    · intro h c _
      by_cases hc : c ∈ S
      · exact ((hin c hc _).2 (h.2 c hc)).symm
      · exact ((hout c hc _).2 (h.1 c hc)).symm
  -- three words in `W`
  have hw : ∀ x ∈ S, ∃ τ : Fin d → Fin q, ∀ c, cnt τ c = k c + if c ∈ S.erase x then 1 else 0 := by
    intro x hx
    apply exists_word
    rw [sum_add_distrib, sum_boole, filter_mem_eq_inter, univ_inter, card_erase_of_mem hx, hS]
    exact hk
  choose! t ht using hw
  have htW : ∀ x ∈ S, W S k (t x) := by
    intro x hx
    refine ⟨fun c hc => ?_, fun c _ => ?_⟩
    · rw [ht x hx, if_neg fun h => hc (mem_of_mem_erase h), add_zero]
    · rw [ht x hx]; split_ifs
      · exact Or.inr rfl
      · exact Or.inl rfl
  have hto : ∀ x ∈ S, β ^ cnt (t x) o = 1 := fun x hx => by rw [(htW x hx).1 o ho, hko, pow_zero]
  -- the sum of the three vectors
  let P : Fin q → ℝ := fun c => ∑ x ∈ S, β ^ cnt (t x) c
  have hPo : P o = 3 := by
    change ∑ x ∈ S, β ^ cnt (t x) o = 3
    rw [sum_congr rfl hto, sum_const, hS]; norm_num
  have hPS : ∀ b ∈ S, P b = β ^ k b + 2 * β ^ (k b + 1) := by
    intro b hb
    change ∑ x ∈ S, β ^ cnt (t x) b = _
    rw [← add_sum_erase S _ hb, ht b hb, if_neg (notMem_erase b S), add_zero]
    congr 1
    rw [sum_congr rfl (g := fun _ => β ^ (k b + 1)), sum_const, card_erase_of_mem hb, hS]
    · norm_num
    · intro x hx
      rw [ht x (mem_of_mem_erase hx), if_pos (mem_erase.2 ⟨(ne_of_mem_erase hx).symm, hb⟩)]
  -- the point `z` of the convex hull
  let D : Fin q → ℝ := fun x => ∑ c, β ^ cnt (t x) c
  have hD : ∀ x ∈ S, 0 < D x := fun x hx =>
    lt_of_lt_of_le (by rw [hto x hx]; exact one_pos)
      (single_le_sum (f := fun c => β ^ cnt (t x) c) (fun c _ => pow_nonneg h0 _) (mem_univ o))
  have hSne : S.Nonempty := card_pos.1 (by omega)
  have hT : 0 < ∑ x ∈ S, D x := sum_pos hD hSne
  have hmem := hc.sum_mem (t := S) (w := fun x => D x / ∑ y ∈ S, D y) (z := fun x => F (potts q β) (pt (t x)))
    (fun x hx => div_nonneg (hD x hx).le hT.le) (by rw [← sum_div, div_self hT.ne'])
    (fun x _ => ⟨_, pt_isProductMeasure _, rfl⟩)
  obtain ⟨_, ⟨μ, hμ, rfl⟩, hz⟩ := hmem
  set ν := prodMeasure μ with hν
  set T := ∑ x ∈ S, D x with hTdef
  set Z := ∑ b, G (potts q β) ν b with hZ
  have hz' : ∀ c, G (potts q β) ν c / Z = P c / T := by
    intro c
    have := congrFun hz c
    rw [Finset.sum_apply] at this
    change G (potts q β) ν c / Z = _ at this
    rw [this, sum_div]
    refine sum_congr rfl fun x hx => ?_
    have hF : F (potts q β) (pt (t x)) c = β ^ cnt (t x) c / D x := by
      simp only [F, G_pt]; rfl
    rw [Pi.smul_apply, smul_eq_mul, hF]
    have := (hD x hx).ne'
    field_simp
  have hZ0 : Z ≠ 0 := by
    intro h
    have := hz' o
    rw [h, div_zero, hPo] at this
    exact (div_pos three_pos hT).ne this
  have hG : ∀ c, G (potts q β) ν c = Z / T * P c := by
    intro c
    have := hz' c
    rw [div_eq_iff hZ0] at this
    rw [this]; ring
  -- all words in the support belong to `W`
  have hν0 : ∀ τ, 0 ≤ ν τ := fun τ => prod_nonneg fun i _ => (hμ i).1 _
  have hzero : ∑ τ, ν τ * ∑ c, w c * β ^ cnt τ c = 0 := by
    have e1 : ∑ τ, ν τ * ∑ c, w c * β ^ cnt τ c = ∑ c, w c * G (potts q β) ν c := by
      simp only [G_eq, mul_sum]
      rw [sum_comm]
      exact sum_congr rfl fun c _ => sum_congr rfl fun τ _ => by ring
    have e2 : ∑ c, w c * P c = ∑ x ∈ S, ∑ c, w c * β ^ cnt (t x) c := by
      simp only [P, mul_sum]
      exact sum_comm
    have e3 : ∑ c, w c * P c = 0 := by
      rw [e2]; exact sum_eq_zero fun x hx => (hΦW _).2 (htW x hx)
    rw [e1]
    calc ∑ c, w c * G (potts q β) ν c = Z / T * ∑ c, w c * P c := by
          rw [mul_sum]; exact sum_congr rfl fun c _ => by rw [hG]; ring
      _ = 0 := by rw [e3, mul_zero]
  have hsupp : ∀ τ : Fin d → Fin q, (∀ i, τ i ∈ {x | 0 < μ i x}) → W S k τ := by
    intro τ hτ
    have := (sum_eq_zero_iff_of_nonneg fun τ _ => mul_nonneg (hν0 τ) (hΦ0 τ)).1 hzero τ (mem_univ τ)
    exact (hΦW τ).1 ((mul_eq_zero.1 this).resolve_left (prod_pos fun i _ => hτ i).ne')
  have hne : ∀ i, {x | 0 < μ i x}.Nonempty := by
    intro i
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    have h2 : ∑ x, μ i x = 0 := sum_eq_zero fun x _ =>
      le_antisymm (not_lt.1 fun hx => (h ▸ (show x ∈ {x | 0 < μ i x} from hx) : x ∈ (∅ : Set (Fin q)))) ((hμ i).1 x)
    rw [(hμ i).2] at h2
    exact one_ne_zero h2
  obtain ⟨b, hb, hcnt⟩ := exists_const hS hk hne hsupp
  -- the ratio of `G_b` and `G_o` is wrong
  have hbo : G (potts q β) ν b = β ^ (k b + 1) * G (potts q β) ν o := by
    rw [G_eq, G_eq, mul_sum]
    refine sum_congr rfl fun τ _ => ?_
    by_cases hτ : ν τ = 0
    · rw [hτ]; ring
    · have hτ' : ∀ i, τ i ∈ {x | 0 < μ i x} := fun i =>
        lt_of_le_of_ne ((hμ i).1 _) (Ne.symm (prod_ne_zero_iff.1 hτ i (mem_univ i)))
      rw [hcnt τ hτ', (hsupp τ hτ').1 o ho, hko]; ring
  rw [hG, hG, hPo, hPS b hb] at hbo
  have hl : Z / T ≠ 0 := div_ne_zero hZ0 hT.ne'
  have h3 : Z / T * (β ^ k b * (1 - β)) = 0 := by linear_combination hbo
  rcases mul_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hl) with h | h
  · exact hkS b hb h
  · linarith

/-! ## The case `0 < β < 1` -/

/-- `β^n / β^k` lies above the line through its values at `n = k` and `n = k + 1`. -/
theorem chord {β : ℝ} (h0 : 0 < β) (h1 : β < 1) (k n : ℕ) :
    1 + (1 - β) * k - (1 - β) * n ≤ (β ^ k)⁻¹ * β ^ n ∧
      ((β ^ k)⁻¹ * β ^ n = 1 + (1 - β) * k - (1 - β) * n ↔ n = k ∨ n = k + 1) := by
  have hs : 0 < 1 - β := by linarith
  have hs2 : 0 < (1 - β) ^ 2 := by positivity
  have up : ∀ j : ℕ, 1 - (1 - β) * j ≤ β ^ j := fun j => by
    have := one_add_mul_le_pow (a := β - 1) (by linarith) j
    rw [add_sub_cancel] at this; linarith
  have down : ∀ j : ℕ, β ^ j * (1 + (1 - β) * j) ≤ 1 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      have e : β ^ (j + 1) * (1 + (1 - β) * ((j + 1 : ℕ) : ℝ)) =
          β ^ j * (1 + (1 - β) * j) - β ^ j * ((1 - β) ^ 2 * (1 + j)) := by push_cast; ring
      have : 0 ≤ β ^ j * ((1 - β) ^ 2 * (1 + j)) := by positivity
      linarith
  rcases lt_or_ge n k with h | h
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_lt h
    have hlt : β ^ (j + 1) * (1 + (1 - β) * ((j + 1 : ℕ) : ℝ)) < 1 := by
      have e : β ^ (j + 1) * (1 + (1 - β) * ((j + 1 : ℕ) : ℝ)) =
          β ^ j * (1 + (1 - β) * j) - β ^ j * ((1 - β) ^ 2 * (1 + j)) := by push_cast; ring
      have : 0 < β ^ j * ((1 - β) ^ 2 * (1 + j)) := by positivity
      linarith [down j]
    have e1 : (β ^ (n + j + 1))⁻¹ * β ^ n = (β ^ (j + 1))⁻¹ := by
      rw [add_assoc, pow_add β n]; field_simp
    have hlt' : 1 + (1 - β) * ((j + 1 : ℕ) : ℝ) < (β ^ (j + 1))⁻¹ := by
      rw [lt_inv_comm₀ (by positivity) (by positivity), inv_eq_one_div, lt_div_iff₀ (by positivity)]
      exact hlt
    rw [e1]; push_cast at hlt' ⊢
    refine ⟨by linarith, fun h => ?_, fun h => ?_⟩
    · linarith
    · omega
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
    have e1 : (β ^ k)⁻¹ * β ^ (k + j) = β ^ j := by rw [pow_add]; field_simp
    rw [e1]; push_cast
    refine ⟨by linarith [up j], fun h => ?_, fun h => ?_⟩
    · rcases j with _ | _ | j
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exfalso
        have h2 := mul_le_mul_of_nonneg_left (up (j + 1)) h0.le
        have h3 : 0 < (1 - β) ^ 2 * (j + 1 : ℝ) := by positivity
        have h4 : β ^ (j + 1 + 1) = β * β ^ (j + 1) := by ring
        rw [h4] at h
        push_cast at h h2
        nlinarith
    · rcases h with h | h
      · obtain rfl : j = 0 := by omega
        simp
      · obtain rfl : j = 1 := by omega
        simp only [pow_one, Nat.cast_one]; ring

theorem exists_colours {q : ℕ} (hq : 4 ≤ q) : ∃ (o : Fin q) (S : Finset (Fin q)), S.card = 3 ∧ o ∉ S := by
  have h : 3 ≤ (univ.erase (⟨0, by omega⟩ : Fin q)).card := by
    rw [card_erase_of_mem (mem_univ _), card_univ, Fintype.card_fin]; omega
  obtain ⟨S, hS, hc⟩ := exists_subset_card_eq h
  exact ⟨⟨0, by omega⟩, S, hc, fun h' => notMem_erase _ _ (hS h')⟩

/-- **The set `F^prod_{A,d}` is not convex** for the Potts model with `q ≥ 4`, `d ≥ 2` and `0 < β < 1`. -/
theorem not_convex_of_pos {q d : ℕ} (hq : 4 ≤ q) (hd : 2 ≤ d) {β : ℝ} (h0 : 0 < β) (h1 : β < 1) :
    ¬ Convex ℝ (Fprod (potts q β) d) := by
  obtain ⟨o, S, hS, ho⟩ := exists_colours hq
  obtain ⟨a, ha⟩ : S.Nonempty := card_pos.1 (by omega)
  have hs : 0 < 1 - β := by linarith
  have hoa : o ≠ a := fun h => ho (h ▸ ha)
  let k : Fin q → ℕ := fun c => if c = a then d - 2 else 0
  have hkS : ∀ c ∉ S, k c = 0 := fun c hc => if_neg (show c ≠ a from fun h => hc (h.symm ▸ ha))
  have hksum : ∑ c, k c = d - 2 := by simp [k]
  refine not_convex_of h0.le h1 hS ho (k := k) (by omega) (if_neg hoa) (fun b _ => (pow_pos h0 _).ne') (r := 1 - β)
    (w := fun c => if c ∈ S then (β ^ k c)⁻¹ else if c = o then -(1 + 2 * β) else 0)
    (α := fun c => ((if c ∈ S then 1 else 0) + if c = o then -(1 + 2 * β) else 0) + (1 - β) * k c) ?_ ?_ ?_ ?_
  · have h2 : (∑ c, (k c : ℝ)) = d - 2 := by rw [← Nat.cast_sum, hksum, Nat.cast_sub hd]; norm_num
    rw [sum_add_distrib, sum_add_distrib, ← mul_sum, h2, sum_boole, filter_mem_eq_inter, univ_inter, hS, sum_ite_eq' univ o,
      if_pos (mem_univ o)]
    push_cast; ring
  · intro c n
    by_cases hc : c ∈ S
    · have hco : c ≠ o := fun h => ho (h ▸ hc)
      simp only [if_pos hc, if_neg hco, add_zero]
      exact (chord h0 h1 _ _).1
    · simp only [if_neg hc, hkS c hc, Nat.cast_zero, mul_zero, add_zero, zero_add]
      have hn : 0 ≤ (1 - β) * (n : ℝ) := by positivity
      split_ifs
      · have := pow_le_one₀ (n := n) h0.le h1.le
        nlinarith
      · linarith
  · intro c hc n
    simp only [if_neg hc, hkS c hc, Nat.cast_zero, mul_zero, add_zero, zero_add]
    constructor
    · intro h
      by_contra hn
      have hn' : 0 < (1 - β) * (n : ℝ) := mul_pos hs (by exact_mod_cast Nat.pos_of_ne_zero hn)
      split_ifs at h
      · have := pow_le_one₀ (n := n) h0.le h1.le
        nlinarith
      · linarith
    · rintro rfl; simp
  · intro c hc n
    have hco : c ≠ o := fun h => ho (h ▸ hc)
    simp only [if_pos hc, if_neg hco, add_zero]
    exact (chord h0 h1 _ _).2

/-! ## The case `β = 0` -/

theorem zero_pow_bound (n : ℕ) : (1 : ℝ) - n ≤ 0 ^ n ∧ ((0 : ℝ) ^ n = 1 - n ↔ n = 0 ∨ n = 1) := by
  rcases n with _ | _ | n
  · simp
  · simp
  · have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have h2 : ((n + 1 + 1 : ℕ) : ℝ) = n + 2 := by push_cast; ring
    rw [zero_pow (Nat.succ_ne_zero _), h2]
    exact ⟨by linarith, fun h => by linarith, fun h => by omega⟩

/-- **The set `F^prod_{A,d}` is not convex** for `β = 0` (proper colourings), `q ≥ 4` and `2 ≤ d ≤ q - 2`. -/
theorem not_convex_zero {q d : ℕ} (hq : 4 ≤ q) (hd : 2 ≤ d) (hdq : d + 2 ≤ q) : ¬ Convex ℝ (Fprod (potts q 0) d) := by
  obtain ⟨o, S, hS, ho⟩ := exists_colours hq
  have hcard : d - 2 ≤ ((insert o S)ᶜ).card := by
    rw [card_compl, card_insert_of_notMem ho, hS, Fintype.card_fin]; omega
  obtain ⟨T, hT, hTc⟩ := exists_subset_card_eq hcard
  have hTo : o ∉ T := fun h => mem_compl.1 (hT h) (mem_insert_self _ _)
  have hTS : ∀ c ∈ S, c ∉ T := fun c hc h => mem_compl.1 (hT h) (mem_insert_of_mem hc)
  let k : Fin q → ℕ := fun c => if c ∈ T then 1 else 0
  have hksum : ∑ c, k c = d - 2 := by simp [k, hTc]
  refine not_convex_of le_rfl one_pos hS ho (k := k) (by omega) (if_neg hTo)
    (fun b hb => by simp [k, hTS b hb]) (r := 1)
    (w := fun c => if c ∈ S then 1 else if c ∈ T then 3 else if c = o then -1 else 0)
    (α := fun c => (if c ∈ S then 1 else 0) + (if c ∈ T then 1 else 0) + if c = o then -1 else 0) ?_ ?_ ?_ ?_
  · rw [sum_add_distrib, sum_add_distrib, sum_boole, sum_boole, filter_mem_eq_inter, univ_inter, filter_mem_eq_inter, univ_inter,
      hS, hTc, sum_ite_eq' univ o, if_pos (mem_univ o), Nat.cast_sub hd]
    push_cast; ring
  · intro c n
    have hz := (zero_pow_bound n).1
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hp : (0 : ℝ) ≤ 0 ^ n := pow_nonneg le_rfl n
    have hp1 : (0 : ℝ) ^ n ≤ 1 := pow_le_one₀ le_rfl zero_le_one
    by_cases hc : c ∈ S
    · have hco : c ≠ o := fun h => ho (h ▸ hc)
      simp only [if_pos hc, if_neg hco, if_neg (hTS c hc)]; linarith
    · by_cases hcT : c ∈ T
      · have hco : c ≠ o := fun h => hTo (h ▸ hcT)
        simp only [if_neg hc, if_neg hco, if_pos hcT]; linarith
      · simp only [if_neg hc, if_neg hcT]
        split_ifs <;> linarith
  · intro c hc n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hp : (0 : ℝ) ≤ 0 ^ n := pow_nonneg le_rfl n
    have hp1 : (0 : ℝ) ^ n ≤ 1 := pow_le_one₀ le_rfl zero_le_one
    by_cases hcT : c ∈ T
    · have hco : c ≠ o := fun h => hTo (h ▸ hcT)
      simp only [k, if_neg hc, if_neg hco, if_pos hcT]
      constructor
      · intro h
        rcases (zero_pow_bound n).2.1 (by linarith [(zero_pow_bound n).1]) with rfl | rfl
        · norm_num at h
        · rfl
      · rintro rfl; norm_num
    · simp only [k, if_neg hc, if_neg hcT]
      constructor
      · intro h
        have : (n : ℝ) = 0 := by split_ifs at h <;> linarith
        exact_mod_cast this
      · rintro rfl; split_ifs <;> norm_num
  · intro c hc n
    have hco : c ≠ o := fun h => ho (h ▸ hc)
    simp only [k, if_pos hc, if_neg hco, if_neg (hTS c hc), add_zero, one_mul, zero_add]
    exact (zero_pow_bound n).2

/-- **Proposition 3.1.** The set `F^prod_{A,d}` is not convex if `q ≥ 4`, `d ≥ 2`, and `0 < β < 1`, or `β = 0` and `d ≤ q - 2`. -/
theorem not_convex {q d : ℕ} (hq : 4 ≤ q) (hd : 2 ≤ d) {β : ℝ} (h : (0 < β ∧ β < 1) ∨ (β = 0 ∧ d ≤ q - 2)) :
    ¬ Convex ℝ (Fprod (potts q β) d) := by
  rcases h with ⟨h0, h1⟩ | ⟨rfl, h⟩
  · exact not_convex_of_pos hq hd h0 h1
  · exact not_convex_zero hq hd (by omega)

/-- **The answer to Question 4 of the paper is negative.** -/
theorem not_question4 : ¬ Question4 := fun h =>
  not_convex_of_pos (q := 4) (d := 2) (β := 1 / 2) le_rfl le_rfl (by norm_num) (by norm_num)
    (h 4 2 (by norm_num) le_rfl (1 / 2) (by norm_num) (by norm_num))

/-! ## The set `𝓕^prod` for all parameters

For `β = 0` and `d ≥ q` there are product measures with `∑_b G_b = 0`, for which `F` is not defined. (In Lean the quotient would
be `0`.) The set `FprodDef` consists of the values of `F` at the product measures for which it is defined. -/

def FprodDef {q : ℕ} (A : Matrix (Fin q) (Fin q) ℝ) (d : ℕ) : Set (Fin q → ℝ) :=
  F A '' {ν : (Fin d → Fin q) → ℝ | IsProductMeasure ν ∧ ∑ b, G A ν b ≠ 0}

/-- The product formula for the Potts model: `G_c = ∏ᵢ (1 - (1 - β) μᵢ(c))`. -/
theorem G_potts {q d : ℕ} (β : ℝ) {μ : Fin d → Fin q → ℝ} (hμ : ∀ i, μ i ∈ stdSimplex ℝ (Fin q)) (c : Fin q) :
    G (potts q β) (prodMeasure μ) c = ∏ i, (1 - (1 - β) * μ i c) := by
  rw [G_prod]
  refine prod_congr rfl fun i _ => ?_
  have h : ∀ b, μ i b * potts q β c b = μ i b - (1 - β) * (if c = b then μ i b else 0) := fun b => by
    rw [potts_apply]; split_ifs <;> ring
  simp only [h, sum_sub_distrib, ← mul_sum, sum_ite_eq, mem_univ, if_true]
  rw [(hμ i).2]

theorem G_nonneg {q d : ℕ} {β : ℝ} (h0 : 0 ≤ β) {ν : (Fin d → Fin q) → ℝ} (hν : IsProductMeasure ν) (c : Fin q) :
    0 ≤ G (potts q β) ν c := by
  rw [G_eq]
  exact sum_nonneg fun τ _ => mul_nonneg (hν.mem_stdSimplex.1 τ) (pow_nonneg h0 _)

theorem G_pos {q d : ℕ} {β : ℝ} (h0 : 0 < β) {ν : (Fin d → Fin q) → ℝ} (hν : IsProductMeasure ν) (c : Fin q) :
    0 < G (potts q β) ν c := by
  refine lt_of_le_of_ne (G_nonneg h0.le hν c) fun h => ?_
  rw [G_eq, eq_comm, sum_eq_zero_iff_of_nonneg fun τ _ => mul_nonneg (hν.mem_stdSimplex.1 τ) (pow_nonneg h0.le _)] at h
  have h2 : ∑ τ, ν τ = 0 := sum_eq_zero fun τ ht => (mul_eq_zero.1 (h τ ht)).resolve_right (pow_pos h0 _).ne'
  rw [hν.mem_stdSimplex.2] at h2
  exact one_ne_zero h2

/-- `F` is defined for all product measures if `β > 0` or `d < q`. -/
theorem sum_G_ne_zero {q d : ℕ} (hq : 0 < q) {β : ℝ} (h0 : 0 ≤ β) (h : 0 < β ∨ d < q) {ν : (Fin d → Fin q) → ℝ}
    (hν : IsProductMeasure ν) : ∑ b, G (potts q β) ν b ≠ 0 := by
  intro hz
  have hz' := (sum_eq_zero_iff_of_nonneg fun b _ => G_nonneg h0 hν b).1 hz
  rcases h with h | h
  · exact (G_pos h hν ⟨0, hq⟩).ne' (hz' _ (mem_univ _))
  · have h2 : ∑ τ, ν τ = 0 := by
      refine sum_eq_zero fun τ _ => ?_
      obtain ⟨c, hc⟩ : ∃ c, ∀ i, τ i ≠ c := by
        by_contra hn
        push Not at hn
        have := Fintype.card_le_of_surjective τ hn
        rw [Fintype.card_fin, Fintype.card_fin] at this
        omega
      have hG := hz' c (mem_univ c)
      rw [G_eq, sum_eq_zero_iff_of_nonneg fun τ _ => mul_nonneg (hν.mem_stdSimplex.1 τ) (pow_nonneg h0 _)] at hG
      have := hG τ (mem_univ τ)
      rwa [cnt, filter_eq_empty_iff.2 fun i _ => hc i, card_empty, pow_zero, mul_one] at this
    rw [hν.mem_stdSimplex.2] at h2
    exact one_ne_zero h2

theorem FprodDef_eq {q d : ℕ} (hq : 0 < q) {β : ℝ} (h0 : 0 ≤ β) (h : 0 < β ∨ d < q) :
    FprodDef (potts q β) d = Fprod (potts q β) d := by
  unfold FprodDef Fprod
  congr 1
  ext ν
  exact ⟨fun h' => h'.1, fun h' => ⟨h', sum_G_ne_zero hq h0 h h'⟩⟩

theorem FprodDef_subset {q d : ℕ} {β : ℝ} (h0 : 0 ≤ β) : FprodDef (potts q β) d ⊆ stdSimplex ℝ (Fin q) := by
  rintro _ ⟨ν, ⟨hν, hZ⟩, rfl⟩
  refine ⟨fun c => div_nonneg (G_nonneg h0 hν c) (sum_nonneg fun b _ => G_nonneg h0 hν b), ?_⟩
  simp only [F]
  rw [← sum_div, div_self hZ]

/-- To show that `x` is in the set, it is enough to find a product measure for which `G` is proportional to `x`. -/
theorem mem_FprodDef {q d : ℕ} {β : ℝ} {x : Fin q → ℝ} (hx : x ∈ stdSimplex ℝ (Fin q)) {μ : Fin d → Fin q → ℝ}
    (hμ : ∀ i, μ i ∈ stdSimplex ℝ (Fin q)) {t : ℝ} (ht : t ≠ 0) (h : ∀ c, ∏ i, (1 - (1 - β) * μ i c) = t * x c) :
    x ∈ FprodDef (potts q β) d := by
  have hG : ∀ c, G (potts q β) (prodMeasure μ) c = t * x c := fun c => by rw [G_potts β hμ, h]
  have hZ : ∑ b, G (potts q β) (prodMeasure μ) b = t := by
    simp only [hG]; rw [← mul_sum, hx.2, mul_one]
  refine ⟨_, ⟨⟨μ, hμ, rfl⟩, by rw [hZ]; exact ht⟩, ?_⟩
  funext c
  rw [F, hZ, hG]
  field_simp

/-! ## `β = 1` -/

theorem convex_one {q d : ℕ} : Convex ℝ (FprodDef (potts q 1) d) := by
  have h : ∀ x ∈ FprodDef (potts q 1) d, x = fun _ => 1 / (q : ℝ) := by
    rintro _ ⟨_, ⟨⟨μ, hμ, rfl⟩, _⟩, rfl⟩
    funext c
    simp [F, G_potts 1 hμ]
  have : (FprodDef (potts q 1) d).Subsingleton := fun x hx y hy => (h x hx).trans (h y hy).symm
  exact this.convex

/-! ## `β = 0` and many neighbours -/

/-- **Proposition 4.1.** If `β = 0`, `q ≥ 2` and `d ≥ q - 1`, then the set is the whole simplex. -/
theorem FprodDef_zero {q d : ℕ} (hq : 2 ≤ q) (hd : q ≤ d + 1) : FprodDef (potts q 0) d = stdSimplex ℝ (Fin q) := by
  refine Set.Subset.antisymm (FprodDef_subset le_rfl) fun x hx => ?_
  let L : Fin q := ⟨0, by omega⟩
  -- a map from the positions onto the colours other than `L`
  obtain ⟨p, hpL, hp⟩ : ∃ p : Fin d → Fin q, (∀ i, p i ≠ L) ∧ ∀ c ≠ L, ∃ i, p i = c := by
    have hne : Nonempty {c : Fin q // c ≠ L} := ⟨⟨⟨1, by omega⟩, fun h => by simp [L, Fin.ext_iff] at h⟩⟩
    have hcard : Fintype.card {c : Fin q // c ≠ L} ≤ Fintype.card (Fin d) := by
      rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_fin, Fintype.card_fin]; omega
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hcard
    have hs := Function.invFun_surjective e.injective
    exact ⟨fun i => (Function.invFun e i).1, fun i => (Function.invFun e i).2, fun c hc =>
      (hs ⟨c, hc⟩).imp fun i hi => congrArg Subtype.val hi⟩
  -- position `i` has the colour `p i` with probability `a (p i)`, and `L` otherwise
  have key : ∀ (a : Fin q → ℝ) (t : ℝ), (∀ c, 0 ≤ a c ∧ a c ≤ 1) → t ≠ 0 → (∀ c ≠ L, (1 - a c) ^ cnt p c = t * x c) →
      ∏ i, a (p i) = t * x L → x ∈ FprodDef (potts q 0) d := by
    intro a t ha ht h1 h2
    refine mem_FprodDef hx (μ := fun i c => (if c = p i then a (p i) else 0) + if c = L then 1 - a (p i) else 0) ?_ ht ?_
    · intro i
      refine ⟨fun c => add_nonneg ?_ ?_, ?_⟩
      · split_ifs; exacts [(ha _).1, le_rfl]
      · split_ifs; exacts [by linarith [(ha (p i)).2], le_rfl]
      · rw [sum_add_distrib, sum_ite_eq' univ (p i), sum_ite_eq' univ L, if_pos (mem_univ _), if_pos (mem_univ _)]; ring
    · intro c
      by_cases hc : c = L
      · subst hc
        rw [← h2]
        refine prod_congr rfl fun i _ => ?_
        rw [if_neg (hpL i).symm, if_pos rfl]; ring
      · rw [← h1 c hc, cnt, ← prod_const, prod_filter]
        refine prod_congr rfl fun i _ => ?_
        rw [if_neg hc]
        by_cases hi : p i = c
        · rw [if_pos hi.symm, if_pos hi, hi]; ring
        · rw [if_neg (Ne.symm hi), if_neg hi]; ring
  have hr : ∀ c ≠ L, cnt p c ≠ 0 := by
    intro c hc
    obtain ⟨i, hi⟩ := hp c hc
    exact (card_pos.2 ⟨i, mem_filter.2 ⟨mem_univ i, hi⟩⟩).ne'
  -- the colour `m ≠ L` with the largest `x m`
  obtain ⟨m, hm, hmax⟩ := exists_max_image (univ.erase L) x
    ⟨⟨1, by omega⟩, mem_erase.2 ⟨fun h => by simp [L, Fin.ext_iff] at h, mem_univ _⟩⟩
  have hmL := ne_of_mem_erase hm
  replace hmax : ∀ c ≠ L, x c ≤ x m := fun c hc => hmax c (mem_erase.2 ⟨hc, mem_univ c⟩)
  rcases (hx.1 m).eq_or_lt with hm0 | hm0
  · -- `x` is the vertex of `L`
    have h0 : ∀ c ≠ L, x c = 0 := fun c hc => le_antisymm ((hmax c hc).trans hm0.symm.le) (hx.1 c)
    have hL : x L = 1 := by rw [← hx.2, sum_eq_single L (fun c _ hc => h0 c hc) (by simp)]
    exact key (fun _ => 1) 1 (fun _ => ⟨zero_le_one, le_rfl⟩) one_ne_zero
      (fun c hc => by rw [h0 c hc, sub_self, zero_pow (hr c hc), mul_zero]) (by rw [hL]; simp)
  · let a : ℝ → Fin q → ℝ := fun t c => 1 - (t * x c) ^ ((cnt p c : ℝ)⁻¹)
    let f : ℝ → ℝ := fun t => ∏ i, a t (p i) - t * x L
    have hf : Continuous f := by
      refine Continuous.sub (continuous_finsetProd _ fun i _ => continuous_const.sub ?_) (continuous_id.mul continuous_const)
      exact (continuous_id.mul continuous_const).rpow_const fun _ => Or.inr (inv_nonneg.2 (Nat.cast_nonneg _))
    have hf0 : f 0 = 1 := by
      simp only [f, a, zero_mul, sub_zero]
      refine prod_eq_one fun i _ => ?_
      rw [Real.zero_rpow (inv_ne_zero (Nat.cast_ne_zero.2 (hr _ (hpL i)))), sub_zero]
    have hT : 0 < (x m)⁻¹ := inv_pos.2 hm0
    have hfT : f (x m)⁻¹ ≤ 0 := by
      obtain ⟨i, hi⟩ := hp m hmL
      have : ∏ i, a (x m)⁻¹ (p i) = 0 := prod_eq_zero (mem_univ i) (by
        simp only [a]; rw [hi, inv_mul_cancel₀ hm0.ne', Real.one_rpow, sub_self])
      simp only [f]
      rw [this, zero_sub, neg_nonpos]
      exact mul_nonneg hT.le (hx.1 L)
    obtain ⟨t, ⟨ht0, htT⟩, ht⟩ := intermediate_value_Icc' hT.le hf.continuousOn ⟨hfT, by rw [hf0]; exact zero_le_one⟩
    have htne : t ≠ 0 := by rintro rfl; rw [hf0] at ht; exact one_ne_zero ht
    have hb : ∀ c ≠ L, 0 ≤ t * x c ∧ t * x c ≤ 1 := fun c hc => ⟨mul_nonneg ht0 (hx.1 c), by
      calc t * x c ≤ (x m)⁻¹ * x m := mul_le_mul htT (hmax c hc) (hx.1 c) hT.le
        _ = 1 := inv_mul_cancel₀ hm0.ne'⟩
    refine key (fun c => if c = L then 0 else a t c) t (fun c => ?_) htne (fun c hc => ?_) ?_
    · split_ifs with hc
      · exact ⟨le_rfl, zero_le_one⟩
      · have h1 := Real.rpow_nonneg (hb c hc).1 (cnt p c : ℝ)⁻¹
        have h2 := Real.rpow_le_one (hb c hc).1 (hb c hc).2 (inv_nonneg.2 (Nat.cast_nonneg (cnt p c)))
        exact ⟨by simp only [a]; linarith, by simp only [a]; linarith⟩
    · rw [if_neg hc]
      simp only [a]
      rw [sub_sub_cancel, Real.rpow_inv_natCast_pow (hb c hc).1 (hr c hc)]
    · have : ∏ i, a t (p i) = t * x L := sub_eq_zero.1 ht
      rw [← this]
      exact prod_congr rfl fun i _ => if_neg (hpL i)

/-! ## Two colours -/

theorem convex_two {d : ℕ} {β : ℝ} (h0 : 0 < β) : Convex ℝ (FprodDef (potts 2 β) d) := by
  have hsub := FprodDef_subset (q := 2) (d := d) h0.le
  -- the first coordinates form an interval
  have hI : Convex ℝ ((fun x : Fin 2 → ℝ => x 0) '' FprodDef (potts 2 β) d) := by
    let K : Set (Fin d → Fin 2 → ℝ) := Set.pi Set.univ fun _ => stdSimplex ℝ (Fin 2)
    have hK : Convex ℝ K := convex_pi fun _ _ => convex_stdSimplex ℝ _
    let g : (Fin d → Fin 2 → ℝ) → Fin 2 → ℝ := fun μ c => ∏ i, (1 - (1 - β) * μ i c)
    have hgc : ∀ c, Continuous fun μ => g μ c := fun c => by
      refine continuous_finsetProd _ fun i _ => continuous_const.sub (continuous_const.mul ?_)
      exact (continuous_apply c).comp (continuous_apply i)
    have hG : ∀ μ ∈ K, ∀ c, G (potts 2 β) (prodMeasure μ) c = g μ c := fun μ hμ c =>
      G_potts β (fun i => hμ i (Set.mem_univ i)) c
    have hZ : ∀ μ ∈ K, ∑ b, g μ b ≠ 0 := by
      intro μ hμ
      have := sum_G_ne_zero (q := 2) two_pos h0.le (Or.inl h0) ⟨μ, fun i => hμ i (Set.mem_univ i), rfl⟩
      rwa [sum_congr rfl fun b _ => hG μ hμ b] at this
    have himg : (fun x : Fin 2 → ℝ => x 0) '' FprodDef (potts 2 β) d = (fun μ => g μ 0 / ∑ b, g μ b) '' K := by
      ext y
      constructor
      · rintro ⟨_, ⟨_, ⟨⟨μ, hμ, rfl⟩, _⟩, rfl⟩, rfl⟩
        have hμK : μ ∈ K := fun i _ => hμ i
        refine ⟨μ, hμK, ?_⟩
        simp only [F, hG μ hμK]
      · rintro ⟨μ, hμ, rfl⟩
        refine ⟨_, ⟨_, ⟨⟨μ, fun i => hμ i (Set.mem_univ i), rfl⟩, ?_⟩, rfl⟩, ?_⟩
        · rw [sum_congr rfl fun b _ => hG μ hμ b]; exact hZ μ hμ
        · simp only [F, hG μ hμ]
    rw [himg]
    apply IsPreconnected.convex
    exact hK.isPreconnected.image _ (((hgc 0).continuousOn).div (continuous_finsetSum _ fun b _ => hgc b).continuousOn hZ)
  intro x hx y hy a b ha hb hab
  obtain ⟨z, hz, hz0⟩ := hI ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ ha hb hab
  have hs := convex_stdSimplex ℝ (Fin 2) (hsub hx) (hsub hy) ha hb hab
  have : a • x + b • y = z := by
    have e0 : (a • x + b • y) 0 = z 0 := hz0.symm
    have h1 := hs.2
    have h2 := (hsub hz).2
    rw [Fin.sum_univ_two] at h1 h2
    funext c
    fin_cases c
    · exact e0
    · change (a • x + b • y) 1 = z 1
      linarith
  rw [this]; exact hz

/-! ## Three colours

For `0 < β < 1` the set consists of the points `x` of the simplex with positive coordinates and
`(1 + β) x_c ≤ x_a / β^i + x_b / β^j` for all orders `a, b, c` of the three colours and all `i + j = d - 1` (`Good`). The points
`F(δ_τ)` satisfy these inequalities by `chord`, and they are linear. The converse (`att`) is by induction on `d`: for a point `x`
there is a distribution `u` for one position such that the point `x_c / (1 - (1 - β) u_c)` satisfies the inequalities for
`d - 1`. -/

theorem two_chords {β : ℝ} (h0 : 0 < β) (h1 : β < 1) {I J i j n : ℕ} (h : n + I + J = i + j + 1) :
    (1 + β) * β ^ n ≤ β ^ I / β ^ i + β ^ J / β ^ j := by
  have e1 := (chord h0 h1 i I).1
  have e2 := (chord h0 h1 j J).1
  have h' : (n : ℝ) + I + J = i + j + 1 := by exact_mod_cast h
  have hn : 0 ≤ (1 - β) * (n : ℝ) := mul_nonneg (by linarith) (Nat.cast_nonneg n)
  have h2 : (1 + β) * β ^ n ≤ 1 + β := mul_le_of_le_one_right (by linarith) (pow_le_one₀ h0.le h1.le)
  rw [div_eq_inv_mul, div_eq_inv_mul]
  have h3 : (1 - β) * (i : ℝ) - (1 - β) * I + ((1 - β) * (j : ℝ) - (1 - β) * J) = (1 - β) * n - (1 - β) := by
    linear_combination (-(1 - β)) * h'
  linarith

/-- The inequalities for `d = e + 1`. -/
def Good (β : ℝ) (e : ℕ) (x : Fin 3 → ℝ) : Prop :=
  ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → ∀ i j : ℕ, i + j = e → (1 + β) * x c ≤ x a / β ^ i + x b / β ^ j

theorem univ_three : ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → (univ : Finset (Fin 3)) = {a, b, c} := by decide

theorem sum_three (f : Fin 3 → ℝ) {a b c : Fin 3} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∑ y, f y = f a + f b + f c := by
  rw [univ_three a b c hab hac hbc, sum_insert (by simp [hab, hac]), sum_pair hbc, add_assoc]

theorem sum_cnt_three {d : ℕ} (τ : Fin d → Fin 3) {a b c : Fin 3} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    cnt τ c + cnt τ a + cnt τ b = d := by
  have := sum_cnt τ
  rw [univ_three a b c hab hac hbc, sum_insert (by simp [hab, hac]), sum_pair hbc] at this
  omega

theorem good_G {β : ℝ} (h0 : 0 < β) (h1 : β < 1) {e : ℕ} {ν : (Fin (e + 1) → Fin 3) → ℝ} (hν : IsProductMeasure ν) :
    Good β e (G (potts 3 β) ν) := by
  intro a b c hab hac hbc i j hij
  simp only [G_eq]
  rw [mul_sum, sum_div, sum_div, ← sum_add_distrib]
  refine sum_le_sum fun τ _ => ?_
  have h := mul_le_mul_of_nonneg_left (two_chords h0 h1 (n := cnt τ c) (I := cnt τ a) (J := cnt τ b) (i := i) (j := j)
    (by rw [sum_cnt_three τ hab hac hbc, hij])) (hν.mem_stdSimplex.1 τ)
  calc (1 + β) * (ν τ * β ^ cnt τ c) = ν τ * ((1 + β) * β ^ cnt τ c) := by ring
    _ ≤ _ := h
    _ = _ := by ring

/-- If `x_c` is the largest coordinate, the inequalities for `c` are enough. -/
theorem good_of_max {β : ℝ} (h0 : 0 < β) (h1 : β < 1) {e : ℕ} {x : Fin 3 → ℝ} (hx : ∀ y, 0 < x y) {a b c : Fin 3}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (ha : x a ≤ x c) (hb : x b ≤ x c)
    (h : ∀ i j : ℕ, i + j = e → (1 + β) * x c ≤ x a / β ^ i + x b / β ^ j) : Good β e x := by
  -- the inequality for a colour `p` other than `c`
  have aux : ∀ p r : ℝ, 0 < p → p ≤ x c → (1 + β) * x c ≤ p + r / β ^ e → ∀ i j : ℕ, i + j = e →
      (1 + β) * p ≤ r / β ^ i + x c / β ^ j := by
    intro p r hp hpc hr i j hij
    have hj : 0 < β ^ j := pow_pos h0 j
    have e1 : r / β ^ i = r / β ^ e * β ^ j := by rw [← hij, pow_add]; field_simp
    have h2 : ((1 + β) * x c - p) * β ^ j ≤ r / β ^ e * β ^ j := mul_le_mul_of_nonneg_right (by linarith) hj.le
    have h3 := two_chords h0 h1 (n := 0) (I := j + 1) (J := 0) (i := 0) (j := j) (by omega)
    simp only [pow_zero, div_one, mul_one] at h3
    have h4 := mul_le_mul_of_nonneg_left h3 (hx c).le
    have h5 : 0 ≤ (x c - p) * (1 + β + β ^ j) := mul_nonneg (by linarith) (by positivity)
    have e2 : x c / β ^ j = x c * (1 / β ^ j) := by ring
    have e3 : β ^ (j + 1) = β ^ j * β := pow_succ _ _
    rw [e1, e2]
    rw [e3] at h4
    nlinarith
  have hA : ∀ i j : ℕ, i + j = e → (1 + β) * x a ≤ x b / β ^ i + x c / β ^ j :=
    aux _ _ (hx a) ha (by simpa using h 0 e (zero_add e))
  have hB : ∀ i j : ℕ, i + j = e → (1 + β) * x b ≤ x a / β ^ i + x c / β ^ j :=
    aux _ _ (hx b) hb (by have := h e 0 (add_zero e); rw [pow_zero, div_one] at this; linarith)
  have hcases : ∀ a b c a' b' c' : Fin 3, a ≠ b → a ≠ c → b ≠ c → a' ≠ b' → a' ≠ c' → b' ≠ c' →
      (a' = a ∧ b' = b ∧ c' = c) ∨ (a' = b ∧ b' = a ∧ c' = c) ∨ (a' = b ∧ b' = c ∧ c' = a) ∨ (a' = c ∧ b' = b ∧ c' = a) ∨
      (a' = a ∧ b' = c ∧ c' = b) ∨ (a' = c ∧ b' = a ∧ c' = b) := by decide
  intro a' b' c' h1' h2' h3' i j hij
  have hji : j + i = e := by omega
  rcases hcases a b c a' b' c' hab hac hbc h1' h2' h3' with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · exact h i j hij
  · exact (h j i hji).trans_eq (add_comm _ _)
  · exact hA i j hij
  · exact (hA j i hji).trans_eq (add_comm _ _)
  · exact hB i j hij
  · exact (hB j i hji).trans_eq (add_comm _ _)

/-- The choice of the distribution `((1 - w)/(1 - β), (w - β)/(1 - β), 0)` for one position. -/
theorem exists_weight {β : ℝ} (h0 : 0 < β) (h1 : β < 1) {e : ℕ} {p r z : ℝ} (hp : 0 < p) (hpz : p ≤ z)
    (hrz : r ≤ z) (hs : p + r ≤ (1 + β) * z) (h : ∀ i j : ℕ, i + j = e + 1 → (1 + β) * z ≤ p / β ^ i + r / β ^ j) :
    ∃ w, β ≤ w ∧ w ≤ 1 ∧ p ≤ w * z ∧ r ≤ (1 + β - w) * z ∧
      ∃ I J : ℕ, I + J = e + 1 ∧ β ^ I * z * w ≤ p ∧ β ^ J * z * (1 + β - w) ≤ r := by
  classical
  have hz : 0 < z := hp.trans_le hpz
  have hlast : β ^ (e + 1 + 1) * z ≤ p := by
    have h2 := h (e + 1) 0 (by omega)
    rw [pow_zero, div_one] at h2
    have h3 : β * z ≤ p / β ^ (e + 1) := by linarith
    rw [le_div_iff₀ (by positivity)] at h3
    calc β ^ (e + 1 + 1) * z = β * z * β ^ (e + 1) := by ring
      _ ≤ p := h3
  have hex : ∃ i, β ^ (i + 1) * z ≤ p := ⟨e + 1, hlast⟩
  obtain ⟨i, hi, hie, hip⟩ : ∃ i, β ^ (i + 1) * z ≤ p ∧ i ≤ e + 1 ∧ p ≤ β ^ i * z := by
    refine ⟨Nat.find hex, Nat.find_spec hex, Nat.find_min' hex hlast, ?_⟩
    rcases hn : Nat.find hex with _ | n
    · simpa using hpz
    · exact (not_le.1 (Nat.find_min hex (m := n) (by omega))).le
  have hbi : 0 < β ^ i := pow_pos h0 i
  have hbz : 0 < β ^ i * z := mul_pos hbi hz
  obtain ⟨w, hw⟩ : ∃ w, w = p / (β ^ i * z) := ⟨_, rfl⟩
  have hwp : β ^ i * z * w = p := by rw [hw]; field_simp
  have hw1 : w ≤ 1 := by rw [hw, div_le_one hbz]; exact hip
  have hwβ : β ≤ w := by rw [hw, le_div_iff₀ hbz]; calc β * (β ^ i * z) = β ^ (i + 1) * z := by ring
                                                      _ ≤ p := hi
  have hw0 : 0 < w := h0.trans_le hwβ
  have hpw : p ≤ w * z := by
    rw [← hwp]
    have := mul_le_mul_of_nonneg_right (pow_le_one₀ (n := i) h0.le h1.le) (mul_pos hz hw0).le
    linarith
  have hrj : β ^ (e + 1 - i) * z * (1 + β - w) ≤ r := by
    have h2 := h i (e + 1 - i) (by omega)
    have h3 : p / β ^ i = w * z := by rw [← hwp]; field_simp
    rw [h3] at h2
    have h4 : (1 + β - w) * z ≤ r / β ^ (e + 1 - i) := by linarith
    rw [le_div_iff₀ (by positivity)] at h4
    linarith
  by_cases hr : r ≤ (1 + β - w) * z
  · exact ⟨w, hwβ, hw1, hpw, hr, i, e + 1 - i, by omega, hwp.le, hrj⟩
  · push Not at hr
    have h5 : r / z * z = r := by field_simp
    have h6 : 1 + β - r / z < w := by
      have : 1 + β - w < r / z := by rw [lt_div_iff₀ hz]; exact hr
      linarith
    have h7 : r / z ≤ 1 := (div_le_one hz).2 hrz
    refine ⟨1 + β - r / z, by linarith, by linarith, ?_, ?_, e + 1, 0, by omega, ?_, ?_⟩
    · rw [sub_mul, h5]; linarith
    · rw [sub_sub_cancel, h5]
    · calc β ^ (e + 1) * z * (1 + β - r / z) ≤ β ^ (e + 1) * z * w := mul_le_mul_of_nonneg_left h6.le (by positivity)
        _ ≤ β ^ i * z * w := by
            have := pow_le_pow_of_le_one h0.le h1.le hie
            exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right this hz.le) hw0.le
        _ = p := hwp
    · rw [sub_sub_cancel, pow_zero, one_mul, mul_comm, h5]

/-- `x` is proportional to the vector `G` of a product measure on `[3]^d`. -/
def Att (β : ℝ) (d : ℕ) (x : Fin 3 → ℝ) : Prop :=
  ∃ μ : Fin d → Fin 3 → ℝ, (∀ i, μ i ∈ stdSimplex ℝ (Fin 3)) ∧ ∃ t, 0 < t ∧ ∀ c, ∏ i, (1 - (1 - β) * μ i c) = t * x c

theorem Att.cons {β : ℝ} {d : ℕ} {g x u : Fin 3 → ℝ} (h : Att β d g) (hu : u ∈ stdSimplex ℝ (Fin 3)) {k : ℝ} (hk : 0 < k)
    (hx : ∀ c, (1 - (1 - β) * u c) * g c = k * x c) : Att β (d + 1) x := by
  obtain ⟨μ, hμ, t, ht, h⟩ := h
  refine ⟨Fin.cons u μ, fun i => ?_, t * k, mul_pos ht hk, fun c => ?_⟩
  · refine Fin.cases ?_ (fun i => ?_) i
    · rw [Fin.cons_zero]; exact hu
    · rw [Fin.cons_succ]; exact hμ i
  · rw [Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ]
    rw [h]
    linear_combination t * hx c

/-- The points that are reached with one position. -/
theorem centre {β : ℝ} (h0 : 0 < β) (h1 : β < 1) {x : Fin 3 → ℝ} (hx : ∀ y, 0 < x y) (h : Good β 0 x) :
    ∃ u ∈ stdSimplex ℝ (Fin 3), ∃ k, 0 < k ∧ ∀ c, (1 - (1 - β) * u c) * 1 = k * x c := by
  have hs : 0 < 1 - β := by linarith
  have hS : 0 < ∑ y, x y := sum_pos (fun y _ => hx y) univ_nonempty
  have hle : ∀ c, (2 + β) / (∑ y, x y) * x c ≤ 1 := by
    intro c
    have hthree : ∀ c : Fin 3, ∃ a b, a ≠ b ∧ a ≠ c ∧ b ≠ c := by decide
    obtain ⟨a, b, hab, hac, hbc⟩ := hthree c
    have := h a b c hab hac hbc 0 0 rfl
    rw [pow_zero, div_one, div_one] at this
    rw [div_mul_eq_mul_div, div_le_one hS, sum_three x hab hac hbc]
    linarith
  refine ⟨fun c => (1 - (2 + β) / (∑ y, x y) * x c) / (1 - β), ⟨fun c => div_nonneg (by linarith [hle c]) hs.le, ?_⟩,
    (2 + β) / ∑ y, x y, by positivity, fun c => ?_⟩
  · rw [← sum_div, sum_sub_distrib, ← mul_sum, div_mul_cancel₀ _ hS.ne', div_eq_one_iff_eq hs.ne']
    simp; ring
  · field_simp; ring

theorem att {β : ℝ} (h0 : 0 < β) (h1 : β < 1) : ∀ (e : ℕ) (x : Fin 3 → ℝ), (∀ y, 0 < x y) → Good β e x → Att β (e + 1) x := by
  intro e
  induction e with
  | zero =>
    intro x hx h
    obtain ⟨u, hu, k, hk, hc⟩ := centre h0 h1 hx h
    exact Att.cons (g := fun _ => 1) ⟨Fin.elim0, fun i => i.elim0, 1, one_pos, fun c => by simp⟩ hu hk hc
  | succ e ih =>
    intro x hx h
    have hs : 0 < 1 - β := by linarith
    obtain ⟨c, hc⟩ := Finite.exists_max x
    have hthree : ∀ c : Fin 3, ∃ a b, a ≠ b ∧ a ≠ c ∧ b ≠ c := by decide
    obtain ⟨a, b, hab, hac, hbc⟩ := hthree c
    by_cases hcen : (1 + β) * x c ≤ x a + x b
    · -- the other positions can give the uniform point
      have hgood : Good β 0 x := good_of_max h0 h1 hx hab hac hbc (hc a) (hc b) fun i j hij => by
        obtain ⟨rfl, rfl⟩ : i = 0 ∧ j = 0 := by omega
        simpa using hcen
      obtain ⟨u, hu, k, hk, hk'⟩ := centre h0 h1 hx hgood
      refine Att.cons (ih (fun _ => 1) (fun _ => one_pos) fun _ _ _ _ _ _ i j _ => ?_) hu hk hk'
      have e1 : 1 ≤ 1 / β ^ i := (one_le_div (pow_pos h0 i)).2 (pow_le_one₀ h0.le h1.le)
      have e2 : 1 ≤ 1 / β ^ j := (one_le_div (pow_pos h0 j)).2 (pow_le_one₀ h0.le h1.le)
      linarith
    · push Not at hcen
      obtain ⟨w, hw0, hw1, hp, hr, I, J, hIJ, hI, hJ⟩ := exists_weight h0 h1 (hx a) (hc a) (hc b) hcen.le
        (h a b c hab hac hbc)
      have hw : 0 < w := h0.trans_le hw0
      have hw' : 0 < 1 + β - w := by linarith
      let u : Fin 3 → ℝ := fun y => if y = a then (1 - w) / (1 - β) else if y = b then (w - β) / (1 - β) else 0
      have ua : u a = (1 - w) / (1 - β) := if_pos rfl
      have ub : u b = (w - β) / (1 - β) := by simp [u, hab.symm]
      have uc : u c = 0 := by simp [u, hac.symm, hbc.symm]
      have hu : u ∈ stdSimplex ℝ (Fin 3) := by
        constructor
        · intro y
          simp only [u]
          split_ifs
          exacts [div_nonneg (by linarith) hs.le, div_nonneg (by linarith) hs.le, le_rfl]
        · rw [sum_three u hab hac hbc, ua, ub, uc]; field_simp; ring
      let g : Fin 3 → ℝ := fun y => x y / (1 - (1 - β) * u y)
      have da : 1 - (1 - β) * u a = w := by rw [ua]; field_simp; ring
      have db : 1 - (1 - β) * u b = 1 + β - w := by rw [ub]; field_simp; ring
      have dc : 1 - (1 - β) * u c = 1 := by rw [uc]; ring
      have ga : g a = x a / w := by simp only [g]; rw [da]
      have gb : g b = x b / (1 + β - w) := by simp only [g]; rw [db]
      have gc : g c = x c := by simp only [g]; rw [dc, div_one]
      have hall : ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → ∀ y, y = a ∨ y = b ∨ y = c := by decide
      have hd : ∀ y, 0 < 1 - (1 - β) * u y := by
        intro y
        rcases hall a b c hab hac hbc y with rfl | rfl | rfl
        · rw [da]; exact hw
        · rw [db]; exact hw'
        · rw [dc]; exact one_pos
      have hg : Good β e g := by
        refine good_of_max h0 h1 (fun y => div_pos (hx y) (hd y)) hab hac hbc ?_ ?_ fun i j hij => ?_
        · rw [ga, gc, div_le_iff₀ hw]; linarith
        · rw [gb, gc, div_le_iff₀ hw']; linarith
        · rw [ga, gb, gc]
          have h2 := mul_le_mul_of_nonneg_left (two_chords h0 h1 (n := 0) (I := I) (J := J) (i := i) (j := j) (by omega)) (hx c).le
          rw [pow_zero, mul_one] at h2
          have h3 : β ^ I * x c / β ^ i ≤ x a / w / β ^ i :=
            div_le_div_of_nonneg_right ((le_div_iff₀ hw).2 hI) (pow_pos h0 i).le
          have h4 : β ^ J * x c / β ^ j ≤ x b / (1 + β - w) / β ^ j :=
            div_le_div_of_nonneg_right ((le_div_iff₀ hw').2 hJ) (pow_pos h0 j).le
          have h5 : x c * (β ^ I / β ^ i + β ^ J / β ^ j) = β ^ I * x c / β ^ i + β ^ J * x c / β ^ j := by ring
          linarith
      refine Att.cons (ih g (fun y => div_pos (hx y) (hd y)) hg) hu one_pos fun y => ?_
      rw [one_mul, mul_div_cancel₀ _ (hd y).ne']

/-- The set for `q = 3`, `0 < β < 1`, described by linear inequalities. -/
theorem FprodDef_three {e : ℕ} {β : ℝ} (h0 : 0 < β) (h1 : β < 1) :
    FprodDef (potts 3 β) (e + 1) = {x | x ∈ stdSimplex ℝ (Fin 3) ∧ (∀ y, 0 < x y) ∧ Good β e x} := by
  ext x
  constructor
  · intro hx
    refine ⟨FprodDef_subset h0.le hx, ?_⟩
    obtain ⟨ν, ⟨hν, _⟩, rfl⟩ := hx
    have hZ : 0 < ∑ b, G (potts 3 β) ν b := sum_pos (fun b _ => G_pos h0 hν b) univ_nonempty
    refine ⟨fun y => div_pos (G_pos h0 hν y) hZ, fun a b c hab hac hbc i j hij => ?_⟩
    have := div_le_div_of_nonneg_right (good_G h0 h1 hν a b c hab hac hbc i j hij) hZ.le
    simp only [F]
    calc _ = (1 + β) * G (potts 3 β) ν c / ∑ b, G (potts 3 β) ν b := by ring
      _ ≤ _ := this
      _ = _ := by ring
  · rintro ⟨hx, hpos, hg⟩
    obtain ⟨μ, hμ, t, ht, h⟩ := att h0 h1 e x hpos hg
    exact mem_FprodDef hx hμ ht.ne' h

/-- **Proposition 2.2**, in the form of convexity: `q = 3` and `0 < β < 1`. -/
theorem convex_three {d : ℕ} (hd : 1 ≤ d) {β : ℝ} (h0 : 0 < β) (h1 : β < 1) : Convex ℝ (FprodDef (potts 3 β) d) := by
  obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_le' hd
  rw [FprodDef_three h0 h1]
  rintro x ⟨hx, hx0, hxg⟩ y ⟨hy, hy0, hyg⟩ s t hs ht hst
  refine ⟨convex_stdSimplex ℝ _ hx hy hs ht hst, fun c => ?_, fun a b c hab hac hbc i j hij => ?_⟩
  · exact convex_Ioi (0 : ℝ) (hx0 c) (hy0 c) hs ht hst
  · have e1 := mul_le_mul_of_nonneg_left (hxg a b c hab hac hbc i j hij) hs
    have e2 := mul_le_mul_of_nonneg_left (hyg a b c hab hac hbc i j hij) ht
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    calc (1 + β) * (s * x c + t * y c) = s * ((1 + β) * x c) + t * ((1 + β) * y c) := by ring
      _ ≤ _ := add_le_add e1 e2
      _ = _ := by ring

/-! ## The classification -/

/-- **Theorem 1.** For `q, d ≥ 2` and `0 ≤ β ≤ 1` the set `𝓕^prod` is convex if and only if `β = 1`, or `q ≤ 3`, or `β = 0` and
`d ≥ q - 1`. -/
theorem convex_iff {q d : ℕ} (hq : 2 ≤ q) (hd : 2 ≤ d) {β : ℝ} (h0 : 0 ≤ β) (h1 : β ≤ 1) :
    Convex ℝ (FprodDef (potts q β) d) ↔ β = 1 ∨ q ≤ 3 ∨ (β = 0 ∧ q - 1 ≤ d) := by
  rcases h1.eq_or_lt with rfl | h1
  · exact ⟨fun _ => Or.inl rfl, fun _ => convex_one⟩
  rcases h0.eq_or_lt with rfl | h0
  · by_cases h : q ≤ d + 1
    · refine ⟨fun _ => Or.inr (Or.inr ⟨rfl, by omega⟩), fun _ => ?_⟩
      rw [FprodDef_zero hq h]
      exact convex_stdSimplex ℝ _
    · constructor
      · intro hc
        rw [FprodDef_eq (by omega) le_rfl (Or.inr (by omega))] at hc
        exact (not_convex_zero (by omega) hd (by omega) hc).elim
      · rintro (h' | h' | h')
        · exact (zero_ne_one h').elim
        · omega
        · omega
  · by_cases h : q ≤ 3
    · refine ⟨fun _ => Or.inr (Or.inl h), fun _ => ?_⟩
      obtain rfl | rfl : q = 2 ∨ q = 3 := by omega
      · exact convex_two h0
      · exact convex_three (by omega) h0 h1
    · constructor
      · intro hc
        rw [FprodDef_eq (by omega) h0.le (Or.inl h0)] at hc
        exact (not_convex_of_pos (by omega) hd h0 h1 hc).elim
      · rintro (h' | h' | h')
        · exact (h1.ne h').elim
        · exact (h h').elim
        · exact (h0.ne' h'.1).elim

end PottsBP

#print axioms PottsBP.not_convex
#print axioms PottsBP.not_question4
#print axioms PottsBP.FprodDef_zero
#print axioms PottsBP.FprodDef_three
#print axioms PottsBP.convex_iff
