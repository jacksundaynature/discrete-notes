import B037.Check
import B037.Shrink
import Mathlib.Tactic.Ring

/-!
# The finite checks cover every step

`okIdx_sound`: if `okIdx` holds at every index below `nidx M`, then `f ≥ 0` for every step that obeys the rules for `M`.
`okIdxB_sound`: if `okIdxB` holds at every index below `nidx 10`, then `f(e) - f(e') ≥ 0` for every step `e` for `M = 10`
and every cut. The tables are arbitrary here.
-/

set_option maxRecDepth 100000

namespace Bars037B

theorem rowPs_of {M p c : ℕ} {x : Option ℕ} (hM : 1 ≤ M) (h : rowState M p c x) : p ∈ rowPs M c x := by
  simp only [rowState, afterBar] at h
  rcases h with ⟨rfl, rfl, v, rfl, hv⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, hp, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, v, rfl, hv⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨hc, hp, rfl⟩
  · simp [rowPs, hv]
  · have h1 : ¬ (M - 1 + 2 ≤ M) := by omega
    have h2 : M - 1 + 1 = M := by omega
    simp only [rowPs, Nat.beq_refl, Nat.beq_eq, Nat.ble_eq, h1, h2, if_true, if_false]
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    omega
  · simp [rowPs]
    omega
  · have h2 : M - 1 + 1 = M := by omega
    simp [rowPs, h2]
  · have h2 : ¬ (v + 1 = M) := by omega
    simp [rowPs, h2, hv.1, hv.2]
  · simp [rowPs]
  · rcases hc with rfl | rfl | rfl <;> simp [rowPs] <;> omega

theorem rowState_lt {M p c : ℕ} {x : Option ℕ} (h : rowState M p c x) : p < 7 ∧ c < 7 := by
  simp only [rowState, afterBar] at h
  rcases h with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> omega

theorem rowState_le {M p c : ℕ} {x : Option ℕ} (h : rowState M p c x) : ∀ v, x = some v → v ≤ M := by
  intro v hv
  subst hv
  simp only [rowState] at h
  rcases h with ⟨-, -, u, hu, hv⟩ | ⟨-, -, hx⟩ | ⟨-, -, hx⟩ | ⟨-, -, hx⟩ | ⟨-, -, u, hu, hv⟩ | ⟨-, -, hx⟩ | ⟨-, -, hx⟩
  all_goals first | (cases hu; omega) | (cases hx; omega) | (cases hx)

/-- The code of a clock. -/
def ecl : Option ℕ → ℕ
  | none => 0
  | some v => v + 1

theorem dcl_ecl (x : Option ℕ) : dcl (ecl x) = x := by
  cases x <;> simp [dcl, ecl]

theorem ecl_lt {M : ℕ} {x : Option ℕ} (h : ∀ v, x = some v → v ≤ M) : ecl x < M + 2 := by
  cases x with
  | none => simp [ecl]
  | some v => have := h v rfl; simp only [ecl]; omega

theorem dec4 {B e0 e1 e2 h : ℕ} (h0 : e0 < B) (h1 : e1 < B) (h2 : e2 < B) :
    (e2 + B * (e1 + B * (e0 + B * h))) % B = e2 ∧ (e2 + B * (e1 + B * (e0 + B * h))) / B % B = e1 ∧
      (e2 + B * (e1 + B * (e0 + B * h))) / B / B % B = e0 ∧ (e2 + B * (e1 + B * (e0 + B * h))) / B / B / B = h := by
  have hB : 0 < B := by omega
  simp only [Nat.add_mul_mod_self_left, Nat.add_mul_div_left _ _ hB, Nat.mod_eq_of_lt h0, Nat.mod_eq_of_lt h1,
    Nat.mod_eq_of_lt h2, Nat.div_eq_of_lt h0, Nat.div_eq_of_lt h1, Nat.div_eq_of_lt h2, zero_add]
  exact ⟨trivial, trivial, trivial, trivial⟩

theorem lt_step {B e X Y : ℕ} (he : e < B) (hX : X < Y) : e + B * X < B * Y :=
  calc e + B * X < B + B * X := by omega
    _ = B * (X + 1) := by ring
    _ ≤ B * Y := Nat.mul_le_mul_left _ hX

theorem chk_some {v : Option ℤ} (h : chk v = true) : ∃ w, v = some w ∧ 0 ≤ w := by
  cases v with
  | none => simp [chk] at h
  | some w => exact ⟨w, rfl, by simpa [chk] using h⟩

/-- Every step that obeys the rules is in the list of its index. -/
theorem mem_stepsOf {M : ℕ} {e : Step} (hM : 1 ≤ M) (h : e.ok M) :
    ((e.r0.p, e.r1.p, e.r2.p), (e.r0.n, e.r0.y, e.r0.pay), (e.r1.n, e.r1.y, e.r1.pay), (e.r2.n, e.r2.y, e.r2.pay)) ∈
      stepsOf M e.r0.c e.r1.c e.r2.c e.r0.x e.r1.x e.r2.x e.r0.p := by
  obtain ⟨⟨s0, n0⟩, ⟨s1, n1⟩, ⟨s2, n2⟩, hp, hc, hn⟩ := h
  have q0 := rowPs_of hM s0
  have q1 := rowPs_of hM s1
  have q2 := rowPs_of hM s2
  unfold stepsOf
  rw [if_pos hc]
  dsimp only
  refine List.mem_flatMap.2 ⟨_, ?_, List.mem_map.2 ⟨_, ?_, rfl⟩⟩
  · refine List.mem_flatMap.2 ⟨e.r0.p, List.mem_filter.2 ⟨q0, Nat.beq_refl _⟩, ?_⟩
    refine List.mem_flatMap.2 ⟨e.r1.p, q1, ?_⟩
    exact List.mem_map.2 ⟨e.r2.p, List.mem_filter.2 ⟨q2, hp⟩, rfl⟩
  · refine List.mem_flatMap.2 ⟨(e.r0.n, e.r0.y, e.r0.pay), n0, ?_⟩
    refine List.mem_flatMap.2 ⟨(e.r1.n, e.r1.y, e.r1.pay), n1, ?_⟩
    exact List.mem_map.2 ⟨(e.r2.n, e.r2.y, e.r2.pay), List.mem_filter.2 ⟨n2, hn⟩, rfl⟩

/-- The index of a step. -/
def Step.idx (M : ℕ) (e : Step) : ℕ :=
  ecl e.r2.x + (M + 2) * (ecl e.r1.x + (M + 2) * (ecl e.r0.x + (M + 2) * ((e.r0.c * 7 + e.r1.c) * 7 + e.r2.c)))

theorem Step.c_lt {M : ℕ} {e : Step} (h : e.ok M) : e.r0.c < 7 ∧ e.r1.c < 7 ∧ e.r2.c < 7 :=
  ⟨(rowState_lt h.1.1).2, (rowState_lt h.2.1.1).2, (rowState_lt h.2.2.1.1).2⟩

theorem Step.idx_lt {M : ℕ} {e : Step} (h : e.ok M) : e.idx M < nidx M := by
  have hc := Step.c_lt h
  have l0 := ecl_lt (rowState_le h.1.1)
  have l1 := ecl_lt (rowState_le h.2.1.1)
  have l2 := ecl_lt (rowState_le h.2.2.1.1)
  unfold Step.idx nidx
  exact lt_step l2 (lt_step l1 (lt_step l0 (by omega)))

theorem Step.idx_dec {M : ℕ} {e : Step} (h : e.ok M) :
    e.idx M % (M + 2) = ecl e.r2.x ∧ e.idx M / (M + 2) % (M + 2) = ecl e.r1.x ∧
      e.idx M / (M + 2) / (M + 2) % (M + 2) = ecl e.r0.x ∧
      e.idx M / (M + 2) / (M + 2) / (M + 2) % 7 = e.r2.c ∧ e.idx M / (M + 2) / (M + 2) / (M + 2) / 7 % 7 = e.r1.c ∧
      e.idx M / (M + 2) / (M + 2) / (M + 2) / 7 / 7 = e.r0.c := by
  have hc := Step.c_lt h
  obtain ⟨d2, d1, d0, d3⟩ := dec4 (h := (e.r0.c * 7 + e.r1.c) * 7 + e.r2.c) (ecl_lt (rowState_le h.1.1))
    (ecl_lt (rowState_le h.2.1.1)) (ecl_lt (rowState_le h.2.2.1.1))
  unfold Step.idx
  refine ⟨d2, d1, d0, ?_, ?_, ?_⟩ <;> rw [d3] <;> omega

set_option maxHeartbeats 1000000 in
/-- Proposition 5 (a) for one `M` from the check of all indices. -/
theorem okIdx_sound {F P : TL} {D K M : ℕ} (hM : 1 ≤ M) (hall : ∀ g, g < nidx M → okIdx F P D K M g = true) :
    ∀ e : Step, e.ok M → ∃ v, e.fv F P D K M = some v ∧ 0 ≤ v := by
  intro e h
  have hg : okIdx F P D K M (e.idx M) = true := hall _ (Step.idx_lt h)
  obtain ⟨d2, d1, d0, c2, c1, c0⟩ := Step.idx_dec h
  have hp := (rowState_lt h.1.1).1
  have hj : okIdxP F P D K M (e.idx M) e.r0.p = true :=
    List.all_eq_true.1 hg e.r0.p (by simp only [List.mem_range'_1]; omega)
  have hk : (stepsOf M e.r0.c e.r1.c e.r2.c e.r0.x e.r1.x e.r2.x e.r0.p).all (fun ((p0, p1, p2), a, b, d) =>
      chk (fval F P D K M p0 p1 p2 e.r0.c e.r1.c e.r2.c a.1 b.1 d.1 e.r0.x e.r1.x e.r2.x a.2.1 b.2.1 d.2.1
        (a.2.2 + b.2.2 + d.2.2))) = true := by
    unfold okIdxP at hj
    simp only [d2, d1, d0, c2, c1, c0, dcl_ecl] at hj
    exact hj
  have hx := List.all_eq_true.1 hk _ (mem_stepsOf hM h)
  simp only at hx
  obtain ⟨w, hw, hw0⟩ := chk_some hx
  exact ⟨w, hw, hw0⟩

theorem lowB_eq (b : ℕ) (x : Option ℕ) : lowB b x = low b x := by
  cases x <;> simp [lowB, low]

theorem lamB_eq (b : ℕ) (x : Option ℕ) : lamB b x = lam b x := by
  cases x <;> simp [lamB, lam]

theorem dpayB_eq (c n : ℕ) (l : ℤ) : dpayB c n l = dpay c n l := by
  simp only [dpayB, dpay, Nat.beq_eq, Bool.or_eq_true]

theorem cutB_of {M b : ℕ} {e : Step} (h : e.cutP M b) :
    cutB M b (fcl e.r0.p e.r0.c e.r0.x) (fcl e.r1.p e.r1.c e.r1.x) (fcl e.r2.p e.r2.c e.r2.x) = true := by
  change cutB M b e.r0.fc e.r1.fc e.r2.fc = true
  obtain ⟨hp, hb, hbM, k0, k1, k2⟩ := h
  revert hp k0 k1 k2
  generalize e.r0.fc = a0
  generalize e.r1.fc = a1
  generalize e.r2.fc = a2
  intro hp k0 k1 k2
  rcases a0 with _ | v0 <;> rcases a1 with _ | v1 <;> rcases a2 with _ | v2 <;>
    simp only [okv, cutB, isPt, okvB, Bool.and_eq_true, Bool.or_eq_true, Nat.beq_eq, Nat.ble_eq, reduceCtorEq,
      Option.some.injEq, or_false, false_or, Bool.false_eq_true, and_true] at hp k0 k1 k2 ⊢ <;> omega

theorem cmp_some {v w : Option ℤ} (h : cmp v w = true) : ∃ a b, v = some a ∧ w = some b ∧ 0 ≤ a - b := by
  cases v <;> cases w <;> simp_all [cmp]

set_option maxHeartbeats 1000000 in
/-- Proposition 5 (b) from the check of all indices. -/
theorem okIdxB_sound {F P : TL} {D K : ℕ} (hall : ∀ g, g < nidx 10 → okIdxB F P D K g = true) :
    ∀ (e : Step) b, e.ok 10 → e.cutP 10 b →
      ∃ v v', e.fv F P D K 10 = some v ∧ (e.sh b).fv F P D K 9 = some v' ∧ 0 ≤ v - v' := by
  intro e b h hc
  have hg : okIdxB F P D K (e.idx 10) = true := hall _ (Step.idx_lt h)
  obtain ⟨d2, d1, d0, c2, c1, c0⟩ := Step.idx_dec h
  have hp := (rowState_lt h.1.1).1
  have hcut := cutB_of hc
  obtain ⟨-, hb, hbM, -⟩ := hc
  have hj : okIdxBP F P D K (e.idx 10) e.r0.p = true :=
    List.all_eq_true.1 hg e.r0.p (by simp only [List.mem_range'_1]; omega)
  have hk : (stepsOf 10 e.r0.c e.r1.c e.r2.c e.r0.x e.r1.x e.r2.x e.r0.p).all (fun ((p0, p1, p2), a, b, d) =>
      (List.range' 3 7).all fun t =>
        !(cutB 10 t (fcl p0 e.r0.c e.r0.x) (fcl p1 e.r1.c e.r1.x) (fcl p2 e.r2.c e.r2.x)) ||
        cmp (fval F P D K 10 p0 p1 p2 e.r0.c e.r1.c e.r2.c a.1 b.1 d.1 e.r0.x e.r1.x e.r2.x a.2.1 b.2.1 d.2.1
          (a.2.2 + b.2.2 + d.2.2))
          (fval F P D K 9 p0 p1 p2 e.r0.c e.r1.c e.r2.c a.1 b.1 d.1 (lowB t e.r0.x) (lowB t e.r1.x) (lowB t e.r2.x)
            (lowB (t - 1) a.2.1) (lowB (t - 1) b.2.1) (lowB (t - 1) d.2.1)
            ((a.2.2 - dpayB e.r0.c a.1 (lamB t e.r0.x)) + (b.2.2 - dpayB e.r1.c b.1 (lamB t e.r1.x)) +
              (d.2.2 - dpayB e.r2.c d.1 (lamB t e.r2.x))))) = true := by
    unfold okIdxBP at hj
    simp only [d2, d1, d0, c2, c1, c0, dcl_ecl] at hj
    exact hj
  have ht := List.all_eq_true.1 hk _ (mem_stepsOf (by omega) h)
  simp only [List.all_eq_true] at ht
  have hb' := ht b (by simp only [List.mem_range'_1]; omega)
  simp only [hcut, Bool.not_true, Bool.false_or, lowB_eq, lamB_eq, dpayB_eq] at hb'
  obtain ⟨v, v', e1, e2, hv⟩ := cmp_some hb'
  refine ⟨v, v', e1, ?_, hv⟩
  rw [← e2]
  rfl

/-! ## Putting the blocks together -/

theorem all_cat {f : ℕ → Bool} {a k l : ℕ} (h1 : (List.range' a k).all f = true)
    (h2 : (List.range' (a + k) l).all f = true) : (List.range' a (k + l)).all f = true := by
  simp only [List.all_eq_true, List.mem_range'_1] at h1 h2 ⊢
  intro x hx
  by_cases hk : x < a + k
  · exact h1 x ⟨hx.1, hk⟩
  · exact h2 x ⟨by omega, by omega⟩

theorem all_lt {f : ℕ → Bool} {N : ℕ} (h : (List.range' 0 N).all f = true) : ∀ g, g < N → f g = true := by
  simp only [List.all_eq_true, List.mem_range'_1] at h
  intro g hg
  exact h g ⟨Nat.zero_le _, by omega⟩

theorem one_a {F P : TL} {D K M g : ℕ} (h : (List.range' 0 7).all (okIdxP F P D K M g) = true) :
    (List.range' g 1).all (okIdx F P D K M) = true := by
  simp only [List.range'_one, List.all_cons, List.all_nil, Bool.and_true]
  exact h

theorem one_b {F P : TL} {D K g : ℕ} (h : (List.range' 0 7).all (okIdxBP F P D K g) = true) :
    (List.range' g 1).all (okIdxB F P D K) = true := by
  simp only [List.range'_one, List.all_cons, List.all_nil, Bool.and_true]
  exact h

end Bars037B
