import Lemma6

/-!
# Proposition 7 of AMR-2026-053

The caterpillar of the order of `ℕ` and plane trees `t 0, …, t (u - 1)` containing a set `X`
with `log |X| ≥ F(u, m)` agree on `m` leaves of `X`. Agreement with the caterpillar is
`AgreeCT` (equal quartets).
-/

open Finset

namespace OneCat

namespace S052

open BT Classical

/-! ### The caterpillar split at its two largest leaves -/

lemma sup_eq_of {S : Finset ℕ} {a : ℕ} (ha : a ∈ S) (h : ∀ x ∈ S, x ≤ a) : S.sup id = a :=
  le_antisymm (Finset.sup_le fun x hx => h x hx) (le_sup (f := id) ha)

lemma catS_split {S : Finset ℕ} (h : 2 ≤ S.card) :
    catS S = node (catS (S.erase (S.sup id))) (leaf (S.sup id)) := by
  obtain ⟨n, hn⟩ : ∃ n, S.card = n + 1 := ⟨S.card - 1, by omega⟩
  have hne : S.Nonempty := card_pos.mp (by omega)
  have hc : (S.erase (S.sup id)).card = n := by
    rw [card_erase_of_mem (sup_spec hne).1, hn]; rfl
  unfold catS
  rw [hn, catF, if_neg (by omega), hc]

/-! ### Case (D) of Proposition 7 -/

/-- **Case (D).** Pairwise separated sets `Y ∈ 𝔄` with at least two leaves each, none with a
leaf between two leaves of another, and a set `S'` of at least two representatives on which the
caterpillar and the trees agree: adding a second leaf to the sets of the first and of the last
representative gives a set of `|S'| + 2` leaves on which they agree. -/
theorem caseD {u : ℕ} {t : ℕ → BT} (hw : ∀ v < u, (t v).WF) {X : Finset ℕ}
    {𝔄 : Finset (Finset ℕ)} (h𝔄 : ∀ Y ∈ 𝔄, Y ⊆ X ∧ 2 ≤ Y.card)
    (hs : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' ∧ (∀ v < u, SepT (t v) Y Y') ∧
      ∀ a ∈ Y, ∀ c ∈ Y, ∀ b ∈ Y', ¬ (a < b ∧ b < c))
    {S' : Finset ℕ} (hS' : S' ⊆ 𝔄.image mn) (hc : 2 ≤ S'.card)
    (hag : ∀ v < u, AgreeCT (t v) S') :
    ∃ S ⊆ X, S.card = S'.card + 2 ∧ ∀ v < u, AgreeCT (t v) S := by
  have hne : S'.Nonempty := card_pos.mp (by omega)
  have hYne : ∀ Y ∈ 𝔄, Y.Nonempty := fun Y hY => card_pos.mp (by have := (h𝔄 Y hY).2; omega)
  have hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' := fun Y hY Y' hY' h => (hs Y hY Y' hY' h).1
  have rep : ∀ x ∈ S', ∃ Y ∈ 𝔄, mn Y = x := fun x hx => mem_image.mp (hS' hx)
  -- the first and the last representative
  set z1 := S'.min' hne with hz1
  set zl := S'.max' hne with hzl
  have hz1S : z1 ∈ S' := min'_mem _ _
  have hzlS : zl ∈ S' := max'_mem _ _
  have h1l : z1 < zl := min'_lt_max'_of_card _ (by omega)
  obtain ⟨Y1, hY1, hmn1⟩ := rep z1 hz1S
  obtain ⟨Yl, hYl, hmnl⟩ := rep zl hzlS
  have hY1l : Y1 ≠ Yl := by rintro rfl; omega
  have second : ∀ Y ∈ 𝔄, ∃ y ∈ Y, y ≠ mn Y := by
    intro Y hY
    have : 1 ≤ (Y.erase (mn Y)).card := by
      rw [card_erase_of_mem (mn_mem (hYne Y hY))]; have := (h𝔄 Y hY).2; omega
    obtain ⟨y, hy⟩ := card_pos.mp this
    exact ⟨y, (mem_erase.mp hy).2, (mem_erase.mp hy).1⟩
  obtain ⟨z1', hz1'Y, hz1'ne⟩ := second Y1 hY1
  obtain ⟨zl', hzl'Y, hzl'ne⟩ := second Yl hYl
  rw [hmn1] at hz1'ne
  rw [hmnl] at hzl'ne
  have hz1Y : z1 ∈ Y1 := hmn1 ▸ mn_mem (hYne Y1 hY1)
  have hzlY : zl ∈ Yl := hmnl ▸ mn_mem (hYne Yl hYl)
  -- the order of the leaves
  have o1 : z1 < z1' := lt_of_le_of_ne (hmn1 ▸ mn_le hz1'Y) (Ne.symm hz1'ne)
  have o2 : zl < zl' := lt_of_le_of_ne (hmnl ▸ mn_le hzl'Y) (Ne.symm hzl'ne)
  have inY1 : ∀ {Y : Finset ℕ}, Y ∈ 𝔄 → mn Y ∈ Y1 → Y = Y1 := fun hY h =>
    mem_of_two hd hY hY1 (mn_mem (hYne _ hY)) h
  have o3 : ∀ x ∈ S', x ≠ z1 → z1' < x := by
    intro x hx hx1
    obtain ⟨Y, hY, rfl⟩ := rep x hx
    have hYY1 : Y ≠ Y1 := by rintro rfl; exact hx1 hmn1
    have h1 : z1 < mn Y := lt_of_le_of_ne (min'_le _ _ hx) (Ne.symm hx1)
    have hni := (hs Y1 hY1 Y hY (Ne.symm hYY1)).2.2 z1 hz1Y z1' hz1'Y (mn Y) (mn_mem (hYne Y hY))
    have hne' : mn Y ≠ z1' := fun e =>
      disjoint_left.mp (hd Y1 hY1 Y hY (Ne.symm hYY1)) hz1'Y (e ▸ mn_mem (hYne Y hY))
    rcases lt_or_gt_of_ne hne' with h | h
    · exact absurd ⟨h1, h⟩ hni
    · exact h
  have o4 : ∀ x ∈ S', x ≠ zl → x < zl := fun x hx h => lt_of_le_of_ne (le_max' _ _ hx) h
  have o5 : z1' < zl := o3 zl hzlS (by omega)
  have hz1'S : z1' ∉ S' := fun h => by have := o3 z1' h hz1'ne; omega
  have hzl'S : zl' ∉ S' := fun h => by have := le_max' _ _ h; omega
  have h1'l' : z1' ≠ zl' := by omega
  set S := insert z1' (insert zl' S') with hSdef
  have memS : ∀ {x}, x ∈ S ↔ x = z1' ∨ x = zl' ∨ x ∈ S' := by
    intro x; simp [hSdef]
  have hSc : S.card = S'.card + 2 := by
    rw [hSdef, card_insert_of_notMem (by simp [h1'l', hz1'S]), card_insert_of_notMem hzl'S]
  have hSX : S ⊆ X := by
    intro x hx
    rcases memS.mp hx with rfl | rfl | hx
    · exact (h𝔄 Y1 hY1).1 hz1'Y
    · exact (h𝔄 Yl hYl).1 hzl'Y
    · obtain ⟨Y, hY, rfl⟩ := rep x hx
      exact (h𝔄 Y hY).1 (mn_mem (hYne Y hY))
  have hmaxS : ∀ x ∈ S, x ≤ zl' := by
    intro x hx
    rcases memS.mp hx with rfl | rfl | hx
    · omega
    · exact le_rfl
    · have := le_max' _ _ hx; omega
  have hzl'S' : zl' ∈ S := memS.mpr (Or.inr (Or.inl rfl))
  have hz1'S' : z1' ∈ S := memS.mpr (Or.inl rfl)
  have hzlS' : zl ∈ S := memS.mpr (Or.inr (Or.inr hzlS))
  have hz1S' : z1 ∈ S := memS.mpr (Or.inr (Or.inr hz1S))
  -- the reference tree: the caterpillar on `S`, rooted between `zl` and the rest
  set S2 := (S.erase zl').erase zl with hS2
  have memS2 : ∀ {x}, x ∈ S2 ↔ x ∈ S ∧ x ≠ zl' ∧ x ≠ zl := by
    intro x; simp only [hS2, mem_erase]; tauto
  have hS4 : 4 ≤ S.card := by omega
  have hsup1 : S.sup id = zl' := sup_eq_of hzl'S' hmaxS
  have hsup2 : (S.erase zl').sup id = zl := by
    refine sup_eq_of (mem_erase.mpr ⟨by omega, hzlS'⟩) fun x hx => ?_
    obtain ⟨hx1, hx2⟩ := mem_erase.mp hx
    rcases memS.mp hx2 with rfl | rfl | hx
    · omega
    · exact absurd rfl hx1
    · exact le_max' _ _ hx
  have hcat : catS S = node (node (catS S2) (leaf zl)) (leaf zl') := by
    rw [catS_split (by omega), hsup1, catS_split (by rw [card_erase_of_mem hzl'S']; omega), hsup2]
  set T := node (catS S2) (node (leaf zl) (leaf zl')) with hT
  have hU : UEq (catS S) T := by rw [hcat]; exact UEq.rot _ _ _
  have hSne : S.Nonempty := ⟨_, hz1S'⟩
  obtain ⟨cw, cl, -⟩ := catS_props hSne
  have Tw : T.WF := (ueq_wf hU).mp cw
  have Tl : T.leaves = S := (ueq_leaves hU).symm.trans cl
  have hS2ne : S2.Nonempty := ⟨z1, memS2.mpr ⟨hz1S', by omega, by omega⟩⟩
  obtain ⟨-, c2l, c2t⟩ := catS_props hS2ne
  have TQ : ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S, a ≠ b → c ≠ d → (T.Qt a b c d ↔ Qc a b c d) := by
    intro a ha b hb c hc d hd hab hcd
    rw [← cl] at ha hb hc hd
    rw [← ueq_qt hU cw ha hb hc hd]
    rw [cl] at ha hb hc hd
    exact catS_qt hSne ha hb hc hd hab hcd
  -- blocks
  set β : ℕ → Finset ℕ := fun x =>
    if x = z1 ∨ x = z1' then {z1, z1'} else if x = zl ∨ x = zl' then {zl, zl'} else {x} with hβ
  set ρ : ℕ → ℕ := fun x =>
    if x = z1 ∨ x = z1' then z1 else if x = zl ∨ x = zl' then zl else x with hρ
  have hz1l' : z1 ≠ zl' := by omega
  have hz1'l : z1' ≠ zl := by omega
  have b1 : ∀ {x}, x = z1 ∨ x = z1' → β x = {z1, z1'} ∧ ρ x = z1 := by
    intro x h
    constructor
    · show (if x = z1 ∨ x = z1' then {z1, z1'} else if x = zl ∨ x = zl' then {zl, zl'} else {x})
        = ({z1, z1'} : Finset ℕ)
      rw [if_pos h]
    · show (if x = z1 ∨ x = z1' then z1 else if x = zl ∨ x = zl' then zl else x) = z1
      rw [if_pos h]
  have bl : ∀ {x}, x = zl ∨ x = zl' → β x = {zl, zl'} ∧ ρ x = zl := by
    intro x h
    have h' : ¬ (x = z1 ∨ x = z1') := by rcases h with rfl | rfl <;> omega
    constructor
    · show (if x = z1 ∨ x = z1' then {z1, z1'} else if x = zl ∨ x = zl' then {zl, zl'} else {x})
        = ({zl, zl'} : Finset ℕ)
      rw [if_neg h', if_pos h]
    · show (if x = z1 ∨ x = z1' then z1 else if x = zl ∨ x = zl' then zl else x) = zl
      rw [if_neg h', if_pos h]
  have bo : ∀ {x}, ¬ (x = z1 ∨ x = z1') → ¬ (x = zl ∨ x = zl') → β x = {x} ∧ ρ x = x := by
    intro x h h'
    constructor
    · show (if x = z1 ∨ x = z1' then {z1, z1'} else if x = zl ∨ x = zl' then {zl, zl'} else {x})
        = ({x} : Finset ℕ)
      rw [if_neg h, if_neg h']
    · show (if x = z1 ∨ x = z1' then z1 else if x = zl ∨ x = zl' then zl else x) = x
      rw [if_neg h, if_neg h']
  -- the set of `𝔄` that contains a block
  have hblk : ∀ x ∈ S, ∃ Y ∈ 𝔄, β x ⊆ Y ∧ ∀ y ∈ S, y ∈ Y → β y = β x := by
    intro x hx
    by_cases h1 : x = z1 ∨ x = z1'
    · refine ⟨Y1, hY1, by rw [(b1 h1).1]; exact insert_subset hz1Y (singleton_subset_iff.mpr hz1'Y),
        fun y hy hyY => ?_⟩
      rw [(b1 h1).1]
      rcases memS.mp hy with rfl | rfl | hy
      · exact (b1 (Or.inr rfl)).1
      · exact absurd hyY (disjoint_right.mp (hd Y1 hY1 Yl hYl hY1l) hzl'Y)
      · obtain ⟨Y, hY, rfl⟩ := rep y hy
        rw [inY1 hY hyY, hmn1]; exact (b1 (Or.inl rfl)).1
    · by_cases h2 : x = zl ∨ x = zl'
      · refine ⟨Yl, hYl, by rw [(bl h2).1]; exact insert_subset hzlY (singleton_subset_iff.mpr hzl'Y),
          fun y hy hyY => ?_⟩
        rw [(bl h2).1]
        rcases memS.mp hy with rfl | rfl | hy
        · exact absurd hyY (disjoint_left.mp (hd Y1 hY1 Yl hYl hY1l) hz1'Y)
        · exact (bl (Or.inr rfl)).1
        · obtain ⟨Y, hY, rfl⟩ := rep y hy
          rw [mem_of_two hd hY hYl (mn_mem (hYne Y hY)) hyY, hmnl]; exact (bl (Or.inl rfl)).1
      · have hxS : x ∈ S' := by
          rcases memS.mp hx with rfl | rfl | hx
          · exact absurd (Or.inr rfl) h1
          · exact absurd (Or.inr rfl) h2
          · exact hx
        obtain ⟨Y, hY, hYx⟩ := rep x hxS
        have hxY : x ∈ Y := hYx ▸ mn_mem (hYne Y hY)
        refine ⟨Y, hY, by rw [(bo h1 h2).1]; exact singleton_subset_iff.mpr hxY,
          fun y hy hyY => ?_⟩
        rw [(bo h1 h2).1]
        rcases memS.mp hy with rfl | rfl | hy
        · rw [mem_of_two hd hY hY1 hyY hz1'Y, hmn1] at hYx; exact absurd (Or.inl hYx.symm) h1
        · rw [mem_of_two hd hY hYl hyY hzl'Y, hmnl] at hYx; exact absurd (Or.inl hYx.symm) h2
        · obtain ⟨Y', hY', rfl⟩ := rep y hy
          rw [mem_of_two hd hY' hY (mn_mem (hYne Y' hY')) hyY, hYx]
          exact (bo h1 h2).1
  have hmem : ∀ x ∈ S, x ∈ β x ∧ ρ x ∈ β x ∧ ρ x ∈ S' := by
    intro x hx
    by_cases h1 : x = z1 ∨ x = z1'
    · rw [(b1 h1).1, (b1 h1).2]
      refine ⟨?_, by simp, hz1S⟩
      rcases h1 with rfl | rfl <;> simp
    · by_cases h2 : x = zl ∨ x = zl'
      · rw [(bl h2).1, (bl h2).2]
        refine ⟨?_, by simp, hzlS⟩
        rcases h2 with rfl | rfl <;> simp
      · rw [(bo h1 h2).1, (bo h1 h2).2]
        refine ⟨mem_singleton_self _, mem_singleton_self _, ?_⟩
        rcases memS.mp hx with rfl | rfl | hx
        · exact absurd (Or.inr rfl) h1
        · exact absurd (Or.inr rfl) h2
        · exact hx
  have hβS : ∀ x ∈ S, β x ⊆ S := by
    intro x hx
    by_cases h1 : x = z1 ∨ x = z1'
    · rw [(b1 h1).1]; exact insert_subset hz1S' (singleton_subset_iff.mpr hz1'S')
    · by_cases h2 : x = zl ∨ x = zl'
      · rw [(bl h2).1]; exact insert_subset hzlS' (singleton_subset_iff.mpr hzl'S')
      · rw [(bo h1 h2).1]; exact singleton_subset_iff.mpr hx
  have hβcard : ∀ x, (β x).card ≤ 2 := by
    intro x
    by_cases h1 : x = z1 ∨ x = z1'
    · rw [(b1 h1).1]; exact (card_insert_le _ _).trans (by simp)
    · by_cases h2 : x = zl ∨ x = zl'
      · rw [(bl h2).1]; exact (card_insert_le _ _).trans (by simp)
      · rw [(bo h1 h2).1]; simp
  have hβself : ∀ y ∈ S, ∀ c ∈ β y, β c = β y := by
    intro y hy c hc
    by_cases h1 : y = z1 ∨ y = z1'
    · rw [(b1 h1).1] at hc ⊢
      have : c = z1 ∨ c = z1' := by simpa using hc
      exact (b1 this).1
    · by_cases h2 : y = zl ∨ y = zl'
      · rw [(bl h2).1] at hc ⊢
        have : c = zl ∨ c = zl' := by simpa using hc
        exact (bl this).1
      · rw [(bo h1 h2).1] at hc
        rw [mem_singleton.mp hc]
  have hsepY : ∀ x ∈ S, ∀ y ∈ S, β x ≠ β y →
      ∃ Yx ∈ 𝔄, ∃ Yy ∈ 𝔄, Yx ≠ Yy ∧ β x ⊆ Yx ∧ β y ⊆ Yy := by
    intro x hx y hy hxy
    obtain ⟨Yx, hYx, hxs, hxp⟩ := hblk x hx
    obtain ⟨Yy, hYy, hys, -⟩ := hblk y hy
    refine ⟨Yx, hYx, Yy, hYy, ?_, hxs, hys⟩
    rintro rfl
    exact hxy (hxp y hy (hys (hmem y hy).1)).symm
  -- separation in the reference tree
  have trip1 : ∀ c ∈ S, c ≠ z1 → c ≠ z1' → T.trip z1 z1' c := by
    intro c hc h1 h2
    have hz1S2 : z1 ∈ S2 := memS2.mpr ⟨hz1S', by omega, by omega⟩
    have hz1'S2 : z1' ∈ S2 := memS2.mpr ⟨hz1'S', h1'l', hz1'l⟩
    by_cases h3 : c = zl ∨ c = zl'
    · rw [hT, trip_node]
      right; right; left
      refine ⟨by rw [c2l]; exact hz1S2, by rw [c2l]; exact hz1'S2, ?_⟩
      rcases h3 with rfl | rfl <;> simp
    · push Not at h3
      have hcS' : c ∈ S' := by
        rcases memS.mp hc with rfl | rfl | hc
        · exact absurd rfl h2
        · exact absurd rfl h3.2
        · exact hc
      have hlt := o3 c hcS' h1
      rw [hT, trip_node]
      left
      exact (c2t z1 hz1S2 z1' hz1'S2 c (memS2.mpr ⟨hc, h3.2, h3.1⟩) (by omega)).mpr
        ⟨by omega, hlt⟩
  have tripl : ∀ c ∈ S, c ≠ zl → c ≠ zl' → T.trip zl zl' c := by
    intro c hc h1 h2
    rw [hT, trip_node]
    right; right; right
    refine ⟨by simp, by simp, ?_⟩
    rw [c2l]; exact memS2.mpr ⟨hc, h2, h1⟩
  have Tsep : ∀ x ∈ S, ∀ y ∈ S, β x ≠ β y → SepT T (β x) (β y) := by
    intro x hx y hy hxy a ha b hb c hc hab
    have hcS : c ∈ S := hβS y hy hc
    have hcy : β c = β y := hβself y hy c hc
    by_cases h1 : x = z1 ∨ x = z1'
    · rw [(b1 h1).1] at hxy ha hb
      have nc : c ≠ z1 ∧ c ≠ z1' := by
        constructor
        · intro e; apply hxy; rw [← hcy, e, (b1 (Or.inl rfl)).1]
        · intro e; apply hxy; rw [← hcy, e, (b1 (Or.inr rfl)).1]
      have ha' : a = z1 ∨ a = z1' := by simpa using ha
      have hb' : b = z1 ∨ b = z1' := by simpa using hb
      rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl
      · exact absurd rfl hab
      · exact trip1 c hcS nc.1 nc.2
      · exact trip_symm (trip1 c hcS nc.1 nc.2)
      · exact absurd rfl hab
    · by_cases h2 : x = zl ∨ x = zl'
      · rw [(bl h2).1] at hxy ha hb
        have nc : c ≠ zl ∧ c ≠ zl' := by
          constructor
          · intro e; apply hxy; rw [← hcy, e, (bl (Or.inl rfl)).1]
          · intro e; apply hxy; rw [← hcy, e, (bl (Or.inr rfl)).1]
        have ha' : a = zl ∨ a = zl' := by simpa using ha
        have hb' : b = zl ∨ b = zl' := by simpa using hb
        rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl
        · exact absurd rfl hab
        · exact tripl c hcS nc.1 nc.2
        · exact trip_symm (tripl c hcS nc.1 nc.2)
        · exact absurd rfl hab
      · rw [(bo h1 h2).1] at ha hb
        exact absurd ((mem_singleton.mp ha).trans (mem_singleton.mp hb).symm) hab
  -- agreement, tree by tree, with the reference tree
  refine ⟨S, hSX, hSc, fun v hv => ?_⟩
  set tt : ℕ → BT := fun j => if j = 0 then T else t v with htt
  have tt0 : tt 0 = T := rfl
  have tt1 : tt 1 = t v := rfl
  have ttw : ∀ j < 2, (tt j).WF := by
    intro j hj
    rcases (by omega : j = 0 ∨ j = 1) with rfl | rfl
    · exact Tw
    · exact hw v hv
  have hB : ∀ j < 2, BlockHyp (tt j) S S' β ρ := by
    intro j hj
    refine ⟨hmem, fun x hx y hy hxy => ?_⟩
    obtain ⟨Yx, hYx, Yy, hYy, hne', hxs, hys⟩ := hsepY x hx y hy hxy
    refine ⟨(hd Yx hYx Yy hYy hne').mono hxs hys, ?_⟩
    rcases (by omega : j = 0 ∨ j = 1) with rfl | rfl
    · rw [tt0]; exact Tsep x hx y hy hxy
    · rw [tt1]; exact ((hs Yx hYx Yy hYy hne').2.1 v hv).mono hxs hys
  have hin : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x ≠ y → x ≠ z → y ≠ z → β x = β y → β y = β z →
      ∀ j < 2, ((tt j).trip x y z ↔ (tt 0).trip x y z) := by
    intro x hx y hy z hz hxy hxz hyz e1 e2
    exfalso
    have h3 : ({x, y, z} : Finset ℕ) ⊆ β x := by
      intro w hw
      simp only [mem_insert, mem_singleton] at hw
      rcases hw with rfl | rfl | rfl
      · exact (hmem w hx).1
      · rw [e1]; exact (hmem w hy).1
      · rw [e1, e2]; exact (hmem w hz).1
    have h4 := card_le_card h3
    rw [card_insert_of_notMem (by simp [hxy, hxz]), card_insert_of_notMem (by simp [hyz]),
      card_singleton] at h4
    have := hβcard x
    omega
  have hR : UAg tt 2 S' := by
    intro j hj a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
    rcases (by omega : j = 0 ∨ j = 1) with rfl | rfl
    · exact Iff.rfl
    · rw [tt1, tt0, ← (hag v hv) a ha b hb c hc d hd h1 h2 h3 h4 h5 h6]
      have sub : S' ⊆ S := fun x hx => memS.mpr (Or.inr (Or.inr hx))
      exact (TQ a (sub ha) b (sub hb) c (sub hc) d (sub hd) h1 h6).symm
  have hU2 := uag_blocks (by norm_num) ttw hB hin hR
  intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  have e := hU2 1 (by norm_num) a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
  rw [tt1, tt0] at e
  rw [e, TQ a ha b hb c hc d hd h1 h6]

end S052

end OneCat

#print axioms OneCat.S052.caseD

/-! ### The function `F` and Proposition 7 -/

namespace OneCat

namespace S052

open BT Classical

/-- `F(u, m)` of Section 4, for a constant `D` (in the report `D = 10 + 3 log k`):
`F(0, m) = log m`, `F(u, m) = log m` for `m ≤ 3`, and
`F(u, m) = F(u - 1, m) + F(u, m - 2) + D` for `u ≥ 1`, `m ≥ 4`. -/
noncomputable def Fk (D : ℝ) : ℕ → ℕ → ℝ
  | 0, m => Real.logb 2 m
  | u + 1, m => if m < 4 then Real.logb 2 m else Fk D u m + Fk D (u + 1) (m - 2) + D
termination_by u m => (u, m)

lemma Fk_zero (D : ℝ) (m : ℕ) : Fk D 0 m = Real.logb 2 m := by rw [Fk]

lemma Fk_small (D : ℝ) (u : ℕ) {m : ℕ} (hm : m < 4) : Fk D u m = Real.logb 2 m := by
  cases u with
  | zero => rw [Fk]
  | succ u => rw [Fk, if_pos hm]

lemma Fk_succ (D : ℝ) (u : ℕ) {m : ℕ} (hm : 4 ≤ m) :
    Fk D (u + 1) m = Fk D u m + Fk D (u + 1) (m - 2) + D := by
  rw [Fk, if_neg (by omega)]

lemma logb_two_le {m : ℕ} (hm : 2 ≤ m) : 1 ≤ Real.logb 2 m := by
  rw [Real.le_logb_iff_rpow_le one_lt_two (by exact_mod_cast (by omega : 0 < m)), Real.rpow_one]
  exact_mod_cast hm

lemma Fk_ge (D : ℝ) (hD : 0 ≤ D) : ∀ (u m : ℕ), 2 ≤ m → Real.logb 2 (m : ℝ) ≤ Fk D u m := by
  intro u
  induction u with
  | zero => intro m _; rw [Fk_zero]
  | succ u ihu =>
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ihm =>
      intro hm
      by_cases h4 : m < 4
      · rw [Fk_small D _ h4]
      · rw [Fk_succ D u (by omega)]
        have h1 := ihu m hm
        have h2 := ihm (m - 2) (by omega) (by omega)
        have h3 := logb_two_le (by omega : 2 ≤ m - 2)
        linarith

lemma le_card_of_logb {m : ℕ} (hm : 2 ≤ m) {X : Finset ℕ} {F : ℝ} (hF : Real.logb 2 m ≤ F)
    (hX : F ≤ Real.logb 2 X.card) : m ≤ X.card := by
  have h1 := logb_two_le hm
  rcases Nat.eq_zero_or_pos X.card with h | h
  · rw [h, Nat.cast_zero, Real.logb_zero] at hX; linarith
  · have := (Real.logb_le_logb one_lt_two (by exact_mod_cast (by omega : 0 < m))
      (by exact_mod_cast h)).mp (hF.trans hX)
    exact_mod_cast this

/-- The least integer `q` with `log q ≥ F`: `2^F ≤ q < 2^F + 1 ≤ 2 · 2^F` for `F ≥ 0`. -/
lemma ceil_props {F : ℝ} (hF : 0 ≤ F) :
    1 ≤ ⌈(2 : ℝ) ^ F⌉₊ ∧ F ≤ Real.logb 2 ⌈(2 : ℝ) ^ F⌉₊ ∧
      (⌈(2 : ℝ) ^ F⌉₊ : ℝ) ≤ 2 * 2 ^ F := by
  have h1 : (1 : ℝ) ≤ 2 ^ F := Real.one_le_rpow (by norm_num) hF
  have h2 : (2 : ℝ) ^ F ≤ ⌈(2 : ℝ) ^ F⌉₊ := Nat.le_ceil _
  have h3 : (⌈(2 : ℝ) ^ F⌉₊ : ℝ) < 2 ^ F + 1 := Nat.ceil_lt_add_one (by linarith)
  refine ⟨?_, ?_, by linarith⟩
  · have : (0 : ℝ) < ⌈(2 : ℝ) ^ F⌉₊ := by linarith
    exact_mod_cast this
  · rw [Real.le_logb_iff_rpow_le one_lt_two (by linarith)]; exact h2

/-- The constant `D = 10 + 3 log k` of Section 4. -/
noncomputable def Dk (k : ℕ) : ℝ := 10 + 3 * Real.logb 2 k

lemma Dk_nonneg {k : ℕ} (hk : 1 ≤ k) : 0 ≤ Dk k := by
  unfold Dk; have := logk_nonneg hk; linarith

lemma two_rpow_Dk {k : ℕ} (hk : 1 ≤ k) : (2 : ℝ) ^ Dk k = 1024 * (k : ℝ) ^ 3 := by
  unfold Dk
  rw [Real.rpow_add two_pos, mul_comm (3 : ℝ), Real.rpow_mul (by norm_num), two_rpow_logb hk]
  norm_num

lemma swap_lt {v u w : ℕ} (hv : v < u + 1) (hw : w < u) : Equiv.swap v u w < u + 1 := by
  rw [Equiv.swap_apply_def]
  split_ifs <;> omega

/-- **Proposition 7.** Let `k ≥ 2`, `u ≤ k`, `m ≥ 2`, let `t 0, …, t (u - 1)` be plane trees with
distinct leaves which contain the set `X`, and let `log |X| ≥ F(u, m)`. Then `m` leaves of `X`
have, in every `t v`, the quartets of the caterpillar of the order of `ℕ`: the caterpillar and
the `u` trees agree on them. -/
theorem prop7c {k : ℕ} (hk : 2 ≤ k) : ∀ n u m, u + m = n → u ≤ k → 2 ≤ m →
    ∀ (t : ℕ → BT) (X : Finset ℕ), (∀ v < u, (t v).WF) → (∀ v < u, Plane (t v)) →
      (∀ v < u, X ⊆ (t v).leaves) → Fk (Dk k) u m ≤ Real.logb 2 X.card →
        ∃ S ⊆ X, S.card = m ∧ ∀ v < u, AgreeCT (t v) S := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro u m hn huk hm t X hw hp hX hF
  have hD := Dk_nonneg (by omega : 1 ≤ k)
  have hmX : m ≤ X.card := le_card_of_logb hm (Fk_ge _ hD u m hm) hF
  have trivial_case : (u = 0 ∨ m < 4) → ∃ S ⊆ X, S.card = m ∧ ∀ v < u, AgreeCT (t v) S := by
    intro h
    obtain ⟨S, hS, hSc⟩ := exists_subset_card_eq hmX
    refine ⟨S, hS, hSc, fun v hv => ?_⟩
    rcases h with rfl | h
    · omega
    · intro a ha b hb c hc d hd h1 h2 h3 h4 h5 h6
      exfalso
      have : ({a, b, c, d} : Finset ℕ) ⊆ S := by
        intro x hx; simp only [mem_insert, mem_singleton] at hx
        rcases hx with rfl | rfl | rfl | rfl <;> assumption
      have h7 := card_le_card this
      rw [card_insert_of_notMem (by simp [h1, h2, h3]), card_insert_of_notMem (by simp [h4, h5]),
        card_insert_of_notMem (by simp [h6]), card_singleton] at h7
      omega
  rcases Nat.eq_zero_or_pos u with hu0 | hu0
  · exact trivial_case (Or.inl hu0)
  by_cases hm4 : m < 4
  · exact trivial_case (Or.inr hm4)
  push Not at hm4
  obtain ⟨u', rfl⟩ : ∃ u', u = u' + 1 := ⟨u - 1, by omega⟩
  set F1 := Fk (Dk k) (u' + 1) (m - 2) with hF1
  set F2 := Fk (Dk k) u' m with hF2
  have hF1m := Fk_ge _ hD (u' + 1) (m - 2) (by omega)
  have hF2m := Fk_ge _ hD u' m hm
  have hF10 : 0 ≤ F1 := le_trans (by have := logb_two_le (by omega : 2 ≤ m - 2); linarith) hF1m
  have hF20 : 0 ≤ F2 := le_trans (by have := logb_two_le hm; linarith) hF2m
  obtain ⟨hq1, hqF, hq2⟩ := ceil_props hF10
  obtain ⟨hM1, hMF, hM2⟩ := ceil_props hF20
  set q := ⌈(2 : ℝ) ^ F1⌉₊ with hq
  set M := ⌈(2 : ℝ) ^ F2⌉₊ with hM
  have hFu : Fk (Dk k) (u' + 1) m = F2 + F1 + Dk k := Fk_succ _ u' hm4
  have hX0 : (0 : ℝ) < X.card := by exact_mod_cast (by omega : 0 < X.card)
  have hsize : 256 * k ^ 3 * q * M ≤ X.card := by
    have h1 : (2 : ℝ) ^ Fk (Dk k) (u' + 1) m ≤ X.card := by
      rw [← Real.rpow_logb two_pos (by norm_num) hX0]
      exact Real.rpow_le_rpow_of_exponent_le (by norm_num) hF
    rw [hFu, Real.rpow_add two_pos, Real.rpow_add two_pos, two_rpow_Dk (by omega)] at h1
    have hk0 : (0 : ℝ) ≤ (k : ℝ) ^ 3 := by positivity
    have hp1 : (0 : ℝ) ≤ 2 ^ F1 := by positivity
    have hp2 : (0 : ℝ) ≤ 2 ^ F2 := by positivity
    have h2 : (256 * k ^ 3 * q * M : ℝ) ≤ 256 * k ^ 3 * (2 * 2 ^ F1) * (2 * 2 ^ F2) := by
      have hq0 : (0 : ℝ) ≤ q := by positivity
      have := mul_le_mul hq2 hM2 (by positivity) (by positivity)
      nlinarith
    have : (256 * k ^ 3 * q * M : ℝ) ≤ X.card := by nlinarith
    exact_mod_cast this
  rcases lemma6 hk hq1 hM1 (by omega) huk hw hp hX hsize with
    ⟨v, hv, Z, hZX, hMZ, hcomb⟩ | ⟨𝔄, h𝔄c, h𝔄, h𝔄s⟩
  · -- Case (C): drop the tree `t v`, which agrees with the caterpillar on `Z`
    set t' : ℕ → BT := fun w => t (Equiv.swap v u' w) with ht'
    have hZlog : F2 ≤ Real.logb 2 Z.card := by
      refine hMF.trans (Real.logb_le_logb_of_le one_lt_two (by exact_mod_cast hM1) ?_)
      exact_mod_cast hMZ
    obtain ⟨S, hSZ, hSc, hSag⟩ := ih (u' + m) (by omega) u' m rfl (by omega) hm t' Z
      (fun w hw' => hw _ (swap_lt hv hw')) (fun w hw' => hp _ (swap_lt hv hw'))
      (fun w hw' => hZX.trans (hX _ (swap_lt hv hw'))) hZlog
    refine ⟨S, hSZ.trans hZX, hSc, fun w hw' => ?_⟩
    by_cases hwv : w = v
    · subst hwv
      have hSl : S ⊆ (t w).leaves := (hSZ.trans hZX).trans (hX w hw')
      rcases hcomb with h | h
      · exact (agreeT_iff (hw w hw') hSl).mp (agreeT_of_inc (hw w hw') (h.mono hSZ))
      · exact (agreeT_iff (hw w hw') hSl).mp (agreeT_of_dec (hw w hw') (h.mono hSZ))
    · have hlt : Equiv.swap v u' w < u' := by
        rw [Equiv.swap_apply_def]
        split_ifs <;> omega
      have := hSag _ hlt
      simp only [ht', Equiv.swap_apply_self] at this
      exact this
  · -- Case (D): the representatives, and two more leaves
    have hYne : ∀ Y ∈ 𝔄, Y.Nonempty := fun Y hY => card_pos.mp (by have := (h𝔄 Y hY).2; omega)
    have hd : ∀ Y ∈ 𝔄, ∀ Y' ∈ 𝔄, Y ≠ Y' → Disjoint Y Y' := fun Y hY Y' hY' h =>
      (h𝔄s Y hY Y' hY' h).1
    set R := 𝔄.image mn with hR
    have hRc : R.card = q := by rw [hR, card_reps hYne hd, h𝔄c]
    have hRX : R ⊆ X := fun x hx => by
      obtain ⟨Y, hY, rfl⟩ := mem_image.mp hx
      exact (h𝔄 Y hY).1 (mn_mem (hYne Y hY))
    obtain ⟨S', hS'R, hS'c, hS'ag⟩ := ih (u' + 1 + (m - 2)) (by omega) (u' + 1) (m - 2) rfl huk
      (by omega) t R hw hp (fun v hv => hRX.trans (hX v hv)) (by rw [hRc]; exact hqF)
    obtain ⟨S, hSX, hSc, hSag⟩ := caseD hw h𝔄 h𝔄s hS'R (by omega) hS'ag
    exact ⟨S, hSX, by omega, hSag⟩

end S052

end OneCat

#print axioms OneCat.S052.prop7c
