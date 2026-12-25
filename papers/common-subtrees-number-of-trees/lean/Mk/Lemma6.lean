import SeveralTrees

/-!
# Lemma 6 of AMR-2026-053 (splitting)

Plane trees `t 0, …, t (u - 1)` (with `1 ≤ u ≤ k`) containing a set `X` with
`|X| ≥ 256 k^3 q M` leaves: either (C) one of them is a comb on `M` leaves of `X`, or (D) there
are `q` pairwise disjoint sets of at least two leaves of `X`, separated in every tree, none of
which has a leaf between two leaves of another.
-/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-- A group with many leaves in tiny classes (Case 1 of Lemma 6). If the classes with fewer than
`θ` leaves of a heavy plane tree have more than `A > 0` leaves together, then those of one group
have more than `A τ / (4 |X|)` leaves together. -/
lemma tiny_group {τ θ : ℝ} (hτ : 1 ≤ τ) {X : Finset ℕ} {T : BT} (hw : T.WF) (hp : Plane T)
    (hh : Heavy τ X T) {A : ℝ} (hA0 : 0 < A) (htiny : A < tinyS (cls τ X T) θ) :
    ∃ F ⊆ cls τ X T, (FamInc T F ∨ FamDec T F) ∧ (∀ C ∈ F, (C.card : ℝ) < θ) ∧
      A * τ / (4 * X.card) < ∑ C ∈ F, (C.card : ℝ) := by
  set L := (cls τ X T).filter (fun C => (C.card : ℝ) < θ) with hL
  have hX0 : (0 : ℝ) < X.card := by
    unfold Heavy at hh
    have : ((T.leaves ∩ X).card : ℝ) ≤ X.card := by exact_mod_cast card_le_card inter_subset_right
    linarith
  set Ag := (allg τ X T).toFinset
  have hAne : Ag.Nonempty := ⟨(gr τ X T).1, List.mem_toFinset.mpr (by unfold allg; simp)⟩
  have hcount := allg_count hτ hw hh
  have hXc : ((T.leaves ∩ X).card : ℝ) ≤ X.card := by exact_mod_cast card_le_card inter_subset_right
  have hAc : (Ag.card : ℝ) * τ < 4 * X.card := by
    have : (Ag.card : ℝ) ≤ (allg τ X T).length := by exact_mod_cast List.toFinset_card_le _
    nlinarith
  have hcov : ∑ C ∈ L, (C.card : ℝ) ≤ ∑ G ∈ Ag, ∑ C ∈ L.filter (· ∈ G), (C.card : ℝ) := by
    have : ∀ C ∈ L, (C.card : ℝ) ≤ ∑ G ∈ Ag, if C ∈ G then (C.card : ℝ) else 0 := by
      intro C hC
      have hCc : C ∈ cls τ X T := (mem_filter.mp hC).1
      obtain ⟨G, hG, hCG⟩ := allg_cover hτ hh C hCc
      have := single_le_sum (f := fun G => if C ∈ G then (C.card : ℝ) else 0)
        (fun G _ => by positivity) (List.mem_toFinset.mpr hG)
      simpa [hCG] using this
    calc ∑ C ∈ L, (C.card : ℝ) ≤ ∑ C ∈ L, ∑ G ∈ Ag, if C ∈ G then (C.card : ℝ) else 0 :=
          sum_le_sum this
      _ = ∑ G ∈ Ag, ∑ C ∈ L, if C ∈ G then (C.card : ℝ) else 0 := sum_comm
      _ = ∑ G ∈ Ag, ∑ C ∈ L.filter (· ∈ G), (C.card : ℝ) := by
          refine sum_congr rfl fun G _ => ?_
          exact (sum_filter (s := L) (fun C => C ∈ G) (fun C => (C.card : ℝ))).symm
  set tot := ∑ C ∈ L, (C.card : ℝ) with htot
  have htot' : tot = tinyS (cls τ X T) θ := rfl
  have hAc0 : (0 : ℝ) < Ag.card := by exact_mod_cast hAne.card_pos
  obtain ⟨G, hG, hGge⟩ := exists_le_of_sum_le hAne (f := fun _ => tot / Ag.card)
    (g := fun G => ∑ C ∈ L.filter (· ∈ G), (C.card : ℝ)) (by
      rw [sum_const, nsmul_eq_mul, mul_div_cancel₀ _ hAc0.ne']; exact hcov)
  refine ⟨L.filter (· ∈ G), fun C hC => (mem_filter.mp (mem_filter.mp hC).1).1, ?_,
    fun C hC => (mem_filter.mp (mem_filter.mp hC).1).2, ?_⟩
  · have hsub : L.filter (· ∈ G) ⊆ G := fun C hC => (mem_filter.mp hC).2
    rcases allg_mono hτ hw hp hh (List.mem_toFinset.mp hG) with h | h
    · exact Or.inl (famInc_mono h hsub)
    · exact Or.inr (famDec_mono h hsub)
  · refine lt_of_lt_of_le ?_ hGge
    rw [div_lt_div_iff₀ (by positivity) hAc0]
    have hlt : A < tot := by rw [htot']; exact htiny
    have hτ0 : (0 : ℝ) ≤ τ := by linarith
    have h1 : A * τ * Ag.card ≤ A * (4 * X.card) := by
      have := mul_le_mul_of_nonneg_left hAc.le hA0.le
      nlinarith
    nlinarith

/-- One leaf from each class of a group gives a comb. -/
lemma comb_of_group {T : BT} {F : Finset (Finset ℕ)} (hne : ∀ C ∈ F, C.Nonempty)
    (hsub : F.image mn ⊆ T.leaves)
    (h : FamInc T F ∨ FamDec T F) : IncCh T (F.image mn) ∨ DecCh T (F.image mn) := by
  have key : ∀ {x y : ℕ} {C D : Finset ℕ}, C ∈ F → D ∈ F → x = mn C → y = mn D → x ≠ y →
      C ≠ D := by
    rintro x y C D - - rfl rfl hxy rfl; exact hxy rfl
  rcases h with h | h
  · left
    refine ⟨hsub, fun x hx y hy z hz hyz hxy hxz => ?_⟩
    obtain ⟨A, hA, rfl⟩ := mem_image.mp hx
    obtain ⟨B, hB, rfl⟩ := mem_image.mp hy
    obtain ⟨C, hC, rfl⟩ := mem_image.mp hz
    exact h A hA B hB C hC (key hA hB rfl rfl hxy.ne) (key hA hC rfl rfl hxz.ne)
      (key hB hC rfl rfl hyz) _ (mn_mem (hne A hA)) _ (mn_mem (hne B hB)) _ (mn_mem (hne C hC))
      hxy hxz
  · right
    refine ⟨hsub, fun x hx y hy z hz hyz hxy hxz => ?_⟩
    obtain ⟨A, hA, rfl⟩ := mem_image.mp hx
    obtain ⟨B, hB, rfl⟩ := mem_image.mp hy
    obtain ⟨C, hC, rfl⟩ := mem_image.mp hz
    exact h A hA B hB C hC (key hA hB rfl rfl hxy.ne') (key hA hC rfl rfl hxz.ne')
      (key hB hC rfl rfl hyz) _ (mn_mem (hne A hA)) _ (mn_mem (hne B hB)) _ (mn_mem (hne C hC))
      hxy hxz

/-- **Lemma 6.** Let `k ≥ 2`, `q, M ≥ 1`, `1 ≤ u ≤ k`, and let `t 0, …, t (u - 1)` be plane
trees with distinct leaves which contain the set `X`, where `|X| ≥ 256 k^3 q M`. Then (C) some
`t v` is a comb (an increasing or a decreasing chain) on a set `Z ⊆ X` with `|Z| ≥ M`, or (D)
there are `q` pairwise disjoint sets `Y ⊆ X` with at least two leaves each, separated in every
`t v`, such that no leaf of one of them lies between two leaves of another. -/
theorem lemma6 {k q M u : ℕ} (hk : 2 ≤ k) (hq : 1 ≤ q) (hM : 1 ≤ M) (hu : 1 ≤ u) (huk : u ≤ k)
    {t : ℕ → BT} (hw : ∀ v < u, (t v).WF) (hp : ∀ v < u, Plane (t v)) {X : Finset ℕ}
    (hX : ∀ v < u, X ⊆ (t v).leaves) (hsize : 256 * k ^ 3 * q * M ≤ X.card) :
    (∃ v < u, ∃ Z ⊆ X, M ≤ Z.card ∧ (IncCh (t v) Z ∨ DecCh (t v) Z)) ∨
    (∃ 𝔄 : Finset (Finset ℕ), 𝔄.card = q ∧ (∀ Y ∈ 𝔄, Y ⊆ X ∧ 2 ≤ Y.card) ∧
      ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' ∧ (∀ v < u, SepT (t v) Y Y') ∧
        ∀ a ∈ Y, ∀ c ∈ Y, ∀ b ∈ Y', ¬ (a < b ∧ b < c)) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hM1 : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hu1 : (1 : ℝ) ≤ u := by exact_mod_cast hu
  have huk' : (u : ℝ) ≤ k := by exact_mod_cast huk
  have hsz : 256 * (k : ℝ) ^ 3 * q * M ≤ X.card := by exact_mod_cast hsize
  have hk3 : (8 : ℝ) ≤ (k : ℝ) ^ 3 := by
    calc (8 : ℝ) = 2 ^ 3 := by norm_num
      _ ≤ (k : ℝ) ^ 3 := pow_le_pow_left₀ (by norm_num) hk2 3
  have hX0 : (0 : ℝ) < X.card := by
    have : (0 : ℝ) < 256 * (k : ℝ) ^ 3 * q * M := by positivity
    linarith
  set τ : ℝ := X.card / (2 * k * q) with hτdef
  have h2kq : (0 : ℝ) < 2 * k * q := by positivity
  have hτ1 : 1 ≤ τ := by
    rw [hτdef, le_div_iff₀ h2kq, one_mul]
    have e : 256 * (k : ℝ) ^ 3 * q * M = (2 * k * q) * (128 * k ^ 2 * M) := by ring
    have h1 : (1 : ℝ) ≤ 128 * k ^ 2 * M := by
      have : (4 : ℝ) ≤ k ^ 2 := by nlinarith
      nlinarith
    have h2 := mul_le_mul_of_nonneg_left h1 h2kq.le
    linarith
  have hτX : τ < X.card := by
    rw [hτdef, div_lt_iff₀ h2kq]
    have h1 : (1 : ℝ) < 2 * k * q := by nlinarith
    have := mul_lt_mul_of_pos_left h1 hX0
    linarith
  have hheavy : ∀ v < u, Heavy τ X (t v) := fun v hv => by
    unfold Heavy; rw [inter_eq_right.mpr (hX v hv)]; exact hτX
  by_cases hcase : ∃ v < u, (X.card : ℝ) / (4 * k) < tinyS (cls τ X (t v)) (8 * k)
  · -- Case 1: many leaves in tiny classes of one tree
    left
    obtain ⟨v, hv, htiny⟩ := hcase
    obtain ⟨F, hF, hmono, hFsmall, hFsum⟩ := tiny_group hτ1 (hw v hv) (hp v hv) (hheavy v hv)
      (by positivity) htiny
    have hne : ∀ C ∈ F, C.Nonempty := fun C hC => (cls_sub (hF hC)).1
    have hd : ∀ C ∈ F, ∀ D ∈ F, C ≠ D → Disjoint C D := fun C hC D hD h =>
      (cls_sep (hw v hv) (hF hC) (hF hD) h).1
    have hZX : F.image mn ⊆ X := fun x hx => by
      obtain ⟨C, hC, rfl⟩ := mem_image.mp hx
      exact (cls_sub (hF hC)).2.1 (mn_mem (hne C hC))
    refine ⟨v, hv, F.image mn, hZX, ?_, comb_of_group hne (hZX.trans (hX v hv)) hmono⟩
    rw [card_reps hne hd]
    have hsum : ∑ C ∈ F, (C.card : ℝ) ≤ F.card * (8 * k) := by
      have := sum_le_sum (s := F) (fun C hC => (hFsmall C hC).le)
      rw [sum_const, nsmul_eq_mul] at this; exact this
    have e : (X.card : ℝ) / (4 * k) * τ / (4 * X.card) = X.card / (32 * k ^ 2 * q) := by
      rw [hτdef]; field_simp; ring
    rw [e] at hFsum
    have h1 : (X.card : ℝ) / (32 * k ^ 2 * q) < F.card * (8 * k) := lt_of_lt_of_le hFsum hsum
    have h2 : (M : ℝ) * (256 * k ^ 3 * q) ≤ X.card := by nlinarith
    have h3 : (X.card : ℝ) < F.card * (8 * k) * (32 * k ^ 2 * q) := by
      rwa [div_lt_iff₀ (by positivity)] at h1
    have h4 : (M : ℝ) < F.card := by
      by_contra hc
      push Not at hc
      have : (F.card : ℝ) * (8 * k) * (32 * k ^ 2 * q) ≤ M * (256 * k ^ 3 * q) := by
        have : (F.card : ℝ) * (256 * k ^ 3 * q) ≤ M * (256 * k ^ 3 * q) :=
          mul_le_mul_of_nonneg_right hc (by positivity)
        nlinarith
      linarith
    exact_mod_cast h4.le
  · -- Case 2: cells
    right
    push Not at hcase
    have hQ : ClsFam t u X (fun v => cls τ X (t v)) τ :=
      ⟨fun _ _ _ hC => ⟨(cls_sub hC).1, (cls_sub hC).2.1⟩,
        fun v hv _ hx => cls_cover (hX v hv hx) hx,
        fun v hv _ hC _ hD h => cls_sep (hw v hv) hC hD h,
        fun v hv _ hC a ha c hc b hb h1 h2 => cls_convex (hp v hv) hC a ha c hc b hb
          (hX v hv hb) h1 h2,
        fun _ _ _ hC => cls_card hτ1 hC⟩
    have htiny : ∀ v < u, tinyS (cls τ X (t v)) (8 * k) ≤ X.card / (4 * u) := by
      intro v hv
      refine le_trans (hcase v hv) ?_
      exact div_le_div_of_nonneg_left hX0.le (by positivity) (by linarith)
    have hqq : ((q : ℝ) - 1) * (u * τ) < X.card / 2 := by
      have e : ((q : ℝ) - 1) * (u * τ) = X.card * (((q : ℝ) - 1) * u) / (2 * k * q) := by
        rw [hτdef]; ring
      rw [e, div_lt_div_iff₀ h2kq (by norm_num)]
      have : ((q : ℝ) - 1) * u ≤ ((q : ℝ) - 1) * k := mul_le_mul_of_nonneg_left huk' (by linarith)
      nlinarith
    obtain ⟨𝔄, h𝔄c, h𝔄, h𝔄s⟩ := cell_step hu hQ (by linarith) (θ := 8 * k) (β := 2)
      (by norm_num) (Or.inr (by nlinarith)) htiny q hqq
    refine ⟨𝔄, h𝔄c, fun Y hY => ⟨(h𝔄 Y hY).1, by exact_mod_cast (h𝔄 Y hY).2.2⟩,
      fun Y hY Y' hY' hne => ⟨(h𝔄s Y hY Y' hY' hne).1, fun v hv => ((h𝔄s Y hY Y' hY' hne).2 v hv).1,
        ?_⟩⟩
    rintro a ha c hc b hb ⟨h1, h2⟩
    obtain ⟨-, C, hC, D, hD, hCD, hYC, hY'D⟩ := (h𝔄s Y hY Y' hY' hne).2 0 hu
    have hbC : b ∈ C := hQ.conv 0 hu C hC a (hYC ha) c (hYC hc) b ((h𝔄 Y' hY').1 hb) h1 h2
    exact disjoint_left.mp (hQ.sep 0 hu C hC D hD hCD).1 hbC (hY'D hb)

end S052

end OneCat

#print axioms OneCat.S052.lemma6
