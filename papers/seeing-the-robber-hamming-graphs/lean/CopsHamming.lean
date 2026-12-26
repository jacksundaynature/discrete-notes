import Mathlib

/-!
# Seeing the robber on the three-dimensional Hamming graph `H(3,n)` at visibility 2

`H(3,n)`: vertices `Fin 3 → Fin n`, two vertices adjacent iff they differ in exactly one coordinate.
`k` cops first choose vertices, then the robber. In each round every cop stays or moves to a neighbour,
then the robber does. A cop sees the robber if their (graph = Hamming) distance is at most 2; this is
checked after the cops' placement/move and after the robber's placement/move.

Main theorem `seeNumber_eq`: for every `n ≥ 1` the least number of cops that can guarantee to see the
robber is `n / 3 + 1 = ⌈(n+1)/3⌉`.
-/

namespace CopsHamming

variable {n k : ℕ}

/-- Vertices of `H(3,n)`. -/
abbrev V (n : ℕ) := Fin 3 → Fin n

/-- One move: stay, or change one coordinate. -/
def Step (u v : V n) : Prop := hammingDist u v ≤ 1

/-- A cop at `p` sees a robber at `q` (visibility 2). -/
def Sees (p q : V n) : Prop := hammingDist p q ≤ 2

/-- A walk of the robber. -/
def IsWalk (r : ℕ → V n) : Prop := ∀ t, Step (r t) (r (t + 1))

/-- A fixed schedule of positions of `k` cops. -/
def IsSchedule (P : ℕ → Fin k → V n) : Prop := ∀ t c, Step (P t c) (P (t + 1) c)

/-- The robber walk `r` is never seen by the schedule `P`: not at placement, not after any move of the
cops (`P (t+1)` against `r t`) and not after any move of the robber. -/
def Unseen (P : ℕ → Fin k → V n) (r : ℕ → V n) : Prop :=
  ∀ t c, ¬ Sees (P t c) (r t) ∧ ¬ Sees (P (t + 1) c) (r t)

/-- Some fixed schedule sees every robber walk. -/
def ScheduleWins (n k : ℕ) : Prop :=
  ∃ P : ℕ → Fin k → V n, IsSchedule P ∧ ∀ r, IsWalk r → ¬ Unseen P r

/-! ### Adaptive strategies

The cops observe, at placement and after every move of either side, the robber's vertex if some cop
sees him and nothing otherwise. A strategy chooses the cops' positions from the observations so far. -/

open Classical in
noncomputable def observe (C : Fin k → V n) (q : V n) : Option (V n) :=
  if ∃ c, Sees (C c) q then some q else none

/-- A legal adaptive strategy. -/
def IsStrategy (σ : List (Option (V n)) → Fin k → V n) : Prop :=
  (∀ o c, Step (σ [] c) (σ [o] c)) ∧ ∀ h o₁ o₂, h ≠ [] → ∀ c, Step (σ h c) (σ (h ++ [o₁, o₂]) c)

/-- The observations up to the `t`-th move of the robber. -/
noncomputable def history (σ : List (Option (V n)) → Fin k → V n) (r : ℕ → V n) : ℕ → List (Option (V n))
  | 0 => [observe (σ []) (r 0)]
  | t + 1 => history σ r t ++
      [observe (σ (history σ r t)) (r t), observe (σ (history σ r t)) (r (t + 1))]

/-- The positions of the cops in the play of `σ` against the walk `r`. -/
noncomputable def play (σ : List (Option (V n)) → Fin k → V n) (r : ℕ → V n) : ℕ → Fin k → V n
  | 0 => σ []
  | t + 1 => σ (history σ r t)

/-- `k` cops can guarantee to see the robber. -/
def CopsWin (n k : ℕ) : Prop :=
  ∃ σ : List (Option (V n)) → Fin k → V n, IsStrategy σ ∧ ∀ r, IsWalk r → ¬ Unseen (play σ r) r

/-- The least number of cops that can guarantee to see the robber, `c'_2(H(3,n))`. -/
noncomputable def seeNumber (n : ℕ) : ℕ := sInf {k | CopsWin n k}

lemma history_length (σ : List (Option (V n)) → Fin k → V n) (r : ℕ → V n) (t : ℕ) :
    (history σ r t).length = 2 * t + 1 := by
  induction t with
  | zero => simp [history]
  | succ t ih => simp [history, ih]; omega

lemma observe_none {C : Fin k → V n} {q : V n} (h : ∀ c, ¬ Sees (C c) q) : observe C q = none := by
  unfold observe
  rw [if_neg (by simpa using h)]

/-- Adaptivity does not help: as long as the robber is not seen the cops learn nothing. -/
theorem copsWin_iff_scheduleWins : CopsWin n k ↔ ScheduleWins n k := by
  constructor
  · rintro ⟨σ, hσ, hwin⟩
    let P : ℕ → Fin k → V n := fun t => σ (List.replicate (2 * t - 1) none)
    refine ⟨P, ?_, fun r hr hun => hwin r hr ?_⟩
    · intro t c
      rcases t with _ | t
      · exact hσ.1 none c
      · have e : List.replicate (2 * (t + 1 + 1) - 1) (none : Option (V n)) =
            List.replicate (2 * (t + 1) - 1) none ++ [none, none] := by
          rw [show 2 * (t + 1 + 1) - 1 = (2 * (t + 1) - 1) + 2 by omega, List.replicate_add]
          rfl
        have := hσ.2 (List.replicate (2 * (t + 1) - 1) none) none none
          (by simp [show 2 * (t + 1) - 1 = 2 * t + 1 by omega]) c
        simpa only [P, e] using this
    · have key : ∀ t, history σ r t = List.replicate (2 * t + 1) none ∧ play σ r t = P t := by
        intro t
        induction t with
        | zero =>
          refine ⟨?_, rfl⟩
          have : observe (σ []) (r 0) = none := observe_none fun c => (hun 0 c).1
          simp [history, this]
        | succ t ih =>
          have hP : σ (history σ r t) = P (t + 1) := by
            rw [ih.1]
            simp only [P]
            rw [show 2 * (t + 1) - 1 = 2 * t + 1 by omega]
          refine ⟨?_, hP⟩
          have h1 : observe (P (t + 1)) (r t) = none := observe_none fun c => (hun t c).2
          have h2 : observe (P (t + 1)) (r (t + 1)) = none := observe_none fun c => (hun (t + 1) c).1
          rw [history, hP, h1, h2, ih.1, show 2 * (t + 1) + 1 = (2 * t + 1) + 2 by omega,
            List.replicate_add (2 * t + 1) 2]
          rfl
      have : play σ r = P := funext fun t => (key t).2
      rw [this]; exact hun
  · rintro ⟨P, hP, hwin⟩
    let σ : List (Option (V n)) → Fin k → V n := fun h => P ((h.length + 1) / 2)
    refine ⟨σ, ⟨fun o c => ?_, fun h o₁ o₂ _ c => ?_⟩, fun r hr => ?_⟩
    · simpa [σ] using hP 0 c
    · have e : ((h ++ [o₁, o₂]).length + 1) / 2 = (h.length + 1) / 2 + 1 := by
        simp only [List.length_append, List.length_cons, List.length_nil]; omega
      simp only [σ, e]
      exact hP _ c
    · have : play σ r = P := by
        funext t
        rcases t with _ | t
        · simp [play, σ]
        · simp only [play, σ, history_length]
          congr 1; omega
      rw [this]; exact hwin r hr

/-! ### Seeing means agreeing in a coordinate -/

lemma sees_iff (p q : V n) : Sees p q ↔ ∃ i, p i = q i := by
  unfold Sees hammingDist
  constructor
  · intro h
    by_contra hc
    push Not at hc
    rw [Finset.filter_true_of_mem (fun i _ => hc i)] at h
    simp at h
  · rintro ⟨i, hi⟩
    have hsub : (Finset.univ.filter fun j => p j ≠ q j) ⊆ Finset.univ.erase i := by
      intro j hj
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
      simp only [Finset.mem_erase, Finset.mem_univ, and_true]
      rintro rfl; exact hj hi
    exact (Finset.card_le_card hsub).trans (by simp)

lemma step_of_eq_off {u v : V n} (i : Fin 3) (h : ∀ j, j ≠ i → u j = v j) : Step u v := by
  unfold Step hammingDist
  have hsub : (Finset.univ.filter fun j => u j ≠ v j) ⊆ {i} := by
    intro j hj
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
    rw [Finset.mem_singleton]
    by_contra hne; exact hj (h j hne)
  exact (Finset.card_le_card hsub).trans (by simp)

lemma step_agree {u v : V n} (h : Step u v) : u 0 = v 0 ∨ u 1 = v 1 := by
  by_contra hc
  push Not at hc
  have hsub : ({0, 1} : Finset (Fin 3)) ⊆ Finset.univ.filter fun j => u j ≠ v j := by
    intro j hj
    simp only [Finset.mem_insert, Finset.mem_singleton] at hj
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rcases hj with rfl | rfl
    · exact hc.1
    · exact hc.2
  have := Finset.card_le_card hsub
  unfold Step hammingDist at h
  rw [show ({0, 1} : Finset (Fin 3)).card = 2 from rfl] at this
  omega

/-! ### Lower bound: `k` cops are not enough if `3k ≤ n` -/

section Lower

variable (P : ℕ → Fin k → V n)

/-- Number of cops that change coordinate `i` in move `t` (`t ≥ 1`). -/
def adds (t : ℕ) (i : Fin 3) : ℕ := (Finset.univ.filter fun c => P (t - 1) c i ≠ P t c i).card

/-- The reset rule: `x` are the counters before the reset, `a` the additions of the next round. -/
def rule (k : ℕ) (x a : Fin 3 → ℕ) : Fin 3 :=
  if 2 * k ≤ x 0 + a 0 then 0 else if 2 * k ≤ x 1 + a 1 then 1 else if 2 * k ≤ x 2 + a 2 then 2
  else if x 1 ≤ x 0 ∧ x 2 ≤ x 0 then 0 else if x 2 ≤ x 1 then 1 else 2

/-- `cnt t` = counters just before the reset of round `t + 1`. -/
def cnt : ℕ → Fin 3 → ℕ
  | 0 => adds P 1
  | t + 1 => fun j =>
      (if j = rule k (cnt t) (adds P (t + 2)) then 0 else cnt t j) + adds P (t + 2) j

/-- The coordinate that is reset in round `t + 1`. -/
def chosen (t : ℕ) : Fin 3 := rule k (cnt P t) (adds P (t + 2))

lemma sum_adds (hP : IsSchedule P) (t : ℕ) (ht : 1 ≤ t) : adds P t 0 + adds P t 1 + adds P t 2 ≤ k := by
  have h1 : ∀ c, ((if P (t - 1) c 0 ≠ P t c 0 then 1 else 0) + (if P (t - 1) c 1 ≠ P t c 1 then 1 else 0)
      + (if P (t - 1) c 2 ≠ P t c 2 then 1 else 0) : ℕ) ≤ 1 := by
    intro c
    have h := hP (t - 1) c
    rw [show t - 1 + 1 = t by omega] at h
    unfold Step hammingDist at h
    rw [Finset.card_filter, Fin.sum_univ_three] at h
    exact h
  have := Finset.sum_le_sum (s := Finset.univ) fun c _ => h1 c
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul, mul_one] at this
  simpa only [adds, Finset.card_filter] using this

/-- One step of the invariant: counters at most `2k-1`, sum at most `3k-2`. -/
lemma rule_step (k : ℕ) (hk : 1 ≤ k) (x a y : Fin 3 → ℕ) (ha : a 0 + a 1 + a 2 ≤ k)
    (h0 : x 0 ≤ 2 * k - 1) (h1 : x 1 ≤ 2 * k - 1) (h2 : x 2 ≤ 2 * k - 1)
    (hs : x 0 + x 1 + x 2 ≤ 3 * k - 2) (hy : ∀ j, y j = (if j = rule k x a then 0 else x j) + a j) :
    y 0 ≤ 2 * k - 1 ∧ y 1 ≤ 2 * k - 1 ∧ y 2 ≤ 2 * k - 1 ∧ y 0 + y 1 + y 2 ≤ 3 * k - 2 := by
  have d10 : (1 : Fin 3) ≠ 0 := by decide
  have d20 : (2 : Fin 3) ≠ 0 := by decide
  have d01 : (0 : Fin 3) ≠ 1 := by decide
  have d21 : (2 : Fin 3) ≠ 1 := by decide
  have d02 : (0 : Fin 3) ≠ 2 := by decide
  have d12 : (1 : Fin 3) ≠ 2 := by decide
  have e0 := hy 0
  have e1 := hy 1
  have e2 := hy 2
  have hr : (rule k x a = 0 ∧ (2 * k ≤ x 0 + a 0 ∨ (x 0 + a 0 < 2 * k ∧ x 1 + a 1 < 2 * k ∧
        x 2 + a 2 < 2 * k ∧ x 1 ≤ x 0 ∧ x 2 ≤ x 0))) ∨
      (rule k x a = 1 ∧ x 0 + a 0 < 2 * k ∧ (2 * k ≤ x 1 + a 1 ∨ (x 1 + a 1 < 2 * k ∧
        x 2 + a 2 < 2 * k ∧ x 0 ≤ x 1 ∧ x 2 ≤ x 1))) ∨
      (rule k x a = 2 ∧ x 0 + a 0 < 2 * k ∧ x 1 + a 1 < 2 * k ∧ (2 * k ≤ x 2 + a 2 ∨
        (x 2 + a 2 < 2 * k ∧ x 0 ≤ x 2 ∧ x 1 ≤ x 2))) := by
    unfold rule
    split_ifs
    · exact Or.inl ⟨rfl, by omega⟩
    · exact Or.inr (Or.inl ⟨rfl, by omega, by omega⟩)
    · exact Or.inr (Or.inr ⟨rfl, by omega, by omega, by omega⟩)
    · exact Or.inl ⟨rfl, by omega⟩
    · exact Or.inr (Or.inl ⟨rfl, by omega, by omega⟩)
    · exact Or.inr (Or.inr ⟨rfl, by omega, by omega, by omega⟩)
  rcases hr with ⟨e, h⟩ | ⟨e, h⟩ | ⟨e, h⟩
  · rw [e, if_pos rfl] at e0; rw [e, if_neg d10] at e1; rw [e, if_neg d20] at e2; omega
  · rw [e, if_neg d01] at e0; rw [e, if_pos rfl] at e1; rw [e, if_neg d21] at e2; omega
  · rw [e, if_neg d02] at e0; rw [e, if_neg d12] at e1; rw [e, if_pos rfl] at e2; omega

lemma cnt_bound (hP : IsSchedule P) (hk : 1 ≤ k) (t : ℕ) :
    (∀ j, cnt P t j ≤ 2 * k - 1) ∧ cnt P t 0 + cnt P t 1 + cnt P t 2 ≤ 3 * k - 2 := by
  induction t with
  | zero =>
    have h := sum_adds P hP 1 le_rfl
    refine ⟨fun j => ?_, by simp only [cnt]; omega⟩
    fin_cases j <;> simp [cnt] <;> omega
  | succ t ih =>
    have h := sum_adds P hP (t + 2) (by omega)
    obtain ⟨hmax, hsum⟩ := ih
    have := rule_step k hk (cnt P t) (adds P (t + 2)) (cnt P (t + 1)) h (hmax 0) (hmax 1) (hmax 2)
      hsum (fun j => rfl)
    refine ⟨fun j => ?_, this.2.2.2⟩
    fin_cases j
    exacts [this.1, this.2.1, this.2.2.1]

/-- Start of the current interval of coordinate `i` at robber time `t`. -/
def start (i : Fin 3) : ℕ → ℕ
  | 0 => 0
  | t + 1 => if chosen P t = i then t + 1 else start i t

/-- `u` lies in the interval of coordinate `i` that starts at `s` (the next reset included). -/
def InRange (i : Fin 3) (s u : ℕ) : Prop := s ≤ u ∧ ∀ w, s < w → w < u → chosen P (w - 1) ≠ i

/-- The symbols that the cops have in coordinate `i` at the times `s, …, u`. -/
def used (i : Fin 3) (s u : ℕ) : Finset (Fin n) :=
  (Finset.Icc s u).biUnion fun w => Finset.univ.image fun c => P w c i

lemma used_succ (i : Fin 3) {s u : ℕ} (h : s ≤ u) :
    (used P i s (u + 1)).card ≤ (used P i s u).card + adds P (u + 1) i := by
  have hsub : used P i s (u + 1) ⊆ used P i s u ∪
      (Finset.univ.filter fun c => P u c i ≠ P (u + 1) c i).image fun c => P (u + 1) c i := by
    intro v hv
    simp only [used, Finset.mem_biUnion, Finset.mem_Icc, Finset.mem_image, Finset.mem_univ,
      true_and] at hv
    obtain ⟨w, ⟨hsw, hwu⟩, c, hc⟩ := hv
    rw [Finset.mem_union]
    by_cases hw : w ≤ u
    · left
      simp only [used, Finset.mem_biUnion, Finset.mem_Icc, Finset.mem_image, Finset.mem_univ,
        true_and]
      exact ⟨w, ⟨hsw, hw⟩, c, hc⟩
    · have : w = u + 1 := by omega
      subst this
      by_cases hm : P u c i = P (u + 1) c i
      · left
        simp only [used, Finset.mem_biUnion, Finset.mem_Icc, Finset.mem_image, Finset.mem_univ,
          true_and]
        exact ⟨u, ⟨h, le_rfl⟩, c, hm.trans hc⟩
      · right
        exact Finset.mem_image.2 ⟨c, by simpa using hm, hc⟩
  refine (Finset.card_le_card hsub).trans ((Finset.card_union_le _ _).trans ?_)
  exact Nat.add_le_add_left (Finset.card_image_le.trans (by simp [adds])) _

lemma used_bound (i : Fin 3) {s : ℕ} (hs : s = 0 ∨ (1 ≤ s ∧ chosen P (s - 1) = i)) {u : ℕ}
    (hu : InRange P i s u) :
    (used P i s u).card ≤ k + (if u = s then 0 else cnt P (u - 1) i) := by
  obtain ⟨hsu, hno⟩ := hu
  induction u, hsu using Nat.le_induction with
  | base =>
    rw [if_pos rfl]
    refine (Finset.card_le_card (t := Finset.univ.image fun c => P s c i) ?_).trans
      (Finset.card_image_le.trans (by simp))
    intro v hv
    simp only [used, Finset.Icc_self, Finset.singleton_biUnion] at hv
    exact hv
  | succ u hsu ih =>
    have ih := ih fun w h1 h2 => hno w h1 (by omega)
    have step := used_succ P i hsu
    rw [if_neg (by omega : u + 1 ≠ s), Nat.add_sub_cancel]
    have hc : (if u = s then 0 else cnt P (u - 1) i) + adds P (u + 1) i = cnt P u i := by
      by_cases hus : u = s
      · subst hus
        rw [if_pos rfl, Nat.zero_add]
        rcases hs with rfl | ⟨h1, h2⟩
        · rfl
        · obtain ⟨m, rfl⟩ : ∃ m, u = m + 1 := ⟨u - 1, by omega⟩
          have h2' : i = rule k (cnt P m) (adds P (m + 2)) := h2.symm
          show _ = cnt P (m + 1) i
          simp only [cnt]
          rw [if_pos h2', Nat.zero_add]
      · rw [if_neg hus]
        obtain ⟨m, rfl⟩ : ∃ m, u = m + 1 := ⟨u - 1, by omega⟩
        have h2' : ¬ i = rule k (cnt P m) (adds P (m + 2)) := fun e =>
          hno (m + 1) (by omega) (by omega) (by simpa [chosen] using e.symm)
        show cnt P m i + _ = cnt P (m + 1) i
        simp only [cnt]
        rw [if_neg h2']
    omega

lemma exists_free (hP : IsSchedule P) (hk : 1 ≤ k) (hn : 3 * k ≤ n) (i : Fin 3) {s : ℕ}
    (hs : s = 0 ∨ (1 ≤ s ∧ chosen P (s - 1) = i)) :
    ∃ v : Fin n, ∀ u, InRange P i s u → ∀ c, P u c i ≠ v := by
  by_contra hcon
  push Not at hcon
  choose f hf c hc using hcon
  have : Nonempty (Fin n) := ⟨⟨0, by omega⟩⟩
  obtain ⟨v₀, -, hv₀⟩ := Finset.exists_max_image Finset.univ f Finset.univ_nonempty
  have hall : (Finset.univ : Finset (Fin n)) ⊆ used P i s (f v₀) := by
    intro v _
    simp only [used, Finset.mem_biUnion, Finset.mem_Icc, Finset.mem_image, Finset.mem_univ,
      true_and]
    exact ⟨f v, ⟨(hf v).1, hv₀ v (Finset.mem_univ _)⟩, c v, hc v⟩
  have h1 := (Finset.card_le_card hall).trans (used_bound P i hs (hf v₀))
  have h2 : (if f v₀ = s then 0 else cnt P (f v₀ - 1) i) ≤ 2 * k - 1 := by
    split_ifs
    · omega
    · exact (cnt_bound P hP hk _).1 i
  simp at h1
  omega

lemma start_spec (i : Fin 3) (t : ℕ) :
    (start P i t = 0 ∨ (1 ≤ start P i t ∧ chosen P (start P i t - 1) = i)) ∧
    start P i t ≤ t ∧ ∀ w, start P i t < w → w ≤ t → chosen P (w - 1) ≠ i := by
  induction t with
  | zero => exact ⟨Or.inl rfl, le_rfl, fun w h1 h2 => by simp [start] at h1; omega⟩
  | succ t ih =>
    by_cases h : chosen P t = i
    · have e : start P i (t + 1) = t + 1 := by simp [start, h]
      rw [e]
      exact ⟨Or.inr ⟨by omega, by simpa using h⟩, le_rfl, fun w h1 h2 => by omega⟩
    · have e : start P i (t + 1) = start P i t := by simp [start, h]
      rw [e]
      refine ⟨ih.1, ih.2.1.trans (by omega), fun w h1 h2 => ?_⟩
      by_cases hw : w ≤ t
      · exact ih.2.2 w h1 hw
      · have : w = t + 1 := by omega
        subst this; simpa using h

theorem not_scheduleWins_of_le (hn0 : 0 < n) (hn : 3 * k ≤ n) : ¬ ScheduleWins n k := by
  rintro ⟨P, hP, hwin⟩
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact hwin (fun _ _ => ⟨0, hn0⟩) (fun t => by simp [Step]) (fun t c => c.elim0)
  choose pick hpick using fun (i : Fin 3) (s : ℕ)
    (hs : s = 0 ∨ (1 ≤ s ∧ chosen P (s - 1) = i)) => exists_free P hP hk hn i hs
  let r : ℕ → V n := fun t i => pick i (start P i t) (start_spec P i t).1
  have congr_pick : ∀ i s s' (h : s = 0 ∨ (1 ≤ s ∧ chosen P (s - 1) = i))
      (h' : s' = 0 ∨ (1 ≤ s' ∧ chosen P (s' - 1) = i)), s = s' → pick i s h = pick i s' h' := by
    rintro i s s' h h' rfl; rfl
  refine hwin r (fun t => ?_) (fun t c => ?_)
  · apply step_of_eq_off (chosen P t)
    intro j hj
    have e : start P j (t + 1) = start P j t := by simp [start, Ne.symm hj]
    exact congr_pick j _ _ _ _ e.symm
  · have sp := start_spec P
    constructor <;> rw [sees_iff] <;> rintro ⟨i, hi⟩
    · exact hpick i _ (sp i t).1 t
        ⟨(sp i t).2.1, fun w h1 h2 => (sp i t).2.2 w h1 h2.le⟩ c hi
    · exact hpick i _ (sp i t).1 (t + 1)
        ⟨(sp i t).2.1.trans (by omega), fun w h1 h2 => (sp i t).2.2 w h1 (by omega)⟩ c hi

end Lower

/-! ### Upper bound: `n / 3 + 1` cops are enough

The strategy is that of Jones and Kinnersley for `H(2,n)` (arXiv:2509.05196, Theorem 3.2), played in the
first two coordinates. "Clean sets" `A` (values of coordinate 1) and `B` (values of coordinate 0)
mean that an unseen robber is never at a vertex `q` with `q 0 ∈ B` and `q 1 ∈ A`. -/

section Upper

/-- The values of coordinate `i` among the cops. -/
def vals (C : Fin k → V n) (i : Fin 3) : Finset (Fin n) := Finset.univ.image fun c => C c i

/-- Clean rows after the cops move from `C` to `C'`. -/
def nextA (C C' : Fin k → V n) (A B : Finset (Fin n)) : Finset (Fin n) :=
  vals C 1 ∪ vals C' 1 ∪ if Bᶜ ⊆ vals C' 0 then A else ∅

/-- Clean columns after the cops move from `C` to `C'`. -/
def nextB (C C' : Fin k → V n) (A B : Finset (Fin n)) : Finset (Fin n) :=
  vals C 0 ∪ vals C' 0 ∪ if Aᶜ ⊆ vals C' 1 then B else ∅

/-- The cops can finish from positions `C` with clean sets `A`, `B`. -/
inductive Winning : (Fin k → V n) → Finset (Fin n) → Finset (Fin n) → Prop
  | now {C C' A B} (h : ∀ c, Step (C c) (C' c))
      (full : nextA C C' A B = Finset.univ ∨ nextB C C' A B = Finset.univ) : Winning C A B
  | later {C C' A B} (h : ∀ c, Step (C c) (C' c))
      (rest : Winning C' (nextA C C' A B) (nextB C C' A B)) : Winning C A B

/-- One round: what an unseen robber can do. -/
lemma clean_step {C C' : Fin k → V n} {A B : Finset (Fin n)} {q : V n}
    (hC : ∀ c, ¬ Sees (C c) q) (hC' : ∀ c, ¬ Sees (C' c) q) (h : ¬ (q 0 ∈ B ∧ q 1 ∈ A)) :
    q 0 ∉ nextB C C' A B ∧ q 1 ∉ nextA C C' A B := by
  have key : ∀ (D : Fin k → V n), (∀ c, ¬ Sees (D c) q) → ∀ i, q i ∉ vals D i := by
    intro D hD i hi
    obtain ⟨c, -, hc⟩ := Finset.mem_image.1 hi
    exact hD c ((sees_iff _ _).2 ⟨i, hc⟩)
  constructor
  · simp only [nextB, Finset.mem_union, not_or]
    refine ⟨⟨key C hC 0, key C' hC' 0⟩, ?_⟩
    split_ifs with hsub
    · intro hB
      exact key C' hC' 1 (hsub (Finset.mem_compl.2 fun hA => h ⟨hB, hA⟩))
    · simp
  · simp only [nextA, Finset.mem_union, not_or]
    refine ⟨⟨key C hC 1, key C' hC' 1⟩, ?_⟩
    split_ifs with hsub
    · intro hA
      exact key C' hC' 0 (hsub (Finset.mem_compl.2 fun hB => h ⟨hB, hA⟩))
    · simp

/-- From a winning configuration there is a schedule that sees every walk whose start is not clean. -/
lemma Winning.schedule {C : Fin k → V n} {A B : Finset (Fin n)} (w : Winning C A B) :
    ∃ P : ℕ → Fin k → V n, P 0 = C ∧ IsSchedule P ∧
      ∀ r, IsWalk r → Unseen P r → ¬ (¬ (r 0 0 ∈ B ∧ r 0 1 ∈ A)) := by
  induction w with
  | @now C C' A B h full =>
    refine ⟨fun t => if t = 0 then C else C', rfl, ?_, fun r _ hun hcl => ?_⟩
    · intro t c
      rcases t with _ | t
      · simpa using h c
      · simp [Step]
    · have := clean_step (C := C) (C' := C') (q := r 0) (fun c => by simpa using (hun 0 c).1)
        (fun c => by simpa using (hun 0 c).2) hcl
      rcases full with hf | hf
      · exact this.2 (by rw [hf]; exact Finset.mem_univ _)
      · exact this.1 (by rw [hf]; exact Finset.mem_univ _)
  | @later C C' A B h _ ih =>
    obtain ⟨P, h0, hP, hwin⟩ := ih
    refine ⟨fun t => Nat.casesOn t C P, rfl, ?_, fun r hr hun hcl => ?_⟩
    · intro t c
      rcases t with _ | t
      · show Step (C c) (P 0 c)
        rw [h0]; exact h c
      · exact hP t c
    · have hC' : ∀ c, ¬ Sees (C' c) (r 0) := fun c => by
        have := (hun 0 c).2
        change ¬ Sees (P 0 c) (r 0) at this
        rwa [h0] at this
      have hs := clean_step (C := C) (C' := C') (q := r 0) (fun c => (hun 0 c).1) hC' hcl
      refine hwin (fun t => r (t + 1)) (fun t => hr (t + 1)) (fun t c => (hun (t + 1) c)) ?_
      rintro ⟨hB, hA⟩
      rcases step_agree (hr 0) with e | e
      · exact hs.1 (by rw [e]; exact hB)
      · exact hs.2 (by rw [e]; exact hA)

/-! #### The strategy -/

/-- A cop at column `x`, row `y` (third coordinate 0). -/
def pos (hn : 0 < n) (x y : Fin n) : V n := ![x, y, ⟨0, hn⟩]

lemma step_x (hn : 0 < n) (x x' y : Fin n) : Step (pos hn x y) (pos hn x' y) :=
  step_of_eq_off 0 fun j hj => by fin_cases j <;> simp [pos] at hj ⊢

lemma step_y (hn : 0 < n) (x y y' : Fin n) : Step (pos hn x y) (pos hn x y') :=
  step_of_eq_off 1 fun j hj => by fin_cases j <;> simp [pos] at hj ⊢

lemma vals_x (hn : 0 < n) (x y : Fin k → Fin n) :
    vals (fun c => pos hn (x c) (y c)) 0 = Finset.univ.image x := by
  simp [vals, pos]

lemma vals_y (hn : 0 < n) (x y : Fin k → Fin n) :
    vals (fun c => pos hn (x c) (y c)) 1 = Finset.univ.image y := by
  simp [vals, pos]

/-- A list of `k` values that covers a set of at most `k` elements. -/
lemma exists_cover (hn : 0 < n) (s : Finset (Fin n)) (h : s.card ≤ k) :
    ∃ f : Fin k → Fin n, s ⊆ Finset.univ.image f := by
  refine ⟨fun i => if hi : i.val < s.card then (s.equivFin.symm ⟨i.val, hi⟩).1 else ⟨0, hn⟩,
    fun v hv => ?_⟩
  have hlt : (s.equivFin ⟨v, hv⟩).val < s.card := (s.equivFin ⟨v, hv⟩).2
  refine Finset.mem_image.2 ⟨⟨(s.equivFin ⟨v, hv⟩).val, hlt.trans_le h⟩, Finset.mem_univ _, ?_⟩
  simp [hlt]

lemma nextA_mono {C C' : Fin k → V n} {A B A' B' : Finset (Fin n)} (hA : A ⊆ A') (hB : B ⊆ B') :
    nextA C C' A B ⊆ nextA C C' A' B' := by
  unfold nextA
  refine Finset.union_subset_union subset_rfl ?_
  split_ifs with h1 h2
  · exact hA
  · exact absurd ((Finset.compl_subset_compl.2 hB).trans h1) h2
  · exact Finset.empty_subset _
  · exact subset_rfl

lemma nextB_mono {C C' : Fin k → V n} {A B A' B' : Finset (Fin n)} (hA : A ⊆ A') (hB : B ⊆ B') :
    nextB C C' A B ⊆ nextB C C' A' B' := by
  unfold nextB
  refine Finset.union_subset_union subset_rfl ?_
  split_ifs with h1 h2
  · exact hB
  · exact absurd ((Finset.compl_subset_compl.2 hA).trans h1) h2
  · exact Finset.empty_subset _
  · exact subset_rfl

/-- Larger clean sets only help. -/
lemma Winning.mono {C : Fin k → V n} {A B : Finset (Fin n)} (w : Winning C A B) :
    ∀ {A' B'}, A ⊆ A' → B ⊆ B' → Winning C A' B' := by
  induction w with
  | @now C C' A B h full =>
    intro A' B' hA hB
    refine .now h (full.imp (fun e => ?_) fun e => ?_)
    · exact Finset.univ_subset_iff.1 (e ▸ nextA_mono hA hB)
    · exact Finset.univ_subset_iff.1 (e ▸ nextB_mono hA hB)
  | @later C C' A B h _ ih =>
    intro A' B' hA hB
    exact .later h (ih (nextA_mono hA hB) (nextB_mono hA hB))

/-- The main phase: the cops stand on distinct columns `x` and distinct rows `y`, there are `2k` clean
rows containing theirs and at least `k` clean columns containing theirs. -/
lemma winning_main (hn : 0 < n) (h2k : 2 * k < n) (h3k : n < 3 * k) :
    ∀ (m : ℕ) (x y : Fin k → Fin n) (A B : Finset (Fin n)), n - B.card = m →
      Function.Injective x → Function.Injective y → (∀ c, x c ∈ B) → (∀ c, y c ∈ A) →
      A.card = 2 * k → Winning (fun c => pos hn (x c) (y c)) A B := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro x y A B hm hx hy hxB hyA hA
    obtain ⟨l, hl⟩ : ∃ l, l = n - 2 * k := ⟨_, rfl⟩
    have hl0 : 0 < l := by omega
    have hlk : l < k := by omega
    have hAc : Aᶜ.card = l := by rw [Finset.card_compl, Fintype.card_fin]; omega
    have hBn : B.card ≤ n := by simpa using B.card_le_univ
    have hBc : Bᶜ.card = n - B.card := by rw [Finset.card_compl, Fintype.card_fin]
    let a : Fin l ↪o Fin n := Aᶜ.orderEmbOfFin hAc
    have ha : ∀ i, a i ∉ A := fun i => Finset.mem_compl.1 (Aᶜ.orderEmbOfFin_mem hAc i)
    have haimg : ∀ v ∉ A, ∃ i, a i = v := by
      intro v hv
      have : v ∈ Set.range a := by
        rw [Finset.range_orderEmbOfFin]; simpa using hv
      exact this
    by_cases hwin : n ≤ B.card + (k - l)
    · -- the `k - l` remaining cops can see all dirty columns
      obtain ⟨f, hf⟩ := exists_cover (k := k - l) hn Bᶜ (by omega)
      let x' : Fin k → Fin n := fun c => if h : c.val < l then x c else f ⟨c.val - l, by omega⟩
      let y' : Fin k → Fin n := fun c => if h : c.val < l then a ⟨c.val, h⟩ else y c
      refine .now (C' := fun c => pos hn (x' c) (y' c)) (fun c => ?_) (Or.inr ?_)
      · by_cases h : c.val < l
        · have : x' c = x c := by simp [x', h]
          rw [this]; exact step_y hn _ _ _
        · have : y' c = y c := by simp [y', h]
          rw [this]; exact step_x hn _ _ _
      · have hsub : Aᶜ ⊆ vals (fun c => pos hn (x' c) (y' c)) 1 := by
          intro v hv
          obtain ⟨i, hi⟩ := haimg v (Finset.mem_compl.1 hv)
          rw [vals_y]
          refine Finset.mem_image.2 ⟨⟨i.val, by omega⟩, Finset.mem_univ _, ?_⟩
          simp [y', i.isLt, hi]
        refine Finset.eq_univ_iff_forall.2 fun v => ?_
        unfold nextB
        rw [if_pos hsub]
        by_cases hv : v ∈ B
        · exact Finset.mem_union_right _ hv
        · refine Finset.mem_union_left _ (Finset.mem_union_right _ ?_)
          obtain ⟨i, -, hi⟩ := Finset.mem_image.1 (hf (Finset.mem_compl.2 hv))
          rw [vals_x]
          have hi' := i.isLt
          refine Finset.mem_image.2 ⟨⟨i.val + l, by omega⟩, Finset.mem_univ _, ?_⟩
          have : ¬ i.val + l < l := by omega
          simp [x', this, hi]
    · -- two rounds enlarge the set of clean columns
      obtain ⟨T, hTsub, hT⟩ := Finset.exists_subset_card_eq (show k - l ≤ Bᶜ.card by omega)
      let b : Fin (k - l) ↪o Fin n := T.orderEmbOfFin hT
      have hb : ∀ i, b i ∉ B := fun i =>
        Finset.mem_compl.1 (hTsub (T.orderEmbOfFin_mem hT i))
      have hbimg : ∀ v ∈ T, ∃ i, b i = v := by
        intro v hv
        have : v ∈ Set.range b := by
          rw [Finset.range_orderEmbOfFin]; simpa using hv
        exact this
      let x' : Fin k → Fin n := fun c => if h : c.val < l then x c else b ⟨c.val - l, by omega⟩
      let y' : Fin k → Fin n := fun c => if h : c.val < l then a ⟨c.val, h⟩ else y c
      have hx' : Function.Injective x' := by
        intro c d h
        simp only [x'] at h
        split_ifs at h with hc hd hd
        · exact hx h
        · exact absurd (h ▸ hxB c) (hb _)
        · exact absurd (h.symm ▸ hxB d) (hb _)
        · have := Fin.val_eq_of_eq (b.injective h)
          simp only at this
          exact Fin.ext (by omega)
      have hy' : Function.Injective y' := by
        intro c d h
        simp only [y'] at h
        split_ifs at h with hc hd hd
        · have := Fin.val_eq_of_eq (a.injective h)
          exact Fin.ext this
        · exact absurd (h.symm ▸ hyA d) (ha _)
        · exact absurd (h ▸ hyA c) (ha _)
        · exact hy h
      let Y : Finset (Fin n) := Finset.univ.image y
      let A1 : Finset (Fin n) := Y ∪ Aᶜ
      let B1 : Finset (Fin n) := B ∪ T
      have hY : Y.card = k := by
        simp only [Y]
        rw [Finset.card_image_of_injective _ hy, Finset.card_univ, Fintype.card_fin]
      have hA1 : A1.card = n - k := by
        have hd : Disjoint Y Aᶜ := by
          rw [Finset.disjoint_left]
          intro v hv
          obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hv
          simpa using hyA c
        simp only [A1]
        rw [Finset.card_union_of_disjoint hd]; omega
      have hB1 : B1.card = B.card + (k - l) := by
        have hd : Disjoint B T := by
          rw [Finset.disjoint_left]
          intro v hv hvT
          exact Finset.mem_compl.1 (hTsub hvT) hv
        simp only [B1]
        rw [Finset.card_union_of_disjoint hd, hT]
      have hx'B : ∀ c, x' c ∈ B1 := by
        intro c
        simp only [x', B1]
        split_ifs
        · exact Finset.mem_union_left _ (hxB c)
        · exact Finset.mem_union_right _ (T.orderEmbOfFin_mem hT _)
      have hy'A : ∀ c, y' c ∈ A1 := by
        intro c
        simp only [y', A1]
        split_ifs
        · exact Finset.mem_union_right _ (Aᶜ.orderEmbOfFin_mem hAc _)
        · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))
      have hA1c : A1ᶜ.card = k := by rw [Finset.card_compl, Fintype.card_fin]; omega
      let z : Fin k ↪o Fin n := A1ᶜ.orderEmbOfFin hA1c
      have hz : ∀ c, z c ∉ A1 := fun c => Finset.mem_compl.1 (A1ᶜ.orderEmbOfFin_mem hA1c c)
      have hzimg : A1ᶜ ⊆ Finset.univ.image z := by
        intro v hv
        have : v ∈ Set.range z := by
          rw [Finset.range_orderEmbOfFin]; simpa only [Finset.mem_coe] using hv
        obtain ⟨c, hc⟩ := this
        exact Finset.mem_image.2 ⟨c, Finset.mem_univ _, hc⟩
      -- round 1
      refine .later (C' := fun c => pos hn (x' c) (y' c)) (fun c => ?_) ?_
      · by_cases h : c.val < l
        · have : x' c = x c := by simp [x', h]
          rw [this]; exact step_y hn _ _ _
        · have : y' c = y c := by simp [y', h]
          rw [this]; exact step_x hn _ _ _
      have hsubA : Aᶜ ⊆ vals (fun c => pos hn (x' c) (y' c)) 1 := by
        intro v hv
        obtain ⟨i, hi⟩ := haimg v (Finset.mem_compl.1 hv)
        rw [vals_y]
        refine Finset.mem_image.2 ⟨⟨i.val, by omega⟩, Finset.mem_univ _, ?_⟩
        simp [y', i.isLt, hi]
      have r1A : A1 ⊆ nextA (fun c => pos hn (x c) (y c)) (fun c => pos hn (x' c) (y' c)) A B := by
        unfold nextA
        refine Finset.union_subset (fun v hv => ?_) (fun v hv => ?_)
        · exact Finset.mem_union_left _ (Finset.mem_union_left _ (by rw [vals_y]; exact hv))
        · exact Finset.mem_union_left _ (Finset.mem_union_right _ (hsubA hv))
      have r1B : B1 ⊆ nextB (fun c => pos hn (x c) (y c)) (fun c => pos hn (x' c) (y' c)) A B := by
        unfold nextB
        rw [if_pos hsubA]
        refine Finset.union_subset Finset.subset_union_right (fun v hv => ?_)
        refine Finset.mem_union_left _ (Finset.mem_union_right _ ?_)
        obtain ⟨i, hi⟩ := hbimg v hv
        rw [vals_x]
        have hi' := i.isLt
        refine Finset.mem_image.2 ⟨⟨i.val + l, by omega⟩, Finset.mem_univ _, ?_⟩
        have : ¬ i.val + l < l := by omega
        simp [x', this, hi]
      refine Winning.mono ?_ r1A r1B
      -- round 2
      refine .later (C' := fun c => pos hn (x' c) (z c)) (fun c => step_y hn _ _ _) ?_
      have hsub2 : A1ᶜ ⊆ vals (fun c => pos hn (x' c) (z c)) 1 := by
        rw [vals_y]; exact hzimg
      let A2 : Finset (Fin n) := A1ᶜ ∪ Finset.univ.image y'
      have hA2 : A2.card = 2 * k := by
        have hd : Disjoint A1ᶜ (Finset.univ.image y') := by
          rw [Finset.disjoint_left]
          intro v hv hv'
          obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hv'
          exact Finset.mem_compl.1 hv (hy'A c)
        simp only [A2]
        rw [Finset.card_union_of_disjoint hd, hA1c, Finset.card_image_of_injective _ hy',
          Finset.card_univ, Fintype.card_fin]
        omega
      have r2A : A2 ⊆ nextA (fun c => pos hn (x' c) (y' c)) (fun c => pos hn (x' c) (z c)) A1 B1 := by
        unfold nextA
        refine Finset.union_subset (fun v hv => ?_) (fun v hv => ?_)
        · exact Finset.mem_union_left _ (Finset.mem_union_right _ (hsub2 hv))
        · exact Finset.mem_union_left _ (Finset.mem_union_left _ (by rw [vals_y]; exact hv))
      have r2B : B1 ⊆ nextB (fun c => pos hn (x' c) (y' c)) (fun c => pos hn (x' c) (z c)) A1 B1 := by
        unfold nextB
        rw [if_pos hsub2]
        exact Finset.subset_union_right
      refine Winning.mono ?_ r2A r2B
      refine ih (n - B1.card) (by omega) x' z A2 B1 rfl hx' z.injective hx'B (fun c => ?_) hA2
      exact Finset.mem_union_left _ (A1ᶜ.orderEmbOfFin_mem hA1c c)

theorem scheduleWins_upper (hn : 0 < n) : ScheduleWins n (n / 3 + 1) := by
  obtain ⟨k, hk⟩ : ∃ k, k = n / 3 + 1 := ⟨_, rfl⟩
  rw [← hk]
  have hkn : k ≤ n := by omega
  let d : Fin k → Fin n := Fin.castLE hkn
  have hd : Function.Injective d := Fin.castLE_injective hkn
  have key : Winning (fun c => pos hn (d c) (d c)) ∅ ∅ := by
    by_cases h2 : n ≤ 2 * k
    · obtain ⟨f, hf⟩ := exists_cover (k := k) hn (Finset.univ.image d)ᶜ (by
        rw [Finset.card_compl, Finset.card_image_of_injective _ hd]
        simp; omega)
      refine .now (C' := fun c => pos hn (f c) (d c)) (fun c => step_x hn _ _ _) (Or.inr ?_)
      refine Finset.eq_univ_iff_forall.2 fun v => ?_
      unfold nextB
      refine Finset.mem_union_left _ ?_
      rw [vals_x, vals_x, Finset.mem_union]
      by_cases hv : v ∈ Finset.univ.image d
      · exact Or.inl hv
      · exact Or.inr (hf (Finset.mem_compl.2 hv))
    · let e : Fin k → Fin n := fun c => ⟨k + c.val, by omega⟩
      have he : Function.Injective e := fun a b h => by
        have := Fin.val_eq_of_eq h
        exact Fin.ext (by simpa [e] using this)
      refine .later (C' := fun c => pos hn (d c) (e c)) (fun c => step_y hn _ _ _) ?_
      let A : Finset (Fin n) := Finset.univ.image d ∪ Finset.univ.image e
      let B : Finset (Fin n) := Finset.univ.image d
      have hA : A.card = 2 * k := by
        have hdis : Disjoint (Finset.univ.image d) (Finset.univ.image e) := by
          rw [Finset.disjoint_left]
          intro v hv hv'
          obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hv
          obtain ⟨b, -, h⟩ := Finset.mem_image.1 hv'
          have := Fin.val_eq_of_eq h
          simp [d, e] at this
          omega
        simp only [A]
        rw [Finset.card_union_of_disjoint hdis, Finset.card_image_of_injective _ hd,
          Finset.card_image_of_injective _ he, Finset.card_univ, Fintype.card_fin]
        omega
      have rA : A ⊆ nextA (fun c => pos hn (d c) (d c)) (fun c => pos hn (d c) (e c)) ∅ ∅ := by
        unfold nextA
        rw [vals_y, vals_y]
        exact Finset.subset_union_left
      have rB : B ⊆ nextB (fun c => pos hn (d c) (d c)) (fun c => pos hn (d c) (e c)) ∅ ∅ := by
        unfold nextB
        rw [vals_x, vals_x]
        exact Finset.subset_union_left.trans Finset.subset_union_left
      refine Winning.mono ?_ rA rB
      exact winning_main hn (by omega) (by omega) _ d e A B rfl hd he
        (fun c => Finset.mem_image_of_mem _ (Finset.mem_univ _))
        (fun c => Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ _))) hA
  obtain ⟨P, -, hP, hwin⟩ := key.schedule
  exact ⟨P, hP, fun r hr hun => hwin r hr hun (by simp)⟩

end Upper

/-! ### The theorem -/

/-- `k` cops are not enough when `3k ≤ n`. -/
theorem not_copsWin_of_le (hn0 : 0 < n) (hn : 3 * k ≤ n) : ¬ CopsWin n k :=
  fun h => not_scheduleWins_of_le hn0 hn (copsWin_iff_scheduleWins.1 h)

/-- `n / 3 + 1` cops are enough. -/
theorem copsWin_upper (hn : 0 < n) : CopsWin n (n / 3 + 1) :=
  copsWin_iff_scheduleWins.2 (scheduleWins_upper hn)

/-- `c'_2(H(3,n)) = ⌊n/3⌋ + 1 = ⌈(n+1)/3⌉` for every `n ≥ 1`. -/
theorem seeNumber_eq (hn : 0 < n) : seeNumber n = n / 3 + 1 := by
  have hmem : (n / 3 + 1) ∈ {k | CopsWin n k} := copsWin_upper hn
  refine le_antisymm (Nat.sInf_le hmem) (le_csInf ⟨_, hmem⟩ fun k hk => ?_)
  by_contra h
  exact not_copsWin_of_le hn (by omega) hk

end CopsHamming

#print axioms CopsHamming.seeNumber_eq
#print axioms CopsHamming.not_copsWin_of_le
#print axioms CopsHamming.copsWin_iff_scheduleWins
