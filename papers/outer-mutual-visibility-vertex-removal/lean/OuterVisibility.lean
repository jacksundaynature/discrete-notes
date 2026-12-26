import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic

/-!
# Removing a vertex can raise the outer mutual-visibility number from 5 to any value

A set `S` of vertices of a graph is an outer mutual-visibility set if every vertex of `S` is joined to every vertex of the graph
by a shortest path without interior vertices in `S`; `muO G` is the largest size of such a set.

`Gr k L` is a path with `k` vertices (the spine) with a path with `L` edges (a leg) attached to each of its vertices, where the far
ends of all legs are identified to one vertex, `none`. The vertex `some (i, p)` lies on the leg `i` at distance `p` from the spine.

- `muO_Gr`: `muO (Gr k L) = 5` if `L ≥ 4` is even and `6 ≤ k ≤ 2 L + 3`.
- `muO_comb`: without the vertex `none` the number is `k`.
- `no_bound`, `problem_6_1`: so `muO (G - x)` is not bounded by a function of `muO G`.
-/

namespace OuterVisibility

open Finset SimpleGraph

/-! ## Definitions -/

/-- Every `s ∈ S` is joined to every vertex `t` by a shortest path without interior vertices in `S`. -/
def IsOuterVisible {V : Type*} (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ s ∈ S, ∀ t, ∃ p : G.Walk s t, p.length = G.dist s t ∧ ∀ v ∈ p.support, v ∈ S → v = s ∨ v = t

/-- The outer mutual-visibility number. -/
noncomputable def muO {V : Type*} (G : SimpleGraph V) : ℕ := sSup {n | ∃ S : Finset V, IsOuterVisible G S ∧ S.card = n}

theorem muO_eq {V : Type*} {G : SimpleGraph V} {n : ℕ} (h1 : ∃ S : Finset V, IsOuterVisible G S ∧ S.card = n)
    (h2 : ∀ S : Finset V, IsOuterVisible G S → S.card ≤ n) : muO G = n := by
  have hb : ∀ m ∈ {n | ∃ S : Finset V, IsOuterVisible G S ∧ S.card = n}, m ≤ n := by
    rintro _ ⟨S, hS, rfl⟩; exact h2 S hS
  exact le_antisymm (csSup_le ⟨n, h1⟩ hb) (le_csSup ⟨n, hb⟩ h1)

/-- The adjacency of `Gr k L`. -/
def Ad (k L : ℕ) : Option (Fin k × Fin L) → Option (Fin k × Fin L) → Prop
  | none, none => False
  | none, some b => b.2.1 + 1 = L
  | some a, none => a.2.1 + 1 = L
  | some a, some b => (a.1.1 = b.1.1 ∧ (a.2.1 + 1 = b.2.1 ∨ b.2.1 + 1 = a.2.1)) ∨
      (a.2.1 = 0 ∧ b.2.1 = 0 ∧ (a.1.1 + 1 = b.1.1 ∨ b.1.1 + 1 = a.1.1))

def Gr (k L : ℕ) : SimpleGraph (Option (Fin k × Fin L)) where
  Adj := Ad k L
  symm := ⟨by
    rintro (_ | a) (_ | b) h
    · exact h
    · exact h
    · exact h
    · simp only [Ad] at h ⊢; omega⟩
  loopless := ⟨by
    rintro (_ | a) h
    · exact h
    · simp only [Ad] at h; omega⟩

theorem Gr_adj {k L : ℕ} {a b : Fin k × Fin L} : (Gr k L).Adj (some a) (some b) ↔
    (a.1.1 = b.1.1 ∧ (a.2.1 + 1 = b.2.1 ∨ b.2.1 + 1 = a.2.1)) ∨
      (a.2.1 = 0 ∧ b.2.1 = 0 ∧ (a.1.1 + 1 = b.1.1 ∨ b.1.1 + 1 = a.1.1)) := Iff.rfl

/-! ## Distances and the last step of a shortest path -/

section

variable {V : Type*} {G : SimpleGraph V} {f : V → ℕ} {s : V}

theorem le_walk (hf : ∀ u v, G.Adj u v → f v ≤ f u + 1) {u v : V} (p : G.Walk u v) : f v ≤ f u + p.length := by
  induction p with
  | nil => simp
  | cons h p ih => have := hf _ _ h; rw [Walk.length_cons]; omega

/-- If `f` changes by at most `1` along edges, `f s = 0`, and every other vertex has a neighbour with a smaller value that is not in
`S \ {s}`, then `f` is the distance from `s`, and `s` sees every vertex. -/
theorem sees (S : Finset V) (hf : ∀ u v, G.Adj u v → f v ≤ f u + 1) (h0 : f s = 0)
    (hz : ∀ t, t ≠ s → ∃ z, G.Adj z t ∧ f z + 1 = f t ∧ (z ∈ S → z = s)) (t : V) :
    G.dist s t = f t ∧ ∃ p : G.Walk s t, p.length = G.dist s t ∧ ∀ v ∈ p.support, v ∈ S → v = s ∨ v = t := by
  have key : ∀ n t, f t = n → ∃ p : G.Walk s t, p.length = n ∧ ∀ v ∈ p.support, v ∈ S → v = s ∨ v = t := by
    intro n
    induction n with
    | zero =>
      intro t ht
      by_cases hts : t = s
      · subst hts; exact ⟨Walk.nil, rfl, by simp⟩
      · obtain ⟨z, _, h, _⟩ := hz t hts; omega
    | succ n ih =>
      intro t ht
      have hts : t ≠ s := by rintro rfl; omega
      obtain ⟨z, hadj, h, hS⟩ := hz t hts
      obtain ⟨p, hp, hpS⟩ := ih z (by omega)
      refine ⟨p.concat hadj, by rw [Walk.length_concat, hp], fun v hv hvS => ?_⟩
      rw [Walk.support_concat, List.mem_append, List.mem_singleton] at hv
      rcases hv with hv | hv
      · rcases hpS v hv hvS with h | h
        · exact Or.inl h
        · exact Or.inl (h.trans (hS (h ▸ hvS)))
      · exact Or.inr hv
  obtain ⟨p, hp, hpS⟩ := key _ t rfl
  have hd : G.dist s t = f t := by
    apply le_antisymm (hp ▸ dist_le p)
    obtain ⟨q, hq⟩ := (Walk.reachable p).exists_walk_length_eq_dist
    have := le_walk hf q
    omega
  exact ⟨hd, p, hp.trans hd.symm, hpS⟩

/-- If `s` sees `t`, some neighbour of `t` that is closer to `s` is not in `S \ {s}`. -/
theorem last_step {S : Finset V} (hf : ∀ u v, G.Adj u v → f v ≤ f u + 1) (h0 : f s = 0) {t : V} (hd : G.dist s t = f t)
    (hts : t ≠ s) (h : ∃ p : G.Walk s t, p.length = G.dist s t ∧ ∀ v ∈ p.support, v ∈ S → v = s ∨ v = t) :
    ∃ z, G.Adj z t ∧ f z + 1 = f t ∧ (z ∈ S → z = s) := by
  obtain ⟨p, hp, hpS⟩ := h
  obtain ⟨q, hq⟩ : ∃ q, q = p.reverse := ⟨_, rfl⟩
  have hql : q.length = f t := by rw [hq, Walk.length_reverse, hp, hd]
  have hqS : ∀ v ∈ q.support, v ∈ S → v = s ∨ v = t := fun v hv => hpS v (by
    rw [hq, Walk.support_reverse, List.mem_reverse] at hv; exact hv)
  clear hq hp hpS
  cases q with
  | nil => exact (hts rfl).elim
  | @cons _ z _ hadj q =>
    rw [Walk.length_cons] at hql
    have h1 := le_walk hf q.reverse
    rw [Walk.length_reverse] at h1
    have h2 := hf _ _ hadj.symm
    refine ⟨z, hadj.symm, by omega, fun hzS => ?_⟩
    refine (hqS z ?_ hzS).resolve_right hadj.ne'
    rw [Walk.support_cons]
    exact List.mem_cons_of_mem _ q.start_mem_support

end

/-! ## The graph `Gr k L` -/

section

variable {k L : ℕ}

/-- The distance from `(i, p)` in `Gr k L`. -/
def F (L i p : ℕ) : Option (Fin k × Fin L) → ℕ
  | none => L - p
  | some b => if i = b.1.1 then (p - b.2.1) + (b.2.1 - p) else
      min (p + b.2.1 + ((i - b.1.1) + (b.1.1 - i))) (2 * L - p - b.2.1)

theorem F_lip {i p : ℕ} (hp : p < L) (u v : Option (Fin k × Fin L)) (h : (Gr k L).Adj u v) : F L i p v ≤ F L i p u + 1 := by
  change Ad k L u v at h
  rcases u with _ | ⟨⟨j, hj⟩, ⟨q, hq⟩⟩ <;> rcases v with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩ <;> simp only [Ad, F] at h ⊢ <;>
    (try split_ifs) <;> omega

theorem F_self {i p : ℕ} (hi : i < k) (hp : p < L) : F L i p (some (⟨i, hi⟩, ⟨p, hp⟩)) = 0 := by simp [F]

/-- The next vertex on a shortest path, for a set `S` given by the predicate `T`. The condition `hT` says that on each other leg one of
the two directions is possible. -/
theorem F_step {i p : ℕ} (hi : i < k) (hp : p < L) (T : ℕ → ℕ → Prop) (hsame : ∀ q, T i q → q = p) (h0 : ∀ j, ¬ T j 0)
    (hT : ∀ j q, j < k → q < L → j ≠ i → (p + q + ((i - j) + (j - i)) ≤ 2 * L - p - q ∧ (1 ≤ q → ¬ T j (q - 1))) ∨
      (2 * L - p - q ≤ p + q + ((i - j) + (j - i)) ∧ ¬ T j (q + 1)))
    (t : Option (Fin k × Fin L)) (ht : t ≠ some (⟨i, hi⟩, ⟨p, hp⟩)) :
    ∃ z, (Gr k L).Adj z t ∧ F L i p z + 1 = F L i p t ∧
      (∀ b, z = some b → T b.1.1 b.2.1 → z = some (⟨i, hi⟩, ⟨p, hp⟩)) := by
  rcases t with _ | ⟨⟨j, hj⟩, ⟨q, hq⟩⟩
  · refine ⟨some (⟨i, hi⟩, ⟨L - 1, by omega⟩), ?_, ?_, ?_⟩
    · change L - 1 + 1 = L; omega
    · simp only [F, if_true]; omega
    · rintro _ ⟨⟩ h
      have := hsame _ h
      simp only at this
      simp [this]
  · by_cases hij : j = i
    · subst hij
      have hqp : q ≠ p := by rintro rfl; exact ht rfl
      rcases lt_or_gt_of_ne hqp with h | h
      · refine ⟨some (⟨j, hj⟩, ⟨q + 1, by omega⟩), ?_, ?_, ?_⟩
        · refine Gr_adj.2 ?_; dsimp only; omega
        · simp only [F, if_true]; omega
        · rintro _ ⟨⟩ h
          have := hsame _ h
          simp only at this
          simp [this]
      · refine ⟨some (⟨j, hj⟩, ⟨q - 1, by omega⟩), ?_, ?_, ?_⟩
        · refine Gr_adj.2 ?_; dsimp only; omega
        · simp only [F, if_true]; omega
        · rintro _ ⟨⟩ h
          have := hsame _ h
          simp only at this
          simp [this]
    · rcases hT j q hj hq hij with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · rcases Nat.eq_zero_or_pos q with rfl | hq0
        · rcases lt_or_gt_of_ne hij with h | h
          · refine ⟨some (⟨j + 1, by omega⟩, ⟨0, hq⟩), ?_, ?_, ?_⟩
            · refine Gr_adj.2 ?_; dsimp only; omega
            · simp only [F]; split_ifs <;> omega
            · rintro _ ⟨⟩ h; exact (h0 _ h).elim
          · refine ⟨some (⟨j - 1, by omega⟩, ⟨0, hq⟩), ?_, ?_, ?_⟩
            · refine Gr_adj.2 ?_; dsimp only; omega
            · simp only [F]; split_ifs <;> omega
            · rintro _ ⟨⟩ h; exact (h0 _ h).elim
        · refine ⟨some (⟨j, hj⟩, ⟨q - 1, by omega⟩), ?_, ?_, ?_⟩
          · refine Gr_adj.2 ?_; dsimp only; omega
          · simp only [F]; split_ifs <;> omega
          · rintro _ ⟨⟩ h; exact (h2 hq0 h).elim
      · by_cases hqL : q + 1 = L
        · refine ⟨none, hqL, ?_, by rintro _ ⟨⟩⟩
          simp only [F]; split_ifs <;> omega
        · refine ⟨some (⟨j, hj⟩, ⟨q + 1, by omega⟩), ?_, ?_, ?_⟩
          · refine Gr_adj.2 ?_; dsimp only; omega
          · simp only [F]; split_ifs <;> omega
          · rintro _ ⟨⟩ h; exact (h2 h).elim

theorem dist_Gr {i p : ℕ} (hi : i < k) (hp : p < L) (t : Option (Fin k × Fin L)) :
    (Gr k L).dist (some (⟨i, hi⟩, ⟨p, hp⟩)) t = F L i p t := by
  refine (sees (G := Gr k L) ∅ (F_lip hp) (F_self hi hp) (fun t ht => ?_) t).1
  obtain ⟨z, h1, h2, -⟩ := F_step hi hp (fun _ _ => False) (fun _ h => h.elim) (fun _ h => h) (fun j q _ _ _ => by
    simp only [not_false_iff, implies_true, and_true]; omega) t ht
  exact ⟨z, h1, h2, by simp⟩

theorem connected_Gr (hk : 0 < k) (hL : 0 < L) : (Gr k L).Connected := by
  have h : ∀ t, (Gr k L).Reachable (some (⟨0, hk⟩, ⟨0, hL⟩)) t := fun t => by
    obtain ⟨-, p, -⟩ := sees (G := Gr k L) ∅ (F_lip hL) (F_self hk hL) (fun t ht => by
      obtain ⟨z, h1, h2, -⟩ := F_step hk hL (fun _ _ => False) (fun _ h => h.elim) (fun _ h => h) (fun j q _ _ _ => by
        simp only [not_false_iff, implies_true, and_true]; omega) t ht
      exact ⟨z, h1, h2, by simp⟩) t
    exact p.reachable
  have : Nonempty (Option (Fin k × Fin L)) := ⟨none⟩
  exact ⟨fun u v => (h u).symm.trans (h v)⟩

variable {S : Finset (Option (Fin k × Fin L))}

/-- The last step of a shortest path from `(i, p) ∈ S` to `t`. -/
theorem step_Gr (hS : IsOuterVisible (Gr k L) S) {i p : ℕ} {hi : i < k} {hp : p < L} (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S)
    (t : Option (Fin k × Fin L)) (ht : t ≠ some (⟨i, hi⟩, ⟨p, hp⟩)) :
    ∃ z, Ad k L z t ∧ F L i p z + 1 = F L i p t ∧ (z ∈ S → z = some (⟨i, hi⟩, ⟨p, hp⟩)) :=
  last_step (G := Gr k L) (F_lip hp) (F_self hi hp) (dist_Gr hi hp t) ht (hS _ hs t)

/-- (a) -/
theorem none_notMem (hk : 6 ≤ k) (hS : IsOuterVisible (Gr k L) S) {i p : ℕ} {hi : i < k} {hp : p < L}
    (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S) : none ∉ S := by
  intro hx
  obtain ⟨j, hj, hij⟩ : ∃ j, j < k ∧ (j + 3 ≤ i ∨ i + 3 ≤ j) := by
    by_cases h : 3 ≤ i
    · exact ⟨i - 3, by omega, by omega⟩
    · exact ⟨i + 3, by omega, by omega⟩
  obtain ⟨z, h1, h2, h3⟩ := step_Gr hS hs (some (⟨j, hj⟩, ⟨L - 1, by omega⟩)) (by simp; omega)
  rcases z with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩
  · exact absurd (h3 hx) (by simp)
  · simp only [Ad, F] at h1 h2
    split_ifs at h2 <;> omega

/-- (b) -/
theorem leg_inj (hS : IsOuterVisible (Gr k L) S) {i p q : ℕ} {hi : i < k} {hp : p < L} {hq : q < L}
    (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S) (ht : some (⟨i, hi⟩, ⟨q, hq⟩) ∈ S) : ¬ p < q := by
  intro hpq
  have hne : ∀ z, z = some (⟨i, hi⟩, ⟨q, hq⟩) → (z ∈ S → z = some (⟨i, hi⟩, ⟨p, hp⟩)) → False := by
    rintro _ rfl h
    have := h ht
    simp at this; omega
  by_cases hqL : q + 1 = L
  · obtain ⟨z, h1, h2, h3⟩ := step_Gr hS hs none (by simp)
    rcases z with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩
    · exact h1
    · simp only [Ad, F] at h1 h2
      by_cases hj : i = j'
      · refine hne _ ?_ h3
        simp; omega
      · rw [if_neg hj] at h2; omega
  · obtain ⟨z, h1, h2, h3⟩ := step_Gr hS hs (some (⟨i, hi⟩, ⟨q + 1, by omega⟩)) (by simp; omega)
    rcases z with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩
    · simp only [Ad, F, if_true] at h1 h2; omega
    · simp only [Ad, F, if_true] at h1 h2
      by_cases hj : i = j' ∧ q' = q
      · refine hne _ ?_ h3
        simp; omega
      · split_ifs at h2 <;> omega

/-- The inequality (2). -/
theorem ineq_two (hS : IsOuterVisible (Gr k L) S) {i p j q : ℕ} {hi : i < k} {hp : p < L} {hj : j < k} {hq : q < L}
    (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S) (ht : some (⟨j, hj⟩, ⟨q, hq⟩) ∈ S) (hij : i ≠ j) :
    2 * L ≤ 2 * p + 2 * q + 2 + ((i - j) + (j - i)) := by
  by_cases hqL : q + 1 = L
  · omega
  obtain ⟨z, h1, h2, h3⟩ := step_Gr hS hs (some (⟨j, hj⟩, ⟨q + 1, by omega⟩)) (by simp; omega)
  rcases z with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩
  · simp only [Ad, F, if_neg hij] at h1 h2; omega
  · simp only [Ad, F, if_neg hij] at h1 h2
    by_cases hz : j' = j ∧ q' = q
    · obtain ⟨rfl, rfl⟩ := hz
      have := h3 ht
      simp at this; omega
    · split_ifs at h2 <;> omega

/-- The inequality (3), for `q ≥ 1`. -/
theorem ineq_three (hS : IsOuterVisible (Gr k L) S) {i p j q : ℕ} {hi : i < k} {hp : p < L} {hj : j < k} {hq : q < L}
    (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S) (ht : some (⟨j, hj⟩, ⟨q, hq⟩) ∈ S) (hij : i ≠ j) (hq0 : 1 ≤ q) :
    2 * p + 2 * q + ((i - j) + (j - i)) ≤ 2 * L + 2 := by
  obtain ⟨z, h1, h2, h3⟩ := step_Gr hS hs (some (⟨j, hj⟩, ⟨q - 1, by omega⟩)) (by simp; omega)
  rcases z with _ | ⟨⟨j', hj'⟩, ⟨q', hq'⟩⟩
  · simp only [Ad, F, if_neg hij] at h1 h2; omega
  · simp only [Ad, F, if_neg hij] at h1 h2
    by_cases hz : j' = j ∧ q' = q
    · obtain ⟨rfl, rfl⟩ := hz
      have := h3 ht
      simp at this; omega
    · split_ifs at h2 <;> omega

/-- The inequality (1). -/
theorem ineq_one (hkL : k ≤ 2 * L + 3) (hS : IsOuterVisible (Gr k L) S) {i p j q : ℕ} {hi : i < k} {hp : p < L} {hj : j < k}
    {hq : q < L} (hs : some (⟨i, hi⟩, ⟨p, hp⟩) ∈ S) (ht : some (⟨j, hj⟩, ⟨q, hq⟩) ∈ S) (hij : i < j) :
    2 * L ≤ 2 * p + 2 * q + 2 + (j - i) ∧ 2 * p + 2 * q + (j - i) ≤ 2 * L + 2 := by
  have h2 := ineq_two hS hs ht hij.ne
  refine ⟨by omega, ?_⟩
  rcases Nat.eq_zero_or_pos q with rfl | hq0
  · rcases Nat.eq_zero_or_pos p with rfl | hp0
    · omega
    · have := ineq_three hS ht hs hij.ne' hp0; omega
  · have := ineq_three hS hs ht hij.ne hq0; omega

/-- An outer mutual-visibility set of `Gr k L` has at most five elements. -/
theorem card_le_five (hL : Even L) (hk : 6 ≤ k) (hkL : k ≤ 2 * L + 3) (hS : IsOuterVisible (Gr k L) S) : S.card ≤ 5 := by
  by_contra hcard
  push Not at hcard
  -- the vertex `x` is not in `S`
  have hx : none ∉ S := by
    obtain ⟨v, hv, hvn⟩ := exists_mem_ne (by omega : 1 < S.card) none
    rcases v with _ | ⟨⟨i, hi⟩, ⟨p, hp⟩⟩
    · exact (hvn rfl).elim
    · exact none_notMem hk hS hv
  -- the legs that meet `S`
  let leg : Option (Fin k × Fin L) → ℕ := fun v => v.elim 0 fun b => b.1.1
  have hinj : Set.InjOn leg S := by
    rintro (_ | ⟨⟨i, hi⟩, ⟨p, hp⟩⟩) hu (_ | ⟨⟨j, hj⟩, ⟨q, hq⟩⟩) hv h
    · rfl
    · exact (hx hu).elim
    · exact (hx hv).elim
    · obtain rfl : i = j := h
      have h1 := leg_inj hS hu hv
      have h2 := leg_inj hS hv hu
      obtain rfl : p = q := by omega
      rfl
  let I := S.image leg
  have hI : 6 ≤ I.card := by rw [card_image_of_injOn hinj]; exact hcard
  let e := I.orderEmbOfCardLe hI
  have hmem : ∀ a : Fin 6, ∃ p, ∃ (hi : e a < k) (hp : p < L), some (⟨e a, hi⟩, ⟨p, hp⟩) ∈ S := by
    intro a
    obtain ⟨v, hv, hve⟩ := mem_image.1 (I.orderEmbOfCardLe_mem hI a)
    rcases v with _ | ⟨⟨i, hi⟩, ⟨p, hp⟩⟩
    · exact (hx hv).elim
    · have h1 : i = e a := hve
      subst h1
      exact ⟨p, hi, hp, hv⟩
  have hlt : ∀ a b : Fin 6, a < b → e a < e b := fun a b h => e.strictMono h
  obtain ⟨p1, hi1, hp1, h1⟩ := hmem 0
  obtain ⟨p2, hi2, hp2, h2⟩ := hmem 1
  obtain ⟨p5, hi5, hp5, h5⟩ := hmem 4
  obtain ⟨p6, hi6, hp6, h6⟩ := hmem 5
  have l12 := hlt 0 1 (by decide)
  have l23 := hlt 1 2 (by decide)
  have l34 := hlt 2 3 (by decide)
  have l45 := hlt 3 4 (by decide)
  have l56 := hlt 4 5 (by decide)
  have q12 := ineq_one hkL hS h1 h2 l12
  have q15 := ineq_one hkL hS h1 h5 (by omega)
  have q16 := ineq_one hkL hS h1 h6 (by omega)
  have q25 := ineq_one hkL hS h2 h5 (by omega)
  have q26 := ineq_one hkL hS h2 h6 (by omega)
  have q56 := ineq_one hkL hS h5 h6 l56
  obtain ⟨M, hM⟩ := hL
  omega

/-- The set with five elements, for `L = 2 M`; the legs are counted from `0`. -/
def Five (M j q : ℕ) : Prop := ((j = 0 ∨ j = 5) ∧ q + 1 = M) ∨ ((j = 1 ∨ j = 2 ∨ j = 3) ∧ q = M)

theorem exists_five (hL : Even L) (hL4 : 4 ≤ L) (hk : 6 ≤ k) :
    ∃ S : Finset (Option (Fin k × Fin L)), IsOuterVisible (Gr k L) S ∧ S.card = 5 := by
  classical
  obtain ⟨M, hM⟩ := hL
  let g : Fin 5 → Option (Fin k × Fin L) := fun a =>
    some (⟨if a.1 = 4 then 5 else a.1, by split_ifs <;> omega⟩, ⟨if a.1 = 0 ∨ a.1 = 4 then M - 1 else M, by split_ifs <;> omega⟩)
  have hg : ∀ j q (hj : j < k) (hq : q < L), some (⟨j, hj⟩, ⟨q, hq⟩) ∈ univ.image g → Five M j q := by
    intro j q hj hq h
    obtain ⟨⟨a, ha⟩, -, h⟩ := mem_image.1 h
    simp only [g, Option.some.injEq, Prod.mk.injEq, Fin.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    unfold Five
    split_ifs at h1 h2 <;> omega
  refine ⟨univ.image g, ?_, ?_⟩
  · intro s hs t
    rcases s with _ | ⟨⟨i, hi⟩, ⟨p, hp⟩⟩
    · obtain ⟨a, -, h⟩ := mem_image.1 hs
      exact absurd h (by simp [g])
    have hip := hg _ _ _ _ hs
    refine (sees (G := Gr k L) _ (F_lip hp) (F_self hi hp) (fun t ht => ?_) t).2
    obtain ⟨z, h1, h2, h3⟩ := F_step hi hp (Five M) (fun q h => by unfold Five at h hip; omega)
      (fun j h => by unfold Five at h; omega) (fun j q hj hq hji => by unfold Five at hip ⊢; omega) t ht
    refine ⟨z, h1, h2, fun hz => ?_⟩
    rcases z with _ | ⟨⟨j, hj⟩, ⟨q, hq⟩⟩
    · obtain ⟨a, -, h⟩ := mem_image.1 hz
      exact absurd h (by simp [g])
    · exact h3 _ rfl (hg _ _ _ _ hz)
  · rw [card_image_of_injective _ ?_, card_univ, Fintype.card_fin]
    rintro ⟨a, ha⟩ ⟨b, hb⟩ h
    simp only [g, Option.some.injEq, Prod.mk.injEq, Fin.mk.injEq] at h
    obtain ⟨h, -⟩ := h
    rw [Fin.mk.injEq]
    split_ifs at h <;> omega

/-- **Theorem 1**, the graph with the vertex `x`. -/
theorem muO_Gr (hL : Even L) (hL4 : 4 ≤ L) (hk : 6 ≤ k) (hkL : k ≤ 2 * L + 3) : muO (Gr k L) = 5 :=
  muO_eq (exists_five hL hL4 hk) fun _ hS => card_le_five hL hk hkL hS

/-! ## The comb `Gr k L - x` -/

/-- The graph without the vertex `x`. -/
abbrev Comb (k L : ℕ) : SimpleGraph ({none}ᶜ : Set (Option (Fin k × Fin L))) := (Gr k L).induce {none}ᶜ

/-- The vertex `(i, p)` of the comb. -/
def vx {i p : ℕ} (hi : i < k) (hp : p < L) : ({none}ᶜ : Set (Option (Fin k × Fin L))) := ⟨some (⟨i, hi⟩, ⟨p, hp⟩), by simp⟩

theorem vx_cases (v : ({none}ᶜ : Set (Option (Fin k × Fin L)))) : ∃ i p, ∃ (hi : i < k) (hp : p < L), v = vx hi hp := by
  obtain ⟨_ | ⟨⟨i, hi⟩, ⟨p, hp⟩⟩, h⟩ := v
  · exact (h rfl).elim
  · exact ⟨i, p, hi, hp, rfl⟩

theorem vx_inj {i p j q : ℕ} {hi : i < k} {hp : p < L} {hj : j < k} {hq : q < L} : vx hi hp = vx hj hq ↔ i = j ∧ p = q := by
  simp [vx]

theorem vx_adj {i p j q : ℕ} {hi : i < k} {hp : p < L} {hj : j < k} {hq : q < L} : (Comb k L).Adj (vx hi hp) (vx hj hq) ↔
    (i = j ∧ (p + 1 = q ∨ q + 1 = p)) ∨ (p = 0 ∧ q = 0 ∧ (i + 1 = j ∨ j + 1 = i)) := Iff.rfl

/-- The distance from `(i, p)` in the comb. -/
def C (i p : ℕ) (v : ({none}ᶜ : Set (Option (Fin k × Fin L)))) : ℕ :=
  v.1.elim 0 fun b => if i = b.1.1 then (p - b.2.1) + (b.2.1 - p) else p + b.2.1 + ((i - b.1.1) + (b.1.1 - i))

theorem C_vx {i p j q : ℕ} {hj : j < k} {hq : q < L} :
    C i p (vx hj hq) = if i = j then (p - q) + (q - p) else p + q + ((i - j) + (j - i)) := rfl

theorem C_lip {i p : ℕ} (u v : ({none}ᶜ : Set (Option (Fin k × Fin L)))) (h : (Comb k L).Adj u v) : C i p v ≤ C i p u + 1 := by
  obtain ⟨j, q, hj, hq, rfl⟩ := vx_cases u
  obtain ⟨j', q', hj', hq', rfl⟩ := vx_cases v
  rw [vx_adj] at h
  rw [C_vx, C_vx]
  split_ifs <;> omega

theorem C_self {i p : ℕ} (hi : i < k) (hp : p < L) : C i p (vx hi hp) = 0 := by simp [C_vx]

/-- The next vertex on the path to `(i, p)`. It is a leaf only if it is `(i, p)`. -/
theorem C_step {i p : ℕ} (hL : 2 ≤ L) (hi : i < k) (hp : p < L) (t : ({none}ᶜ : Set (Option (Fin k × Fin L)))) (ht : t ≠ vx hi hp) :
    ∃ j q, ∃ (hj : j < k) (hq : q < L), (Comb k L).Adj (vx hj hq) t ∧ C i p (vx hj hq) + 1 = C i p t ∧
      (q + 1 = L → j = i ∧ q = p) := by
  obtain ⟨j, q, hj, hq, rfl⟩ := vx_cases t
  rw [Ne, vx_inj] at ht
  simp only [vx_adj, C_vx]
  by_cases hij : i = j
  · subst hij
    rcases Nat.lt_or_ge q p with h | h
    · exact ⟨i, q + 1, hi, by omega, by omega, by simp only [if_true]; omega, by omega⟩
    · exact ⟨i, q - 1, hi, by omega, by omega, by simp only [if_true]; omega, by omega⟩
  · rcases Nat.eq_zero_or_pos q with rfl | hq0
    · rcases lt_or_gt_of_ne hij with h | h
      · exact ⟨j - 1, 0, by omega, hq, by omega, by split_ifs <;> omega, by omega⟩
      · exact ⟨j + 1, 0, by omega, hq, by omega, by split_ifs <;> omega, by omega⟩
    · exact ⟨j, q - 1, hj, by omega, by omega, by split_ifs; omega, by omega⟩

theorem sees_comb {i p : ℕ} (hL : 2 ≤ L) (hi : i < k) (hp : p < L) (S : Finset ({none}ᶜ : Set (Option (Fin k × Fin L))))
    (hS : ∀ j q (hj : j < k) (hq : q < L), vx hj hq ∈ S → q + 1 = L) (t : ({none}ᶜ : Set (Option (Fin k × Fin L)))) :
    (Comb k L).dist (vx hi hp) t = C i p t ∧ ∃ w : (Comb k L).Walk (vx hi hp) t, w.length = (Comb k L).dist (vx hi hp) t ∧
      ∀ v ∈ w.support, v ∈ S → v = vx hi hp ∨ v = t := by
  refine sees (G := Comb k L) S C_lip (C_self hi hp) (fun t ht => ?_) t
  obtain ⟨j, q, hj, hq, h1, h2, h3⟩ := C_step hL hi hp t ht
  exact ⟨_, h1, h2, fun h => vx_inj.2 (h3 (hS _ _ _ _ h))⟩

theorem connected_comb (hk : 0 < k) (hL : 2 ≤ L) : (Comb k L).Connected := by
  have h : ∀ t, (Comb k L).Reachable (vx hk (by omega : 0 < L)) t := fun t => by
    obtain ⟨-, p, -⟩ := sees_comb hL hk (by omega : 0 < L) ∅ (by simp) t
    exact p.reachable
  have : Nonempty ({none}ᶜ : Set (Option (Fin k × Fin L))) := ⟨vx hk (by omega : 0 < L)⟩
  exact ⟨fun u v => (h u).symm.trans (h v)⟩

theorem comb_leg_inj (hk : 2 ≤ k) (hL : 2 ≤ L) {S : Finset ({none}ᶜ : Set (Option (Fin k × Fin L)))}
    (hS : IsOuterVisible (Comb k L) S) {i p q : ℕ} {hi : i < k} {hp : p < L} {hq : q < L} (hs : vx hi hp ∈ S) (ht : vx hi hq ∈ S) :
    ¬ p < q := by
  intro hpq
  have step : ∀ {i p : ℕ} {hi : i < k} {hp : p < L}, vx hi hp ∈ S → ∀ t, t ≠ vx hi hp → ∃ j q, ∃ (hj : j < k) (hq : q < L),
      (Comb k L).Adj (vx hj hq) t ∧ C i p (vx hj hq) + 1 = C i p t ∧ (vx hj hq ∈ S → j = i ∧ q = p) := by
    intro i p hi hp hs t ht
    obtain ⟨z, h1, h2, h3⟩ := last_step (G := Comb k L) C_lip (C_self hi hp) (sees_comb hL hi hp ∅ (by simp) t).1 ht (hS _ hs t)
    obtain ⟨j, q, hj, hq, rfl⟩ := vx_cases z
    exact ⟨j, q, hj, hq, h1, h2, fun h => vx_inj.1 (h3 h)⟩
  by_cases hqL : q + 1 = L
  · -- `(i, p)` hides a neighbour from the leaf `(i, q)`
    rcases Nat.eq_zero_or_pos p with rfl | hp0
    · obtain ⟨j, hj, hij⟩ : ∃ j, j < k ∧ (j + 1 = i ∨ i + 1 = j) := by
        by_cases h : 1 ≤ i
        · exact ⟨i - 1, by omega, by omega⟩
        · exact ⟨i + 1, by omega, by omega⟩
      obtain ⟨j', q', hj', hq', h1, h2, h3⟩ := step ht (vx hj hp) (by rw [Ne, vx_inj]; omega)
      rw [vx_adj] at h1
      rw [C_vx, C_vx] at h2
      by_cases hz : j' = i ∧ q' = 0
      · obtain ⟨rfl, rfl⟩ := hz
        have := h3 hs; omega
      · split_ifs at h2 <;> omega
    · obtain ⟨j', q', hj', hq', h1, h2, h3⟩ := step ht (vx hi (by omega : p - 1 < L)) (by rw [Ne, vx_inj]; omega)
      rw [vx_adj] at h1
      rw [C_vx, C_vx] at h2
      by_cases hz : j' = i ∧ q' = p
      · obtain ⟨rfl, rfl⟩ := hz
        have := h3 hs; omega
      · split_ifs at h2 <;> omega
  · obtain ⟨j', q', hj', hq', h1, h2, h3⟩ := step hs (vx hi (by omega : q + 1 < L)) (by rw [Ne, vx_inj]; omega)
    rw [vx_adj] at h1
    rw [C_vx, C_vx] at h2
    by_cases hz : j' = i ∧ q' = q
    · obtain ⟨rfl, rfl⟩ := hz
      have := h3 ht; omega
    · split_ifs at h2 <;> omega

/-- **Theorem 1**, the graph without the vertex `x`. -/
theorem muO_comb (hk : 2 ≤ k) (hL : 2 ≤ L) : muO (Comb k L) = k := by
  classical
  apply muO_eq
  · have hq : L - 1 < L := by omega
    refine ⟨univ.image fun i : Fin k => vx i.2 hq, ?_, ?_⟩
    · intro s hs t
      obtain ⟨i, -, rfl⟩ := mem_image.1 hs
      refine (sees_comb hL i.2 hq _ (fun j q hj hq' h => ?_) t).2
      obtain ⟨a, -, h⟩ := mem_image.1 h
      have := (vx_inj.1 h).2; omega
    · rw [card_image_of_injective _ fun a b h => Fin.ext (vx_inj.1 h).1, card_univ, Fintype.card_fin]
  · intro S hS
    let leg : ({none}ᶜ : Set (Option (Fin k × Fin L))) → ℕ := fun v => v.1.elim 0 fun b => b.1.1
    have hinj : Set.InjOn leg S := by
      intro u hu v hv h
      obtain ⟨i, p, hi, hp, rfl⟩ := vx_cases u
      obtain ⟨j, q, hj, hq, rfl⟩ := vx_cases v
      obtain rfl : i = j := h
      have h1 := comb_leg_inj hk hL hS hu hv
      have h2 := comb_leg_inj hk hL hS hv hu
      exact vx_inj.2 ⟨rfl, by omega⟩
    rw [← card_image_of_injOn hinj]
    refine (card_le_card (t := range k) fun j hj => ?_).trans_eq (card_range k)
    obtain ⟨v, -, rfl⟩ := mem_image.1 hj
    obtain ⟨i, p, hi, hp, rfl⟩ := vx_cases v
    exact mem_range.2 hi

end

/-! ## Consequences -/

theorem card_Gr (k L : ℕ) : Fintype.card (Option (Fin k × Fin L)) = k * L + 1 := by simp

/-- For every `k ≥ 6` there are a finite connected graph `G` with `muO G = 5` and a vertex `x` such that `G - x` is connected and
`muO (G - x) = k`. -/
theorem exists_graph {k : ℕ} (hk : 6 ≤ k) : ∃ (V : Type) (_ : Fintype V) (G : SimpleGraph V) (x : V),
    G.Connected ∧ (G.induce {x}ᶜ).Connected ∧ muO G = 5 ∧ muO (G.induce {x}ᶜ) = k :=
  ⟨_, inferInstance, Gr k (2 * k), none, connected_Gr (by omega) (by omega), connected_comb (by omega) (by omega),
    muO_Gr (even_two_mul k) (by omega) hk (by omega), muO_comb (by omega) (by omega)⟩

/-- No function of `muO G` is an upper bound for `muO (G - x)`. -/
theorem no_bound : ¬ ∃ f : ℕ → ℕ, ∀ (V : Type) (_ : Fintype V) (G : SimpleGraph V) (x : V),
    G.Connected → (G.induce {x}ᶜ).Connected → muO (G.induce {x}ᶜ) ≤ f (muO G) := by
  rintro ⟨f, hf⟩
  obtain ⟨V, hV, G, x, h1, h2, h3, h4⟩ := exists_graph (k := f 5 + 6) (by omega)
  have := hf V hV G x h1 h2
  rw [h3, h4] at this
  omega

/-- The answer to Problem 6.1 of the source is negative. -/
theorem problem_6_1 : ¬ ∃ a b : ℝ, ∀ (V : Type) (_ : Fintype V) (G : SimpleGraph V) (x : V),
    G.Connected → (G.induce {x}ᶜ).Connected → (muO (G.induce {x}ᶜ) : ℝ) ≤ a * muO G + b := by
  rintro ⟨a, b, h⟩
  refine no_bound ⟨fun n => ⌊a * n + b⌋₊, fun V hV G x h1 h2 => Nat.le_floor (h V hV G x h1 h2)⟩

end OuterVisibility

#print axioms OuterVisibility.muO_Gr
#print axioms OuterVisibility.muO_comb
#print axioms OuterVisibility.exists_graph
#print axioms OuterVisibility.no_bound
#print axioms OuterVisibility.problem_6_1
