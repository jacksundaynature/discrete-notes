import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic

/-!
# The image of the product measures for the antiferromagnetic Potts model with at least four colours is not convex

"The paper" is K. Liu, N. Mani, F. Pernice, *Counterexamples to a Weitz-Style Reduction for Multispin Systems*,
arXiv:2411.06541v2. Its Question 4 asks whether the set `F^prod_{A,d}` is convex for `q ≥ 3`, `A = 1 1ᵀ - (1 - β) I` and
`max {0, 1 - q/(d+1)} ≤ β ≤ 1`, where `d ≥ 2` by Definition 2.

- `not_convex` (both cases together):
- `not_convex_of_pos`: for `q ≥ 4`, `d ≥ 2` and `0 < β < 1` the set is not convex.
- `not_convex_zero`: for `q ≥ 4`, `2 ≤ d ≤ q - 2` and `β = 0` the set is not convex.
- `not_question4`: so the answer to the question, read as a statement about all these parameters, is negative.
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

end PottsBP

#print axioms PottsBP.not_convex
#print axioms PottsBP.not_question4
