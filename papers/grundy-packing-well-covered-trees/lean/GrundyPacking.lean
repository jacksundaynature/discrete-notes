import Mathlib

/-!
# Packing chromatic and Grundy packing chromatic numbers of coronas of trees

`theorem_2`: if `H` is a tree with at least three vertices and `G` is `H` with one leaf attached to each vertex, then the greedy algorithm for
packing colorings can use more colors on `G` than the packing chromatic number of `G`.
-/

namespace GrundyPacking

open Finset

/-! ## The statement -/

section Defs
variable {V : Type*}

/-- Different vertices of the same color `i` have distance larger than `i`; the colors are positive. -/
def IsPackingColoring (G : SimpleGraph V) (c : V → ℕ) : Prop :=
  (∀ v, 1 ≤ c v) ∧ ∀ u v, u ≠ v → c u = c v → (c u : ℕ∞) < G.edist u v

/-- The packing chromatic number. -/
noncomputable def chiRho (G : SimpleGraph V) : ℕ := sInf {k | ∃ c, IsPackingColoring G c ∧ ∀ v, c v ≤ k}

/-- The least color `i ≥ 1` such that no vertex of color `i` is at distance at most `i` from `v`. -/
noncomputable def nextColor (G : SimpleGraph V) (c : V → ℕ) (v : V) : ℕ := sInf {i | 1 ≤ i ∧ ∀ u, c u = i → (i : ℕ∞) < G.edist u v}

/-- The coloring after the greedy algorithm has treated the vertices of the list in this order. Vertices without a color have the value `0`. -/
noncomputable def greedy [DecidableEq V] (G : SimpleGraph V) (l : List V) : V → ℕ :=
  l.foldl (fun c v => Function.update c v (nextColor G c v)) fun _ => 0

/-- The Grundy packing chromatic number: the largest color that the greedy algorithm uses, over all orders of the vertices. -/
noncomputable def gammaRho [DecidableEq V] (G : SimpleGraph V) : ℕ :=
  sSup {k | ∃ l : List V, l.Nodup ∧ (∀ v, v ∈ l) ∧ ∃ v, greedy G l v = k}

/-- All maximal independent sets have the same size. -/
def IsWellCovered (G : SimpleGraph V) : Prop :=
  ∀ s t : Finset V, Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) s → Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) t →
    s.card = t.card

/-- The corona: a new leaf `inr v` is attached to each vertex `inl v`. -/
def corona (H : SimpleGraph V) : SimpleGraph (V ⊕ V) where
  Adj
    | .inl u, .inl v => H.Adj u v
    | .inl u, .inr v => u = v
    | .inr u, .inl v => u = v
    | .inr _, .inr _ => False
  symm := ⟨by
    rintro (u | u) (v | v) h
    · exact SimpleGraph.Adj.symm h
    · exact Eq.symm h
    · exact Eq.symm h
    · exact h⟩
  loopless := ⟨by
    rintro (u | u) h
    · exact H.loopless.irrefl u h
    · exact h⟩

end Defs

/-! ## The greedy algorithm -/

section Greedy
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}

theorem greedy_append (l : List V) (v : V) : greedy G (l ++ [v]) = Function.update (greedy G l) v (nextColor G (greedy G l) v) := by
  simp [greedy, List.foldl_append]

theorem greedy_append_of_notMem (l l' : List V) {v : V} (h : v ∉ l') : greedy G (l ++ l') v = greedy G l v := by
  induction l' using List.reverseRecOn with
  | nil => simp
  | append_singleton l' w ih =>
    simp only [List.mem_append, List.mem_singleton, not_or] at h
    rw [← List.append_assoc, greedy_append, Function.update_of_ne h.2, ih h.1]

/-- A partial coloring in which each vertex of color `i` sees each smaller color is found by the greedy algorithm. -/
theorem exists_order [Fintype V] {f : V → ℕ} (h1 : ∀ u v, u ≠ v → f u = f v → f u ≠ 0 → (f u : ℕ∞) < G.edist u v)
    (h2 : ∀ v l, 1 ≤ l → l < f v → ∃ u, f u = l ∧ G.edist u v ≤ l) (n : ℕ) :
    ∀ D : Finset V, D.card = n → (∀ v ∈ D, f v ≠ 0) → (∀ v ∈ D, ∀ u, f u ≠ 0 → f u < f v → u ∈ D) →
      ∃ l : List V, l.Nodup ∧ (∀ v, v ∈ l ↔ v ∈ D) ∧ ∀ v, greedy G l v = if v ∈ D then f v else 0 := by
  induction n with
  | zero =>
    intro D hD _ _
    rw [card_eq_zero] at hD
    subst hD
    exact ⟨[], List.nodup_nil, by simp, by simp [greedy]⟩
  | succ n ih =>
    intro D hD hD0 hD1
    obtain ⟨v, hv, hmax⟩ := exists_max_image D f (card_pos.1 (by omega))
    obtain ⟨l, l1, l2, l3⟩ := ih (D.erase v) (by rw [card_erase_of_mem hv]; omega) (fun u hu => hD0 u (mem_of_mem_erase hu)) (by
      intro u hu w hw0 hw
      refine mem_erase.2 ⟨?_, hD1 u (mem_of_mem_erase hu) w hw0 hw⟩
      rintro rfl
      exact absurd (hmax u (mem_of_mem_erase hu)) (not_le.2 hw))
    have hc : nextColor G (greedy G l) v = f v := by
      refine le_antisymm (Nat.sInf_le ⟨Nat.one_le_iff_ne_zero.2 (hD0 v hv), fun u hu => ?_⟩) (le_csInf ⟨f v, ?_⟩ ?_)
      · rw [l3] at hu
        split_ifs at hu with h
        · rw [← hu]
          exact h1 u v (ne_of_mem_erase h) hu (hu ▸ hD0 v hv)
        · exact absurd hu.symm (hD0 v hv)
      · refine ⟨Nat.one_le_iff_ne_zero.2 (hD0 v hv), fun u hu => ?_⟩
        rw [l3] at hu
        split_ifs at hu with h
        · rw [← hu]
          exact h1 u v (ne_of_mem_erase h) hu (hu ▸ hD0 v hv)
        · exact absurd hu.symm (hD0 v hv)
      · rintro i ⟨hi1, hi2⟩
        by_contra hlt
        obtain ⟨u, hu1, hu2⟩ := h2 v i hi1 (not_le.1 hlt)
        have huD : u ∈ D.erase v := by
          refine mem_erase.2 ⟨?_, hD1 v hv u (by omega) (by omega)⟩
          rintro rfl
          omega
        exact absurd (hi2 u (by rw [l3, if_pos huD, hu1])) (not_lt.2 hu2)
    refine ⟨l ++ [v], ?_, fun u => ?_, fun u => ?_⟩
    · refine List.nodup_append.2 ⟨l1, List.nodup_singleton v, fun a ha b hb => ?_⟩
      rw [List.mem_singleton] at hb
      rw [hb]
      exact ne_of_mem_erase ((l2 a).1 ha)
    · rw [List.mem_append, List.mem_singleton, l2, mem_erase]
      constructor
      · rintro (h | rfl)
        · exact h.2
        · exact hv
      · intro h
        by_cases hu : u = v
        · exact Or.inr hu
        · exact Or.inl ⟨hu, h⟩
    · rw [greedy_append, hc]
      by_cases hu : u = v
      · subst hu
        rw [Function.update_self, if_pos hv]
      · rw [Function.update_of_ne hu, l3]
        simp only [mem_erase, ne_eq, hu, not_false_eq_true, true_and]

theorem gammaRho_set_finite [Finite V] : {k | ∃ l : List V, l.Nodup ∧ (∀ v, v ∈ l) ∧ ∃ v, greedy G l v = k}.Finite := by
  have := Fintype.ofFinite V
  refine ((List.finite_length_eq V (Fintype.card V)).biUnion (t := fun l => Set.range (greedy G l)) fun l _ => Set.finite_range _).subset ?_
  rintro k ⟨l, h1, h2, v, rfl⟩
  refine Set.mem_biUnion (x := l) ?_ ⟨v, rfl⟩
  change l.length = _
  rw [← List.toFinset_card_of_nodup h1, ← card_univ]
  congr 1
  ext v
  simp [h2]

theorem le_gammaRho [Fintype V] {f : V → ℕ} (h1 : ∀ u v, u ≠ v → f u = f v → f u ≠ 0 → (f u : ℕ∞) < G.edist u v)
    (h2 : ∀ v l, 1 ≤ l → l < f v → ∃ u, f u = l ∧ G.edist u v ≤ l) (v : V) (hv : f v ≠ 0) : f v ≤ gammaRho G := by
  obtain ⟨l, l1, l2, l3⟩ := exists_order h1 h2 _ (univ.filter fun v => f v ≠ 0) rfl (fun v hv => (mem_filter.1 hv).2)
    fun _ _ u hu _ => mem_filter.2 ⟨mem_univ _, hu⟩
  have hvD : v ∈ univ.filter fun v => f v ≠ 0 := mem_filter.2 ⟨mem_univ _, hv⟩
  refine le_csSup gammaRho_set_finite.bddAbove ⟨l ++ (univ.filter fun v => ¬ f v ≠ 0).toList, ?_, fun u => ?_, v, ?_⟩
  · refine List.nodup_append.2 ⟨l1, nodup_toList _, fun a ha b hb => ?_⟩
    rintro rfl
    exact (mem_filter.1 (mem_toList.1 hb)).2 (mem_filter.1 ((l2 a).1 ha)).2
  · rw [List.mem_append, l2, mem_toList, mem_filter, mem_filter]
    by_cases h : f u ≠ 0
    · exact Or.inl ⟨mem_univ _, h⟩
    · exact Or.inr ⟨mem_univ _, h⟩
  · rw [greedy_append_of_notMem, l3, if_pos hvD]
    intro h
    exact (mem_filter.1 (mem_toList.1 h)).2 hv

omit [DecidableEq V] in
/-- The packing chromatic number is attained. -/
theorem chiRho_spec [Finite V] (G : SimpleGraph V) : ∃ c, IsPackingColoring G c ∧ ∀ v, c v ≤ chiRho G := by
  have := Fintype.ofFinite V
  let e := Fintype.equivFin V
  exact Nat.sInf_mem (s := {k | ∃ c, IsPackingColoring G c ∧ ∀ v, c v ≤ k}) ⟨Fintype.card V, fun v => (e v).1 + 1,
    ⟨fun v => Nat.le_add_left _ _, fun u v huv h => absurd (e.injective (Fin.ext (Nat.succ_injective h))) huv⟩, fun v => (e v).2⟩

/-- The Grundy packing chromatic number is attained. -/
theorem gammaRho_spec [Fintype V] [Nonempty V] (G : SimpleGraph V) :
    ∃ l : List V, l.Nodup ∧ (∀ v, v ∈ l) ∧ (∃ v, greedy G l v = gammaRho G) := by
  obtain ⟨v⟩ := ‹Nonempty V›
  exact Nat.sSup_mem (s := {k | ∃ l : List V, l.Nodup ∧ (∀ v, v ∈ l) ∧ ∃ v, greedy G l v = k})
    ⟨_, univ.toList, nodup_toList _, fun v => mem_toList.2 (mem_univ v), v, rfl⟩ gammaRho_set_finite.bddAbove

end Greedy

/-! ## Distances in the corona -/

section Corona
variable {V : Type*} {H : SimpleGraph V}

theorem le_add_length {W : Type*} {G : SimpleGraph W} (φ : W → ℕ) (h : ∀ u v, G.Adj u v → φ u ≤ φ v + 1) {u v : W} (p : G.Walk u v) :
    φ u ≤ φ v + p.length := by
  induction p with
  | nil => simp
  | cons h' p ih =>
    have := h _ _ h'
    rw [SimpleGraph.Walk.length_cons]
    omega

theorem lt_edist {W : Type*} {G : SimpleGraph W} (φ : W → ℕ) (h : ∀ u v, G.Adj u v → φ u ≤ φ v + 1) {u v : W} {i : ℕ}
    (hi : φ v + i < φ u) : (i : ℕ∞) < G.edist u v := by
  by_contra hle
  have hle := not_lt.1 hle
  have hne : G.edist u v ≠ ⊤ := fun h => by rw [h, top_le_iff] at hle; exact ENat.natCast_ne_top i hle
  obtain ⟨p, hp⟩ := SimpleGraph.exists_walk_of_edist_ne_top hne
  rw [← hp] at hle
  have h1 : p.length ≤ i := by exact_mod_cast hle
  have := le_add_length φ h p
  omega

theorem dist_adj (hc : H.Connected) (w : V) {u v : V} (h : H.Adj u v) : H.dist u w ≤ H.dist v w + 1 := by
  have h1 := hc.dist_triangle (u := u) (v := v) (w := w)
  rw [SimpleGraph.dist_eq_one_iff_adj.2 h] at h1
  omega

theorem edist_ll (hc : H.Connected) {u v : V} {i : ℕ} (h : i < H.dist u v) : (i : ℕ∞) < (corona H).edist (.inl u) (.inl v) := by
  refine lt_edist (Sum.elim (fun x => H.dist x v) fun x => H.dist x v + 1) ?_ (by simpa using h)
  rintro (x | x) (y | y) hxy
  · exact dist_adj hc v hxy
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]; omega
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]; omega
  · exact hxy.elim

theorem edist_rl (hc : H.Connected) {u v : V} {i : ℕ} (h : i < H.dist u v + 1) : (i : ℕ∞) < (corona H).edist (.inr u) (.inl v) := by
  refine lt_edist (Sum.elim (fun x => H.dist x v) fun x => H.dist x v + 1) ?_ (by simpa using h)
  rintro (x | x) (y | y) hxy
  · exact dist_adj hc v hxy
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]; omega
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]; omega
  · exact hxy.elim

theorem edist_rr (hc : H.Connected) {u v : V} (huv : u ≠ v) {i : ℕ} (h : i < H.dist u v + 2) :
    (i : ℕ∞) < (corona H).edist (.inr u) (.inr v) := by
  classical
  refine lt_edist (Sum.elim (fun x => H.dist x v + 1) fun x => if x = v then 0 else H.dist x v + 2) ?_ (by simpa [huv] using h)
  rintro (x | x) (y | y) hxy
  · exact Nat.succ_le_succ (dist_adj hc v hxy)
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]
    split_ifs with h
    · rw [h, SimpleGraph.dist_self]
    · omega
  · obtain rfl : x = y := hxy
    simp only [Sum.elim_inl, Sum.elim_inr]
    split_ifs <;> omega
  · exact hxy.elim

theorem edist_ll_le (hc : H.Connected) {u v : V} {i : ℕ} (h : H.dist u v ≤ i) : (corona H).edist (.inl u) (.inl v) ≤ i := by
  obtain ⟨p, hp⟩ := hc.exists_walk_length_eq_dist u v
  let φ : H →g corona H := ⟨Sum.inl, fun h => h⟩
  refine (SimpleGraph.edist_le (p.map φ)).trans ?_
  rw [SimpleGraph.Walk.length_map, hp]
  exact_mod_cast h

theorem edist_leaf (H : SimpleGraph V) (v : V) : (corona H).edist (.inr v) (.inl v) ≤ (1 : ℕ) := by
  have h : (corona H).Adj (.inr v) (.inl v) := rfl
  exact_mod_cast (SimpleGraph.edist_eq_one_iff_adj.2 h).le

/-- A partial greedy coloring of `H` with the colors `2, 3, …` gives a lower bound for the corona. -/
theorem le_gammaRho_corona [Fintype V] [DecidableEq V] (hc : H.Connected) {f : V → ℕ} (h0 : ∀ v, f v ≠ 1)
    (h1 : ∀ u v, u ≠ v → f u = f v → f u ≠ 0 → f u < H.dist u v)
    (h2 : ∀ v l, 2 ≤ l → l < f v → ∃ u, f u = l ∧ H.dist u v ≤ l) (v : V) (hv : f v ≠ 0) : f v ≤ gammaRho (corona H) := by
  refine le_gammaRho (G := corona H) (f := Sum.elim f fun _ => 1) ?_ ?_ (.inl v) hv
  · rintro (u | u) (w | w) huw h h'
    · exact edist_ll hc (h1 u w (fun e => huw (congrArg _ e)) h h')
    · exact absurd h (h0 u)
    · exact absurd h.symm (h0 w)
    · have hne : u ≠ w := fun e => huw (congrArg _ e)
      exact edist_rr hc hne (by simp only [Sum.elim_inr]; omega)
  · rintro (w | w) l hl hlt
    · rcases Nat.lt_or_ge l 2 with h | h
      · obtain rfl : l = 1 := by omega
        exact ⟨.inr w, rfl, edist_leaf H w⟩
      · obtain ⟨u, hu1, hu2⟩ := h2 w l h hlt
        exact ⟨.inl u, hu1, edist_ll_le hc hu2⟩
    · simp only [Sum.elim_inr] at hlt
      omega

end Corona

/-! ## Distances in a tree -/

section Tree
variable {V : Type*} {H : SimpleGraph V}

theorem adj_or (hT : H.IsTree) {u v : V} (h : H.Adj u v) (y : V) : H.dist u y = H.dist v y + 1 ∨ H.dist v y = H.dist u y + 1 := by
  have h1 := dist_adj hT.connected y h
  have h2 := dist_adj hT.connected y h.symm
  have h3 := hT.dist_ne_of_adj y h
  rw [SimpleGraph.dist_comm, SimpleGraph.dist_comm (u := y)] at h3
  omega

/-- The neighbor of `b` towards `y`. -/
theorem exists_toward (hc : H.Connected) {b y : V} (h : b ≠ y) : ∃ c, H.Adj b c ∧ H.dist c y + 1 = H.dist b y := by
  obtain ⟨p, hp⟩ := hc.exists_walk_length_eq_dist b y
  cases p with
  | nil => exact absurd rfl h
  | cons h' p =>
    refine ⟨_, h', ?_⟩
    rw [SimpleGraph.Walk.length_cons] at hp
    have h1 := SimpleGraph.dist_le p
    have h2 := dist_adj hc y h'
    omega

/-- Only one neighbor of `b` is closer to `y`. -/
theorem branch (hT : H.IsTree) {b c c' y : V} (h : H.Adj b c) (h' : H.Adj b c') (hne : c ≠ c') (hy : H.dist c y + 1 = H.dist b y) :
    H.dist c' y = H.dist b y + 1 := by
  rcases adj_or hT h' y with h1 | h1
  · exfalso
    obtain ⟨p, hp⟩ := hT.connected.exists_walk_length_eq_dist c y
    obtain ⟨p', hp'⟩ := hT.connected.exists_walk_length_eq_dist c' y
    have q := (SimpleGraph.Walk.cons h p).isPath_of_length_eq_dist (by rw [SimpleGraph.Walk.length_cons]; omega)
    have q' := (SimpleGraph.Walk.cons h' p').isPath_of_length_eq_dist (by rw [SimpleGraph.Walk.length_cons]; omega)
    have e := congrArg Subtype.val ((hT.isAcyclic.subsingleton_path b y).elim ⟨_, q⟩ ⟨_, q'⟩)
    have e' := congrArg SimpleGraph.Walk.snd e
    simp only [SimpleGraph.Walk.snd_cons] at e'
    exact hne e'
  · exact h1

/-- If `y` and `z` lie in different directions from `b`, the path between them goes through `b`. -/
theorem dist_through (hT : H.IsTree) {y z : V} (n : ℕ) : ∀ b c, H.dist b z = n → H.Adj b c → H.dist c y + 1 = H.dist b y →
    H.dist c z = H.dist b z + 1 → H.dist z y = H.dist b z + H.dist b y := by
  induction n with
  | zero =>
    intro b c hn _ _ _
    obtain rfl := hT.connected.dist_eq_zero_iff.1 hn
    rw [hn, zero_add]
  | succ n ih =>
    intro b c hn hbc hy hz
    obtain ⟨e, he1, he2⟩ := exists_toward hT.connected (b := b) (y := z) (fun h => by rw [h, SimpleGraph.dist_self] at hn; omega)
    have hce : c ≠ e := by rintro rfl; omega
    have h1 := branch hT hbc he1 hce hy
    have h2 := ih e b (by omega) he1.symm h1.symm (by omega)
    omega

theorem dist_parity (hT : H.IsTree) (r u v : V) : (H.dist u v + H.dist r u + H.dist r v) % 2 = 0 := by
  obtain ⟨p, -⟩ := hT.connected.exists_walk_length_eq_dist u v
  induction p with
  | nil => rw [SimpleGraph.dist_self]; omega
  | @cons u w v h p ih =>
    have h1 := adj_or hT h v
    have h2 := adj_or hT h r
    rw [SimpleGraph.dist_comm (u := u) (v := r), SimpleGraph.dist_comm (u := w) (v := r)] at h2
    omega

theorem dist_two (hc : H.Connected) {b u v : V} (h : H.Adj b u) (h' : H.Adj b v) : H.dist u v ≤ 2 := by
  have h1 := dist_adj hc v h.symm
  rw [SimpleGraph.dist_eq_one_iff_adj.2 h'] at h1
  exact h1

theorem common_neighbor (hc : H.Connected) {u v : V} (h : H.dist u v = 2) : ∃ m, H.Adj u m ∧ H.Adj m v := by
  obtain ⟨m, h1, h2⟩ := exists_toward hc (b := u) (y := v) (fun h' => by rw [h', SimpleGraph.dist_self] at h; omega)
  exact ⟨m, h1, SimpleGraph.dist_eq_one_iff_adj.1 (by omega)⟩

end Tree

/-! ## Colorings of one side of the tree without the color 3 -/

section Side
variable {V : Type*} [Fintype V] [DecidableEq V] {H : SimpleGraph V}

/-- `c` colors exactly the vertices of `X`, with colors `2, 4, 5, …, k`. -/
structure Col (H : SimpleGraph V) (k : ℕ) (X : Finset V) (c : V → ℕ) : Prop where
  zero : ∀ v, v ∉ X → c v = 0
  two : ∀ v ∈ X, 2 ≤ c v
  le : ∀ v ∈ X, c v ≤ k
  three : ∀ v, c v ≠ 3
  pack : ∀ u v, u ≠ v → c u = c v → c u ≠ 0 → c u < H.dist u v

omit [Fintype V] in
theorem Col.mem {k : ℕ} {X : Finset V} {c : V → ℕ} (h : Col H k X c) {v : V} (hv : c v ≠ 0) : v ∈ X := by
  by_contra h'
  exact hv (h.zero v h')

omit [DecidableEq V] in
/-- Lemma 5 of the report, for the vertices at even distance from `r`. -/
theorem chiRho_le (hT : H.IsTree) (r : V) {k : ℕ} {c : V → ℕ} (hk : 3 ≤ k) (h : Col H k (univ.filter fun v => H.dist r v % 2 = 0) c) :
    chiRho (corona H) ≤ k := by
  have hc := hT.connected
  have hA : ∀ v, H.dist r v % 2 = 0 → v ∈ univ.filter fun v => H.dist r v % 2 = 0 := fun v hv => mem_filter.2 ⟨mem_univ _, hv⟩
  refine Nat.sInf_le ⟨Sum.elim (fun v => if H.dist r v % 2 = 0 then c v else 1) (fun v => if H.dist r v % 2 = 0 then 1 else 3), ⟨?_, ?_⟩, ?_⟩
  · rintro (v | v) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> split_ifs with hv
    · have := h.two v (hA v hv); omega
    · exact le_rfl
    · exact le_rfl
    · omega
  · rintro (u | u) (v | v) huv <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> have hp := dist_parity hT r u v <;> intro he
    · have hne : u ≠ v := fun e => huv (congrArg _ e)
      have hpos := hc.pos_dist_of_ne hne
      split_ifs at he ⊢ with hu hv hv
      · exact edist_ll hc (h.pack u v hne he (by have := h.two u (hA u hu); omega))
      · have := h.two u (hA u hu); omega
      · have := h.two v (hA v hv); omega
      · exact edist_ll hc (by omega)
    · rw [SimpleGraph.edist_comm]
      split_ifs at he ⊢ with hu hv hv
      · have := h.two u (hA u hu); omega
      · exact absurd he (h.three u)
      · have : u ≠ v := by rintro rfl; exact hu hv
        have := hc.pos_dist_of_ne this.symm
        exact edist_rl hc (by omega)
      · omega
    · split_ifs at he ⊢ with hu hv hv
      · have := h.two v (hA v hv); omega
      · have : u ≠ v := by rintro rfl; exact hv hu
        have := hc.pos_dist_of_ne this
        exact edist_rl hc (by omega)
      · exact absurd he.symm (h.three v)
      · omega
    · have hne : u ≠ v := fun e => huv (congrArg _ e)
      have hpos := hc.pos_dist_of_ne hne
      split_ifs at he ⊢ with hu hv hv
      · exact edist_rr hc hne (by omega)
      · omega
      · omega
      · exact edist_rr hc hne (by omega)
  · rintro (v | v) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> split_ifs with hv
    · exact h.le v (hA v hv)
    · omega
    · omega
    · omega

/-- A coloring of `R \ {a}` with the least sum of the colors. -/
structure Good (H : SimpleGraph V) (Q : ℕ) (R : Finset V) (a : V) (c : V → ℕ) : Prop extends Col H Q (R.erase a) c where
  min : ∀ c', Col H Q (R.erase a) c' → ∑ v, c v ≤ ∑ v, c' v

theorem exists_good {Q : ℕ} {R : Finset V} {a : V} (h : ∃ c, Col H Q (R.erase a) c) : ∃ c, Good H Q R a c := by
  classical
  have h' : ∃ n, ∃ c, Col H Q (R.erase a) c ∧ ∑ v, c v = n := by
    obtain ⟨c, hc⟩ := h
    exact ⟨_, c, hc, rfl⟩
  obtain ⟨c, hc, hn⟩ := Nat.find_spec h'
  exact ⟨c, hc, fun c' hc' => hn.le.trans (Nat.find_min' h' ⟨c', hc', rfl⟩)⟩

omit [Fintype V] in
/-- Changing the color of one vertex. -/
theorem Col.update {k : ℕ} {X : Finset V} {c : V → ℕ} (h : Col H k X c) (v : V) {l : ℕ} (hl2 : 2 ≤ l) (hlk : l ≤ k) (hl3 : l ≠ 3)
    (hno : ∀ u, u ≠ v → c u = l → l < H.dist u v) : Col H k (insert v X) (Function.update c v l) := by
  refine ⟨fun u hu => ?_, fun u hu => ?_, fun u hu => ?_, fun u => ?_, fun u w huw he h0 => ?_⟩
  · rw [mem_insert, not_or] at hu
    rw [Function.update_of_ne hu.1, h.zero u hu.2]
  · by_cases huv : u = v
    · rw [huv, Function.update_self]; exact hl2
    · rw [Function.update_of_ne huv]; exact h.two u ((mem_insert.1 hu).resolve_left huv)
  · by_cases huv : u = v
    · rw [huv, Function.update_self]; exact hlk
    · rw [Function.update_of_ne huv]; exact h.le u ((mem_insert.1 hu).resolve_left huv)
  · by_cases huv : u = v
    · rw [huv, Function.update_self]; exact hl3
    · rw [Function.update_of_ne huv]; exact h.three u
  · by_cases huv : u = v
    · subst huv
      rw [Function.update_self, Function.update_of_ne huw.symm] at he
      rw [Function.update_self, SimpleGraph.dist_comm]
      exact hno w huw.symm he.symm
    · by_cases hwv : w = v
      · subst hwv
        rw [Function.update_self, Function.update_of_ne huv] at he
        rw [Function.update_of_ne huv, he]
        exact hno u huv he
      · rw [Function.update_of_ne huv, Function.update_of_ne hwv] at he
        rw [Function.update_of_ne huv] at h0 ⊢
        exact h.pack u w huw he h0

theorem Good.greedy {Q : ℕ} {R : Finset V} {a : V} {c : V → ℕ} (h : Good H Q R a c) {v : V} {l : ℕ} (hl2 : 2 ≤ l) (hl3 : l ≠ 3)
    (hlv : l < c v) : ∃ u, c u = l ∧ H.dist u v ≤ l := by
  by_contra hno
  push Not at hno
  have hv : v ∈ R.erase a := h.mem (by omega)
  have h1 := h.toCol.update v hl2 (hlv.le.trans (h.le v hv)) hl3 fun u _ hu => hno u hu
  rw [insert_eq_of_mem hv] at h1
  have h2 := h.min _ h1
  have h3 : ∑ u, Function.update c v l u < ∑ u, c u := by
    refine sum_lt_sum (fun u _ => ?_) ⟨v, mem_univ v, by rwa [Function.update_self]⟩
    by_cases huv : u = v
    · rw [huv, Function.update_self]; exact hlv.le
    · rw [Function.update_of_ne huv]
  omega

/-- Property (1) of the report. -/
theorem Good.blocked {Q : ℕ} {R : Finset V} {a : V} {c : V → ℕ} (h : Good H Q R a c) (ha : a ∈ R) (hR : ¬ ∃ c, Col H Q R c) {l : ℕ}
    (hl2 : 2 ≤ l) (hl3 : l ≠ 3) (hlQ : l ≤ Q) : ∃ y, c y = l ∧ H.dist y a ≤ l := by
  by_contra hno
  push Not at hno
  have h1 := h.toCol.update a hl2 hlQ hl3 fun u _ hu => hno u hu
  rw [insert_erase ha] at h1
  exact hR ⟨_, h1⟩

/-- Exchanging the colors of two vertices. -/
theorem Good.swap {Q : ℕ} {R : Finset V} {a : V} {c : V → ℕ} (h : Good H Q R a c) {x z : V} (hx : x ∈ R.erase a) (hz : z ∈ R.erase a)
    (h1 : ∀ y, y ≠ x → y ≠ z → c y = c x → c x < H.dist z y) (h2 : ∀ y, y ≠ x → y ≠ z → c y = c z → c z < H.dist x y) (h3 : c x ≠ c z) :
    Good H Q R a fun v => c (Equiv.swap x z v) := by
  have hmem : ∀ v, Equiv.swap x z v ∈ R.erase a ↔ v ∈ R.erase a := by
    intro v
    by_cases hvx : v = x
    · subst hvx; rw [Equiv.swap_apply_left]; exact iff_of_true hz hx
    · by_cases hvz : v = z
      · subst hvz; rw [Equiv.swap_apply_right]; exact iff_of_true hx hz
      · rw [Equiv.swap_apply_of_ne_of_ne hvx hvz]
  refine ⟨⟨fun v hv => h.zero _ fun h' => hv ((hmem v).1 h'), fun v hv => h.two _ ((hmem v).2 hv), fun v hv => h.le _ ((hmem v).2 hv),
    fun v => h.three _, ?_⟩, fun c' hc' => ?_⟩
  · have key : ∀ v, v = x ∧ c (Equiv.swap x z v) = c z ∨ v = z ∧ c (Equiv.swap x z v) = c x ∨ v ≠ x ∧ v ≠ z ∧ c (Equiv.swap x z v) = c v := by
      intro v
      by_cases hvx : v = x
      · subst hvx; exact Or.inl ⟨rfl, by rw [Equiv.swap_apply_left]⟩
      · by_cases hvz : v = z
        · subst hvz; exact Or.inr (Or.inl ⟨rfl, by rw [Equiv.swap_apply_right]⟩)
        · exact Or.inr (Or.inr ⟨hvx, hvz, by rw [Equiv.swap_apply_of_ne_of_ne hvx hvz]⟩)
    intro u v huv he h0
    rcases key u with ⟨hu, eu⟩ | ⟨hu, eu⟩ | ⟨hu, hu', eu⟩ <;> rcases key v with ⟨hv, ev⟩ | ⟨hv, ev⟩ | ⟨hv, hv', ev⟩ <;> rw [eu] at he h0 ⊢ <;>
      rw [ev] at he
    · exact absurd (hu.trans hv.symm) huv
    · exact absurd he.symm h3
    · rw [hu]; exact h2 v hv hv' he.symm
    · exact absurd he h3
    · exact absurd (hu.trans hv.symm) huv
    · rw [hu]; exact h1 v hv hv' he.symm
    · rw [hv, SimpleGraph.dist_comm, he]; exact h2 u hu hu' he
    · rw [hv, SimpleGraph.dist_comm, he]; exact h1 u hu hu' he
    · exact h.pack u v huv he h0
  · rw [Equiv.sum_comp (Equiv.swap x z) c]
    exact h.min c' hc'

/-- The end of the standard order: a vertex `w` that sees all colors up to `Q + 1` gets the color `Q + 2`. -/
theorem finish (hT : H.IsTree) {Q : ℕ} (hQ : 3 ≤ Q) {R : Finset V} {a : V} {c : V → ℕ} (h : Good H Q R a c) (ha : a ∈ R)
    (hR : ¬ ∃ c, Col H Q R c) (hRR : ∀ u ∈ R, ∀ v ∈ R, H.dist u v % 2 = 0) {p₀ y₀ : V} (hy₀ : c y₀ = 2) (hp₀ : H.Adj p₀ y₀) {w : V}
    (hwR : w ∉ R) (hwp : w ≠ p₀) (hwP : ∀ y ∈ R, H.dist w y % 2 = 1 → H.dist w p₀ < 4) (hw3 : H.dist p₀ w ≤ 3) (hwa : H.dist a w ≤ Q + 1)
    (hw : ∀ l, 2 ≤ l → l ≠ 3 → l ≤ Q → ∃ y, c y = l ∧ H.dist y w ≤ l) : Q + 2 ≤ gammaRho (corona H) := by
  classical
  have hc := hT.connected
  have hcR : ∀ v, c v ≠ 0 → v ∈ R ∧ v ≠ a := fun v hv => ⟨mem_of_mem_erase (h.mem hv), ne_of_mem_erase (h.mem hv)⟩
  let N : Finset V := univ.filter fun m => ∃ y, c y = 2 ∧ H.Adj m y
  -- a maximal set with mutual distances at least 4
  obtain ⟨P, hP, hPmax⟩ := exists_max_image (N.powerset.filter fun P => p₀ ∈ P ∧ ∀ u ∈ P, ∀ v ∈ P, u ≠ v → 4 ≤ H.dist u v) card
    ⟨{p₀}, mem_filter.2 ⟨mem_powerset.2 (singleton_subset_iff.2 (mem_filter.2 ⟨mem_univ _, y₀, hy₀, hp₀⟩)), mem_singleton_self _, by
      intro u hu v hv huv
      rw [mem_singleton] at hu hv
      exact absurd (hu.trans hv.symm) huv⟩⟩
  obtain ⟨hPN, hp₀P, hP4⟩ := mem_filter.1 hP
  have hPN := mem_powerset.1 hPN
  have hN : ∀ m ∈ N, ∃ y, c y = 2 ∧ H.Adj m y := fun m hm => (mem_filter.1 hm).2
  have hNodd : ∀ m ∈ N, ∀ r ∈ R, H.dist m r % 2 = 1 := by
    intro m hm r hr
    obtain ⟨y, hy, hmy⟩ := hN m hm
    have h1 := hRR y (hcR y (by omega)).1 r hr
    have := adj_or hT hmy r
    omega
  have hNN : ∀ m ∈ N, ∀ m' ∈ N, H.dist m m' % 2 = 0 := by
    intro m hm m' hm'
    obtain ⟨y, hy, hmy⟩ := hN m hm
    have h1 := hNodd m' hm' y (hcR y (by omega)).1
    have := adj_or hT hmy m'
    rw [SimpleGraph.dist_comm] at h1
    omega
  have hnear : ∀ m ∈ N, ∃ p ∈ P, H.dist p m ≤ 2 := by
    intro m hm
    by_contra hno
    push Not at hno
    have hmP : m ∉ P := fun h' => by have := hno m h'; rw [SimpleGraph.dist_self] at this; omega
    have hfar : ∀ p ∈ P, 4 ≤ H.dist p m := fun p hp => by have := hno p hp; have := hNN p (hPN hp) m hm; omega
    have := hPmax (insert m P) (mem_filter.2 ⟨mem_powerset.2 (insert_subset hm hPN), mem_insert_of_mem hp₀P, by
      intro u hu v hv huv
      rcases mem_insert.1 hu with hu' | hu' <;> rcases mem_insert.1 hv with hv' | hv'
      · exact absurd (hu'.trans hv'.symm) huv
      · rw [hu', SimpleGraph.dist_comm]; exact hfar v hv'
      · rw [hv']; exact hfar u hu'
      · exact hP4 u hu' v hv' huv⟩)
    rw [card_insert_of_notMem hmP] at this
    omega
  have hPR : ∀ p ∈ P, p ∉ R := fun p hp hpR => by
    have := hNodd p (hPN hp) p hpR
    rw [SimpleGraph.dist_self] at this
    omega
  have hwP' : w ∉ P := fun hwP' => by
    have h1 := hP4 w hwP' p₀ hp₀P hwp
    have h2 := hwP a ha (hNodd w (hPN hwP') a ha)
    omega
  have hwa' : w ≠ a := fun e => hwR (e ▸ ha)
  -- a vertex of `R` at distance at most 2 from color 2 sees color 3
  have h3near : ∀ r ∈ R, (∃ y, c y = 2 ∧ y ≠ r ∧ H.dist y r ≤ 2) → ∃ p ∈ P, H.dist p r ≤ 3 := by
    rintro r hr ⟨y, hy, hyr, hd⟩
    have h1 := hRR y (hcR y (by omega)).1 r hr
    have h2 := hc.pos_dist_of_ne hyr
    obtain ⟨m, hm1, hm2⟩ := common_neighbor hc (show H.dist y r = 2 by omega)
    obtain ⟨p, hp, hpm⟩ := hnear m (mem_filter.2 ⟨mem_univ _, y, hy, hm1.symm⟩)
    refine ⟨p, hp, ?_⟩
    have h3 := hc.dist_triangle (u := p) (v := m) (w := r)
    rw [SimpleGraph.dist_eq_one_iff_adj.2 hm2] at h3
    omega
  let f : V → ℕ := fun u => if u = w then Q + 2 else if u = a then Q + 1 else if u ∈ P then 3 else c u
  have fw : f w = Q + 2 := if_pos rfl
  have fa : f a = Q + 1 := (if_neg hwa'.symm).trans (if_pos rfl)
  have fP : ∀ p ∈ P, f p = 3 := fun p hp => by
    have h1 : p ≠ w := fun e => hwP' (e ▸ hp)
    have h2 : p ≠ a := fun e => hPR p hp (e ▸ ha)
    simp only [f, if_neg h1, if_neg h2, if_pos hp]
  have fc : ∀ v, c v ≠ 0 → f v = c v := fun v hv => by
    obtain ⟨h1, h2⟩ := hcR v hv
    have h3 : v ≠ w := fun e => hwR (e ▸ h1)
    have h4 : v ∉ P := fun h' => hPR v h' h1
    simp only [f, if_neg h3, if_neg h2, if_neg h4]
  have cases : ∀ v, v = w ∧ f v = Q + 2 ∨ v = a ∧ f v = Q + 1 ∨ v ∈ P ∧ f v = 3 ∨ f v = 0 ∨
      (v ∈ R ∧ v ≠ a ∧ f v = c v ∧ 2 ≤ c v ∧ c v ≤ Q ∧ c v ≠ 3) := by
    intro v
    by_cases h1 : v = w
    · exact Or.inl ⟨h1, h1 ▸ fw⟩
    by_cases h2 : v = a
    · exact Or.inr (Or.inl ⟨h2, h2 ▸ fa⟩)
    by_cases h3 : v ∈ P
    · exact Or.inr (Or.inr (Or.inl ⟨h3, fP v h3⟩))
    have h4 : f v = c v := by simp only [f, if_neg h1, if_neg h2, if_neg h3]
    by_cases h5 : c v = 0
    · exact Or.inr (Or.inr (Or.inr (Or.inl (h4.trans h5))))
    · have h6 := h.mem h5
      exact Or.inr (Or.inr (Or.inr (Or.inr ⟨mem_of_mem_erase h6, h2, h4, h.two v h6, h.le v h6, h.three v⟩)))
  have := le_gammaRho_corona (f := f) hc (fun v => by rcases cases v with h' | h' | h' | h' | h' <;> omega) ?_ ?_ w (by omega)
  · rwa [fw] at this
  · intro u v huv he h0
    rcases cases u with ⟨u1, u2⟩ | ⟨u1, u2⟩ | ⟨u1, u2⟩ | u2 | ⟨u1, u3, u2, u4, u5, u6⟩ <;>
      rcases cases v with ⟨v1, v2⟩ | ⟨v1, v2⟩ | ⟨v1, v2⟩ | v2 | ⟨v1, v3, v2, v4, v5, v6⟩ <;> try omega
    · exact absurd (u1.trans v1.symm) huv
    · exact absurd (u1.trans v1.symm) huv
    · have := hP4 u u1 v v1 huv; omega
    · rw [u2]; exact h.pack u v huv (by omega) (by omega)
  · intro v l hl hlt
    have hcl : ∀ y, c y = l → f y = l := fun y hy => (fc y (by omega)).trans hy
    rcases cases v with ⟨v1, v2⟩ | ⟨v1, v2⟩ | ⟨v1, v2⟩ | v2 | ⟨v1, v3, v2, v4, v5, v6⟩
    · rw [v1]
      by_cases h1 : l = Q + 1
      · exact ⟨a, by omega, by omega⟩
      by_cases h3 : l = 3
      · exact ⟨p₀, by rw [fP p₀ hp₀P, h3], by omega⟩
      obtain ⟨y, y1, y2⟩ := hw l hl h3 (by omega)
      exact ⟨y, hcl y y1, y2⟩
    · rw [v1]
      by_cases h3 : l = 3
      · obtain ⟨y, y1, y2⟩ := h.blocked ha hR le_rfl (by omega) (by omega)
        obtain ⟨p, hp, hpa⟩ := h3near a ha ⟨y, y1, (hcR y (by omega)).2, y2⟩
        exact ⟨p, by rw [fP p hp, h3], by omega⟩
      obtain ⟨y, y1, y2⟩ := h.blocked ha hR hl h3 (by omega)
      exact ⟨y, hcl y y1, y2⟩
    · obtain rfl : l = 2 := by omega
      obtain ⟨y, y1, y2⟩ := hN v (hPN v1)
      exact ⟨y, hcl y y1, by rw [SimpleGraph.dist_eq_one_iff_adj.2 y2.symm]; omega⟩
    · omega
    · by_cases h3 : l = 3
      · obtain ⟨y, y1, y2⟩ := h.greedy (v := v) le_rfl (by omega) (show 2 < c v by omega)
        obtain ⟨p, hp, hpa⟩ := h3near v v1 ⟨y, y1, by rintro rfl; omega, y2⟩
        exact ⟨p, by rw [fP p hp, h3], by omega⟩
      obtain ⟨y, y1, y2⟩ := h.greedy hl h3 (show l < c v by omega)
      exact ⟨y, hcl y y1, y2⟩

/-- Cases 1 and 2b of the report: `b` gets the largest color. -/
theorem case_one (hT : H.IsTree) {Q : ℕ} (hQ : 3 ≤ Q) {R : Finset V} {a : V} {c : V → ℕ} (h : Good H Q R a c) (ha : a ∈ R)
    (hR : ¬ ∃ c, Col H Q R c) (hRR : ∀ u ∈ R, ∀ v ∈ R, H.dist u v % 2 = 0) {b : V} (hab : H.Adj a b)
    (hb : ∀ y ∈ R, y ≠ a → H.dist b y + 1 = H.dist a y) {p y m : V} (hy : c y = 2) (hpy : H.Adj p y) (hpb : p ≠ b) (hbm : H.Adj b m)
    (hmp : H.Adj m p) : Q + 2 ≤ gammaRho (corona H) := by
  have hc := hT.connected
  have h2 : H.dist b p ≤ 2 := dist_two hc hbm.symm hmp
  have h1 : H.dist a b = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hab
  refine finish hT hQ h ha hR hRR hy hpy (w := b) (fun hbR => ?_) hpb.symm (fun _ _ _ => by omega) (by rw [SimpleGraph.dist_comm]; omega)
    (by omega) fun l hl2 hl3 hlQ => ?_
  · have := hRR a ha b hbR; omega
  · obtain ⟨z, z1, z2⟩ := h.blocked ha hR hl2 hl3 hlQ
    have hz := h.mem (v := z) (by omega)
    have := hb z (mem_of_mem_erase hz) (ne_of_mem_erase hz)
    refine ⟨z, z1, ?_⟩
    rw [SimpleGraph.dist_comm] at z2 ⊢
    omega

end Side

/-! ## Theorem 2 -/

section Main
variable {V : Type*} [Fintype V] [DecidableEq V] {H : SimpleGraph V}

/-- Three mutually close vertices. -/
theorem four_le_gammaRho (hc : H.Connected) (h3 : 3 ≤ Fintype.card V) : 4 ≤ gammaRho (corona H) := by
  obtain ⟨b, u, v, huv, hu, hv⟩ : ∃ b u v, u ≠ v ∧ H.Adj b u ∧ H.Adj b v := by
    by_contra hno
    push Not at hno
    obtain ⟨r⟩ := hc.nonempty
    have hall : ∀ x, H.dist r x ≤ 1 := by
      intro x
      by_contra hx
      obtain ⟨e, e1, e2⟩ := exists_toward hc (b := r) (y := x) (fun h => by rw [h, SimpleGraph.dist_self] at hx; omega)
      obtain ⟨g, g1, g2⟩ := exists_toward hc (b := e) (y := x) (fun h => by rw [h, SimpleGraph.dist_self] at e2; omega)
      exact hno e r g (by rintro rfl; omega) e1.symm g1
    have hle : (univ.erase r).card ≤ 1 := by
      refine card_le_one.2 fun x hx y hy => ?_
      by_contra hxy
      have hadj : ∀ z ∈ univ.erase r, H.Adj r z := fun z hz =>
        SimpleGraph.dist_eq_one_iff_adj.1 (le_antisymm (hall z) (hc.pos_dist_of_ne (ne_of_mem_erase hz).symm))
      exact hno r x y hxy (hadj x hx) (hadj y hy)
    rw [card_erase_of_mem (mem_univ r), card_univ] at hle
    omega
  have hbu : b ≠ u := hu.ne
  have hbv : b ≠ v := hv.ne
  have d1 : H.dist b v = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hv
  have d2 : H.dist b u = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hu
  have d3 := dist_two hc hu hv
  let f : V → ℕ := fun x => if x = v then 4 else if x = u then 3 else if x = b then 2 else 0
  have fv : f v = 4 := if_pos rfl
  have fu : f u = 3 := by simp [f, huv]
  have fb : f b = 2 := by simp [f, hbu, hbv]
  have cases : ∀ x, x = v ∧ f x = 4 ∨ x = u ∧ f x = 3 ∨ x = b ∧ f x = 2 ∨ f x = 0 := by
    intro x
    simp only [f]
    split_ifs with h1 h2 h3
    · exact Or.inl ⟨h1, rfl⟩
    · exact Or.inr (Or.inl ⟨h2, rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨h3, rfl⟩))
    · exact Or.inr (Or.inr (Or.inr rfl))
  have := le_gammaRho_corona (f := f) hc (fun x => by rcases cases x with h | h | h | h <;> omega) ?_ ?_ v (by omega)
  · rwa [fv] at this
  · intro x y hxy he h0
    rcases cases x with ⟨x1, x2⟩ | ⟨x1, x2⟩ | ⟨x1, x2⟩ | x2 <;> rcases cases y with ⟨y1, y2⟩ | ⟨y1, y2⟩ | ⟨y1, y2⟩ | y2 <;>
      first
      | omega
      | exact absurd (x1.trans y1.symm) hxy
  · intro x l hl hlt
    rcases cases x with ⟨x1, x2⟩ | ⟨x1, x2⟩ | ⟨x1, x2⟩ | x2
    · rw [x1]
      rcases (show l = 2 ∨ l = 3 by omega) with rfl | rfl
      · exact ⟨b, fb, by omega⟩
      · exact ⟨u, fu, by omega⟩
    · obtain rfl : l = 2 := by omega
      exact ⟨b, fb, by rw [x1]; omega⟩
    · omega
    · omega

/-- The set of the colors `2, 4, 5, …, k`. -/
def S (k : ℕ) : Finset ℕ := (Icc 2 k).erase 3

theorem mem_S {k i : ℕ} : i ∈ S k ↔ 2 ≤ i ∧ i ≤ k ∧ i ≠ 3 := by
  simp only [S, mem_erase, mem_Icc]
  tauto

omit [Fintype V] in
/-- Different colors for all vertices of a small set. -/
theorem exists_col_of_card (H : SimpleGraph V) {k : ℕ} {X : Finset V} (h : X.card ≤ (S k).card) : ∃ c, Col H k X c := by
  classical
  obtain ⟨g⟩ : Nonempty (X ↪ S k) := Function.Embedding.nonempty_of_card_le (by simpa using h)
  let c : V → ℕ := fun v => if hv : v ∈ X then (g ⟨v, hv⟩).1 else 0
  have hc : ∀ v (hv : v ∈ X), c v = (g ⟨v, hv⟩).1 := fun v hv => dif_pos hv
  have hc0 : ∀ v, v ∉ X → c v = 0 := fun v hv => dif_neg hv
  have hS : ∀ v ∈ X, c v ∈ S k := fun v hv => by rw [hc v hv]; exact (g ⟨v, hv⟩).2
  refine ⟨c, hc0, fun v hv => (mem_S.1 (hS v hv)).1, fun v hv => (mem_S.1 (hS v hv)).2.1, fun v => ?_, fun u v huv he h0 => ?_⟩
  · by_cases hv : v ∈ X
    · exact (mem_S.1 (hS v hv)).2.2
    · rw [hc0 v hv]; omega
  · have hu : u ∈ X := by by_contra h'; exact h0 (hc0 u h')
    have hv : v ∈ X := by by_contra h'; exact h0 (he.trans (hc0 v h'))
    rw [hc u hu, hc v hv] at he
    exact absurd (congrArg Subtype.val (g.injective (Subtype.ext he))) huv

/-- The main step: a critical set on one side of a tree that is not a star. -/
theorem main_step (hT : H.IsTree) (r : V) (hstar : ∀ b, ∃ z m, H.Adj b z ∧ H.Adj z m ∧ m ≠ b) {Q : ℕ} (hQ : 3 ≤ Q)
    (hA : ¬ ∃ c, Col H Q (univ.filter fun v => H.dist r v % 2 = 0) c)
    (hA' : ∃ c, Col H (Q + 1) (univ.filter fun v => H.dist r v % 2 = 0) c) : Q + 2 ≤ gammaRho (corona H) := by
  classical
  have hc := hT.connected
  -- the critical set
  obtain ⟨R, hR, hRmin⟩ := exists_min_image ((univ.filter fun v => H.dist r v % 2 = 0).powerset.filter fun R => ¬ ∃ c, Col H Q R c) card
    ⟨_, mem_filter.2 ⟨mem_powerset_self _, hA⟩⟩
  obtain ⟨hRA, hR⟩ := mem_filter.1 hR
  have hRA := mem_powerset.1 hRA
  have hReven : ∀ u ∈ R, H.dist r u % 2 = 0 := fun u hu => (mem_filter.1 (hRA hu)).2
  have hRR : ∀ u ∈ R, ∀ v ∈ R, H.dist u v % 2 = 0 := by
    intro u hu v hv
    have := dist_parity hT r u v
    have := hReven u hu
    have := hReven v hv
    omega
  have hgood : ∀ a ∈ R, ∃ c, Good H Q R a c := by
    intro a ha
    refine exists_good ?_
    by_contra hno
    have := hRmin (R.erase a) (mem_filter.2 ⟨mem_powerset.2 ((erase_subset _ _).trans hRA), hno⟩)
    rw [card_erase_of_mem ha] at this
    have := card_pos.2 ⟨a, ha⟩
    omega
  have hcard : (S Q).card < R.card := by
    by_contra h
    exact hR (exists_col_of_card H (not_lt.1 h))
  have hSpos : 0 < (S Q).card := card_pos.2 ⟨2, mem_S.2 ⟨le_rfl, by omega, by omega⟩⟩
  -- two vertices of `R` at the largest distance
  obtain ⟨⟨a, a₂⟩, haa, hmax⟩ := exists_max_image (R ×ˢ R) (fun p => H.dist p.1 p.2) (by
    obtain ⟨u, hu⟩ := card_pos.1 (by omega : 0 < R.card)
    exact ⟨(u, u), mem_product.2 ⟨hu, hu⟩⟩)
  obtain ⟨ha, ha₂⟩ := mem_product.1 haa
  simp only at ha ha₂ hmax
  have hmax' : ∀ u ∈ R, ∀ v ∈ R, H.dist u v ≤ H.dist a a₂ := fun u hu v hv => hmax (u, v) (mem_product.2 ⟨hu, hv⟩)
  have hne : a ≠ a₂ := by
    rintro rfl
    obtain ⟨u, hu, v, hv, huv⟩ := one_lt_card.1 (by omega : 1 < R.card)
    have := hmax' u hu v hv
    rw [SimpleGraph.dist_self] at this
    have := hc.pos_dist_of_ne huv
    omega
  obtain ⟨b, hab, hb2⟩ := exists_toward hc hne
  have hb : ∀ y ∈ R, y ≠ a → H.dist b y + 1 = H.dist a y := by
    intro y hy hya
    rcases adj_or hT hab y with h | h
    · exact h.symm
    · exfalso
      have h1 := dist_through hT _ a b rfl hab hb2 h
      have h2 := hmax' y hy a₂ ha₂
      have h3 := hc.pos_dist_of_ne hya.symm
      omega
  have hbodd : ∀ y ∈ R, H.dist b y % 2 = 1 := by
    intro y hy
    have := hRR a ha y hy
    have := adj_or hT hab y
    omega
  have hbR : b ∉ R := fun h => by have := hbodd b h; rw [SimpleGraph.dist_self] at this; omega
  by_cases hall : ∀ y ∈ R, H.Adj b y
  · -- all vertices of `R` are neighbors of `b`
    have hRb : ∀ y, H.Adj b y → y ∈ R := by
      obtain ⟨c, hcol⟩ := hA'
      have hbr : H.dist r b % 2 = 1 := by
        have h1 := dist_parity hT r b a
        have := hReven a ha
        have := hbodd a ha
        omega
      let M : Finset V := univ.filter fun y => H.Adj b y
      have hM : ∀ y ∈ M, H.Adj b y := fun y hy => (mem_filter.1 hy).2
      have hMA : ∀ y ∈ M, y ∈ univ.filter fun v => H.dist r v % 2 = 0 := by
        intro y hy
        have h1 := dist_parity hT r b y
        rw [SimpleGraph.dist_eq_one_iff_adj.2 (hM y hy)] at h1
        exact mem_filter.2 ⟨mem_univ _, by omega⟩
      have h1 : M.card ≤ (S (Q + 1)).card := by
        refine card_le_card_of_injOn c (fun y hy => mem_S.2 ⟨hcol.two y (hMA y hy), hcol.le y (hMA y hy), hcol.three y⟩) fun y hy z hz he => ?_
        by_contra hyz
        have h2 := hcol.two y (hMA y hy)
        have h3 := hcol.pack y z hyz he (by omega)
        have h4 := dist_two hc (hM y hy) (hM z hz)
        omega
      have h2 : (S (Q + 1)).card ≤ (S Q).card + 1 := by
        refine (card_le_card (t := insert (Q + 1) (S Q)) fun i hi => ?_).trans (card_insert_le _ _)
        obtain ⟨i1, i2, i3⟩ := mem_S.1 hi
        rw [mem_insert, mem_S]
        omega
      have h3 : R = M := eq_of_subset_of_card_le (fun y hy => mem_filter.2 ⟨mem_univ _, hall y hy⟩) (by omega)
      intro y hy
      rw [h3]
      exact mem_filter.2 ⟨mem_univ _, hy⟩
    obtain ⟨z, m, hbz, hzm, hmb⟩ := hstar b
    have hzR := hRb z hbz
    -- the roles of the vertices of `R` can be exchanged
    obtain ⟨a', ha', haz⟩ := exists_mem_ne (by omega : 1 < R.card) z
    obtain ⟨c, hg⟩ := hgood a' ha'
    have hzR' : z ∈ R.erase a' := mem_erase.2 ⟨haz.symm, hzR⟩
    have hb' : ∀ y ∈ R, y ≠ a' → H.dist b y + 1 = H.dist a' y := by
      intro y hy hya
      have h1 := hRR a' ha' y hy
      have h2 := hc.pos_dist_of_ne hya.symm
      have h3 := dist_two hc (hall a' ha') (hall y hy)
      rw [SimpleGraph.dist_eq_one_iff_adj.2 (hall y hy)]
      omega
    have hinj : ∀ u v, u ≠ v → c u = c v → c u = 0 := by
      intro u v huv he
      by_contra h0
      have hu := hg.mem h0
      have hv := hg.mem (he ▸ h0)
      have h1 := hg.pack u v huv he h0
      have h2 := hg.two u hu
      have h3 := dist_two hc (hall u (mem_of_mem_erase hu)) (hall v (mem_of_mem_erase hv))
      omega
    by_cases hz2 : c z = 2
    · exact case_one hT hQ hg ha' hR hRR (hall a' ha').symm hb' hz2 hzm.symm hmb hbz hzm
    · obtain ⟨x, hx, -⟩ := hg.blocked ha' hR le_rfl (by omega) (by omega)
      have hxR := hg.mem (v := x) (by omega)
      have hz0 := hg.two z hzR'
      have hg' := hg.swap hxR hzR' (fun y hyx _ he => absurd (hinj y x hyx he) (by omega))
        (fun y _ hyz he => absurd (hinj y z hyz he) (by omega)) (by omega)
      exact case_one hT hQ hg' ha' hR hRR (hall a' ha').symm hb' (y := z) (by simp only [Equiv.swap_apply_right]; exact hx) hzm.symm hmb hbz hzm
  · -- there is a vertex of `R` farther away
    push Not at hall
    obtain ⟨y₁, hy₁, hy₁b⟩ := hall
    have hba : H.dist b a = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hab.symm
    have hfar : ∀ y ∈ R, ¬ H.Adj b y → 3 ≤ H.dist b y := by
      intro y hy h
      have h1 := hbodd y hy
      have h2 : H.dist b y ≠ 1 := fun h' => h (SimpleGraph.dist_eq_one_iff_adj.1 h')
      omega
    have hD : 3 ≤ H.dist b a₂ := by
      have h1 := hfar y₁ hy₁ hy₁b
      have h2 := hb y₁ hy₁ (by rintro rfl; exact hy₁b hab.symm)
      have h3 := hmax' a ha y₁ hy₁
      omega
    obtain ⟨c₀, hbc, hc₀⟩ := exists_toward hc (b := b) (y := a₂) (by rintro rfl; rw [SimpleGraph.dist_self] at hD; omega)
    have hthrough : ∀ y ∈ R, ¬ H.Adj b y → H.dist c₀ y + 1 = H.dist b y := by
      intro y hy hyb
      rcases adj_or hT hbc y with h | h
      · exact h.symm
      · exfalso
        have h1 := dist_through hT _ b c₀ rfl hbc hc₀ h
        have h2 := hmax' y hy a₂ ha₂
        have h3 := hfar y hy hyb
        omega
    have hac₀ : a ≠ c₀ := by rintro rfl; omega
    obtain ⟨b₂, hcb₂, hb₂⟩ := exists_toward hc (b := c₀) (y := a₂) (by rintro rfl; rw [SimpleGraph.dist_self] at hc₀; omega)
    have hb₂b : b₂ ≠ b := by rintro rfl; omega
    obtain ⟨c, hg⟩ := hgood a ha
    obtain ⟨x, hx, hxa⟩ := hg.blocked ha hR le_rfl (by omega) (by omega)
    have hxR' := hg.mem (v := x) (by omega)
    have hxR := mem_of_mem_erase hxR'
    have hbx : H.Adj b x := by
      have h1 := hb x hxR (ne_of_mem_erase hxR')
      have h2 := hbodd x hxR
      rw [SimpleGraph.dist_comm] at hxa
      exact SimpleGraph.dist_eq_one_iff_adj.1 (by omega)
    by_cases hleaf : ∃ m, H.Adj x m ∧ m ≠ b
    · obtain ⟨m, hm, hmb⟩ := hleaf
      exact case_one hT hQ hg ha hR hRR hab hb hx hm.symm hmb hbx hm
    have hxc : x ≠ c₀ := by rintro rfl; exact hleaf ⟨b₂, hcb₂, hb₂b⟩
    by_cases hcR : c₀ ∈ R
    · by_cases h2b : ∃ p y, c y = 2 ∧ H.Adj p y ∧ p ≠ b ∧ H.Adj c₀ p
      · obtain ⟨p, y, hy, hpy, hpb, hcp⟩ := h2b
        exact case_one hT hQ hg ha hR hRR hab hb hy hpy hpb hbc hcp
      · -- exchange the colors of `x` and `c₀`
        have hcR' : c₀ ∈ R.erase a := mem_erase.2 ⟨hac₀.symm, hcR⟩
        have hj2 : c c₀ ≠ 2 := by
          intro h
          have h1 := hg.pack x c₀ hxc (hx.trans h.symm) (by omega)
          have h2 := dist_two hc hbx hbc
          omega
        have hj := hg.two c₀ hcR'
        have hj3 := hg.three c₀
        have hg' := hg.swap hxR' hcR' (by
          intro y hyx hyc he
          have hyR := mem_of_mem_erase (hg.mem (v := y) (by omega))
          have h1 := hRR c₀ hcR y hyR
          have h2 := hc.pos_dist_of_ne hyc.symm
          by_contra hle
          obtain ⟨m, hm1, hm2⟩ := common_neighbor hc (show H.dist c₀ y = 2 by omega)
          by_cases hmb : m = b
          · rw [hmb] at hm2
            have h3 := hg.pack y x hyx he (by omega)
            have h4 := dist_two hc hm2 hbx
            omega
          · exact h2b ⟨m, y, he.trans hx, hm2, hmb, hm1⟩) (by
          intro y hyx hyc he
          have hyR := mem_of_mem_erase (hg.mem (v := y) (by omega))
          have h1 := hg.pack c₀ y hyc.symm he.symm (by omega)
          have hyb : ¬ H.Adj b y := fun h => by have := dist_two hc hbc h; omega
          have h2 := hthrough y hyR hyb
          have h3 := branch hT hbc hbx hxc.symm h2
          omega) (by omega)
        exact case_one hT hQ hg' ha hR hRR hab hb (y := c₀) (by simp only [Equiv.swap_apply_right]; exact hx) hcb₂.symm hb₂b hbc hcb₂
    · -- `c₀` gets the largest color
      have hcb : H.dist b c₀ = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hbc
      refine finish hT hQ hg ha hR hRR hx hbx (w := c₀) hcR hbc.ne.symm (fun _ _ _ => by rw [SimpleGraph.dist_comm]; omega) (by omega)
        ((dist_two hc hab.symm hbc).trans (by omega)) fun l hl2 hl3 hlQ => ?_
      obtain ⟨y, y1, y2⟩ := hg.blocked ha hR hl2 hl3 hlQ
      have hy := hg.mem (v := y) (by omega)
      refine ⟨y, y1, ?_⟩
      by_cases hyb : H.Adj b y
      · exact (dist_two hc hyb hbc).trans hl2
      · have h1 := hthrough y (mem_of_mem_erase hy) hyb
        have h2 := hb y (mem_of_mem_erase hy) (ne_of_mem_erase hy)
        rw [SimpleGraph.dist_comm] at y2 ⊢
        omega

/-- Theorem 2 of the report. -/
theorem theorem_2 (hT : H.IsTree) (h3 : 3 ≤ Fintype.card V) : chiRho (corona H) < gammaRho (corona H) := by
  classical
  have hc := hT.connected
  have h4 := four_le_gammaRho hc h3
  by_cases hstar : ∀ b, ∃ z m, H.Adj b z ∧ H.Adj z m ∧ m ≠ b
  · obtain ⟨r⟩ := hc.nonempty
    let A : Finset V := univ.filter fun v => H.dist r v % 2 = 0
    have hex : ∃ k, 3 ≤ k ∧ ∃ c, Col H k A c := by
      refine ⟨A.card + 3, by omega, exists_col_of_card H ?_⟩
      calc A.card = (Icc 4 (A.card + 3)).card := by rw [Nat.card_Icc]; omega
        _ ≤ _ := card_le_card fun i hi => by rw [mem_Icc] at hi; exact mem_S.2 (by omega)
    obtain ⟨hk, c, hcol⟩ := Nat.find_spec hex
    have hchi := chiRho_le hT r hk hcol
    by_cases h : Nat.find hex = 3
    · omega
    · obtain ⟨Q, hQ⟩ : ∃ Q, Nat.find hex = Q + 1 := ⟨Nat.find hex - 1, by omega⟩
      have hno : ¬ ∃ c, Col H Q A c := fun h' => Nat.find_min hex (m := Q) (by omega) ⟨by omega, h'⟩
      have := main_step hT r hstar (Q := Q) (by omega) hno ⟨c, hQ ▸ hcol⟩
      omega
  · -- `H` is a star with center `b`
    push Not at hstar
    obtain ⟨b, hb⟩ := hstar
    have hall : ∀ v, H.dist b v ≤ 1 := by
      intro v
      by_contra hv
      obtain ⟨e, e1, e2⟩ := exists_toward hc (b := b) (y := v) (fun h => by rw [h, SimpleGraph.dist_self] at hv; omega)
      obtain ⟨g, g1, g2⟩ := exists_toward hc (b := e) (y := v) (fun h => by rw [h, SimpleGraph.dist_self] at e2; omega)
      have := hb e g e1 g1
      subst this
      omega
    have hA : (univ.filter fun v => H.dist b v % 2 = 0) = {b} := by
      ext v
      rw [mem_filter, mem_singleton]
      constructor
      · rintro ⟨-, h⟩
        exact (hc.dist_eq_zero_iff.1 (by have := hall v; omega)).symm
      · rintro rfl
        exact ⟨mem_univ _, by rw [SimpleGraph.dist_self]⟩
    obtain ⟨c, hcol⟩ := exists_col_of_card H (k := 3) (X := univ.filter fun v => H.dist b v % 2 = 0) (by
      rw [hA, card_singleton]
      exact card_pos.2 ⟨2, mem_S.2 (by omega)⟩)
    have := chiRho_le hT b le_rfl hcol
    omega

/-- Every corona is well-covered. -/
theorem isWellCovered_corona (H : SimpleGraph V) : IsWellCovered (corona H) := by
  classical
  have key : ∀ s : Finset (V ⊕ V), Maximal (fun s : Finset (V ⊕ V) => (corona H).IsIndepSet (s : Set (V ⊕ V))) s → s.card = Fintype.card V := by
    intro s hs
    have hadj : ∀ v, (corona H).Adj (.inl v) (.inr v) := fun v => rfl
    refine (card_bij (t := univ) (fun x _ => Sum.elim id id x) (fun _ _ => mem_univ _) ?_ ?_).trans card_univ
    · rintro (x | x) hx (y | y) hy h
      · exact congrArg _ h
      · obtain rfl : x = y := h
        exact absurd (hadj x) (hs.1 (mem_coe.2 hx) (mem_coe.2 hy) (by simp))
      · obtain rfl : x = y := h
        exact absurd (hadj x) (hs.1 (mem_coe.2 hy) (mem_coe.2 hx) (by simp))
      · exact congrArg _ h
    · intro v _
      by_cases h : Sum.inl v ∈ s
      · exact ⟨_, h, rfl⟩
      · refine ⟨.inr v, ?_, rfl⟩
        refine hs.2 (y := insert (.inr v) s) ?_ (subset_insert _ _) (mem_insert_self _ _)
        have hno : ∀ y ∈ s, ¬ (corona H).Adj (.inr v) y := by
          rintro (y | y) hy hvy
          · obtain rfl : v = y := hvy
            exact h hy
          · exact hvy
        intro x hx y hy hxy hadj'
        rcases mem_insert.1 (mem_coe.1 hx) with hx' | hx' <;> rcases mem_insert.1 (mem_coe.1 hy) with hy' | hy'
        · exact hxy (hx'.trans hy'.symm)
        · exact hno y hy' (hx' ▸ hadj')
        · exact hno x hx' (hy' ▸ hadj'.symm)
        · exact hs.1 (mem_coe.2 hx') (mem_coe.2 hy') hxy hadj'
  intro s t hs ht
  rw [key s hs, key t ht]

/-- The second question in Problem 6.3 of Gözüpek and Peterin: equality does not hold for all well-covered graphs. -/
theorem not_forall_wellCovered : ¬ ∀ (W : Type) [Fintype W] [DecidableEq W] (G : SimpleGraph W), G.Connected → IsWellCovered G →
    gammaRho G = chiRho G := by
  intro h
  have hc : (corona (SimpleGraph.pathGraph 3)).Connected := by
    have hP : (SimpleGraph.pathGraph 3).Connected := SimpleGraph.pathGraph_connected 2
    let φ : SimpleGraph.pathGraph 3 →g corona (SimpleGraph.pathGraph 3) := ⟨Sum.inl, fun h => h⟩
    have h0 : ∀ x, (corona (SimpleGraph.pathGraph 3)).Reachable (.inl 0) x := by
      rintro (x | x)
      · exact (hP.preconnected 0 x).map φ
      · exact ((hP.preconnected 0 x).map φ).trans (SimpleGraph.Adj.reachable (show (corona (SimpleGraph.pathGraph 3)).Adj (.inl x) (.inr x) from rfl))
    exact ⟨fun x y => (h0 x).symm.trans (h0 y)⟩
  have hT : (SimpleGraph.pathGraph 3).IsTree := by
    refine SimpleGraph.isTree_iff_connected_and_card.2 ⟨SimpleGraph.pathGraph_connected 2, ?_⟩
    have he : (SimpleGraph.pathGraph 3).edgeSet = {s(0, 1), s(1, 2)} := by
      ext e
      induction e using Sym2.ind with
      | _ x y =>
        rw [SimpleGraph.mem_edgeSet, SimpleGraph.pathGraph_adj]
        fin_cases x <;> fin_cases y <;> simp
    rw [he, Nat.card_coe_set_eq, Set.ncard_pair (by decide), Nat.card_eq_fintype_card, Fintype.card_fin]
  have h1 := theorem_2 hT (by simp)
  have h2 := h _ _ hc (isWellCovered_corona _)
  omega

end Main

/-! ## General properties of the two numbers -/

section General
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}

omit [DecidableEq V] in
theorem nextColor_spec [Finite V] (c : V → ℕ) (v : V) : 1 ≤ nextColor G c v ∧ ∀ u, c u = nextColor G c v → (nextColor G c v : ℕ∞) < G.edist u v := by
  have := Fintype.ofFinite V
  refine Nat.sInf_mem (s := {i | 1 ≤ i ∧ ∀ u, c u = i → (i : ℕ∞) < G.edist u v}) ⟨∑ u, c u + 1, Nat.le_add_left _ _, fun u hu => ?_⟩
  have := single_le_sum (f := c) (fun _ _ => Nat.zero_le _) (mem_univ u)
  omega

/-- The colorings that the greedy algorithm produces. -/
theorem greedy_spec [Finite V] (l : List V) : l.Nodup → (∀ v, v ∈ l ↔ greedy G l v ≠ 0) ∧
    (∀ u v, u ≠ v → greedy G l u = greedy G l v → greedy G l u ≠ 0 → (greedy G l u : ℕ∞) < G.edist u v) ∧
    ∀ v i, 1 ≤ i → i < greedy G l v → ∃ u, greedy G l u = i ∧ G.edist u v ≤ i := by
  induction l using List.reverseRecOn with
  | nil => intro _; simp [greedy]
  | append_singleton l w ih =>
    intro hl
    obtain ⟨hl1, -, hl3⟩ := List.nodup_append.1 hl
    have hwl : w ∉ l := fun h => hl3 w h w (List.mem_singleton_self w) rfl
    obtain ⟨h1, h2, h3⟩ := ih hl1
    obtain ⟨n1, n2⟩ := nextColor_spec (G := G) (greedy G l) w
    have hw0 : greedy G l w = 0 := by
      by_contra h
      exact hwl ((h1 w).2 h)
    have ew : greedy G (l ++ [w]) w = nextColor G (greedy G l) w := by rw [greedy_append, Function.update_self]
    have eo : ∀ v, v ≠ w → greedy G (l ++ [w]) v = greedy G l v := fun v hv => by rw [greedy_append, Function.update_of_ne hv]
    refine ⟨fun v => ?_, fun u v huv he h0 => ?_, fun v i hi hlt => ?_⟩
    · rw [List.mem_append, List.mem_singleton]
      by_cases hv : v = w
      · rw [hv, ew]; exact iff_of_true (Or.inr rfl) (by omega)
      · rw [eo v hv, h1 v]; simp only [hv, or_false]
    · by_cases hu : u = w
      · have hv : v ≠ w := fun h => huv (hu.trans h.symm)
        rw [hu, ew, eo v hv] at he
        rw [hu, ew, SimpleGraph.edist_comm]
        exact n2 v he.symm
      · by_cases hv : v = w
        · rw [hv, ew, eo u hu] at he
          rw [hv, eo u hu, he]
          exact n2 u he
        · rw [eo u hu, eo v hv] at he
          rw [eo u hu] at h0 ⊢
          exact h2 u v huv he h0
    · have lift : ∀ u, greedy G l u = i → greedy G (l ++ [w]) u = i := fun u hu => by
        rw [eo u (by rintro rfl; omega), hu]
      by_cases hv : v = w
      · rw [hv, ew] at hlt
        have hno := Nat.notMem_of_lt_sInf hlt
        simp only [Set.mem_ofPred_eq, not_and, not_forall] at hno
        obtain ⟨u, hu, hd⟩ := hno hi
        exact ⟨u, lift u hu, by rw [hv]; exact not_lt.1 hd⟩
      · rw [eo v hv] at hlt
        obtain ⟨u, hu, hd⟩ := h3 v i hi hlt
        exact ⟨u, lift u hu, hd⟩

theorem greedy_le_gammaRho [Finite V] {l : List V} (h1 : l.Nodup) (h2 : ∀ v, v ∈ l) (v : V) : greedy G l v ≤ gammaRho G :=
  le_csSup gammaRho_set_finite.bddAbove ⟨l, h1, h2, v, rfl⟩

/-- The greedy algorithm uses at least as many colors as necessary. -/
theorem chiRho_le_gammaRho [Fintype V] (G : SimpleGraph V) : chiRho G ≤ gammaRho G := by
  have h1 : (univ : Finset V).toList.Nodup := nodup_toList _
  have h2 : ∀ v, v ∈ (univ : Finset V).toList := fun v => mem_toList.2 (mem_univ v)
  obtain ⟨g1, g2, -⟩ := greedy_spec (G := G) _ h1
  have g0 : ∀ v, greedy G (univ : Finset V).toList v ≠ 0 := fun v => (g1 v).1 (h2 v)
  exact Nat.sInf_le ⟨_, ⟨fun v => Nat.one_le_iff_ne_zero.2 (g0 v), fun u v huv he => g2 u v huv he (g0 u)⟩, greedy_le_gammaRho h1 h2⟩

/-- All colors up to the largest one are used, so there are at most `|V|`. -/
theorem image_greedy [Fintype V] {l : List V} (h1 : l.Nodup) (v : V) : Icc 1 (greedy G l v) ⊆ univ.image (greedy G l) := by
  intro i hi
  obtain ⟨i1, i2⟩ := mem_Icc.1 hi
  rcases i2.lt_or_eq with h | h
  · obtain ⟨u, hu, -⟩ := (greedy_spec (G := G) l h1).2.2 v i i1 h
    exact mem_image.2 ⟨u, mem_univ u, hu⟩
  · exact mem_image.2 ⟨v, mem_univ v, h.symm⟩

theorem gammaRho_le_card [Fintype V] [Nonempty V] (G : SimpleGraph V) : gammaRho G ≤ Fintype.card V := by
  obtain ⟨l, h1, -, v, hv⟩ := gammaRho_spec G
  have := (card_le_card (image_greedy (G := G) h1 v)).trans card_image_le
  rw [Nat.card_Icc, card_univ, hv] at this
  omega

/-- If `Γ_ρ(G) = |V|`, some vertex is adjacent to all others. -/
theorem gammaRho_lt_card [Fintype V] [Nonempty V] (h : ∀ u, ∃ w, w ≠ u ∧ ¬ G.Adj u w) : gammaRho G < Fintype.card V := by
  refine lt_of_le_of_ne (gammaRho_le_card G) fun he => ?_
  obtain ⟨l, h1, h2, v, hv⟩ := gammaRho_spec G
  have hi := image_greedy (G := G) h1 v
  have hc := card_le_card hi
  rw [Nat.card_Icc, hv, he, Nat.add_sub_cancel, ← card_univ] at hc
  have hinj := card_image_iff.1 (le_antisymm card_image_le hc)
  have hpos : 0 < Fintype.card V := Fintype.card_pos
  obtain ⟨u, -, hu⟩ := mem_image.1 (hi (mem_Icc.2 ⟨le_rfl, by omega⟩))
  obtain ⟨w, hwu, hw⟩ := h u
  obtain ⟨g1, -, g3⟩ := greedy_spec (G := G) l h1
  have hw0 := (g1 w).1 (h2 w)
  have hw1 : greedy G l w ≠ 1 := fun h => hwu (hinj (mem_coe.2 (mem_univ w)) (mem_coe.2 (mem_univ u)) (h.trans hu.symm))
  obtain ⟨u', hu', hd⟩ := g3 w 1 le_rfl (by omega)
  obtain rfl : u' = u := hinj (mem_coe.2 (mem_univ u')) (mem_coe.2 (mem_univ u)) (hu'.trans hu.symm)
  rcases SimpleGraph.edist_le_one_iff_adj_or_eq.1 (by exact_mod_cast hd) with h | h
  · exact hw h
  · exact hwu h.symm

end General

/-! ## Isomorphic graphs -/

section Iso
variable {V W : Type*} {G : SimpleGraph V} {G' : SimpleGraph W}

theorem edist_map_le (φ : G →g G') (u v : V) : G'.edist (φ u) (φ v) ≤ G.edist u v := by
  by_cases h : G.edist u v = ⊤
  · rw [h]; exact le_top
  · obtain ⟨p, hp⟩ := SimpleGraph.exists_walk_of_edist_ne_top h
    rw [← hp, ← SimpleGraph.Walk.length_map φ p]
    exact SimpleGraph.edist_le _

theorem edist_iso (e : G ≃g G') (u v : V) : G'.edist (e u) (e v) = G.edist u v := by
  refine le_antisymm (edist_map_le e.toHom u v) ?_
  have := edist_map_le e.symm.toHom (e u) (e v)
  change G.edist (e.symm (e u)) (e.symm (e v)) ≤ _ at this
  rwa [e.symm_apply_apply, e.symm_apply_apply] at this

theorem chiRho_le_of_iso [Finite W] (e : G ≃g G') : chiRho G ≤ chiRho G' := by
  obtain ⟨c, ⟨h1, h2⟩, h3⟩ := chiRho_spec G'
  refine Nat.sInf_le ⟨fun v => c (e v), ⟨fun v => h1 _, fun u v huv he => ?_⟩, fun v => h3 _⟩
  rw [← edist_iso e]
  exact h2 _ _ (fun h => huv (e.injective h)) he

theorem chiRho_congr [Finite V] [Finite W] (e : G ≃g G') : chiRho G = chiRho G' :=
  le_antisymm (chiRho_le_of_iso e) (chiRho_le_of_iso e.symm)

theorem greedy_iso [DecidableEq V] [DecidableEq W] (e : G ≃g G') (l : List V) (v : V) : greedy G' (l.map e) (e v) = greedy G l v := by
  induction l using List.reverseRecOn generalizing v with
  | nil => simp [greedy]
  | append_singleton l w ih =>
    have hn : nextColor G' (greedy G' (l.map e)) (e w) = nextColor G (greedy G l) w := by
      unfold nextColor
      congr 1
      ext i
      simp only [Set.mem_ofPred_eq]
      refine and_congr_right fun _ => ⟨fun h u hu => ?_, fun h u hu => ?_⟩
      · rw [← edist_iso e]; exact h _ ((ih u).trans hu)
      · obtain ⟨u, rfl⟩ := e.surjective u
        rw [edist_iso e]; exact h u ((ih u).symm.trans hu)
    rw [List.map_append, List.map_singleton, greedy_append, greedy_append, hn]
    by_cases hv : v = w
    · rw [hv, Function.update_self, Function.update_self]
    · rw [Function.update_of_ne hv, Function.update_of_ne fun h => hv (e.injective h), ih]

theorem gammaRho_le_of_iso [Fintype V] [Nonempty V] [Finite W] [DecidableEq V] [DecidableEq W] (e : G ≃g G') : gammaRho G ≤ gammaRho G' := by
  obtain ⟨l, h1, h2, v, hv⟩ := gammaRho_spec G
  rw [← hv, ← greedy_iso e]
  refine greedy_le_gammaRho (h1.map e.injective) (fun w => ?_) _
  obtain ⟨u, rfl⟩ := e.surjective w
  exact List.mem_map_of_mem (h2 u)

theorem gammaRho_congr [Fintype V] [Nonempty V] [Fintype W] [DecidableEq V] [DecidableEq W] (e : G ≃g G') : gammaRho G = gammaRho G' :=
  have : Nonempty W := (‹Nonempty V›).map e
  le_antisymm (gammaRho_le_of_iso e) (gammaRho_le_of_iso e.symm)

end Iso

/-! ## Lemma 7 -/

section Ravindra
variable {V : Type*} [Fintype V] {G : SimpleGraph V}

theorem exists_maximal_indep {s : Finset V} (h : G.IsIndepSet (s : Set V)) :
    ∃ t, s ⊆ t ∧ Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) t := by
  classical
  obtain ⟨t, ht, hmax⟩ := exists_max_image (univ.filter fun t : Finset V => s ⊆ t ∧ G.IsIndepSet (t : Set V)) card
    ⟨s, mem_filter.2 ⟨mem_univ _, Subset.rfl, h⟩⟩
  obtain ⟨-, h1, h2⟩ := mem_filter.1 ht
  refine ⟨t, h1, h2, fun u hu htu => ?_⟩
  exact (eq_of_subset_of_card_le htu (hmax u (mem_filter.2 ⟨mem_univ _, h1.trans htu, hu⟩))).ge

/-- Lemma 7 of the report, the direction from well-covered trees to coronas. -/
theorem exists_corona (hT : G.IsTree) (hw : IsWellCovered G) (h2 : 2 ≤ Fintype.card V) :
    ∃ (A : Finset V) (H : SimpleGraph A), H.IsTree ∧ Nonempty (corona H ≃g G) := by
  classical
  have hc := hT.connected
  obtain ⟨r⟩ := hc.nonempty
  let A : Finset V := univ.filter fun v => G.dist r v % 2 = 0
  let B : Finset V := univ.filter fun v => ¬ G.dist r v % 2 = 0
  have hA : ∀ v, v ∈ A ↔ G.dist r v % 2 = 0 := fun v => by simp [A]
  have hB : ∀ v, v ∈ B ↔ ¬ G.dist r v % 2 = 0 := fun v => by simp [B]
  have hadj : ∀ u v, G.Adj u v → (u ∈ A ↔ v ∈ B) := by
    intro u v h
    have h1 := adj_or hT h r
    rw [SimpleGraph.dist_comm (u := u), SimpleGraph.dist_comm (u := v)] at h1
    rw [hA, hB]
    omega
  have hAB : ∀ v, v ∈ A ↔ v ∉ B := fun v => by rw [hA, hB, not_not]
  have hAi : G.IsIndepSet (A : Set V) := fun u hu v hv _ h => (hAB v).1 hv ((hadj u v h).1 hu)
  have hBi : G.IsIndepSet (B : Set V) := fun u hu v hv _ h => (hAB u).1 ((hadj u v h).2 hv) hu
  have hnb : ∀ v, ∃ w, G.Adj v w := by
    intro v
    obtain ⟨w, hw⟩ := Fintype.exists_ne_of_one_lt_card (by omega) v
    obtain ⟨m, hm, -⟩ := exists_toward hc hw.symm
    exact ⟨m, hm⟩
  have hAm : Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) A := by
    refine ⟨hAi, fun t ht hAt v hv => ?_⟩
    by_contra hvA
    obtain ⟨w, hw⟩ := hnb v
    have hvB : v ∈ B := by by_contra h; exact hvA ((hAB v).2 h)
    exact ht (mem_coe.2 hv) (mem_coe.2 (hAt ((hadj w v hw.symm).2 hvB))) hw.ne hw
  have hBm : Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) B := by
    refine ⟨hBi, fun t ht hBt v hv => ?_⟩
    by_contra hvB
    obtain ⟨w, hw⟩ := hnb v
    exact ht (mem_coe.2 hv) (mem_coe.2 (hBt ((hadj v w hw).1 ((hAB v).2 hvB)))) hw.ne hw
  have hcard : A.card = B.card := hw A B hAm hBm
  have hle : ∀ s : Finset V, G.IsIndepSet (s : Set V) → s.card ≤ B.card := by
    intro s hs
    obtain ⟨t, h1, h2⟩ := exists_maximal_indep hs
    exact (card_le_card h1).trans (hw t B h2 hBm).le
  -- a perfect matching, by Hall's theorem
  obtain ⟨f, hf, hfadj⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective fun a : A => univ.filter fun v => G.Adj a.1 v).1 (by
    intro s
    let N := s.biUnion fun a : A => univ.filter fun v => G.Adj a.1 v
    have hNB : N ⊆ B := by
      intro v hv
      obtain ⟨a, -, h⟩ := mem_biUnion.1 hv
      exact (hadj _ _ (mem_filter.1 h).2).1 a.2
    have hsA : ∀ x ∈ s.map (Function.Embedding.subtype _), x ∈ A := by
      intro x hx
      obtain ⟨a, -, rfl⟩ := mem_map.1 hx
      exact a.2
    have hcross : ∀ u ∈ s.map (Function.Embedding.subtype _), ∀ v ∈ B \ N, ¬ G.Adj u v := by
      intro u hu v hv h
      obtain ⟨a, ha, rfl⟩ := mem_map.1 hu
      exact (mem_sdiff.1 hv).2 (mem_biUnion.2 ⟨a, ha, mem_filter.2 ⟨mem_univ _, h⟩⟩)
    have hdis : Disjoint (s.map (Function.Embedding.subtype _)) (B \ N) :=
      disjoint_left.2 fun x h1 h2 => (hAB x).1 (hsA x h1) (mem_sdiff.1 h2).1
    have := hle (s.map (Function.Embedding.subtype _) ∪ (B \ N)) (by
      intro u hu v hv huv h
      rcases mem_union.1 (mem_coe.1 hu) with hu | hu <;> rcases mem_union.1 (mem_coe.1 hv) with hv | hv
      · exact hAi (hsA u hu) (hsA v hv) huv h
      · exact hcross u hu v hv h
      · exact hcross v hv u hu h.symm
      · exact hBi (mem_sdiff.1 hu).1 (mem_sdiff.1 hv).1 huv h)
    rw [card_union_of_disjoint hdis, card_map, card_sdiff_of_subset hNB] at this
    have := card_le_card hNB
    change s.card ≤ N.card
    omega)
  have hfa : ∀ a : A, G.Adj a.1 (f a) := fun a => (mem_filter.1 (hfadj a)).2
  have hfB : ∀ a : A, f a ∈ B := fun a => (hadj _ _ (hfa a)).1 a.2
  have hfs : ∀ v ∈ B, ∃ a, f a = v := by
    have : univ.image f = B := by
      refine eq_of_subset_of_card_le (fun v hv => ?_) ?_
      · obtain ⟨a, -, rfl⟩ := mem_image.1 hv; exact hfB a
      · rw [card_image_of_injective _ hf, card_univ, Fintype.card_coe]; exact hcard.ge
    intro v hv
    rw [← this] at hv
    obtain ⟨a, -, h⟩ := mem_image.1 hv
    exact ⟨a, h⟩
  -- a maximal independent set contains an end of each matching edge
  have hmeet : ∀ t : Finset V, Maximal (fun s : Finset V => G.IsIndepSet (s : Set V)) t → ∀ a : A, a.1 ∈ t ∨ f a ∈ t := by
    intro t ht
    have hsub : t ⊆ (univ.filter fun a : A => a.1 ∈ t ∨ f a ∈ t).image fun a => if a.1 ∈ t then a.1 else f a := by
      intro v hv
      by_cases hvA : v ∈ A
      · exact mem_image.2 ⟨⟨v, hvA⟩, mem_filter.2 ⟨mem_univ _, Or.inl hv⟩, if_pos hv⟩
      · obtain ⟨a, rfl⟩ := hfs v (by by_contra h; exact hvA ((hAB v).2 h))
        have : a.1 ∉ t := fun h => ht.1 (mem_coe.2 h) (mem_coe.2 hv) (hfa a).ne (hfa a)
        exact mem_image.2 ⟨a, mem_filter.2 ⟨mem_univ _, Or.inr hv⟩, if_neg this⟩
    have h1 := (card_le_card hsub).trans card_image_le
    rw [hw t A ht hAm] at h1
    have h3 : (univ.filter fun a : A => a.1 ∈ t ∨ f a ∈ t) = univ :=
      eq_of_subset_of_card_le (subset_univ _) (by rw [card_univ, Fintype.card_coe]; exact h1)
    intro a
    have := mem_univ a
    rw [← h3] at this
    exact (mem_filter.1 this).2
  -- so one end of each matching edge is a leaf
  have hleaf : ∀ a : A, (∀ w, G.Adj a.1 w → w = f a) ∨ ∀ w, G.Adj (f a) w → w = a.1 := by
    intro a
    by_contra hno
    push Not at hno
    obtain ⟨⟨u, hu, hu'⟩, v, hv, hv'⟩ := hno
    have d1 : G.dist a.1 u = 1 := SimpleGraph.dist_eq_one_iff_adj.2 hu
    have d2 := branch hT hu (hfa a) hu' (y := u) (by rw [SimpleGraph.dist_self, d1])
    have d3 := branch hT (hfa a).symm hv hv'.symm (y := u) (by omega)
    obtain ⟨t, ht1, ht2⟩ := exists_maximal_indep (G := G) (s := {u, v}) (by
      intro x hx y hy hxy h
      have hd := SimpleGraph.dist_eq_one_iff_adj.2 h
      simp only [coe_insert, coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
      · exact hxy rfl
      · rw [SimpleGraph.dist_comm] at hd; omega
      · omega
      · exact hxy rfl)
    have hut : u ∈ t := ht1 (by simp)
    have hvt : v ∈ t := ht1 (by simp)
    rcases hmeet t ht2 a with h | h
    · exact ht2.1 (mem_coe.2 h) (mem_coe.2 hut) hu.ne hu
    · exact ht2.1 (mem_coe.2 h) (mem_coe.2 hvt) hv.ne hv
  -- the other ends span the tree `H`
  let p : A → Prop := fun a => ∀ w, G.Adj (f a) w → w = a.1
  let g : A → V := fun a => if p a then a.1 else f a
  let m : A → V := fun a => if p a then f a else a.1
  have hgm : ∀ a, G.Adj (g a) (m a) := by
    intro a
    by_cases h : p a
    · simp only [g, m, if_pos h]; exact hfa a
    · simp only [g, m, if_neg h]; exact (hfa a).symm
  have hm : ∀ a w, G.Adj (m a) w → w = g a := by
    intro a w h'
    by_cases h : p a
    · simp only [g, m, if_pos h] at h' ⊢; exact h w h'
    · simp only [g, m, if_neg h] at h' ⊢; exact (hleaf a).resolve_right h w h'
  have hends : ∀ a v, (v = g a ∨ v = m a) ↔ (v = a.1 ∨ v = f a) := by
    intro a v
    by_cases h : p a
    · simp only [g, m, if_pos h]
    · simp only [g, m, if_neg h]; exact or_comm
  have huniq : ∀ a a' v, (v = g a ∨ v = m a) → (v = g a' ∨ v = m a') → a = a' := by
    intro a a' v h h'
    rw [hends] at h h'
    rcases h with rfl | rfl <;> rcases h' with h' | h'
    · exact Subtype.ext h'
    · exact absurd (h' ▸ hfB a') ((hAB _).1 a.2)
    · exact absurd (hfB a) ((hAB _).1 (h' ▸ a'.2))
    · exact hf h'
  let H : SimpleGraph A := G.comap g
  have hbij : Function.Bijective (Sum.elim g m) := by
    constructor
    · rintro (a | a) (a' | a') h
      · exact congrArg _ (huniq a a' _ (Or.inl rfl) (Or.inl h))
      · obtain rfl := huniq a a' _ (Or.inl rfl) (Or.inr h)
        exact absurd h (hgm a).ne
      · obtain rfl := huniq a a' _ (Or.inr rfl) (Or.inl h)
        exact absurd h.symm (hgm a).ne
      · exact congrArg _ (huniq a a' _ (Or.inr rfl) (Or.inr h))
    · intro v
      obtain ⟨a, ha⟩ : ∃ a : A, v = a.1 ∨ v = f a := by
        by_cases hv : v ∈ A
        · exact ⟨⟨v, hv⟩, Or.inl rfl⟩
        · obtain ⟨a, ha⟩ := hfs v (by by_contra h; exact hv ((hAB v).2 h))
          exact ⟨a, Or.inr ha.symm⟩
      rcases (hends a v).2 ha with h | h
      · exact ⟨.inl a, h.symm⟩
      · exact ⟨.inr a, h.symm⟩
  have hrel : ∀ x y, G.Adj (Sum.elim g m x) (Sum.elim g m y) ↔ (corona H).Adj x y := by
    rintro (a | a) (a' | a')
    · exact Iff.rfl
    · constructor
      · intro h; exact huniq a a' _ (Or.inl rfl) (Or.inl (hm a' _ h.symm))
      · intro h; obtain rfl : a = a' := h; exact hgm a
    · constructor
      · intro h; exact huniq a a' _ (Or.inl (hm a _ h)) (Or.inl rfl)
      · intro h; obtain rfl : a = a' := h; exact (hgm a).symm
    · constructor
      · intro h
        have h1 := hm a _ h
        obtain rfl := huniq a' a _ (Or.inr rfl) (Or.inl h1)
        exact absurd h G.irrefl
      · intro h; exact h.elim
  let e : corona H ≃g G := ⟨Equiv.ofBijective _ hbij, fun {x y} => hrel x y⟩
  refine ⟨A, H, ⟨?_, ?_⟩, ⟨e⟩⟩
  · have hproj : ∀ x y, (corona H).Reachable x y → H.Reachable (Sum.elim id id x) (Sum.elim id id y) := by
      rintro x y ⟨q⟩
      induction q with
      | nil => exact SimpleGraph.Reachable.refl _
      | @cons x y z h q ih =>
        refine SimpleGraph.Reachable.trans ?_ ih
        rcases x with x | x <;> rcases y with y | y
        · exact SimpleGraph.Adj.reachable h
        · obtain rfl : x = y := h; exact SimpleGraph.Reachable.refl _
        · obtain rfl : x = y := h; exact SimpleGraph.Reachable.refl _
        · exact h.elim
    have : Nonempty A := ⟨⟨r, (hA r).2 (by rw [SimpleGraph.dist_self])⟩⟩
    refine ⟨fun a a' => hproj (.inl a) (.inl a') ?_⟩
    exact e.reachable_iff.1 (hc.preconnected _ _)
  · refine hT.isAcyclic.comap ⟨g, fun h => h⟩ fun a a' h => ?_
    exact huniq a a' _ (Or.inl rfl) (Or.inl h)

end Ravindra

/-! ## Corollary 3 -/

section Classification

theorem corona_ll {V : Type*} (H : SimpleGraph V) (u v : V) : (corona H).Adj (.inl u) (.inl v) ↔ H.Adj u v := Iff.rfl

theorem corona_lr {V : Type*} (H : SimpleGraph V) (u v : V) : (corona H).Adj (.inl u) (.inr v) ↔ u = v := Iff.rfl

theorem corona_rl {V : Type*} (H : SimpleGraph V) (u v : V) : (corona H).Adj (.inr u) (.inl v) ↔ u = v := Iff.rfl

theorem corona_rr {V : Type*} (H : SimpleGraph V) (u v : V) : ¬ (corona H).Adj (.inr u) (.inr v) := id

theorem path_no_universal : ∀ u : Fin 4, ∃ w, w ≠ u ∧ ¬ (SimpleGraph.pathGraph 4).Adj u w := by
  simp only [SimpleGraph.pathGraph_adj]
  decide

theorem two_le_chiRho {V : Type*} [Finite V] {G : SimpleGraph V} {u v : V} (h : G.Adj u v) : 2 ≤ chiRho G := by
  obtain ⟨c, ⟨h1, h2⟩, h3⟩ := chiRho_spec G
  by_contra hlt
  have hu : c u = 1 := by have := h1 u; have := h3 u; omega
  have hv : c v = 1 := by have := h1 v; have := h3 v; omega
  have := h2 u v h.ne (hu.trans hv.symm)
  rw [hu, SimpleGraph.edist_eq_one_iff_adj.2 h] at this
  exact absurd this (by simp)

theorem equality_path_one : gammaRho (SimpleGraph.pathGraph 1) = chiRho (SimpleGraph.pathGraph 1) := by
  refine le_antisymm ((gammaRho_le_card _).trans ?_) (chiRho_le_gammaRho _)
  obtain ⟨c, ⟨h1, -⟩, h3⟩ := chiRho_spec (SimpleGraph.pathGraph 1)
  rw [Fintype.card_fin]
  exact (h1 0).trans (h3 0)

theorem equality_path_two : gammaRho (SimpleGraph.pathGraph 2) = chiRho (SimpleGraph.pathGraph 2) := by
  refine le_antisymm ((gammaRho_le_card _).trans ?_) (chiRho_le_gammaRho _)
  rw [Fintype.card_fin]
  exact two_le_chiRho (u := 0) (v := 1) (by simp [SimpleGraph.pathGraph_adj])

theorem equality_path_four : gammaRho (SimpleGraph.pathGraph 4) = chiRho (SimpleGraph.pathGraph 4) := by
  refine le_antisymm ((Nat.le_of_lt_succ ((gammaRho_lt_card path_no_universal).trans_eq (Fintype.card_fin 4))).trans ?_) (chiRho_le_gammaRho _)
  obtain ⟨c, ⟨h1, h2⟩, h3⟩ := chiRho_spec (SimpleGraph.pathGraph 4)
  by_contra hlt
  have a01 : (SimpleGraph.pathGraph 4).Adj 0 1 := by simp [SimpleGraph.pathGraph_adj]
  have a12 : (SimpleGraph.pathGraph 4).Adj 1 2 := by simp [SimpleGraph.pathGraph_adj]
  have a23 : (SimpleGraph.pathGraph 4).Adj 2 3 := by simp [SimpleGraph.pathGraph_adj]
  have one : ∀ u v, (SimpleGraph.pathGraph 4).Adj u v → c u ≠ c v := by
    intro u v h he
    have := h2 u v h.ne he
    rw [SimpleGraph.edist_eq_one_iff_adj.2 h] at this
    have : c u < 1 := by exact_mod_cast this
    have := h1 u
    omega
  have two : ∀ u v w, u ≠ w → (SimpleGraph.pathGraph 4).Adj u v → (SimpleGraph.pathGraph 4).Adj v w → c u = c w → c u < 2 := by
    intro u v w huw h h' he
    have hd := SimpleGraph.edist_le (SimpleGraph.Walk.cons h (SimpleGraph.Walk.cons h' SimpleGraph.Walk.nil))
    exact_mod_cast (h2 u w huw he).trans_le hd
  have b01 := one _ _ a01
  have b12 := one _ _ a12
  have b23 := one _ _ a23
  have c02 := two 0 1 2 (by decide) a01 a12
  have c13 := two 1 2 3 (by decide) a12 a23
  have := h1 0; have := h1 1; have := h1 2; have := h1 3
  have := h3 0; have := h3 1; have := h3 2; have := h3 3
  omega

/-- The part of Corollary 3 of the report on trees: among the well-covered trees, equality holds exactly for the paths with 1, 2 and 4
vertices. -/
theorem corollary_3 {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} (hT : G.IsTree) (hw : IsWellCovered G) :
    gammaRho G = chiRho G ↔ Nonempty (G ≃g SimpleGraph.pathGraph 1) ∨ Nonempty (G ≃g SimpleGraph.pathGraph 2) ∨
      Nonempty (G ≃g SimpleGraph.pathGraph 4) := by
  classical
  have : Nonempty V := hT.connected.nonempty
  constructor
  · intro h
    by_cases h1 : Fintype.card V ≤ 1
    · left
      have hs : Subsingleton V := Fintype.card_le_one_iff_subsingleton.1 h1
      obtain ⟨v⟩ := this
      refine ⟨⟨⟨fun _ => 0, fun _ => v, fun _ => Subsingleton.elim _ _, fun _ => Subsingleton.elim _ _⟩, fun {a b} => ?_⟩⟩
      obtain rfl := Subsingleton.elim a b
      exact iff_of_false (SimpleGraph.irrefl _) (SimpleGraph.irrefl _)
    · right
      obtain ⟨A, H, hH, ⟨e⟩⟩ := exists_corona hT hw (by omega)
      have hA0 : Nonempty A := hH.connected.nonempty
      have hA2 : Fintype.card A ≤ 2 := by
        by_contra h3
        have := theorem_2 hH (by omega)
        rw [chiRho_congr e, gammaRho_congr e] at this
        omega
      have hA1 : 0 < Fintype.card A := Fintype.card_pos
      rcases (show Fintype.card A = 1 ∨ Fintype.card A = 2 by omega) with hA | hA
      · left
        obtain ⟨a, ha⟩ := Fintype.card_eq_one_iff.1 hA
        suffices φ : SimpleGraph.pathGraph 2 ≃g corona H from ⟨(SimpleGraph.Iso.comp e φ).symm⟩
        refine ⟨Equiv.ofBijective ![Sum.inl a, Sum.inr a] ⟨?_, ?_⟩, ?_⟩
        · intro i j hij
          fin_cases i <;> fin_cases j <;> simp at hij ⊢
        · rintro (b | b) <;> obtain rfl := ha b
          · exact ⟨0, rfl⟩
          · exact ⟨1, rfl⟩
        · intro i j
          rw [SimpleGraph.pathGraph_adj]
          change (corona H).Adj (![Sum.inl a, Sum.inr a] i) (![Sum.inl a, Sum.inr a] j) ↔ _
          fin_cases i <;> fin_cases j <;> simp [corona_lr, corona_rl]
      · right
        obtain ⟨a, b, hab, hu⟩ := Finset.card_eq_two.1 (card_univ.trans hA)
        have huniv : ∀ x, x = a ∨ x = b := fun x => by have := mem_univ x; rw [hu] at this; simpa using this
        have hadj : H.Adj a b := by
          obtain ⟨m, hm, -⟩ := exists_toward hH.connected hab
          rcases huniv m with rfl | rfl
          · exact absurd hm (SimpleGraph.irrefl _)
          · exact hm
        suffices φ : SimpleGraph.pathGraph 4 ≃g corona H from ⟨(SimpleGraph.Iso.comp e φ).symm⟩
        refine ⟨Equiv.ofBijective ![Sum.inr a, Sum.inl a, Sum.inl b, Sum.inr b] ⟨?_, ?_⟩, ?_⟩
        · intro i j hij
          fin_cases i <;> fin_cases j <;> simp [hab, hab.symm] at hij ⊢
        · rintro (x | x) <;> rcases huniv x with rfl | rfl
          · exact ⟨1, rfl⟩
          · exact ⟨2, rfl⟩
          · exact ⟨0, rfl⟩
          · exact ⟨3, rfl⟩
        · intro i j
          rw [SimpleGraph.pathGraph_adj]
          change (corona H).Adj (![Sum.inr a, Sum.inl a, Sum.inl b, Sum.inr b] i) (![Sum.inr a, Sum.inl a, Sum.inl b, Sum.inr b] j) ↔ _
          fin_cases i <;> fin_cases j <;> simp [corona_ll, corona_lr, corona_rl, corona_rr, hab, hab.symm, hadj, hadj.symm]
  · rintro (⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩)
    · rw [gammaRho_congr e, chiRho_congr e, equality_path_one]
    · rw [gammaRho_congr e, chiRho_congr e, equality_path_two]
    · rw [gammaRho_congr e, chiRho_congr e, equality_path_four]

end Classification

/-! ## Theorem 1 and Proposition 4 -/

section Small
variable {V : Type*} [Fintype V] {H : SimpleGraph V}

/-- The final greedy coloring of a corona has at most one color different from 1 on each pair of a vertex and its leaf. -/
theorem gammaRho_corona_le [DecidableEq V] [Nonempty V] (H : SimpleGraph V) : gammaRho (corona H) ≤ Fintype.card V + 1 := by
  obtain ⟨l, h1, h2, v, hv⟩ := gammaRho_spec (corona H)
  obtain ⟨g1, -, g3⟩ := greedy_spec (G := corona H) l h1
  let f := greedy (corona H) l
  have hone : ∀ x : V, f (.inl x) = 1 ∨ f (.inr x) = 1 := by
    intro x
    by_contra h
    push Not at h
    have h0 : f (.inr x) ≠ 0 := (g1 _).1 (h2 _)
    obtain ⟨u, hu, hd⟩ := g3 (.inr x) 1 le_rfl (by change 1 < f (.inr x); omega)
    rcases SimpleGraph.edist_le_one_iff_adj_or_eq.1 (by exact_mod_cast hd) with h' | h'
    · rcases u with u | u
      · obtain rfl : u = x := h'
        exact h.1 hu
      · exact h'.elim
    · rw [h'] at hu
      exact h.2 hu
  have hsub : Icc 2 (f v) ⊆ univ.image fun x : V => if f (.inl x) = 1 then f (.inr x) else f (.inl x) := by
    intro i hi
    obtain ⟨i1, i2⟩ := mem_Icc.1 hi
    obtain ⟨u, -, hu⟩ := mem_image.1 (image_greedy (G := corona H) h1 v (mem_Icc.2 ⟨by omega, i2⟩))
    change f u = i at hu
    rcases u with u | u
    · exact mem_image.2 ⟨u, mem_univ u, by rw [if_neg (by omega), hu]⟩
    · exact mem_image.2 ⟨u, mem_univ u, by rw [if_pos ((hone u).resolve_right (by omega)), hu]⟩
  have := (card_le_card hsub).trans card_image_le
  rw [Nat.card_Icc, card_univ] at this
  change f v = _ at hv
  omega

/-- If all distances in `H` are at most 2, all vertices of `H` get different colors. -/
theorem gammaRho_of_dist_le_two [DecidableEq V] (hc : H.Connected) (h2 : ∀ u v, H.dist u v ≤ 2) :
    gammaRho (corona H) = Fintype.card V + 1 := by
  have := hc.nonempty
  refine le_antisymm (gammaRho_corona_le H) ?_
  let e := Fintype.equivFin V
  have hpos : 0 < Fintype.card V := Fintype.card_pos
  have h := le_gammaRho_corona (f := fun v => (e v).1 + 2) hc (fun v => by omega)
    (fun u v huv he _ => absurd (e.injective (Fin.ext (Nat.add_right_cancel he))) huv)
    (fun v l hl hlt => by
      have := (e v).2
      exact ⟨e.symm ⟨l - 2, by omega⟩, by simp only [Equiv.apply_symm_apply]; omega, (h2 _ _).trans hl⟩)
    (e.symm ⟨Fintype.card V - 1, by omega⟩) (by omega)
  simp only [Equiv.apply_symm_apply] at h
  omega

/-- A path with four vertices needs three colors. -/
theorem three_le_chiRho {W : Type*} [Finite W] {G : SimpleGraph W} {x y z w : W} (h1 : G.Adj x y) (h2 : G.Adj y z) (h3 : G.Adj z w)
    (hxz : x ≠ z) (hyw : y ≠ w) : 3 ≤ chiRho G := by
  obtain ⟨c, ⟨c1, c2⟩, c3⟩ := chiRho_spec G
  by_contra hlt
  have one : ∀ u v, G.Adj u v → c u ≠ c v := by
    intro u v h he
    have := c2 u v h.ne he
    rw [SimpleGraph.edist_eq_one_iff_adj.2 h] at this
    have : c u < 1 := by exact_mod_cast this
    have := c1 u
    omega
  have two : ∀ u v w, u ≠ w → G.Adj u v → G.Adj v w → c u = c w → c u < 2 := by
    intro u v w huw h h' he
    have hd := SimpleGraph.edist_le (SimpleGraph.Walk.cons h (SimpleGraph.Walk.cons h' SimpleGraph.Walk.nil))
    exact_mod_cast (c2 u w huw he).trans_le hd
  have b1 := one _ _ h1
  have b2 := one _ _ h2
  have b3 := one _ _ h3
  have d1 := two _ _ _ hxz h1 h2
  have d2 := two _ _ _ hyw h2 h3
  have := c1 x; have := c1 y; have := c1 z; have := c1 w
  have := c3 x; have := c3 y; have := c3 z; have := c3 w
  omega

/-- An independent set `I` of `H` gets the color 1, its leaves the color 3, the other leaves the color 1. -/
theorem chiRho_le_of_indep (hc : H.Connected) {I : Finset V} (hI : ∀ u ∈ I, ∀ v ∈ I, ¬ H.Adj u v) {k : ℕ} {c : V → ℕ} (hk : 3 ≤ k)
    (h : ∀ X : Finset V, (∀ v, v ∈ X ↔ v ∉ I) → Col H k X c) : chiRho (corona H) ≤ k := by
  classical
  have h := h (univ.filter fun v => v ∉ I) fun v => by simp
  have hX : ∀ v, v ∉ I → v ∈ univ.filter fun v => v ∉ I := fun v hv => mem_filter.2 ⟨mem_univ _, hv⟩
  have hI2 : ∀ u ∈ I, ∀ v ∈ I, u ≠ v → 2 ≤ H.dist u v := by
    intro u hu v hv huv
    have h1 := hc.pos_dist_of_ne huv
    have h2 : H.dist u v ≠ 1 := fun h => hI u hu v hv (SimpleGraph.dist_eq_one_iff_adj.1 h)
    omega
  refine Nat.sInf_le ⟨Sum.elim (fun v => if v ∈ I then 1 else c v) (fun v => if v ∈ I then 3 else 1), ⟨?_, ?_⟩, ?_⟩
  · rintro (v | v) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> split_ifs with hv
    · exact le_rfl
    · have := h.two v (hX v hv); omega
    · omega
    · exact le_rfl
  · rintro (u | u) (v | v) huv <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> intro he
    · have hne : u ≠ v := fun e => huv (congrArg _ e)
      split_ifs at he ⊢ with hu hv hv
      · exact edist_ll hc (hI2 u hu v hv hne)
      · have := h.two v (hX v hv); omega
      · have := h.two u (hX u hu); omega
      · exact edist_ll hc (h.pack u v hne he (by have := h.two u (hX u hu); omega))
    · rw [SimpleGraph.edist_comm]
      split_ifs at he ⊢ with hu hv hv
      · omega
      · have : v ≠ u := by rintro rfl; exact hv hu
        have := hc.pos_dist_of_ne this
        exact edist_rl hc (by omega)
      · exact absurd he (h.three u)
      · have := h.two u (hX u hu); omega
    · split_ifs at he ⊢ with hu hv hv
      · omega
      · exact absurd he.symm (h.three v)
      · have : u ≠ v := by rintro rfl; exact hu hv
        have := hc.pos_dist_of_ne this
        exact edist_rl hc (by omega)
      · have := h.two v (hX v hv); omega
    · have hne : u ≠ v := fun e => huv (congrArg _ e)
      split_ifs at he ⊢ with hu hv hv
      · exact edist_rr hc hne (by have := hI2 u hu v hv hne; omega)
      · omega
      · omega
      · exact edist_rr hc hne (by omega)
  · rintro (v | v) <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> split_ifs with hv
    · omega
    · exact h.le v (hX v hv)
    · omega
    · omega

/-- Theorem 1 (b) of the report: the star with `m` leaves. -/
theorem theorem_1 {m : ℕ} (hm : 2 ≤ m) : chiRho (corona (SimpleGraph.starGraph (0 : Fin (m + 1)))) = 3 ∧
    gammaRho (corona (SimpleGraph.starGraph (0 : Fin (m + 1)))) = m + 2 := by
  have hc := SimpleGraph.connected_starGraph (0 : Fin (m + 1))
  have hadj : ∀ v : Fin (m + 1), v ≠ 0 → (SimpleGraph.starGraph 0).Adj 0 v := fun v hv => SimpleGraph.starGraph_center_adj hv.symm
  constructor
  · refine le_antisymm ?_ ?_
    · refine chiRho_le_of_indep hc (I := univ.erase 0) (c := fun v => if v = 0 then 2 else 0) ?_ le_rfl fun X hX => ?_
      · intro u hu v hv h
        rcases (SimpleGraph.starGraph_adj.1 h).2 with h | h
        · exact ne_of_mem_erase hu h
        · exact ne_of_mem_erase hv h
      · have hX' : ∀ v, v ∈ X ↔ v = 0 := fun v => by rw [hX]; simp
        refine ⟨fun v hv => if_neg fun h => hv ((hX' v).2 h), fun v hv => ?_, fun v hv => ?_, fun v => ?_, fun u v huv he h0 => ?_⟩
        · rw [if_pos ((hX' v).1 hv)]
        · rw [if_pos ((hX' v).1 hv)]; omega
        · split_ifs <;> omega
        · by_cases hu : u = 0
          · by_cases hv : v = 0
            · exact absurd (hu.trans hv.symm) huv
            · simp [hu, hv] at he
          · exact absurd (if_neg hu) h0
    · have h1 : (1 : Fin (m + 1)) ≠ 0 := by
        intro h
        have := congrArg Fin.val h
        rw [Fin.val_one', Fin.val_zero, Nat.mod_eq_of_lt (by omega)] at this
        omega
      exact three_le_chiRho (G := corona (SimpleGraph.starGraph (0 : Fin (m + 1)))) (x := .inr 0) (y := .inl 0) (z := .inl 1) (w := .inr 1)
        rfl (hadj 1 h1) rfl (by simp) (by simp)
  · rw [gammaRho_of_dist_le_two hc, Fintype.card_fin]
    intro u v
    by_cases hu : u = 0
    · by_cases hv : v = 0
      · rw [hu, hv, SimpleGraph.dist_self]; omega
      · rw [hu, SimpleGraph.dist_eq_one_iff_adj.2 (hadj v hv)]; omega
    · by_cases hv : v = 0
      · rw [hv, SimpleGraph.dist_eq_one_iff_adj.2 (hadj u hu).symm]; omega
      · exact dist_two hc (hadj u hu) (hadj v hv)

/-- The corona of a tree is a tree. -/
theorem isTree_corona (hT : H.IsTree) : (corona H).IsTree := by
  classical
  have hc := hT.connected
  have hcc : (corona H).Connected := by
    obtain ⟨r⟩ := hc.nonempty
    let φ : H →g corona H := ⟨Sum.inl, fun h => h⟩
    have h0 : ∀ x, (corona H).Reachable (.inl r) x := by
      rintro (x | x)
      · exact (hc.preconnected r x).map φ
      · exact ((hc.preconnected r x).map φ).trans (SimpleGraph.Adj.reachable (show (corona H).Adj (.inl x) (.inr x) from rfl))
    have : Nonempty (V ⊕ V) := ⟨.inl r⟩
    exact ⟨fun x y => (h0 x).symm.trans (h0 y)⟩
  refine SimpleGraph.isTree_iff_connected_and_card.2 ⟨hcc, le_antisymm ?_ hcc.card_vert_le_card_edgeSet_add_one⟩
  have hcard := (SimpleGraph.isTree_iff_connected_and_card.1 hT).2
  have hsub : (corona H).edgeSet ⊆ Sym2.map Sum.inl '' H.edgeSet ∪ Set.range fun v : V => s(Sum.inl v, Sum.inr v) := by
    intro e he
    induction e using Sym2.ind with
    | _ x y =>
      rw [SimpleGraph.mem_edgeSet] at he
      rcases x with x | x <;> rcases y with y | y
      · exact Or.inl ⟨s(x, y), he, rfl⟩
      · obtain rfl : x = y := he
        exact Or.inr ⟨x, rfl⟩
      · obtain rfl : x = y := he
        exact Or.inr ⟨x, Sym2.eq_swap⟩
      · exact he.elim
  have h1 := (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (Set.ncard_union_le _ _)
  have h2 := Set.ncard_image_le (f := Sym2.map (Sum.inl : V → V ⊕ V)) (Set.toFinite H.edgeSet)
  have h3 : (Set.range fun v : V => s(Sum.inl v, (Sum.inr v : V ⊕ V))).ncard ≤ Nat.card V := by
    rw [← Set.image_univ]
    exact (Set.ncard_image_le Set.finite_univ).trans_eq (Set.ncard_univ V)
  rw [Nat.card_coe_set_eq] at hcard ⊢
  rw [Nat.card_sum]
  omega

/-- The difference is unbounded on the well-covered trees with `χ_ρ = 3`. -/
theorem unbounded (N : ℕ) : ∃ (n : ℕ) (G : SimpleGraph (Fin n ⊕ Fin n)), G.IsTree ∧ IsWellCovered G ∧ chiRho G = 3 ∧
    chiRho G + N ≤ gammaRho G := by
  obtain ⟨h1, h2⟩ := theorem_1 (m := N + 2) (by omega)
  exact ⟨N + 2 + 1, _, isTree_corona (SimpleGraph.isTree_starGraph 0), isWellCovered_corona _, h1, by rw [h1, h2]; omega⟩

/-- Proposition 4 of the report, complete graphs. -/
theorem proposition_4_complete [DecidableEq V] (h2 : 2 ≤ Fintype.card V) :
    chiRho (corona (⊤ : SimpleGraph V)) = Fintype.card V + 1 ∧ gammaRho (corona (⊤ : SimpleGraph V)) = Fintype.card V + 1 := by
  have : Nonempty V := Fintype.card_pos_iff.1 (by omega)
  have hc : (⊤ : SimpleGraph V).Connected := SimpleGraph.connected_top
  have hg : gammaRho (corona (⊤ : SimpleGraph V)) = Fintype.card V + 1 := by
    refine gammaRho_of_dist_le_two hc fun u v => ?_
    rw [SimpleGraph.dist_top]
    split_ifs <;> omega
  refine ⟨le_antisymm (hg ▸ chiRho_le_gammaRho _) ?_, hg⟩
  by_contra hlt
  obtain ⟨c, ⟨c1, c2⟩, c3⟩ := chiRho_spec (corona (⊤ : SimpleGraph V))
  have hadj : ∀ u v : V, u ≠ v → (corona (⊤ : SimpleGraph V)).Adj (.inl u) (.inl v) := fun u v h => h
  have hinj : Function.Injective fun v : V => c (.inl v) := by
    intro u v he
    by_contra huv
    have := c2 (.inl u) (.inl v) (by simpa using huv) he
    rw [SimpleGraph.edist_eq_one_iff_adj.2 (hadj u v huv)] at this
    have : c (.inl u) < 1 := by exact_mod_cast this
    have := c1 (.inl u)
    omega
  have himg : univ.image (fun v : V => c (.inl v)) = Icc 1 (Fintype.card V) := by
    refine eq_of_subset_of_card_le (fun i hi => ?_) (by rw [card_image_of_injective _ hinj, Nat.card_Icc, card_univ]; omega)
    obtain ⟨v, -, rfl⟩ := mem_image.1 hi
    have := c3 (.inl v)
    exact mem_Icc.2 ⟨c1 _, by omega⟩
  have hsurj : ∀ i, 1 ≤ i → i ≤ Fintype.card V → ∃ v : V, c (.inl v) = i := by
    intro i h1 h2
    have := mem_Icc.2 ⟨h1, h2⟩
    rw [← himg] at this
    obtain ⟨v, -, h⟩ := mem_image.1 this
    exact ⟨v, h⟩
  obtain ⟨v, hv⟩ := hsurj 1 le_rfl (by omega)
  have hle : (corona (⊤ : SimpleGraph V)).Adj (.inr v) (.inl v) := rfl
  have hj1 : c (.inr v) ≠ 1 := by
    intro h
    have := c2 (.inr v) (.inl v) hle.ne (h.trans hv.symm)
    rw [SimpleGraph.edist_eq_one_iff_adj.2 hle, h] at this
    exact absurd this (by simp)
  have := c1 (.inr v)
  have := c3 (.inr v)
  obtain ⟨u, hu⟩ := hsurj (c (.inr v)) (by omega) (by omega)
  have huv : v ≠ u := by rintro rfl; omega
  have h3 := c2 (.inr v) (.inl u) (by simp) hu.symm
  have h4 := SimpleGraph.edist_le (SimpleGraph.Walk.cons hle (SimpleGraph.Walk.cons (hadj v u huv) SimpleGraph.Walk.nil))
  have : c (.inr v) < 2 := by exact_mod_cast h3.trans_le h4
  omega

/-- Proposition 4 of the report, graphs of diameter 2. -/
theorem proposition_4_diameter_two [DecidableEq V] (hc : H.Connected) (h2 : ∀ u v, H.dist u v ≤ 2) {p q : V} (hpq : p ≠ q)
    (hn : ¬ H.Adj p q) : chiRho (corona H) ≤ Fintype.card V ∧ gammaRho (corona H) = Fintype.card V + 1 := by
  refine ⟨?_, gammaRho_of_dist_le_two hc h2⟩
  obtain ⟨m, hm, -⟩ := exists_toward hc hpq
  have hcard : ({p, q} : Finset V).card = 2 := card_pair hpq
  have h3 : 3 ≤ Fintype.card V := by
    have h : ({m, p, q} : Finset V).card = 3 := card_eq_three.2 ⟨m, p, q, hm.ne.symm, by rintro rfl; exact hn hm, hpq, rfl⟩
    rw [← h]
    exact card_le_univ _
  obtain ⟨c, hcol⟩ := exists_col_of_card H (k := Fintype.card V) (X := univ \ {p, q}) (by
    rw [card_sdiff_of_subset (subset_univ _), hcard, card_univ, S, card_erase_of_mem (mem_Icc.2 (by omega)), Nat.card_Icc]
    omega)
  refine chiRho_le_of_indep hc (I := {p, q}) (c := c) ?_ h3 fun X hX => ?_
  · intro u hu v hv h
    simp only [mem_insert, mem_singleton] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact SimpleGraph.irrefl _ h
    · exact hn h
    · exact hn h.symm
    · exact SimpleGraph.irrefl _ h
  · obtain rfl : X = univ \ {p, q} := by ext v; rw [hX]; simp
    exact hcol

end Small

/-! ## Theorem 8 -/

section Radius
variable {V : Type*} [Fintype V] {H : SimpleGraph V}

/-- The colors `2, …, i` have been given as large classes one after the other; `s` has no color, and no neighbor of `s` has the color 3. -/
structure Stage (H : SimpleGraph V) (s : V) (i : ℕ) (f : V → ℕ) : Prop where
  val : ∀ v, f v = 0 ∨ 2 ≤ f v ∧ f v ≤ i
  pack : ∀ u v, u ≠ v → f u = f v → f u ≠ 0 → f u < H.dist u v
  greedy : ∀ v l, 2 ≤ l → l < f v → ∃ u, f u = l ∧ H.dist u v ≤ l
  full : ∀ v, f v = 0 → ∀ l, 2 ≤ l → l ≤ i → ∃ u, f u = l ∧ H.dist u v ≤ l
  zero : f s = 0
  three : ∀ y, H.Adj s y → f y ≠ 3

theorem Stage.next {s : V} {i : ℕ} {f : V → ℕ} (h : Stage H s i f) (hi : 1 ≤ i) {w : V} (hw : f w = 0) (hws : w ≠ s)
    (hd : H.dist w s ≤ i + 1) (h3 : i = 2 → ∀ y, H.Adj s y → y ≠ w ∧ H.dist w y ≤ 3) :
    ∃ f', Stage H s (i + 1) f' ∧ f' w = i + 1 ∧ (∀ v, f v ≠ 0 → f' v = f v) := by
  classical
  obtain ⟨X, hX, hmax⟩ := exists_max_image ((univ.filter fun v => f v = 0).powerset.filter fun X => w ∈ X ∧
    ∀ u ∈ X, ∀ v ∈ X, u ≠ v → i + 1 < H.dist u v) card ⟨{w}, mem_filter.2 ⟨mem_powerset.2 (singleton_subset_iff.2 (mem_filter.2
      ⟨mem_univ _, hw⟩)), mem_singleton_self _, by
      intro u hu v hv huv
      rw [mem_singleton] at hu hv
      exact absurd (hu.trans hv.symm) huv⟩⟩
  obtain ⟨hX0, hwX, hXp⟩ := mem_filter.1 hX
  have hX0 : ∀ v ∈ X, f v = 0 := fun v hv => (mem_filter.1 (mem_powerset.1 hX0 hv)).2
  have hnear : ∀ v, f v = 0 → v ∉ X → ∃ u ∈ X, H.dist u v ≤ i + 1 := by
    intro v hv hvX
    by_contra hno
    push Not at hno
    have := hmax (insert v X) (mem_filter.2 ⟨mem_powerset.2 fun u hu => ?_, mem_insert_of_mem hwX, ?_⟩)
    · rw [card_insert_of_notMem hvX] at this
      omega
    · rcases mem_insert.1 hu with hu | hu
      · exact mem_filter.2 ⟨mem_univ _, hu ▸ hv⟩
      · exact mem_filter.2 ⟨mem_univ _, hX0 u hu⟩
    · intro u hu u' hu' huu
      rcases mem_insert.1 hu with h1 | h1 <;> rcases mem_insert.1 hu' with h2 | h2
      · exact absurd (h1.trans h2.symm) huu
      · rw [h1, SimpleGraph.dist_comm]; exact hno u' h2
      · rw [h2]; exact hno u h1
      · exact hXp u h1 u' h2 huu
  have hsX : s ∉ X := fun hs => by have := hXp w hwX s hs hws; omega
  let f' : V → ℕ := fun v => if v ∈ X then i + 1 else f v
  have fX : ∀ v ∈ X, f' v = i + 1 := fun v hv => if_pos hv
  have fo : ∀ v, v ∉ X → f' v = f v := fun v hv => if_neg hv
  have fk : ∀ v, f v ≠ 0 → f' v = f v := fun v hv => fo v fun h' => hv (hX0 v h')
  have hle : ∀ v, f v ≤ i := fun v => by rcases h.val v with h | h <;> omega
  have lift : ∀ u l, 2 ≤ l → f u = l → f' u = l := fun u l hl hu => (fk u (by omega)).trans hu
  refine ⟨f', ⟨fun v => ?_, fun u v huv he h0 => ?_, fun v l hl hlt => ?_, fun v hv l hl hli => ?_, (fo s hsX).trans h.zero, fun y hy => ?_⟩,
    fX w hwX, fk⟩
  · by_cases hv : v ∈ X
    · rw [fX v hv]; omega
    · rw [fo v hv]; rcases h.val v with h | h <;> omega
  · by_cases hu : u ∈ X <;> by_cases hv : v ∈ X
    · rw [fX u hu]; exact hXp u hu v hv huv
    · rw [fX u hu, fo v hv] at he; have := hle v; omega
    · rw [fX v hv, fo u hu] at he; have := hle u; omega
    · rw [fo u hu, fo v hv] at he
      rw [fo u hu] at h0 ⊢
      exact h.pack u v huv he h0
  · by_cases hv : v ∈ X
    · rw [fX v hv] at hlt
      obtain ⟨u, hu, hd⟩ := h.full v (hX0 v hv) l hl (by omega)
      exact ⟨u, lift u l hl hu, hd⟩
    · rw [fo v hv] at hlt
      obtain ⟨u, hu, hd⟩ := h.greedy v l hl hlt
      exact ⟨u, lift u l hl hu, hd⟩
  · have hvX : v ∉ X := fun h' => by rw [fX v h'] at hv; omega
    rw [fo v hvX] at hv
    by_cases hl' : l = i + 1
    · obtain ⟨u, hu, hd⟩ := hnear v hv hvX
      exact ⟨u, (fX u hu).trans hl'.symm, by omega⟩
    · obtain ⟨u, hu, hd⟩ := h.full v hv l hl (by omega)
      exact ⟨u, lift u l hl hu, hd⟩
  · by_cases hyX : y ∈ X
    · rw [fX y hyX]
      intro hi3
      obtain ⟨h1, h2⟩ := h3 (by omega) y hy
      have := hXp w hwX y hyX h1.symm
      omega
    · rw [fo y hyX]; exact h.three y hy

/-- The end of the construction, with Lemma 9 of the report. -/
theorem Stage.finish [DecidableEq V] (hc : H.Connected) {s : V} {i : ℕ} {f : V → ℕ} (h : Stage H s i f) (hi : 3 ≤ i)
    (hall : ∀ v, v ≠ s → f v ≠ 0) : chiRho (corona H) < gammaRho (corona H) := by
  have hle : ∀ v, f v ≤ i := fun v => by rcases h.val v with h | h <;> omega
  have h1 : i + 1 ≤ gammaRho (corona H) := by
    let f' := Function.update f s (i + 1)
    have fs : f' s = i + 1 := Function.update_self ..
    have fo : ∀ v, v ≠ s → f' v = f v := fun v hv => Function.update_of_ne hv ..
    have lift : ∀ u l, 2 ≤ l → f u = l → f' u = l := fun u l hl hu => by
      rw [fo u (by rintro rfl; rw [h.zero] at hu; omega), hu]
    have := le_gammaRho_corona (f := f') hc (fun v => ?_) (fun u v huv he h0 => ?_) (fun v l hl hlt => ?_) s (by omega)
    · rwa [fs] at this
    · by_cases hv : v = s
      · rw [hv, fs]; omega
      · rw [fo v hv]; rcases h.val v with h | h <;> omega
    · by_cases hu : u = s
      · have hv : v ≠ s := fun e => huv (hu.trans e.symm)
        rw [hu, fs, fo v hv] at he
        have := hle v; omega
      · by_cases hv : v = s
        · rw [hv, fs, fo u hu] at he
          have := hle u; omega
        · rw [fo u hu, fo v hv] at he
          rw [fo u hu] at h0 ⊢
          exact h.pack u v huv he h0
    · by_cases hv : v = s
      · rw [hv, fs] at hlt
        obtain ⟨u, hu, hd⟩ := h.full s h.zero l hl (by omega)
        exact ⟨u, lift u l hl hu, hv ▸ hd⟩
      · rw [fo v hv] at hlt
        obtain ⟨u, hu, hd⟩ := h.greedy v l hl hlt
        exact ⟨u, lift u l hl hu, hd⟩
  have h2 : chiRho (corona H) ≤ i := by
    refine chiRho_le_of_indep hc (I := univ.filter fun v => f v = 3 ∨ v = s) (c := fun v => if f v = 3 then 0 else f v) ?_ hi fun X hX => ?_
    · intro u hu v hv huv
      rcases (mem_filter.1 hu).2 with hu | hu <;> rcases (mem_filter.1 hv).2 with hv | hv
      · have := h.pack u v huv.ne (hu.trans hv.symm) (by omega)
        rw [SimpleGraph.dist_eq_one_iff_adj.2 huv] at this
        omega
      · exact h.three u (hv ▸ huv.symm) hu
      · exact h.three v (hu ▸ huv) hv
      · exact huv.ne (hu.trans hv.symm)
    · have hX' : ∀ v, v ∈ X ↔ f v ≠ 3 ∧ v ≠ s := fun v => by rw [hX]; simp
      refine ⟨fun v hv => ?_, fun v hv => ?_, fun v hv => ?_, fun v => ?_, fun u v huv he h0 => ?_⟩
      · split_ifs with h3
        · rfl
        · have : v = s := by by_contra h'; exact hv ((hX' v).2 ⟨h3, h'⟩)
          rw [this, h.zero]
      · obtain ⟨h3, h4⟩ := (hX' v).1 hv
        rw [if_neg h3]
        have := hall v h4
        rcases h.val v with h | h <;> omega
      · obtain ⟨h3, -⟩ := (hX' v).1 hv
        rw [if_neg h3]; exact hle v
      · split_ifs with h3 <;> omega
      · by_cases hu : f u = 3
        · exact absurd (if_pos hu) h0
        · by_cases hv : f v = 3
          · simp only [if_neg hu, if_pos hv] at he
            simp only [if_neg hu] at h0
            exact absurd he h0
          · simp only [if_neg hu, if_neg hv] at he h0 ⊢
            exact h.pack u v huv he h0
  omega

omit [Fintype V] in
theorem dist_getVert {u v : V} (hc : H.Connected) (p : H.Walk u v) (i j : ℕ) (hj : i + j ≤ p.length) :
    H.dist (p.getVert i) (p.getVert (i + j)) ≤ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h1 := ih (by omega)
    have h2 := SimpleGraph.dist_eq_one_iff_adj.2 (p.adj_getVert_succ (i := i + j) (by omega))
    have h3 := hc.dist_triangle (u := p.getVert i) (v := p.getVert (i + j)) (w := p.getVert (i + j + 1))
    rw [← add_assoc]
    omega

theorem few_colors_four : ∀ x : Fin 4 → Fin 2, ∃ a b : Fin 4, a < b ∧ x a = x b ∧ b.1 - a.1 ≤ (x a).1 + 2 := by decide +kernel

theorem few_colors_five : ∀ x : Fin 5 → Fin 3, ∃ a b : Fin 5, a < b ∧ x a = x b ∧ b.1 - a.1 ≤ (x a).1 + 2 := by decide +kernel

omit [Fintype V] in
/-- As long as another vertex has no color, there is one close to `s`. -/
theorem Stage.exists_near (hc : H.Connected) {s : V} (h6 : ∀ v, H.dist s v ≤ 6) {i : ℕ} {f : V → ℕ} (h : Stage H s i f) (hi : 3 ≤ i)
    {v : V} (hvs : v ≠ s) (hv : f v = 0) : ∃ w, f w = 0 ∧ w ≠ s ∧ H.dist w s ≤ i + 1 := by
  by_contra hno
  push Not at hno
  have hfar := hno v hv hvs
  rw [SimpleGraph.dist_comm] at hfar
  have hv6 := h6 v
  obtain ⟨p, hp⟩ := hc.exists_walk_length_eq_dist s v
  have hcol : ∀ j, 1 ≤ j → j ≤ i + 1 → 2 ≤ f (p.getVert j) ∧ f (p.getVert j) ≤ i := by
    intro j h1 h2
    have d1 := dist_getVert hc p 0 j (by omega)
    have d2 := dist_getVert hc p j (p.length - j) (by omega)
    rw [show j + (p.length - j) = p.length by omega, SimpleGraph.Walk.getVert_length] at d2
    rw [zero_add, SimpleGraph.Walk.getVert_zero] at d1
    have hne : p.getVert j ≠ s := fun h => by rw [h] at d2; omega
    have h0 : f (p.getVert j) ≠ 0 := fun h0 => by
      have := hno _ h0 hne
      rw [SimpleGraph.dist_comm] at this
      omega
    exact (h.val _).resolve_left h0
  have hpack : ∀ a b : ℕ, 1 ≤ a → a < b → b ≤ i + 1 → f (p.getVert a) = f (p.getVert b) → f (p.getVert a) < b - a := by
    intro a b h1 h2 h3 he
    have d := dist_getVert hc p a (b - a) (by omega)
    rw [show a + (b - a) = b by omega] at d
    have hne : p.getVert a ≠ p.getVert b := by
      intro heq
      have d1 := dist_getVert hc p 0 a (by omega)
      have d2 := dist_getVert hc p b (p.length - b) (by omega)
      rw [show b + (p.length - b) = p.length by omega, SimpleGraph.Walk.getVert_length, ← heq] at d2
      rw [zero_add, SimpleGraph.Walk.getVert_zero] at d1
      have := hc.dist_triangle (u := s) (v := p.getVert a) (w := v)
      omega
    exact (h.pack _ _ hne he (by have := hcol a h1 (by omega); omega)).trans_le d
  rcases (show i = 3 ∨ i = 4 by omega) with rfl | rfl
  · obtain ⟨a, b, hab, he, hd⟩ := few_colors_four fun j => ⟨f (p.getVert (j.1 + 1)) - 2, by have := hcol (j.1 + 1) (by omega) (by omega); omega⟩
    have ha := hcol (a.1 + 1) (by omega) (by omega)
    have hb := hcol (b.1 + 1) (by omega) (by omega)
    have hab' : a.1 < b.1 := hab
    have he' := congrArg Fin.val he
    simp only at he' hd
    have := hpack (a.1 + 1) (b.1 + 1) (by omega) (by omega) (by omega) (by omega)
    omega
  · obtain ⟨a, b, hab, he, hd⟩ := few_colors_five fun j => ⟨f (p.getVert (j.1 + 1)) - 2, by have := hcol (j.1 + 1) (by omega) (by omega); omega⟩
    have ha := hcol (a.1 + 1) (by omega) (by omega)
    have hb := hcol (b.1 + 1) (by omega) (by omega)
    have hab' : a.1 < b.1 := hab
    have he' := congrArg Fin.val he
    simp only at he' hd
    have := hpack (a.1 + 1) (b.1 + 1) (by omega) (by omega) (by omega) (by omega)
    omega

theorem Stage.run [DecidableEq V] (hc : H.Connected) {s : V} (h6 : ∀ v, H.dist s v ≤ 6) (n : ℕ) : ∀ i f, Stage H s i f → 3 ≤ i →
    (univ.filter fun v => f v = 0).card = n → chiRho (corona H) < gammaRho (corona H) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro i f h hi hn
    by_cases hall : ∀ v, v ≠ s → f v ≠ 0
    · exact h.finish hc hi hall
    · push Not at hall
      obtain ⟨v, hvs, hv⟩ := hall
      obtain ⟨w, hw, hws, hd⟩ := h.exists_near hc h6 hi hvs hv
      obtain ⟨f', h', hw', hk⟩ := h.next (by omega) hw hws hd (by omega)
      refine ih _ ?_ (i + 1) f' h' (by omega) rfl
      rw [← hn]
      refine card_lt_card ⟨fun u hu => ?_, fun hsub => ?_⟩
      · refine mem_filter.2 ⟨mem_univ _, ?_⟩
        by_contra h0
        exact h0 ((hk u h0).symm.trans (mem_filter.1 hu).2)
      · have := (mem_filter.1 (hsub (mem_filter.2 ⟨mem_univ w, hw⟩))).2
        omega

/-- Theorem 8 of the report. The radius is at most 6 if and only if some vertex has distance at most 6 to all vertices. -/
theorem theorem_8 [DecidableEq V] (hc : H.Connected) (hn : H ≠ ⊤) (hr : ∃ r, ∀ v, H.dist r v ≤ 6) :
    chiRho (corona H) < gammaRho (corona H) := by
  obtain ⟨s, h6, v₀, hv₀⟩ : ∃ s, (∀ v, H.dist s v ≤ 6) ∧ ∃ v, 2 ≤ H.dist s v := by
    obtain ⟨r, hr⟩ := hr
    by_cases h : ∃ v, 2 ≤ H.dist r v
    · exact ⟨r, hr, h⟩
    · push Not at h
      obtain ⟨p, q, hpq, hadj⟩ : ∃ p q, p ≠ q ∧ ¬ H.Adj p q := by
        by_contra hno
        push Not at hno
        exact hn (by ext p q; exact ⟨fun h => h.ne, fun h => hno p q h⟩)
      refine ⟨p, fun v => ?_, q, ?_⟩
      · have h1 := hc.dist_triangle (u := p) (v := r) (w := v)
        have h2 := h p
        have h3 := h v
        rw [SimpleGraph.dist_comm] at h2
        omega
      · have h1 := hc.pos_dist_of_ne hpq
        have h2 : H.dist p q ≠ 1 := fun h => hadj (SimpleGraph.dist_eq_one_iff_adj.1 h)
        omega
  obtain ⟨t, ht, ht'⟩ := exists_toward hc (b := s) (y := v₀) (by rintro rfl; rw [SimpleGraph.dist_self] at hv₀; omega)
  obtain ⟨v, hv, hv'⟩ := exists_toward hc (b := t) (y := v₀) (by rintro rfl; rw [SimpleGraph.dist_self] at ht'; omega)
  have hvs : v ≠ s := by rintro rfl; omega
  have hsv : H.dist v s ≤ 2 := dist_two hc hv ht.symm
  have hsv' : ¬ H.Adj s v := fun h => by
    have := dist_adj hc v₀ h
    omega
  have h1 : Stage H s 1 fun _ => 0 := ⟨fun _ => Or.inl rfl, fun _ _ _ _ h => absurd rfl h, fun _ _ _ h => absurd h (Nat.not_lt_zero _),
    fun _ _ l hl hl' => by omega, rfl, fun _ _ h => by omega⟩
  obtain ⟨f₂, h2, ht2, -⟩ := h1.next le_rfl (w := t) rfl ht.ne.symm (by rw [SimpleGraph.dist_eq_one_iff_adj.2 ht.symm]; omega) (by omega)
  have hv2 : f₂ v = 0 := by
    by_contra h0
    have h3 := (h2.val v).resolve_left h0
    have h4 := h2.pack t v hv.ne (by omega) (by omega)
    rw [SimpleGraph.dist_eq_one_iff_adj.2 hv] at h4
    omega
  obtain ⟨f₃, h3, -, -⟩ := h2.next (by omega) hv2 hvs (by omega) (fun _ y hy => ⟨by rintro rfl; exact hsv' hy, by
    have h5 := hc.dist_triangle (u := v) (v := s) (w := y)
    rw [SimpleGraph.dist_eq_one_iff_adj.2 hy] at h5
    omega⟩)
  exact Stage.run hc h6 _ 3 f₃ h3 le_rfl rfl

/-- A connected graph with at most 13 vertices has radius at most 6. -/
theorem radius_le (hc : H.Connected) (h13 : Fintype.card V ≤ 13) : ∃ r, ∀ v, H.dist r v ≤ 6 := by
  classical
  obtain ⟨T, hTH, hT⟩ := hc.exists_isTree_le
  have hTc := hT.connected
  have := hc.nonempty
  suffices h : ∃ r, ∀ v, T.dist r v ≤ 6 by
    obtain ⟨r, hr⟩ := h
    refine ⟨r, fun v => ?_⟩
    obtain ⟨p, hp⟩ := hTc.exists_walk_length_eq_dist r v
    have := SimpleGraph.dist_le (p.map (SimpleGraph.Hom.ofLE hTH))
    rw [SimpleGraph.Walk.length_map, hp] at this
    exact this.trans (hr v)
  obtain ⟨⟨a, b⟩, -, hmax⟩ := exists_max_image (univ : Finset (V × V)) (fun p => T.dist p.1 p.2) univ_nonempty
  have hmax : ∀ u v, T.dist u v ≤ T.dist a b := fun u v => hmax (u, v) (mem_univ _)
  by_cases hD : T.dist a b ≤ 6
  · exact ⟨a, fun v => (hmax a v).trans hD⟩
  obtain ⟨p, hp⟩ := hTc.exists_walk_length_eq_dist a b
  have hg : ∀ j, j ≤ p.length → T.dist a (p.getVert j) = j ∧ T.dist (p.getVert j) b = p.length - j := by
    intro j hj
    have d1 := dist_getVert hTc p 0 j (by omega)
    have d2 := dist_getVert hTc p j (p.length - j) (by omega)
    rw [show j + (p.length - j) = p.length by omega, SimpleGraph.Walk.getVert_length] at d2
    rw [zero_add, SimpleGraph.Walk.getVert_zero] at d1
    have := hTc.dist_triangle (u := a) (v := p.getVert j) (w := b)
    omega
  have hD13 : p.length + 1 ≤ 13 := by
    refine le_trans ?_ h13
    have := Fintype.card_le_of_injective (fun j : Fin (p.length + 1) => p.getVert j.1) fun i j h => Fin.ext (by
      have h1 := (hg i.1 (by omega)).1
      have h2 := (hg j.1 (by omega)).1
      simp only at h
      rw [h] at h1
      omega)
    rwa [Fintype.card_fin] at this
  obtain ⟨m1, m2⟩ := hg (p.length / 2) (by omega)
  generalize p.getVert (p.length / 2) = m at m1 m2
  rw [SimpleGraph.dist_comm] at m1
  refine ⟨m, fun y => ?_⟩
  obtain ⟨c, hc1, hc2⟩ := exists_toward hTc (b := m) (y := b) (by rintro rfl; rw [SimpleGraph.dist_self] at m2; omega)
  rcases adj_or hT hc1 y with h | h
  · -- `y` lies in the direction of `b`, so not in the direction of `a`
    have ha : T.dist c a = T.dist m a + 1 := by
      rcases adj_or hT hc1 a with h' | h'
      · have := hTc.dist_triangle (u := a) (v := c) (w := b)
        rw [SimpleGraph.dist_comm (u := a) (v := c)] at this
        omega
      · exact h'
    have h1 := dist_through hT _ m c rfl hc1 h.symm ha
    have h2 := hmax a y
    omega
  · have h1 := dist_through hT _ m c rfl hc1 hc2 h
    have h2 := hmax y b
    omega

/-- The last statement of Theorem 8 of the report. -/
theorem theorem_8_small [DecidableEq V] (hc : H.Connected) (hn : H ≠ ⊤) (h13 : Fintype.card V ≤ 13) :
    chiRho (corona H) < gammaRho (corona H) := theorem_8 hc hn (radius_le hc h13)

end Radius

end GrundyPacking

#print axioms GrundyPacking.chiRho_spec
#print axioms GrundyPacking.gammaRho_spec
#print axioms GrundyPacking.theorem_2
#print axioms GrundyPacking.isWellCovered_corona
#print axioms GrundyPacking.not_forall_wellCovered
#print axioms GrundyPacking.chiRho_le_gammaRho
#print axioms GrundyPacking.exists_corona
#print axioms GrundyPacking.corollary_3
#print axioms GrundyPacking.theorem_1
#print axioms GrundyPacking.unbounded
#print axioms GrundyPacking.proposition_4_complete
#print axioms GrundyPacking.proposition_4_diameter_two
#print axioms GrundyPacking.theorem_8
#print axioms GrundyPacking.theorem_8_small
