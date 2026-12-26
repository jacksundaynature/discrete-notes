import Mathlib.Data.ZMod.Basic
import Main

/-! # Theorem 2, lower bound: ERR:LD sets of the torus `C_m □ C_n`, `m, n ≥ 3` -/

namespace ErrLD
namespace Torus

open Finset
open scoped symmDiff

variable {m n : ℕ}

def N' (v : ZMod m × ZMod n) : Finset (ZMod m × ZMod n) :=
  {(v.1 + 1, v.2), (v.1 - 1, v.2), (v.1, v.2 + 1), (v.1, v.2 - 1)}

def det' (S : ZMod m × ZMod n → Bool) (s : Finset (ZMod m × ZMod n)) :
    Finset (ZMod m × ZMod n) := s.filter (fun w => S w = true)

/-- condition i on the torus -/
def CondI' (S : ZMod m × ZMod n → Bool) : Prop := ∀ v, 3 ≤ (det' S (insert v (N' v))).card

/-- condition ii on the torus -/
def CondII' (S : ZMod m × ZMod n → Bool) : Prop := ∀ u v, u ≠ v →
  3 - (det' S {u, v}).card ≤ ((det' S (N' u) ∆ det' S (N' v)) \ {u, v}).card

/-- the covering map -/
def proj (v : V) : ZMod m × ZMod n := ((v.1 : ZMod m), (v.2 : ZMod n))

lemma N_proj (v : V) : (N v).image (proj (m := m) (n := n)) = N' (proj v) := by
  simp [N, N', proj, image_insert, image_singleton]

lemma eq_of_proj (hm : 3 ≤ m) (hn : 3 ≤ n) (a b : V)
    (h : proj (m := m) (n := n) a = proj b)
    (h1 : (b.1 - a.1).natAbs ≤ 2) (h2 : (b.2 - a.2).natAbs ≤ 2) : a = b := by
  simp only [proj, Prod.mk.injEq, ZMod.intCast_eq_intCast_iff_dvd_sub] at h
  have x := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h.1 (by simp; omega)
  have y := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h.2 (by simp; omega)
  exact Prod.ext (by omega) (by omega)

lemma det_image (S : ZMod m × ZMod n → Bool) (s : Finset V) :
    det' S (s.image proj) = (det (fun v => S (proj v)) s).image proj := by
  unfold det' det
  rw [filter_image]

lemma condI_lift (S : ZMod m × ZMod n → Bool) (h : CondI' S) :
    CondI (fun v => S (proj v)) := by
  intro v
  have e : insert (proj v) (N' (proj v)) = (insert v (N v)).image (proj (m := m) (n := n)) := by
    rw [image_insert, N_proj]
  have := h (proj v)
  rw [e, det_image] at this
  exact this.trans card_image_le

lemma condII_lift (hm : 3 ≤ m) (hn : 3 ≤ n) (S : ZMod m × ZMod n → Bool) (h1 : CondI' S)
    (h2 : CondII' S) : CondII (fun v => S (proj v)) := by
  intro u v huv
  suffices 3 ≤ (det (fun v => S (proj v)) (sep u v)).card by
    rw [card_det_sep] at this
    omega
  by_cases hf : 2 < (v.1 - u.1).natAbs ∨ 2 < (v.2 - u.2).natAbs
  · exact far _ (condI_lift S h1) u v hf
  have hne : proj (m := m) (n := n) u ≠ proj v := fun h =>
    huv (eq_of_proj hm hn u v h (by omega) (by omega))
  set u' := proj (m := m) (n := n) u with hu'
  set v' := proj (m := m) (n := n) v with hv'
  have key : 3 ≤ (det' S ({u', v'} ∪ ((N' u' ∆ N' v') \ {u', v'}))).card := by
    have hd : Disjoint (det' S {u', v'}) ((det' S (N' u') ∆ det' S (N' v')) \ {u', v'}) := by
      rw [disjoint_left]
      intro w hw hw2
      exact (mem_sdiff.1 hw2).2 (mem_filter.1 hw).1
    have e : det' S ({u', v'} ∪ ((N' u' ∆ N' v') \ {u', v'}))
        = det' S {u', v'} ∪ ((det' S (N' u') ∆ det' S (N' v')) \ {u', v'}) := by
      ext w
      simp only [det', mem_filter, mem_union, mem_sdiff, mem_symmDiff]
      tauto
    rw [e, card_union_of_disjoint hd]
    have := h2 u' v' hne
    omega
  have sub : {u', v'} ∪ ((N' u' ∆ N' v') \ {u', v'}) ⊆ (sep u v).image proj := by
    intro w hw
    rw [mem_image]
    rcases mem_union.1 hw with hw | hw
    · rcases mem_insert.1 hw with rfl | hw
      · exact ⟨u, mem_union_left _ (mem_insert_self _ _), rfl⟩
      · rw [mem_singleton] at hw
        exact ⟨v, mem_union_left _ (mem_insert_of_mem (mem_singleton_self _)), by rw [hw]⟩
    · obtain ⟨hs, hnot⟩ := mem_sdiff.1 hw
      have lift : ∀ a b : V, w ∈ N' (proj (m := m) (n := n) a) →
          w ∉ N' (proj (m := m) (n := n) b) → ∃ z, z ∈ N a ∧ z ∉ N b ∧ proj z = w := by
        intro a b ha hb
        rw [← N_proj, mem_image] at ha
        obtain ⟨z, hz, rfl⟩ := ha
        exact ⟨z, hz, fun c => hb (by rw [← N_proj]; exact mem_image_of_mem _ c), rfl⟩
      have nuv : ∀ z : V, proj z = w → z ∉ ({u, v} : Finset V) := by
        intro z hz c
        apply hnot
        rcases mem_insert.1 c with rfl | c
        · rw [← hz]; exact mem_insert_self _ _
        · rw [mem_singleton] at c
          rw [← hz, c]; exact mem_insert_of_mem (mem_singleton_self _)
      rcases mem_symmDiff.1 hs with ⟨a, b⟩ | ⟨a, b⟩
      · obtain ⟨z, za, zb, zw⟩ := lift u v a b
        exact ⟨z, mem_union_right _ (mem_sdiff.2 ⟨mem_symmDiff.2 (Or.inl ⟨za, zb⟩), nuv z zw⟩), zw⟩
      · obtain ⟨z, za, zb, zw⟩ := lift v u a b
        exact ⟨z, mem_union_right _ (mem_sdiff.2 ⟨mem_symmDiff.2 (Or.inr ⟨za, zb⟩), nuv z zw⟩), zw⟩
  have : det' S ({u', v'} ∪ ((N' u' ∆ N' v') \ {u', v'}))
      ⊆ (det (fun v => S (proj v)) (sep u v)).image proj := by
    rw [← det_image]
    exact filter_subset_filter _ sub
  exact key.trans ((card_le_card this).trans card_image_le)

lemma sum_cast [NeZero m] (f : ZMod m → ℕ) : ∑ i ∈ range m, f (i : ZMod m) = ∑ x, f x := by
  refine sum_bij' (fun i _ => (i : ZMod m)) (fun x _ => x.val) (fun _ _ => mem_univ _)
    (fun x _ => mem_range.2 (ZMod.val_lt x)) (fun i hi => ?_) (fun x _ => ?_) (fun _ _ => rfl)
  · exact ZMod.val_cast_of_lt (mem_range.1 hi)
  · exact ZMod.natCast_zmod_val x

lemma sum_periods [NeZero m] (f : ZMod m → ℕ) (c : ZMod m) (k : ℕ) :
    ∑ i ∈ range (k * m), f ((i : ZMod m) + c) = k * ∑ x, f x := by
  have one : ∑ i ∈ range m, f ((i : ZMod m) + c) = ∑ x, f x := by
    rw [sum_cast (fun x => f (x + c))]
    exact Equiv.sum_comp (Equiv.addRight c) f
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, sum_range_add, ih]
    have : ∀ x : ℕ, (((k * m + x : ℕ)) : ZMod m) = (x : ZMod m) := by
      intro x; simp
    simp only [this, one]
    ring

/-- **Theorem 2**, lower bound -/
theorem torus_lower_bound [NeZero m] [NeZero n] (hm : 3 ≤ m) (hn : 3 ≤ n)
    (S : ZMod m × ZMod n → Bool) (c1 : CondI' S) (c2 : CondII' S) :
    2 * m * n ≤ 3 * (det' S univ).card := by
  set D := (univ.filter (fun w => S w = false)).card with hD
  have part : (det' S univ).card + D = m * n := by
    have := card_filter_add_card_filter_not (s := (univ : Finset (ZMod m × ZMod n)))
      (fun w => S w = true)
    simp only [Bool.not_eq_true, card_univ, Fintype.card_prod, ZMod.card] at this
    exact this
  set k := m + n + 1 with hk
  have cellsum : ∀ c : ℕ, c < 16 →
      ∑ i ∈ range (k * m), ∑ j ∈ range (k * n),
        bit (code (fun v => S (proj v)) (pos 0 i j)) c = k * k * D := by
    intro c hc
    let f : ZMod m → ZMod n → ℕ := fun x y => if S (x, y) = false then 1 else 0
    have e : ∀ i j : ℕ, bit (code (fun v => S (proj v)) (pos 0 i j)) c
        = f ((i : ZMod m) + ((cell c).1 : ZMod m)) ((j : ZMod n) + ((cell c).2 : ZMod n)) := by
      intro i j
      rw [bit_code _ _ c hc]
      have : proj (m := m) (n := n) (pos 0 i j + cell c)
          = ((i : ZMod m) + ((cell c).1 : ZMod m), (j : ZMod n) + ((cell c).2 : ZMod n)) := by
        simp [proj, pos]
      simp only [this, f]
      cases S _ <;> simp
    simp only [e]
    have inner : ∀ x : ZMod m, ∑ j ∈ range (k * n), f x ((j : ZMod n) + ((cell c).2 : ZMod n))
        = k * ∑ y, f x y := fun x => sum_periods (f x) _ k
    simp only [inner]
    rw [sum_periods (fun x => k * ∑ y, f x y), ← mul_sum, ← Fintype.sum_prod_type', hD,
      card_filter]
    ring
  have total : ∑ i ∈ range (k * m), ∑ j ∈ range (k * n),
      load (code (fun v => S (proj v)) (pos 0 i j)) = 6 * (k * k * D) := by
    simp only [load, sum6, sum5, sum_add_distrib]
    rw [cellsum 4 (by omega), cellsum 5 (by omega), cellsum 6 (by omega), cellsum 9 (by omega),
      cellsum 10 (by omega), cellsum 11 (by omega)]
    ring
  have le := sum_load_le _ (condI_lift S c1) (condII_lift hm hn S c1 c2) 0 (k * m) (k * n)
  have cast : ∑ i ∈ range (k * m), ∑ j ∈ range (k * n),
      (load (code (fun v => S (proj v)) (pos 0 i j)) : ℤ) = ((6 * (k * k * D) : ℕ) : ℤ) := by
    rw [← total]; simp only [Nat.cast_sum]
  rw [cast] at le
  have le' : 6 * (k * k * D) ≤ 2 * (k * m) * (k * n) + 2 * (k * m) + 2 * (k * n) := by
    exact_mod_cast le
  have h6 : 6 * D ≤ 2 * (m * n) + 1 := by
    by_contra hc
    have : k * k * (2 * (m * n) + 2) ≤ k * k * (6 * D) := Nat.mul_le_mul_left _ (by omega)
    have small : k * (m + n) < k * k := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
    nlinarith
  nlinarith

/-- the hypotheses can be satisfied (here `m = 3`, `n = 4`, all vertices are detectors) -/
example : CondI' (m := 3) (n := 4) (fun _ => true) ∧ CondII' (m := 3) (n := 4) (fun _ => true) := by
  unfold CondI' CondII'
  decide

end Torus
end ErrLD

#print axioms ErrLD.Torus.torus_lower_bound
