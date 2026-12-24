import Bars037.Periodic
import Bars037.Chains

/-!
# The long sides of the bars (AMR-2026-037, Section 3, Proposition 3)

A direction is a `Bool`: `true` stands for vertical bars and for the contacts of a cell with its right neighbour, `false` for
horizontal bars and for the contacts of a cell with its lower neighbour. So a contact lies on a long side of a bar only if both have the
same direction.
-/

namespace Bars037

open Finset

/-- The step along a bar. -/
def al (o : Bool) : ℤ × ℤ := if o then (1, 0) else (0, 1)

/-- The step across a bar. -/
def ac (o : Bool) : ℤ × ℤ := if o then (0, 1) else (1, 0)

/-- The bar with the first cell `z`. -/
def bar (m : ℕ) (o : Bool) (z : ℤ × ℤ) : Set (ℤ × ℤ) := if o then vbar m z.1 z.2 else hbar m z.1 z.2

open Classical in
/-- The long sides modulo `Lℤ × Lℤ`: the first cell of the bar, its direction, and the side (`true` for right or lower). -/
noncomputable def sides (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) : Finset ((ℤ × ℤ) × Bool × Bool) :=
  (box L ×ˢ univ).filter fun v => bar m v.2.1 v.1 ∈ P

open Classical in
/-- The contacts modulo `Lℤ × Lℤ`: the left or upper cell, and the direction. -/
noncomputable def contacts (P : Set (Set (ℤ × ℤ))) (L : ℕ) : Finset ((ℤ × ℤ) × Bool) :=
  (box L ×ˢ univ).filter fun x => Touch P x.1 (x.1 + ac x.2)

/-- The contact `x` lies on the long side `v`: up to a translation in `Lℤ × Lℤ`, one of its two cells is a cell of the bar, and the
other one is the neighbour of this cell on that side. -/
def On (m L : ℕ) (x : (ℤ × ℤ) × Bool) (v : (ℤ × ℤ) × Bool × Bool) : Prop :=
  x.2 = v.2.1 ∧ ∃ i : ℤ, 0 ≤ i ∧ i < m ∧ ∃ j k : ℤ, x.1 + (j * L, k * L) = v.1 + i • al v.2.1 - if v.2.2 then 0 else ac v.2.1

open Classical in
/-- The long sides on which a contact lies. -/
noncomputable def sidesOf (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) (x : contacts P L) : Finset (sides m P L) :=
  univ.filter fun v => On m L x.1 v.1

open Classical in
/-- The number `ε` of contacts of the third kind: two bars in the same row or column touch with their ends. -/
noncomputable def eps (m : ℕ) (P : Set (Set (ℤ × ℤ))) (L : ℕ) : ℕ :=
  ((contacts P L).filter fun x => ∃ z z', bar m (!x.2) z ∈ P ∧ bar m (!x.2) z' ∈ P ∧ x.1 ∈ bar m (!x.2) z ∧ x.1 + ac x.2 ∈ bar m (!x.2) z').card

section
variable {m L : ℕ} {P : Set (Set (ℤ × ℤ))}

theorem mem_bar {o : Bool} {z w : ℤ × ℤ} : w ∈ bar m o z ↔ ∃ i : ℤ, 0 ≤ i ∧ i < m ∧ w = z + i • al o := by
  obtain ⟨a, b⟩ := z; obtain ⟨c, d⟩ := w
  cases o
  · simp only [bar, al, hbar, Bool.false_eq_true, if_false, Set.mem_ofPred_eq, Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, Prod.mk.injEq]
    exact ⟨fun h => ⟨d - b, by omega, by omega, by omega, by omega⟩, fun ⟨i, h⟩ => by omega⟩
  · simp only [bar, al, vbar, if_true, Set.mem_ofPred_eq, Prod.smul_mk, smul_eq_mul, mul_zero, mul_one, Prod.mk_add_mk, add_zero, Prod.mk.injEq]
    exact ⟨fun h => ⟨c - a, by omega, by omega, by omega, by omega⟩, fun ⟨i, h⟩ => by omega⟩

theorem shift_bar (o : Bool) (z t : ℤ × ℤ) : shift t (bar m o z) = bar m o (z + t) := by
  cases o
  · exact shift_hbar _ _ _ _
  · exact shift_vbar _ _ _ _

theorem bar_isBar (o : Bool) (z : ℤ × ℤ) : IsBar m (bar m o z) := by
  cases o
  · exact ⟨z.1, z.2, Or.inl rfl⟩
  · exact ⟨z.1, z.2, Or.inr rfl⟩

theorem isBar_bar {B : Set (ℤ × ℤ)} (h : IsBar m B) : ∃ o z, B = bar m o z := by
  obtain ⟨r, c, h | h⟩ := h
  · exact ⟨false, (r, c), h⟩
  · exact ⟨true, (r, c), h⟩

theorem bar_inj (hm : 2 ≤ m) {o o' : Bool} {z z' : ℤ × ℤ} (h : bar m o z = bar m o' z') : o = o' ∧ z = z' := by
  cases o <;> cases o'
  · have := hbar_inj (by omega) h; exact ⟨rfl, Prod.ext this.1 this.2⟩
  · exact absurd h (hbar_ne_vbar hm)
  · exact absurd h.symm (hbar_ne_vbar hm)
  · have := vbar_inj (by omega) h; exact ⟨rfl, Prod.ext this.1 this.2⟩

/-- A bar does not contain two neighbours across it. -/
theorem not_across {o : Bool} {z w : ℤ × ℤ} (h : w ∈ bar m o z) (h' : w + ac o ∈ bar m o z) : False := by
  obtain ⟨a, b⟩ := z; obtain ⟨c, d⟩ := w
  cases o
  · have h1 := h.1; have h2 := h'.1; simp [ac] at h1 h2; omega
  · have h1 := h.1; have h2 := h'.1; simp [ac] at h1 h2; omega

theorem lat (h1 : Inv P (L, 0)) (h2 : Inv P (0, L)) (j k : ℤ) : Inv P (j * L, k * L) := by
  have := add_mem (zsmul_mem (show ((L : ℤ), (0 : ℤ)) ∈ invGroup P from h1) j) (zsmul_mem (show ((0 : ℤ), (L : ℤ)) ∈ invGroup P from h2) k)
  have h : ((j * L, k * L) : ℤ × ℤ) ∈ invGroup P := by simpa using this
  exact h

theorem Touch.move {t : ℤ × ℤ} (h : Inv P t) {z z' : ℤ × ℤ} (ht : Touch P z z') : Touch P (z + t) (z' + t) := by
  obtain ⟨B, hB, B', hB', z1, z2, hne⟩ := ht
  refine ⟨shift t B, (h B).2 hB, shift t B', (h B').2 hB', by simpa [shift] using z1, by simpa [shift] using z2, fun he => hne ?_⟩
  have := congrArg (shift (-t)) he
  rwa [shift_shift, shift_shift, neg_add_cancel, shift_zero, shift_zero] at this

theorem mem_box {z : ℤ × ℤ} : z ∈ box L ↔ (0 ≤ z.1 ∧ z.1 < L) ∧ 0 ≤ z.2 ∧ z.2 < L := by
  simp [box, square]

/-- Every cell has a representative. -/
theorem box_rep (hL : 0 < L) (z : ℤ × ℤ) : ∃ z0 ∈ box L, ∃ j k : ℤ, z0 + (j * L, k * L) = z := by
  have hL' : (0 : ℤ) < L := by exact_mod_cast hL
  refine ⟨(z.1 % L, z.2 % L), mem_box.2 ⟨⟨Int.emod_nonneg _ hL'.ne', Int.emod_lt_of_pos _ hL'⟩, Int.emod_nonneg _ hL'.ne', Int.emod_lt_of_pos _ hL'⟩,
    z.1 / L, z.2 / L, Prod.ext ?_ ?_⟩
  · have := Int.emod_add_mul_ediv z.1 L; simp only [Prod.fst_add]; linarith
  · have := Int.emod_add_mul_ediv z.2 L; simp only [Prod.snd_add]; linarith

/-- It is unique. -/
theorem box_unique {z z' : ℤ × ℤ} (hz : z ∈ box L) (hz' : z' ∈ box L) {j k j' k' : ℤ}
    (h : z + (j * L, k * L) = z' + (j' * L, k' * L)) : z = z' := by
  rw [mem_box] at hz hz'
  have e1 := congrArg Prod.fst h; have e2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add] at e1 e2
  have key : ∀ a b i j : ℤ, 0 ≤ a → a < L → 0 ≤ b → b < L → a + i * L = b + j * L → a = b := fun a b i j a0 a1 b0 b1 h => by
    have h1 : (L : ℤ) ∣ a - b := ⟨j - i, by linarith⟩
    exact sub_eq_zero.1 (Int.eq_zero_of_abs_lt_dvd h1 (abs_lt.2 ⟨by omega, by omega⟩))
  exact Prod.ext (key _ _ _ _ hz.1.1 hz.1.2 hz'.1.1 hz'.1.2 e1) (key _ _ _ _ hz.2.1 hz.2.2 hz'.2.1 hz'.2.2 e2)

/-- If a contact lies on a long side, a translate of the bar contains the first or the second cell of the contact. -/
theorem On.cell {x : (ℤ × ℤ) × Bool} {v : (ℤ × ℤ) × Bool × Bool} (h : On m L x v) :
    ∃ j k : ℤ, x.1 + (if v.2.2 then 0 else ac x.2) ∈ bar m x.2 (v.1 + (j * L, k * L)) := by
  obtain ⟨h1, i, i0, i1, j, k, h⟩ := h
  refine ⟨-j, -k, mem_bar.2 ⟨i, i0, i1, ?_⟩⟩
  rw [h1]
  have h' : x.1 = v.1 + i • al v.2.1 - (if v.2.2 then 0 else ac v.2.1) - (j * L, k * L) := by rw [← h]; abel
  rw [h', show ((-j * L, -k * L) : ℤ × ℤ) = -(j * L, k * L) by ext <;> simp]
  abel

variable (hm : 2 ≤ m) (hP : IsPacking m P) (h1 : Inv P (L, 0)) (h2 : Inv P (0, L))
include hm hP h1 h2

/-- A contact lies on at most two long sides. -/
theorem sidesOf_card (x : contacts P L) : (sidesOf m P L x).card ≤ 2 := by
  classical
  have key : ∀ b : Bool, ((sidesOf m P L x).filter fun v => v.1.2.2 = b).card ≤ 1 := fun b => by
    refine card_le_one.2 fun v hv v' hv' => ?_
    simp only [sidesOf, mem_filter, mem_univ, true_and] at hv hv'
    obtain ⟨hv, rfl⟩ := hv; obtain ⟨hv', hb⟩ := hv'
    obtain ⟨j, k, hc⟩ := hv.cell; obtain ⟨j', k', hc'⟩ := hv'.cell
    have m1 := (mem_filter.1 v.2); have m2 := (mem_filter.1 v'.2)
    have b1 : bar m x.1.2 (v.1.1 + (j * L, k * L)) ∈ P := by
      rw [← shift_bar, lat h1 h2 j k, hv.1]; exact m1.2
    have b2 : bar m x.1.2 (v'.1.1 + (j' * L, k' * L)) ∈ P := by
      rw [← shift_bar, lat h1 h2 j' k', hv'.1]; exact m2.2
    rw [hb] at hc'
    have := box_unique (mem_product.1 m1.1).1 (mem_product.1 m2.1).1 (bar_inj hm (hP.unique b1 b2 hc hc')).2
    exact Subtype.ext (Prod.ext this (Prod.ext (hv.1.symm.trans hv'.1) hb.symm))
  have h3 := card_filter_add_card_filter_not (s := sidesOf m P L x) (fun v => v.1.2.2 = true)
  have h4 := key true; have h5 := key false
  simp only [Bool.not_eq_true] at h3
  omega

omit hm hP in
/-- A long side whose bar contains one of the two cells of a contact in its direction. -/
theorem on_of_cell (hL : 0 < L) (x : (ℤ × ℤ) × Bool) (b : Bool) {z : ℤ × ℤ} (hz : bar m x.2 z ∈ P)
    (hx : x.1 + (if b then 0 else ac x.2) ∈ bar m x.2 z) : ∃ v ∈ sides m P L, On m L x v := by
  classical
  obtain ⟨z0, hz0, j, k, hjk⟩ := box_rep hL z
  obtain ⟨i, i0, i1, hi⟩ := mem_bar.1 hx
  refine ⟨(z0, x.2, b), mem_filter.2 ⟨mem_product.2 ⟨hz0, mem_univ _⟩, ?_⟩, rfl, i, i0, i1, -j, -k, ?_⟩
  · change bar m x.2 z0 ∈ P
    rw [← lat h1 h2 j k, shift_bar, hjk]; exact hz
  · have h' : x.1 = z + i • al x.2 - (if b then 0 else ac x.2) := by rw [← hi]; abel
    simp only
    rw [h', ← hjk, show ((-j * L, -k * L) : ℤ × ℤ) = -(j * L, k * L) by ext <;> simp]
    abel

/-- The contacts of the third kind are those that lie on no long side. -/
theorem sidesOf_empty (hL : 0 < L) (x : contacts P L) : sidesOf m P L x = ∅ ↔
    ∃ z z', bar m (!x.1.2) z ∈ P ∧ bar m (!x.1.2) z' ∈ P ∧ x.1.1 ∈ bar m (!x.1.2) z ∧ x.1.1 + ac x.1.2 ∈ bar m (!x.1.2) z' := by
  classical
  constructor
  · intro h
    obtain ⟨B, hB, B', hB', z1, z2, -⟩ := (mem_filter.1 x.2).2
    have key : ∀ b : Bool, ∀ B ∈ P, x.1.1 + (if b then 0 else ac x.1.2) ∈ B → ∃ z, B = bar m (!x.1.2) z := fun b B hB hz => by
      obtain ⟨o, z, rfl⟩ := isBar_bar (hP.1 B hB)
      by_cases ho : o = x.1.2
      · subst ho
        obtain ⟨v, hv, hon⟩ := on_of_cell h1 h2 hL x.1 b hB hz
        have : (⟨v, hv⟩ : sides m P L) ∈ sidesOf m P L x := mem_filter.2 ⟨mem_univ _, hon⟩
        rw [h] at this; exact absurd this (notMem_empty _)
      · exact ⟨z, by rw [show o = !x.1.2 by cases o <;> cases hx : x.1.2 <;> simp_all]⟩
    obtain ⟨z, rfl⟩ := key true B hB (by simpa using z1)
    obtain ⟨z', rfl⟩ := key false B' hB' (by simpa using z2)
    exact ⟨z, z', hB, hB', z1, z2⟩
  · rintro ⟨z, z', hB, hB', z1, z2⟩
    refine eq_empty_of_forall_notMem fun v hv => ?_
    have hon : On m L x.1 v.1 := (mem_filter.1 hv).2
    obtain ⟨j, k, hc⟩ := hon.cell
    have b1 : bar m x.1.2 (v.1.1 + (j * L, k * L)) ∈ P := by
      rw [← shift_bar, lat h1 h2 j k, hon.1]; exact (mem_filter.1 v.2).2
    have ne : x.1.2 ≠ !x.1.2 := by cases x.1.2 <;> simp
    cases hb : v.1.2.2
    · rw [hb] at hc; exact ne (bar_inj hm (hP.unique b1 hB' (by simpa using hc) z2)).1
    · rw [hb] at hc; exact ne (bar_inj hm (hP.unique b1 hB (by simpa using hc) z1)).1

/-- Every long side has a contact. -/
theorem sidesOf_cover (hmax : IsMaximal m P) (hL : 0 < L) (v : sides m P L) : ∃ x, v ∈ sidesOf m P L x := by
  classical
  obtain ⟨⟨z, o, b⟩, hv⟩ := v
  obtain ⟨hv1, hv2⟩ := mem_filter.1 hv
  have hz : bar m o z ∈ P := hv2
  -- the cell `y` of the contact and its translate in the box
  have key : ∃ i : ℤ, 0 ≤ i ∧ i < m ∧ Touch P (z + i • al o - if b then 0 else ac o) ((z + i • al o - if b then 0 else ac o) + ac o) := by
    obtain ⟨w, hw, hcov⟩ := hmax.meets (by omega) (bar_isBar (m := m) o (z + if b then ac o else -ac o))
    obtain ⟨i, i0, i1, rfl⟩ := mem_bar.1 hw
    refine ⟨i, i0, i1, (touch_iff hP _ _).2 ?_⟩
    have hcell : z + i • al o ∈ bar m o z := mem_bar.2 ⟨i, i0, i1, rfl⟩
    cases b
    · simp only [Bool.false_eq_true, if_false] at hcov ⊢
      rw [show z + -ac o + i • al o = z + i • al o - ac o by abel] at hcov
      rw [sub_add_cancel]
      refine ⟨hcov, ⟨_, hz, hcell⟩, fun ⟨B, hB, y1, y2⟩ => ?_⟩
      obtain rfl := hP.unique hB hz y2 hcell
      exact not_across y1 (by rw [sub_add_cancel]; exact y2)
    · simp only [if_true, sub_zero] at hcov ⊢
      rw [show z + ac o + i • al o = z + i • al o + ac o by abel] at hcov
      refine ⟨⟨_, hz, hcell⟩, hcov, fun ⟨B, hB, y1, y2⟩ => ?_⟩
      obtain rfl := hP.unique hB hz y1 hcell
      exact not_across y1 y2
  obtain ⟨i, i0, i1, ht⟩ := key
  obtain ⟨z0, hz0, j, k, hjk⟩ := box_rep hL (z + i • al o - if b then 0 else ac o)
  have ht' := ht.move (lat h1 h2 (-j) (-k))
  have e0 : (z + i • al o - if b then 0 else ac o) + (-j * L, -k * L) = z0 := by
    rw [← hjk, show ((-j * L, -k * L) : ℤ × ℤ) = -(j * L, k * L) by ext <;> simp]; abel
  rw [add_right_comm _ (ac o), e0] at ht'
  exact ⟨⟨(z0, o), mem_filter.2 ⟨mem_product.2 ⟨hz0, mem_univ _⟩, ht'⟩⟩, mem_filter.2 ⟨mem_univ _, rfl, i, i0, i1, j, k, hjk⟩⟩

omit hm hP h1 h2

theorem card_sides : (sides m P L).card = 2 * nBars m P L := by
  classical
  unfold sides nBars
  rw [card_filter, sum_product, card_filter, card_filter, ← sum_add_distrib, mul_sum]
  refine sum_congr rfl fun z _ => ?_
  rw [Fintype.sum_prod_type]
  simp only [Fintype.sum_bool, bar, if_true, Bool.false_eq_true, if_false]
  ring

theorem card_contacts : (contacts P L).card = nContacts P L := by
  classical
  unfold contacts nContacts
  rw [card_filter, sum_product, card_filter, card_filter, ← sum_add_distrib]
  refine sum_congr rfl fun z _ => ?_
  simp only [Fintype.sum_bool, ac, if_true, Bool.false_eq_true, if_false]
  congr 2
  · simp [show z + (0, 1) = (z.1, z.2 + 1) from Prod.ext (add_zero _) rfl]
  · simp [show z + (1, 0) = (z.1 + 1, z.2) from Prod.ext rfl (add_zero _)]

include hm hP h1 h2

/-- **Proposition 3 of AMR-2026-037**: `T = M ∑ (c(K) - v(K)) + Mε + δ`, where the sum is over the components of `Γ`. -/
theorem prop3 (hL : 0 < L) : T m P L =
    ((m : ℤ) - 1) * ∑ K : (Gam (sidesOf m P L)).ConnectedComponent, ((cK K : ℤ) - vK K) + ((m : ℤ) - 1) * eps m P L + delta m P L := by
  classical
  have e1 := sum_cK (sidesOf_card hm hP h1 h2)
  have e2 := sum_vK (s := sidesOf m P L)
  rw [Fintype.card_coe, card_contacts] at e1
  rw [Fintype.card_coe, card_sides] at e2
  have e3 : (univ.filter fun x => sidesOf m P L x = ∅).card = eps m P L := by
    simp only [sidesOf_empty hm hP h1 h2 hL]
    unfold eps
    rw [← card_map (Function.Embedding.subtype _)]
    congr 1; ext x
    simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.subtype_apply, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨h, h'⟩ => ⟨h, h'⟩, fun ⟨h, h'⟩ => ⟨h, h'⟩⟩
  replace e1 : ∑ K : (Gam (sidesOf m P L)).ConnectedComponent, cK K + eps m P L = nContacts P L := by
    rw [← e3, ← e1]; congr
  rw [sum_sub_distrib]
  have e1' : (nContacts P L : ℤ) = ∑ K : (Gam (sidesOf m P L)).ConnectedComponent, (cK K : ℤ) + eps m P L := by rw [← e1]; push_cast; rfl
  have e2' : 2 * (nBars m P L : ℤ) = ∑ K : (Gam (sidesOf m P L)).ConnectedComponent, (vK K : ℤ) := by exact_mod_cast e2.symm
  unfold T
  rw [e1', ← e2']; ring

/-- Lemma 2 for the graph `Γ` of a periodic maximal packing. -/
theorem lemma2_packing (hmax : IsMaximal m P) (hL : 0 < L) (K : (Gam (sidesOf m P L)).ConnectedComponent) : vK K ≤ cK K + 1 ∧
    (vK K = cK K + 1 ↔ K.toSimpleGraph.IsTree ∧ 2 ≤ vK K ∧ (∀ e ∈ edgesOf K, wt (sidesOf m P L) e = 1) ∧
      ∀ v ∈ K.supp, ends (sidesOf m P L) v = 0) :=
  lemma2 (sidesOf_card hm hP h1 h2) (sidesOf_cover hm hP h1 h2 hmax hL) K

end

end Bars037

#print axioms Bars037.prop3
#print axioms Bars037.lemma2_packing
