import SeveralTrees

/-!
# `M_k(m)`, `mast_k(n)` and `MkProp`: the relations between them
-/

open Finset

namespace OneCat

namespace S052

open BT

/-- For `n ≥ 1` there is a tree with distinct leaves and the leaves `0, …, n - 1`. -/
lemma exists_tree {n : ℕ} (hn : 1 ≤ n) : ∃ T : BT, T.WF ∧ T.leaves = range n := by
  obtain ⟨w, -, l, -⟩ := lc_props (n - 1) 0
  exact ⟨lc 0 (n - 1), w, by rw [l, show 0 + (n - 1) + 1 = n by omega, range_eq_Ico]⟩

lemma mkprop_le {k m n : ℕ} (hn : 1 ≤ n) (h : MkProp k m n) : m ≤ n := by
  obtain ⟨T, w, l⟩ := exists_tree hn
  obtain ⟨S, hS, hc, -⟩ := h (fun _ => T) (fun _ _ => ⟨w, l⟩)
  rw [← hc]
  simpa using card_le_card hS

lemma agreeTT_empty (T U : BT) : AgreeTT T U ∅ := by
  intro P Q hP _
  rw [prune_emptyset] at hP
  cases hP

lemma mkprop_zero (k n : ℕ) : MkProp k 0 n :=
  fun _ _ => ⟨∅, empty_subset _, card_empty, fun _ _ => agreeTT_empty _ _⟩

lemma agreeTT_mono {T U : BT} (hT : T.WF) (hU : U.WF) {S S' : Finset ℕ} (hS' : S' ⊆ S)
    (hST : S ⊆ T.leaves) (hSU : S ⊆ U.leaves) (h : AgreeTT T U S) : AgreeTT T U S' := by
  rw [agreeTT_iff hT hU hST hSU] at h
  rw [agreeTT_iff hT hU (hS'.trans hST) (hS'.trans hSU)]
  intro a ha b hb c hc d hd
  exact h a (hS' ha) b (hS' hb) c (hS' hc) d (hS' hd)

/-- `MkProp k m n` is downward closed in `m`. -/
lemma mkprop_mono_m {k m m' n : ℕ} (hm : m' ≤ m) (h : MkProp k m n) : MkProp k m' n := by
  intro t ht
  obtain ⟨S, hS, hc, ha⟩ := h t ht
  obtain ⟨S', hS', hc'⟩ := exists_subset_card_eq (show m' ≤ S.card by rw [hc]; exact hm)
  refine ⟨S', hS'.trans hS, hc', fun v hv => ?_⟩
  have h0 : 0 < k := by omega
  exact agreeTT_mono (ht v hv).1 (ht 0 h0).1 hS' (by rw [(ht v hv).2]; exact hS)
    (by rw [(ht 0 h0).2]; exact hS) (ha v hv)

/-- `MkProp k m n` is upward closed in `n ≥ 1`: restrict the trees to `0, …, n - 1`. -/
lemma mkprop_mono_n {k m n n' : ℕ} (hn : 1 ≤ n) (hnn : n ≤ n') (h : MkProp k m n) :
    MkProp k m n' := by
  intro t ht
  have hsub : ∀ v < k, range n ⊆ (t v).leaves := fun v hv => by
    rw [(ht v hv).2]; exact range_subset_range.mpr hnn
  have hP : ∀ v, ∃ P : BT, v < k → P.WF ∧ P.leaves = range n ∧
      ∀ a ∈ range n, ∀ b ∈ range n, ∀ c ∈ range n, ∀ d ∈ range n,
        (P.Qt a b c d ↔ (t v).Qt a b c d) := by
    intro v
    by_cases hv : v < k
    · obtain ⟨P, -, w, l, q⟩ := prune_spec (ht v hv).1 (hsub v hv) ⟨0, mem_range.mpr hn⟩
      exact ⟨P, fun _ => ⟨w, l, q⟩⟩
    · exact ⟨leaf 0, fun h => absurd h hv⟩
  choose P hP using hP
  obtain ⟨S, hS, hc, ha⟩ := h P (fun v hv => ⟨(hP v hv).1, (hP v hv).2.1⟩)
  refine ⟨S, hS.trans (range_subset_range.mpr hnn), hc, fun v hv => ?_⟩
  have h0 : 0 < k := by omega
  have h1 := ha v hv
  rw [agreeTT_iff (hP v hv).1 (hP 0 h0).1 ((hP v hv).2.1 ▸ hS) ((hP 0 h0).2.1 ▸ hS)] at h1
  rw [agreeTT_iff (ht v hv).1 (ht 0 h0).1 (hS.trans (hsub v hv)) (hS.trans (hsub 0 h0))]
  intro a ha' b hb c hc' d hd h12 h13 h14 h23 h24 h34
  rw [← (hP v hv).2.2 a (hS ha') b (hS hb) c (hS hc') d (hS hd),
    ← (hP 0 h0).2.2 a (hS ha') b (hS hb) c (hS hc') d (hS hd)]
  exact h1 a ha' b hb c hc' d hd h12 h13 h14 h23 h24 h34

/-- **`MkProp` and `mast`.** For `n ≥ 1`, any `k` trees on `n` leaves agree on `m` leaves exactly
when `m ≤ mast_k(n)`. -/
theorem mkprop_iff_mast {k m n : ℕ} (hn : 1 ≤ n) : MkProp k m n ↔ m ≤ mast k n := by
  constructor
  · intro h
    exact le_mast (mkprop_le hn h) h
  · intro h
    have hs : MkProp k (mast k n) n := by
      classical
      unfold mast
      exact Nat.findGreatest_spec (P := fun m => MkProp k m n) (Nat.zero_le n) (mkprop_zero k n)
    exact mkprop_mono_m h hs

/-- `mast_k(n)` is non-decreasing in `n ≥ 1`. -/
theorem mast_mono {k n n' : ℕ} (hn : 1 ≤ n) (hnn : n ≤ n') : mast k n ≤ mast k n' :=
  (mkprop_iff_mast (hn.trans hnn)).mp (mkprop_mono_n hn hnn ((mkprop_iff_mast hn).mpr le_rfl))

/-- For `k, m ≥ 2` some `n ≥ 1` has `MkProp k m n` (Theorem 3). -/
lemma mkprop_exists {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) : ∃ n, 1 ≤ n ∧ MkProp k m n := by
  set R := 2 ^ (k - 1) * B7 k m with hR
  have hB := B7_pos (by omega : 1 ≤ k) (by omega : 1 ≤ m)
  have hR0 : 0 ≤ R := by positivity
  set n0 := ⌈(2 : ℝ) ^ R⌉₊ with hn0
  have h2R : (1 : ℝ) ≤ (2 : ℝ) ^ R := Real.one_le_rpow (by norm_num) hR0
  have hn0ge : (2 : ℝ) ^ R ≤ n0 := Nat.le_ceil _
  have hn0pos : (0 : ℝ) < n0 := by linarith
  have hlog : R ≤ Real.logb 2 n0 := by
    rw [Real.le_logb_iff_rpow_le one_lt_two hn0pos]; exact hn0ge
  have hP : MkProp k m n0 := fun t ht =>
    thm3_main k m n0 hk hm t (fun v hv => (ht v hv).1) (fun v hv => (ht v hv).2) hlog
  exact ⟨n0, by exact_mod_cast (by linarith : (1 : ℝ) ≤ n0), hP⟩

/-- `M_k(m) ≥ 1`, and any `k` trees on `M_k(m)` leaves agree on `m` leaves. -/
theorem mk_spec {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) : 1 ≤ Mk k m ∧ MkProp k m (Mk k m) := by
  obtain ⟨n, hn⟩ := mkprop_exists hk hm
  unfold Mk
  exact Nat.sInf_mem (s := {n | 1 ≤ n ∧ MkProp k m n}) ⟨n, hn⟩

/-- For `n ≥ 1`: `M_k(m) ≤ n` exactly when any `k` trees on `n` leaves agree on `m` leaves. -/
theorem mk_le_iff {k m n : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) (hn : 1 ≤ n) :
    Mk k m ≤ n ↔ MkProp k m n := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := mk_spec hk hm
    exact mkprop_mono_n h1 h h2
  · intro h
    exact Nat.sInf_le ⟨hn, h⟩

/-- **`M_k(m)` is the least `n` with `mast_k(n) ≥ m`** (for `k, m ≥ 2`). -/
theorem mk_least {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    1 ≤ Mk k m ∧ m ≤ mast k (Mk k m) ∧ ∀ n, 1 ≤ n → m ≤ mast k n → Mk k m ≤ n := by
  obtain ⟨h1, h2⟩ := mk_spec hk hm
  refine ⟨h1, (mkprop_iff_mast h1).mp h2, fun n hn h => ?_⟩
  exact (mk_le_iff hk hm hn).mpr ((mkprop_iff_mast hn).mpr h)

/-- `M_k(m) ≤ n ⟺ m ≤ mast_k(n)` for `n ≥ 1`. -/
theorem mk_le_iff_mast {k m n : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) (hn : 1 ≤ n) :
    Mk k m ≤ n ↔ m ≤ mast k n :=
  (mk_le_iff hk hm hn).trans (mkprop_iff_mast hn)

/-- Lower bounds for `M_k(m)`: if some `k` trees on `n` leaves agree on no `m` leaves, then
`n < M_k(m)`. -/
theorem lt_mk {k m n : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) (h : ¬ MkProp k m n) : n < Mk k m := by
  by_contra hlt
  have hle := not_lt.mp hlt
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · have := (mk_spec hk hm).1; omega
  · exact h ((mk_le_iff hk hm hn).mp hle)

end S052

end OneCat

#print axioms OneCat.S052.mkprop_iff_mast
#print axioms OneCat.S052.mast_mono
#print axioms OneCat.S052.mk_spec
#print axioms OneCat.S052.mk_le_iff
#print axioms OneCat.S052.mk_least
#print axioms OneCat.S052.mk_le_iff_mast
#print axioms OneCat.S052.lt_mk
