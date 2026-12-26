import KravitzCheck
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

open Finset KravitzCheck
open scoped Classical Pointwise

namespace KravitzWindow

/-- No `x, y, z` in `X` (equal ones allowed) have `x + y - 2 z = 42`. -/
def Avoid (X : Set ℤ) : Prop := ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, x + y - 2 * z ≠ 42

noncomputable def ind (X : Set ℤ) (t : ℤ) : ℕ := if t ∈ X then 1 else 0

/-- Number of elements of `X` in the `m` places from `a` on. -/
noncomputable def cnt (X : Set ℤ) (a : ℤ) (m : ℕ) : ℕ := ∑ j ∈ range m, ind X (a + j)

lemma ind_le (X : Set ℤ) (t : ℤ) : ind X t ≤ 1 := by unfold ind; split <;> omega

lemma cnt_zero (X : Set ℤ) (a : ℤ) : cnt X a 0 = 0 := by simp [cnt]

lemma cnt_add (X : Set ℤ) (a : ℤ) (m k : ℕ) : cnt X a (m + k) = cnt X a m + cnt X (a + m) k := by
  unfold cnt; rw [sum_range_add]; congr 1; refine sum_congr rfl fun j _ => ?_; push_cast; rw [add_assoc]

lemma cnt_succ (X : Set ℤ) (a : ℤ) (m : ℕ) : cnt X a (m + 1) = ind X a + cnt X (a + 1) m := by
  rw [add_comm m 1, cnt_add]; simp [cnt]

lemma cnt_le_split (X : Set ℤ) (a : ℤ) (m : ℕ) : cnt X a m ≤ cnt X a 21 + cnt X (a + 21) (m - 21) := by
  rcases le_total 21 m with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [cnt_add]; simp
  · have : cnt X a m ≤ cnt X a 21 := sum_le_sum_of_subset (range_mono h)
    omega

lemma popSpec_eq (k x : ℕ) : popSpec k x = ∑ r ∈ range k, (x.testBit r).toNat := by
  induction k with
  | zero => rfl
  | succ k ih => rw [popSpec, sum_range_succ, ih]

set_option maxRecDepth 100000 in
lemma table_get (x : ℕ) (h : x < 2048) : popTable[x]! = popSpec 11 x := by
  have h' : x < popTable.size := by unfold popTable; rw [Array.size_ofFn]; exact h
  rw [getElem!_pos popTable x h']; exact Array.getElem_ofFn _

lemma pop_eq (x : ℕ) (h : x < 2 ^ 22) : pop x = ∑ r ∈ range 21, (x.testBit r).toNat + (x.testBit 21).toNat := by
  have h1 : x &&& 2047 = x % 2048 := Nat.and_two_pow_sub_one_eq_mod x 11
  have h2 : x >>> 11 < 2048 := by rw [Nat.shiftRight_eq_div_pow]; omega
  unfold pop
  rw [h1, table_get _ (Nat.mod_lt _ (by norm_num)), table_get _ h2, popSpec_eq, popSpec_eq, ← sum_range_succ,
    show 21 + 1 = 11 + 11 from rfl, sum_range_add]
  congr 1
  · refine sum_congr rfl fun r hr => ?_
    rw [show 2048 = 2 ^ 11 from rfl, Nat.testBit_mod_two_pow]; simp [mem_range.mp hr]

lemma mask_testBit (r : ℕ) : mask.testBit r = decide (r < 21) := Nat.testBit_two_pow_sub_one (n := 21) (i := r)

lemma low63_testBit (r : ℕ) : low63.testBit r = decide (r < 63) := Nat.testBit_two_pow_sub_one (n := 63) (i := r)

lemma top_testBit (r : ℕ) : top.testBit r = decide (42 = r) := Nat.testBit_two_pow (n := 42) (m := r)

/-- The choice of the free places in one word. -/
def choice (G p1 p2 : ℕ) : ℕ := mask ^^^ ((G &&& mask) ||| p1 ||| p2)

lemma choice_testBit {G p1 p2 r : ℕ} (hr : r < 21) :
    (choice G p1 p2).testBit r = (!G.testBit r && !p1.testBit r && !p2.testBit r) := by
  simp only [choice, Nat.testBit_xor, Nat.testBit_or, Nat.testBit_and, mask_testBit, hr, decide_true]
  cases G.testBit r <;> cases p1.testBit r <;> cases p2.testBit r <;> rfl

lemma choice_lt {G p1 p2 : ℕ} (h1 : p1 < 2 ^ 21) (h2 : p2 < 2 ^ 21) : choice G p1 p2 < 2 ^ 21 :=
  Nat.xor_lt_two_pow (by norm_num [mask])
    (Nat.or_lt_two_pow (Nat.or_lt_two_pow (Nat.and_lt_two_pow _ (by norm_num [mask])) h1) h2)

/-- Credit for one residue class: 1 if the greedy choice waits longer than `X`. -/
noncomputable def cr (X : Set ℤ) (i : ℤ) (p1 p2 : ℕ) (r : ℕ) : ℕ :=
  if (p1.testBit r = true ∧ i - 21 + r ∉ X) ∨ (p1.testBit r = false ∧ p2.testBit r = true ∧ i - 21 + r ∉ X ∧ i - 42 + r ∉ X)
  then 1 else 0

lemma word_step {X : Set ℤ} (hX : Avoid X) (i : ℤ) (G p1 p2 : ℕ) (h1 : p1 < 2 ^ 21) (h2 : p2 < 2 ^ 21)
    (hG : ∀ e : ℕ, G.testBit e = true → i + e ∉ X) :
    cnt X i 21 + ∑ r ∈ range 21, cr X (i + 21) (choice G p1 p2) p1 r ≤
      pop (choice G p1 p2) + ∑ r ∈ range 21, cr X i p1 p2 r := by
  have hc := choice_lt (G := G) h1 h2
  rw [pop_eq _ (by omega), Nat.testBit_lt_two_pow hc]
  simp only [Bool.toNat_false, add_zero]
  unfold cnt
  rw [← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum fun r hr => ?_
  have hr := mem_range.mp hr
  have a1 : i + r ∈ X → i - 21 + r ∉ X := fun a b => hX _ a _ a _ b (by ring)
  have a2 : i + r ∈ X → i - 42 + r ∉ X := fun a b => hX _ a _ b _ b (by ring)
  have a3 := hG r
  unfold cr ind
  rw [choice_testBit hr, show i + 21 - 21 + (r : ℤ) = i + r by ring, show i + 21 - 42 + (r : ℤ) = i - 21 + r by ring]
  by_cases x0 : i + (r : ℤ) ∈ X <;> by_cases x1 : i - 21 + (r : ℤ) ∈ X <;> by_cases x2 : i - 42 + (r : ℤ) ∈ X <;>
    cases hg : G.testBit r <;> cases hp1 : p1.testBit r <;> cases hp2 : p2.testBit r <;> simp_all

/-- The entries of the table below `n` are upper bounds for all sets without solutions. -/
def Good (f : Array ℕ) (n : ℕ) : Prop := ∀ m < n, ∀ X, Avoid X → ∀ a, cnt X a m ≤ f[m]!

lemma cut_sound {f : Array ℕ} {n : ℕ} (hf : Good f n) {X : Set ℤ} (hX : Avoid X) :
    ∀ (k j G F p1 p2 m need : ℕ) (i : ℤ), m ≤ n → 0 < n → p1 < 2 ^ 21 → p2 < 2 ^ 21 →
      (∀ e : ℕ, G.testBit e = true → i + e ∉ X) → (∀ e : ℕ, F.testBit e = true → i + 21 * j + e ∉ X) →
      cut f k j G F p1 p2 m need = true → cnt X i m < need + ∑ r ∈ range 21, cr X i p1 p2 r := by
  intro k
  induction k with
  | zero => intro j G F p1 p2 m need i _ _ _ _ _ _ h; simp [cut] at h
  | succ k ih =>
    intro j G F p1 p2 m need i hm hn h1 h2 hG hF h
    cases j with
    | zero =>
      rw [cut] at h
      refine ih 3 _ _ p1 p2 m need i hm hn h1 h2 (fun e he => ?_) (fun e he => ?_) h
      · rw [Nat.testBit_and, Bool.and_eq_true] at he
        simpa using hF e he.1
      · rw [Nat.testBit_shiftRight] at he
        have := hF _ he
        push_cast only [Nat.cast_add, Nat.cast_ofNat, Nat.cast_zero] at this
        rwa [show i + 21 * ((3 : ℕ) : ℤ) + (e : ℤ) = i + 21 * 0 + (63 + e) by push_cast; ring]
    | succ j =>
      rw [cut] at h
      have hw := word_step hX i G p1 p2 h1 h2 hG
      have hs := cnt_le_split X i m
      have hc := choice_lt (G := G) h1 h2
      change (if need ≤ pop (choice G p1 p2) then false else if f[m - 21]! < need - pop (choice G p1 p2) then true else
        cut f k j (G >>> 21) F (choice G p1 p2) p1 (m - 21) (need - pop (choice G p1 p2))) = true at h
      split_ifs at h with q1 q2
      · have := hf (m - 21) (by omega) X hX (i + 21)
        omega
      · have := ih j _ _ _ _ (m - 21) _ (i + 21) (by omega) hn hc h1 (fun e he => ?_) (fun e he => ?_) h
        · omega
        · rw [Nat.testBit_shiftRight] at he
          have := hG _ he
          push_cast at this
          rwa [add_assoc]
        · have := hF e he
          push_cast at this
          rwa [show i + 21 + 21 * (j : ℤ) + e = i + 21 * (j + 1) + e by ring]

/-- What the three numbers of a state at place `i` say about `X`. -/
structure Inv (X : Set ℤ) (i : ℤ) (R Q F : ℕ) : Prop where
  r : ∀ d : ℕ, R.testBit d = true → i - d ∈ X
  q : ∀ e : ℕ, Q.testBit e = true → ∃ w ∈ X, (e : ℤ) = 42 + 2 * w - 2 * i
  f : ∀ e : ℕ, F.testBit e = true → i + e ∉ X

lemma Inv.next {X : Set ℤ} {i : ℤ} {R Q F : ℕ} (h : Inv X i R Q F) : Inv X (i + 1) (R <<< 1) (Q >>> 2) (F >>> 1) := by
  refine ⟨fun d hd => ?_, fun e he => ?_, fun e he => ?_⟩
  · rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at hd
    have := h.r _ hd.2
    rwa [show i - ((d - 1 : ℕ) : ℤ) = i + 1 - d by omega] at this
  · rw [Nat.testBit_shiftRight] at he
    obtain ⟨w, hw, h2⟩ := h.q _ he
    exact ⟨w, hw, by push_cast at h2; linarith⟩
  · rw [Nat.testBit_shiftRight] at he
    have := h.f _ he
    push_cast at this
    rwa [add_assoc]

lemma Inv.take {X : Set ℤ} (hX : Avoid X) {i : ℤ} {R Q F : ℕ} (h : Inv X i R Q F) (hi : i ∈ X) :
    Inv X i (R ||| 1) (Q ||| top) (F ||| ((R ||| 1) <<< 42) ||| ((Q ||| top) ||| 2097152)) := by
  have hr : ∀ d : ℕ, (R ||| 1).testBit d = true → i - d ∈ X := fun d hd => by
    rw [Nat.testBit_or, Bool.or_eq_true] at hd
    rcases hd with hd | hd
    · exact h.r d hd
    · have : d = 0 := by
        rw [show (1 : ℕ) = 2 ^ 0 from rfl, Nat.testBit_two_pow, decide_eq_true_eq] at hd; exact hd.symm
      subst this; simpa using hi
  have hq : ∀ e : ℕ, (Q ||| top).testBit e = true → ∃ w ∈ X, (e : ℤ) = 42 + 2 * w - 2 * i := fun e he => by
    rw [Nat.testBit_or, Bool.or_eq_true, top_testBit, decide_eq_true_eq] at he
    rcases he with he | he
    · exact h.q e he
    · exact ⟨i, hi, by subst he; push_cast; ring⟩
  refine ⟨hr, hq, fun e he hx => ?_⟩
  rw [Nat.testBit_or, Nat.testBit_or, Nat.testBit_or, Bool.or_eq_true, Bool.or_eq_true, Bool.or_eq_true] at he
  rcases he with (he | he) | (he | he)
  · exact h.f e he hx
  · rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at he
    have := hr _ he.2
    exact hX _ hx _ this _ hi (by have := he.1; push_cast [Nat.cast_sub this]; ring)
  · obtain ⟨w, hw, h2⟩ := hq e he
    exact hX _ hx _ hi _ hw (by rw [h2]; ring)
  · rw [show (2097152 : ℕ) = 2 ^ 21 from rfl, Nat.testBit_two_pow, decide_eq_true_eq] at he
    exact hX _ hx _ hx _ hi (by subst he; push_cast; ring)

lemma go_sound {f : Array ℕ} {n : ℕ} (hf : Good f n) (hn : 0 < n) {X : Set ℤ} (hX : Avoid X) {L : ℤ} (hL : L ∈ X) :
    ∀ (m need R Q F : ℕ) (i : ℤ), m < n → i + m = L + 1 → Inv X i R Q F →
      go f m need R Q F = true → cnt X i m < need := by
  intro m
  induction m with
  | zero => intro need R Q F i _ _ _ h; rw [cnt_zero]; simpa [go] using h
  | succ m ih =>
    intro need R Q F i hm hiL hI h
    have hiL' : i + 1 + m = L + 1 := by push_cast at hiL; linarith
    rw [go] at h
    split_ifs at h with q0 q1 q2 q3
    · exact lt_of_le_of_lt (hf _ hm X hX i) q0
    · have h0 := hI.f 0 (by rw [Nat.testBit_zero]; simpa using q1)
      have := ih _ _ _ _ _ (by omega) hiL' hI.next h
      rw [cnt_succ, ind, if_neg (by simpa using h0)]; omega
    · have := cut_sound hf hX 31 0 0 F 0 0 (m + 1) need i hm.le hn (by norm_num) (by norm_num)
        (fun e he => by simp at he) (fun e he => by simpa using hI.f e he) q2
      simpa [cr] using this
    · simp only [Bool.and_eq_true, Bool.or_eq_true] at h
      rw [cnt_succ]
      by_cases hi : i ∈ X
      · have hT := hI.take hX hi
        rcases h.1 with h1 | h1
        · exact absurd (by rw [show i + (m : ℤ) = L by linarith]; exact hL) (hT.f m h1)
        · have := ih _ _ _ _ _ (by omega) hiL' hT.next h1
          rw [ind, if_pos hi]; omega
      · have := ih _ _ _ _ _ (by omega) hiL' hI.next h.2
        rw [ind, if_neg hi]; omega

lemma step_sound {f : Array ℕ} {n : ℕ} (hf : Good f n) (hn : 0 < n) (h : step f n = true) : Good f (n + 1) := by
  intro m hm X hX a
  rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
  · exact hf m hm X hX a
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  unfold step at h
  simp only [Nat.add_sub_cancel, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  obtain ⟨hle, h⟩ := h
  have e1 := hf k (by omega) X hX (a + 1)
  have e2 := hf k (by omega) X hX a
  have s1 := cnt_succ X a k
  have s2 := cnt_add X a k 1
  have s3 : cnt X (a + k) 1 = ind X (a + k) := by simp [cnt]
  have b1 := ind_le X a
  rcases h with h | h
  · omega
  by_contra hc
  have ha : a ∈ X := by
    by_contra hx
    have : ind X a = 0 := if_neg hx
    omega
  have hl : a + k ∈ X := by
    by_contra hx
    have : ind X (a + k) = 0 := if_neg hx
    omega
  set Y : Set ℤ := {x | x ∈ X ∧ x < a + (k + 1 : ℕ)} with hY
  have hYX : Avoid Y := fun x hx y hy z hz => hX x hx.1 y hy.1 z hz.1
  have haY : a ∈ Y := ⟨ha, by show a < a + ((k + 1 : ℕ) : ℤ); omega⟩
  have hlY : a + k ∈ Y := ⟨hl, by show a + (k : ℤ) < a + ((k + 1 : ℕ) : ℤ); omega⟩
  have hcnt : cnt Y (a + 1) k = cnt X (a + 1) k := by
    refine sum_congr rfl fun j hj => ?_
    have hj := mem_range.mp hj
    unfold ind
    have : (a + 1 + (j : ℤ) ∈ Y) ↔ (a + 1 + (j : ℤ) ∈ X) := ⟨fun h => h.1, fun h => ⟨h, by show a + 1 + (j : ℤ) < a + ((k + 1 : ℕ) : ℤ); omega⟩⟩
    simp only [this]
  have hI0 : Inv Y a 0 0 (mask <<< (k + 1)) := by
    refine ⟨fun d hd => by simp at hd, fun e he => by simp at he, fun e he hx => ?_⟩
    rw [Nat.testBit_shiftLeft, Bool.and_eq_true, decide_eq_true_eq] at he
    have := hx.2
    have := he.1
    omega
  have hT := hI0.take hYX haY
  rw [Nat.zero_or, Nat.zero_or] at hT
  rcases h with h | h
  · exact hT.f k h hlY
  · have := go_sound hf hn hYX hlY k _ _ _ _ (a + 1) (by omega) (by ring) hT.next h
    have : ind X a = 1 := if_pos ha
    omega

lemma steps_sound {f : Array ℕ} {a : ℕ} (hf : Good f a) (ha : 0 < a) : ∀ k, steps f a k = true → Good f (a + k)
  | 0, _ => hf
  | k + 1, h => by
    rw [steps, Bool.and_eq_true] at h
    exact step_sound (steps_sound hf ha k h.1) (Nat.add_pos_left ha k) h.2

lemma good_one {f : Array ℕ} : Good f 1 := by
  intro m hm X _ a
  obtain rfl : m = 0 := by omega
  simp [cnt_zero]

/-! ### The parameter of the source, and the density bound -/

/-- `X + X - 2 X` for a finite set of integers. -/
def sumsetInt (X : Finset ℤ) : Finset ℤ := X + X - X.image (2 * ·)

/-- `Δ_{d,0}(Y)`: the largest size of a set `X ⊆ Y` with `d ∉ X + X - 2 X`. -/
noncomputable def localMaxInt (d : ℤ) (Y : Finset ℤ) : ℕ :=
  sSup {k : ℕ | ∃ X : Finset ℤ, X ⊆ Y ∧ d ∉ sumsetInt X ∧ #X = k}

/-- `A + A - 2 A` in the integers modulo `n`. -/
def sumsetMod {n : ℕ} (A : Finset (ZMod n)) : Finset (ZMod n) := A + A - (2 : ZMod n) • A

lemma avoid_iff (X : Finset ℤ) : (42 : ℤ) ∉ sumsetInt X ↔ Avoid (X : Set ℤ) := by
  unfold sumsetInt Avoid
  simp only [mem_sub, mem_add, mem_image, mem_coe, not_exists, not_and]
  constructor
  · intro h x hx y hy z hz e
    exact h _ ⟨x, hx, y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ e
  · rintro h _ ⟨x, hx, y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ e
    exact h x hx y hy z hz e

lemma card_eq_cnt (X : Finset ℤ) (m : ℕ) (h : X ⊆ Icc 0 ((m : ℤ) - 1)) : #X = cnt X 0 m := by
  unfold cnt ind
  have key : ∑ j ∈ range m, (if (0 : ℤ) + (j : ℤ) ∈ (X : Set ℤ) then 1 else 0) = #((range m).filter fun j : ℕ => (0 : ℤ) + (j : ℤ) ∈ (X : Set ℤ)) := by
    rw [Finset.card_filter]
  refine Eq.trans ?_ (Eq.trans key.symm (sum_congr rfl fun j _ => by congr))
  refine card_bij (fun x _ => x.toNat) (fun x hx => ?_) (fun x hx y hy e => ?_) (fun j hj => ?_)
  · have := mem_Icc.mp (h hx)
    simp only [mem_filter, mem_range, mem_coe, zero_add]
    exact ⟨by omega, by rwa [Int.toNat_of_nonneg this.1]⟩
  · have := mem_Icc.mp (h hx); have := mem_Icc.mp (h hy); omega
  · simp only [mem_filter, mem_range, mem_coe, zero_add] at hj
    exact ⟨j, hj.2, by simp⟩

/-- The value of `Δ_{42,0}` on `{0, …, m-1}` for `m = 11 q` from the table and the periodic example. -/
lemma localMax_of_good {f : Array ℕ} {m v : ℕ} (hf : Good f (m + 1)) (hv : f[m]! = v)
    (hc : #((Icc (0 : ℤ) ((m : ℤ) - 1)).filter fun x => x % 11 = 0 ∨ x % 11 = 4 ∨ x % 11 = 8) = v) :
    localMaxInt 42 (Icc 0 ((m : ℤ) - 1)) = v := by
  refine le_antisymm (csSup_le' ?_) (le_csSup ⟨v, ?_⟩ ?_)
  · rintro _ ⟨X, h1, h2, rfl⟩
    rw [card_eq_cnt X m h1, ← hv]
    exact hf m (by omega) _ ((avoid_iff X).mp h2) 0
  · rintro _ ⟨X, h1, h2, rfl⟩
    rw [card_eq_cnt X m h1, ← hv]
    exact hf m (by omega) _ ((avoid_iff X).mp h2) 0
  · refine ⟨_, filter_subset _ _, (avoid_iff _).mpr ?_, hc⟩
    intro x hx y hy z hz e
    simp only [coe_filter, Set.mem_ofPred_eq] at hx hy hz
    omega

lemma sum_range_zmod {n : ℕ} [NeZero n] (g : ZMod n → ℕ) : ∑ t ∈ range n, g (t : ZMod n) = ∑ z, g z := by
  refine sum_bij' (fun t _ => (t : ZMod n)) (fun z _ => z.val) ?_ ?_ ?_ ?_ ?_
  · simp
  · intro z _; exact mem_range.mpr (ZMod.val_lt z)
  · intro t ht; exact ZMod.val_cast_of_lt (mem_range.mp ht)
  · intro z _; exact ZMod.natCast_zmod_val z
  · simp

/-- From a window of length `m` with at most `v` elements to the cyclic groups. -/
lemma density_of_window {m v : ℕ} (hw : ∀ X, Avoid X → ∀ a, cnt X a m ≤ v) {n : ℕ} [NeZero n] {A : Finset (ZMod n)}
    (hA : (42 : ZMod n) ∉ sumsetMod A) : m * #A ≤ v * n := by
  set X : Set ℤ := {x | (x : ZMod n) ∈ A} with hXd
  have hX : Avoid X := by
    intro x hx y hy z hz e
    refine hA ?_
    unfold sumsetMod
    refine mem_sub.mpr ⟨_, mem_add.mpr ⟨_, hx, _, hy, rfl⟩, _, smul_mem_smul_finset hz, ?_⟩
    have := congrArg (fun t : ℤ => (t : ZMod n)) e
    push_cast at this
    simpa [smul_eq_mul] using this
  have h1 : ∑ t ∈ range n, cnt X t m ≤ v * n := by
    calc _ ≤ ∑ _t ∈ range n, v := sum_le_sum fun t _ => hw X hX t
      _ = v * n := by simp [mul_comm]
  have h2 : ∑ t ∈ range n, cnt X t m = m * #A := by
    unfold cnt
    rw [sum_comm]
    have : ∀ j ∈ range m, ∑ t ∈ range n, ind X ((t : ℤ) + j) = #A := by
      intro j _
      have := sum_range_zmod (n := n) (fun z => if z + (j : ZMod n) ∈ A then 1 else 0)
      have h3 : ∑ t ∈ range n, ind X ((t : ℤ) + j) = ∑ z : ZMod n, if z + (j : ZMod n) ∈ A then 1 else 0 := by
        rw [← this]
        refine sum_congr rfl fun t _ => ?_
        simp [ind, hXd]
      have h4 : (∑ z : ZMod n, if z + (j : ZMod n) ∈ A then 1 else 0) = ∑ z : ZMod n, if z ∈ A then 1 else 0 :=
        Fintype.sum_equiv (Equiv.addRight (j : ZMod n)) _ _ (fun z => rfl)
      rw [h3, h4]; simp
    rw [sum_congr rfl this]; simp
  omega

/-- For a prime `p ∤ 42`, one missing residue may be moved to 42. -/
lemma density_prime {p : ℕ} [NeZero p] (hp : p.Prime) (h42 : (42 : ZMod p) ≠ 0) {A : Finset (ZMod p)} (hA : sumsetMod A ≠ univ)
    {u v : ℕ} (h : ∀ B : Finset (ZMod p), (42 : ZMod p) ∉ sumsetMod B → u * #B ≤ v * p) : u * #A ≤ v * p := by
  have := Fact.mk hp
  obtain ⟨c, hc⟩ : ∃ c, c ∉ sumsetMod A := by
    by_contra hh; push Not at hh; exact hA (eq_univ_iff_forall.mpr hh)
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · simp
  have mem : ∀ (B : Finset (ZMod p)) (t : ZMod p), t ∈ sumsetMod B ↔ ∃ x ∈ B, ∃ y ∈ B, ∃ z ∈ B, x + y - 2 * z = t := by
    intro B t
    simp only [sumsetMod, mem_sub, mem_add, mem_smul_finset, smul_eq_mul]
    constructor
    · rintro ⟨_, ⟨x, hx, y, hy, rfl⟩, _, ⟨z, hz, rfl⟩, e⟩; exact ⟨x, hx, y, hy, z, hz, e⟩
    · rintro ⟨x, hx, y, hy, z, hz, e⟩; exact ⟨_, ⟨x, hx, y, hy, rfl⟩, _, ⟨z, hz, rfl⟩, e⟩
  have hc0 : c ≠ 0 := by
    rintro rfl; exact hc ((mem A 0).mpr ⟨a, ha, a, ha, a, ha, by ring⟩)
  have hk : (42 * c⁻¹ : ZMod p) ≠ 0 := mul_ne_zero h42 (inv_ne_zero hc0)
  have := h (A.image (42 * c⁻¹ * ·)) (by
    rw [mem]
    rintro ⟨_, hx, _, hy, _, hz, e⟩
    obtain ⟨x, hx', rfl⟩ := mem_image.mp hx
    obtain ⟨y, hy', rfl⟩ := mem_image.mp hy
    obtain ⟨z, hz', rfl⟩ := mem_image.mp hz
    refine hc ((mem A c).mpr ⟨x, hx', y, hy', z, hz', ?_⟩)
    have e2 : (42 * c⁻¹) * (x + y - 2 * z) = (42 * c⁻¹) * c := by
      rw [mul_assoc 42 c⁻¹ c, inv_mul_cancel₀ hc0, mul_one]; linear_combination e
    exact mul_left_cancel₀ hk e2)
  rwa [card_image_of_injective _ (mul_right_injective₀ hk)] at this

end KravitzWindow
