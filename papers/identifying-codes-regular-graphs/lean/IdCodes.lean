import Mathlib

/-!
# Identifying codes and locating-dominating sets in regular graphs: the lower bounds

For a `d`-regular graph with `n` vertices and a code `S` of size `s`:

* identifying codes: `w(s, n) ≤ (d + 1) s` and `w(s, n - 1) ≤ D s`, where `D = n - 1 - d`;
  for `D = 0` and `n ≥ 2` there is no identifying code;
* locating-dominating sets: `w(s, n - s) ≤ d s`, `n - s ≤ 2^s - 1` and
  `w(s, n - s - 1) ≤ D s`; and if `n - s = 2^s - 1` and `s ≥ 2`, then `d s` and `(D + 1) s` are
  even.

Here `w(s, m)` is the minimum of `|A_1| + … + |A_m|` over `m` distinct nonempty subsets of a set
with `s` elements (`∞` if there are none). Both conditions are proved for every `d`; the note
uses the first one in the sparse case `2d ≤ n - 1` and the second one in the dense case.
-/

open Finset

namespace IdCodes

/-! ### The function `w` -/

/-- `w(s, m)`: the minimum total size of `m` distinct nonempty subsets of a set with `s`
elements; `⊤` (= `∞`) if `m > 2^s - 1`. -/
noncomputable def w (s m : ℕ) : ℕ∞ :=
  sInf ((fun 𝒜 : Finset (Finset (Fin s)) => ((∑ A ∈ 𝒜, A.card : ℕ) : ℕ∞)) ''
    {𝒜 | 𝒜.card = m ∧ ∅ ∉ 𝒜})

/-- Any family of distinct nonempty subsets of a set `X` gives an upper bound for `w`. -/
lemma w_le_family {α : Type*} [DecidableEq α] (X : Finset α) (𝒜 : Finset (Finset α))
    (hsub : ∀ A ∈ 𝒜, A ⊆ X) (hne : ∅ ∉ 𝒜) :
    w X.card 𝒜.card ≤ ((∑ A ∈ 𝒜, A.card : ℕ) : ℕ∞) := by
  let e := X.equivFin
  let φ : Finset α → Finset (Fin X.card) := fun A => (A.subtype (· ∈ X)).map e.toEmbedding
  have hcard : ∀ A ∈ 𝒜, (φ A).card = A.card := by
    intro A hA
    simp only [φ, card_map, card_subtype]
    rw [filter_true_of_mem (fun x hx => hsub A hA hx)]
  have hinj : Set.InjOn φ 𝒜 := by
    intro A hA B hB h
    simp only [φ, map_inj] at h
    ext a
    by_cases ha : a ∈ X
    · have := congrArg (fun t => (⟨a, ha⟩ : {x // x ∈ X}) ∈ t) h
      simpa [mem_subtype] using this
    · exact ⟨fun h' => absurd (hsub A hA h') ha, fun h' => absurd (hsub B hB h') ha⟩
  apply sInf_le
  refine ⟨𝒜.image φ, ⟨card_image_of_injOn hinj, fun h => ?_⟩, ?_⟩
  · obtain ⟨A, hA, hA0⟩ := mem_image.mp h
    have := hcard A hA
    rw [hA0, card_empty] at this
    rw [card_eq_zero.mp this.symm] at hA
    exact hne hA
  · show ((∑ A ∈ 𝒜.image φ, A.card : ℕ) : ℕ∞) = _
    rw [sum_image hinj]
    exact_mod_cast sum_congr rfl hcard

/-- The same with the empty set allowed in the family: drop it. -/
lemma w_le_family' {α : Type*} [DecidableEq α] (X : Finset α) (𝒜 : Finset (Finset α))
    (hsub : ∀ A ∈ 𝒜, A ⊆ X) :
    w X.card (𝒜.card - 1) ≤ ((∑ A ∈ 𝒜, A.card : ℕ) : ℕ∞) := by
  obtain ⟨𝒰, h𝒰, hc⟩ := exists_subset_card_eq (pred_card_le_card_erase (s := 𝒜) (a := ∅))
  have h1 := w_le_family X 𝒰 (fun A hA => hsub A (mem_of_mem_erase (h𝒰 hA)))
    (fun h => (mem_erase.mp (h𝒰 h)).1 rfl)
  rw [hc] at h1
  refine h1.trans ?_
  exact_mod_cast sum_le_sum_of_subset (h𝒰.trans (erase_subset _ _))

/-- At most `s` of the sets are singletons, so the total size is at least `2m - s`. -/
lemma two_card_le (s : ℕ) (𝒜 : Finset (Finset (Fin s))) (hne : ∅ ∉ 𝒜) :
    2 * 𝒜.card ≤ ∑ A ∈ 𝒜, A.card + s := by
  have h1 : (𝒜.filter (fun A => A.card = 1)).card ≤ s := by
    calc (𝒜.filter (fun A => A.card = 1)).card
        ≤ ((univ : Finset (Fin s)).image (fun a => ({a} : Finset (Fin s)))).card := by
          apply card_le_card
          intro A hA
          obtain ⟨-, h⟩ := mem_filter.mp hA
          obtain ⟨a, rfl⟩ := card_eq_one.mp h
          exact mem_image.mpr ⟨a, mem_univ _, rfl⟩
      _ ≤ s := card_image_le.trans (by simp)
  have h2 : ∀ A ∈ 𝒜, (if A.card = 1 then 1 else 2) ≤ A.card := by
    intro A hA
    have : A.card ≠ 0 := fun h => by
      rw [card_eq_zero.mp h] at hA
      exact hne hA
    split_ifs <;> omega
  have h3 := sum_le_sum h2
  rw [sum_ite, sum_const, sum_const, smul_eq_mul, smul_eq_mul, mul_one] at h3
  have h4 := card_filter_add_card_filter_not (s := 𝒜) (fun A => A.card = 1)
  omega

/-- `w(s, m) ≥ 2m - s`. -/
lemma w_lower {s m B : ℕ} (h : w s m ≤ B) : 2 * m ≤ B + s := by
  by_contra hc
  have hc' : B + s < 2 * m := by omega
  have h1 : ((B + 1 : ℕ) : ℕ∞) ≤ w s m := by
    apply le_sInf
    rintro _ ⟨𝒜, ⟨h1, h2⟩, rfl⟩
    have := two_card_le s 𝒜 h2
    show ((B + 1 : ℕ) : ℕ∞) ≤ ((∑ A ∈ 𝒜, A.card : ℕ) : ℕ∞)
    exact_mod_cast (show B + 1 ≤ ∑ A ∈ 𝒜, A.card by omega)
  have h2 := h1.trans h
  have : B + 1 ≤ B := by exact_mod_cast h2
  omega

/-- `2 ∑_{A ⊆ X} |A| = |X| 2^|X|`. -/
lemma two_sum_powerset {α : Type*} [DecidableEq α] (X : Finset α) :
    2 * ∑ A ∈ X.powerset, A.card = X.card * 2 ^ X.card := by
  induction X using Finset.induction_on with
  | empty => simp
  | @insert a X ha ih =>
    rw [sum_powerset_insert ha, card_insert_of_notMem ha]
    have : ∑ t ∈ X.powerset, (insert a t).card = ∑ t ∈ X.powerset, (t.card + 1) :=
      sum_congr rfl fun t ht => card_insert_of_notMem (fun h => ha (mem_powerset.mp ht h))
    rw [this, sum_add_distrib, sum_const, card_powerset, smul_eq_mul, mul_one, pow_succ]
    nlinarith [ih]

lemma even_sum_powerset {α : Type*} [DecidableEq α] (X : Finset α) (h2 : 2 ≤ X.card) :
    Even (∑ A ∈ X.powerset, A.card) := by
  have hp := two_sum_powerset X
  obtain ⟨k, hk⟩ : ∃ k, X.card = k + 2 := ⟨X.card - 2, by omega⟩
  rw [hk, pow_add] at hp
  refine ⟨k * 2 ^ k + 2 * 2 ^ k, ?_⟩
  ring_nf at hp ⊢
  omega

/-! ### Graphs -/

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Double counting: in a `k`-regular graph, `∑_v |N(v) ∩ S| = k |S|`. -/
lemma sum_nbhd (H : SimpleGraph V) [DecidableRel H.Adj] {k : ℕ} (hk : H.IsRegularOfDegree k)
    (S : Finset V) : ∑ v, (H.neighborFinset v ∩ S).card = k * S.card := by
  calc ∑ v, (H.neighborFinset v ∩ S).card = ∑ v, ∑ x ∈ S, if H.Adj v x then 1 else 0 := by
        refine sum_congr rfl fun v _ => ?_
        rw [← card_filter]
        congr 1
        ext x
        simp [SimpleGraph.mem_neighborFinset, and_comm]
    _ = ∑ x ∈ S, ∑ v, if H.Adj v x then 1 else 0 := sum_comm
    _ = ∑ x ∈ S, k := by
        refine sum_congr rfl fun x _ => ?_
        rw [← card_filter, ← hk x, ← SimpleGraph.card_neighborFinset_eq_degree]
        congr 1
        ext v
        simp [SimpleGraph.mem_neighborFinset, H.adj_comm]
    _ = k * S.card := by rw [sum_const, smul_eq_mul, mul_comm]

/-- `∑_{x ∈ S} |N(x) ∩ S|` is twice the number of edges inside `S`. -/
lemma even_sum_inner (H : SimpleGraph V) [DecidableRel H.Adj] (S : Finset V) :
    Even (∑ x ∈ S, (H.neighborFinset x ∩ S).card) := by
  classical
  let H' : SimpleGraph V := SimpleGraph.fromRel (fun x y => H.Adj x y ∧ x ∈ S ∧ y ∈ S)
  have hdeg : ∀ v, H'.degree v = if v ∈ S then (H.neighborFinset v ∩ S).card else 0 := by
    intro v
    rw [← SimpleGraph.card_neighborFinset_eq_degree]
    split_ifs with hv
    · congr 1
      ext x
      simp only [H', SimpleGraph.mem_neighborFinset, SimpleGraph.fromRel_adj, mem_inter]
      constructor
      · rintro ⟨-, ⟨h1, -, h2⟩ | ⟨h1, h2, -⟩⟩
        · exact ⟨h1, h2⟩
        · exact ⟨h1.symm, h2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨H.ne_of_adj h1, Or.inl ⟨h1, hv, h2⟩⟩
    · rw [card_eq_zero, eq_empty_iff_forall_notMem]
      intro x hx
      rw [SimpleGraph.mem_neighborFinset, SimpleGraph.fromRel_adj] at hx
      rcases hx.2 with ⟨-, h, -⟩ | ⟨-, -, h⟩ <;> exact hv h
  have := H'.sum_degrees_eq_twice_card_edges
  rw [sum_congr rfl (fun v _ => hdeg v), sum_ite_mem, univ_inter] at this
  rw [this]
  exact even_two_mul _

variable (G : SimpleGraph V) [DecidableRel G.Adj]

/-- The closed neighbourhood `N[v]`. -/
def cnbhd (v : V) : Finset V := insert v (G.neighborFinset v)

/-- An identifying code: the sets `N[v] ∩ S` are nonempty and distinct for all vertices `v`. -/
def IsID (S : Finset V) : Prop :=
  (∀ v, (cnbhd G v ∩ S).Nonempty) ∧ ∀ u v, cnbhd G u ∩ S = cnbhd G v ∩ S → u = v

/-- A locating-dominating set: the sets `N(v) ∩ S` are nonempty and distinct for all `v ∉ S`. -/
def IsLD (S : Finset V) : Prop :=
  (∀ v, v ∉ S → (G.neighborFinset v ∩ S).Nonempty) ∧
    ∀ u v, u ∉ S → v ∉ S → G.neighborFinset u ∩ S = G.neighborFinset v ∩ S → u = v

variable {G}

lemma card_cnbhd_inter (v : V) (S : Finset V) :
    (cnbhd G v ∩ S).card = (G.neighborFinset v ∩ S).card + if v ∈ S then 1 else 0 := by
  unfold cnbhd
  have hv : v ∉ G.neighborFinset v ∩ S := by simp [SimpleGraph.mem_neighborFinset]
  split_ifs with h
  · rw [insert_inter_of_mem h, card_insert_of_notMem hv]
  · rw [insert_inter_of_notMem h, add_zero]

lemma sum_cnbhd {d : ℕ} (hG : G.IsRegularOfDegree d) (S : Finset V) :
    ∑ v, (cnbhd G v ∩ S).card = (d + 1) * S.card := by
  rw [sum_congr rfl (fun v _ => card_cnbhd_inter v S), sum_add_distrib, sum_nbhd G hG S,
    sum_boole]
  simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
  ring

/-- In the complement: `N[v] ∩ S = S \ (N_Γ(v) ∩ S)`. -/
lemma cnbhd_eq_sdiff (v : V) (S : Finset V) :
    cnbhd G v ∩ S = S \ (Gᶜ.neighborFinset v ∩ S) := by
  ext x
  simp only [cnbhd, mem_inter, mem_insert, SimpleGraph.mem_neighborFinset, mem_sdiff,
    SimpleGraph.compl_adj]
  by_cases hx : x = v
  · subst hx; simp
  · have hx' : v ≠ x := Ne.symm hx
    simp only [hx, hx', false_or, ne_eq, not_false_eq_true, true_and]
    tauto

lemma nbhd_eq_sdiff {v : V} {S : Finset V} (hv : v ∉ S) :
    G.neighborFinset v ∩ S = S \ (Gᶜ.neighborFinset v ∩ S) := by
  rw [← cnbhd_eq_sdiff, cnbhd, insert_inter_of_notMem hv]

lemma sdiff_inj {S A B : Finset V} (hA : A ⊆ S) (hB : B ⊆ S) (h : S \ A = S \ B) : A = B := by
  rw [← Finset.sdiff_sdiff_eq_self hA, h, Finset.sdiff_sdiff_eq_self hB]

/-! ### Identifying codes -/

/-- **Lower bound, sparse form.** `w(s, n) ≤ (d + 1) s`. -/
theorem ID_sparse {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsID G S) :
    w S.card (Fintype.card V) ≤ (((d + 1) * S.card : ℕ) : ℕ∞) := by
  have hinj : Set.InjOn (fun v => cnbhd G v ∩ S) (univ : Finset V) :=
    fun u _ v _ h => hS.2 u v h
  have := w_le_family S ((univ : Finset V).image (fun v => cnbhd G v ∩ S))
    (fun A hA => by obtain ⟨v, -, rfl⟩ := mem_image.mp hA; exact inter_subset_right)
    (fun h => by obtain ⟨v, -, hv⟩ := mem_image.mp h; exact (hS.1 v).ne_empty hv)
  rwa [card_image_of_injOn hinj, card_univ, sum_image hinj, sum_cnbhd hG S] at this

/-- **Lower bound, dense form.** `w(s, n - 1) ≤ D s` with `D = n - 1 - d`. -/
theorem ID_dense {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsID G S) :
    w S.card (Fintype.card V - 1) ≤ (((Fintype.card V - 1 - d) * S.card : ℕ) : ℕ∞) := by
  let T := fun v => Gᶜ.neighborFinset v ∩ S
  have hinj : Set.InjOn T (univ : Finset V) := fun u _ v _ h => by
    apply hS.2 u v
    rw [cnbhd_eq_sdiff, cnbhd_eq_sdiff]
    exact congrArg (S \ ·) h
  have := w_le_family' S ((univ : Finset V).image T)
    (fun A hA => by obtain ⟨v, -, rfl⟩ := mem_image.mp hA; exact inter_subset_right)
  rwa [card_image_of_injOn hinj, card_univ, sum_image hinj, sum_nbhd Gᶜ hG.compl S] at this

/-- For `D = 0` (the complete graph) and `n ≥ 2` there is no identifying code. -/
theorem ID_none {d : ℕ} (hG : G.IsRegularOfDegree d) (hD : Fintype.card V - 1 - d = 0)
    (hn : 2 ≤ Fintype.card V) (S : Finset V) : ¬ IsID G S := by
  intro hS
  have hT : ∀ v, Gᶜ.neighborFinset v ∩ S = ∅ := fun v => by
    have h0 : (Gᶜ.neighborFinset v).card = 0 := by
      rw [SimpleGraph.card_neighborFinset_eq_degree, hG.compl v, hD]
    rw [card_eq_zero.mp h0, empty_inter]
  have hsub : Fintype.card V ≤ 1 := by
    apply Fintype.card_le_one_iff.mpr
    intro u v
    apply hS.2 u v
    rw [cnbhd_eq_sdiff, cnbhd_eq_sdiff, hT, hT]
  omega

/-! ### Locating-dominating sets -/

/-- **Lower bound, sparse form.** `w(s, n - s) ≤ d s`. -/
theorem LD_sparse {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsLD G S) :
    w S.card (Fintype.card V - S.card) ≤ ((d * S.card : ℕ) : ℕ∞) := by
  have hinj : Set.InjOn (fun v => G.neighborFinset v ∩ S) (Sᶜ : Finset V) :=
    fun u hu v hv h => hS.2 u v (mem_compl.mp hu) (mem_compl.mp hv) h
  have := w_le_family S ((Sᶜ).image (fun v => G.neighborFinset v ∩ S))
    (fun A hA => by obtain ⟨v, -, rfl⟩ := mem_image.mp hA; exact inter_subset_right)
    (fun h => by
      obtain ⟨v, hv, hv0⟩ := mem_image.mp h
      exact (hS.1 v (mem_compl.mp hv)).ne_empty hv0)
  rw [card_image_of_injOn hinj, card_compl, sum_image hinj] at this
  refine this.trans ?_
  have h2 := sum_le_sum_of_subset (f := fun v => (G.neighborFinset v ∩ S).card)
    (subset_univ (Sᶜ))
  rw [sum_nbhd G hG S] at h2
  exact_mod_cast h2

/-- **Lower bound, dense form.** `n - s ≤ 2^s - 1` and `w(s, n - s - 1) ≤ D s`. -/
theorem LD_dense {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsLD G S) :
    Fintype.card V - S.card ≤ 2 ^ S.card - 1 ∧
    w S.card (Fintype.card V - S.card - 1) ≤
      (((Fintype.card V - 1 - d) * S.card : ℕ) : ℕ∞) := by
  let T := fun v => Gᶜ.neighborFinset v ∩ S
  have hinj : Set.InjOn T (Sᶜ : Finset V) := fun u hu v hv h => by
    apply hS.2 u v (mem_compl.mp hu) (mem_compl.mp hv)
    rw [nbhd_eq_sdiff (mem_compl.mp hu), nbhd_eq_sdiff (mem_compl.mp hv)]
    exact congrArg (S \ ·) h
  have hsub : (Sᶜ).image T ⊆ S.powerset.erase S := by
    intro A hA
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hA
    refine mem_erase.mpr ⟨fun h => ?_, mem_powerset.mpr inter_subset_right⟩
    have := hS.1 v (mem_compl.mp hv)
    rw [nbhd_eq_sdiff (mem_compl.mp hv)] at this
    simp only [T] at h
    rw [h, sdiff_self] at this
    exact not_nonempty_empty this
  constructor
  · have := card_le_card hsub
    rwa [card_image_of_injOn hinj, card_compl, card_erase_of_mem (mem_powerset_self S),
      card_powerset] at this
  · have := w_le_family' S ((Sᶜ).image T)
      (fun A hA => by obtain ⟨v, -, rfl⟩ := mem_image.mp hA; exact inter_subset_right)
    rw [card_image_of_injOn hinj, card_compl, sum_image hinj] at this
    refine this.trans ?_
    have h2 := sum_le_sum_of_subset (f := fun v => (Gᶜ.neighborFinset v ∩ S).card)
      (subset_univ (Sᶜ))
    rw [sum_nbhd Gᶜ hG.compl S] at h2
    exact_mod_cast h2

/-- **The excluded values, sparse case.** If `n - s = 2^s - 1` and `s ≥ 2`, then `d s` is even. -/
theorem LD_excl_sparse {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsLD G S)
    (h2 : 2 ≤ S.card) (hn : Fintype.card V - S.card = 2 ^ S.card - 1) : Even (d * S.card) := by
  have hinj : Set.InjOn (fun v => G.neighborFinset v ∩ S) (Sᶜ : Finset V) :=
    fun u hu v hv h => hS.2 u v (mem_compl.mp hu) (mem_compl.mp hv) h
  have hsub : (Sᶜ).image (fun v => G.neighborFinset v ∩ S) ⊆ S.powerset.erase ∅ := by
    intro A hA
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hA
    exact mem_erase.mpr ⟨(hS.1 v (mem_compl.mp hv)).ne_empty,
      mem_powerset.mpr inter_subset_right⟩
  have heq : (Sᶜ).image (fun v => G.neighborFinset v ∩ S) = S.powerset.erase ∅ := by
    apply eq_of_subset_of_card_le hsub
    rw [card_erase_of_mem (empty_mem_powerset S), card_powerset, card_image_of_injOn hinj,
      card_compl, hn]
  have hsum : ∑ v ∈ Sᶜ, (G.neighborFinset v ∩ S).card = ∑ A ∈ S.powerset, A.card := by
    rw [← sum_image hinj, heq, sum_erase _ card_empty]
  have hsplit := sum_add_sum_compl S (fun v => (G.neighborFinset v ∩ S).card)
  rw [sum_nbhd G hG S, hsum] at hsplit
  rw [← hsplit]
  exact (even_sum_inner G S).add (even_sum_powerset S h2)

/-- **The excluded values, dense case.** If `n - s = 2^s - 1` and `s ≥ 2`, then `(D + 1) s` is
even. -/
theorem LD_excl_dense {d : ℕ} (hG : G.IsRegularOfDegree d) {S : Finset V} (hS : IsLD G S)
    (h2 : 2 ≤ S.card) (hn : Fintype.card V - S.card = 2 ^ S.card - 1) :
    Even ((Fintype.card V - 1 - d + 1) * S.card) := by
  let T := fun v => Gᶜ.neighborFinset v ∩ S
  have hinj : Set.InjOn T (Sᶜ : Finset V) := fun u hu v hv h => by
    apply hS.2 u v (mem_compl.mp hu) (mem_compl.mp hv)
    rw [nbhd_eq_sdiff (mem_compl.mp hu), nbhd_eq_sdiff (mem_compl.mp hv)]
    exact congrArg (S \ ·) h
  have hsub : (Sᶜ).image T ⊆ S.powerset.erase S := by
    intro A hA
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hA
    refine mem_erase.mpr ⟨fun h => ?_, mem_powerset.mpr inter_subset_right⟩
    have := hS.1 v (mem_compl.mp hv)
    rw [nbhd_eq_sdiff (mem_compl.mp hv)] at this
    simp only [T] at h
    rw [h, sdiff_self] at this
    exact not_nonempty_empty this
  have heq : (Sᶜ).image T = S.powerset.erase S := by
    apply eq_of_subset_of_card_le hsub
    rw [card_erase_of_mem (mem_powerset_self S), card_powerset, card_image_of_injOn hinj,
      card_compl, hn]
  have hsum : ∑ v ∈ Sᶜ, (T v).card + S.card = ∑ A ∈ S.powerset, A.card := by
    rw [← sum_image hinj, heq, sum_erase_add _ _ (mem_powerset_self S)]
  have hsplit := sum_add_sum_compl S (fun v => (Gᶜ.neighborFinset v ∩ S).card)
  rw [sum_nbhd Gᶜ hG.compl S] at hsplit
  have : (Fintype.card V - 1 - d + 1) * S.card =
      ∑ x ∈ S, (Gᶜ.neighborFinset x ∩ S).card + ∑ A ∈ S.powerset, A.card := by
    rw [← hsum, add_mul, one_mul, ← hsplit]
    ring
  rw [this]
  exact (even_sum_inner Gᶜ S).add (even_sum_powerset S h2)

end Graph

/-! ### The minima over all `d`-regular graphs with `n` vertices -/

open Classical in
/-- The sizes of identifying codes of `d`-regular graphs with `n` vertices. -/
def IDsizes (d n : ℕ) : Set ℕ :=
  {s | ∃ G : SimpleGraph (Fin n), G.IsRegularOfDegree d ∧ ∃ S : Finset (Fin n), IsID G S ∧
    S.card = s}

open Classical in
/-- The sizes of locating-dominating sets of `d`-regular graphs with `n` vertices. -/
def LDsizes (d n : ℕ) : Set ℕ :=
  {s | ∃ G : SimpleGraph (Fin n), G.IsRegularOfDegree d ∧ ∃ S : Finset (Fin n), IsLD G S ∧
    S.card = s}

/-- `ID(d, n)`. -/
noncomputable def IDmin (d n : ℕ) : ℕ := sInf (IDsizes d n)

/-- `LD(d, n)`. -/
noncomputable def LDmin (d n : ℕ) : ℕ := sInf (LDsizes d n)

lemma IDsizes_cond {d n s : ℕ} (h : s ∈ IDsizes d n) :
    w s n ≤ (((d + 1) * s : ℕ) : ℕ∞) ∧ w s (n - 1) ≤ (((n - 1 - d) * s : ℕ) : ℕ∞) := by
  classical
  obtain ⟨G, hG, S, hS, rfl⟩ := h
  have h1 := ID_sparse hG hS
  have h2 := ID_dense hG hS
  rw [Fintype.card_fin] at h1 h2
  exact ⟨h1, h2⟩

lemma LDsizes_cond {d n s : ℕ} (h : s ∈ LDsizes d n) :
    w s (n - s) ≤ ((d * s : ℕ) : ℕ∞) ∧ ¬ (n - s = 2 ^ s - 1 ∧ 2 ≤ s ∧ Odd s ∧ Odd d) ∧
    n - s ≤ 2 ^ s - 1 ∧ w s (n - s - 1) ≤ (((n - 1 - d) * s : ℕ) : ℕ∞) ∧
    ¬ (n - s = 2 ^ s - 1 ∧ 2 ≤ s ∧ Odd s ∧ Even (n - 1 - d)) ∧ s ≤ n := by
  classical
  obtain ⟨G, hG, S, hS, rfl⟩ := h
  have h1 := LD_sparse hG hS
  have h2 := LD_dense hG hS
  rw [Fintype.card_fin] at h1 h2
  refine ⟨h1, fun ⟨e1, e2, e3, e4⟩ => ?_, h2.1, h2.2, fun ⟨e1, e2, e3, e4⟩ => ?_, ?_⟩
  · have := LD_excl_sparse hG hS e2 (by rw [Fintype.card_fin]; exact e1)
    exact (Nat.not_even_iff_odd.mpr (e4.mul e3)) this
  · have := LD_excl_dense hG hS e2 (by rw [Fintype.card_fin]; exact e1)
    rw [Fintype.card_fin] at this
    exact (Nat.not_even_iff_odd.mpr ((e4.add_one).mul e3)) this
  · have := card_le_univ S
    rwa [Fintype.card_fin] at this

/-- **Theorem 1, lower bound for ID, sparse case.** `ID(d, n) ≥` the least `s` with
`w(s, n) ≤ (d + 1) s`. -/
theorem IDmin_sparse {d n : ℕ} (hne : (IDsizes d n).Nonempty) :
    sInf {s | w s n ≤ (((d + 1) * s : ℕ) : ℕ∞)} ≤ IDmin d n :=
  le_csInf hne fun _ hs => Nat.sInf_le (IDsizes_cond hs).1

/-- **Theorem 1, lower bound for ID, dense case.** `ID(d, n) ≥` the least `s` with
`w(s, n - 1) ≤ D s`, `D = n - 1 - d`. -/
theorem IDmin_dense {d n : ℕ} (hne : (IDsizes d n).Nonempty) :
    sInf {s | w s (n - 1) ≤ (((n - 1 - d) * s : ℕ) : ℕ∞)} ≤ IDmin d n :=
  le_csInf hne fun _ hs => Nat.sInf_le (IDsizes_cond hs).2

/-- **Theorem 1, no identifying code for `D = 0`.** -/
theorem IDsizes_D0 {d n : ℕ} (hD : n - 1 - d = 0) (hn : 2 ≤ n) : IDsizes d n = ∅ := by
  classical
  ext s
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨G, hG, S, hS, -⟩
  exact ID_none hG (by rw [Fintype.card_fin]; exact hD) (by rw [Fintype.card_fin]; exact hn) S hS

/-- **Theorem 1, lower bound for LD, sparse case.** `LD(d, n) ≥` the least admitted `s` with
`w(s, n - s) ≤ d s`; not admitted are `n - s = 2^s - 1` with `s ≥ 3` odd and `d` odd. -/
theorem LDmin_sparse {d n : ℕ} (hne : (LDsizes d n).Nonempty) :
    sInf {s | w s (n - s) ≤ ((d * s : ℕ) : ℕ∞) ∧
      ¬ (n - s = 2 ^ s - 1 ∧ 3 ≤ s ∧ Odd s ∧ Odd d)} ≤ LDmin d n :=
  le_csInf hne fun _ hs => Nat.sInf_le
    ⟨(LDsizes_cond hs).1, fun ⟨e1, e2, e3, e4⟩ => (LDsizes_cond hs).2.1 ⟨e1, by omega, e3, e4⟩⟩

/-- **Theorem 1, lower bound for LD, dense case.** `LD(d, n) ≥` the least admitted `s` with
`n - s ≤ 2^s - 1` and `w(s, n - s - 1) ≤ D s`; not admitted are `n - s = 2^s - 1` with `s ≥ 3`
odd and `D` even. -/
theorem LDmin_dense {d n : ℕ} (hne : (LDsizes d n).Nonempty) :
    sInf {s | n - s ≤ 2 ^ s - 1 ∧ w s (n - s - 1) ≤ (((n - 1 - d) * s : ℕ) : ℕ∞) ∧
      ¬ (n - s = 2 ^ s - 1 ∧ 3 ≤ s ∧ Odd s ∧ Even (n - 1 - d))} ≤ LDmin d n :=
  le_csInf hne fun _ hs => Nat.sInf_le
    ⟨(LDsizes_cond hs).2.2.1, (LDsizes_cond hs).2.2.2.1,
      fun ⟨e1, e2, e3, e4⟩ => (LDsizes_cond hs).2.2.2.2.1 ⟨e1, by omega, e3, e4⟩⟩

/-- **Corollary 2, lower bound for ID.** `ID(d, n) ≥ ⌈2n / (d + 2)⌉`. -/
theorem cor2_ID {d n : ℕ} (hne : (IDsizes d n).Nonempty) :
    (2 * n + d + 1) / (d + 2) ≤ IDmin d n := by
  refine le_csInf hne fun s hs => ?_
  have h := w_lower (IDsizes_cond hs).1
  have : 2 * n + d + 1 < (s + 1) * (d + 2) := by nlinarith
  exact Nat.lt_succ_iff.mp ((Nat.div_lt_iff_lt_mul (by omega)).mpr this)

/-- **Corollary 2, lower bound for LD.** `LD(d, n) ≥ ⌈2n / (d + 3)⌉`. -/
theorem cor2_LD {d n : ℕ} (hne : (LDsizes d n).Nonempty) :
    (2 * n + d + 2) / (d + 3) ≤ LDmin d n := by
  refine le_csInf hne fun s hs => ?_
  have h := w_lower (LDsizes_cond hs).1
  have hsn := (LDsizes_cond hs).2.2.2.2.2
  have h' : 2 * n ≤ d * s + 3 * s := by omega
  have : 2 * n + d + 2 < (s + 1) * (d + 3) := by nlinarith
  exact Nat.lt_succ_iff.mp ((Nat.div_lt_iff_lt_mul (by omega)).mpr this)

end IdCodes

/-! ### Checks -/

#print axioms IdCodes.ID_sparse
#print axioms IdCodes.ID_dense
#print axioms IdCodes.ID_none
#print axioms IdCodes.LD_sparse
#print axioms IdCodes.LD_dense
#print axioms IdCodes.LD_excl_sparse
#print axioms IdCodes.LD_excl_dense
#print axioms IdCodes.IDmin_sparse
#print axioms IdCodes.IDmin_dense
#print axioms IdCodes.IDsizes_D0
#print axioms IdCodes.LDmin_sparse
#print axioms IdCodes.LDmin_dense
#print axioms IdCodes.cor2_ID
#print axioms IdCodes.cor2_LD
#print axioms IdCodes.w_lower
