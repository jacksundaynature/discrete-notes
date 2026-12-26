import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Lemma1
import Torus

/-! # Theorem 2: the torus `C_m □ C_n` -/

namespace ErrLD
namespace Torus

open Finset
open scoped symmDiff

variable {m n : ℕ}

def torusGraph (m n : ℕ) : SimpleGraph (ZMod m × ZMod n) where
  Adj u w := u ≠ w ∧ w ∈ N' u
  symm := by
    refine ⟨fun u w h => ⟨h.1.symm, ?_⟩⟩
    have h2 := h.2
    simp only [N', mem_insert, mem_singleton, Prod.ext_iff] at h2 ⊢
    rcases h2 with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
    · exact Or.inr (Or.inl ⟨by rw [a]; ring, b.symm⟩)
    · exact Or.inl ⟨by rw [a]; ring, b.symm⟩
    · exact Or.inr (Or.inr (Or.inr ⟨a.symm, by rw [b]; ring⟩))
    · exact Or.inr (Or.inr (Or.inl ⟨a.symm, by rw [b]; ring⟩))
  loopless := ⟨fun _ h => h.1 rfl⟩

instance : DecidableRel (torusGraph m n).Adj := fun u w =>
  inferInstanceAs (Decidable (u ≠ w ∧ w ∈ N' u))

/-- the graph above is the box product of the two cycles -/
lemma torusGraph_eq (a b : ℕ) :
    torusGraph (a + 3) (b + 3)
      = (SimpleGraph.cycleGraph (a + 3)).boxProd (SimpleGraph.cycleGraph (b + 3)) := by
  ext u w
  have key : ∀ {k : ℕ} (x y : ZMod (k + 3)),
      (SimpleGraph.cycleGraph (k + 3)).Adj x y ↔ (y = x + 1 ∨ y = x - 1) := by
    intro k x y
    have h : (SimpleGraph.cycleGraph (k + 3)).Adj x y ↔ x - y = 1 ∨ y - x = 1 :=
      SimpleGraph.cycleGraph_adj
    rw [h, or_comm, sub_eq_iff_eq_add', sub_eq_iff_eq_add]
    exact or_congr Iff.rfl ⟨fun e => by rw [e]; ring, fun e => by rw [e]; ring⟩
  have one : ∀ k : ℕ, (1 : ZMod (k + 3)) ≠ 0 := by
    intro k h
    have : Fact (1 < k + 3) := ⟨by omega⟩
    exact one_ne_zero h
  refine Iff.trans ?_ (or_congr (and_congr_left' (key u.1 w.1).symm)
    (and_congr_left' (key u.2 w.2).symm))
  change (u ≠ w ∧ w ∈ N' u) ↔ _
  simp only [N', mem_insert, mem_singleton, Prod.ext_iff]
  constructor
  · rintro ⟨_, ⟨p, q⟩ | ⟨p, q⟩ | ⟨p, q⟩ | ⟨p, q⟩⟩
    exacts [Or.inl ⟨Or.inl p, q.symm⟩, Or.inl ⟨Or.inr p, q.symm⟩,
      Or.inr ⟨Or.inl q, p.symm⟩, Or.inr ⟨Or.inr q, p.symm⟩]
  · rintro (⟨p | p, q⟩ | ⟨q | q, p⟩)
    · refine ⟨fun h => one a ?_, Or.inl ⟨p, q.symm⟩⟩
      rw [← congrArg Prod.fst h] at p; exact left_eq_add.1 p
    · refine ⟨fun h => one a ?_, Or.inr (Or.inl ⟨p, q.symm⟩)⟩
      rw [← congrArg Prod.fst h] at p; exact sub_eq_self.1 p.symm
    · refine ⟨fun h => one b ?_, Or.inr (Or.inr (Or.inl ⟨p.symm, q⟩))⟩
      rw [← congrArg Prod.snd h] at q; exact left_eq_add.1 q
    · refine ⟨fun h => one b ?_, Or.inr (Or.inr (Or.inr ⟨p.symm, q⟩))⟩
      rw [← congrArg Prod.snd h] at q; exact sub_eq_self.1 q.symm

lemma neighbor_eq [NeZero m] [NeZero n] (hm : 3 ≤ m) (hn : 3 ≤ n) (v : ZMod m × ZMod n) :
    (torusGraph m n).neighborFinset v = N' v := by
  ext w
  rw [SimpleGraph.mem_neighborFinset]
  refine ⟨fun h => h.2, fun h => ⟨fun e => ?_, h⟩⟩
  subst e
  have : Fact (1 < m) := ⟨by omega⟩
  have : Fact (1 < n) := ⟨by omega⟩
  simp [N', Prod.ext_iff, eq_sub_iff_add_eq] at h

/-- Lemma 1 on the torus -/
theorem torus_correcting_iff [NeZero m] [NeZero n] (hm : 3 ≤ m) (hn : 3 ≤ n)
    (S : ZMod m × ZMod n → Bool) :
    Graph.Correcting (torusGraph m n) S ↔ CondI' S ∧ CondII' S := by
  rw [Graph.correcting_iff]
  unfold Graph.CondI Graph.CondII CondI' CondII'
  simp only [neighbor_eq hm hn]
  exact Iff.rfl

/-! ## The diagonal set when `3` divides `m` and `n` -/

/-- the set on `C_3 □ C_3` -/
def S0 (x : ZMod 3 × ZMod 3) : Bool := decide (x.1 - x.2 ≠ 2)

lemma S0_condI : CondI' S0 := by
  unfold CondI'; decide

lemma S0_condII : CondII' S0 := by
  unfold CondII'; decide +kernel

def rho (hm : 3 ∣ m) (hn : 3 ∣ n) (x : ZMod m × ZMod n) : ZMod 3 × ZMod 3 :=
  (ZMod.castHom hm (ZMod 3) x.1, ZMod.castHom hn (ZMod 3) x.2)

def diagT (hm : 3 ∣ m) (hn : 3 ∣ n) (x : ZMod m × ZMod n) : Bool := S0 (rho hm hn x)

lemma N_rho (hm : 3 ∣ m) (hn : 3 ∣ n) (v : ZMod m × ZMod n) :
    (N' v).image (rho hm hn) = N' (rho hm hn v) := by
  simp only [N', rho, image_insert, image_singleton, map_add, map_sub, map_one]

lemma det_rho (hm : 3 ∣ m) (hn : 3 ∣ n) (s : Finset (ZMod m × ZMod n)) :
    det' S0 (s.image (rho hm hn)) = (det' (diagT hm hn) s).image (rho hm hn) := by
  unfold det'
  rw [filter_image]
  rfl

lemma diagT_condI (hm : 3 ∣ m) (hn : 3 ∣ n) : CondI' (diagT hm hn) := by
  intro v
  have e : insert (rho hm hn v) (N' (rho hm hn v)) = (insert v (N' v)).image (rho hm hn) := by
    rw [image_insert, N_rho]
  have := S0_condI (rho hm hn v)
  rw [e, det_rho] at this
  exact this.trans card_image_le

/-- the four steps and the empty step -/
def offs : Finset (ℤ × ℤ) := {(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)}

lemma offs_sep : ∀ a ∈ offs, ∀ b ∈ offs,
    ((a.1 : ZMod 3), (a.2 : ZMod 3)) = ((b.1 : ZMod 3), (b.2 : ZMod 3)) → a = b := by
  decide

lemma mem_cl (v w : ZMod m × ZMod n) (h : w ∈ insert v (N' v)) :
    ∃ d ∈ offs, w = (v.1 + (d.1 : ZMod m), v.2 + (d.2 : ZMod n)) := by
  simp only [N', mem_insert, mem_singleton] at h
  rcases h with h | h | h | h | h <;> subst h
  · exact ⟨(0, 0), by decide, by simp⟩
  · exact ⟨(1, 0), by decide, by simp⟩
  · exact ⟨(-1, 0), by decide, by simp [sub_eq_add_neg]⟩
  · exact ⟨(0, 1), by decide, by simp⟩
  · exact ⟨(0, -1), by decide, by simp [sub_eq_add_neg]⟩

/-- different vertices of the same class mod 3 have disjoint closed neighbourhoods -/
lemma disjoint_cl (hm : 3 ∣ m) (hn : 3 ∣ n) (u v : ZMod m × ZMod n)
    (h : rho hm hn u = rho hm hn v) (w : ZMod m × ZMod n)
    (hu : w ∈ insert u (N' u)) (hv : w ∈ insert v (N' v)) : u = v := by
  obtain ⟨a, ha, ea⟩ := mem_cl u w hu
  obtain ⟨b, hb, eb⟩ := mem_cl v w hv
  have e := ea.symm.trans eb
  have r := congrArg (rho hm hn) e
  simp only [rho, map_add, map_intCast, Prod.mk.injEq] at r h
  rw [h.1, h.2] at r
  have ab : a = b := offs_sep a ha b hb (Prod.ext (add_left_cancel r.1) (add_left_cancel r.2))
  subst ab
  rw [Prod.ext_iff] at e
  exact Prod.ext (add_right_cancel e.1) (add_right_cancel e.2)

lemma sub_sep (hm : 3 ∣ m) (hn : 3 ∣ n) (u v : ZMod m × ZMod n) :
    {rho hm hn u, rho hm hn v}
        ∪ ((N' (rho hm hn u) ∆ N' (rho hm hn v)) \ {rho hm hn u, rho hm hn v})
      ⊆ ({u, v} ∪ ((N' u ∆ N' v) \ {u, v})).image (rho hm hn) := by
  set f := rho hm hn with hf
  intro w hw
  rw [mem_image]
  rcases mem_union.1 hw with hw | hw
  · rcases mem_insert.1 hw with rfl | hw
    · exact ⟨u, mem_union_left _ (mem_insert_self _ _), rfl⟩
    · rw [mem_singleton] at hw
      exact ⟨v, mem_union_left _ (mem_insert_of_mem (mem_singleton_self _)), by rw [hw]⟩
  · obtain ⟨hs, hnot⟩ := mem_sdiff.1 hw
    have lift : ∀ a b : ZMod m × ZMod n, w ∈ N' (f a) → w ∉ N' (f b) →
        ∃ z, z ∈ N' a ∧ z ∉ N' b ∧ f z = w := by
      intro a b ha hb
      rw [hf, ← N_rho, mem_image] at ha
      obtain ⟨z, hz, rfl⟩ := ha
      exact ⟨z, hz, fun c => hb (by rw [hf, ← N_rho]; exact mem_image_of_mem _ c), rfl⟩
    have nuv : ∀ z, f z = w → z ∉ ({u, v} : Finset (ZMod m × ZMod n)) := by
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

lemma card_sep' (S : ZMod m × ZMod n → Bool) (u v : ZMod m × ZMod n) :
    (det' S ({u, v} ∪ ((N' u ∆ N' v) \ {u, v}))).card
      = (det' S {u, v}).card + ((det' S (N' u) ∆ det' S (N' v)) \ {u, v}).card := by
  have hd : Disjoint (det' S {u, v}) ((det' S (N' u) ∆ det' S (N' v)) \ {u, v}) := by
    rw [disjoint_left]
    intro w hw hw2
    exact (mem_sdiff.1 hw2).2 (mem_filter.1 hw).1
  have e : det' S ({u, v} ∪ ((N' u ∆ N' v) \ {u, v}))
      = det' S {u, v} ∪ ((det' S (N' u) ∆ det' S (N' v)) \ {u, v}) := by
    ext w
    simp only [det', mem_filter, mem_union, mem_sdiff, mem_symmDiff]
    tauto
  rw [e, card_union_of_disjoint hd]

lemma diagT_condII (hm : 3 ∣ m) (hn : 3 ∣ n) : CondII' (diagT hm hn) := by
  intro u v huv
  suffices 3 ≤ (det' (diagT hm hn) ({u, v} ∪ ((N' u ∆ N' v) \ {u, v}))).card by
    rw [card_sep'] at this
    omega
  by_cases h : rho hm hn u = rho hm hn v
  · refine (diagT_condI hm hn u).trans (card_le_card (filter_subset_filter _ ?_))
    intro w hw
    have hv : w ∉ insert v (N' v) := fun c => huv (disjoint_cl hm hn u v h w hw c)
    rw [mem_insert, not_or] at hv
    rcases mem_insert.1 hw with e | hw
    · exact mem_union_left _ (by rw [e]; exact mem_insert_self _ _)
    · by_cases hu : w = u
      · exact mem_union_left _ (by rw [hu]; exact mem_insert_self _ _)
      refine mem_union_right _ (mem_sdiff.2 ⟨mem_symmDiff.2 (Or.inl ⟨hw, hv.2⟩), ?_⟩)
      rw [mem_insert, mem_singleton, not_or]
      exact ⟨hu, hv.1⟩
  have key : 3 ≤ (det' S0 ({rho hm hn u, rho hm hn v}
      ∪ ((N' (rho hm hn u) ∆ N' (rho hm hn v)) \ {rho hm hn u, rho hm hn v}))).card := by
    rw [card_sep']
    have := S0_condII _ _ h
    omega
  have sub := filter_subset_filter (fun w => S0 w = true) (sub_sep hm hn u v)
  have := key.trans (card_le_card sub)
  change 3 ≤ (det' S0 (_ : Finset _)).card at this
  rw [det_rho] at this
  exact this.trans card_image_le

/-- exactly two thirds of the vertices are detectors -/
lemma diagT_count [NeZero m] [NeZero n] (hm : 3 ∣ m) (hn : 3 ∣ n) :
    3 * (det' (diagT hm hn) univ).card = 2 * m * n := by
  let c : ZMod m × ZMod n → ZMod 3 := fun x => (rho hm hn x).1 - (rho hm hn x).2
  let A : ZMod 3 → Finset (ZMod m × ZMod n) := fun k => univ.filter (fun x => c x = k)
  have shift : ∀ k, (A (k + 1)).card = (A k).card := by
    intro k
    refine (card_equiv (Equiv.addRight ((1, 0) : ZMod m × ZMod n)) (fun x => ?_)).symm
    have : c (x + (1, 0)) = c x + 1 := by
      simp only [c, rho, Prod.fst_add, Prod.snd_add, add_zero, map_add, map_one]
      ring
    simp only [A, mem_filter, mem_univ, true_and, Equiv.coe_addRight, this, add_left_inj]
  have h1 : (A 1).card = (A 0).card := by simpa using shift 0
  have h2 : (A 2).card = (A 0).card := by
    have : (1 : ZMod 3) + 1 = 2 := by decide
    rw [← this, shift, h1]
  have total : ∑ k : ZMod 3, (A k).card = m * n := by
    rw [← card_eq_sum_card_fiberwise (f := c) (t := univ) (fun _ _ => mem_univ _),
      card_univ, Fintype.card_prod, ZMod.card, ZMod.card]
  have det2 : (det' (diagT hm hn) univ).card + (A 2).card = m * n := by
    have := card_filter_add_card_filter_not (s := (univ : Finset (ZMod m × ZMod n)))
      (fun x => c x ≠ 2)
    simp only [not_not, card_univ, Fintype.card_prod, ZMod.card] at this
    rw [← this]
    congr 2
    apply filter_congr
    intro x _
    simp [diagT, S0, c]
  have three : ∑ k : ZMod 3, (A k).card = (A 0).card + (A 1).card + (A 2).card :=
    Fin.sum_univ_three (fun k : Fin 3 => (A k).card)
  rw [three] at total
  rw [mul_assoc]
  omega

/-- **Theorem 2** (both parts) for the definition by reports -/
theorem torus_theorem [NeZero m] [NeZero n] (hm : 3 ≤ m) (hn : 3 ≤ n) :
    (∀ S, Graph.Correcting (torusGraph m n) S → 2 * m * n ≤ 3 * (det' S univ).card) ∧
    (3 ∣ m → 3 ∣ n → ∃ S, Graph.Correcting (torusGraph m n) S ∧
      3 * (det' S univ).card = 2 * m * n) := by
  refine ⟨fun S h => ?_, fun dm dn => ⟨diagT dm dn, ?_, diagT_count dm dn⟩⟩
  · obtain ⟨c1, c2⟩ := (torus_correcting_iff hm hn S).1 h
    exact torus_lower_bound hm hn S c1 c2
  · exact (torus_correcting_iff hm hn _).2 ⟨diagT_condI dm dn, diagT_condII dm dn⟩

/-- the minimum is exactly `2mn/3` when `3` divides `m` and `n` -/
theorem torus_minimum [NeZero m] [NeZero n] (hm : 3 ≤ m) (hn : 3 ≤ n) (dm : 3 ∣ m) (dn : 3 ∣ n) :
    IsLeast {k | ∃ S, Graph.Correcting (torusGraph m n) S ∧ (det' S univ).card = k}
      (2 * m * n / 3) := by
  obtain ⟨low, up⟩ := torus_theorem hm hn
  obtain ⟨S, h, e⟩ := up dm dn
  refine ⟨⟨S, h, by omega⟩, ?_⟩
  rintro k ⟨T, hT, rfl⟩
  have := low T hT
  omega

end Torus
end ErrLD

#print axioms ErrLD.Torus.torusGraph_eq
#print axioms ErrLD.Torus.torus_theorem
#print axioms ErrLD.Torus.torus_minimum
