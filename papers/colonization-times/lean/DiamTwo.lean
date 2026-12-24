import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Tactic

/-!
# The pointwise rate bound for graphs of diameter at most two

If any two distinct vertices of `G` are adjacent or have a common neighbour, then every nonempty
set `S` grows at rate at least `|Sᶜ| / (n - 1)`.
-/

open Finset

namespace DiamTwo

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Rate at which the occupied set `S` grows. -/
def rate (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : ℚ :=
  ∑ x ∈ S, ((Sᶜ.filter (G.Adj x)).card : ℚ) / G.degree x

theorem le_rate (G : SimpleGraph V) [DecidableRel G.Adj]
    (hG : ∀ x y, x ≠ y → G.Adj x y ∨ ∃ z, G.Adj x z ∧ G.Adj z y)
    (S : Finset V) (hS : S.Nonempty) :
    ((Sᶜ.card : ℚ)) / ((Fintype.card V : ℚ) - 1) ≤ rate G S := by
  have hcard : S.card + Sᶜ.card = Fintype.card V := card_add_card_compl S
  have hs : 1 ≤ S.card := hS.card_pos
  have hcardQ : (S.card : ℚ) + Sᶜ.card = Fintype.card V := by exact_mod_cast hcard
  have hsQ : (1 : ℚ) ≤ S.card := by exact_mod_cast hs
  by_cases hdom : ∀ y ∈ Sᶜ, ∃ x ∈ S, G.Adj x y
  · -- every unoccupied vertex has an occupied neighbour
    have hdeg : ∀ x, (G.degree x : ℚ) ≤ (Fintype.card V : ℚ) - 1 := by
      intro x
      have h := G.degree_lt_card_verts x
      have : (G.degree x : ℚ) + 1 ≤ Fintype.card V := by exact_mod_cast h
      linarith
    have hswap : rate G S = ∑ y ∈ Sᶜ, ∑ x ∈ S, if G.Adj x y then (G.degree x : ℚ)⁻¹ else 0 := by
      unfold rate
      rw [sum_comm]
      refine sum_congr rfl fun x _ => ?_
      rw [← sum_filter, sum_const, nsmul_eq_mul, div_eq_mul_inv]
    rw [hswap, div_eq_mul_inv, ← nsmul_eq_mul, ← sum_const]
    refine sum_le_sum fun y hy => ?_
    obtain ⟨x, hx, hxy⟩ := hdom y hy
    have hpos : (0 : ℚ) < G.degree x := by
      exact_mod_cast (G.degree_pos_iff_exists_adj x).2 ⟨y, hxy⟩
    calc ((Fintype.card V : ℚ) - 1)⁻¹ ≤ (G.degree x : ℚ)⁻¹ := inv_anti₀ hpos (hdeg x)
      _ = if G.Adj x y then (G.degree x : ℚ)⁻¹ else 0 := by rw [if_pos hxy]
      _ ≤ _ := single_le_sum (f := fun x => if G.Adj x y then (G.degree x : ℚ)⁻¹ else 0)
          (fun i _ => by split_ifs <;> positivity) hx
  · -- some unoccupied vertex `y` has none: every occupied vertex is active
    push Not at hdom
    obtain ⟨y, hy, hno⟩ := hdom
    have hone : (1 : ℚ) ≤ rate G S := by
      have hterm : ∀ x ∈ S, (S.card : ℚ)⁻¹ ≤ ((Sᶜ.filter (G.Adj x)).card : ℚ) / G.degree x := by
        intro x hx
        have hxy : x ≠ y := fun h => (mem_compl.1 hy) (h ▸ hx)
        obtain h | ⟨z, hxz, hzy⟩ := hG x y hxy
        · exact absurd h (hno x hx)
        have hz : z ∈ Sᶜ := mem_compl.2 fun h => hno z h hzy
        have ho : 1 ≤ (Sᶜ.filter (G.Adj x)).card := card_pos.2 ⟨z, by simp [mem_compl.1 hz, hxz]⟩
        have hd : G.degree x ≤ (S.card - 1) + (Sᶜ.filter (G.Adj x)).card := by
          rw [← G.card_neighborFinset_eq_degree, ← card_erase_of_mem hx]
          refine (card_le_card ?_).trans (card_union_le _ _)
          intro w hw
          have hw' : G.Adj x w := by simpa using hw
          by_cases hwS : w ∈ S
          · exact mem_union_left _ (mem_erase.2 ⟨hw'.ne', hwS⟩)
          · exact mem_union_right _ (by simp [hwS, hw'])
        have hpos : 0 < G.degree x := (G.degree_pos_iff_exists_adj x).2 ⟨z, hxz⟩
        have hle : G.degree x ≤ S.card * (Sᶜ.filter (G.Adj x)).card := by
          have h2 : S.card - 1 ≤ (S.card - 1) * (Sᶜ.filter (G.Adj x)).card :=
            Nat.le_mul_of_pos_right _ ho
          have h3 : (S.card - 1) * (Sᶜ.filter (G.Adj x)).card + (Sᶜ.filter (G.Adj x)).card
              = S.card * (Sᶜ.filter (G.Adj x)).card := by
            rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hs]
          linarith
        have hposQ : (0 : ℚ) < G.degree x := by exact_mod_cast hpos
        have hsp : (0 : ℚ) < S.card := by linarith
        have hleQ : (G.degree x : ℚ) ≤ S.card * (Sᶜ.filter (G.Adj x)).card := by
          exact_mod_cast hle
        rw [inv_eq_one_div, div_le_div_iff₀ hsp hposQ]
        linarith
      calc (1 : ℚ) = ∑ _x ∈ S, (S.card : ℚ)⁻¹ := by
            rw [sum_const, nsmul_eq_mul, mul_inv_cancel₀ (by linarith)]
        _ ≤ rate G S := sum_le_sum hterm
    refine le_trans ?_ hone
    refine div_le_one_of_le₀ (by linarith) (by linarith)

end DiamTwo

#print axioms DiamTwo.le_rate
