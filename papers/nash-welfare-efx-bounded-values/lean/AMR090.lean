import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith.Frontend
import Mathlib.Tactic.Ring

open Finset
noncomputable section
namespace AMR090

variable {I G : Type} [Fintype I] [Fintype G] [DecidableEq I] [DecidableEq G]

/-- Each indivisible good has exactly one owner. -/
abbrev Allocation (I G : Type) := G → I

def bundle (A : Allocation I G) (i : I) := univ.filter fun g => A g = i

def value (v : I → G → ℝ) (i : I) (S : Finset G) := ∑ g ∈ S, v i g

def u (v : I → G → ℝ) (A : Allocation I G) (i : I) := value v i (bundle A i)

def nash (v : I → G → ℝ) (A : Allocation I G) := ∏ i, u v A i

def MNW (v : I → G → ℝ) (A : Allocation I G) := ∀ B, nash v B ≤ nash v A

def EFX (v : I → G → ℝ) (A : Allocation I G) (α : ℝ) :=
  0 < α ∧ α ≤ 1 ∧ ∀ i j, i ≠ j → ∀ g ∈ bundle A j,
    α * value v i ((bundle A j).erase g) ≤ u v A i

variable {v : I → G → ℝ} {A : Allocation I G}

omit [DecidableEq G] in
theorem positive (hm : Fintype.card I ≤ Fintype.card G)
    (hv : ∀ i g, 0 < v i g) (ha : MNW v A) (i : I) : 0 < u v A i := by
  letI : Nonempty I := ⟨i⟩
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le hm
  let B : Allocation I G := Function.invFun e
  have hp : 0 < nash v B := by
    apply prod_pos
    intro k _
    apply sum_pos (fun g _ => hv k g)
    exact ⟨e k, mem_filter.mpr ⟨mem_univ _, Function.leftInverse_invFun e.injective k⟩⟩
  have h := hp.trans_le (ha B)
  refine lt_of_le_of_ne (sum_nonneg fun g _ => (hv i g).le) ?_
  intro he
  exact h.ne' (prod_eq_zero (mem_univ i) he.symm)

/-- §2. Cancel all unaffected agents after changing just one owner. -/
theorem transfer (hp : ∀ k, 0 < u v A k) (ha : MNW v A)
    {i j : I} (hij : i ≠ j) {g : G} (hg : g ∈ bundle A j) :
    (u v A i + v i g) * (u v A j - v j g) ≤ u v A i * u v A j := by
  let B := Function.update A g i
  have hgj := (mem_filter.mp hg).2
  have hi : bundle B i = insert g (bundle A i) := by
    ext a
    by_cases h : a = g <;> simp [B, bundle, h]
  have hj : bundle B j = (bundle A j).erase g := by
    ext a
    by_cases h : a = g <;> simp [B, bundle, h, hij]
  have hui : u v B i = u v A i + v i g := by
    have hn : g ∉ bundle A i := by simp [bundle, hgj, hij.symm]
    simp [u, value, hi, sum_insert hn, add_comm]
  have huj : u v B j = u v A j - v j g := by
    unfold u value
    rw [hj, eq_sub_iff_add_eq, sum_erase_add _ _ hg]
  let S := ((univ : Finset I).erase i).erase j
  have splitProd (C : Allocation I G) :
      nash v C = u v C i * u v C j * ∏ k ∈ S, u v C k := by
    unfold nash
    rw [← mul_prod_erase _ _ (mem_univ i),
        ← mul_prod_erase _ _ (mem_erase.mpr ⟨hij.symm, mem_univ j⟩), ← mul_assoc]
  have same : ∏ k ∈ S, u v B k = ∏ k ∈ S, u v A k := by
    apply prod_congr rfl
    intro k hk
    obtain ⟨hkj, hk'⟩ := mem_erase.mp hk
    have hki := (mem_erase.mp hk').1
    have he : bundle B k = bundle A k := by
      ext a
      by_cases h : a = g <;> simp [B, bundle, h, hgj, hki.symm, hkj.symm]
    rw [u, u, he]
  have h := ha B
  rw [splitProd, splitProd, same, hui, huj] at h
  exact le_of_mul_le_mul_right h (prod_pos fun k _ => hp k)

/-- §2 (1). -/
theorem fraction_sum (hv : ∀ i g, 0 < v i g) (hp : ∀ k, 0 < u v A k)
    (ha : MNW v A) {i j : I} (hij : i ≠ j) :
    ∑ g ∈ bundle A j, v i g / (u v A i + v i g) ≤ 1 := by
  calc
    _ ≤ ∑ g ∈ bundle A j, v j g / u v A j := by
      apply sum_le_sum
      intro g hg
      rw [div_le_div_iff₀ (add_pos (hp i) (hv i g)) (hp j)]
      linarith [transfer hp ha hij hg]
    _ = 1 := by simp only [div_eq_mul_inv, ← sum_mul]; rw [← div_eq_mul_inv]; exact div_self (hp j).ne'

/-- §2 (2) and §3. Apply the ratio estimate to each remaining good. -/
lemma denominator {s d x r : ℝ} (hs : 0 < s) (hd : 0 < d) (hx : 0 < x)
    (hr : 1 ≤ r) (hk : d ≤ r^2 * s)
    (h : s / (x+s) + d / (x+d) ≤ 1) : x+d ≤ r*(x+s) := by
  have hsd : s*d ≤ x^2 := by
    have hp := add_pos hx hs
    have hq := add_pos hx hd
    rw [div_add_div _ _ hp.ne' hq.ne', div_le_iff₀ (mul_pos hp hq)] at h
    linarith
  rcases le_total x (r*s) with hxs | hxs
  · have hdx : d ≤ r*x := by
      by_contra! hbad
      have hp := mul_lt_mul_of_pos_left hbad hs
      nlinarith [mul_le_mul_of_nonneg_right hxs hx.le]
    linarith
  · nlinarith [mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hxs)]

/-- Theorem 2, guarantee only. The pairwise bound is equivalent to max ≤ K min. -/
theorem theorem2 {K : ℝ} (_hn : 2 ≤ Fintype.card I)
    (hm : Fintype.card I ≤ Fintype.card G)
    (hv : ∀ i g, 0 < v i g) (hk : 1 ≤ K)
    (hb : ∀ i d g, v i d ≤ K * v i g)
    (ha : MNW v A) : ∀ r : ℝ, 0 ≤ r → r^2 = K → EFX v A (1 / r) := by
  intro r hr0 hrsq
  have hr : 1 ≤ r := by
    by_contra! h
    nlinarith [mul_pos (sub_pos.mpr h) (show 0 < 1+r by linarith)]
  have hp := positive hm hv ha
  have hrp : 0 < r := zero_lt_one.trans_le hr
  refine ⟨div_pos zero_lt_one hrp, (div_le_iff₀ hrp).mpr (by rw [one_mul]; exact hr), ?_⟩
  intro i j hij g hg
  let x := u v A i
  let s := v i g
  let T := (bundle A j).erase g
  let f := fun a => v i a / (x + v i a)
  have hx : 0 < x := hp i
  have hs : 0 < s := hv i g
  have hxs := add_pos hx hs
  have hf : s / (x+s) + ∑ a ∈ T, f a ≤ 1 := by
    change f g + ∑ a ∈ (bundle A j).erase g, f a ≤ 1
    rw [add_sum_erase _ _ hg]
    exact fraction_sum hv hp ha hij
  have hsum : (∑ a ∈ T, v i a) / (r*(x+s)) ≤ x / (x+s) := by
    rw [div_eq_mul_inv, sum_mul]
    simp only [← div_eq_mul_inv]
    calc
      _ ≤ ∑ a ∈ T, f a := by
        apply sum_le_sum
        intro a ha'
        have hpair : s / (x+s) + f a ≤ 1 := by
          apply le_trans _ hf
          exact add_le_add_left (single_le_sum (f := f)
            (fun b _ => (div_pos (hv i b) (add_pos hx (hv i b))).le) ha') _
        have hb' : v i a ≤ r^2 * s := by
          rw [hrsq]
          exact hb i a g
        exact div_le_div_of_nonneg_left (hv i a).le (add_pos hx (hv i a))
          (denominator hs (hv i a) hx hr hb' hpair)
      _ ≤ x / (x+s) := by
        apply le_of_add_le_add_left (a := s / (x+s))
        rw [← add_div, add_comm s x, div_self hxs.ne']
        exact hf
  rw [div_le_div_iff₀ (mul_pos hrp hxs) hxs] at hsum
  rw [one_div, inv_mul_le_iff₀ hrp]
  apply le_of_mul_le_mul_right _ hxs
  exact hsum.trans_eq (by change x * (r * (x+s)) = r * x * (x+s); ring)

#print axioms positive
#print axioms transfer
#print axioms fraction_sum
#print axioms theorem2
end AMR090
