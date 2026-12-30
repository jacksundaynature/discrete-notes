-- Online Ramsey numbers of stars versus long paths: the lower bound (k+3)/4 is not sharp for k ≥ 5 — Theorem 1.
import Mathlib

def ramseyHit (k n : ℕ) (cycle : Bool) (R B : Set (ℕ × ℕ)) : Prop :=
  (∃ v : ℕ, ∃ f : Fin k ↪ ℕ, ∀ i, (v, f i) ∈ R) ∨
    ∃ f : Fin n ↪ ℕ, (∀ i j, i.val+1 = j.val → (f i, f j) ∈ B) ∧
      (cycle → ∀ i j, i.val+1 = n → j.val = 0 → (f i, f j) ∈ B)
def builderWin (k n : ℕ) (cycle : Bool) : ℕ → Set (ℕ × ℕ) → Set (ℕ × ℕ) → Prop
  | 0, R, B => ramseyHit k n cycle R B
  | t+1, R, B => ramseyHit k n cycle R B ∨
    ∃ x y : ℕ, x ≠ y ∧ (x,y) ∉ R ∪ B ∧
      builderWin k n cycle t (insert (x,y) (insert (y,x) R)) B ∧
      builderWin k n cycle t R (insert (x,y) (insert (y,x) B))

open Classical Finset

set_option maxHeartbeats 1000000 in

private lemma weights (k : ℕ) (hk : 4 ≤ k) (m e : ℝ)
    (em : 4*m = (k : ℝ)-1+e) (ep : 0 < e) (ek : ((k : ℝ)+1)*e = 1) :
    ∃ W : ℕ → Prop → ℕ → ℝ, W 0 False 0 = 0 ∧
    (∀ d a b, d < k → b ≤ 2 → (0 < b → a) →
      0 ≤ W d a b ∧ (b = 2 → W d a b = 2*m) ∧ W d a 1 ≥ m) ∧
    ∀ d f : ℕ, ∀ a c : Prop, d < k → f < k →
      (d+1 < k ∧ f+1 < k ∧ ∀ b g : ℕ, b ≤ 2 → g ≤ 2 →
        (0 < b → a) → (0 < g → c) →
        W (d+1) a b + W (f+1) c g ≤ W d a b + W f c g + 2) ∨
      (∀ b g j : ℕ, j ≤ 1 → b+j ≤ 2 → g+j ≤ 2 → (0 < b → a) → (0 < g → c) →
        W d True (b+j) + W f True (g+j) ≤ W d a b + W f c g + 2 - 2*(j : ℝ)) := by
  have k4 : (4 : ℝ) ≤ k := by exact_mod_cast hk
  have e5 : 5*e ≤ 1 := by nlinarith
  have me : 1+3*e ≤ 2*m := by linarith
  have m6 : 6*e ≤ 2*m := by linarith
  let A := fun d : ℕ => if d = 0 then (0 : ℝ) else if d+1 = k then 4*m
    else if d+2 = k then (d : ℝ) else (d : ℝ)-e
  let C := fun d : ℕ => (1-e)*((d : ℝ)+1)
  let L := fun d : ℕ => max m (C d - m)
  let W := fun (d : ℕ) (a : Prop) (b : ℕ) => if b = 0 then (if a then C d else A d)
    else if b = 1 then L d else 2*m
  let I := fun (d : ℕ) (a : Prop) => if a ∨ d = 0 then 1-e else if d+3 ≥ k then 1+e else 1
  let U := fun (d : ℕ) (a : Prop) => if d+1 = k then -m else if a ∨ d = 0 then m
    else if d+3 ≥ k then 4*e-m else m-4*e
  have cm (d : ℕ) (hd : d < k) : C d = 4*m - (1-e)*((k : ℝ)-1-d) := by
    unfold C
    linarith
  have az (d : ℕ) (hd : d < k) : 0 ≤ A d := by
    by_cases hz : d = 0
    · simp [A,hz]
    have d1 : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
    unfold A
    split_ifs <;> linarith
  have cz (d : ℕ) : 0 ≤ C d := mul_nonneg (by linarith) (by positivity)
  have ar (d : ℕ) (hd : d+1 < k) (a : Prop) (ha : ¬a) :
      A (d+1) ≤ A d + I d a := by
    simp only [I, ha, false_or, A, Nat.cast_add, Nat.cast_one]
    have a0 : d = 0 → (d : ℝ) = 0 := fun h => by simp [h]
    have a1 : d+1+1 = k → (d : ℝ)+1+1 = k := fun h => by exact_mod_cast h
    have a2 : d+1+2 = k → (d : ℝ)+1+2 = k := fun h => by exact_mod_cast h
    split_ifs <;> first | omega | linarith | (try subst d) <;> (try subst k) <;> push_cast at * <;> linarith
  have red (d : ℕ) (hd : d+1 < k) (a : Prop) (b : ℕ) (hb : b ≤ 2)
      (ha : 0 < b → a) : W (d+1) a b ≤ W d a b + I d a := by
    by_cases aa : a
    · have cc : C (d+1) = C d + (1-e) := by unfold C; push_cast; ring
      simp only [W,L,I,aa,true_or,if_true,cc]
      split_ifs <;> (try (simp only [max_def] <;> split_ifs)) <;> linarith
    · have bz : b = 0 := by by_contra h; exact aa (ha (by omega))
      simpa [W,bz,aa] using ar d hd a aa
  have ca (d : ℕ) (hd : d < k) : C d ≤ A d + 1 := by
    have de := mul_nonneg (Nat.cast_nonneg (α := ℝ) d) ep.le
    have ce := cm d hd
    unfold C at ce ⊢
    unfold A
    split_ifs <;> subst_vars <;> push_cast at * <;> nlinarith
  have ua (d : ℕ) (hd : d < k) (a : Prop) (ha : ¬a) :
      L d ≤ A d + U d a := by
    have cd := cm d hd
    have dz := az d hd
    have de : 1 ≤ d → e ≤ (d : ℝ)*e := fun h => by
      simpa using mul_le_mul_of_nonneg_right (show (1 : ℝ) ≤ d by exact_mod_cast h) ep.le
    by_cases hs : d+1 = k
    · have dr : (d : ℝ)+1 = k := by exact_mod_cast hs
      rw [show (k : ℝ)-1-d = 0 by linarith] at cd
      simp only [L, A, U, hs, if_true, if_neg (show d ≠ 0 by omega)]
      apply max_le <;> linarith
    by_cases hz : d = 0
    · subst d
      simp [L,A,U,C,show 1 ≠ k by omega]
      linarith
    specialize de (by omega)
    simp only [L, A, U, hs, hz, ha, if_false, or_self]
    by_cases h2 : d+2 = k
    · have dr : (d : ℝ)+2 = k := by exact_mod_cast h2
      rw [show (k : ℝ)-1-d = 1 by linarith] at cd
      rw [if_pos h2, if_pos (show d+3 ≥ k by omega)]
      apply max_le <;> linarith
    rw [if_neg h2]
    by_cases h3 : d+3 ≥ k
    · have dr : (d : ℝ)+3 = k := by exact_mod_cast (show d+3 = k by omega)
      rw [show (k : ℝ)-1-d = 2 by linarith] at cd
      have extra : 5 ≤ (k : ℝ)+5*e := by
        by_cases h : k = 4
        · subst k; norm_num at *; linarith
        have : (5 : ℝ) ≤ k := by exact_mod_cast (show 5 ≤ k by omega)
        linarith
      rw [if_pos h3]
      apply max_le <;> linarith
    · rw [if_neg h3]
      have dr : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
      unfold C
      apply max_le <;> linarith
  have blue (d : ℕ) (hd : d < k) (a : Prop) (b : ℕ) (hb : b+1 ≤ 2)
      (ha : 0 < b → a) : W d True (b+1) ≤ W d a b + U d a := by
    by_cases aa : a
    · have pos := cz d
      have cd := cm d hd
      have sat : d+1 = k → C d = 4*m := by
        intro h
        have dr : (d : ℝ)+1 = k := by exact_mod_cast h
        rw [show (k : ℝ)-1-d = 0 by linarith] at cd
        linarith
      simp only [W,L,U,aa,if_true,true_or,Nat.succ_ne_zero,if_false]
      by_cases hs : d+1 = k
      · rw [if_pos hs, sat hs]
        split_ifs <;> (try (simp only [max_def] <;> split_ifs)) <;> first | omega | linarith
      · rw [if_neg hs]
        split_ifs <;> (try (simp only [max_def] <;> split_ifs)) <;> first | omega | linarith
    · have bz : b = 0 := by by_contra h; exact aa (ha (by omega))
      simpa [W,bz,aa] using ua d hd a aa
  have idle (d : ℕ) (hd : d < k) (a : Prop) (b : ℕ)
      (ha : 0 < b → a) : W d True b ≤ W d a b + 1 := by
    by_cases aa : a
    · simp [aa]
    have bz : b = 0 := by by_contra h; exact aa (ha (by omega))
    simpa [W,bz,aa] using ca d hd
  refine ⟨W, by simp [W,A], ?_, ?_⟩
  · intro d a b hd hb ha
    have posA := az d hd
    have posC := cz d
    simp only [W,L]
    refine ⟨?_, by intro h; simp [h], le_max_left _ _⟩
    split_ifs <;> first | linarith | exact le_trans (by linarith) (le_max_left _ _)
  intro d f a c hd hf
  by_cases h : d+1 < k ∧ f+1 < k ∧ I d a + I f c ≤ 2
  · left
    refine ⟨h.1,h.2.1,?_⟩
    intro b g hb hg ha hc
    linarith only [red d h.1 a b hb ha, red f h.2.1 c g hg hc, h.2.2]
  right
  have ub : U d a + U f c ≤ 0 := by
    by_cases dd : d+1 = k
    · simp only [U,dd,if_true]
      split_ifs <;> linarith
    by_cases ff : f+1 = k
    · simp only [U,ff,if_true]
      split_ifs <;> linarith
    have big : 2 < I d a + I f c := lt_of_not_ge fun hh =>
      h ⟨by omega,by omega,hh⟩
    simp only [U,I,dd,ff,if_false] at big ⊢
    split_ifs at big ⊢ <;> linarith
  intro b g j hj hb hg ha hc
  by_cases jz : j = 0
  · subst j
    simp only [add_zero, Nat.cast_zero]
    linarith only [idle d hd a b ha, idle f hf c g hc]
  have jo : j = 1 := by omega
  subst j
  norm_num
  linarith only [ub, blue d hd a b hb ha, blue f hf c g hg hc]

private lemma twoEnds (p q : ℕ → ℝ) (x y : ℕ) (hxy : x ≠ y)
    (hz : ∀ v, 0 ≤ p v) (same : ∀ v, v ≠ x → v ≠ y → p v = q v)
    (inc : p x + p y ≤ q x + q y + 2)
    (r : ℝ) (bd : ∀ U : Finset ℕ, ∑ v ∈ U, q v ≤ r) (U : Finset ℕ) :
    ∑ v ∈ U, p v ≤ r + 2 := by
  let V := (U.erase x).erase y
  have hx : x ∉ V := by simp [V]
  have hy : y ∉ V := by simp [V]
  have sub : U ⊆ insert x (insert y V) := by
    intro v hv
    simp [V,hv]
    grind
  have eq : (∑ v ∈ V, p v) = ∑ v ∈ V, q v := by
    refine sum_congr rfl fun v hv => same v ?_ ?_ <;> simp [V] at hv <;> tauto
  have le := sum_le_sum_of_subset_of_nonneg sub (fun v _ _ => hz v)
  have hh := bd (insert x (insert y V))
  rw [sum_insert (by simp [hxy,hx]), sum_insert hy, eq] at le
  rw [sum_insert (by simp [hxy,hx]), sum_insert hy] at hh
  linarith

set_option maxHeartbeats 800000 in
private lemma playBound (k n : ℕ) (cycle : Bool)
    (W : ℕ → Prop → ℕ → ℝ) (m : ℝ)
    (pos : ∀ d a b, d < k → b ≤ 2 → (0 < b → a) →
      0 ≤ W d a b ∧ (b = 2 → W d a b = 2*m) ∧ W d a 1 ≥ m)
    (rule : ∀ d f : ℕ, ∀ a c : Prop, d < k → f < k →
      (d+1 < k ∧ f+1 < k ∧ ∀ b g : ℕ, b ≤ 2 → g ≤ 2 →
        (0 < b → a) → (0 < g → c) →
        W (d+1) a b + W (f+1) c g ≤ W d a b + W f c g + 2) ∨
      (∀ b g j : ℕ, j ≤ 1 → b+j ≤ 2 → g+j ≤ 2 → (0 < b → a) → (0 < g → c) →
        W d True (b+j) + W f True (g+j) ≤ W d a b + W f c g + 2 - 2*(j : ℝ)))
    (t : ℕ) (R B : Set (ℕ × ℕ)) (hw : builderWin k n cycle t R B)
    (D : ℕ → Finset ℕ) (M : ℕ → Prop) (r : ℝ)
    (red : ∀ v u, u ∈ D v ↔ (v,u) ∈ R)
    (rs : ∀ v u, (v,u) ∈ R → (u,v) ∈ R)
    (blue : ∀ v u, (v,u) ∈ B → (u,v) ∈ B)
    (mark : ∀ v u, (v,u) ∈ B → M v)
    (cap : ∀ v, (D v).card < k)
    (inv : ∀ F : ℕ → Finset ℕ, (∀ v u, u ∈ F v → (v,u) ∈ B) →
      (∀ v u, u ∈ F v → v ∈ F u) → (∀ v, (F v).card ≤ 2) →
      ∀ U : Finset ℕ, (∑ v ∈ U, (W (D v).card (M v) (F v).card + (F v).card)) ≤ r) :
    ∃ (B' : Set (ℕ × ℕ)) (D' : ℕ → Finset ℕ) (M' : ℕ → Prop),
      (∀ v u, (v,u) ∈ B' → (u,v) ∈ B') ∧
      (∀ v u, (v,u) ∈ B' → M' v) ∧ (∀ v, (D' v).card < k) ∧
      (∀ F : ℕ → Finset ℕ, (∀ v u, u ∈ F v → (v,u) ∈ B') →
        (∀ v u, u ∈ F v → v ∈ F u) → (∀ v, (F v).card ≤ 2) →
        ∀ U : Finset ℕ, (∑ v ∈ U, (W (D' v).card (M' v) (F v).card + (F v).card)) ≤ r + 2*t) ∧
      ∃ f : Fin n ↪ ℕ, (∀ i j, i.val+1 = j.val → (f i, f j) ∈ B') ∧
        (cycle → ∀ i j, i.val+1 = n → j.val = 0 → (f i, f j) ∈ B') := by
  induction t generalizing R B D M r
  all_goals
    have finish (hit : ramseyHit k n cycle R B) :
        ∃ f : Fin n ↪ ℕ, (∀ i j, i.val+1 = j.val → (f i, f j) ∈ B) ∧
        (cycle → ∀ i j, i.val+1 = n → j.val = 0 → (f i, f j) ∈ B) := by
      rcases hit with ⟨v,f,h⟩ | h
      · have sub : univ.image f ⊆ D v := by
          intro z hz
          obtain ⟨i,_,rfl⟩ := mem_image.mp hz
          exact (red v _).mpr (h i)
        have hh := card_le_card sub
        rw [card_image_of_injective _ f.injective, card_univ, Fintype.card_fin] at hh
        exact False.elim (not_lt_of_ge hh (cap v))
      exact h
    rw [builderWin] at hw
    try exact ⟨B,D,M,blue,mark,cap,by simpa using inv,finish hw⟩
  rename_i t ih
  rcases hw with hit | ⟨x,y,ne,fresh,wr,wb⟩
  · refine ⟨B,D,M,blue,mark,cap,?_,finish hit⟩
    intro F hF sy c U
    exact (inv F hF sy c U).trans (by simp; positivity)
  have ok (F : ℕ → Finset ℕ) (hF : ∀ v u, u ∈ F v → (v,u) ∈ B)
      (v : ℕ) (hv : 0 < (F v).card) : M v := by
    obtain ⟨u,hu⟩ := card_pos.mp hv
    exact mark v u (hF v u hu)
  rw [Nat.cast_add,Nat.cast_one,show r+2*((t : ℝ)+1) = r+2+2*t by ring]
  rcases rule _ _ (M x) (M y) (cap x) (cap y) with ⟨dx,dy,rr⟩ | bb
  · let E := fun v => if v = x then insert y (D v) else if v = y then insert x (D v) else D v
    have xf : y ∉ D x := fun h => fresh (Or.inl ((red x y).mp h))
    have ex : (E x).card = (D x).card + 1 := by simp [E,xf]
    have yf : x ∉ D y := by
      -- The red graph is symmetric at every reachable state.
      exact fun h => fresh (Or.inl (rs y x ((red y x).mp h)))
    have ey' : (E y).card = (D y).card + 1 := by simp [E,ne.symm,yf]
    have ce : ∀ v, (E v).card < k := by
      intro v
      by_cases hx : v = x
      · subst v; rwa [ex]
      by_cases hy : v = y
      · subst v; rwa [ey']
      simpa [E,hx,hy] using cap v
    refine ih _ _ wr E M (r+2) ?_ ?_ blue mark ce ?_
    · intro v u
      simp only [E, Set.mem_insert_iff, Prod.mk.injEq, ← red]
      split_ifs <;> (try simp only [mem_insert]) <;> grind
    · intro v u h
      simp only [Set.mem_insert_iff, Prod.mk.injEq] at h ⊢
      grind
    intro F hF sy c U
    refine twoEnds _ _ x y ne ?_ ?_ ?_ r (inv F hF sy c) U
    · intro v
      exact add_nonneg (pos _ _ _ (ce v) (c v) (ok F hF v)).1 (Nat.cast_nonneg (F v).card)
    · intro v hx hy
      simp [E,hx,hy]
    · rw [ex,ey']
      linarith only [rr _ _ (c x) (c y) (ok F hF x) (ok F hF y)]
  · let N := fun v => v = x ∨ v = y ∨ M v
    have mn : ∀ v u, (v,u) ∈ insert (x,y) (insert (y,x) B) → N v := by
      intro v u h
      simp only [Set.mem_insert_iff, Prod.mk.injEq] at h
      unfold N
      grind
    refine ih _ _ wb D N (r+2) red rs ?_ mn cap ?_
    · intro v u h
      simp only [Set.mem_insert_iff, Prod.mk.injEq] at h ⊢
      grind
    intro F hF sy c U
    let H := fun v => if v = x then (F v).erase y else if v = y then (F v).erase x else F v
    have mem (v u) : u ∈ H v ↔ u ∈ F v ∧ ¬ (v = x ∧ u = y) ∧ ¬ (v = y ∧ u = x) := by
      unfold H
      split_ifs <;> (try simp only [mem_erase]) <;> grind
    have sub : ∀ v u, u ∈ H v → (v,u) ∈ B := by
      intro v u h
      have hh := hF v u ((mem v u).mp h).1
      simp only [Set.mem_insert_iff, Prod.mk.injEq] at hh
      grind
    have sym : ∀ v u, u ∈ H v → v ∈ H u := by
      intro v u h
      rw [mem] at h ⊢
      exact ⟨sy v u h.1,fun h' => h.2.2 h'.symm,fun h' => h.2.1 h'.symm⟩
    have ch : ∀ v, (H v).card ≤ 2 := fun v =>
      le_trans (card_le_card (show H v ⊆ F v from fun u hu => ((mem v u).mp hu).1)) (c v)
    refine twoEnds _ _ x y ne ?_ ?_ ?_ r (inv H sub sym ch) U
    · intro v
      exact add_nonneg (pos _ _ _ (cap v) (c v) (by
        intro hp
        obtain ⟨u,hu⟩ := card_pos.mp hp
        exact mn v u (hF v u hu))).1 (Nat.cast_nonneg (F v).card)
    · intro v hx hy
      simp [H,N,hx,hy]
    · let j := if y ∈ F x then 1 else 0
      have ex : (F x).card = (H x).card + j := by
        by_cases h : y ∈ F x
        · simpa [H,j,h] using (card_erase_add_one h).symm
        simp [H,j,h]
      have ey : (F y).card = (H y).card + j := by
        have eq : y ∈ F x ↔ x ∈ F y := ⟨sy x y,sy y x⟩
        by_cases h : x ∈ F y
        · simpa [H,j,ne.symm,eq,h] using (card_erase_add_one h).symm
        simp [H,j,ne.symm,eq,h]
      have hh := bb (H x).card (H y).card j (by unfold j; split <;> decide) (ex ▸ c x) (ey ▸ c y) (ok H sub x) (ok H sub y)
      rw [show N x = True by simp [N], show N y = True by simp [N],ex,ey]
      push_cast
      linarith only [hh]

private lemma blueCount (n : ℕ) (cycle : Bool) (hn : (if cycle then 3 else 2) ≤ n)
    (B : Set (ℕ × ℕ)) (sym : ∀ v u, (v,u) ∈ B → (u,v) ∈ B)
    (f : Fin n ↪ ℕ) (path : ∀ i j, i.val+1 = j.val → (f i, f j) ∈ B)
    (close : cycle → ∀ i j, i.val+1 = n → j.val = 0 → (f i, f j) ∈ B) :
    ∃ F : ℕ → Finset ℕ, (∀ v u, u ∈ F v → (v,u) ∈ B) ∧
      (∀ v u, u ∈ F v → v ∈ F u) ∧ (∀ v, (F v).card ≤ 2) ∧
      ∀ i, (F (f i)).card = if cycle ∨ (i.val ≠ 0 ∧ i.val+1 ≠ n) then 2 else 1 := by
  have h2 : 2 ≤ n := by split at hn <;> omega
  let J := fun i : Fin n => univ.filter fun j : Fin n =>
    i.val+1 = j.val ∨ j.val+1 = i.val ∨
      (cycle ∧ ((i.val+1 = n ∧ j.val = 0) ∨ (j.val+1 = n ∧ i.val = 0)))
  let F := fun v : ℕ => if h : ∃ i, f i = v then (J h.choose).image f else ∅
  have eq (i : Fin n) : F (f i) = (J i).image f := by
    have h : ∃ j, f j = f i := ⟨i,rfl⟩
    unfold F
    rw [dif_pos h, f.injective h.choose_spec]
  have pair (v u) (hu : u ∈ F v) : ∃ i j, v = f i ∧ u = f j ∧ j ∈ J i := by
    by_cases h : ∃ i, f i = v
    · obtain ⟨i,rfl⟩ := h
      rw [eq] at hu
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hu
      exact ⟨i,j,rfl,rfl,hj⟩
    simp [F,h] at hu
  have cj (i : Fin n) : (J i).card = if cycle ∨ (i.val ≠ 0 ∧ i.val+1 ≠ n) then 2 else 1 := by
    let p : Fin n := ⟨if i.val = 0 then n-1 else i.val-1, by split <;> omega⟩
    let q : Fin n := ⟨if i.val+1 = n then 0 else i.val+1, by split <;> omega⟩
    have full : cycle ∨ (i.val ≠ 0 ∧ i.val+1 ≠ n) → J i = {p,q} ∧ p ≠ q := by
      intro h
      constructor
      · ext j
        simp only [J,mem_filter,mem_univ,mem_insert,mem_singleton,Fin.ext_iff,p,q]
        split_ifs <;> grind
      · simp only [p,q, ne_eq, Fin.ext_iff]
        split_ifs <;> grind
    split
    · rename_i h
      obtain ⟨e,ne⟩ := full h
      simp [e,ne]
    · rename_i h
      have single : J i = {if i.val = 0 then q else p} := by
        ext j
        simp only [J,mem_filter,mem_univ,mem_singleton]
        split <;> simp only [p,q,Fin.ext_iff] <;> split_ifs <;> grind
      rw [single,card_singleton]
  refine ⟨F,?_,?_,?_,?_⟩
  · intro v u hu
    obtain ⟨i,j,rfl,rfl,h⟩ := pair v u hu
    rcases (mem_filter.mp h).2 with a | b | ⟨c,⟨s,t⟩|⟨s,t⟩⟩
    · exact path i j a
    · exact sym _ _ (path j i b)
    · exact close c i j s t
    · exact sym _ _ (close c j i s t)
  · intro v u hu
    obtain ⟨i,j,rfl,rfl,h⟩ := pair v u hu
    rw [eq]
    exact mem_image.mpr ⟨i,by simp [J] at h ⊢; tauto,rfl⟩
  · intro v
    by_cases h : ∃ i, f i = v
    · obtain ⟨i,rfl⟩ := h
      rw [eq,card_image_of_injective _ f.injective,cj]
      split <;> decide
    simp [F,h]
  · intro i
    rw [eq,card_image_of_injective _ f.injective,cj]

theorem starRamseyLower (k n : ℕ) (hk : 4 ≤ k) (cycle : Bool)
    (hn : (if cycle then 3 else 2) ≤ n) (t : ℕ) (hw : builderWin k n cycle t ∅ ∅) :
    let m : ℝ := ((k : ℝ)-1+1/((k : ℝ)+1))/4
    (if cycle then (n : ℝ)+m*n else (n : ℝ)-1+m*((n : ℝ)-2)) ≤ t := by
  classical
  let e : ℝ := 1/((k : ℝ)+1)
  let m : ℝ := ((k : ℝ)-1+e)/4
  have ep : 0 < e := by unfold e; positivity
  have em : 4*m = (k : ℝ)-1+e := by unfold m; ring
  have ek : ((k : ℝ)+1)*e = 1 := by unfold e; field_simp
  obtain ⟨W,zero,pos,rule⟩ := weights k hk m e em ep ek
  have start : ∀ F : ℕ → Finset ℕ, (∀ v u, u ∈ F v → (v,u) ∈ (∅ : Set (ℕ × ℕ))) →
      (∀ v u, u ∈ F v → v ∈ F u) → (∀ v, (F v).card ≤ 2) →
      ∀ U : Finset ℕ, (∑ v ∈ U, (W 0 False (F v).card + (F v).card)) ≤ 0 := by
    intro F hF _ _ U
    have empty (v) : F v = ∅ := eq_empty_iff_forall_notMem.mpr (fun u hu => hF v u hu)
    simp [empty,zero]
  obtain ⟨B,D,M,sym,mark,cap,inv,f,path,close⟩ :=
    playBound k n cycle W m pos rule t ∅ ∅ hw (fun _ => ∅) (fun _ => False) 0
      (by simp) (by simp) (by simp) (by simp) (by simp; omega) start
  obtain ⟨F,sub,sy,cf,cnt⟩ := blueCount n cycle hn B sym f path close
  have sum := inv F sub sy cf (univ.image f)
  rw [sum_image f.injective.injOn] at sum
  let P := fun i : Fin n => cycle = true ∨ (i.val ≠ 0 ∧ i.val+1 ≠ n)
  have le : (∑ i : Fin n, ((m+1) + (if P i then m+1 else 0))) ≤
      ∑ i : Fin n, (W (D (f i)).card (M (f i)) (F (f i)).card + (F (f i)).card) := by
    refine sum_le_sum fun i _ => ?_
    have ok : 0 < (F (f i)).card → M (f i) := by
      intro h
      obtain ⟨v,hv⟩ := card_pos.mp h
      exact mark _ _ (sub _ _ hv)
    have hg := pos _ _ _ (cap (f i)) (cf (f i)) ok
    have ci := cnt i
    change (F (f i)).card = if P i then 2 else 1 at ci
    split
    · rename_i h
      rw [if_pos h] at ci
      rw [hg.2.1 ci, ci]
      push_cast
      linarith
    · rename_i h
      rw [if_neg h] at ci
      rw [ci, Nat.cast_one]
      linarith only [hg.2.2]
  have total := le.trans sum
  rw [sum_add_distrib, sum_const, nsmul_eq_mul, card_univ, Fintype.card_fin, ← sum_filter,
    sum_const, nsmul_eq_mul] at total
  change (if cycle then (n : ℝ)+m*n else (n : ℝ)-1+m*((n : ℝ)-2)) ≤ t
  cases cycle
  · simp only [Bool.false_eq_true, if_false] at hn ⊢
    let a : Fin n := ⟨0,by omega⟩
    let b : Fin n := ⟨n-1,by omega⟩
    have ne : a ≠ b := by simp [a,b]; omega
    have mid : univ.filter P = (univ.erase a).erase b := by
      ext i
      simp [P,a,b,Fin.ext_iff]
      omega
    rw [mid,card_erase_of_mem (by simp [ne.symm]),card_erase_of_mem (mem_univ a),
        card_univ,Fintype.card_fin, Nat.cast_sub (by omega),Nat.cast_sub (by omega)] at total
    push_cast at total
    have mn : 0 ≤ m := by
      have h4 : (4 : ℝ) ≤ k := by exact_mod_cast hk
      linarith
    linarith only [total,mn]
  · have all : univ.filter P = univ := by ext i; simp [P]
    rw [all,card_univ,Fintype.card_fin] at total
    simp only [if_true]
    linarith

#print axioms starRamseyLower
