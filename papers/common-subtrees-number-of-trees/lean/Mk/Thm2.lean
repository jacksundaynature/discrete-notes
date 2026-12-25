import Prop7
import MkBasic

/-!
# Theorem 2 of AMR-2026-053

`log M_k(m) ≤ 1 + 2^(k-1) (10 + 3 log k + log m) C(k + ⌊m/2⌋ - 1, k)` for `k, m ≥ 2`.
-/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- **The bound for `F`** (proof of Theorem 2): with `G = F + D` and `s(m) = ⌊m/2⌋ - 1`,
`G(u, m) ≤ (D + log m) C(u + s(m), u)`. -/
theorem G_bound (D : ℝ) : ∀ u m, 2 ≤ m →
    Fk D u m + D ≤ (D + Real.logb 2 m) * ((u + (m / 2 - 1)).choose u : ℝ) := by
  intro u
  induction u with
  | zero => intro m _; rw [Fk_zero, Nat.choose_zero_right]; push_cast; linarith
  | succ u ihu =>
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ihm =>
      intro hm
      by_cases h4 : m < 4
      · rw [Fk_small D _ h4, show m / 2 - 1 = 0 by omega, add_zero, Nat.choose_self]
        push_cast; linarith
      · push Not at h4
        rw [Fk_succ D u h4]
        have h1 := ihu m hm
        have h2 := ihm (m - 2) (by omega) (by omega)
        have e1 : u + 1 + ((m - 2) / 2 - 1) = u + (m / 2 - 1) := by omega
        rw [e1] at h2
        have e2 : u + 1 + (m / 2 - 1) = (u + (m / 2 - 1)) + 1 := by omega
        rw [e2, Nat.choose_succ_succ, Nat.cast_add]
        have hl : Real.logb 2 ((m - 2 : ℕ) : ℝ) ≤ Real.logb 2 m :=
          Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast (by omega : 0 < m - 2))
            (by exact_mod_cast (by omega : m - 2 ≤ m))
        have hc : (0 : ℝ) ≤ ((u + (m / 2 - 1)).choose (u + 1) : ℝ) := Nat.cast_nonneg _
        have h3 : (D + Real.logb 2 ((m - 2 : ℕ) : ℝ)) * ((u + (m / 2 - 1)).choose (u + 1) : ℝ) ≤
            (D + Real.logb 2 m) * ((u + (m / 2 - 1)).choose (u + 1) : ℝ) :=
          mul_le_mul_of_nonneg_right (by linarith) hc
        nlinarith

/-- **Proposition 7 for `k` trees that are plane on `Y`** (the same leaf order on `Y`): they
agree, as unrooted trees, on `m` leaves of `Y` if `log |Y| ≥ F(k, m)`. -/
theorem prop7c_on (k m : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) (t : ℕ → BT) (hw : ∀ v < k, (t v).WF)
    (Y : Finset ℕ) (hY : ∀ v < k, Y ⊆ (t v).leaves) (hp : ∀ v < k, PlaneOn (t v) Y)
    (hN : Fk (Dk k) k m ≤ Real.logb 2 Y.card) : ∃ S ⊆ Y, S.card = m ∧ UAg t k S := by
  have hmY := le_card_of_logb hm (Fk_ge _ (Dk_nonneg (by omega)) k m hm) hN
  have hne : Y.Nonempty := card_pos.mp (by omega)
  have hT : ∀ v, ∃ T' : BT, v < k → T'.WF ∧ Plane T' ∧ T'.leaves = Y ∧
      ∀ a ∈ Y, ∀ b ∈ Y, ∀ c ∈ Y, ∀ d ∈ Y, (T'.Qt a b c d ↔ (t v).Qt a b c d) := by
    intro v
    by_cases hv : v < k
    · obtain ⟨T', h⟩ := normalize (hw v hv) (hY v hv) hne (hp v hv)
      exact ⟨T', fun _ => h⟩
    · exact ⟨leaf 0, fun h => absurd h hv⟩
  choose T' hT' using hT
  obtain ⟨S, hSY, hSc, hSA⟩ := prop7c hk (k + m) k m rfl le_rfl hm T' Y
    (fun v hv => (hT' v hv).1) (fun v hv => (hT' v hv).2.1)
    (fun v hv => (hT' v hv).2.2.1.symm ▸ subset_rfl) hN
  refine ⟨S, hSY, hSc, fun v hv a ha b hb c hc d hd h1 h2 h3 h4 h5 h6 => ?_⟩
  have k0 : 0 < k := by omega
  rw [← (hT' v hv).2.2.2 a (hSY ha) b (hSY hb) c (hSY hc) d (hSY hd),
    ← (hT' 0 k0).2.2.2 a (hSY ha) b (hSY hb) c (hSY hc) d (hSY hd),
    ← hSA v hv a ha b hb c hc d hd h1 h2 h3 h4 h5 h6, hSA 0 k0 a ha b hb c hc d hd h1 h2 h3 h4 h5 h6]

/-- **Theorem 2 (main step).** Any `k ≥ 2` trees with the leaves `0, …, n - 1`, where
`log n ≥ 2^(k-1) F(k, m)`, agree on some `m ≥ 2` leaves. -/
theorem thm2_main (k m n : ℕ) (hk : 2 ≤ k) (hm : 2 ≤ m) (t : ℕ → BT) (hw : ∀ v < k, (t v).WF)
    (hl : ∀ v < k, (t v).leaves = range n) (hn : 2 ^ (k - 1) * Fk (Dk k) k m ≤ Real.logb 2 n) :
    ∃ S ⊆ range n, S.card = m ∧ ∀ v < k, AgreeTT (t v) (t 0) S := by
  have k0 : 0 < k := by omega
  have hB : 1 ≤ Fk (Dk k) k m :=
    (logb_two_le hm).trans (Fk_ge _ (Dk_nonneg (by omega)) k m hm)
  have h2k : (1 : ℝ) ≤ 2 ^ (k - 1) := one_le_pow₀ (by norm_num)
  have hn0 : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · rw [h, Nat.cast_zero, Real.logb_zero] at hn; nlinarith
    · exact h
  -- relabel the leaves by their positions in the first tree
  set f : ℕ → ℕ := pos (t 0) with hfdef
  have hf : ∀ v < k, Set.InjOn f (t v).leaves := fun v hv x hx y hy h =>
    pos_inj (by rw [hl 0 k0]; rw [hl v hv] at hx; exact hx) h
  set t' : ℕ → BT := fun v => (t v).map f with ht'
  set L := (range n).image f with hL
  have hl' : ∀ v < k, (t' v).leaves = L := fun v hv => by rw [ht', leaves_map, hl v hv]
  have hw' : ∀ v < k, (t' v).WF := fun v hv => WF_map (hw v hv) (hf v hv)
  have hLc : L.card = n := by
    rw [hL, card_image_of_injOn (by rw [← hl 0 k0]; exact hf 0 k0), card_range]
  have hp0 : PlaneOn (t' 0) L := by
    intro a' ha' b' hb' c' hc' h1 h2 ht
    obtain ⟨a, ha, rfl⟩ := mem_image.mp ha'
    obtain ⟨b, hb, rfl⟩ := mem_image.mp hb'
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hc'
    rw [← hl 0 k0] at ha hb hc
    rw [ht', trip_map (hf 0 k0) ha hc hb] at ht
    exact trip_pos (hw 0 k0) ht ⟨h1, h2⟩
  -- the Erdős–Szekeres step for the other `k - 1` trees
  have hLne : L.Nonempty := card_pos.mp (by omega)
  obtain ⟨Y, hYL, hYc, hYp⟩ := es_iter (fun v => t' (v + 1)) (k - 1) L
    (fun v hv => hw' (v + 1) (by omega)) (fun v hv => (hl' (v + 1) (by omega)).symm ▸ subset_rfl)
    hLne
  have hp : ∀ v < k, PlaneOn (t' v) Y := by
    intro v hv
    rcases v with _ | v
    · exact hp0.mono hYL
    · exact hYp v (by omega)
  have hYlog : Fk (Dk k) k m ≤ Real.logb 2 Y.card := by
    have hY0 : 0 < Y.card := by
      rcases Nat.eq_zero_or_pos Y.card with h | h
      · rw [h, zero_pow (by positivity)] at hYc; omega
      · exact h
    have h1 : (n : ℝ) ≤ (Y.card : ℝ) ^ (2 ^ (k - 1)) := by
      rw [← hLc]; exact_mod_cast hYc
    have h2 : Real.logb 2 n ≤ 2 ^ (k - 1) * Real.logb 2 Y.card := by
      have := Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hn0) h1
      rw [Real.logb_pow] at this; push_cast at this; exact this
    have h3 : 2 ^ (k - 1) * Fk (Dk k) k m ≤ 2 ^ (k - 1) * Real.logb 2 Y.card := hn.trans h2
    exact le_of_mul_le_mul_left h3 (by positivity)
  obtain ⟨S', hS'Y, hS'c, hS'U⟩ := prop7c_on k m hk hm t' hw' Y
    (fun v hv => hYL.trans (hl' v hv).symm.subset) hp hYlog
  -- back to the original labels
  set S := (range n).filter (fun x => f x ∈ S') with hS
  have hSn : S ⊆ range n := filter_subset _ _
  have hfS : Set.InjOn f S := fun x hx y hy h =>
    hf 0 k0 (by rw [hl 0 k0]; exact hSn hx) (by rw [hl 0 k0]; exact hSn hy) h
  have hSim : S.image f = S' := by
    ext y
    simp only [mem_image, hS, mem_filter]
    constructor
    · rintro ⟨x, ⟨-, hx⟩, rfl⟩; exact hx
    · intro hy
      obtain ⟨x, hx, rfl⟩ := mem_image.mp (hYL (hS'Y hy))
      exact ⟨x, ⟨hx, hy⟩, rfl⟩
  have hSc : S.card = m := by rw [← card_image_of_injOn hfS, hSim, hS'c]
  refine ⟨S, hSn, hSc, fun v hv => ?_⟩
  have hSv : S ⊆ (t v).leaves := by rw [hl v hv]; exact hSn
  have hS0 : S ⊆ (t 0).leaves := by rw [hl 0 k0]; exact hSn
  refine (agreeTT_iff (hw v hv) (hw 0 k0) hSv hS0).mpr fun a ha b hb c hc d hd h1 h2 h3 h4 h5 h6 => ?_
  have mem : ∀ {x}, x ∈ S → f x ∈ S' := fun hx => (mem_filter.mp hx).2
  have ne : ∀ {x y}, x ∈ S → y ∈ S → x ≠ y → f x ≠ f y := fun hx hy h e => h (hfS hx hy e)
  rw [← Qt_map (hf v hv) (hSv ha) (hSv hb) (hSv hc) (hSv hd),
    ← Qt_map (hf 0 k0) (hS0 ha) (hS0 hb) (hS0 hc) (hS0 hd)]
  exact hS'U v hv _ (mem ha) _ (mem hb) _ (mem hc) _ (mem hd) (ne ha hb h1) (ne ha hc h2)
    (ne ha hd h3) (ne hb hc h4) (ne hb hd h5) (ne hc hd h6)

/-- **Theorem 2 of AMR-2026-053.** For `k, m ≥ 2`,
`log M_k(m) ≤ 1 + 2^(k-1) (10 + 3 log k + log m) C(k + ⌊m/2⌋ - 1, k)`. -/
theorem thm2_053 {k m : ℕ} (hk : 2 ≤ k) (hm : 2 ≤ m) :
    Real.logb 2 (Mk k m) ≤
      1 + 2 ^ (k - 1) * (10 + 3 * Real.logb 2 k + Real.logb 2 m) * ((k + m / 2 - 1).choose k : ℝ) := by
  have hD := Dk_nonneg (by omega : 1 ≤ k)
  set F := Fk (Dk k) k m with hF
  have hF1 : 1 ≤ F := (logb_two_le hm).trans (Fk_ge _ hD k m hm)
  set E : ℝ := 2 ^ (k - 1) * F with hE
  have hE0 : 0 ≤ E := by positivity
  obtain ⟨hn1, hnE, hn2⟩ := ceil_props hE0
  set n := ⌈(2 : ℝ) ^ E⌉₊ with hn
  have hP : MkProp k m n := fun t ht =>
    thm2_main k m n hk hm t (fun v hv => (ht v hv).1) (fun v hv => (ht v hv).2) hnE
  have hle : Mk k m ≤ n := (mk_le_iff hk hm hn1).mpr hP
  have hM1 := (mk_spec hk hm).1
  have h1 : Real.logb 2 (Mk k m) ≤ Real.logb 2 n :=
    Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast (by omega : 0 < Mk k m))
      (by exact_mod_cast hle)
  have h2 : Real.logb 2 n ≤ 1 + E := by
    calc Real.logb 2 n ≤ Real.logb 2 (2 * 2 ^ E) :=
          Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast (by omega : 0 < n)) hn2
      _ = 1 + E := by
          rw [Real.logb_mul (by norm_num) (by positivity), Real.logb_self_eq_one one_lt_two,
            Real.logb_rpow two_pos (by norm_num)]
  have hG := G_bound (Dk k) k m hm
  have e : k + (m / 2 - 1) = k + m / 2 - 1 := by omega
  rw [e] at hG
  have hc : (0 : ℝ) ≤ ((k + m / 2 - 1).choose k : ℝ) := Nat.cast_nonneg _
  have h3 : F ≤ (Dk k + Real.logb 2 m) * ((k + m / 2 - 1).choose k : ℝ) := by linarith
  have h4 : E ≤ 2 ^ (k - 1) * ((Dk k + Real.logb 2 m) * ((k + m / 2 - 1).choose k : ℝ)) :=
    mul_le_mul_of_nonneg_left h3 (by positivity)
  unfold Dk at h4
  linarith

end S052

end OneCat

#print axioms OneCat.S052.G_bound
#print axioms OneCat.S052.prop7c_on
#print axioms OneCat.S052.thm2_main
#print axioms OneCat.S052.thm2_053
