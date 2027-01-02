module
public import Data425
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

public section
namespace AMR425
open Finset Nat

def valid (n x : ℕ) (p : List ℕ) : Bool :=
  decide (p.Pairwise (· ≥ ·) ∧ (∀ a ∈ p, 1 ≤ a) ∧ p.sum = n ∧
    n.factorial = x * (p.map Nat.factorial).prod)

def run (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && run f n

def score (v c : ℕ → ℕ) (r : ℕ) := v (c r % 128) + v (c r / 128)

def test (v c : ℕ → ℕ) (k R r : ℕ) :=
  decide (c r % 128 ≤ c r / 128 ∧ c r / 128 < k ∧
    (r+1 < R → score v c r < score v c (r+1)))

set_option maxRecDepth 30000
set_option maxHeartbeats 8000000

theorem pairs17 : run (test values17 codes17 96 4656) 4656 = true := by decide +kernel
theorem pairs18 : run (test values18 codes18 119 7140) 7140 = true := by decide +kernel
theorem data17 : run (fun i => valid 17 (values17 i) (parts17 i)) 96 = true := by decide +kernel
theorem data18 : run (fun i => valid 18 (values18 i) (parts18 i)) 119 = true := by decide +kernel
def layer (n x : ℕ) := ∃ p, valid n x p = true

def Sidon (S : Finset ℕ) := ∀ a ∈ S, ∀ b ∈ S, ∀ c ∈ S, ∀ d ∈ S,
  a+b = c+d → (a=c ∧ b=d) ∨ (a=d ∧ b=c)

noncomputable def s (n : ℕ) : ℕ := by
  classical
  exact ((range (n.factorial+1)).powerset.filter
    (fun S => (∀ x ∈ S, layer n x) ∧ Sidon S)).sup card

lemma lower {S : Finset ℕ} {n : ℕ} (h : ∀ x ∈ S, layer n x) (hs : Sidon S) :
    S.card ≤ s n := by
  classical
  unfold s
  apply Finset.le_sup (f := card)
  refine mem_filter.mpr ⟨mem_powerset.mpr ?_, h, hs⟩
  intro x hx
  obtain ⟨p,hp⟩ := h x hx
  simp only [valid, decide_eq_true_eq] at hp
  have pos : 0 < (p.map Nat.factorial).prod := by
    by_contra! he
    have := Nat.factorial_pos n
    rw [hp.2.2.2, Nat.eq_zero_of_le_zero he, mul_zero] at this
    omega
  rw [mem_range,hp.2.2.2]
  exact Nat.lt_succ_of_le (Nat.le_mul_of_pos_right x pos)

lemma checked {f : ℕ → Bool} {m : ℕ} (h : run f m = true) (i : ℕ) (hi : i < m) :
    f i = true := by
  induction m with
  | zero => omega
  | succ m ih =>
    simp only [run, Bool.and_eq_true] at h
    by_cases e : i = m
    · exact e ▸ h.1
    exact ih h.2 (by omega)

def triangle (k : ℕ) : Finset (Σ _ : ℕ, ℕ) := (range k).sigma fun j => range (j+1)

lemma tri_card (k : ℕ) : 2 * (triangle k).card = k*(k+1) := by
  unfold triangle
  simp only [card_sigma, card_range]
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ]; nlinarith

def decode (c : ℕ → ℕ) (r : ℕ) : Σ _ : ℕ, ℕ := ⟨c r / 128, c r % 128⟩

lemma certificate {v c : ℕ → ℕ} {k R : ℕ} (count : 2*R = k*(k+1))
    (hc : run (test v c k R) R = true) :
    ((range k).image v).card = k ∧ Sidon ((range k).image v) := by
  have ok := checked hc
  simp only [test, decide_eq_true_eq] at ok
  have lt : ∀ i j, i < j → j < R → score v c i < score v c j := by
    intro i j hij hj
    induction j with
    | zero => omega
    | succ j ih =>
      have h := (ok j (by omega)).2.2 hj
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hij) with e|l
      · exact e.symm ▸ h
      exact lt_trans (ih l (by omega)) h
  have inj : Set.InjOn (score v c) ↑(range R) := by
    intro i hi j hj he
    simp only [mem_coe,mem_range] at hi hj
    rcases lt_trichotomy i j with h|h|h
    · exact ((lt i j h hj).ne he).elim
    · exact h
    exact ((lt j i h hi).ne he.symm).elim
  let sumOf : (Σ _ : ℕ, ℕ) → ℕ := fun p => v p.2 + v p.1
  have onto : Set.SurjOn (decode c) ↑(range R) ↑(triangle k) := by
    apply Finset.surjOn_of_injOn_of_card_le
    · intro i hi
      obtain ⟨a,b,_⟩ := ok i (mem_range.mp hi)
      simp [triangle,decode,b]; omega
    · intro i hi j hj e
      exact inj hi hj (congrArg sumOf e)
    · rw [card_range]; have := tri_card k; omega
  have unique : Set.InjOn sumOf ↑(triangle k) := by
    intro p hp q hq e
    obtain ⟨i,hi,rfl⟩ := onto hp
    obtain ⟨j,hj,rfl⟩ := onto hq
    exact congrArg (decode c) (inj hi hj e)
  let pair : ℕ → ℕ → Σ _ : ℕ, ℕ := fun i j => ⟨max i j,min i j⟩
  have mem (i j : ℕ) (a : i ∈ range k) (b : j ∈ range k) : pair i j ∈ triangle k := by
    simp only [triangle, pair, mem_sigma, mem_range] at *
    omega
  have value (i j : ℕ) : sumOf (pair i j) = v i + v j := by
    rcases le_total i j with h|h
    · simp [sumOf,pair,max_eq_right h,min_eq_left h]
    · simp [sumOf,pair,max_eq_left h,min_eq_right h,add_comm]
  constructor
  · refine (card_image_iff.mpr ?_).trans (card_range k)
    intro i hi j hj e
    have H := unique (mem i i hi hi) (mem j j hj hj) (by rw [value,value,e])
    simpa [pair] using congrArg Sigma.fst H
  intro a ha b hb d hd e he h
  obtain ⟨i,hi,rfl⟩ := mem_image.mp ha
  obtain ⟨j,hj,rfl⟩ := mem_image.mp hb
  obtain ⟨m,hm,rfl⟩ := mem_image.mp hd
  obtain ⟨l,hl,rfl⟩ := mem_image.mp he
  have H := unique (mem i j hi hj) (mem m l hm hl) (by rw [value,value,h])
  have f := congrArg Sigma.fst H
  have g := congrArg (fun p : Σ _ : ℕ, ℕ => p.2) H
  simp only [pair] at f g
  rcases show (i=m ∧ j=l) ∨ (i=l ∧ j=m) by omega with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp

def extend (q : ℕ) (S : Finset ℕ) := insert 1 (S.image (q * ·))

lemma step {n : ℕ} {S : Finset ℕ} (h : 3 ≤ n+1) (hl : ∀ x ∈ S, layer n x)
    (hs : Sidon S) : (∀ x ∈ extend (n+1) S, layer (n+1) x) ∧
    (extend (n+1) S).card = S.card+1 ∧ Sidon (extend (n+1) S) := by
  have hq : 0 < n+1 := by omega
  have one : 1 % (n+1) = 1 := Nat.mod_eq_of_lt (by omega)
  have two : 2 % (n+1) = 2 := Nat.mod_eq_of_lt (by omega)
  constructor
  · intro x hx
    rcases mem_insert.mp hx with rfl|ht
    · exact ⟨[n+1],by simp [valid]⟩
    obtain ⟨a,ha,rfl⟩ := mem_image.mp ht
    obtain ⟨p,hp⟩ := hl a ha
    refine ⟨p ++ [1],?_⟩
    simp only [valid,decide_eq_true_eq] at hp ⊢
    obtain ⟨h1,h2,h3,h4⟩ := hp
    refine ⟨List.pairwise_append.mpr ⟨h1,by simp,?_⟩,?_,by simp [h3],?_⟩
    · simpa using h2
    · intro b hb
      rcases List.mem_append.mp hb with hb|hb
      · exact h2 b hb
      simp at hb; omega
    · simp [Nat.factorial_succ,h4,mul_assoc]
  constructor
  · unfold extend
    rw [card_insert_of_notMem,card_image_iff.mpr]
    · intro i _ j _ he
      exact Nat.mul_left_cancel hq he
    intro he
    obtain ⟨a,_,e⟩ := mem_image.mp he
    have := congrArg (· % (n+1)) e
    simp [one] at this
  intro a ha b hb c hc d hd eq
  simp only [extend,mem_insert,mem_image] at ha hb hc hd
  rcases ha with rfl|⟨x,hx,rfl⟩ <;> rcases hb with rfl|⟨y,hy,rfl⟩ <;>
    rcases hc with rfl|⟨z,hz,rfl⟩ <;> rcases hd with rfl|⟨w,hw,rfl⟩
  all_goals
    have e := congrArg (· % (n+1)) eq
    simp only [Nat.add_mod, Nat.mul_mod_right, one, zero_add, add_zero,
      Nat.zero_mod, show 1+1 = 2 from rfl, two] at e
    try omega
  rw [← mul_add, ← mul_add] at eq
  rcases hs x hx y hy z hz w hw (Nat.mul_left_cancel hq eq) with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp

def witness (n k : ℕ) (S : Finset ℕ) :=
  (∀ x ∈ S, layer n x) ∧ S.card = k ∧ Sidon S

lemma assemble {v c : ℕ → ℕ} {p : ℕ → List ℕ} {n k R : ℕ}
    (data : run (fun i => valid n (v i) (p i)) k = true)
    (pairs : run (test v c k R) R = true) (count : 2*R = k*(k+1)) :
    witness n k ((range k).image v) := by
  refine ⟨?_,certificate count pairs⟩
  intro x hx
  obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
  exact ⟨p i, checked data i (mem_range.mp hi)⟩

theorem set17 : witness 17 96 ((range 96).image values17) := assemble data17 pairs17 rfl
theorem set18 : witness 18 119 ((range 119).image values18) := assemble data18 pairs18 rfl

lemma witness.bound {S : Finset ℕ} {n k : ℕ} (h : witness n k S) : k ≤ s n :=
  h.2.1 ▸ lower h.1 h.2.2

theorem order17 : 96 ≤ s 17 := set17.bound
theorem order18 : 119 ≤ s 18 := set18.bound

theorem corollary (n : ℕ) (hn : 18 ≤ n) : n+101 ≤ s n := by
  suffices ∃ S, witness n (n+101) S from this.elim fun _ h => h.bound
  induction n, hn using Nat.le_induction with
  | base => exact ⟨_,set18⟩
  | succ n hn ih =>
    obtain ⟨S,hm,hc,hs⟩ := ih
    obtain ⟨a,b,c⟩ := step (by omega) hm hs
    exact ⟨_,a,by omega,c⟩

end AMR425
