import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Infinitely many affine classes of MSTD sets of every size `k ≥ 11`

A finite set `A` of integers is MSTD if `|A - A| < |A + A|`.  For every `k ≥ 11` the MSTD sets
of size `k` fall into infinitely many classes under maps `x ↦ u x + v` (`u ≠ 0`, rational).
The converse (`k ≤ 10`) is a computer-assisted statement and is not formalised here.
-/

open Finset
open scoped Pointwise

namespace MSTDSize

/-- More sums than differences. -/
def MSTD {G : Type*} [AddCommGroup G] [DecidableEq G] (A : Finset G) : Prop :=
  (A - A).card < (A + A).card

/-! ## A symmetric set plus one point -/

section sym
variable {G : Type*} [AddCommGroup G] [DecidableEq G]

/-- `P` is symmetric about `s/2`; `e` is the extra point. -/
theorem mstd_insert {P : Finset G} {s e : G} (hP : P.Nonempty) (hs : ∀ p ∈ P, s - p ∈ P)
    (h1 : ∀ p ∈ P, p + (s - e) ∈ (P + P) ∪ (P + {e}))
    (h2 : e + e ∉ (P + P) ∪ (P + {e})) : MSTD (insert e P) := by
  set T := (P + P) ∪ (P + {e}) with hT
  have hPP : ∀ {a b}, a ∈ P → b ∈ P → a + b ∈ T := fun ha hb =>
    mem_union_left _ (add_mem_add ha hb)
  have hPe : ∀ {a}, a ∈ P → a + e ∈ T := fun ha =>
    mem_union_right _ (add_mem_add ha (mem_singleton_self e))
  have hD : insert e P - insert e P ⊆ T.image (fun x => x - s) := by
    intro d hd
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_sub.1 hd
    rw [mem_image]
    refine ⟨a - b + s, ?_, by abel⟩
    rcases mem_insert.1 ha with ha' | ha' <;> rcases mem_insert.1 hb with hb' | hb'
    · obtain ⟨p, hp⟩ := hP
      have := hPP hp (hs p hp)
      rw [ha', hb']
      simpa using this
    · have := hPe (hs b hb')
      rwa [show a - b + s = s - b + e by rw [ha']; abel]
    · have := h1 a ha'
      rwa [show a - b + s = a + (s - e) by rw [hb']; abel]
    · have := hPP ha' (hs b hb')
      rwa [show a - b + s = a + (s - b) by abel]
  have hS : insert (e + e) T ⊆ insert e P + insert e P := by
    intro x hx
    rcases mem_insert.1 hx with rfl | hx
    · exact add_mem_add (mem_insert_self _ _) (mem_insert_self _ _)
    · rcases mem_union.1 hx with hx | hx
      · exact add_subset_add (subset_insert _ _) (subset_insert _ _) hx
      · exact add_subset_add (subset_insert _ _) (by simp) hx
  have c1 := (card_le_card hD).trans card_image_le
  have c2 := card_le_card hS
  rw [card_insert_of_notMem h2] at c2
  unfold MSTD
  omega

end sym

/-! ## Affine classes -/

/-- Affine equivalence over `ℚ` of finite sets of integers. -/
def AffEq (A B : Finset ℤ) : Prop :=
  ∃ u v : ℚ, u ≠ 0 ∧ B.image (fun x : ℤ => (x : ℚ)) = A.image (fun x : ℤ => u * x + v)

theorem affEq_iff {A B : Finset ℤ} : AffEq A B ↔ ∃ u v : ℚ, u ≠ 0 ∧
    (∀ b ∈ B, ∃ a ∈ A, (b : ℚ) = u * a + v) ∧ (∀ a ∈ A, ∃ b ∈ B, (b : ℚ) = u * a + v) := by
  unfold AffEq
  refine exists_congr fun u => exists_congr fun v => and_congr_right fun _ => ?_
  constructor
  · intro h
    constructor
    · intro b hb
      have : (b : ℚ) ∈ A.image (fun x : ℤ => u * x + v) := h ▸ mem_image_of_mem _ hb
      obtain ⟨a, ha, e⟩ := mem_image.1 this
      exact ⟨a, ha, e.symm⟩
    · intro a ha
      have : u * a + v ∈ B.image (fun x : ℤ => (x : ℚ)) := h ▸ mem_image_of_mem _ ha
      obtain ⟨b, hb, e⟩ := mem_image.1 this
      exact ⟨b, hb, e⟩
  · rintro ⟨h1, h2⟩
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨b, hb, rfl⟩
      obtain ⟨a, ha, e⟩ := h1 b hb
      exact ⟨a, ha, e.symm⟩
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨b, hb, e⟩ := h2 a ha
      exact ⟨b, hb, e⟩

theorem AffEq.refl (A : Finset ℤ) : AffEq A A := ⟨1, 0, one_ne_zero, by simp⟩

theorem AffEq.symm {A B : Finset ℤ} (h : AffEq A B) : AffEq B A := by
  obtain ⟨u, v, hu, h1, h2⟩ := affEq_iff.1 h
  refine affEq_iff.2 ⟨u⁻¹, -(u⁻¹ * v), inv_ne_zero hu, fun a ha => ?_, fun b hb => ?_⟩
  · obtain ⟨b, hb, e⟩ := h2 a ha
    exact ⟨b, hb, by rw [e]; field_simp; ring⟩
  · obtain ⟨a, ha, e⟩ := h1 b hb
    exact ⟨a, ha, by rw [e]; field_simp; ring⟩

theorem AffEq.trans {A B C : Finset ℤ} (h : AffEq A B) (h' : AffEq B C) : AffEq A C := by
  obtain ⟨u, v, hu, h1, h2⟩ := affEq_iff.1 h
  obtain ⟨u', v', hu', h1', h2'⟩ := affEq_iff.1 h'
  refine affEq_iff.2 ⟨u' * u, u' * v + v', mul_ne_zero hu' hu, fun c hc => ?_, fun a ha => ?_⟩
  · obtain ⟨b, hb, e⟩ := h1' c hc
    obtain ⟨a, ha, e'⟩ := h1 b hb
    exact ⟨a, ha, by rw [e, e']; ring⟩
  · obtain ⟨b, hb, e⟩ := h2 a ha
    obtain ⟨c, hc, e'⟩ := h2' b hb
    exact ⟨c, hc, by rw [e', e]; ring⟩

instance affSetoid : Setoid (Finset ℤ) := ⟨AffEq, AffEq.refl, AffEq.symm, AffEq.trans⟩

/-- The affine classes of MSTD sets of `k` integers; `H(k)` is the size of this set. -/
def classes (k : ℕ) : Set (Quotient affSetoid) :=
  {c | ∃ A : Finset ℤ, A.card = k ∧ MSTD A ∧ ⟦A⟧ = c}

/-- Ratios of differences: a finite affine invariant. -/
def ratios (A : Finset ℤ) : Finset ℚ :=
  ((A ×ˢ A) ×ˢ (A ×ˢ A)).image
    (fun t => ((t.1.1 : ℚ) - t.1.2) / ((t.2.1 : ℚ) - t.2.2))

theorem mem_ratios {A : Finset ℤ} {a b c d : ℤ} (ha : a ∈ A) (hb : b ∈ A) (hc : c ∈ A)
    (hd : d ∈ A) : ((a : ℚ) - b) / ((c : ℚ) - d) ∈ ratios A :=
  mem_image.2 ⟨((a, b), (c, d)), by simp [ha, hb, hc, hd], rfl⟩

theorem ratios_subset {A B : Finset ℤ} (h : AffEq A B) : ratios A ⊆ ratios B := by
  obtain ⟨u, v, hu, -, h2⟩ := affEq_iff.1 h
  intro x hx
  obtain ⟨⟨⟨a, b⟩, c, d⟩, ht, rfl⟩ := mem_image.1 hx
  simp only [mem_product] at ht
  obtain ⟨⟨ha, hb⟩, hc, hd⟩ := ht
  obtain ⟨a', ha', ea⟩ := h2 a ha
  obtain ⟨b', hb', eb⟩ := h2 b hb
  obtain ⟨c', hc', ec⟩ := h2 c hc
  obtain ⟨d', hd', ed⟩ := h2 d hd
  have := mem_ratios ha' hb' hc' hd'
  rw [ea, eb, ec, ed] at this
  convert this using 1
  rw [show u * a + v - (u * b + v) = u * ((a : ℚ) - b) by ring,
    show u * c + v - (u * d + v) = u * ((c : ℚ) - d) by ring, mul_div_mul_left _ _ hu]

/-! ## Projection of a planar example -/

/-- `(x, y) ↦ x + M y`. -/
def proj (M : ℤ) : ℤ × ℤ →+ ℤ where
  toFun p := p.1 + M * p.2
  map_zero' := by simp
  map_add' p q := by simp; ring

@[simp] theorem proj_apply (M x y : ℤ) : proj M (x, y) = x + M * y := rfl

theorem image_proj_sub (M : ℤ) (B : Finset (ℤ × ℤ)) :
    B.image (proj M) - B.image (proj M) = (B - B).image (proj M) := by
  ext z
  simp only [mem_sub, mem_image]
  constructor
  · rintro ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, rfl⟩
    exact ⟨a - b, ⟨a, ha, b, hb, rfl⟩, map_sub _ _ _⟩
  · rintro ⟨_, ⟨a, ha, b, hb, rfl⟩, rfl⟩
    exact ⟨_, ⟨a, ha, rfl⟩, _, ⟨b, hb, rfl⟩, (map_sub _ _ _).symm⟩

theorem exists_injOn (S : Finset (ℤ × ℤ)) :
    ∃ M0 : ℕ, ∀ M : ℕ, M0 ≤ M → Set.InjOn (proj M) (S : Set (ℤ × ℤ)) := by
  refine ⟨2 * (S.sup fun p => p.1.natAbs) + 1, fun M hM p hp q hq h => ?_⟩
  have b1 : p.1.natAbs ≤ S.sup fun p => p.1.natAbs := le_sup (f := fun p => p.1.natAbs) hp
  have b2 : q.1.natAbs ≤ S.sup fun p => p.1.natAbs := le_sup (f := fun p => p.1.natAbs) hq
  obtain ⟨x, y⟩ := p
  obtain ⟨x', y'⟩ := q
  simp only [proj_apply] at h b1 b2
  have hy : y = y' := by
    by_contra hne
    have h3 : (M : ℤ) * (y - y') = x' - x := by linarith
    have h4 : (M : ℤ) ≤ |(M : ℤ) * (y - y')| := by
      rw [abs_mul, Nat.abs_cast]
      exact le_mul_of_one_le_right (by positivity) (Int.one_le_abs (sub_ne_zero.2 hne))
    rw [h3] at h4
    have h5 := abs_le.1 (le_refl |x' - x|)
    rcases abs_cases (x' - x) with ⟨h6, _⟩ | ⟨h6, _⟩ <;> omega
  subst hy
  simpa using h

/-- A planar MSTD set with points `(x, y)`, `(x + 1, y)`, `(x', y + 1)` gives infinitely many
classes of the same size. -/
theorem infinite_of_planar {B : Finset (ℤ × ℤ)} (hB : MSTD B) {x y x' : ℤ} (h0 : (x, y) ∈ B)
    (h1 : (x + 1, y) ∈ B) (h2 : (x', y + 1) ∈ B) : (classes B.card).Infinite := by
  obtain ⟨M0, hM0⟩ := exists_injOn (B ∪ (B + B) ∪ (B - B))
  let F : ℕ → Finset ℤ := fun M => B.image (proj M)
  have hF : ∀ M, M0 ≤ M → (⟦F M⟧ : Quotient affSetoid) ∈ classes B.card := by
    intro M hM
    have hi := hM0 M hM
    refine ⟨F M, card_image_of_injOn (hi.mono ?_), ?_, rfl⟩
    · intro z hz; simp only [coe_union]; exact Or.inl (Or.inl hz)
    · unfold MSTD
      have e1 : F M + F M = (B + B).image (proj M) := (image_add (proj (M : ℤ))).symm
      have e2 : F M - F M = (B - B).image (proj M) := image_proj_sub M B
      rw [e1, e2, card_image_of_injOn (hi.mono ?_), card_image_of_injOn (hi.mono ?_)]
      · exact hB
      · intro z hz; simp only [coe_union]; exact Or.inl (Or.inr hz)
      · intro z hz; simp only [coe_union]; exact Or.inr hz
  have hr : ∀ M : ℕ, (M : ℚ) + (x' - x) ∈ ratios (F M) := by
    intro M
    have := mem_ratios (mem_image_of_mem (proj M) h2) (mem_image_of_mem (proj M) h0)
      (mem_image_of_mem (proj M) h1) (mem_image_of_mem (proj M) h0)
    simp only [proj_apply] at this
    convert this using 1
    push_cast
    ring
  intro hfin
  -- finitely many classes would bound the ratios
  have hR : (⋃ c ∈ classes B.card, ((ratios (Quotient.out c) : Finset ℚ) : Set ℚ)).Finite :=
    hfin.biUnion fun c _ => (ratios _).finite_toSet
  have hsub : (fun M : ℕ => (M : ℚ) + (x' - x)) '' Set.Ici M0 ⊆
      ⋃ c ∈ classes B.card, ((ratios (Quotient.out c) : Finset ℚ) : Set ℚ) := by
    rintro _ ⟨M, hM, rfl⟩
    refine Set.mem_biUnion (hF M hM) ?_
    have : AffEq (F M) (Quotient.out (⟦F M⟧ : Quotient affSetoid)) :=
      AffEq.symm (Quotient.mk_out (F M))
    exact ratios_subset this (hr M)
  exact ((Set.Ici_infinite M0).image (fun a _ b _ h => by simpa using h)) (hR.subset hsub)

/-! ## The families -/

/-- Three rows. -/
def rows (R0 R1 R2 : Finset ℤ) : Finset (ℤ × ℤ) :=
  R0 ×ˢ {0} ∪ (R1 ×ˢ {1} ∪ R2 ×ˢ {2})

theorem mem_rows {R0 R1 R2 : Finset ℤ} {x y : ℤ} : (x, y) ∈ rows R0 R1 R2 ↔
    (x ∈ R0 ∧ y = 0) ∨ (x ∈ R1 ∧ y = 1) ∨ (x ∈ R2 ∧ y = 2) := by
  simp only [rows, mem_union, mem_product, mem_singleton]

theorem card_rows (R0 R1 R2 : Finset ℤ) :
    (rows R0 R1 R2).card = R0.card + (R1.card + R2.card) := by
  unfold rows
  rw [card_union_of_disjoint, card_union_of_disjoint]
  · simp
  · rw [disjoint_left]; rintro ⟨x, y⟩ h h'; simp at h h'; omega
  · rw [disjoint_left]; rintro ⟨x, y⟩ h h'; simp at h h'; omega

theorem insert_rows (R0 R1 R2 : Finset ℤ) :
    insert ((0 : ℤ), (1 : ℤ)) (rows R0 R1 R2) = rows R0 (insert 0 R1) R2 := by
  ext ⟨x, y⟩
  simp only [mem_insert, mem_rows, Prod.mk.injEq]
  tauto

/-- Row form of `mstd_insert` with `s = (g, 2)` and `e = (0, 1)`. -/
theorem mstd_rows {g : ℤ} {R0 R1 R2 : Finset ℤ} (hne : R0.Nonempty)
    (h02 : ∀ x ∈ R0, g - x ∈ R2) (h20 : ∀ x ∈ R2, g - x ∈ R0) (h11 : ∀ x ∈ R1, g - x ∈ R1)
    (a0 : ∀ x ∈ R0, x + g ∈ R0 ∨ ∃ a ∈ R0, ∃ b ∈ R1, a + b = x + g)
    (a1 : ∀ x ∈ R1, x + g ∈ R1 ∨ (∃ a ∈ R1, ∃ b ∈ R1, a + b = x + g) ∨
      ∃ a ∈ R0, ∃ b ∈ R2, a + b = x + g)
    (a2 : ∀ x ∈ R2, x + g ∈ R2 ∨ ∃ a ∈ R1, ∃ b ∈ R2, a + b = x + g)
    (z1 : (0 : ℤ) ∉ R1) (z11 : ∀ a ∈ R1, ∀ b ∈ R1, a + b ≠ 0)
    (z02 : ∀ a ∈ R0, ∀ b ∈ R2, a + b ≠ 0) :
    MSTD (rows R0 (insert 0 R1) R2) := by
  rw [← insert_rows]
  have key : ∀ {a b : ℤ} {i j : ℤ} {z : ℤ × ℤ}, (a, i) ∈ rows R0 R1 R2 → (b, j) ∈ rows R0 R1 R2 →
      a + b = z.1 → i + j = z.2 →
      z ∈ (rows R0 R1 R2 + rows R0 R1 R2) ∪ (rows R0 R1 R2 + {((0 : ℤ), (1 : ℤ))}) := by
    intro a b i j z ha hb h1 h2
    refine mem_union_left _ (mem_add.2 ⟨_, ha, _, hb, Prod.ext h1 h2⟩)
  have key' : ∀ {a i : ℤ} {z : ℤ × ℤ}, (a, i) ∈ rows R0 R1 R2 → a = z.1 → i + 1 = z.2 →
      z ∈ (rows R0 R1 R2 + rows R0 R1 R2) ∪ (rows R0 R1 R2 + {((0 : ℤ), (1 : ℤ))}) := by
    intro a i z ha h1 h2
    refine mem_union_right _ (mem_add.2 ⟨_, ha, _, mem_singleton_self _, Prod.ext ?_ h2⟩)
    simpa using h1
  refine mstd_insert (s := (g, 2)) ?_ ?_ ?_ ?_
  · obtain ⟨x, hx⟩ := hne
    exact ⟨(x, 0), mem_rows.2 (Or.inl ⟨hx, rfl⟩)⟩
  · rintro ⟨x, y⟩ h
    rw [mem_rows] at h
    simp only [Prod.mk_sub_mk]
    rw [mem_rows]
    rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩
    · exact Or.inr (Or.inr ⟨h02 x h, by norm_num⟩)
    · exact Or.inr (Or.inl ⟨h11 x h, by norm_num⟩)
    · exact Or.inl ⟨h20 x h, by norm_num⟩
  · rintro ⟨x, y⟩ h
    rw [mem_rows] at h
    rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩
    · rcases a0 x h with h' | ⟨a, ha, b, hb, e⟩
      · exact key' (mem_rows.2 (Or.inl ⟨h', rfl⟩)) (by simp) (by simp)
      · exact key (mem_rows.2 (Or.inl ⟨ha, rfl⟩)) (mem_rows.2 (Or.inr (Or.inl ⟨hb, rfl⟩)))
          (by simpa using e) (by simp)
    · rcases a1 x h with h' | ⟨a, ha, b, hb, e⟩ | ⟨a, ha, b, hb, e⟩
      · exact key' (mem_rows.2 (Or.inr (Or.inl ⟨h', rfl⟩))) (by simp) (by simp)
      · exact key (mem_rows.2 (Or.inr (Or.inl ⟨ha, rfl⟩)))
          (mem_rows.2 (Or.inr (Or.inl ⟨hb, rfl⟩))) (by simpa using e) (by simp)
      · exact key (mem_rows.2 (Or.inl ⟨ha, rfl⟩)) (mem_rows.2 (Or.inr (Or.inr ⟨hb, rfl⟩)))
          (by simpa using e) (by simp)
    · rcases a2 x h with h' | ⟨a, ha, b, hb, e⟩
      · exact key' (mem_rows.2 (Or.inr (Or.inr ⟨h', rfl⟩))) (by simp) (by simp)
      · exact key (mem_rows.2 (Or.inr (Or.inl ⟨ha, rfl⟩)))
          (mem_rows.2 (Or.inr (Or.inr ⟨hb, rfl⟩))) (by simpa using e) (by simp)
  · intro h
    rcases mem_union.1 h with h | h
    · obtain ⟨⟨a, i⟩, ha, ⟨b, j⟩, hb, e⟩ := mem_add.1 h
      rw [mem_rows] at ha hb
      simp only [Prod.mk_add_mk, Prod.mk.injEq] at e
      obtain ⟨e1, e2⟩ := e
      rcases ha with ⟨ha, rfl⟩ | ⟨ha, rfl⟩ | ⟨ha, rfl⟩ <;>
        rcases hb with ⟨hb, rfl⟩ | ⟨hb, rfl⟩ | ⟨hb, rfl⟩ <;> try omega
      · exact z02 a ha b hb (by omega)
      · exact z11 a ha b hb (by omega)
      · exact z02 b hb a ha (by omega)
    · obtain ⟨⟨a, i⟩, ha, ⟨b, j⟩, hb, e⟩ := mem_add.1 h
      rw [mem_rows] at ha
      simp only [mem_singleton, Prod.mk.injEq] at hb
      simp only [Prod.mk_add_mk, Prod.mk.injEq] at e
      obtain ⟨rfl, rfl⟩ := hb
      obtain ⟨e1, e2⟩ := e
      rcases ha with ⟨ha, rfl⟩ | ⟨ha, rfl⟩ | ⟨ha, rfl⟩ <;> try omega
      exact z1 (by have : a = 0 := by omega
                   rwa [this] at ha)

theorem card_three {a b c : ℤ} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c) :
    ({a, b, c} : Finset ℤ).card = 3 := card_eq_three.2 ⟨a, b, c, h1, h2, h3, rfl⟩

theorem card_four {a b c d : ℤ} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : a ≠ d) (h4 : b ≠ c) (h5 : b ≠ d)
    (h6 : c ≠ d) : ({a, b, c, d} : Finset ℤ).card = 4 := by
  rw [card_insert_of_notMem (by simp [h1, h2, h3]), card_three h4 h5 h6]

/-- Family 1, size `2 g + 5`. -/
noncomputable def famOdd (g : ℤ) : Finset (ℤ × ℤ) :=
  rows {0, 2, g + 1} (insert 0 (Icc (-g + 1) (-1) ∪ Icc (g + 1) (2 * g - 1))) {g, g - 2, -1}

theorem famOdd_mstd {g : ℤ} (hg : 3 ≤ g) : MSTD (famOdd g) := by
  unfold famOdd
  refine mstd_rows (g := g) ⟨0, by simp⟩ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;>
    simp only [mem_union, mem_Icc, mem_insert, mem_singleton]
  · intro x hx; omega
  · intro x hx; omega
  · intro x hx; omega
  · rintro x (rfl | rfl | rfl)
    · exact Or.inr ⟨g + 1, by omega, -1, by omega, by ring⟩
    · exact Or.inr ⟨0, by omega, g + 2, by omega, by ring⟩
    · exact Or.inr ⟨2, by omega, 2 * g - 1, by omega, by ring⟩
  · intro x hx
    rcases hx with hx | hx
    · by_cases h : x + g = 1
      · exact Or.inr (Or.inr ⟨2, by omega, -1, by omega, by omega⟩)
      · exact Or.inr (Or.inl ⟨-(g - 1), by omega, x + 2 * g - 1, by omega, by ring⟩)
    · by_cases h : x = g + 1
      · exact Or.inr (Or.inr ⟨g + 1, by omega, g, by omega, by omega⟩)
      · exact Or.inr (Or.inl ⟨g + 1, by omega, x - 1, by omega, by ring⟩)
  · rintro x (rfl | rfl | rfl)
    · exact Or.inr ⟨x + 2, by omega, x - 2, by omega, by ring⟩
    · exact Or.inr ⟨2 * g - 1, by omega, -1, by omega, by ring⟩
    · exact Or.inr ⟨-1, by omega, g, by omega, by ring⟩
  · omega
  · intro a ha b hb; omega
  · intro a ha b hb; omega

theorem famOdd_card {g : ℤ} (hg : 3 ≤ g) : ((famOdd g).card : ℤ) = 2 * g + 5 := by
  have hr : ((insert 0 (Icc (-g + 1) (-1) ∪ Icc (g + 1) (2 * g - 1)) : Finset ℤ).card : ℤ) =
      2 * g - 1 := by
    rw [card_insert_of_notMem (by simp only [mem_union, mem_Icc]; omega), card_union_of_disjoint]
    · push_cast
      simp only [Int.card_Icc]; omega
    · rw [disjoint_left]; intro x h h'; simp only [mem_Icc] at h h'; omega
  unfold famOdd
  rw [card_rows, card_three (by omega) (by omega) (by omega),
    card_three (by omega) (by omega) (by omega)]
  push_cast
  omega

/-- Row 1 of family 2 without the extra point; `g = 2 h`. -/
noncomputable def evenRow (h : ℤ) : Finset ℤ :=
  insert h (((Icc (-(2 * h) + 1) (-1)).erase (-h)) ∪ ((Icc (2 * h + 1) (4 * h - 1)).erase (3 * h)))

theorem mem_evenRow {h x : ℤ} : x ∈ evenRow h ↔ x = h ∨ (x ≠ -h ∧ -(2 * h) + 1 ≤ x ∧ x ≤ -1) ∨
    (x ≠ 3 * h ∧ 2 * h + 1 ≤ x ∧ x ≤ 4 * h - 1) := by
  simp [evenRow]

/-- Family 2; `t = 2` gives size `4 h + 4`, `t = 3` gives size `4 h + 6`. -/
noncomputable def famEven (h t : ℤ) : Finset (ℤ × ℤ) :=
  rows {0, 2, t, 2 * h + 1} (insert 0 (evenRow h)) {2 * h, 2 * h - 2, 2 * h - t, -1}

theorem famEven_mstd {h t : ℤ} (hh : 3 ≤ h) (ht : t = 2 ∨ t = 3) : MSTD (famEven h t) := by
  unfold famEven
  refine mstd_rows (g := 2 * h) ⟨0, by simp⟩ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;>
    simp only [mem_evenRow, mem_insert, mem_singleton]
  · intro x hx; omega
  · intro x hx; omega
  · intro x hx; omega
  · intro x hx
    by_cases h0 : x = 0
    · exact Or.inr ⟨2 * h + 1, by omega, -1, by omega, by omega⟩
    by_cases h2 : x = 2
    · exact Or.inr ⟨0, by omega, 2 * h + 2, by omega, by omega⟩
    by_cases h3 : x = 2 * h + 1
    · exact Or.inr ⟨2, by omega, 4 * h - 1, by omega, by omega⟩
    · exact Or.inr ⟨2, by omega, 2 * h + 1, by omega, by omega⟩
  · intro x hx
    by_cases c0 : x = h
    · exact Or.inr (Or.inl ⟨-1, by omega, 3 * h + 1, by omega, by omega⟩)
    by_cases c1 : x + 2 * h = 1
    · exact Or.inr (Or.inr ⟨2, by omega, -1, by omega, by omega⟩)
    by_cases c2 : x = 2 * h + 1
    · exact Or.inr (Or.inr ⟨2 * h + 1, by omega, 2 * h, by omega, by omega⟩)
    by_cases c3 : x ≤ -1
    · by_cases c4 : x + 2 * h + (2 * h - 1) = 3 * h
      · exact Or.inr (Or.inl ⟨-(2 * h - 2), by omega, x + 2 * h + (2 * h - 2), by omega, by ring⟩)
      · exact Or.inr (Or.inl ⟨-(2 * h - 1), by omega, x + 2 * h + (2 * h - 1), by omega, by ring⟩)
    · by_cases c4 : x - 1 = 3 * h
      · exact Or.inr (Or.inl ⟨2 * h + 2, by omega, x - 2, by omega, by ring⟩)
      · exact Or.inr (Or.inl ⟨2 * h + 1, by omega, x - 1, by omega, by ring⟩)
  · intro x hx
    by_cases c0 : x = 2 * h
    · exact Or.inr ⟨2 * h + 2, by omega, 2 * h - 2, by omega, by omega⟩
    by_cases c1 : x = 2 * h - 2
    · exact Or.inr ⟨4 * h - 1, by omega, -1, by omega, by omega⟩
    by_cases c2 : x = -1
    · exact Or.inr ⟨-1, by omega, 2 * h, by omega, by omega⟩
    · exact Or.inr ⟨4 * h - 2, by omega, -1, by omega, by omega⟩
  · omega
  · intro a ha b hb; omega
  · intro a ha b hb; omega

theorem evenRow_card {h : ℤ} (hh : 3 ≤ h) : ((insert 0 (evenRow h)).card : ℤ) = 4 * h - 2 := by
  rw [card_insert_of_notMem (by rw [mem_evenRow]; omega)]
  unfold evenRow
  rw [card_insert_of_notMem
      (by simp only [mem_union, mem_erase, mem_Icc]; omega), card_union_of_disjoint,
    card_erase_of_mem (by simp only [mem_Icc]; omega),
    card_erase_of_mem (by simp only [mem_Icc]; omega)]
  · simp only [Int.card_Icc]; omega
  · rw [disjoint_left]; intro x h h'; simp only [mem_erase, mem_Icc] at h h'; omega

theorem famEven_card_two {h : ℤ} (hh : 3 ≤ h) : ((famEven h 2).card : ℤ) = 4 * h + 4 := by
  unfold famEven
  have e0 : ({0, 2, 2, 2 * h + 1} : Finset ℤ) = {0, 2, 2 * h + 1} := by ext; simp
  have e2 : ({2 * h, 2 * h - 2, 2 * h - 2, -1} : Finset ℤ) = {2 * h, 2 * h - 2, -1} := by
    ext; simp
  have := evenRow_card hh
  rw [card_rows, e0, e2, card_three (by omega) (by omega) (by omega),
    card_three (by omega) (by omega) (by omega)]
  push_cast at this ⊢
  omega

theorem famEven_card_three {h : ℤ} (hh : 3 ≤ h) : ((famEven h 3).card : ℤ) = 4 * h + 6 := by
  unfold famEven
  have := evenRow_card hh
  rw [card_rows,
    card_four (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
    card_four (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
  push_cast at this ⊢
  omega

/-- Size 12, `|S| = 58`, `|D| = 57`. -/
def ex12 : Finset (ℤ × ℤ) :=
  {(6, 0), (9, 0), (12, 0), (2, 1), (3, 1), (7, 1), (8, 1), (11, 1), (12, 1), (2, 2), (5, 2), (8, 2)}

/-- Size 14, `|S| = 62`, `|D| = 61`. -/
def ex14 : Finset (ℤ × ℤ) :=
  {(3, 0), (4, 0), (6, 0), (10, 0), (11, 0), (13, 0), (2, 1), (4, 1), (5, 1), (6, 1), (9, 1),
    (11, 1), (12, 1), (13, 1)}

theorem ex12_mstd : ex12.card = 12 ∧ MSTD ex12 := by unfold MSTD; decide +kernel
theorem ex14_mstd : ex14.card = 14 ∧ MSTD ex14 := by unfold MSTD; decide +kernel

/-- **Main theorem.** For every `k ≥ 11` there are infinitely many affine classes of MSTD sets of
`k` integers. -/
theorem infinite_classes {k : ℕ} (hk : 11 ≤ k) : (classes k).Infinite := by
  rcases Nat.even_or_odd' k with ⟨m, hm | hm⟩
  · by_cases h12 : k = 12
    · rw [h12, ← ex12_mstd.1]
      exact infinite_of_planar ex12_mstd.2 (x := 2) (y := 1) (x' := 2) (by decide) (by decide)
        (by decide)
    by_cases h14 : k = 14
    · rw [h14, ← ex14_mstd.1]
      exact infinite_of_planar ex14_mstd.2 (x := 3) (y := 0) (x' := 4) (by decide) (by decide)
        (by decide)
    have even_case : ∀ h t : ℤ, 3 ≤ h → t = 2 ∨ t = 3 → k = (famEven h t).card →
        (classes k).Infinite := by
      intro h t hh ht hc
      rw [hc]
      refine infinite_of_planar (famEven_mstd hh ht) (x := -1) (y := 1) (x' := -1) ?_ ?_ ?_ <;>
        (unfold famEven; rw [mem_rows]; simp [mem_evenRow]; try omega)
    rcases Nat.even_or_odd' m with ⟨n, hn | hn⟩
    · have hh : (3 : ℤ) ≤ n - 1 := by omega
      exact even_case (n - 1) 2 hh (Or.inl rfl) (by have := famEven_card_two hh; omega)
    · have hh : (3 : ℤ) ≤ n - 1 := by omega
      exact even_case (n - 1) 3 hh (Or.inr rfl) (by have := famEven_card_three hh; omega)
  · obtain ⟨g, hg⟩ : ∃ g : ℤ, g = m - 2 := ⟨_, rfl⟩
    have h3 : 3 ≤ g := by omega
    have hc := famOdd_card h3
    have : k = (famOdd g).card := by omega
    rw [this]
    refine infinite_of_planar (famOdd_mstd h3) (x := -1) (y := 1) (x' := -1) ?_ ?_ ?_ <;>
      (unfold famOdd; rw [mem_rows]; simp; try omega)

/-! ## Controls for the definitions -/

example : MSTD ({0, 2, 3, 4, 7, 11, 12, 14} : Finset ℤ) := by unfold MSTD; decide +kernel
example : ¬ MSTD ({0, 2, 3, 5, 7, 11, 12, 14} : Finset ℤ) := by unfold MSTD; decide +kernel
/-- Reflection and dilation give the same class. -/
example : AffEq {0, 1, 3} {0, 4, 6} := affEq_iff.2 ⟨-2, 6, by norm_num, by simp; norm_num, by simp; norm_num⟩

end MSTDSize

#print axioms MSTDSize.infinite_classes
