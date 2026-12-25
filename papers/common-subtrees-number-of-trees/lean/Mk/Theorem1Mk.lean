import MkBasic
import CaterpillarsThm1

/-!
# Theorem 1 of AMR-2026-053 for `M_k(m)` as defined here
-/

open Finset

namespace OneCat

namespace S052

open BT

/-- The caterpillar with the leaves `0, …, n - 1` in the order of the values of `f`. -/
noncomputable def catOrd (f : ℕ → ℕ) (n : ℕ) : BT :=
  (catS (range n)).map (Function.invFunOn (rk f n) (range n : Set ℕ))

lemma catOrd_props {f : ℕ → ℕ} {n : ℕ} (hn : 1 ≤ n) (hf : Set.InjOn f (range n : Set ℕ)) :
    (catOrd f n).WF ∧ (catOrd f n).leaves = range n ∧ IsCatOrd (catOrd f n) f := by
  have hne : (range n).Nonempty := ⟨0, mem_range.mpr hn⟩
  obtain ⟨cw, cl, -⟩ := catS_props hne
  set g := Function.invFunOn (rk f n) (range n : Set ℕ) with hg
  have hri := rk_inj hf
  have hrim := rk_image hf
  have hgr : ∀ x ∈ range n, g (rk f n x) = x := fun x hx =>
    hri.leftInvOn_invFunOn (mem_coe.mpr hx)
  have hy : ∀ y ∈ range n, g y ∈ range n ∧ rk f n (g y) = y := by
    intro y hy
    have : y ∈ rk f n '' (range n : Set ℕ) := by
      rw [← coe_image, hrim]; exact mem_coe.mpr hy
    exact ⟨mem_coe.mp (Function.invFunOn_mem this), Function.invFunOn_eq this⟩
  have hgi : Set.InjOn g (range n : Set ℕ) := fun x hx y hy' e => by
    rw [← (hy x (mem_coe.mp hx)).2, ← (hy y (mem_coe.mp hy')).2, e]
  have hgl : (range n).image g = range n := by
    apply eq_of_subset_of_card_le
    · intro z hz
      obtain ⟨y, hy', rfl⟩ := mem_image.mp hz
      exact (hy y hy').1
    · rw [card_image_of_injOn hgi]
  have hl : (catOrd f n).leaves = range n := by
    show ((catS (range n)).map g).leaves = range n
    rw [leaves_map, cl, hgl]
  refine ⟨WF_map cw (by rw [cl]; exact hgi), hl, by rw [hl]; exact hf, ?_⟩
  intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  rw [hl] at ha hb hc hd
  have rm : ∀ {x}, x ∈ range n → rk f n x ∈ (catS (range n)).leaves := fun hx => by
    rw [cl]; exact rk_mem hx
  have rne : ∀ {x y}, x ∈ range n → y ∈ range n → x ≠ y → rk f n x ≠ rk f n y :=
    fun hx hy e h => e (hri (mem_coe.mpr hx) (mem_coe.mpr hy) h)
  have hq := Qt_map (f := g) (T := catS (range n)) (by rw [cl]; exact hgi) (rm ha) (rm hb)
    (rm hc) (rm hd)
  rw [hgr a ha, hgr b hb, hgr c hc, hgr d hd] at hq
  show ((catS (range n)).map g).Qt a b c d ↔ _
  rw [hq, catS_qt hne (rk_mem ha) (rk_mem hb) (rk_mem hc) (rk_mem hd) (rne ha hb h1)
    (rne hc hd h6)]
  unfold QcF Qc
  rw [rk_iff hf ha hc, rk_iff hf ha hd, rk_iff hf hb hc, rk_iff hf hb hd,
    rk_iff hf hc ha, rk_iff hf hc hb, rk_iff hf hd ha, rk_iff hf hd hb]

/-- **Theorem 1 of AMR-2026-053, for `MkProp`.** For `K ≥ 1` and `m ≥ 4` there are `K + 1` trees
(caterpillars) on `(m - 3) ^ (2 ^ K)` leaves that agree on no `m` leaves. -/
theorem thm1_053 (K m : ℕ) (hK : 1 ≤ K) (hm : 4 ≤ m) :
    ¬ MkProp (K + 1) m ((m - 3) ^ (2 ^ K)) := by
  intro hP
  obtain ⟨β, i1, i2, π, hπ, hcard, hno⟩ := Caterpillars.amr053_theorem1 K m hK hm
  set N := (m - 3) ^ (2 ^ K) with hN
  have hN0 : 0 < N := pow_pos (by omega) _
  let e : β ≃ Fin N := Fintype.equivFinOfCardEq hcard
  let φ : ℕ → β := fun x => if h : x < N then e.symm ⟨x, h⟩ else e.symm ⟨0, hN0⟩
  have hφ : Set.InjOn φ (range N : Set ℕ) := by
    intro x hx y hy hxy
    have hx' : x < N := mem_range.mp (mem_coe.mp hx)
    have hy' : y < N := mem_range.mp (mem_coe.mp hy)
    simp only [φ, dif_pos hx', dif_pos hy'] at hxy
    exact congrArg Fin.val (e.symm.injective hxy)
  let fF : Fin (K + 1) → ℕ → ℕ := fun w x => π w (φ x)
  have hf : ∀ w, Set.InjOn (fF w) (range N : Set ℕ) := fun w x hx y hy hxy =>
    hφ hx hy (hπ w hxy)
  let tr : ℕ → BT := fun v => if hv : v < K + 1 then catOrd (fF ⟨v, hv⟩) N else leaf 0
  have htr : ∀ v (hv : v < K + 1), tr v = catOrd (fF ⟨v, hv⟩) N := fun v hv => dif_pos hv
  obtain ⟨S, hS, hSc, hag⟩ := hP tr (fun v hv => by
    rw [htr v hv]
    exact ⟨(catOrd_props hN0 (hf _)).1, (catOrd_props hN0 (hf _)).2.1⟩)
  have h0 : 0 < K + 1 := by omega
  have key : ∀ v (hv : v < K + 1), ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
      a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      (QcF (fF ⟨v, hv⟩) a b c d ↔ QcF (fF ⟨0, h0⟩) a b c d) := by
    intro v hv a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    obtain ⟨wv, lv, cv⟩ := catOrd_props hN0 (hf ⟨v, hv⟩)
    obtain ⟨w0, l0, c0⟩ := catOrd_props hN0 (hf ⟨0, h0⟩)
    have hagv := hag v hv
    rw [htr v hv, htr 0 h0] at hagv
    have hSv : S ⊆ (catOrd (fF ⟨v, hv⟩) N).leaves := by rw [lv]; exact hS
    have hS0 : S ⊆ (catOrd (fF ⟨0, h0⟩) N).leaves := by rw [l0]; exact hS
    have hA := (agreeTT_iff wv w0 hSv hS0).mp hagv
    rw [← cv.2 a (hSv ha) b (hSv hb) c (hSv hc) d (hSv hd) h1 h2 h3 h4 h5 h6,
      ← c0.2 a (hS0 ha) b (hS0 hb) c (hS0 hc) d (hS0 hd) h1 h2 h3 h4 h5 h6]
    exact hA a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  apply hno (S.image φ) (by rw [card_image_of_injOn (hφ.mono (coe_subset.mpr hS)), hSc])
  intro i j a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  obtain ⟨a', ha', rfl⟩ := mem_image.mp ha
  obtain ⟨b', hb', rfl⟩ := mem_image.mp hb
  obtain ⟨c', hc', rfl⟩ := mem_image.mp hc
  obtain ⟨d', hd', rfl⟩ := mem_image.mp hd
  have ne : ∀ {x y : ℕ}, φ x ≠ φ y → x ≠ y := fun h e => h (by rw [e])
  have ki := key i.val i.isLt a' ha' b' hb' c' hc' d' hd' (ne h1) (ne h2) (ne h3) (ne h4)
    (ne h5) (ne h6)
  have kj := key j.val j.isLt a' ha' b' hb' c' hc' d' hd' (ne h1) (ne h2) (ne h3) (ne h4)
    (ne h5) (ne h6)
  exact ki.trans kj.symm

/-- **Theorem 1 of AMR-2026-053.** For `k ≥ 2` and `m ≥ 4`, `(m - 3) ^ (2 ^ (k - 1)) < M_k(m)`. -/
theorem thm1_Mk {k m : ℕ} (hk : 2 ≤ k) (hm : 4 ≤ m) : (m - 3) ^ (2 ^ (k - 1)) < Mk k m := by
  apply lt_mk hk (by omega)
  obtain ⟨K, rfl⟩ : ∃ K, k = K + 1 := ⟨k - 1, by omega⟩
  simpa using thm1_053 K m (by omega) hm

end S052

end OneCat

#print axioms OneCat.S052.catOrd_props
#print axioms OneCat.S052.thm1_053
#print axioms OneCat.S052.thm1_Mk
