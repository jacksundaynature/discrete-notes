module

public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Data.ZMod.Basic
public import Mathlib.InformationTheory.Hamming
public import Mathlib.Data.Fintype.BigOperators

@[expose] public section

namespace AMR146
open Submodule
abbrev F := ZMod 2
abbrev Msg := ZMod 8 × ZMod 4
abbrev Oct := Fin 4 → ZMod 8
abbrev Pos := Fin 4 × Fin 4
abbrev Word := Pos → F

def U6 : Oct := ![1,3,1,1]
def U7 : Oct := ![1,3,3,1]

def encode (u : Oct) (m : Msg) (j : Fin 4) : ZMod 8 :=
  u j * (m.1 + 2 * (j.val : ZMod 8) * (m.2.val : ZMod 8))

def phi (z : ZMod 8) (i : Fin 4) : F :=
  let w := z.val
  ((w / 4 + i.val % 2 * (w % 2) + (i.val / 2 % 2) * (w / 2 % 2) : ℕ) : F)

def gray (v : Oct) (i : Pos) : F := phi (v i.1) i.2

def word (u : Oct) (m : Msg) : Word := gray (encode u m)
noncomputable def binaryRank (C : Set Word) := Module.finrank F (span F C)

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

lemma double_add : ∀ a b : ZMod 4,
    (2 : ZMod 8) * ((a+b).val : ZMod 8) = 2 * a.val + 2 * b.val := by
  decide +kernel

def additive (u : Oct) : Msg →+ Oct where
  toFun := encode u
  map_zero' := by ext j; simp [encode]
  map_add' := by
    intro m n
    funext j
    simp only [encode, Prod.fst_add, Prod.snd_add, Pi.add_apply]
    simp only [mul_comm (2 : ZMod 8) (j.val : ZMod 8), mul_assoc, double_add]
    simp only [mul_add, add_assoc, add_left_comm]

def weight (z : ZMod 8) : ℕ := if z = 0 then 0 else if z = 4 then 4 else 2

lemma symbol : ∀ a b : ZMod 8, hammingDist (phi a) (phi b) = weight (a - b) := by
  decide +kernel

lemma blocks (a b : Oct) : hammingDist (gray a) (gray b) =
    ∑ j, weight ((a - b) j) := by
  simp only [Pi.sub_apply, ← symbol, hammingDist, Finset.card_filter]
  exact Fintype.sum_prod_type _

def distOK (u : Oct) : Prop :=
  ∀ x : ZMod 8, ∀ y : ZMod 4, ∀ a : ZMod 8, ∀ b : ZMod 4,
    (x,y) ≠ (a,b) →
    hammingDist (word u (x,y)) (word u (a,b)) = 8 ∨
    hammingDist (word u (x,y)) (word u (a,b)) = 16

def weightOK (u : Oct) : Prop :=
  ∀ x : ZMod 8, ∀ y : ZMod 4, (x,y) ≠ (0 : Msg) →
    (∑ j, weight (encode u (x,y) j)) = 8 ∨ (∑ j, weight (encode u (x,y) j)) = 16

theorem distances {u : Oct} (ok : weightOK u) : distOK u := by
  intro x y a b h
  let m : Msg := (x,y)
  let k : Msg := (a,b)
  have e : encode u m - encode u k = encode u (m-k) := (map_sub (additive u) m k).symm
  unfold word
  rw [blocks, e]
  exact ok (m-k).1 (m-k).2 (sub_ne_zero.mpr h)

lemma d6 : distOK U6 := distances (by unfold weightOK; decide +kernel)

/-- Each basis candidate is a sum of three words (zero padding allowed). -/
def rows {n : ℕ} (u : Oct) (s : Fin n → Msg × Msg × Msg) (i : Fin n) : Word :=
  word u (s i).1 + word u (s i).2.1 + word u (s i).2.2

theorem certificate {n : ℕ} (u : Oct) (s : Fin n → Msg × Msg × Msg)
    (p : Fin n → Pos)
    (unitRows : ∀ i j, rows u s i (p j) = if i = j then 1 else 0)
    (rebuild : ∀ x : ZMod 8, ∀ y : ZMod 4, ∀ k : Pos,
      word u (x,y) k = ∑ i, word u (x,y) (p i) * rows u s i k) :
    binaryRank (Set.range (word u)) = n := by
  have independent : LinearIndependent F (rows u s) := by
    rw [Fintype.linearIndependent_iff]
    intro g h j
    have e := congrFun h (p j)
    simpa [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, unitRows] using e
  have eq : span F (Set.range (word u)) = span F (Set.range (rows u s)) := by
    apply le_antisymm
    · rw [span_le]
      rintro _ ⟨⟨x,y⟩, rfl⟩
      have e : word u (x,y) = ∑ i, word u (x,y) (p i) • rows u s i := by
        funext k
        simpa [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using rebuild x y k
      rw [e]
      exact sum_mem fun i _ => smul_mem _ _ (subset_span (Set.mem_range_self i))
    · rw [span_le]
      rintro _ ⟨i, rfl⟩
      have hm (m : Msg) : word u m ∈ span F (Set.range (word u)) :=
        subset_span (Set.mem_range_self m)
      exact add_mem (add_mem (hm _) (hm _)) (hm _)
  unfold binaryRank
  rw [eq, finrank_span_eq_card independent, Fintype.card_fin]

def s6 : Fin 6 → Msg × Msg × Msg := ![
  ((7,2),0,0), ((0,1),(1,2),0), ((0,1),(1,0),(3,2)),
  ((1,0),(1,3),0), ((0,3),0,0), ((0,1),(1,0),(1,3))]

def s7 : Fin 7 → Msg × Msg × Msg := ![
  ((1,1),(6,1),0), ((2,0),(3,1),0), ((1,0),(1,1),(2,2)),
  ((1,0),(2,1),(3,0)), ((1,0),(2,0),(3,1)), ((1,0),(2,1),(3,1)),
  ((0,1),(1,0),(1,3))]

theorem rank6 : binaryRank (Set.range (word U6)) = 6 :=
  certificate U6 s6 ![(0,0),(0,1),(0,2),(1,0),(1,2),(3,0)] (by decide +kernel) (by decide +kernel)

theorem rank7 : binaryRank (Set.range (word U7)) = 7 :=
  certificate U7 s7 ![(0,0),(0,1),(0,2),(1,0),(1,2),(2,0),(3,0)] (by decide +kernel) (by decide +kernel)

def C (u : Oct) : AddSubgroup Oct := (additive u).range
def H (u : Oct) : Set Word := gray '' (C u : Set Oct)

theorem image_eq (u : Oct) : H u = Set.range (word u) := by
  ext v
  constructor
  · rintro ⟨_, ⟨m, rfl⟩, rfl⟩
    exact ⟨m, rfl⟩
  · rintro ⟨m, rfl⟩
    exact ⟨encode u m, ⟨m, rfl⟩, rfl⟩

def Claim (u : Oct) (n : ℕ) : Prop :=
  Nat.card (C u) = 32 ∧ Nat.card (H u) = 32 ∧
  (∀ v ∈ H u, ∀ w ∈ H u, v ≠ w → hammingDist v w = 8 ∨ hammingDist v w = 16) ∧
  (∃ v ∈ H u, ∃ w ∈ H u, hammingDist v w = 8) ∧
  (∃ v ∈ H u, ∃ w ∈ H u, hammingDist v w = 16) ∧
  binaryRank (H u) = n

theorem establish {u : Oct} {n : ℕ} (d : distOK u)
    (e8 : hammingDist (word u 0) (word u (1,0)) = 8)
    (e16 : hammingDist (word u 0) (word u (4,0)) = 16)
    (r : binaryRank (Set.range (word u)) = n) : Claim u n := by
  have sep (m k : Msg) (hne : m ≠ k) :
      hammingDist (word u m) (word u k) = 8 ∨ hammingDist (word u m) (word u k) = 16 :=
    d m.1 m.2 k.1 k.2 hne
  have inj : Function.Injective (word u) := by
    intro a b h
    by_contra ne
    have h' := sep a b ne
    simp [h] at h'
  have inj' : Function.Injective (encode u) := fun _ _ h => inj (congrArg gray h)
  have size : Nat.card Msg = 32 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_prod, ZMod.card, ZMod.card]
  unfold Claim
  rw [image_eq]
  refine ⟨(Nat.card_range_of_injective inj').trans size,
    (Nat.card_range_of_injective inj).trans size, ?_,
    ⟨_, Set.mem_range_self 0, _, Set.mem_range_self (1,0), e8⟩,
    ⟨_, Set.mem_range_self 0, _, Set.mem_range_self (4,0), e16⟩, r⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
  exact sep a b (fun h => hn (congrArg _ h))

lemma d7 : distOK U7 := distances (by unfold weightOK; decide +kernel)

theorem example6 : Claim U6 6 := establish d6 (by decide +kernel) (by decide +kernel) rank6
theorem example7 : Claim U7 7 := establish d7 (by decide +kernel) (by decide +kernel) rank7

#print axioms example6
#print axioms example7
end AMR146
