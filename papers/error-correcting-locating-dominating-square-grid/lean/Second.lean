import Torus

/-! # The second set of density 2/3: no detector where `x ≢ 2 (mod 3)` and `y` is even -/

namespace ErrLD
namespace Second

open Finset

def second (v : V) : Bool := !decide (v.1 % 3 ≠ 2 ∧ v.2 % 2 = 0)

lemma second_translate (u v : V) (h1 : u.1 % 3 = 0) (h2 : u.2 % 2 = 0) :
    second (u + v) = second v := by
  unfold second
  simp only [Prod.fst_add, Prod.snd_add]
  congr 2
  apply propext
  omega

lemma card_det_translate (t : V) (h1 : t.1 % 3 = 0) (h2 : t.2 % 2 = 0) (s : Finset V) :
    (det second (s.image (t + ·))).card = (det second s).card := by
  unfold det
  rw [filter_image, card_image_of_injective _ (add_right_injective t)]
  congr 1
  apply filter_congr
  intro w _
  rw [second_translate t w h1 h2]

def rep (a : Fin 3) (b : Fin 2) : V := (((a : ℕ) : ℤ), ((b : ℕ) : ℤ))

lemma second_near : ∀ a : Fin 3, ∀ b : Fin 2, ∀ dx dy : Fin 5,
    rep a b ≠ (((a : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((b : ℕ) : ℤ) + ((dy : ℕ) : ℤ) - 2) →
    3 ≤ (det second (sep (rep a b)
      (((a : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((b : ℕ) : ℤ) + ((dy : ℕ) : ℤ) - 2))).card := by
  decide +kernel

lemma second_plus : ∀ a : Fin 3, ∀ b : Fin 2,
    3 ≤ (det second (insert (rep a b) (N (rep a b)))).card := by
  decide +kernel

lemma reduce (u : V) : ∃ (t : V) (a : Fin 3) (b : Fin 2),
    t.1 % 3 = 0 ∧ t.2 % 2 = 0 ∧ u = t + rep a b := by
  refine ⟨(u.1 - u.1 % 3, u.2 - u.2 % 2), ⟨(u.1 % 3).toNat, by omega⟩,
    ⟨(u.2 % 2).toNat, by omega⟩, by dsimp only; omega, by dsimp only; omega, ?_⟩
  simp only [rep, Prod.ext_iff, Prod.fst_add, Prod.snd_add]
  omega

lemma second_condI : CondI second := by
  intro v
  obtain ⟨t, a, b, h1, h2, rfl⟩ := reduce v
  have : insert (t + rep a b) (N (t + rep a b))
      = (insert (rep a b) (N (rep a b))).image (t + ·) := by
    rw [image_insert, N_translate]
  rw [this, card_det_translate t h1 h2]
  exact second_plus a b

lemma second_condII : CondII second := by
  intro u v huv
  suffices 3 ≤ (det second (sep u v)).card by
    rw [card_det_sep] at this
    omega
  by_cases hf : 2 < (v.1 - u.1).natAbs ∨ 2 < (v.2 - u.2).natAbs
  · exact far second second_condI u v hf
  obtain ⟨t, a, b, h1, h2, rfl⟩ := reduce u
  simp only [rep, Prod.fst_add, Prod.snd_add] at hf
  obtain ⟨dx, hdx⟩ : ∃ dx : Fin 5, ((dx : ℕ) : ℤ) = v.1 - (t.1 + ((a : ℕ) : ℤ)) + 2 :=
    ⟨⟨(v.1 - (t.1 + ((a : ℕ) : ℤ)) + 2).toNat, by omega⟩, by dsimp only; omega⟩
  obtain ⟨dy, hdy⟩ : ∃ dy : Fin 5, ((dy : ℕ) : ℤ) = v.2 - (t.2 + ((b : ℕ) : ℤ)) + 2 :=
    ⟨⟨(v.2 - (t.2 + ((b : ℕ) : ℤ)) + 2).toNat, by omega⟩, by dsimp only; omega⟩
  have hv : v = t + (((a : ℕ) : ℤ) + ((dx : ℕ) : ℤ) - 2, ((b : ℕ) : ℤ) + ((dy : ℕ) : ℤ) - 2) := by
    simp only [Prod.ext_iff, Prod.fst_add, Prod.snd_add]
    omega
  rw [hv, sep_translate, card_det_translate t h1 h2]
  apply second_near a b dx dy
  intro h
  apply huv
  rw [hv, h]

theorem second_correcting : Correcting second :=
  (correcting_iff second).2 ⟨second_condI, second_condII⟩

/-- exactly `4kl` detectors in every `3k × 2l` rectangle: density `2/3` -/
theorem second_count (a : V) (k l : ℕ) :
    (det second (rect a (3 * k) (2 * l))).card = 4 * k * l := by
  let g : ZMod 3 → ZMod 2 → ℕ := fun x y => if x ≠ 2 ∧ y = 0 then 0 else 1
  have val : ∀ i j : ℕ, (second (pos a i j)).toNat
      = g ((i : ZMod 3) + (a.1 : ZMod 3)) ((j : ZMod 2) + (a.2 : ZMod 2)) := by
    intro i j
    have e1 : ((i : ZMod 3) + (a.1 : ZMod 3)) = (((pos a i j).1 : ℤ) : ZMod 3) := by
      simp [pos, add_comm]
    have e2 : ((j : ZMod 2) + (a.2 : ZMod 2)) = (((pos a i j).2 : ℤ) : ZMod 2) := by
      simp [pos, add_comm]
    have m1 : ∀ z : ℤ, (z : ZMod 3) = 2 ↔ z % 3 = 2 := by
      intro z
      have := ZMod.intCast_eq_intCast_iff' z 2 3
      simpa using this
    have m2 : ∀ z : ℤ, (z : ZMod 2) = 0 ↔ z % 2 = 0 := by
      intro z
      have := ZMod.intCast_eq_intCast_iff' z 0 2
      simpa using this
    simp only [g, e1, e2, second, m1, m2, ne_eq]
    by_cases h : ¬(pos a i j).1 % 3 = 2 ∧ (pos a i j).2 % 2 = 0 <;> simp [h]
  rw [card_det_rect]
  simp only [val]
  rw [mul_comm 3 k, mul_comm 2 l]
  have inner : ∀ y : ZMod 2, ∑ i ∈ range (k * 3), g ((i : ZMod 3) + (a.1 : ZMod 3)) y
      = k * ∑ x, g x y := fun y => Torus.sum_periods (fun x => g x y) _ k
  simp only [inner]
  rw [Torus.sum_periods (fun y => k * ∑ x, g x y), ← mul_sum]
  have : ∑ y, ∑ x, g x y = 4 := by decide
  rw [this]
  ring

end Second
end ErrLD

#print axioms ErrLD.Second.second_correcting
#print axioms ErrLD.Second.second_count
