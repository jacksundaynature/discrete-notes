import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Copy
import Mathlib.Combinatorics.SimpleGraph.Sum
import Mathlib.Tactic

/-!
# Graphs without an induced matching of size `m` and without `K_n - e` are near optimal colorable

- `near_optimal`: if `m ≥ 2`, `n ≥ 4` and a finite graph has neither `m P_2` nor `K_n - e` as an induced subgraph, then its
  chromatic number is at most the maximum of `bound m n` and its clique number.
- `near_optimal_linear_forest`: for all `a`, `b` and all `n ≥ 4` there is such a constant for the graphs without an induced
  `a P_1 + b P_2` and without an induced `K_n - e`.
-/

namespace NearOptimal

open Finset Classical
open scoped SimpleGraph

/-! ## Definitions -/

/-- The graph `m P_2`: `m` disjoint edges. -/
def mP2 (m : ℕ) : SimpleGraph (Fin m × Fin 2) where
  Adj p q := p.1 = q.1 ∧ p.2 ≠ q.2
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.2 rfl⟩

/-- The graph `K_n - e`: all pairs are adjacent, except the first two vertices. -/
def KnE (n : ℕ) : SimpleGraph (Fin n) where
  Adj i j := i ≠ j ∧ ¬ (i.1 < 2 ∧ j.1 < 2)
  symm := ⟨fun _ _ h => ⟨h.1.symm, fun h' => h.2 ⟨h'.2, h'.1⟩⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- `g 1 w = 1` and `g m w = w + (w choose 2) g (m - 1) w` for `m ≥ 2`. The value for `m = 0` is not used. -/
def g : ℕ → ℕ → ℕ
  | 0, _ => 1
  | 1, _ => 1
  | m + 2, w => w + w.choose 2 * g (m + 1) w

/-- The constant `c(m, n)` of the report. -/
def bound (m n : ℕ) : ℕ := ((m - 1) * (n - 3) + 1) * g m (3 * (m - 1) * (n - 3) + 1)

/-- The two examples of the report. -/
theorem bound_examples : bound 2 4 = 20 ∧ bound 3 4 = 1785 := by decide

variable {V : Type*} {G : SimpleGraph V}

/-- `Q` is a maximal clique. -/
def MaxClique (G : SimpleGraph V) (Q : Finset V) : Prop := G.IsClique (Q : Set V) ∧ ∀ x ∉ Q, ∃ q ∈ Q, ¬ G.Adj x q

/-- The subgraph induced by `R` has a colouring with `k` colours. -/
def Col (G : SimpleGraph V) (R : Finset V) (k : ℕ) : Prop :=
  ∃ c : V → ℕ, (∀ x ∈ R, c x < k) ∧ ∀ x ∈ R, ∀ y ∈ R, G.Adj x y → c x ≠ c y

/-- The subgraph induced by `R` contains an induced matching with `m` edges; the edges are chosen one after another. -/
def Mat (G : SimpleGraph V) : ℕ → Finset V → Prop
  | 0, _ => True
  | m + 1, R => ∃ a ∈ R, ∃ b ∈ R, G.Adj a b ∧ Mat G m (R.filter fun x => ¬ G.Adj a x ∧ ¬ G.Adj b x)

/-! ## Induced matchings -/

theorem Mat.mono : ∀ {m : ℕ} {R R' : Finset V}, Mat G m R → R ⊆ R' → Mat G m R'
  | 0, _, _, _, _ => trivial
  | _ + 1, _, _, ⟨a, ha, b, hb, hab, h⟩, hR => ⟨a, hR ha, b, hR hb, hab, h.mono (filter_subset_filter _ hR)⟩

theorem Mat.exists_edges : ∀ {m : ℕ} {R : Finset V}, Mat G m R → ∃ a b : Fin m → V,
    (∀ i, a i ∈ R ∧ b i ∈ R ∧ G.Adj (a i) (b i)) ∧
    ∀ i j, i ≠ j → ¬ G.Adj (a i) (a j) ∧ ¬ G.Adj (a i) (b j) ∧ ¬ G.Adj (b i) (b j)
  | 0, _, _ => ⟨Fin.elim0, Fin.elim0, fun i => i.elim0, fun i => i.elim0⟩
  | m + 1, R, ⟨a, ha, b, hb, hab, h⟩ => by
    obtain ⟨a', b', h1, h2⟩ := h.exists_edges
    have ka := fun i => (mem_filter.1 (h1 i).1)
    have kb := fun i => (mem_filter.1 (h1 i).2.1)
    refine ⟨Fin.cons a a', Fin.cons b b', fun i => ?_, fun i j => ?_⟩
    · refine Fin.cases ⟨ha, hb, hab⟩ (fun i => ?_) i
      simp only [Fin.cons_succ]
      exact ⟨(ka i).1, (kb i).1, (h1 i).2.2⟩
    · refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
      · exact fun h => absurd rfl h
      · intro _
        simp only [Fin.cons_succ, Fin.cons_zero]
        exact ⟨(ka j).2.1, (kb j).2.1, (kb j).2.2⟩
      · intro _
        simp only [Fin.cons_succ, Fin.cons_zero]
        exact ⟨fun h => (ka i).2.1 h.symm, fun h => (ka i).2.2 h.symm, fun h => (kb i).2.2 h.symm⟩
      · intro hij
        simp only [Fin.cons_succ]
        exact h2 i j fun h => hij (by rw [h])

theorem Mat.isIndContained {m : ℕ} {R : Finset V} (h : Mat G m R) : mP2 m ⊴ G := by
  obtain ⟨a, b, h1, h2⟩ := h.exists_edges
  let f : Fin m × Fin 2 → V := fun p => if p.2 = 0 then a p.1 else b p.1
  have hf : ∀ p q, G.Adj (f p) (f q) ↔ (mP2 m).Adj p q := by
    rintro ⟨i, s⟩ ⟨j, t⟩
    change G.Adj (if s = 0 then a i else b i) (if t = 0 then a j else b j) ↔ i = j ∧ s ≠ t
    have hs : s = 0 ∨ s = 1 := by clear * - s; revert s; decide
    have ht : t = 0 ∨ t = 1 := by clear * - t; revert t; decide
    by_cases hij : i = j
    · subst hij
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> simp [(h1 i).2.2, (h1 i).2.2.symm]
    · have k1 := h2 i j hij
      have k2 := h2 j i (Ne.symm hij)
      have k3 : ¬ G.Adj (b i) (a j) := fun h => k2.2.1 h.symm
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> simp [hij, k1.1, k1.2.1, k1.2.2, k3]
  refine ⟨⟨⟨f, ?_⟩, fun {p q} => hf p q⟩⟩
  rintro ⟨i, s⟩ ⟨j, t⟩ hpq
  have h3 : ((mP2 m).Adj (i, s) (i, s + 1)) := ⟨rfl, show s ≠ s + 1 by clear * - s; revert s; decide⟩
  rw [← hf, hpq, hf] at h3
  have h4 : s = t := by
    have : t ≠ s + 1 := h3.2
    clear * - this
    revert s t; decide
  exact Prod.ext h3.1.symm h4

/-! ## Lemma 3 and Lemma 4 -/

section
variable {d : ℕ}

/-- Lemma 3, first part: a vertex outside a maximal clique has at most `n - 3` neighbours in it. -/
theorem nbr_le (hK : ¬ KnE (d + 3) ⊴ G) {Q : Finset V} (hQ : MaxClique G Q) {x : V} (hx : x ∉ Q) :
    (Q.filter fun q => G.Adj x q).card ≤ d := by
  by_contra hd
  obtain ⟨T, hT, hTc⟩ := exists_subset_card_eq (show d + 1 ≤ (Q.filter fun q => G.Adj x q).card by omega)
  obtain ⟨q, hq, hxq⟩ := hQ.2 x hx
  let e := (T.equivFinOfCardEq hTc).symm
  have hT1 : ∀ i, (e i).1 ∈ Q := fun i => (mem_filter.1 (hT (e i).2)).1
  have hT2 : ∀ i, G.Adj x (e i).1 := fun i => (mem_filter.1 (hT (e i).2)).2
  have hT3 : ∀ i, G.Adj q (e i).1 := fun i => hQ.1 hq (hT1 i) fun h => hxq (h ▸ hT2 i)
  have hT4 : ∀ i j, i ≠ j → G.Adj (e i).1 (e j).1 := fun i j hij =>
    hQ.1 (hT1 i) (hT1 j) fun h => hij (e.injective (Subtype.ext h))
  let f : Fin (d + 1 + 1 + 1) → V := Fin.cons x (Fin.cons q fun i => (e i).1)
  have hf : ∀ i j, G.Adj (f i) (f j) ↔ (KnE (d + 1 + 1 + 1)).Adj i j := by
    have key : ∀ i j, (KnE (d + 1 + 1 + 1)).Adj i j ↔ i ≠ j ∧ ¬ (i.1 < 2 ∧ j.1 < 2) := fun _ _ => Iff.rfl
    have hbig : ∀ i : Fin (d + 1), ¬ (i.succ.succ : Fin (d + 1 + 1 + 1)).1 < 2 := fun i => by
      rw [Fin.val_succ, Fin.val_succ]; omega
    intro i j
    rw [key]
    refine Fin.cases ?_ (fun i => Fin.cases ?_ (fun i => ?_) i) i <;>
      refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun j => ?_) j) j
    · exact iff_of_false G.irrefl fun h => h.1 rfl
    · exact iff_of_false hxq fun h => h.2 ⟨Nat.zero_lt_two, Nat.one_lt_two⟩
    · exact iff_of_true (hT2 j) ⟨(Fin.succ_ne_zero _).symm, fun h => hbig j h.2⟩
    · exact iff_of_false (fun h => hxq h.symm) fun h => h.2 ⟨Nat.one_lt_two, Nat.zero_lt_two⟩
    · exact iff_of_false G.irrefl fun h => h.1 rfl
    · exact iff_of_true (hT3 j) ⟨fun h => Fin.succ_ne_zero j (Fin.succ_injective _ h).symm, fun h => hbig j h.2⟩
    · exact iff_of_true (hT2 i).symm ⟨Fin.succ_ne_zero _, fun h => hbig i h.1⟩
    · exact iff_of_true (hT3 i).symm ⟨fun h => Fin.succ_ne_zero i (Fin.succ_injective _ h), fun h => hbig i h.1⟩
    · by_cases hij : i = j
      · subst hij
        exact iff_of_false G.irrefl fun h => h.1 rfl
      · exact iff_of_true (hT4 i j hij)
          ⟨fun h => hij (Fin.succ_injective _ (Fin.succ_injective _ h)), fun h => hbig i h.1⟩
  refine hK ⟨⟨⟨f, ?_⟩, fun {i j} => hf i j⟩⟩
  intro i j hij
  by_contra hne
  by_cases hs : i.1 < 2 ∧ j.1 < 2
  · have hxq' : x ≠ q := fun h => hx (h ▸ hq)
    have h01 : ∀ i : Fin (d + 1 + 1 + 1), i.1 < 2 → (i = 0 ∧ f i = x) ∨ (i = 1 ∧ f i = q) := by
      intro i hi
      have : i.1 = 0 ∨ i.1 = 1 := by omega
      rcases this with h | h
      · have : i = 0 := Fin.ext h
        subst this; exact Or.inl ⟨rfl, rfl⟩
      · have : i = 1 := Fin.ext h
        subst this; exact Or.inr ⟨rfl, rfl⟩
    rcases h01 i hs.1 with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;> rcases h01 j hs.2 with ⟨b1, b2⟩ | ⟨b1, b2⟩
    · exact hne (a1.trans b1.symm)
    · exact hxq' (a2.symm.trans (hij.trans b2))
    · exact hxq' (b2.symm.trans (hij.symm.trans a2))
    · exact hne (a1.trans b1.symm)
  · have := (hf i j).2 ⟨hne, hs⟩
    rw [hij] at this
    exact G.irrefl this

/-- Lemma 3, second part. -/
theorem inter_le (hK : ¬ KnE (d + 3) ⊴ G) {Q Q' : Finset V} (hQ : MaxClique G Q) (hQ' : MaxClique G Q') (hne : Q ≠ Q') :
    (Q ∩ Q').card ≤ d := by
  obtain ⟨x, hx', hx⟩ : ∃ x ∈ Q', x ∉ Q := by
    by_contra h
    push Not at h
    obtain ⟨y, hy, hy'⟩ : ∃ y ∈ Q, y ∉ Q' := by
      by_contra h'
      push Not at h'
      exact hne (Subset.antisymm h' h)
    obtain ⟨q, hq, hyq⟩ := hQ'.2 y hy'
    exact hyq (hQ.1 hy (h q hq) fun h => hy' (h ▸ hq))
  refine (card_le_card fun y hy => ?_).trans (nbr_le hK hQ hx)
  obtain ⟨y1, y2⟩ := mem_inter.1 hy
  exact mem_filter.2 ⟨y1, hQ'.1 hx' y2 fun h => hx (h ▸ y1)⟩

/-- Lemma 4, in a form for induction: `i` maximal cliques with many vertices in `R` give an induced matching in `R`. -/
theorem mat_of_cliques (hK : ¬ KnE (d + 3) ⊴ G) : ∀ (i : ℕ) (𝒬 : Finset (Finset V)) (R : Finset V), 𝒬.card = i →
    (∀ Q ∈ 𝒬, MaxClique G Q) → (∀ Q ∈ 𝒬, 3 * ((i - 1) * d) + 2 ≤ (Q ∩ R).card) → Mat G i R
  | 0, _, _, _, _, _ => trivial
  | i + 1, 𝒬, R, hc, hQ, hR => by
    obtain ⟨Q, hQm⟩ := card_pos.1 (show 0 < 𝒬.card by omega)
    have hc' : (𝒬.erase Q).card = i := by rw [card_erase_of_mem hQm, hc]; rfl
    have hT : ((𝒬.erase Q).biUnion fun Q' => Q ∩ Q').card ≤ i * d := by
      rw [← hc']
      exact card_biUnion_le_card_mul _ _ _ fun Q' hQ' =>
        inter_le hK (hQ Q hQm) (hQ Q' (mem_of_mem_erase hQ')) (ne_of_mem_erase hQ').symm
    have h1 := hR Q hQm
    have h2 := le_card_sdiff ((𝒬.erase Q).biUnion fun Q' => Q ∩ Q') (Q ∩ R)
    rw [Nat.add_sub_cancel] at h1
    obtain ⟨a, ha, b, hb, hab⟩ := one_lt_card.1 (show 1 < ((Q ∩ R) \ (𝒬.erase Q).biUnion fun Q' => Q ∩ Q').card by omega)
    have hout : ∀ x ∈ (Q ∩ R) \ (𝒬.erase Q).biUnion fun Q' => Q ∩ Q', x ∈ Q ∧ x ∈ R ∧ ∀ Q' ∈ 𝒬.erase Q, x ∉ Q' := by
      intro x hx
      obtain ⟨x1, x2⟩ := mem_sdiff.1 hx
      obtain ⟨x3, x4⟩ := mem_inter.1 x1
      exact ⟨x3, x4, fun Q' hQ' hxQ' => x2 (mem_biUnion.2 ⟨Q', hQ', mem_inter.2 ⟨x3, hxQ'⟩⟩)⟩
    obtain ⟨a1, a2, a3⟩ := hout a ha
    obtain ⟨b1, b2, b3⟩ := hout b hb
    refine ⟨a, a2, b, b2, (hQ Q hQm).1 a1 b1 hab, mat_of_cliques hK i (𝒬.erase Q) _ hc'
      (fun Q' hQ' => hQ Q' (mem_of_mem_erase hQ')) fun Q' hQ' => ?_⟩
    have hi : 0 < i := by rw [← hc']; exact card_pos.2 ⟨Q', hQ'⟩
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    have h3 := hR Q' (mem_of_mem_erase hQ')
    have h4 := nbr_le hK (hQ Q' (mem_of_mem_erase hQ')) (a3 Q' hQ')
    have h5 := nbr_le hK (hQ Q' (mem_of_mem_erase hQ')) (b3 Q' hQ')
    have h6 : Q' ∩ R ⊆ (Q' ∩ R.filter fun x => ¬ G.Adj a x ∧ ¬ G.Adj b x) ∪
        ((Q'.filter fun q => G.Adj a q) ∪ Q'.filter fun q => G.Adj b q) := by
      intro x hx
      simp only [mem_inter, mem_union, mem_filter] at hx ⊢
      tauto
    have h7 := (card_le_card h6).trans (card_union_le _ _)
    have h8 := card_union_le (Q'.filter fun q => G.Adj a q) (Q'.filter fun q => G.Adj b q)
    rw [Nat.add_sub_cancel] at h3 ⊢
    rw [Nat.add_mul, one_mul] at h3
    omega

end

/-! ## Colourings of sets of vertices -/

theorem Col.mono {R R' : Finset V} {k k' : ℕ} (h : Col G R k) (hR : R' ⊆ R) (hk : k ≤ k') : Col G R' k' := by
  obtain ⟨c, h1, h2⟩ := h
  exact ⟨c, fun x hx => (h1 x (hR hx)).trans_le hk, fun x hx y hy => h2 x (hR hx) y (hR hy)⟩

theorem Col.union {A B : Finset V} {j k : ℕ} (hA : Col G A j) (hB : Col G B k) : Col G (A ∪ B) (j + k) := by
  obtain ⟨a, a1, a2⟩ := hA
  obtain ⟨b, b1, b2⟩ := hB
  have hB' : ∀ x ∈ A ∪ B, x ∉ A → x ∈ B := fun x hx h => (mem_union.1 hx).resolve_left h
  refine ⟨fun x => if x ∈ A then a x else j + b x, fun x hx => ?_, fun x hx y hy hxy => ?_⟩
  · dsimp only
    split_ifs with h
    · have := a1 x h; omega
    · have := b1 x (hB' x hx h); omega
  · dsimp only
    split_ifs with h h' h'
    · exact a2 x h y h' hxy
    · have := a1 x h; omega
    · have := a1 y h'; omega
    · have := b2 x (hB' x hx h) y (hB' y hy h') hxy; omega

theorem Col.biUnion {ι : Type*} {A : ι → Finset V} {k : ℕ} (I : Finset ι) :
    (∀ i ∈ I, Col G (A i) k) → Col G (I.biUnion A) (I.card * k) := by
  induction I using Finset.induction_on with
  | empty => exact fun _ => ⟨fun _ => 0, by simp, by simp⟩
  | insert i I hi ih =>
    intro h
    rw [biUnion_insert, card_insert_of_notMem hi, Nat.add_mul, one_mul, add_comm]
    exact (h i (mem_insert_self i I)).union (ih fun j hj => h j (mem_insert_of_mem hj))

theorem Col.of_card {R : Finset V} {k : ℕ} (h : R.card ≤ k) : Col G R k := by
  refine ⟨fun x => if hx : x ∈ R then (R.equivFin ⟨x, hx⟩).1 else 0, fun x hx => ?_, fun x hx y hy hxy he => ?_⟩
  · simp only [hx, dif_pos]
    exact (R.equivFin ⟨x, hx⟩).2.trans_le h
  · simp only [hx, hy, dif_pos] at he
    exact hxy.ne (congrArg Subtype.val (R.equivFin.injective (Fin.ext he)))

/-! ## Lemma 5 -/

/-- Lemma 5 (Wagon): without an induced matching of `m + 1` edges and with cliques of at most `w` vertices, `g (m + 1) w` colours
are enough. -/
theorem wagon {w : ℕ} : ∀ (m : ℕ) (R : Finset V), ¬ Mat G (m + 1) R →
    (∀ K ⊆ R, G.IsClique (K : Set V) → K.card ≤ w) → Col G R (g (m + 1) w)
  | 0, R, h, _ => ⟨fun _ => 0, fun _ _ => Nat.one_pos, fun x hx y hy hxy _ => h ⟨x, hx, y, hy, hxy, trivial⟩⟩
  | m + 1, R, h, hw => by
    obtain ⟨K, hK, hmax⟩ := exists_max_image (R.powerset.filter fun K : Finset V => G.IsClique (K : Set V)) card
      ⟨∅, mem_filter.2 ⟨empty_mem_powerset R, by simp⟩⟩
    obtain ⟨hKR, hKc⟩ := mem_filter.1 hK
    rw [mem_powerset] at hKR
    have hmax' : ∀ K' ⊆ R, G.IsClique (K' : Set V) → K'.card ≤ K.card := fun K' h1 h2 =>
      hmax K' (mem_filter.2 ⟨mem_powerset.2 h1, h2⟩)
    have hA : Col G (K.biUnion fun v => R.filter fun x => ¬ G.Adj x v ∧ ∀ u ∈ K, u ≠ v → G.Adj x u) (K.card * 1) := by
      refine Col.biUnion K fun v hv => ⟨fun _ => 0, fun _ _ => Nat.one_pos, fun x hx y hy hxy _ => ?_⟩
      obtain ⟨x1, x2, x3⟩ := mem_filter.1 hx
      obtain ⟨y1, y2, y3⟩ := mem_filter.1 hy
      have hxK : x ∉ K.erase v := fun h => G.irrefl (x3 x (mem_of_mem_erase h) (ne_of_mem_erase h))
      have hyK : y ∉ K.erase v := fun h => G.irrefl (y3 y (mem_of_mem_erase h) (ne_of_mem_erase h))
      have hcl : G.IsClique ((insert x (insert y (K.erase v)) : Finset V) : Set V) := by
        rw [coe_insert, coe_insert, SimpleGraph.isClique_insert, SimpleGraph.isClique_insert]
        refine ⟨⟨hKc.subset (coe_subset.2 (erase_subset v K)), fun u hu _ => ?_⟩, fun u hu _ => ?_⟩
        · exact y3 u (mem_of_mem_erase hu) (ne_of_mem_erase hu)
        · rcases hu with rfl | hu
          · exact hxy
          · exact x3 u (mem_of_mem_erase hu) (ne_of_mem_erase hu)
      have := hmax' _ (insert_subset x1 (insert_subset y1 ((erase_subset v K).trans hKR))) hcl
      rw [card_insert_of_notMem (by rw [mem_insert]; exact not_or.2 ⟨hxy.ne, hxK⟩), card_insert_of_notMem hyK,
        card_erase_of_mem hv] at this
      omega
    have hB : Col G ((K.powersetCard 2).biUnion fun p => R.filter fun x => ∀ u ∈ p, ¬ G.Adj x u)
        ((K.powersetCard 2).card * g (m + 1) w) := by
      refine Col.biUnion _ fun p hp => wagon m _ (fun hM => h ?_) fun K' hK' => hw K' (hK'.trans (filter_subset _ _))
      obtain ⟨hpK, hp2⟩ := mem_powersetCard.1 hp
      obtain ⟨a, b, hab, rfl⟩ := card_eq_two.1 hp2
      have ha := hpK (mem_insert_self a {b})
      have hb := hpK (mem_insert_of_mem (mem_singleton_self b))
      refine ⟨a, hKR ha, b, hKR hb, hKc ha hb hab, hM.mono fun x hx => ?_⟩
      obtain ⟨x1, x2⟩ := mem_filter.1 hx
      exact mem_filter.2 ⟨x1, fun h => x2 a (mem_insert_self a {b}) h.symm,
        fun h => x2 b (mem_insert_of_mem (mem_singleton_self b)) h.symm⟩
    have hKw := hw K hKR hKc
    rw [card_powersetCard] at hB
    refine (hA.union hB).mono (fun x hx => ?_) ?_
    · obtain ⟨v, hv, hxv⟩ : ∃ v ∈ K, ¬ G.Adj x v := by
        by_contra hcon
        push Not at hcon
        have hxK : x ∉ K := fun h => G.irrefl (hcon x h)
        have hcl : G.IsClique ((insert x K : Finset V) : Set V) := by
          rw [coe_insert, SimpleGraph.isClique_insert]
          exact ⟨hKc, fun u hu _ => hcon u hu⟩
        have := hmax' _ (insert_subset hx hKR) hcl
        rw [card_insert_of_notMem hxK] at this
        omega
      by_cases hall : ∀ u ∈ K, u ≠ v → G.Adj x u
      · exact mem_union_left _ (mem_biUnion.2 ⟨v, hv, mem_filter.2 ⟨hx, hxv, hall⟩⟩)
      · push Not at hall
        obtain ⟨u, hu, huv, hxu⟩ := hall
        refine mem_union_right _ (mem_biUnion.2 ⟨{u, v}, mem_powersetCard.2 ⟨?_, card_pair huv⟩, mem_filter.2 ⟨hx, ?_⟩⟩)
        · exact insert_subset hu (singleton_subset_iff.2 hv)
        · intro y hy
          rcases mem_insert.1 hy with rfl | hy
          · exact hxu
          · rw [mem_singleton.1 hy]; exact hxv
    · rw [mul_one]
      exact Nat.add_le_add hKw (Nat.mul_le_mul_right _ (Nat.choose_le_choose 2 hKw))

/-! ## The large cliques -/

/-- The step with Hall's theorem: a proper colouring of `D` is extended to `Q`; the new vertices get different
colours. -/
theorem extend {D Q : Finset V} {c : V → ℕ} {k e : ℕ} (hc : ∀ x ∈ D, c x < k)
    (hp : ∀ x ∈ D, ∀ y ∈ D, G.Adj x y → c x ≠ c y) (hk : Q.card ≤ k) (he : 3 * e ≤ k) (h1 : (Q ∩ D).card ≤ e)
    (h2 : ∀ v ∈ Q, v ∉ D → ((D \ Q).filter fun u => G.Adj v u).card ≤ e)
    (h3 : ∀ a, (∀ u ∈ Q ∩ D, c u ≠ a) → (Q.filter fun v => v ∉ D ∧ ∃ u ∈ D, c u = a ∧ G.Adj v u).card ≤ e) :
    Col G (D ∪ Q) k := by
  obtain ⟨C, hCdef⟩ : ∃ C, C = range k \ (Q ∩ D).image c := ⟨_, rfl⟩
  have hC : k ≤ C.card + (Q ∩ D).card := by
    have a1 := le_card_sdiff ((Q ∩ D).image c) (range k)
    have a2 := card_image_le (s := Q ∩ D) (f := c)
    rw [card_range, ← hCdef] at a1
    omega
  have hCm : ∀ a ∈ C, a < k ∧ ∀ u ∈ Q ∩ D, c u ≠ a := by
    intro a ha
    rw [hCdef, mem_sdiff, mem_range] at ha
    exact ⟨ha.1, fun u hu h => ha.2 (mem_image.2 ⟨u, hu, h⟩)⟩
  have hQD := card_sdiff_add_card_inter Q D
  let t : {v // v ∈ Q \ D} → Finset ℕ := fun v => C.filter fun a => ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u
  obtain ⟨f, hf1, hf2⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective t).1 (by
    intro X
    by_cases hX : X.card ≤ e
    · rcases X.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
      · simp
      · obtain ⟨v1, v2⟩ := mem_sdiff.1 v.2
        have b1 : C ⊆ t v ∪ ((D \ Q).filter fun u => G.Adj v.1 u).image c := by
          intro a ha
          by_cases hat : a ∈ t v
          · exact mem_union_left _ hat
          · refine mem_union_right _ ?_
            have : ¬ ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u := fun h => hat (mem_filter.2 ⟨ha, h⟩)
            push Not at this
            obtain ⟨u, hu, hua, hvu⟩ := this
            have huQ : u ∉ Q := fun h => (hCm a ha).2 u (mem_inter.2 ⟨h, hu⟩) hua
            exact mem_image.2 ⟨u, mem_filter.2 ⟨mem_sdiff.2 ⟨hu, huQ⟩, hvu⟩, hua⟩
        have b2 := (card_le_card b1).trans (card_union_le _ _)
        have b3 := card_image_le (s := (D \ Q).filter fun u => G.Adj v.1 u) (f := c)
        have b4 := h2 v.1 v1 v2
        have b5 := card_le_card (subset_biUnion_of_mem t hv)
        omega
    · have b1 : C ⊆ X.biUnion t := by
        intro a ha
        by_contra hcon
        refine hX ((card_map (Function.Embedding.subtype _)).symm.le.trans ((card_le_card fun v hv => ?_).trans
          (h3 a (hCm a ha).2)))
        obtain ⟨v, hv', rfl⟩ := mem_map.1 hv
        obtain ⟨v1, v2⟩ := mem_sdiff.1 v.2
        have : ¬ ∀ u ∈ D, c u = a → ¬ G.Adj v.1 u := fun h => hcon (mem_biUnion.2 ⟨v, hv', mem_filter.2 ⟨ha, h⟩⟩)
        push Not at this
        exact mem_filter.2 ⟨v1, v2, this⟩
      have b2 := card_le_card b1
      have b3 : X.card ≤ (Q \ D).card := by
        have := card_le_univ X
        rwa [Fintype.card_coe] at this
      omega)
  have hf3 : ∀ v, f v < k ∧ ∀ u ∈ D, c u = f v → ¬ G.Adj v.1 u := fun v =>
    ⟨(hCm _ (mem_filter.1 (hf2 v)).1).1, (mem_filter.1 (hf2 v)).2⟩
  have hD : ∀ x ∈ D ∪ Q, x ∉ Q \ D → x ∈ D := by
    intro x hx h
    by_contra hxD
    exact h (mem_sdiff.2 ⟨(mem_union.1 hx).resolve_left hxD, hxD⟩)
  refine ⟨fun x => if h : x ∈ Q \ D then f ⟨x, h⟩ else c x, fun x hx => ?_, fun x hx y hy hxy => ?_⟩
  · dsimp only
    split_ifs with h
    · exact (hf3 _).1
    · exact hc x (hD x hx h)
  · dsimp only
    split_ifs with h h' h'
    · exact fun he => hxy.ne (congrArg Subtype.val (hf1 he))
    · exact fun he => (hf3 ⟨x, h⟩).2 y (hD y hy h') he.symm hxy
    · exact fun he => (hf3 ⟨y, h'⟩).2 x (hD x hx h) he hxy.symm
    · exact hp x (hD x hx h) y (hD y hy h') hxy

/-- The union of the maximal cliques in `𝒬` has a colouring with `k` colours. -/
theorem col_cliques {d k e : ℕ} (hK : ¬ KnE (d + 3) ⊴ G) {𝒬 : Finset (Finset V)} (hQ : ∀ Q ∈ 𝒬, MaxClique G Q)
    (hk : ∀ Q ∈ 𝒬, Q.card ≤ k) (he : 3 * e ≤ k) (hℓ : (𝒬.card - 1) * d ≤ e) (hS : 𝒬.card * 𝒬.card * d ≤ k) :
    Col G (𝒬.biUnion id) k := by
  obtain ⟨S, hSdef⟩ : ∃ S, S = 𝒬.offDiag.biUnion fun p => p.1 ∩ p.2 := ⟨_, rfl⟩
  have hSm : ∀ Q ∈ 𝒬, ∀ Q' ∈ 𝒬, Q ≠ Q' → ∀ x ∈ Q, x ∈ Q' → x ∈ S := by
    intro Q h Q' h' hne x hx hx'
    rw [hSdef]
    exact mem_biUnion.2 ⟨(Q, Q'), mem_offDiag.2 ⟨h, h', hne⟩, mem_inter.2 ⟨hx, hx'⟩⟩
  have hSc : S.card ≤ k := by
    have h1 : S.card ≤ 𝒬.offDiag.card * d := by
      rw [hSdef]
      refine card_biUnion_le_card_mul _ _ _ fun p hp => ?_
      obtain ⟨p1, p2, p3⟩ := mem_offDiag.1 hp
      exact inter_le hK (hQ _ p1) (hQ _ p2) p3
    rw [offDiag_card] at h1
    exact (h1.trans (Nat.mul_le_mul_right d (Nat.sub_le _ _))).trans hS
  have main : ∀ 𝒜 : Finset (Finset V), 𝒜 ⊆ 𝒬 → Col G (S ∪ 𝒜.biUnion id) k := by
    intro 𝒜
    induction 𝒜 using Finset.induction_on with
    | empty => exact fun _ => by simpa using Col.of_card hSc
    | insert Q 𝒜 hQP ih =>
      intro hP
      have hQm : Q ∈ 𝒬 := hP (mem_insert_self Q 𝒜)
      have hP' : 𝒜 ⊆ 𝒬 := (subset_insert Q 𝒜).trans hP
      obtain ⟨c, c1, c2⟩ := ih hP'
      obtain ⟨D, hD⟩ : ∃ D, D = S ∪ 𝒜.biUnion id := ⟨_, rfl⟩
      rw [← hD] at c1 c2
      have hcard : (𝒬.erase Q).card * d ≤ e := by rw [card_erase_of_mem hQm]; exact hℓ
      have fA : ∀ u ∈ D, ∃ Q' ∈ 𝒬.erase Q, u ∈ Q' := by
        intro u hu
        rw [hD, mem_union] at hu
        rcases hu with hu | hu
        · rw [hSdef] at hu
          obtain ⟨p, hp, hup⟩ := mem_biUnion.1 hu
          obtain ⟨p1, p2, p3⟩ := mem_offDiag.1 hp
          obtain ⟨u1, u2⟩ := mem_inter.1 hup
          by_cases h : p.1 = Q
          · exact ⟨p.2, mem_erase.2 ⟨fun h' => p3 (h.trans h'.symm), p2⟩, u2⟩
          · exact ⟨p.1, mem_erase.2 ⟨h, p1⟩, u1⟩
        · obtain ⟨Q', hQ', hu⟩ := mem_biUnion.1 hu
          exact ⟨Q', mem_erase.2 ⟨fun h => hQP (h ▸ hQ'), hP' hQ'⟩, hu⟩
      have fB : ∀ v ∈ Q, v ∉ D → ∀ Q' ∈ 𝒬.erase Q, v ∉ Q' := by
        intro v hv hvD Q' hQ' hvQ'
        refine hvD ?_
        rw [hD]
        exact mem_union_left _ (hSm Q hQm Q' (mem_of_mem_erase hQ') (ne_of_mem_erase hQ').symm v hv hvQ')
      have key := extend (D := D) (Q := Q) (c := c) (k := k) (e := e) c1 c2 (hk Q hQm) he ?_ ?_ ?_
      · refine key.mono (fun x hx => ?_) le_rfl
        rw [biUnion_insert] at hx
        simp only [hD, mem_union, id] at hx ⊢
        tauto
      · refine le_trans (card_le_card fun u hu => ?_) ((card_biUnion_le_card_mul (𝒬.erase Q) (fun Q' => Q ∩ Q') d
          fun Q' hQ' => inter_le hK (hQ Q hQm) (hQ Q' (mem_of_mem_erase hQ')) (ne_of_mem_erase hQ').symm).trans hcard)
        obtain ⟨u1, u2⟩ := mem_inter.1 hu
        obtain ⟨Q', hQ', hu'⟩ := fA u u2
        exact mem_biUnion.2 ⟨Q', hQ', mem_inter.2 ⟨u1, hu'⟩⟩
      · intro v hv hvD
        refine le_trans (card_le_card fun u hu => ?_) ((card_biUnion_le_card_mul (𝒬.erase Q)
          (fun Q' => Q'.filter fun u => G.Adj v u) d
          fun Q' hQ' => nbr_le hK (hQ Q' (mem_of_mem_erase hQ')) (fB v hv hvD Q' hQ')).trans hcard)
        obtain ⟨u1, u2⟩ := mem_filter.1 hu
        obtain ⟨Q', hQ', hu'⟩ := fA u (mem_sdiff.1 u1).1
        exact mem_biUnion.2 ⟨Q', hQ', mem_filter.2 ⟨hu', u2⟩⟩
      · intro a ha
        refine le_trans (card_le_card fun v hv => ?_) ((card_biUnion_le_card_mul (𝒬.erase Q)
          (fun Q' => Q.filter fun v => ∃ u ∈ D, u ∈ Q' ∧ c u = a ∧ G.Adj v u) d fun Q' hQ' => ?_).trans hcard)
        · obtain ⟨v1, v2, u, hu, hua, hvu⟩ := mem_filter.1 hv
          obtain ⟨Q', hQ', hu'⟩ := fA u hu
          exact mem_biUnion.2 ⟨Q', hQ', mem_filter.2 ⟨v1, u, hu, hu', hua, hvu⟩⟩
        · by_cases hex : ∃ u ∈ D, u ∈ Q' ∧ c u = a
          · obtain ⟨u₀, u1, u2, u3⟩ := hex
            have hu₀ : u₀ ∉ Q := fun h => ha u₀ (mem_inter.2 ⟨h, u1⟩) u3
            refine le_trans (card_le_card fun v hv => ?_) (nbr_le hK (hQ Q hQm) hu₀)
            obtain ⟨v1, u, w1, w2, w3, w4⟩ := mem_filter.1 hv
            have : u = u₀ := by
              by_contra hne
              exact c2 u w1 u₀ u1 ((hQ Q' (mem_of_mem_erase hQ')).1 w2 u2 hne) (w3.trans u3.symm)
            subst this
            exact mem_filter.2 ⟨v1, w4.symm⟩
          · rw [filter_eq_empty_iff.2 fun v _ ⟨u, w1, w2, w3, _⟩ => hex ⟨u, w1, w2, w3⟩]
            exact Nat.zero_le d
  exact (main 𝒬 Subset.rfl).mono subset_union_right le_rfl

/-- The last step: vertices with few neighbours in `U` are coloured with `r` disjoint sets of `s + 1` colours. -/
theorem col_rest {U R : Finset V} {k r s : ℕ} (hU : Col G U k) (hR : Col G R r)
    (hs : ∀ x ∈ R, (U.filter fun u => G.Adj x u).card ≤ s) (hk : r * (s + 1) ≤ k) : Col G (U ∪ R) k := by
  obtain ⟨c, c1, c2⟩ := hU
  obtain ⟨b, b1, b2⟩ := hR
  have hex : ∀ x, ∃ a, x ∈ R → a < s + 1 ∧ ∀ u ∈ U, G.Adj x u → c u ≠ b x * (s + 1) + a := by
    intro x
    by_cases hx : x ∈ R
    · by_contra hcon
      push Not at hcon
      have h1 : (range (s + 1)).card ≤ (U.filter fun u => G.Adj x u).card := by
        refine (card_le_card_of_surjOn (fun u => c u - b x * (s + 1)) fun a ha => ?_)
        obtain ⟨-, h⟩ := hcon a
        obtain ⟨u, hu, hxu, hcu⟩ := h (mem_range.1 ha)
        exact ⟨u, mem_filter.2 ⟨hu, hxu⟩, by simp [hcu]⟩
      rw [card_range] at h1
      have := hs x hx
      omega
    · exact ⟨0, fun h => absurd h hx⟩
  choose a ha using hex
  have hRm : ∀ x ∈ U ∪ R, x ∉ U → x ∈ R := fun x hx h => (mem_union.1 hx).resolve_left h
  refine ⟨fun x => if x ∈ U then c x else b x * (s + 1) + a x, fun x hx => ?_, fun x hx y hy hxy => ?_⟩
  · dsimp only
    split_ifs with h
    · exact c1 x h
    · have h1 := (ha x (hRm x hx h)).1
      have h2 : (b x + 1) * (s + 1) ≤ r * (s + 1) := Nat.mul_le_mul_right _ (b1 x (hRm x hx h))
      rw [Nat.add_mul, one_mul] at h2
      omega
  · dsimp only
    split_ifs with h h' h'
    · exact c2 x h y h' hxy
    · exact (ha y (hRm y hy h')).2 x h hxy.symm
    · exact ((ha x (hRm x hx h)).2 y h' hxy).symm
    · intro he
      have h1 := (ha x (hRm x hx h)).1
      have h2 := (ha y (hRm y hy h')).1
      refine b2 x (hRm x hx h) y (hRm y hy h') hxy ?_
      have e1 : (b x * (s + 1) + a x) / (s + 1) = b x := by
        rw [mul_comm, Nat.mul_add_div (Nat.succ_pos s), Nat.div_eq_of_lt h1, add_zero]
      have e2 : (b y * (s + 1) + a y) / (s + 1) = b y := by
        rw [mul_comm, Nat.mul_add_div (Nat.succ_pos s), Nat.div_eq_of_lt h2, add_zero]
      rw [← e1, ← e2, he]

/-! ## The theorem -/

theorem exists_maxClique [Fintype V] {K : Finset V} (hK : G.IsClique (K : Set V)) : ∃ Q, MaxClique G Q ∧ K ⊆ Q := by
  obtain ⟨Q, hQ, hmax⟩ := exists_max_image (univ.filter fun Q : Finset V => G.IsClique (Q : Set V) ∧ K ⊆ Q) card
    ⟨K, mem_filter.2 ⟨mem_univ _, hK, Subset.rfl⟩⟩
  obtain ⟨-, h1, h2⟩ := mem_filter.1 hQ
  refine ⟨Q, ⟨h1, fun x hx => ?_⟩, h2⟩
  by_contra hcon
  push Not at hcon
  have hcl : G.IsClique ((insert x Q : Finset V) : Set V) := by
    rw [coe_insert, SimpleGraph.isClique_insert]
    exact ⟨h1, fun u hu _ => hcon u hu⟩
  have := hmax _ (mem_filter.2 ⟨mem_univ _, hcl, h2.trans (subset_insert x Q)⟩)
  rw [card_insert_of_notMem hx] at this
  omega

theorem g_pos : ∀ (m : ℕ) {w : ℕ}, 0 < w → 0 < g m w
  | 0, _, _ => Nat.one_pos
  | 1, _, _ => Nat.one_pos
  | _ + 2, _, hw => Nat.add_pos_left hw _

theorem sq_le_choose (E : ℕ) : E * E ≤ (3 * E + 1).choose 2 := by
  rw [Nat.choose_two_right, Nat.add_sub_cancel, Nat.le_div_iff_mul_le (by norm_num)]
  nlinarith

/-- Theorem 1 of the report. -/
theorem near_optimal [Fintype V] {m n : ℕ} (hm : 2 ≤ m) (hn : 4 ≤ n) (hM : ¬ mP2 m ⊴ G) (hK : ¬ KnE n ⊴ G) :
    G.chromaticNumber ≤ ((max (bound m n) G.cliqueNum : ℕ) : ℕ∞) := by
  obtain ⟨d, rfl⟩ : ∃ d, n = d + 3 := ⟨n - 3, by omega⟩
  obtain ⟨i, rfl⟩ : ∃ i, m = i + 2 := ⟨m - 2, by omega⟩
  have hM' : ∀ R, ¬ Mat G (i + 2) R := fun R h => hM h.isIndContained
  obtain ⟨E, hE⟩ : ∃ E, E = (i + 1) * d := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = g (i + 2) (3 * E + 1) := ⟨_, rfl⟩
  have hb : bound (i + 2) (d + 3) = (E + 1) * r := by
    unfold bound
    rw [show i + 2 - 1 = i + 1 by omega, Nat.add_sub_cancel, mul_assoc 3, ← hE, ← hr]
  obtain ⟨k, hk⟩ : ∃ k, k = max (bound (i + 2) (d + 3)) G.cliqueNum := ⟨_, rfl⟩
  have hk1 : (E + 1) * r ≤ k := by rw [hk, hb]; exact le_max_left _ _
  have hk2 : G.cliqueNum ≤ k := by rw [hk]; exact le_max_right _ _
  have hr1 : 3 * E + 1 + E * E ≤ r := by
    rw [hr]
    change _ ≤ 3 * E + 1 + (3 * E + 1).choose 2 * g (i + 1) (3 * E + 1)
    exact Nat.add_le_add_left ((sq_le_choose E).trans (Nat.le_mul_of_pos_right _ (g_pos _ (Nat.succ_pos _)))) _
  have hr2 : r ≤ k := (Nat.le_mul_of_pos_left r (Nat.succ_pos E)).trans hk1
  let 𝒬 : Finset (Finset V) := univ.filter fun Q => MaxClique G Q ∧ 3 * E + 2 ≤ Q.card
  have hQ : ∀ Q ∈ 𝒬, MaxClique G Q := fun Q h => (mem_filter.1 h).2.1
  have hℓ : 𝒬.card ≤ i + 1 := by
    by_contra hcon
    obtain ⟨𝒬', h1, h2⟩ := exists_subset_card_eq (show i + 2 ≤ 𝒬.card by omega)
    refine hM' univ (mat_of_cliques hK (i + 2) 𝒬' univ h2 (fun Q h => hQ Q (h1 h)) fun Q h => ?_)
    rw [inter_univ, show i + 2 - 1 = i + 1 by omega, ← hE]
    exact (mem_filter.1 (h1 h)).2.2
  have hU : Col G (𝒬.biUnion id) k := by
    refine col_cliques (e := E) hK hQ (fun Q h => ?_) (by omega) ?_ ?_
    · exact (SimpleGraph.IsClique.card_le_cliqueNum (tc := (hQ Q h).1)).trans hk2
    · rw [hE]; exact Nat.mul_le_mul_right d (by omega)
    · have : 𝒬.card * 𝒬.card * d ≤ E * E := by
        rw [hE]
        calc 𝒬.card * 𝒬.card * d ≤ (i + 1) * (i + 1) * (d * d) :=
              Nat.mul_le_mul (Nat.mul_le_mul hℓ hℓ) (Nat.le_mul_self d)
          _ = (i + 1) * d * ((i + 1) * d) := by ring
      omega
  have hR : Col G (univ \ 𝒬.biUnion id) r := by
    rw [hr]
    refine wagon (i + 1) _ (hM' _) fun K hKR hKc => ?_
    by_contra hcon
    obtain ⟨Q, hQm, hKQ⟩ := exists_maxClique hKc
    obtain ⟨x, hx⟩ := card_pos.1 (show 0 < K.card by omega)
    refine (mem_sdiff.1 (hKR hx)).2 (mem_biUnion.2 ⟨Q, mem_filter.2 ⟨mem_univ _, hQm, ?_⟩, hKQ hx⟩)
    have := card_le_card hKQ
    omega
  have hall := col_rest (s := E) hU hR (fun x hx => ?_) (by rw [mul_comm]; exact hk1)
  · obtain ⟨c, c1, c2⟩ := hall
    have hmem : ∀ x, x ∈ 𝒬.biUnion id ∪ univ \ 𝒬.biUnion id := fun x => by
      rw [union_sdiff_of_subset (subset_univ _)]; exact mem_univ x
    have hcol : G.Colorable k := ⟨SimpleGraph.Coloring.mk (fun x => ⟨c x, c1 x (hmem x)⟩) fun {x y} hxy he =>
      c2 x (hmem x) y (hmem y) hxy (congrArg Fin.val he)⟩
    rw [← hk]
    exact hcol.chromaticNumber_le
  · refine le_trans (card_le_card fun u hu => ?_) ((card_biUnion_le_card_mul 𝒬 (fun Q => Q.filter fun u => G.Adj x u) d
      fun Q h => nbr_le hK (hQ Q h) fun hxQ => (mem_sdiff.1 hx).2 (mem_biUnion.2 ⟨Q, h, hxQ⟩)).trans ?_)
    · obtain ⟨u1, u2⟩ := mem_filter.1 hu
      obtain ⟨Q, h, huQ⟩ := mem_biUnion.1 u1
      exact mem_biUnion.2 ⟨Q, h, mem_filter.2 ⟨huQ, u2⟩⟩
    · rw [hE]; exact Nat.mul_le_mul_right d hℓ

/-- `a P_1 + b P_2` is an induced subgraph of `m P_2` if `a + b ≤ m`. -/
theorem linear_forest_isIndContained {a b m : ℕ} (h : a + b ≤ m) :
    ((⊥ : SimpleGraph (Fin a)) ⊕g mP2 b) ⊴ mP2 m := by
  refine ⟨⟨⟨Sum.elim (fun i => (⟨i.1, by omega⟩, 0)) fun p => (⟨a + p.1.1, by omega⟩, p.2), ?_⟩, ?_⟩⟩
  · rintro (i | ⟨i, s⟩) (j | ⟨j, t⟩) hij <;> simp only [Sum.elim_inl, Sum.elim_inr, Prod.mk.injEq, Fin.mk.injEq] at hij
    · exact congrArg _ (Fin.ext hij.1)
    · omega
    · omega
    · exact congrArg _ (Prod.ext (Fin.ext (by have := hij.1; simp only at this ⊢; omega)) hij.2)
  · rintro (i | ⟨i, s⟩) (j | ⟨j, t⟩)
    · exact iff_of_false (fun h => h.2 rfl) (by simp)
    · refine iff_of_false (fun h => ?_) (by simp)
      have : i.1 = a + j.1 := Fin.ext_iff.1 h.1
      omega
    · refine iff_of_false (fun h => ?_) (by simp)
      have : a + i.1 = j.1 := Fin.ext_iff.1 h.1
      omega
    · change ((⟨a + i.1, _⟩ : Fin m) = ⟨a + j.1, _⟩ ∧ s ≠ t) ↔ (i = j ∧ s ≠ t)
      rw [Fin.mk.injEq, Nat.add_left_cancel_iff, Fin.ext_iff]

/-- Corollary 2 of the report: the class of the graphs without an induced `a P_1 + b P_2` and `K_n - e` is near optimal
colorable. -/
theorem near_optimal_linear_forest (a b : ℕ) {n : ℕ} (hn : 4 ≤ n) : ∃ c : ℕ, ∀ (V : Type*) [Fintype V] (G : SimpleGraph V),
    ¬ ((⊥ : SimpleGraph (Fin a)) ⊕g mP2 b) ⊴ G → ¬ KnE n ⊴ G → G.chromaticNumber ≤ ((max c G.cliqueNum : ℕ) : ℕ∞) :=
  ⟨bound (max (a + b) 2) n, fun _ _ _ h1 h2 => near_optimal (le_max_right _ _) hn
    (fun h => h1 ((linear_forest_isIndContained (le_max_left _ _)).trans h)) h2⟩

end NearOptimal

#print axioms NearOptimal.near_optimal
#print axioms NearOptimal.near_optimal_linear_forest
