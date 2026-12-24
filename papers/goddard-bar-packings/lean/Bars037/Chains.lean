import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Tactic

/-!
# The graph of the long sides (AMR-2026-037, Section 3, Lemma 2)

Here `V` is the set of long sides, `X` the set of contacts, and `s x` the set of the long sides on which the contact `x` lies.
Each contact lies on at most two long sides, and each long side has a contact.
-/

namespace Bars037

open Finset Classical

section
variable {V X : Type*} [Fintype V] [Fintype X] (s : X → Finset V)

/-- The graph `Γ`: two long sides are joined if a contact lies on both. -/
def Gam : SimpleGraph V where
  Adj u v := u ≠ v ∧ ∃ x, u ∈ s x ∧ v ∈ s x
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.imp fun _ h => h.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The weight of an edge: the number of contacts that lie on both ends of it. -/
noncomputable def wt (e : Sym2 V) : ℕ := (univ.filter fun x => ∀ v, v ∈ s x ↔ v ∈ e).card

/-- The number of ends that touch the long side: contacts that lie on it and on no other long side. -/
noncomputable def ends (v : V) : ℕ := (univ.filter fun x => s x = {v}).card

variable {s}

/-- The edges of a component. -/
noncomputable def edgesOf (K : (Gam s).ConnectedComponent) : Finset (Sym2 V) := univ.filter fun e => e ∈ (Gam s).edgeSet ∧ ∀ v ∈ e, v ∈ K.supp

/-- The vertices of a component. -/
noncomputable def vertsOf (K : (Gam s).ConnectedComponent) : Finset V := univ.filter fun v => (Gam s).connectedComponentMk v = K

/-- `c(K)`: the sum of the weights of the edges plus the number of ends that touch the long sides of `K`. -/
noncomputable def cK (K : (Gam s).ConnectedComponent) : ℕ := ∑ e ∈ edgesOf K, wt s e + ∑ v ∈ vertsOf K, ends s v

/-- `v(K)`. -/
noncomputable def vK (K : (Gam s).ConnectedComponent) : ℕ := (vertsOf K).card

omit [Fintype X] in
theorem mem_vertsOf {K : (Gam s).ConnectedComponent} {v : V} : v ∈ vertsOf K ↔ v ∈ K.supp := by
  simp [vertsOf, SimpleGraph.ConnectedComponent.mem_supp_iff]

omit [Fintype X] in
theorem card_edgesOf (K : (Gam s).ConnectedComponent) : (edgesOf K).card = Nat.card K.toSimpleGraph.edgeSet := by
  have h : edgesOf K = K.toSimpleGraph.edgeFinset.image (Sym2.map Subtype.val) := by
    ext e
    induction e with | _ u v
    simp only [edgesOf, mem_filter, mem_univ, true_and, mem_image, SimpleGraph.mem_edgeFinset]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨s(⟨u, h2 u (Sym2.mem_mk_left _ _)⟩, ⟨v, h2 v (Sym2.mem_mk_right _ _)⟩), h1, rfl⟩
    · rintro ⟨e', h1, h2⟩
      induction e' with | _ u' v'
      rw [← h2]
      refine ⟨h1, fun w hw => ?_⟩
      rcases Sym2.mem_iff.1 hw with rfl | rfl
      · exact u'.2
      · exact v'.2
  rw [h, card_image_of_injective _ (Sym2.map.injective Subtype.val_injective), Nat.card_eq_fintype_card, SimpleGraph.edgeFinset_card]

omit [Fintype X] in
theorem vK_eq (K : (Gam s).ConnectedComponent) : vK K = Nat.card K := by
  rw [Nat.card_eq_fintype_card]
  refine (Fintype.card_of_subtype _ fun v => ?_).symm
  exact mem_vertsOf

variable (h2 : ∀ x, (s x).card ≤ 2)
include h2

omit [Fintype V] [Fintype X] in
theorem pair_eq {x : X} {u v : V} (hne : u ≠ v) (hu : u ∈ s x) (hv : v ∈ s x) : s x = {u, v} :=
  (eq_of_subset_of_card_le (by intro w; simp only [mem_insert, mem_singleton]; rintro (rfl | rfl) <;> assumption)
    (by rw [card_pair hne]; exact h2 x)).symm

theorem wt_pos {e : Sym2 V} (he : e ∈ (Gam s).edgeSet) : 1 ≤ wt s e := by
  induction e with | _ u v
  obtain ⟨hne, x, hu, hv⟩ := he
  refine card_pos.2 ⟨x, mem_filter.2 ⟨mem_univ _, fun w => ?_⟩⟩
  rw [pair_eq h2 hne hu hv]; simp

variable (hc : ∀ v, ∃ x, v ∈ s x)
include hc

/-- **Lemma 2 of AMR-2026-037**: `c(K) ≥ v(K) - 1`. -/
theorem lemma2 (K : (Gam s).ConnectedComponent) : vK K ≤ cK K + 1 ∧
    (vK K = cK K + 1 ↔ K.toSimpleGraph.IsTree ∧ 2 ≤ vK K ∧ (∀ e ∈ edgesOf K, wt s e = 1) ∧ ∀ v ∈ K.supp, ends s v = 0) := by
  have hw : (edgesOf K).card ≤ ∑ e ∈ edgesOf K, wt s e := by
    rw [card_eq_sum_ones]; exact sum_le_sum fun e he => wt_pos h2 (mem_filter.1 he).2.1
  have hv : vK K ≤ (edgesOf K).card + 1 := by
    rw [vK_eq, card_edgesOf]; exact K.connected_toSimpleGraph.card_vert_le_card_edgeSet_add_one
  have htree : K.toSimpleGraph.IsTree ↔ (edgesOf K).card + 1 = vK K := by
    rw [SimpleGraph.isTree_iff_connected_and_card, vK_eq, card_edgesOf]; exact and_iff_right K.connected_toSimpleGraph
  have hone : vK K < 2 → vK K ≤ cK K := fun hlt => by
    obtain ⟨v, hvK⟩ := K.nonempty_supp
    obtain ⟨x, hx⟩ := hc v
    have hs : s x = {v} := by
      refine eq_singleton_iff_unique_mem.2 ⟨hx, fun u hu => ?_⟩
      by_contra hne
      have hadj : (Gam s).Adj v u := ⟨fun h => hne h.symm, x, hx, hu⟩
      have huK : u ∈ K.supp := by
        rw [SimpleGraph.ConnectedComponent.mem_supp_iff] at hvK ⊢
        rw [← hvK]; exact (SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj hadj).symm
      have : 1 < (vertsOf K).card := one_lt_card.2 ⟨u, mem_vertsOf.2 huK, v, mem_vertsOf.2 hvK, hne⟩
      exact absurd hlt (by unfold vK; omega)
    have h3 : 1 ≤ ends s v := card_pos.2 ⟨x, mem_filter.2 ⟨mem_univ _, hs⟩⟩
    have h4 : ends s v ≤ ∑ v ∈ vertsOf K, ends s v := single_le_sum (fun _ _ => Nat.zero_le _) (mem_vertsOf.2 hvK)
    unfold cK; omega
  refine ⟨by unfold cK; omega, fun h => ?_, fun ⟨h3, h4, h5, h6⟩ => ?_⟩
  · have h3 : 2 ≤ vK K := by by_contra hlt; have := hone (by omega); omega
    unfold cK at h
    have h4 : ∑ e ∈ edgesOf K, wt s e = (edgesOf K).card := by omega
    have h5 : ∑ v ∈ vertsOf K, ends s v = 0 := by omega
    refine ⟨htree.2 (by omega), h3, ?_, fun v hvK => sum_eq_zero_iff.1 h5 v (mem_vertsOf.2 hvK)⟩
    rw [card_eq_sum_ones] at h4
    exact fun e he => ((sum_eq_sum_iff_of_le fun e he => wt_pos h2 (mem_filter.1 he).2.1).1 h4.symm e he).symm
  · unfold cK
    rw [sum_congr rfl h5, sum_eq_zero fun v hv => h6 v (mem_vertsOf.1 hv), ← card_eq_sum_ones]
    exact (htree.1 h3).symm

omit hc

/-- The contacts, counted by the components: `c = ∑ c(K) + ε`. -/
theorem sum_cK : ∑ K, cK (s := s) K + (univ.filter fun x => s x = ∅).card = Fintype.card X := by
  have a1 : ∑ K : (Gam s).ConnectedComponent, ∑ v ∈ vertsOf K, ends s v = (univ.filter fun x => (s x).card = 1).card := by
    have h : ∑ K : (Gam s).ConnectedComponent, ∑ v ∈ vertsOf K, ends s v = ∑ v, ends s v := by
      unfold vertsOf; convert sum_fiberwise univ (Gam s).connectedComponentMk (ends s)
    rw [h]
    simp only [ends, card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun x _ => ?_
    split_ifs with h
    · obtain ⟨v, hv⟩ := card_eq_one.1 h
      rw [sum_eq_single_of_mem v (mem_univ _) fun u _ hu => if_neg fun h' => hu (singleton_injective (h'.symm.trans hv))]
      exact if_pos hv
    · exact sum_eq_zero fun v _ => if_neg fun h' => h (by rw [h', card_singleton])
  have a2 : ∑ K : (Gam s).ConnectedComponent, ∑ e ∈ edgesOf K, wt s e = (univ.filter fun x => (s x).card = 2).card := by
    rw [sum_comm' (t' := univ.filter fun e => e ∈ (Gam s).edgeSet) (s' := fun e => univ.filter fun K => e ∈ edgesOf K)
      (by intro K e; simp only [mem_univ, true_and, mem_filter, edgesOf]; tauto)]
    have : ∀ e ∈ univ.filter (fun e => e ∈ (Gam s).edgeSet), ∑ K ∈ univ.filter (fun K : (Gam s).ConnectedComponent => e ∈ edgesOf K), wt s e = wt s e := by
      intro e he
      rw [mem_filter] at he
      induction e with | _ u v
      have hadj : (Gam s).Adj u v := he.2
      rw [show univ.filter (fun K : (Gam s).ConnectedComponent => s(u, v) ∈ edgesOf K) = {(Gam s).connectedComponentMk u} from ?_, sum_singleton]
      ext K
      simp only [mem_filter, mem_univ, true_and, edgesOf, mem_singleton, SimpleGraph.ConnectedComponent.mem_supp_iff, Sym2.mem_iff,
        forall_eq_or_imp, forall_eq]
      constructor
      · exact fun h => h.2.1.symm
      · rintro rfl
        exact ⟨hadj, rfl, (SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj hadj).symm⟩
    rw [sum_congr rfl this]
    change ∑ e ∈ univ.filter (fun e => e ∈ (Gam s).edgeSet), wt s e = _
    simp only [wt, card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun x _ => ?_
    split_ifs with h
    · obtain ⟨u, v, hne, hv⟩ := card_eq_two.1 h
      have hu' : u ∈ s x := by rw [hv]; simp
      have hv' : v ∈ s x := by rw [hv]; simp
      rw [sum_eq_single_of_mem s(u, v) (mem_filter.2 ⟨mem_univ _, hne, x, hu', hv'⟩) fun e _ hne' => if_neg fun h' => hne' ?_]
      · exact if_pos fun w => by rw [hv]; simp
      · exact Sym2.ext fun w => by rw [← h' w, hv]; simp
    · refine sum_eq_zero fun e he => if_neg fun h' => h ?_
      rw [mem_filter] at he
      induction e with | _ u v
      rw [pair_eq h2 he.2.1 ((h' u).2 (Sym2.mem_mk_left _ _)) ((h' v).2 (Sym2.mem_mk_right _ _)), card_pair he.2.1]
  simp only [cK, sum_add_distrib, a1, a2]
  simp only [card_filter]
  rw [← sum_add_distrib, ← sum_add_distrib, ← card_univ, card_eq_sum_ones]
  refine sum_congr rfl fun x _ => ?_
  have := h2 x
  have h0 : s x = ∅ ↔ (s x).card = 0 := card_eq_zero.symm
  simp only [h0]
  split_ifs <;> omega

omit h2

omit [Fintype X] in
/-- `∑ v(K)` is the number of long sides. -/
theorem sum_vK : ∑ K, vK (s := s) K = Fintype.card V := by
  unfold vK vertsOf
  rw [← card_univ, card_eq_sum_card_fiberwise (f := (Gam s).connectedComponentMk) (t := univ) fun _ _ => mem_univ _]

end

end Bars037

#print axioms Bars037.lemma2
#print axioms Bars037.sum_cK
