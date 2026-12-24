import Subtr041.Places
import Mathlib.Data.Int.Interval

/-!
# Theorem 1 of AMR-2026-041: the preperiod

`lastTurn` is the number `E` of the paper, `Sel` and `Cw` are its table, and `LeastPre g L` says that `L` is the least preperiod.

`theorem1_041`: with condition (1), `ℓ = 0` if `E = 0`, and `ℓ = Ec + max_w (w + 1 + a C_w)` if `E ≥ 1`.
-/

namespace Subtr041

open Subtr035

/-- `D`: the last turn in which some particle is hit, and 0 if there is none. By `lastHit_spec` the set is bounded, and `D` is
in it if `D ≥ 1`. -/
noncomputable def lastHit (m a j s : ℤ) : ℕ := sSup {t : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Hit m a j s t w}

/-- `l`: the largest life in class S. By `topLife_spec` it is attained if class S survives. -/
noncomputable def topLife (m a j s : ℤ) : ℕ := sSup {l : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ ¬ clO m a j s w ∧ life m a j s w = l}

open Classical in
/-- `E = max(D, l - 1)` if class S survives, and `E = D` otherwise. -/
noncomputable def lastTurn (m a j s : ℤ) : ℕ :=
  if SurvS m a j s then max (lastHit m a j s) (topLife m a j s - 1) else lastHit m a j s

open Classical in
/-- The particles `w` in the table of Theorem 1. -/
def Sel (m a j s : ℤ) (w : ℤ) : Prop :=
  if SurvS m a j s then selS m a j s (lastTurn m a j s) (topLife m a j s) w
  else if SurvO m a j s then selO m a j s (lastTurn m a j s) w
  else Hit m a j s (lastTurn m a j s) w

open Classical in
/-- The numbers `C_w` in the table of Theorem 1. -/
noncomputable def Cw (m a j s : ℤ) (w : ℤ) : ℤ :=
  if SurvS m a j s then cS m a j s (lastTurn m a j s) (topLife m a j s) w
  else if SurvO m a j s then cO m a j s (lastTurn m a j s) w
  else cN m a j s (lastTurn m a j s) w

/-- `L` is the least preperiod of `g`: from `L` on, and from no earlier place on, `g` has its least eventual period. -/
def LeastPre (g : ℕ → ℕ) (L : ℕ) : Prop :=
  ∃ p, IsLeast {q | EvPer g q} p ∧ IsLeast {N | ∀ n, N ≤ n → g (n + p) = g n} L

/-- It is enough to look at one eventual period. -/
theorem leastPre_of {g : ℕ → ℕ} {P L : ℕ} (hP : 0 < P) (h : ∀ n, L ≤ n → g (n + P) = g n)
    (h' : ∀ n, n + 1 = L → g (n + P) ≠ g n) : LeastPre g L := by
  have hE : EvPer g P := ⟨hP, L, h⟩
  obtain ⟨p, hp⟩ := exists_least hE
  refine ⟨p, hp, hp.1.from hP h, fun N hN => ?_⟩
  by_contra hc
  exact h' (L - 1) (by omega) (hE.from hp.1.1 hN (L - 1) (by omega))

/-- The last place with a difference is the largest of the places of the selected particles. -/
theorem assemble {g : ℕ → ℕ} {P c a E : ℕ} {k : ℤ} {S : ℤ → Prop} {C : ℤ → ℤ} (hP : 0 < P) (hE : k * a ≤ E * c)
    (R : ∀ n, (E + 2) * c ≤ n + P → g (n + P) = g n)
    (U : ∀ n : ℕ, (E * c : ℤ) ≤ n + k * a → n + P < (E + 2) * c → g (n + P) ≠ g n →
      ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ S w ∧ (n : ℤ) ≤ E * c + w + a * C w)
    (V : ∀ w : ℤ, 0 ≤ w → w < a → S w → -k ≤ C w ∧ ∀ n : ℕ, (n : ℤ) = E * c + w + a * C w → g (n + P) ≠ g n)
    (hne : ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ S w) :
    ∃ M : ℤ, IsGreatest {v | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ S w ∧ v = w + 1 + a * C w} M ∧ ∃ L : ℕ, (L : ℤ) = E * c + M ∧ LeastPre g L := by
  classical
  have hfin : ((Finset.Ico (0 : ℤ) a).filter S).Nonempty := by
    obtain ⟨w, w0, w1, hw⟩ := hne
    exact ⟨w, by simp [w0, w1, hw]⟩
  obtain ⟨w, hw, hmax⟩ := Finset.exists_max_image _ (fun w => w + 1 + a * C w) hfin
  simp only [Finset.mem_filter, Finset.mem_Ico] at hw hmax
  obtain ⟨⟨w0, w1⟩, hS⟩ := hw
  obtain ⟨hk, hV⟩ := V w w0 w1 hS
  have h1 : -(k * a) ≤ a * C w := by
    have := mul_le_mul_of_nonneg_left hk (show (0 : ℤ) ≤ a by omega); linarith
  obtain ⟨L, hL⟩ : ∃ L : ℕ, (L : ℤ) = E * c + (w + 1 + a * C w) := ⟨(E * c + (w + 1 + a * C w)).toNat, Int.toNat_of_nonneg (by linarith)⟩
  refine ⟨w + 1 + a * C w, ⟨⟨w, w0, w1, hS, rfl⟩, ?_⟩, L, hL, leastPre_of hP ?_ ?_⟩
  · rintro v ⟨w', a0, a1, hS', rfl⟩
    exact hmax w' ⟨⟨a0, a1⟩, hS'⟩
  · intro n hn
    by_contra hc
    have hlt : n + P < (E + 2) * c := by by_contra h; exact hc (R n (by omega))
    have hn' : (L : ℤ) ≤ n := by exact_mod_cast hn
    obtain ⟨w', a0, a1, hS', hle⟩ := U n (by linarith) hlt hc
    have := hmax w' ⟨⟨a0, a1⟩, hS'⟩
    linarith
  · intro n hn
    have hn' : (n : ℤ) + 1 = L := by exact_mod_cast hn
    exact hV n (by linarith)

section
variable {m a e s : ℕ} {g : ℕ → ℕ} {q j : ℤ}

theorem lastHit_spec (hm : 2 ≤ m) (hs : s < a) (he : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) :
    (∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ lastHit m a j s) ∧ (lastHit m a j s : ℤ) ≤ 2 * m - 1 ∧
    (1 ≤ lastHit m a j s → ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Hit m a j s (lastHit m a j s) w) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hb : ∀ t ∈ {t : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ Hit m a j s t w}, t ≤ 2 * m - 1 := by
    rintro t ⟨w, -, -, h⟩
    have := hit_le hm' (by positivity) (by exact_mod_cast hs) he h0 h1 h; omega
  have hbd : BddAbove {t : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ Hit m a j s t w} := ⟨_, hb⟩
  rcases Set.eq_empty_or_nonempty {t : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ Hit m a j s t w} with h | h
  · have hz : lastHit m a j s = 0 := by unfold lastHit; rw [h]; simp
    refine ⟨fun t w w0 w1 hw => ?_, by rw [hz]; push_cast; omega, fun h => by omega⟩
    have : t ∈ {t : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ Hit m a j s t w} := ⟨w, w0, w1, hw⟩
    rw [h] at this; exact absurd this (Set.notMem_empty _)
  · have hmem := Nat.sSup_mem h hbd
    exact ⟨fun t w w0 w1 hw => le_csSup hbd ⟨w, w0, w1, hw⟩, by have := hb _ hmem; unfold lastHit; omega, fun _ => hmem⟩

theorem topLife_spec (hm : 2 ≤ m) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) (h : SurvS m a j s) :
    (∀ w : ℤ, 0 ≤ w → w < a → ¬ clO m a j s w → life m a j s w ≤ topLife m a j s) ∧ 1 ≤ topLife m a j s ∧ topLife m a j s ≤ m ∧
    ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ ¬ clO m a j s w ∧ life m a j s w = topLife m a j s := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hb : ∀ l ∈ {l : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ ¬ clO m a j s w ∧ life m a j s w = l}, l ≤ m := by
    rintro l ⟨w, -, -, -, hl⟩
    have := (life_bd (a := (a : ℤ)) (s := s) hm' h0 h1 w).2; omega
  have hbd : BddAbove {l : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ ¬ clO m a j s w ∧ life m a j s w = l} := ⟨_, hb⟩
  have key : ∀ w : ℤ, 0 ≤ w → w < a → ¬ clO m a j s w → life m a j s w ≤ topLife m a j s := by
    intro w w0 w1 c
    have hl := (life_bd (a := (a : ℤ)) (s := s) hm' h0 h1 w).1
    obtain ⟨l, hl'⟩ : ∃ l : ℕ, life m a j s w = l := ⟨(life m a j s w).toNat, (Int.toNat_of_nonneg hl).symm⟩
    have : l ≤ topLife m a j s := le_csSup hbd ⟨w, w0, w1, c, hl'⟩
    rw [hl']; exact_mod_cast this
  obtain ⟨w, w0, w1, c, hw⟩ := h
  have hpos : 0 < life m a j s w := by
    have := hw 0
    have hl := (life_bd (a := (a : ℤ)) (s := s) hm' h0 h1 w).1
    unfold loss at this; simp only [B] at this; rw [if_neg c] at this; push_cast at this
    rcases hl.lt_or_eq with h | h
    · exact h
    · rw [← h] at this; simp at this
  have hne : {l : ℕ | ∃ w : ℤ, 0 ≤ w ∧ w < (a : ℤ) ∧ ¬ clO m a j s w ∧ life m a j s w = l}.Nonempty :=
    ⟨(life m a j s w).toNat, w, w0, w1, c, (Int.toNat_of_nonneg hpos.le).symm⟩
  have hmem := Nat.sSup_mem hne hbd
  have hk := key w w0 w1 c
  exact ⟨key, by omega, hb _ hmem, hmem⟩

/-- If class S survives, `g(n + c + a) = g(n)` for `n + c + a ≥ (E + 2)c`. -/
theorem caseS (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) {E l : ℕ}
    (he : (2 * m + 2) * (E + 1) + (m + 3) * (2 * m + 1) ≤ e)
    (hD : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E) (hS : SurvS m a j s)
    (hl : ∀ w : ℤ, 0 ≤ w → w < a → ¬ clO m a j s w → life m a j s w ≤ l) (hlE : l ≤ E + 1) :
    ∀ n, (E + 2) * (e * a + s) ≤ n + (e * a + s + 1 * a) → g (n + (e * a + s + 1 * a)) = g n := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  intro n hn
  have := relation hm hs hg (T := E) (δ := 1) (ε := 1) he (by omega)
    (fun x x0 x1 => sg_of_S hm' hs0 hs1 he' h0 h1 hD hS le_rfl x0 x1)
    (fun x x0 x1 => by
      obtain ⟨w, w0, w1, rfl⟩ := col_surj hs0 hs1 E x x0 x1
      by_cases al : loss m a j s E w < life m a j s w
      · have hst := state_alive hm' hs0 hs1 he' h0 h1 al
        have c : ¬ clO m a j s w := fun c => not_both hm' hs0 hs1 he' h0 h1 hD hS
          ((cls_of_alive hm' hs0 hs1 he' h0 h1 hD le_rfl w0 w1 al).1 c)
        have := hl w w0 w1 c
        rw [if_neg c, show min (m : ℤ) (m + 1 - life m a j s w + E) = m by omega] at hst
        rw [hst]
        refine ⟨?_, fun w => by simp [del, shift]⟩
        simp only [next, if_true]; congr 1; omega
      · rw [(dead_iff hm' hs0 hs1 he' h0 h1 E w).2 al]
        exact ⟨rfl, fun w => by simp [del]⟩)
    (n + (e * a + s + 1 * a)) hn
  rwa [Nat.add_sub_cancel] at this

/-- If class O survives, `g(n + c + ka) = g(n)` for `n + c + ka ≥ (E + 2)c`. -/
theorem caseO (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) {E : ℕ}
    (he : (2 * m + 2) * (E + 1) + (m + 3) * (2 * m + 1) ≤ e)
    (hD : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E) (hO : SurvO m a j s) :
    ∀ n, (E + 2) * (e * a + s) ≤ n + (e * a + s + 2 * m * a) → g (n + (e * a + s + 2 * m * a)) = g n := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  intro n hn
  have := relation hm hs hg (T := E) (δ := 2 * m) (ε := -1) he le_rfl
    (fun x x0 x1 => sg_of_O hm' hs0 hs1 he' h0 h1 hD hO le_rfl x0 x1)
    (fun x x0 x1 => by
      obtain ⟨w, w0, w1, rfl⟩ := col_surj hs0 hs1 E x x0 x1
      by_cases al : loss m a j s E w < life m a j s w
      · have hst := state_alive hm' hs0 hs1 he' h0 h1 al
        have c : clO m a j s w := by
          by_contra c
          exact not_both hm' hs0 hs1 he' h0 h1 hD ((cls_of_alive hm' hs0 hs1 he' h0 h1 hD le_rfl w0 w1 al).2 c) hO
        rw [if_pos c] at hst
        rw [hst]
        exact ⟨rfl, fun w => by simp [del, shift]⟩
      · rw [(dead_iff hm' hs0 hs1 he' h0 h1 E w).2 al]
        exact ⟨rfl, fun w => by simp [del]⟩)
    (n + (e * a + s + 2 * m * a)) hn
  rwa [Nat.add_sub_cancel] at this

/-- If no class survives, all particles are dead after turn `E`. -/
theorem dead_of_N (hm : 2 ≤ m) (hs : s < a) (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) {E : ℕ}
    (hD : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E) (hS : ¬ SurvS m a j s) (hO : ¬ SurvO m a j s) :
    ∀ w : ℤ, 0 ≤ w → w < a → ¬ loss m a j s E w < life m a j s w := fun w w0 w1 al => by
  have := cls_of_alive (by exact_mod_cast hm) (by positivity) (by exact_mod_cast hs) he' h0 h1 hD le_rfl w0 w1 al
  by_cases c : clO m a j s w
  · exact hO (this.1 c)
  · exact hS (this.2 c)

/-- The bound for the places of the selected particles. -/
theorem far_bd (hm : 2 ≤ m) (hs : s < a) (he : (2 * m + 2) * (2 * m) + (m + 3) * (2 * m + 1) ≤ e)
    (t : ℕ) (w z : ℤ) (n : ℕ) (ht : t + 1 ≤ 2 * m - 1) (w1 : w < a) (hz : z ≤ (2 * m + 1) * m + 2 * m + 2)
    (hn : (n : ℤ) = (t + 1) * (e * a + s) + w + a * (off m a e s t w + z)) : n + 2 * m * a < (t + 2) * (e * a + s) := by
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  obtain ⟨-, b1⟩ := off_bd (e := (e : ℤ)) hm' hs0 hs1 t w
  have h3 : (2 * (m : ℤ) + 2) * t + (2 * m + 1) * m + 6 * m + 4 ≤ e := by
    have h4 : (2 * m + 2) * (t + 1) ≤ (2 * m + 2) * (2 * m) := Nat.mul_le_mul_left _ (by omega)
    have h5 : (2 * m + 2) * t + (2 * m + 1) * m + 6 * m + 4 ≤ e := by
      linarith [show (2 * m + 2) * (t + 1) = (2 * m + 2) * t + 2 * m + 2 by ring,
        show (m + 3) * (2 * m + 1) = (2 * m + 1) * m + 6 * m + 3 by ring]
    exact_mod_cast h5
  have h4 := mul_le_mul_of_nonneg_left (show off m a e s t w + z + 2 * m + 1 ≤ e by linarith) (show (0 : ℤ) ≤ a by omega)
  have : (n : ℤ) + 2 * m * a < (t + 2) * (e * a + s) := by
    rw [hn]; linarith [show (a : ℤ) * (off m a e s t w + z + 2 * m + 1) = a * (off m a e s t w + z) + 2 * m * a + a by ring]
  exact_mod_cast this

theorem off_Dlt (hm : 2 ≤ m) (hs : s < a) (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) {t : ℕ} {w : ℤ}
    (al : loss m a j s t w < life m a j s w) : off m a e s t w = Dlt m a j s t w := by
  unfold off; rw [anchor (by exact_mod_cast hm) (by positivity) (by exact_mod_cast hs) he' h0 h1 t al]; ring

theorem place_le (b n : ℤ) (t : ℕ) (w z C : ℤ) (h1 : n = b + w + a * (Dlt m a j s t w + z)) (h2 : Dlt m a j s t w + z ≤ C) :
    n ≤ b + w + a * C := by
  have := mul_le_mul_of_nonneg_left h2 (show (0 : ℤ) ≤ a by omega); linarith

/-- The statement of Theorem 1 for `c = ea + s`. -/
def Thm (m a e s : ℕ) (j : ℤ) (g : ℕ → ℕ) : Prop :=
  (lastTurn m a j s = 0 → LeastPre g 0) ∧
    (1 ≤ lastTurn m a j s → ∃ M : ℤ, IsGreatest {v | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Sel m a j s w ∧ v = w + 1 + a * Cw m a j s w} M ∧
      ∃ L : ℕ, (L : ℤ) = lastTurn m a j s * (e * a + s) + M ∧ LeastPre g L)

set_option maxHeartbeats 1000000 in
/-- Class S survives. -/
theorem thmS (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
    (he : (2 * m + 2) * (2 * m) + (m + 3) * (2 * m + 1) ≤ e) (hS : SurvS m a j s) : Thm m a e s j g := by
  unfold Thm
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he3 : (m + 3) * (2 * m + 1) ≤ e := le_trans (Nat.le_add_left _ _) he
  have hea : (2 * m + 1) * a ≤ e * a := Nat.mul_le_mul_right _ (by nlinarith)
  have hKa : 0 < (2 * m + 1) * a := Nat.mul_pos (by omega) (by omega)
  obtain ⟨D1, D2, D3⟩ := lastHit_spec hm hs he' h0 h1
  obtain ⟨E, hE⟩ : ∃ E, E = lastTurn m a j s := ⟨_, rfl⟩
  have hEk : ∀ t, E = t + 1 → ((2 * m + 1 : ℤ)) * a ≤ E * ((e * a + s : ℕ) : ℤ) := by
    rintro t ht
    have : (e * a + s) ≤ E * (e * a + s) := Nat.le_mul_of_pos_left _ (by omega)
    exact_mod_cast (by omega : (2 * m + 1) * a ≤ E * (e * a + s))
  rw [← hE]
  obtain ⟨l1, l2, l3, w', a0, a1, c', l4⟩ := topLife_spec hm h0 h1 hS
  have hEv : E = max (lastHit m a j s) (topLife m a j s - 1) := by rw [hE, lastTurn, if_pos hS]
  have hE1 : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E := fun t w w0 w1 h => (D1 t w w0 w1 h).trans (by omega)
  have hE2 : E ≤ 2 * m - 1 := by omega
  have hlE : topLife m a j s ≤ E + 1 := by omega
  have heE : (2 * m + 2) * (E + 1) + (m + 3) * (2 * m + 1) ≤ e :=
    le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) he
  have R := caseS hm hs hg he' h0 h1 heE hE1 hS l1 hlE
  have hP : 0 < e * a + s + 1 * a := by omega
  constructor
  · intro hE0
    refine leastPre_of hP (fun n _ => ?_) (fun n h => by omega)
    by_cases hc : 2 * (e * a + s) ≤ n + (e * a + s + 1 * a)
    · exact R n (by rw [hE0]; omega)
    · refine g_zero hm hs hg he' h0 h1 he3 (Or.inl ⟨rfl, fun w w0 w1 => ?_⟩) (by omega)
      have c : ¬ clO m a j s w := fun c => by
        have h2 := sg_of_S hm' hs0 hs1 he' h0 h1 hE1 hS (t := 0) (by omega) (nx_mem hs0 hs1 w).1 (nx_mem hs0 hs1 w).2
        have hP := ptyp_nx (a := (a : ℤ)) (s := s) hm' he' h0 h1 w
        unfold ptyp at hP; unfold clO at c
        simp only [run, hP, startSg] at h2; rw [if_pos (by omega)] at h2; omega
      exact ⟨c, by have := l1 w w0 w1 c; omega⟩
  · intro hE1'
    obtain ⟨t, ht⟩ : ∃ t, E = t + 1 := ⟨E - 1, by omega⟩
    have hSel : ∀ w, Sel m a j s w = selS m a j s E (topLife m a j s) w := fun w => by rw [Sel, if_pos hS, ← hE]
    have hC : ∀ w, Cw m a j s w = cS m a j s E (topLife m a j s) w := fun w => by rw [Cw, if_pos hS, ← hE]
    simp only [hSel, hC]
    have hsg : ∀ w, (run m a e s (t + 1) (vcol a s (t + 1) w)).sg = 1 := fun w =>
      sg_of_S hm' hs0 hs1 he' h0 h1 hE1 hS (by omega) (col_mem hs0 hs1 _ w).1 (col_mem hs0 hs1 _ w).2
    -- a life does not depend on the representative of `w` modulo `a`
    have l1' : ∀ w, ¬ clO m a j s w → life m a j s w ≤ topLife m a j s := fun w c => by
      have hnx : nx a s w = nx a s (w % a) := by unfold nx; rw [Int.emod_add_emod]
      have hdd : dd m a j s w = dd m a j s (w % a) := by unfold dd; rw [hnx]
      have hcl : clO m a j s w ↔ clO m a j s (w % a) := by unfold clO; rw [hdd]
      have hli : life m a j s w = life m a j s (w % a) := by unfold life; simp only [hcl, hdd]
      rw [hli]; exact l1 _ (Int.emod_nonneg _ (by omega)) (Int.emod_lt_of_pos _ (by omega)) (by rwa [← hcl])
    rw [ht] at R ⊢
    have := assemble (g := g) (P := e * a + s + 1 * a) (c := e * a + s) (a := a) (E := t + 1) (k := 2 * m + 1)
      (S := selS m a j s (t + 1) (topLife m a j s)) (C := cS m a j s (t + 1) (topLife m a j s)) hP
      (by have := hEk t ht; rwa [ht] at this) R ?_ ?_ ?_
    · exact_mod_cast this
    · intro n n0 n1 hne
      obtain ⟨w, z, w0, w1, hn⟩ := place a ((t + 1) * (e * a + s)) (by omega) (off m a e s t) n
      obtain ⟨g1, g2⟩ := g_pair hm hs hg (t := t) (δ := 1) (by omega) (le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) heE) w0 w1 hn (by exact_mod_cast n0)
        (by rw [show t + 3 = t + 1 + 2 by ring]; exact n1)
      rw [g1, g2] at hne; push_cast at hne
      obtain ⟨al, k1, k2⟩ := S_visit hm' hs0 hs1 he' h0 h1 l1' ⟨w', c', l4⟩ (by omega) (hsg w) z hne
      rw [off_Dlt hm hs he' h0 h1 al] at hn
      exact ⟨w, w0, w1, k1, by push_cast; exact place_le _ _ _ _ _ _ hn k2⟩
    · intro w w0 w1 hw
      obtain ⟨al, z, z0, z1, k1, k2⟩ := S_sel hm' hs0 hs1 he' h0 h1 l1' ⟨w', c', l4⟩ (by omega) (hsg w) hw l2
      obtain ⟨b0, -⟩ := off_bd (e := (e : ℤ)) hm' hs0 hs1 t w
      rw [k1, ← off_Dlt hm hs he' h0 h1 al]
      refine ⟨by omega, fun n hn => ?_⟩
      push_cast at hn
      have hf := far_bd hm hs he t w z n (by omega) w1 z1 hn
      have ha2 : a ≤ 2 * m * a := Nat.le_mul_of_pos_left _ (by omega)
      obtain ⟨g1, g2⟩ := g_pair hm hs hg (t := t) (δ := 1) (by omega) (le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) heE) w0 w1 hn
        (by
          have := mul_le_mul_of_nonneg_left (show -(2 * (m : ℤ) + 1) ≤ off m a e s t w + z by omega) (show (0 : ℤ) ≤ a by omega)
          have : ((t : ℤ) + 1) * (e * a + s) ≤ n + (2 * m + 1) * a := by linarith
          exact_mod_cast this)
        (by linarith [show (t + 3) * (e * a + s) = (t + 2) * (e * a + s) + (e * a + s) by ring])
      rw [g1, g2]; push_cast; exact k2
    · by_cases hh : topLife m a j s ≤ t + 1
      · have hD : lastHit m a j s = t + 1 := by omega
        obtain ⟨w, w0, w1, hw⟩ := D3 (by omega)
        rw [hD] at hw
        refine ⟨w, w0, w1, fun c => ?_, by rw [if_pos hh]; exact hw⟩
        have h' := hw; obtain ⟨-, h'⟩ := h'; rw [Nat.add_sub_cancel] at h'
        have al := ((loss_succ hm' hs0 hs1 he' h0 h1 t w).2 h').1
        have h2 := hsg w
        rw [sg_visit hs0 hs1, state_alive hm' hs0 hs1 he' h0 h1 al, if_pos c] at h2
        simp [change] at h2
      · exact ⟨w', a0, a1, c', by rw [if_neg hh]; exact l4⟩

set_option maxHeartbeats 1000000 in
/-- Class O survives. -/
theorem thmO (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
    (he : (2 * m + 2) * (2 * m) + (m + 3) * (2 * m + 1) ≤ e) (hS : ¬ SurvS m a j s) (hO : SurvO m a j s) : Thm m a e s j g := by
  unfold Thm
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he3 : (m + 3) * (2 * m + 1) ≤ e := le_trans (Nat.le_add_left _ _) he
  have hea : (2 * m + 1) * a ≤ e * a := Nat.mul_le_mul_right _ (by nlinarith)
  have hKa : 0 < (2 * m + 1) * a := Nat.mul_pos (by omega) (by omega)
  obtain ⟨D1, D2, D3⟩ := lastHit_spec hm hs he' h0 h1
  obtain ⟨E, hE⟩ : ∃ E, E = lastTurn m a j s := ⟨_, rfl⟩
  have hEk : ∀ t, E = t + 1 → ((2 * m + 1 : ℤ)) * a ≤ E * ((e * a + s : ℕ) : ℤ) := by
    rintro t ht
    have : (e * a + s) ≤ E * (e * a + s) := Nat.le_mul_of_pos_left _ (by omega)
    exact_mod_cast (by omega : (2 * m + 1) * a ≤ E * (e * a + s))
  rw [← hE]
  have hEv : E = lastHit m a j s := by rw [hE, lastTurn, if_neg hS]
  have hE1 : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E := fun t w w0 w1 h => (D1 t w w0 w1 h).trans (by omega)
  have hE2 : E ≤ 2 * m - 1 := by omega
  have heE : (2 * m + 2) * (E + 1) + (m + 3) * (2 * m + 1) ≤ e :=
    le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) he
  have R := caseO hm hs hg he' h0 h1 heE hE1 hO
  have hP : 0 < e * a + s + 2 * m * a := by omega
  constructor
  · intro hE0
    refine leastPre_of hP (fun n _ => ?_) (fun n h => by omega)
    by_cases hc : 2 * (e * a + s) ≤ n + (e * a + s + 2 * m * a)
    · exact R n (by rw [hE0]; omega)
    · refine g_zero hm hs hg he' h0 h1 he3 (Or.inr ⟨rfl, fun w w0 w1 => ?_⟩) (by omega)
      by_contra c
      have h2 := sg_of_O hm' hs0 hs1 he' h0 h1 hE1 hO (t := 0) (by omega) (nx_mem hs0 hs1 w).1 (nx_mem hs0 hs1 w).2
      have hP := ptyp_nx (a := (a : ℤ)) (s := s) hm' he' h0 h1 w
      unfold ptyp at hP; unfold clO at c
      simp only [run, hP, startSg] at h2; rw [if_neg (by omega)] at h2; omega
  · intro hE1'
    obtain ⟨t, ht⟩ : ∃ t, E = t + 1 := ⟨E - 1, by omega⟩
    have hSel : ∀ w, Sel m a j s w = selO m a j s E w := fun w => by rw [Sel, if_neg hS, if_pos hO, ← hE]
    have hC : ∀ w, Cw m a j s w = cO m a j s E w := fun w => by rw [Cw, if_neg hS, if_pos hO, ← hE]
    simp only [hSel, hC]
    have hsg : ∀ w, (run m a e s (t + 1) (vcol a s (t + 1) w)).sg = -1 := fun w =>
      sg_of_O hm' hs0 hs1 he' h0 h1 hE1 hO (by omega) (col_mem hs0 hs1 _ w).1 (col_mem hs0 hs1 _ w).2
    rw [ht] at R ⊢
    have := assemble (g := g) (P := e * a + s + 2 * m * a) (c := e * a + s) (a := a) (E := t + 1) (k := 2 * m + 1)
      (S := selO m a j s (t + 1)) (C := cO m a j s (t + 1)) hP
      (by have := hEk t ht; rwa [ht] at this) R ?_ ?_ ?_
    · exact_mod_cast this
    · intro n n0 n1 hne
      obtain ⟨w, z, w0, w1, hn⟩ := place a ((t + 1) * (e * a + s)) (by omega) (off m a e s t) n
      obtain ⟨g1, g2⟩ := g_pair hm hs hg (t := t) (δ := 2 * m) le_rfl (le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) heE) w0 w1 hn (by exact_mod_cast n0)
        (by rw [show t + 3 = t + 1 + 2 by ring]; exact n1)
      rw [g1, g2] at hne; push_cast at hne
      obtain ⟨al, k1, k2⟩ := O_visit hm' hs0 hs1 he' h0 h1 (hsg w) z hne
      rw [off_Dlt hm hs he' h0 h1 al] at hn
      exact ⟨w, w0, w1, k1, by push_cast; exact place_le _ _ _ _ _ _ hn k2⟩
    · intro w w0 w1 hw
      obtain ⟨al, k1, k2⟩ := O_sel hm' hs0 hs1 he' h0 h1 hw
      obtain ⟨b0, -⟩ := off_bd (e := (e : ℤ)) hm' hs0 hs1 t w
      rw [k1, ← off_Dlt hm hs he' h0 h1 al]
      refine ⟨by omega, fun n hn => ?_⟩
      push_cast at hn
      have hf := far_bd hm hs he t w 1 n (by omega) w1 (by nlinarith) hn
      obtain ⟨g1, g2⟩ := g_pair hm hs hg (t := t) (δ := 2 * m) le_rfl (le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) heE) w0 w1 hn
        (by
          have := mul_le_mul_of_nonneg_left (show -(2 * (m : ℤ) + 1) ≤ off m a e s t w + 1 by omega) (show (0 : ℤ) ≤ a by omega)
          have : ((t : ℤ) + 1) * (e * a + s) ≤ n + (2 * m + 1) * a := by linarith
          exact_mod_cast this)
        (by linarith [show (t + 3) * (e * a + s) = (t + 2) * (e * a + s) + (e * a + s) by ring])
      rw [g1, g2]; push_cast; exact k2
    · obtain ⟨w, w0, w1, hw⟩ := D3 (by omega)
      rw [← hEv, ht] at hw
      refine ⟨w, w0, w1, ?_, hw⟩
      by_contra c
      have h' := hw; obtain ⟨-, h'⟩ := h'; rw [Nat.add_sub_cancel] at h'
      have al := ((loss_succ hm' hs0 hs1 he' h0 h1 t w).2 h').1
      have h2 := hsg w
      rw [sg_visit hs0 hs1, state_alive hm' hs0 hs1 he' h0 h1 al, if_neg c] at h2
      simp [change] at h2

set_option maxHeartbeats 1000000 in
/-- No class survives. -/
theorem thmN (hm : 2 ≤ m) (hs : s < a) (hg : IsGrundy {a, 2 * m * a, e * a + s} g)
    (he' : (e : ℤ) = (2 * m + 1) * q + j) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m)
    (he : (2 * m + 2) * (2 * m) + (m + 3) * (2 * m + 1) ≤ e) (hS : ¬ SurvS m a j s) (hO : ¬ SurvO m a j s) : Thm m a e s j g := by
  unfold Thm
  have hm' : (2 : ℤ) ≤ m := by exact_mod_cast hm
  have hs0 : (0 : ℤ) ≤ s := by positivity
  have hs1 : (s : ℤ) < a := by exact_mod_cast hs
  have he3 : (m + 3) * (2 * m + 1) ≤ e := le_trans (Nat.le_add_left _ _) he
  have hea : (2 * m + 1) * a ≤ e * a := Nat.mul_le_mul_right _ (by nlinarith)
  have hKa : 0 < (2 * m + 1) * a := Nat.mul_pos (by omega) (by omega)
  obtain ⟨D1, D2, D3⟩ := lastHit_spec hm hs he' h0 h1
  obtain ⟨E, hE⟩ : ∃ E, E = lastTurn m a j s := ⟨_, rfl⟩
  have hEk : ∀ t, E = t + 1 → ((2 * m + 1 : ℤ)) * a ≤ E * ((e * a + s : ℕ) : ℤ) := by
    rintro t ht
    have : (e * a + s) ≤ E * (e * a + s) := Nat.le_mul_of_pos_left _ (by omega)
    exact_mod_cast (by omega : (2 * m + 1) * a ≤ E * (e * a + s))
  rw [← hE]
  have hEv : E = lastHit m a j s := by rw [hE, lastTurn, if_neg hS]
  have hE1 : ∀ (t : ℕ) (w : ℤ), 0 ≤ w → w < a → Hit m a j s t w → t ≤ E := fun t w w0 w1 h => (D1 t w w0 w1 h).trans (by omega)
  have hE2 : E ≤ 2 * m - 1 := by omega
  have heE : (2 * m + 2) * (E + 1) + (m + 3) * (2 * m + 1) ≤ e :=
    le_trans (Nat.add_le_add_right (Nat.mul_le_mul_left _ (by omega)) _) he
  have hdead := dead_of_N hm hs he' h0 h1 hE1 hS hO
  have hz : ∀ x : ℤ, 0 ≤ x → x < a → (run m a e s E x).st = .zero := fun x x0 x1 => by
    obtain ⟨w, w0, w1, rfl⟩ := col_surj hs0 hs1 E x x0 x1
    exact (dead_iff hm' hs0 hs1 he' h0 h1 E w).2 (hdead w w0 w1)
  have R : ∀ n, (E + 1) * (e * a + s) ≤ n + (2 * m + 1) * a → g (n + (2 * m + 1) * a) = g n := fun n hn => by
    by_cases hc : (E + 2) * (e * a + s) ≤ n + (2 * m + 1) * a
    · have := relation_N hm hs hg heE hz _ hc
      rwa [Nat.add_sub_cancel] at this
    · exact g_dead hm hs hg (le_trans (by gcongr; omega) heE) hz hn (by omega)
  have hP : 0 < (2 * m + 1) * a := Nat.mul_pos (by omega) (by omega)
  constructor
  · intro hE0
    refine leastPre_of hP (fun n _ => ?_) (fun n h => by omega)
    by_cases hc : e * a + s ≤ n + (2 * m + 1) * a
    · exact R n (by rw [hE0]; omega)
    · exact g_start hm hs hg (by omega)
  · intro hE1'
    obtain ⟨t, ht⟩ : ∃ t, E = t + 1 := ⟨E - 1, by omega⟩
    have hSel : ∀ w, Sel m a j s w = Hit m a j s E w := fun w => by rw [Sel, if_neg hS, if_neg hO, ← hE]
    have hC : ∀ w, Cw m a j s w = cN m a j s E w := fun w => by rw [Cw, if_neg hS, if_neg hO, ← hE]
    simp only [hSel, hC]
    have he0 : (2 * m + 2) * t + (m + 3) * (2 * m + 1) ≤ e := le_trans (by gcongr; omega) heE
    rw [ht] at R hdead ⊢
    have := assemble (g := g) (P := (2 * m + 1) * a) (c := e * a + s) (a := a) (E := t + 1) (k := 2 * m + 1)
      (S := Hit m a j s (t + 1)) (C := cN m a j s (t + 1)) hP
      (by have := hEk t ht; rwa [ht] at this)
      (fun n hn => R n (le_trans (Nat.mul_le_mul_right _ (by omega)) hn)) ?_ ?_ ?_
    · exact_mod_cast this
    · intro n n0 n1 hne
      have n2 : n + (2 * m + 1) * a < (t + 2) * (e * a + s) := by by_contra hc; exact hne (R n (not_lt.1 hc))
      obtain ⟨w, z, w0, w1, hn⟩ := place a ((t + 1) * (e * a + s)) (by omega) (fun w => off m a e s t w - (2 * m + 1)) n
      have hn : (n : ℤ) = (t + 1) * (e * a + s) + w + a * (off m a e s t w + (z - (2 * m + 1))) := by rw [hn]; ring
      obtain ⟨g1, g2⟩ := g_pairN hm hs hg he0 w0 w1 hn (by exact_mod_cast n0) n2
      rw [g1, g2] at hne
      obtain ⟨al, k1, k2⟩ := N_visit hm' hs0 hs1 he' h0 h1 (hdead w w0 w1) z hne
      rw [off_Dlt hm hs he' h0 h1 al] at hn
      exact ⟨w, w0, w1, k1, by push_cast; exact place_le _ _ _ _ _ _ hn k2⟩
    · intro w w0 w1 hw
      obtain ⟨al, z, z0, z1, k1, k2⟩ := N_sel hm' hs0 hs1 he' h0 h1 (hdead w w0 w1) hw
      obtain ⟨b0, -⟩ := off_bd (e := (e : ℤ)) hm' hs0 hs1 t w
      rw [k1, ← off_Dlt hm hs he' h0 h1 al]
      refine ⟨by omega, fun n hn => ?_⟩
      push_cast at hn
      have hf := far_bd hm hs he t w (z - (2 * m + 1) + 1) (n + a) (by omega) w1 (by nlinarith) (by push_cast; rw [hn]; ring)
      obtain ⟨g1, g2⟩ := g_pairN hm hs hg he0 w0 w1 hn
        (by
          have := mul_le_mul_of_nonneg_left (show -(2 * (m : ℤ) + 1) ≤ off m a e s t w + (z - (2 * m + 1)) by omega) (show (0 : ℤ) ≤ a by omega)
          have : ((t : ℤ) + 1) * (e * a + s) ≤ n + (2 * m + 1) * a := by linarith
          exact_mod_cast this)
        (by linarith [show (2 * m + 1) * a = 2 * m * a + a by ring])
      rw [g1, g2]; exact k2
    · obtain ⟨w, w0, w1, hw⟩ := D3 (by omega)
      rw [← hEv, ht] at hw
      exact ⟨w, w0, w1, hw⟩

end

/-- `E ≤ k - 1` (the first statement of Theorem 2 of AMR-2026-041) for every `a ≥ 1`, `0 ≤ j ≤ k` and `0 ≤ s < a`. -/
theorem lastTurn_le {m a s : ℕ} {j : ℤ} (hm : 2 ≤ m) (hs : s < a) (h0 : 0 ≤ j) (h1 : j ≤ 2 * m) :
    lastTurn m a j s ≤ 2 * m - 1 := by
  obtain ⟨-, D2, -⟩ := lastHit_spec (e := (2 * m + 1) * 0 + j.toNat) (q := 0) hm hs (by push_cast; omega) h0 h1
  unfold lastTurn
  split_ifs with h
  · have := (topLife_spec hm h0 h1 h).2.2.1; omega
  · omega

/-- **Theorem 1 of AMR-2026-041**, with its condition (1); `k = 2m`, `E = lastTurn`. If `E = 0`, the preperiod is 0. If
`E ≥ 1`, it is `Ec + max_w (w + 1 + a C_w)`, where `w` runs over the particles `Sel` of the table and `C_w = Cw`. -/
theorem theorem1_041 {m a c : ℕ} {g : ℕ → ℕ} (hm : 2 ≤ m) (ha : 1 ≤ a) (hg : IsGrundy {a, 2 * m * a, c} g)
    (hc : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) * a ≤ c) {j s : ℤ}
    (hj : j = ((c / a % (2 * m + 1) : ℕ) : ℤ)) (hs : s = ((c % a : ℕ) : ℤ)) :
    (lastTurn m a j s = 0 → LeastPre g 0) ∧
    (1 ≤ lastTurn m a j s → ∃ M : ℤ, IsGreatest {v | ∃ w : ℤ, 0 ≤ w ∧ w < a ∧ Sel m a j s w ∧ v = w + 1 + a * Cw m a j s w} M ∧
      ∃ L : ℕ, (L : ℤ) = lastTurn m a j s * c + M ∧ LeastPre g L) := by
  have he : 2 * (2 * m * (2 * m + 2) + (m + 8) * (2 * m + 1)) ≤ c / a := (Nat.le_div_iff_mul_le (by omega)).2 hc
  have hcd : c = c / a * a + c % a := (Nat.div_add_mod' c a).symm
  have hs1 : c % a < a := Nat.mod_lt _ (by omega)
  have h1 := Nat.mod_lt (c / a) (show 0 < 2 * m + 1 by omega)
  have he' := ej m c a
  rw [← hj] at he'
  have hg' : IsGrundy {a, 2 * m * a, c / a * a + c % a} g := by rwa [← hcd]
  have j0 : 0 ≤ j := by rw [hj]; positivity
  have j1 : j ≤ 2 * m := by rw [hj]; omega
  have he2 : (2 * m + 2) * (2 * m) + (m + 3) * (2 * m + 1) ≤ c / a := by nlinarith
  have key : Thm m a (c / a) (c % a) j g := by
    by_cases hS : SurvS m a j ((c % a : ℕ) : ℤ)
    · exact thmS hm hs1 hg' he' j0 j1 he2 hS
    by_cases hO : SurvO m a j ((c % a : ℕ) : ℤ)
    · exact thmO hm hs1 hg' he' j0 j1 he2 hS hO
    · exact thmN hm hs1 hg' he' j0 j1 he2 hS hO
  unfold Thm at key
  rw [← hs] at key
  have hcd' : ((c / a : ℕ) : ℤ) * a + s = c := by rw [hs]; exact_mod_cast hcd.symm
  rwa [hcd'] at key

end Subtr041

#print axioms Subtr041.theorem1_041
#print axioms Subtr041.lastTurn_le
