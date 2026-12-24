import Subtr035.RowWords

/-!
# The rows of the paper as words, for all `m`

The words `Tw`, `rowO`, `rowS` of `RowWords` are those of Section 3 of the paper. Here they are compared with `T`, `cell`
for all `m`.
-/

namespace Subtr035

theorem seg (f : ℕ → ℕ) (a b : ℕ) (n : ℕ) (h : ∀ i < n, f (2 * i) = a ∧ f (2 * i + 1) = b) :
    (List.range (2 * n)).map f = pw [a, b] n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, List.range_succ, List.range_succ, List.map_append, List.map_append,
      ih fun i hi => h i (by omega)]
    obtain ⟨h1, h2⟩ := h n (by omega)
    simp only [List.map_cons, List.map_nil, h1, h2, pw, List.replicate_succ', List.flatten_append, List.append_assoc]
    rfl

theorem rng (f : ℕ → ℕ) (p q : ℕ) :
    (List.range (p + q)).map f = (List.range p).map f ++ (List.range q).map fun i => f (p + i) := by
  rw [List.range_add, List.map_append, List.map_map]; rfl

theorem one (f : ℕ → ℕ) : (List.range 1).map f = [f 0] := rfl

/-- `w = (ab)^p · mid · (cd)^q` letter by letter. -/
theorem word3 (f : ℕ → ℕ) (a b c d p l q : ℕ) (mid : List ℕ) (h1 : ∀ i < p, f (2 * i) = a ∧ f (2 * i + 1) = b)
    (h2 : (List.range l).map (fun i => f (2 * p + i)) = mid)
    (h3 : ∀ i < q, f (2 * p + (l + 2 * i)) = c ∧ f (2 * p + (l + (2 * i + 1))) = d) :
    (List.range (2 * p + (l + 2 * q))).map f = pw [a, b] p ++ mid ++ pw [c, d] q := by
  rw [rng, rng, seg f a b p h1, h2, seg (fun i => f (2 * p + (l + i))) c d q h3, List.append_assoc]

/-- The row `T_P`, `0 ≤ P ≤ k`. -/
theorem Tw_eq (m P : ℕ) (hP : P ≤ 2 * m) : (List.range (2 * m + 1)).map (fun x : ℕ => T P x) = Tw m P := by
  unfold Tw
  split_ifs with h
  · obtain ⟨j, rfl⟩ : ∃ j, P = 2 * j := ⟨P / 2, by omega⟩
    rw [show 2 * j / 2 = j by omega, show 2 * m + 1 = 2 * j + (1 + 2 * (m - j)) by omega]
    refine word3 _ _ _ _ _ _ _ _ _ (fun i hi => ?_) ?_ (fun i hi => ?_)
    · unfold T; constructor <;> split_ifs <;> omega
    · rw [one]; unfold T; congr 1; split_ifs <;> omega
    · unfold T; constructor <;> split_ifs <;> omega
  · obtain ⟨j, rfl⟩ : ∃ j, P = 2 * j + 1 := ⟨P / 2, by omega⟩
    rw [show (2 * j + 1 + 1) / 2 - 1 = j by omega, show m - (2 * j + 1 + 1) / 2 = m - j - 1 by omega,
      show 2 * m + 1 = 2 * j + (2 + 2 * (m - j - 1)) + 1 by omega, List.range_succ, List.map_append]
    congr 1
    · refine word3 _ _ _ _ _ _ _ _ _ (fun i hi => ?_) ?_ (fun i hi => ?_)
      · unfold T; constructor <;> split_ifs <;> omega
      · simp only [List.range_succ, List.range_zero, List.nil_append, List.map_cons, List.map_nil,
          List.cons_append, List.cons.injEq, and_true]
        unfold T; constructor <;> split_ifs <;> omega
      · unfold T; constructor <;> split_ifs <;> omega
    · simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true]
      unfold T; split_ifs <;> omega

/-- `typ m P` on the places `0, …, k` is the row `T_P`. -/
theorem Tw_typ (m P : ℕ) (hP : P ≤ 2 * m) : (List.range (2 * m + 1)).map (fun x : ℕ => typ m P x) = Tw m P := by
  rw [← Tw_eq m P hP]
  refine List.map_congr_left fun x hx => ?_
  rw [List.mem_range] at hx
  exact typ_at 0 x (by omega) (by ring) (by omega) (by omega) (by omega) (by omega)

theorem cells'_eq (m : ℕ) (X : St) (r : ℕ) : cells' m X r = (List.range (2 * m + 1)).map fun x : ℕ => cell m X r x := by
  unfold cells'
  show List.map _ (List.flatMap (fun a : ℕ => [(a : ℤ)]) _) = _
  rw [List.map_flatMap]
  exact List.map_eq_flatMap.symm

theorem app {f : ℕ → ℕ} {p q : ℕ} {A B : List ℕ} (h1 : (List.range p).map f = A)
    (h2 : (List.range q).map (fun i => f (p + i)) = B) : (List.range (p + q)).map f = A ++ B := by rw [rng, h1, h2]

theorem two (f : ℕ → ℕ) : (List.range 2).map f = [f 0, f 1] := rfl

theorem row_zero (m r : ℕ) : cells' m .zero r = Tw m 0 := by rw [cells'_eq]; exact Tw_eq m 0 (by omega)

/-- A row of `cell` that is `T_h`. -/
theorem row_T {m h r : ℕ} {X : St} (hh : h ≤ 2 * m) (H : ∀ x : ℕ, cell m X r x = T h x) :
    (List.range (2 * m + 1)).map (fun x : ℕ => cell m X r x) = Tw m h := by
  rw [← Tw_eq m h hh]; exact List.map_congr_left fun x _ => H x

macro "sg" f:ident : tactic => `(tactic| (refine seg _ _ _ _ fun j hj => ?_; unfold $f; constructor <;> split_ifs <;> omega))
macro "s1" f:ident : tactic => `(tactic| (rw [one]; unfold $f; congr 1 <;> split_ifs <;> omega))
macro "s2" f:ident : tactic => `(tactic| (
  rw [two]; simp only [List.cons.injEq, and_true]; unfold $f; constructor <;> split_ifs <;> omega))

/-- `2 (32)^i (01)^(m-i)` -/
theorem rO_word (m i : ℕ) (h2 : i ≤ m) :
    (List.range (2 * m + 1)).map (fun x : ℕ => rO i x) = [2] ++ pw [3, 2] i ++ pw [0, 1] (m - i) := by
  rw [show 2 * m + 1 = 1 + 2 * i + 2 * (m - i) by omega]
  refine app (app ?_ ?_) ?_
  · s1 rO
  · sg rO
  · sg rO

/-- `2 (32)^(m-1) 30` -/
theorem rB_word (m : ℕ) (h1 : 1 ≤ m) :
    (List.range (2 * m + 1)).map (fun x : ℕ => rB m x) = [2] ++ pw [3, 2] (m - 1) ++ [3, 0] := by
  rw [show 2 * m + 1 = 1 + 2 * (m - 1) + 2 by omega]
  refine app (app ?_ ?_) ?_
  · s1 rB
  · sg rB
  · s2 rB

/-- `13 (01)^(m-1) 0` -/
theorem rD_word (m : ℕ) (h1 : 1 ≤ m) :
    (List.range (2 * m + 1)).map (fun x : ℕ => rD x) = [1, 3] ++ pw [0, 1] (m - 1) ++ [0] := by
  rw [show 2 * m + 1 = 2 + 2 * (m - 1) + 1 by omega]
  refine app (app ?_ ?_) ?_
  · s2 rD
  · sg rD
  · s1 rD

/-- `2 (01)^(i-1) (23)^(m-i) 20` -/
theorem rA_word (m i : ℕ) (h1 : 1 ≤ i) (h2 : i ≤ m) :
    (List.range (2 * m + 1)).map (fun x : ℕ => rA m i x) = [2] ++ pw [0, 1] (i - 1) ++ pw [2, 3] (m - i) ++ [2, 0] := by
  rw [show 2 * m + 1 = 1 + 2 * (i - 1) + 2 * (m - i) + 2 by omega]
  refine app (app (app ?_ ?_) ?_) ?_
  · s1 rA
  · sg rA
  · sg rA
  · s2 rA

/-- `(10)^(i-1) 1 (23)^(m-u-i) 2 (01)^u 0` -/
theorem rW_word (m i u : ℕ) (h1 : 1 ≤ i) (h2 : u + i ≤ m) :
    (List.range (2 * m + 1)).map (fun x : ℕ => rW m i u x) =
      pw [1, 0] (i - 1) ++ [1] ++ pw [2, 3] (m - u - i) ++ [2] ++ pw [0, 1] u ++ [0] := by
  rw [show 2 * m + 1 = 2 * (i - 1) + 1 + 2 * (m - u - i) + 1 + 2 * u + 1 by omega]
  refine app (app (app (app (app ?_ ?_) ?_) ?_) ?_) ?_
  · sg rW
  · s1 rW
  · sg rW
  · s1 rW
  · sg rW
  · s1 rW

/-- The rows of `O_i` are the words of the paper. -/
theorem row_O (m i r : ℕ) (h1 : 1 ≤ i) (h2 : i ≤ m - 1) : cells' m (.O i) r = rowO m i r := by
  rw [cells'_eq]
  unfold rowO
  split_ifs with r0 r1
  · exact row_T (by omega) fun x => by simp only [cell]; rw [if_pos (by omega)]; rfl
  · rw [← rO_word m i (by omega)]
    exact List.map_congr_left fun x _ => by simp only [cell]; rw [if_neg (by omega), if_pos (by omega)]
  · exact row_T (by omega) fun x => by simp only [cell]; rw [if_neg (by omega), if_neg (by omega)]; push_cast; rfl

/-- The rows of `S_{i,u}` are the words of the paper. -/
theorem row_S (m i u r : ℕ) (h1 : 1 ≤ i) (h2 : u + i ≤ m) : cells' m (.S i u) r = rowS m i u r := by
  rw [cells'_eq]
  unfold rowS
  split_ifs with r0 u0 i1 r1 r2 r1 r1 ru ru1
  · exact row_T (by omega) fun x => by simp only [cell]; rw [if_pos (by omega)]; rfl
  · rw [← rB_word m (by omega)]
    exact List.map_congr_left fun x _ => by
      simp only [cell]; rw [if_neg (by omega), if_pos (by omega), if_pos (by omega), if_pos (by omega)]
  · rw [← rD_word m (by omega)]
    exact List.map_congr_left fun x _ => by
      simp only [cell]
      rw [if_neg (by omega), if_pos (by omega), if_pos (by omega), if_neg (by omega), if_pos (by omega)]
  · exact row_T (by omega) fun x => by
      simp only [cell]
      rw [if_neg (by omega), if_pos (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega)]; rfl
  · rw [← rA_word m i h1 (by omega)]
    exact List.map_congr_left fun x _ => by
      simp only [cell]; rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_pos (by omega)]
  · exact row_T (by omega) fun x => by
      simp only [cell]; rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega)]
      congr 1; omega
  · have := rA_word m m (by omega) le_rfl
    rw [Nat.sub_self, show pw [2, 3] 0 = [] from rfl, List.append_nil] at this
    rw [← this]
    exact List.map_congr_left fun x _ => by
      simp only [cell]; rw [if_neg (by omega), if_neg (by omega), if_pos (by omega)]
  · exact row_T (by omega) fun x => by
      simp only [cell]; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
      congr 1; omega
  · rw [← rW_word m i u h1 h2]
    exact List.map_congr_left fun x _ => by
      simp only [cell]
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega)]
  · exact row_T (by omega) fun x => by
      simp only [cell]
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      congr 1; omega

end Subtr035

#print axioms Subtr035.Tw_eq
#print axioms Subtr035.Tw_typ
#print axioms Subtr035.row_zero
#print axioms Subtr035.row_O
#print axioms Subtr035.row_S
