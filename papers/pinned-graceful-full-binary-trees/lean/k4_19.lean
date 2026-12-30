-- Pinned graceful labelings beyond full binary combs — Theorem 1.
import Mathlib

open Finset

def shape (t h : ℕ) (k : ℕ → ℕ) : Prop :=
  (h = 4*t+2 ∧ ∀ i, k i = if 2 ≤ i ∧ i ≤ 2*t+1 then 1 else 0) ∨
  (h = 4*t+1 ∧ ∀ i, k i = if i = 2*t then 1 else 0) ∨
  (h = 4*t+3 ∧ ∀ i, k i = if i = 2*t ∨ i = 2*t+1 then 1 else 0) ∨
  (h = 4*t+2 ∧ ∀ i, k i = if i = 2*t then 2 else 0)

def branches (h : ℕ) (k : ℕ → ℕ) : Finset (ℕ × ℕ) :=
  (range h).biUnion fun i =>
    {(i,i+1), (i,h+1+5*i)} ∪
      ((range (2*k i)).image fun j => (h+1+5*i+j/2, h+1+5*i+j+1))

private theorem branch_bound (h : ℕ) (k : ℕ → ℕ) :
    (branches h k).card ≤ 2*h + 2*(∑ i ∈ range h, k i) := by
  unfold branches
  apply card_biUnion_le.trans
  calc
    _ ≤ ∑ i ∈ range h, (2 + 2*k i) := by
      apply sum_le_sum
      intro i _
      refine (card_union_le _ _).trans (Nat.add_le_add ?_ ?_)
      · exact (card_insert_le _ _).trans (by simp)
      · exact card_image_le.trans (by simp)
    _ = _ := by rw [sum_add_distrib, ← mul_sum]; simp [mul_comm]

private theorem endpoints_bound (h : ℕ) (k : ℕ → ℕ) (hk : ∀ i, k i ≤ 2) :
    ((branches h k).image Prod.fst ∪ (branches h k).image Prod.snd).card ≤
      (branches h k).card + 1 := by
  apply le_trans _ ((card_insert_le 0 ((branches h k).image Prod.snd)).trans
    (Nat.add_le_add_right card_image_le 1))
  apply card_le_card
  intro x hx
  rcases mem_union.mp hx with hx|hx
  · obtain ⟨⟨a,b⟩,he,rfl⟩ := mem_image.mp hx
    simp only [branches, mem_biUnion, mem_range, mem_union, mem_insert,
      mem_singleton, mem_image, Prod.mk.injEq] at he
    obtain ⟨i,hi,he⟩ := he
    have ha : ∀ j < h, j+1 ∈ (branches h k).image Prod.snd := by
      intro j hj
      exact mem_image.mpr ⟨(j,j+1), mem_biUnion.mpr ⟨j,mem_range.mpr hj,
        mem_union.mpr (.inl (mem_insert_self ..))⟩, rfl⟩
    have hb : h+1+5*i ∈ (branches h k).image Prod.snd :=
      mem_image.mpr ⟨(i,h+1+5*i), mem_biUnion.mpr ⟨i,mem_range.mpr hi,
        mem_union.mpr (.inl (by simp))⟩, rfl⟩
    rw [mem_insert]
    rcases he with (⟨ha1,_⟩|⟨ha1,_⟩)|⟨j,hj,rfl,_⟩
    · rw [ha1]
      by_cases h0 : i = 0
      · exact .inl h0
      · exact .inr (by simpa [Nat.sub_add_cancel (show 1 ≤ i by omega)] using ha (i-1) (by omega))
    · rw [ha1]
      by_cases h0 : i = 0
      · exact .inl h0
      · exact .inr (by simpa [Nat.sub_add_cancel (show 1 ≤ i by omega)] using ha (i-1) (by omega))
    · have := hk i
      right
      by_cases hj' : j/2 = 0
      · simpa [hj'] using hb
      · have h1 : j/2 = 1 := by omega
        rw [h1]
        exact mem_image.mpr ⟨(_,h+1+5*i+0+1), mem_biUnion.mpr
          ⟨i,mem_range.mpr hi, mem_union.mpr (.inr (mem_image.mpr
            ⟨0,mem_range.mpr (by omega),rfl⟩))⟩,rfl⟩
  · exact mem_insert_of_mem hx

private theorem cover_exact {s : Finset ℕ} {f : ℕ → ℕ} {N : ℕ}
    (bound : s.card ≤ N) (cover : ∀ y < N, ∃ x ∈ s, f x = y) :
    s.card = N ∧ Set.BijOn f (s : Set ℕ) (Set.Iio N) := by
  have sub : range N ⊆ s.image f := fun y hy => mem_image.mpr (cover y (mem_range.mp hy))
  have eq := eq_of_subset_of_card_le sub (card_image_le.trans (by simpa using bound))
  have hc : (s.image f).card = N := by rw [← eq, card_range]
  have sc : s.card = N := le_antisymm bound (hc ▸ card_image_le)
  refine ⟨sc, ?_, card_image_iff.mp (hc.trans sc.symm), fun y hy => cover y hy⟩
  intro x hx
  exact mem_range.mp (eq ▸ (mem_image_of_mem f (show x ∈ s from hx)) : f x ∈ range N)

private theorem pinned_construction (h N : ℕ) (k : ℕ → ℕ) (hk : ∀ i, k i ≤ 2)
    (size : 2*h + 2*(∑ i ∈ range h, k i) + 1 ≤ N) (hN : h < N) (pos : 0 < h)
    (g : ℕ → ℕ → ℕ)
    (labels : ∀ y, h/2 < y → y < N - (h+1)/2 →
      ∃ i < h, ∃ j ≤ 2*k i, g i j = y)
    (diffs : ∀ y, 1 ≤ y → y ≤ N-1-h →
      ∃ i < h, (Nat.dist (if i%2 = 0 then i/2 else N-1-i/2) (g i 0) = y ∨
        ∃ j < 2*k i, Nat.dist (g i (j/2)) (g i (j+1)) = y)) :
    let E := branches h k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ h, f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
  let E := branches h k
  let V := E.image Prod.fst ∪ E.image Prod.snd
  let f := fun x : ℕ => if x ≤ h then (if x%2 = 0 then x/2 else N-1-x/2)
    else g ((x-(h+1))/5) ((x-(h+1))%5)
  have fs (i j : ℕ) (hj : j < 5) : f (h+1+5*i+j) = g i j := by
    have e : h+1+5*i+j-(h+1) = 5*i+j := by omega
    simp only [f, if_neg (show ¬ h+1+5*i+j ≤ h by omega), e,
      show (5*i+j)/5 = i by omega, show (5*i+j)%5 = j by omega]
  have fp (i : ℕ) (hi : i ≤ h) : f i = if i%2 = 0 then i/2 else N-1-i/2 := if_pos hi
  have path (i : ℕ) (hi : i < h) : (i,i+1) ∈ E :=
    mem_biUnion.mpr ⟨i,mem_range.mpr hi,mem_union.mpr (.inl (mem_insert_self ..))⟩
  have att (i : ℕ) (hi : i < h) : (i,h+1+5*i) ∈ E :=
    mem_biUnion.mpr ⟨i,mem_range.mpr hi,mem_union.mpr (.inl (by simp))⟩
  have child (i j : ℕ) (hi : i < h) (hj : j < 2*k i) :
      (h+1+5*i+j/2,h+1+5*i+j+1) ∈ E :=
    mem_biUnion.mpr ⟨i,mem_range.mpr hi,mem_union.mpr (.inr
      (mem_image.mpr ⟨j,mem_range.mpr hj,rfl⟩))⟩
  have ec : E.card ≤ N-1 := (branch_bound h k).trans (by omega)
  have vc : V.card ≤ N := (endpoints_bound h k hk).trans ((Nat.add_le_add_right ec 1).trans (by omega))
  have pv (i : ℕ) (hi : i ≤ h) : i ∈ V := by
    by_cases hi' : i < h
    · exact mem_union.mpr (.inl (mem_image.mpr ⟨_,path i hi',rfl⟩))
    · exact mem_union.mpr (.inr (mem_image.mpr ⟨_,path (i-1) (by omega),by dsimp; omega⟩))
  have cov : ∀ y < N, ∃ x ∈ V, f x = y := by
    intro y hy
    by_cases lo : y ≤ h/2
    · refine ⟨2*y,pv _ (by omega),?_⟩
      rw [fp _ (by omega)]
      split <;> omega
    by_cases up : N-(h+1)/2 ≤ y
    · refine ⟨2*(N-1-y)+1,pv _ (by omega),?_⟩
      rw [fp _ (by omega)]
      split <;> omega
    obtain ⟨i,hi,j,hj,eq⟩ := labels y (by omega) (by omega)
    have := hk i
    refine ⟨h+1+5*i+j,mem_union.mpr (.inr ?_), (fs i j (by omega)).trans eq⟩
    cases j with
    | zero => exact mem_image.mpr ⟨_,att i hi,rfl⟩
    | succ j => exact mem_image.mpr ⟨_,child i j hi (by omega),rfl⟩
  obtain ⟨card,bij⟩ := cover_exact vc cov
  refine ⟨f,by rw [card]; exact bij,?_,?_⟩
  · intro i hi
    rw [card, fp i hi]
    simp only [Nat.even_iff]
  · rw [card]
    apply Eq.symm
    apply eq_of_subset_of_card_le
    · intro y hy
      obtain ⟨hy1,hy2⟩ := mem_Ico.mp hy
      apply mem_image.mpr
      by_cases small : y ≤ N-1-h
      · obtain ⟨i,hi,he⟩ := diffs y hy1 small
        rcases he with he|⟨j,hj,he⟩
        · refine ⟨_,att i hi,?_⟩
          dsimp only
          rw [fp _ hi.le, show f (h+1+5*i) = g i 0 from fs i 0 (by decide)]
          exact he
        · have := hk i
          refine ⟨_,child i j hi hj,?_⟩
          dsimp only
          rw [fs i (j/2) (by omega), Nat.add_assoc (h+1+5*i) j 1, fs i (j+1) (by omega)]
          exact he
      · refine ⟨_,path (N-1-y) (by omega),?_⟩
        dsimp only
        rw [fp _ (by omega), fp _ (by omega)]
        unfold Nat.dist
        split_ifs <;> omega
    · rw [Nat.card_Ico]
      exact card_image_le.trans ec


set_option maxHeartbeats 12000000 in
private theorem familyA (t : ℕ) (ht : 1 ≤ t) (k : ℕ → ℕ)
    (hk : ∀ i, k i = if 2 ≤ i ∧ i ≤ 2*t+1 then 1 else 0) :
    let E := branches (4*t+2) k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ (4*t+2), f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
    let g : ℕ → ℕ → ℕ := fun i j => 2*t+1 + (
      if i = 0 then 4*t+1
      else if i = 1 then 6*t+2
      else if i ≤ 2*t+1 then
        if i%2 = 0 then
          if j = 0 then 4*t-(i-2)/2 else if j = 1 then 1+(i-2)/2 else 4*t+2+(i-2)/2
        else if j = 0 then 2*t+1+(i-3)/2 else if j = 1 then 2*t-(i-3)/2 else 8*t+2-(i-3)/2
      else if i%2 = 0 then 7*t+2-(i-(2*t+2))/2 else 5*t+2+(i-(2*t+3))/2)
    refine pinned_construction _ (12*t+5) k (by intro i; rw [hk]; split <;> omega)
      ?_ (by omega) (by omega) g ?_ ?_
    · have e : (range (4*t+2)).filter (fun i => 2 ≤ i ∧ i ≤ 2*t+1) = Ico 2 (2*t+2) := by
        ext i
        simp only [mem_filter, mem_range, mem_Ico]
        omega
      simp only [hk, sum_boole, e, Nat.card_Ico, Nat.cast_id]
      omega
    · intro y hlo hhi
      let x := y - (2*t+1)
      have hx : y = 2*t+1 + x := by dsimp [x]; omega
      by_cases case0 : x = 4*t+1
      · refine ⟨0, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case1 : x = 6*t+2
      · refine ⟨1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case2 : x ≤ 4*t ∧ 4*t < x+1*t
      · refine ⟨2+2*((4*t)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case3 : 1 ≤ x ∧ x < 1+1*t
      · refine ⟨2+2*(x-(1)), by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case4 : 4*t+2 ≤ x ∧ x < 4*t+2+1*t
      · refine ⟨2+2*(x-(4*t+2)), by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case5 : 2*t+1 ≤ x ∧ x < 2*t+1+1*t
      · refine ⟨3+2*(x-(2*t+1)), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : x ≤ 2*t ∧ 2*t < x+1*t
      · refine ⟨3+2*((2*t)-x), by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : x ≤ 8*t+2 ∧ 8*t+2 < x+1*t
      · refine ⟨3+2*((8*t+2)-x), by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case8 : x ≤ 7*t+2 ∧ 7*t+2 < x+1*t
      · refine ⟨2*t+2+2*((7*t+2)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case9 : 5*t+2 ≤ x ∧ x < 5*t+2+1*t
      · refine ⟨2*t+3+2*(x-(5*t+2)), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      omega
    · intro y hlo hhi
      by_cases case0 : y = 6*t+2
      · refine ⟨0, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case1 : y = 4*t+1
      · refine ⟨1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case2 : y ≤ 6*t ∧ 6*t < y+2*t ∧ y%2 = (6*t)%2
      · refine ⟨2+2*(((6*t)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case3 : y ≤ 4*t-1 ∧ 4*t-1 < y+2*t ∧ y%2 = (4*t-1)%2
      · refine ⟨2+2*(((4*t-1)-y)/2), by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case4 : 2 ≤ y ∧ y < 2+2*t ∧ y%2 = (2)%2
      · refine ⟨2+2*((y-(2))/2), by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case5 : y ≤ 8*t+1 ∧ 8*t+1 < y+2*t ∧ y%2 = (8*t+1)%2
      · refine ⟨3+2*(((8*t+1)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case6 : 1 ≤ y ∧ y < 1+2*t ∧ y%2 = (1)%2
      · refine ⟨3+2*((y-(1))/2), by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : y ≤ 6*t+1 ∧ 6*t+1 < y+2*t ∧ y%2 = (6*t+1)%2
      · refine ⟨3+2*(((6*t+1)-y)/2), by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case8 : y ≤ 8*t+2 ∧ 8*t+2 < y+2*t ∧ y%2 = (8*t+2)%2
      · refine ⟨2*t+2+2*(((8*t+2)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case9 : y ≤ 4*t ∧ 4*t < y+2*t ∧ y%2 = (4*t)%2
      · refine ⟨2*t+3+2*(((4*t)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      omega

set_option maxHeartbeats 12000000 in
private theorem familyB (t : ℕ) (ht : 1 ≤ t) (k : ℕ → ℕ)
    (hk : ∀ i, k i = if i = 2*t then 1 else 0) :
    let E := branches (4*t+1) k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ (4*t+1), f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
    let g : ℕ → ℕ → ℕ := fun i j => 2*t+0 + (
      if i < 2*t then (if i%2 = 0 then 2*t+2-i/2 else 2*t+3+i/2)
      else if 2*t+1 ≤ i then
        (if i%2 = 0 then 1+((4*t+1-1-i)/2) else 4*t+3-((4*t+1-2-i)/2))
      else if j = 0 then 3*t+3 else if j = 1 then t+1 else t+2)
    refine pinned_construction _ (8*t+5) k (by intro i; rw [hk]; split <;> omega)
      ?_ (by omega) (by omega) g ?_ ?_
    · simp only [hk, sum_ite_eq', mem_range, if_pos (show 2*t < 4*t+1 by omega)]
      omega
    · intro y hlo hhi
      let x := y - (2*t+0)
      have hx : y = 2*t+0 + x := by dsimp [x]; omega
      by_cases case0 : x ≤ 2*t+2 ∧ 2*t+2 < x+1*t
      · refine ⟨2*((2*t+2)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case1 : 2*t+3 ≤ x ∧ x < 2*t+3+1*t
      · refine ⟨2*(x-(2*t+3))+1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case2 : 1 ≤ x ∧ x < 1+1*t
      · refine ⟨4*t+1-1-2*(x-(1)), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case3 : x ≤ 4*t+3 ∧ 4*t+3 < x+1*t
      · refine ⟨4*t+1-2-2*((4*t+3)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case4 : x = 3*t+3
      · refine ⟨2*t, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case5 : x = t+1
      · refine ⟨2*t, by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : x = t+2
      · refine ⟨2*t, by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      omega
    · intro y hlo hhi
      by_cases case0 : y ≤ 4*t+2 ∧ 4*t+2 < y+2*t ∧ y%2 = (4*t+2)%2
      · refine ⟨2*(((4*t+2)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case1 : y ≤ 4*t+1 ∧ 4*t+1 < y+2*t ∧ y%2 = (4*t+1)%2
      · refine ⟨2*(((4*t+1)-y)/2)+1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case2 : 1 ≤ y ∧ y < 1+2*t ∧ y%2 = (1)%2
      · refine ⟨4*t+1-1-2*((y-(1))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case3 : 2 ≤ y ∧ y < 2+2*t ∧ y%2 = (2)%2
      · refine ⟨4*t+1-2-2*((y-(2))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case4 : y = 4*t+3
      · refine ⟨2*t, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case5 : y = 2*t+2
      · refine ⟨2*t, by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : y = 2*t+1
      · refine ⟨2*t, by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      omega

set_option maxHeartbeats 12000000 in
private theorem familyC (t : ℕ) (ht : 1 ≤ t) (k : ℕ → ℕ)
    (hk : ∀ i, k i = if i = 2*t ∨ i = 2*t+1 then 1 else 0) :
    let E := branches (4*t+3) k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ (4*t+3), f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
    let g : ℕ → ℕ → ℕ := fun i j => 2*t+1 + (
      if i < 2*t then (if i%2 = 0 then 2*t+4-i/2 else 2*t+5+i/2)
      else if 2*t+3 ≤ i then
        (if i%2 = 0 then 1+((4*t+3-1-i)/2) else 4*t+7-((4*t+3-2-i)/2))
      else if i = 2*t then (if j = 0 then 3*t+5 else if j = 1 then t+3 else t+4)
      else if i = 2*t+1 then (if j = 0 then 3*t+6 else if j = 1 then t+1 else t+2)
      else 3*t+7)
    refine pinned_construction _ (8*t+11) k (by intro i; rw [hk]; split <;> omega)
      ?_ (by omega) (by omega) g ?_ ?_
    · have e : (range (4*t+3)).filter (fun i => i = 2*t ∨ i = 2*t+1) = {2*t,2*t+1} := by
        ext i
        simp only [mem_filter, mem_range, mem_insert, mem_singleton]
        omega
      simp only [hk, sum_boole, e, card_insert_of_notMem (show 2*t ∉ ({2*t+1} : Finset ℕ) by simp),
        card_singleton, Nat.cast_id]
      omega
    · intro y hlo hhi
      let x := y - (2*t+1)
      have hx : y = 2*t+1 + x := by dsimp [x]; omega
      by_cases case0 : x ≤ 2*t+4 ∧ 2*t+4 < x+1*t
      · refine ⟨2*((2*t+4)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case1 : 2*t+5 ≤ x ∧ x < 2*t+5+1*t
      · refine ⟨2*(x-(2*t+5))+1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case2 : 1 ≤ x ∧ x < 1+1*t
      · refine ⟨4*t+3-1-2*(x-(1)), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case3 : x ≤ 4*t+7 ∧ 4*t+7 < x+1*t
      · refine ⟨4*t+3-2-2*((4*t+7)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case4 : x = 3*t+5
      · refine ⟨2*t, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case5 : x = t+3
      · refine ⟨2*t, by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : x = t+4
      · refine ⟨2*t, by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : x = 3*t+6
      · refine ⟨2*t+1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case8 : x = t+1
      · refine ⟨2*t+1, by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case9 : x = t+2
      · refine ⟨2*t+1, by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case10 : x = 3*t+7
      · refine ⟨2*t+2, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      omega
    · intro y hlo hhi
      by_cases case0 : y ≤ 4*t+5 ∧ 4*t+5 < y+2*t ∧ y%2 = (4*t+5)%2
      · refine ⟨2*(((4*t+5)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case1 : y ≤ 4*t+4 ∧ 4*t+4 < y+2*t ∧ y%2 = (4*t+4)%2
      · refine ⟨2*(((4*t+4)-y)/2)+1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case2 : 1 ≤ y ∧ y < 1+2*t ∧ y%2 = (1)%2
      · refine ⟨4*t+3-1-2*((y-(1))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case3 : 2 ≤ y ∧ y < 2+2*t ∧ y%2 = (2)%2
      · refine ⟨4*t+3-2-2*((y-(2))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case4 : y = 4*t+6
      · refine ⟨2*t, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case5 : y = 2*t+2
      · refine ⟨2*t, by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : y = 2*t+1
      · refine ⟨2*t, by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : y = 2*t+3
      · refine ⟨2*t+1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case8 : y = 2*t+5
      · refine ⟨2*t+1, by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case9 : y = 2*t+4
      · refine ⟨2*t+1, by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case10 : y = 4*t+7
      · refine ⟨2*t+2, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      omega

set_option maxHeartbeats 12000000 in
private theorem familyD (t : ℕ) (ht : 1 ≤ t) (k : ℕ → ℕ)
    (hk : ∀ i, k i = if i = 2*t then 2 else 0) :
    let E := branches (4*t+2) k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ (4*t+2), f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
    let g : ℕ → ℕ → ℕ := fun i j => 2*t+1 + (
      if i < 2*t then (if i%2 = 0 then 2*t+3-i/2 else 2*t+4+i/2)
      else if 2*t+2 ≤ i then
        (if i%2 = 1 then 4*t+6-((4*t+2-1-i)/2) else 1+((4*t+2-2-i)/2))
      else if i = 2*t then (if j = 0 then 3*t+4 else if j = 1 then t+2 else
        if j = 2 then t+3 else if j = 3 then 3*t+5 else 3*t+6)
      else t+1)
    refine pinned_construction _ (8*t+9) k (by intro i; rw [hk]; split <;> omega)
      ?_ (by omega) (by omega) g ?_ ?_
    · simp only [hk, sum_ite_eq', mem_range, if_pos (show 2*t < 4*t+2 by omega)]
      omega
    · intro y hlo hhi
      let x := y - (2*t+1)
      have hx : y = 2*t+1 + x := by dsimp [x]; omega
      by_cases case0 : x ≤ 2*t+3 ∧ 2*t+3 < x+1*t
      · refine ⟨2*((2*t+3)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case1 : 2*t+4 ≤ x ∧ x < 2*t+4+1*t
      · refine ⟨2*(x-(2*t+4))+1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case2 : x ≤ 4*t+6 ∧ 4*t+6 < x+1*t
      · refine ⟨4*t+2-1-2*((4*t+6)-x), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case3 : 1 ≤ x ∧ x < 1+1*t
      · refine ⟨4*t+2-2-2*(x-(1)), by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case4 : x = 3*t+4
      · refine ⟨2*t, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case5 : x = t+2
      · refine ⟨2*t, by omega, 1, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : x = t+3
      · refine ⟨2*t, by omega, 2, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : x = 3*t+5
      · refine ⟨2*t, by omega, 3, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case8 : x = 3*t+6
      · refine ⟨2*t, by omega, 4, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      by_cases case9 : x = t+1
      · refine ⟨2*t+1, by omega, 0, ?_, ?_⟩
        · rw [hk]; split <;> omega
        · dsimp only [g]
          split_ifs <;> first | contradiction | omega
      omega
    · intro y hlo hhi
      by_cases case0 : y ≤ 4*t+4 ∧ 4*t+4 < y+2*t ∧ y%2 = (4*t+4)%2
      · refine ⟨2*(((4*t+4)-y)/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case1 : y ≤ 4*t+3 ∧ 4*t+3 < y+2*t ∧ y%2 = (4*t+3)%2
      · refine ⟨2*(((4*t+3)-y)/2)+1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case2 : 1 ≤ y ∧ y < 1+2*t ∧ y%2 = (1)%2
      · refine ⟨4*t+2-1-2*((y-(1))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case3 : 2 ≤ y ∧ y < 2+2*t ∧ y%2 = (2)%2
      · refine ⟨4*t+2-2-2*((y-(2))/2), by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case4 : y = 4*t+5
      · refine ⟨2*t, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      by_cases case5 : y = 2*t+2
      · refine ⟨2*t, by omega, Or.inr ⟨0, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case6 : y = 2*t+1
      · refine ⟨2*t, by omega, Or.inr ⟨1, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case7 : y = 2*t+3
      · refine ⟨2*t, by omega, Or.inr ⟨2, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case8 : y = 2*t+4
      · refine ⟨2*t, by omega, Or.inr ⟨3, ?_, ?_⟩⟩
        · rw [hk]; split <;> omega
        · simp only [g, Nat.dist]
          split_ifs <;> first | contradiction | omega
      by_cases case9 : y = 4*t+6
      · refine ⟨2*t+1, by omega, Or.inl ?_⟩
        simp only [g, Nat.dist]
        split_ifs <;> first | contradiction | omega
      omega

theorem pinnedFamilies (t h : ℕ) (ht : 1 ≤ t) (k : ℕ → ℕ) (hs : shape t h k) :
    let E := branches h k
    let V := E.image Prod.fst ∪ E.image Prod.snd
    ∃ f : ℕ → ℕ, Set.BijOn f (V : Set ℕ) (Set.Iio V.card) ∧
      (∀ i ≤ h, f i = if Even i then i/2 else V.card-1-i/2) ∧
      E.image (fun e => Nat.dist (f e.1) (f e.2)) = Ico 1 V.card := by
  rcases hs with ⟨eh,hk⟩|⟨eh,hk⟩|⟨eh,hk⟩|⟨eh,hk⟩
  · subst h
    exact familyA t ht k hk
  · subst h
    exact familyB t ht k hk
  · subst h
    exact familyC t ht k hk
  · subst h
    exact familyD t ht k hk

#print axioms pinnedFamilies
