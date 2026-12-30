-- Subtraction games with two fixed moves and one varying move: the games {3, 8, c}, and Zhang's linearity conjecture for all two-move bases with a + b ≤ 52 — Theorem 1, period table.
import Mathlib

def game38 (c : ℕ) (g : ℕ → ℕ) : Prop :=
  ∀ n, let seen := fun v => ∃ s ∈ ({3,8,c} : Finset ℕ), s ≤ n ∧ g (n-s) = v
       (¬ seen (g n)) ∧ ∀ v < g n, seen v

def repeatsFrom (g : ℕ → ℕ) (l t : ℕ) : Prop :=
  0 < t ∧ ∀ n ≥ l, g (n+t) = g n

def period38 (c : ℕ) : ℕ × ℕ :=
  if c = 11 then (0,54)
  else if c = 22 then (87,5)
  else if c = 12 then (16,5)
  else if c = 17 then (72,5)
  else match c % 11 with
    | 0 | 6 => (3*c+21,c+3)
    | 1 | 7 => (c+4,c+3)
    | 2 => (0,c+3)
    | 3 | 8 => (0,11)
    | _ => (0,c+8)

set_option maxHeartbeats 8000000
set_option maxRecDepth 8000

theorem rangeCheck (N : ℕ) (b : ℕ → Bool) (h : (List.range N).all b = true)
    (i : ℕ) (hi : i < N) : b i = true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)

theorem mexCheck (c : ℕ) (g : ℕ → ℕ) (n : ℕ)
    (h : (let s := fun v => (3 ≤ n && g (n-3) == v) || (8 ≤ n && g (n-8) == v) ||
          (c ≤ n && g (n-c) == v)
          !(s (g n)) && (List.range (g n)).all s) = true) :
    let seen := fun v => ∃ s ∈ ({3,8,c} : Finset ℕ), s ≤ n ∧ g (n-s) = v
    (¬ seen (g n)) ∧ ∀ v < g n, seen v := by
  simp only [Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq, or_assoc] at h
  simp only [Finset.mem_insert, Finset.mem_singleton, exists_eq_or_imp, exists_eq_left]
  refine ⟨?_,h.2⟩
  intro z
  have y := h.1
  have yy : ((decide (3 ≤ n) && g (n-3) == g n) || (decide (8 ≤ n) && g (n-8) == g n) || (decide (c ≤ n) && g (n-c) == g n)) = true := by
    simpa only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, or_assoc] using z
  exact Bool.false_ne_true (y.symm.trans yy)

-- The low two bits of w store the letter at zero. The next pairs of
-- bits store the remaining prefix and one period, in increasing order.
-- After l+c every predecessor lies in the periodic part, so the finite
-- mex check propagates by subtracting p.
theorem finiteGame (c l p w : ℕ) (hp : 0 < p) (hc : 8 < c)
    (h : (let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
          (List.range (l+p+c)).all fun n =>
            let s := fun v => (3 ≤ n && g (n-3) == v) || (8 ≤ n && g (n-8) == v) ||
              (c ≤ n && g (n-c) == v)
            !(s (g n)) && (List.range (g n)).all s) = true) :
    let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
    game38 c g ∧ repeatsFrom g l p := by
  let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
  have per : repeatsFrom g l p := by
    refine ⟨hp, fun n hn => ?_⟩
    dsimp only [g]
    rw [if_neg (by omega), if_neg (by omega), show n+p-l = n-l+p by omega, Nat.add_mod_right]
  refine ⟨?_, per⟩
  change game38 c g
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < l+p+c
    · exact mexCheck c g n (rangeCheck _ _ h n hn)
    have eq : ∀ v, (∃ s ∈ ({3,8,c} : Finset ℕ), s ≤ n ∧ g (n-s) = v) ↔
        (∃ s ∈ ({3,8,c} : Finset ℕ), s ≤ n-p ∧ g (n-p-s) = v) := by
      intro v
      apply exists_congr
      intro s
      apply and_congr_right
      intro hs
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      rw [show n-s = n-p-s+p by omega, per.2 _ (by omega)]
      simp only [show s ≤ n by omega, show s ≤ n-p by omega]
    dsimp only
    have en := per.2 (n-p) (by omega)
    rw [Nat.sub_add_cancel (show p ≤ n by omega)] at en
    rw [en]
    simp only [eq]
    exact ih (n-p) (by omega)

theorem tailShift {g : ℕ → ℕ} {l p : ℕ} (h : repeatsFrom g l p)
    (n k : ℕ) (hn : l ≤ n) : g (n+k*p) = g n := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.succ_mul, ← Nat.add_assoc, h.2 _ (by omega), ih]

theorem pullBack38 {g : ℕ → ℕ} {l p t m : ℕ} (h : repeatsFrom g l p)
    (ht : repeatsFrom g m t) : repeatsFrom g l t := by
  refine ⟨ht.1, fun n hn => ?_⟩
  have hm := Nat.le_mul_of_pos_right m h.1
  rw [← tailShift h (n+t) m (by omega), show n+t+m*p = n+m*p+t by omega,
    ht.2 _ (by omega), tailShift h n m hn]

theorem endPoint38 {g : ℕ → ℕ} {l p : ℕ} (h : repeatsFrom g l p)
    (hl : l = 0 ∨ g (l-1+p) ≠ g (l-1))
    (ht : ∀ t < p, 0 < t → ¬ repeatsFrom g l t) :
    IsLeast {t | ∃ m, repeatsFrom g m t} p ∧
    IsLeast {m | repeatsFrom g m p} l := by
  refine ⟨⟨⟨l,h⟩, ?_⟩, ⟨h, ?_⟩⟩
  · rintro t ⟨m,hm⟩
    exact le_of_not_gt fun e => ht t e hm.1 (pullBack38 h hm)
  · intro m hm
    change repeatsFrom g m p at hm
    by_contra! e
    exact (hl.resolve_left (by omega)) (hm.2 (l-1) (by omega))

theorem shortCheck (c l p w a : ℕ) (hp : 0 < p) (hc : 8 < c)
    (h : (let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
          (List.range (l+p+c)).all fun n =>
            let s := fun v => (3 ≤ n && g (n-3) == v) || (8 ≤ n && g (n-8) == v) ||
              (c ≤ n && g (n-c) == v)
            !(s (g n)) && (List.range (g n)).all s) = true)
    (e : (let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
          (l == 0 || g (l-1+p) != g (l-1)) &&
          (List.range p).all fun t => t == 0 || (List.range 44).any fun i =>
            g (l+a+i+t) != g (l+a+i)) = true) :
    ∃ g, game38 c g ∧ IsLeast {t | ∃ m, repeatsFrom g m t} p ∧
      IsLeast {m | repeatsFrom g m p} l := by
  let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
  obtain ⟨hg,hp'⟩ := finiteGame c l p w hp hc h
  simp only [Bool.and_eq_true] at e
  refine ⟨g,hg,endPoint38 hp' ?_ ?_⟩
  · simpa only [Bool.or_eq_true, beq_iff_eq, bne_iff_ne] using e.1
  · intro t ht hpos rep
    have z := rangeCheck _ _ e.2 t ht
    simp only [Bool.or_eq_true, beq_iff_eq, List.any_eq_true, bne_iff_ne] at z
    obtain ⟨i,_,hi⟩ := z.resolve_left (by omega)
    exact hi (rep.2 (l+a+i) (by omega))

-- A shorter period gives a period away from both ends of the row:
-- first take the smaller of t and p-t, then a suitable multiple.
theorem middle38 {g : ℕ → ℕ} {l p t : ℕ} (h : repeatsFrom g l p)
    (ht : repeatsFrom g l t) (hlt : t < p) (hp : 100 ≤ p) :
    ∃ d, 33 ≤ d ∧ d+33 ≤ p ∧ repeatsFrom g l d := by
  have aux : ∀ s, 0 < s → 2*s ≤ p → repeatsFrom g l s →
      ∃ d, 33 ≤ d ∧ d+33 ≤ p ∧ repeatsFrom g l d := by
    intro s hs hsp hrep
    by_cases hbig : 33 ≤ s
    · exact ⟨s,hbig,by omega,hrep⟩
    have z := Nat.mod_add_div 33 s
    have z' := Nat.mod_lt 33 hs
    refine ⟨(33/s+1)*s, ?_, ?_, ?_⟩
    · rw [Nat.succ_mul, Nat.mul_comm (33/s) s]
      omega
    · rw [Nat.succ_mul, Nat.mul_comm (33/s) s]
      omega
    · exact ⟨by positivity, fun n hn => tailShift hrep n _ hn⟩
  have ht0 := ht.1
  by_cases hb : 2*t ≤ p
  · exact aux t ht0 hb ht
  refine aux (p-t) (by omega) (by omega) ⟨by omega, fun n hn => ?_⟩
  rw [← ht.2 (n+(p-t)) (by omega), show n+(p-t)+t = n+p by omega, h.2 n hn]

-- A period in the middle range moves any failure of the 11-step
-- equality into a column where that equality is known.
theorem longCheck (c l p : ℕ) (hl : l ≤ 4*p) (hp : 100 ≤ p)
    (H : ∃ g, game38 c g ∧ repeatsFrom g l p ∧
      (l = 0 ∨ g (l-1+p) ≠ g (l-1)) ∧
      (∀ j i : ℕ, 15 ≤ i → i+18 < p → g (j*p+i+11) = g (j*p+i)) ∧
      ∃ i < p, g (4*p+i+11) ≠ g (4*p+i)) :
    ∃ g, game38 c g ∧ IsLeast {t | ∃ m, repeatsFrom g m t} p ∧
      IsLeast {m | repeatsFrom g m p} l := by
  obtain ⟨g,hg,rep,e,flat,i,hi,ne⟩ := H
  refine ⟨g,hg,endPoint38 rep e ?_⟩
  intro t ht _ rt
  obtain ⟨d,hd,hdp,rd⟩ := middle38 rep rt ht hp
  apply ne
  by_cases h : i < 15
  · rw [← rd.2 (4*p+i+11) (by omega), ← rd.2 (4*p+i) (by omega),
        show 4*p+i+11+d = 4*p+(i+d)+11 by omega, show 4*p+i+d = 4*p+(i+d) by omega]
    exact flat 4 (i+d) (by omega) (by omega)
  by_cases hi' : i+18 < p
  · exact flat 4 i (by omega) hi'
  rw [← rd.2 (4*p+i+11) (by omega), ← rd.2 (4*p+i) (by omega),
      show 4*p+i+11+d = 4*p+(i+d-p)+11+p by omega,
      show 4*p+i+d = 4*p+(i+d-p)+p by omega,
      rep.2 _ (by omega), rep.2 _ (by omega)]
  exact flat 4 (i+d-p) (by omega) (by omega)

-- Insert a block of eleven letters in each row. Near the cut either
-- choice of the old column gives the same letter.
theorem slide38 (g : ℕ → ℕ) (p : ℕ) (hp : 100 ≤ p)
    (flat : ∀ j i : ℕ, 15 ≤ i → i+18 < p → g (j*p+i+11) = g (j*p+i))
    (f : ℕ → ℕ)
    (hf : ∀ j i : ℕ, i < p+11 →
      f (j*(p+11)+i) = g (j*p+(if i < 26 then i else i-11)))
    (j i : ℕ) (hi : i < p+11) (x : ℕ)
    (hx : (x = i ∧ i < 42) ∨ (x = i-11 ∧ 26 ≤ i)) :
    f (j*(p+11)+i) = g (j*p+x) := by
  rw [hf j i hi]
  split
  · rcases hx with ⟨rfl,_⟩ | ⟨_,_⟩
    · rfl
    · omega
  · rcases hx with ⟨he,h⟩ | ⟨he,_⟩ <;> subst x
    · rw [← flat j (i-11) (by omega) (by omega), show j*p+(i-11)+11 = j*p+i by omega]
    · rfl

-- For each row of length p+11, map its column i back to i or i-11.
-- The overlap in slide38 accommodates all three predecessor offsets.
-- The preperiod boundary lies at column v of row u.
theorem stretch38 (c l p u v : ℕ) (hp : 100 ≤ p) (hc : c+3 = p ∨ c+8 = p)
    (hl : l = u*p+v) (hv : v ≤ 14)
    (H : ∃ g, game38 c g ∧ repeatsFrom g l p ∧
      (l = 0 ∨ g (l-1+p) ≠ g (l-1)) ∧
      (∀ j i : ℕ, 15 ≤ i → i+18 < p → g (j*p+i+11) = g (j*p+i)) ∧
      ∃ i < p, g (4*p+i+11) ≠ g (4*p+i)) :
    ∃ g, game38 (c+11) g ∧ repeatsFrom g (u*(p+11)+v) (p+11) ∧
      (u*(p+11)+v = 0 ∨ g (u*(p+11)+v-1+(p+11)) ≠ g (u*(p+11)+v-1)) ∧
      (∀ j i : ℕ, 15 ≤ i → i+18 < p+11 → g (j*(p+11)+i+11) = g (j*(p+11)+i)) ∧
      ∃ i < p+11, g (4*(p+11)+i+11) ≠ g (4*(p+11)+i) := by
  obtain ⟨g,hg,rep,e,flat,m,hm,ne⟩ := H
  let P := p+11
  let f := fun n : ℕ => g (n/P*p + (if n%P < 26 then n%P else n%P-11))
  have hf : ∀ j i : ℕ, i < P → f (j*P+i) = g (j*p+(if i < 26 then i else i-11)) := by
    intro j i hi
    have hP : 0 < P := by unfold P; omega
    unfold f
    rw [Nat.add_comm (j*P) i, Nat.add_mul_div_right _ _ hP, Nat.add_mul_mod_self_right,
      Nat.mod_eq_of_lt hi, Nat.div_eq_of_lt hi, Nat.zero_add]
  have slide := slide38 g p hp flat f hf
  have block : ∀ j i : ℕ, i < p → (j*P+i ≥ u*P+v ↔ j*p+i ≥ l) := by
    intro j i hi
    have hP : 0 < P := by unfold P; omega
    rcases lt_trichotomy j u with h|h|h
    · have h1 := Nat.mul_le_mul_right P h
      have h2 := Nat.mul_le_mul_right p h
      rw [Nat.succ_mul] at h1 h2
      unfold P at *
      omega
    · subst j
      omega
    · have h1 := Nat.mul_le_mul_right P h
      have h2 := Nat.mul_le_mul_right p h
      rw [Nat.succ_mul] at h1 h2
      unfold P at *
      omega
  have decomp : ∀ n, ∃ j i : ℕ, i < P ∧ n = j*P+i := by
    intro n
    exact ⟨n/P,n%P,Nat.mod_lt _ (by unfold P; omega), by rw [Nat.mul_comm, Nat.div_add_mod]⟩
  refine ⟨f,?_,⟨by omega,?_⟩,?_,?_,?_⟩
  · intro n
    obtain ⟨j,i,hi,rfl⟩ := decomp n
    let x := if i < 34 then i else i-11
    have fx : f (j*P+i) = g (j*p+x) := slide j i hi x (by unfold x; split <;> omega)
    have small : ∀ v s : ℕ, s ≤ 8 →
        ((s ≤ j*P+i ∧ f (j*P+i-s) = v) ↔
        (s ≤ j*p+x ∧ g (j*p+x-s) = v)) := by
      intro v s hs
      unfold P at hi
      by_cases h : s ≤ i
      · have hx : s ≤ x := by unfold x; split <;> omega
        rw [show j*P+i-s = j*P+(i-s) by omega, show j*p+x-s = j*p+(x-s) by omega,
          slide j (i-s) (by omega) (x-s) (by unfold x; split <;> omega)]
        simp only [show s ≤ j*P+i by omega, show s ≤ j*p+x by omega]
      have hx : x = i := if_pos (by omega)
      rw [hx]
      cases j with
      | zero => simp [show ¬s ≤ i by omega]
      | succ j =>
        rw [Nat.succ_mul, Nat.succ_mul, show j*P+P+i-s = j*P+(p+11+i-s) by unfold P; omega,
          show j*p+p+i-s = j*p+(p+i-s) by omega,
          slide j (p+11+i-s) (by omega) (p+i-s) (by omega)]
        unfold P
        simp only [show s ≤ j*(p+11)+(p+11)+i by omega, show s ≤ j*p+p+i by omega]
    have big : ∀ v, (c+11 ≤ j*P+i ∧ f (j*P+i-(c+11)) = v) ↔
        (c ≤ j*p+x ∧ g (j*p+x-c) = v) := by
      intro v
      unfold P at hi
      by_cases h : c+11 ≤ i
      · have hx : x = i-11 := if_neg (by omega)
        rw [hx, show j*P+i-(c+11) = j*P+(i-(c+11)) by omega,
          show j*p+(i-11)-c = j*p+(i-(c+11)) by omega,
          slide j (i-(c+11)) (by omega) (i-(c+11)) (by omega)]
        simp only [show c+11 ≤ j*P+i by omega, show c ≤ j*p+(i-11) by omega]
      have hx : x < c := by unfold x; split <;> omega
      cases j with
      | zero => simp [show ¬c+11 ≤ i by omega, show ¬c ≤ x by omega]
      | succ j =>
        rw [Nat.succ_mul, Nat.succ_mul,
          show j*P+P+i-(c+11) = j*P+(p+i-c) by unfold P; omega,
          show j*p+p+x-c = j*p+(p+x-c) by omega,
          slide j (p+i-c) (by omega) (p+x-c) (by unfold x; split <;> omega)]
        unfold P
        simp only [show c+11 ≤ j*(p+11)+(p+11)+i by omega, show c ≤ j*p+p+x by omega]
    have old := hg (j*p+x)
    dsimp only at old ⊢
    simp only [Finset.mem_insert, Finset.mem_singleton, exists_eq_or_imp, exists_eq_left] at old ⊢
    rw [fx]
    have s3 := fun v => small v 3 (by decide)
    have s8 := fun v => small v 8 (by decide)
    simp only [s3, s8, big]
    exact old
  · intro n hn
    obtain ⟨j,i,hi,rfl⟩ := decomp n
    change f (j*P+i+P) = f (j*P+i)
    rw [show j*P+i+P = (j+1)*P+i by rw [Nat.succ_mul]; omega, hf _ _ hi, hf _ _ hi,
      Nat.succ_mul, show j*p+p+(if i < 26 then i else i-11) =
      j*p+(if i < 26 then i else i-11)+p by omega]
    change u*P+v ≤ j*P+i at hn
    apply rep.2
    split
    · exact (block j i (by omega)).mp hn
    · have ju : u ≤ j := by
        by_contra! h
        have z := Nat.mul_le_mul_right P h
        rw [Nat.succ_mul] at z
        omega
      have zz := Nat.mul_le_mul_right P ju
      have z' := (block j (i-11) (by omega)).mp (by omega)
      exact z'
  · rcases e with e|e
    · left
      have z : u = 0 := by by_contra! h; have := Nat.le_mul_of_pos_left p (by omega : 0 < u); omega
      simp [z] at hl ⊢
      omega
    right
    by_cases h : v = 0
    · have hu : u ≠ 0 := by
        intro hu
        simp [hu,h] at hl
        subst l
        exact e (rep.2 0 (by omega))
      obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hu
      rw [Nat.succ_mul] at hl
      rw [Nat.succ_mul, show k*(p+11)+(p+11)+v-1 = k*(p+11)+(p+10) by omega,
        show k*(p+11)+(p+10)+(p+11) = (k+1)*(p+11)+(p+10) by rw [Nat.succ_mul]; omega,
        slide (k+1) (p+10) (by omega) (p-1) (by omega), slide k (p+10) (by omega) (p-1) (by omega),
        Nat.succ_mul, show k*p+p+(p-1) = l-1+p by omega, show k*p+(p-1) = l-1 by omega]
      exact e
    · rw [show u*(p+11)+v-1 = u*(p+11)+(v-1) by omega,
        show u*(p+11)+(v-1)+(p+11) = (u+1)*(p+11)+(v-1) by rw [Nat.succ_mul]; omega,
        slide (u+1) (v-1) (by omega) (v-1) (by omega), slide u (v-1) (by omega) (v-1) (by omega),
        Nat.succ_mul, show u*p+p+(v-1) = l-1+p by omega, show u*p+(v-1) = l-1 by omega]
      exact e
  · intro j i hi hi'
    rw [show j*(p+11)+i+11 = j*(p+11)+(i+11) by omega,
        slide j (i+11) (by omega) i (by omega)]
    by_cases h : i < 26
    · rw [slide j i (by omega) i (by omega)]
    · rw [slide j i (by omega) (i-11) (by omega), ← flat j (i-11) (by omega) (by omega),
        show j*p+(i-11)+11 = j*p+i by omega]
  · by_cases h : m < 15
    · refine ⟨m,by omega,?_⟩
      rw [show 4*(p+11)+m+11 = 4*(p+11)+(m+11) by omega,
        slide 4 (m+11) (by omega) (m+11) (by omega), slide 4 m (by omega) m (by omega),
        ← Nat.add_assoc]
      exact ne
    have hm' : p ≤ m+18 := by
      by_contra! z
      exact ne (flat 4 m (by omega) z)
    refine ⟨m+11,by omega,?_⟩
    rw [slide 4 (m+11) (by omega) m (by omega)]
    by_cases z : m+11 < p
    · rw [show 4*(p+11)+(m+11)+11 = 4*(p+11)+(m+22) by omega,
        slide 4 (m+22) (by omega) (m+11) (by omega), ← Nat.add_assoc]
      exact ne
    · rw [show 4*(p+11)+(m+11)+11 = 5*(p+11)+(m+11-p) by omega,
        slide 5 (m+11-p) (by omega) (m+11-p) (by omega),
        show 5*p+(m+11-p) = 4*p+m+11 by omega]
      exact ne

theorem redundant38 (c : ℕ) (hc : 8 < c) (hm : c%11 = 3 ∨ c%11 = 8) :
    ∃ g, game38 c g ∧ IsLeast {t | ∃ m, repeatsFrom g m t} 11 ∧
      IsLeast {m | repeatsFrom g m 11} 0 := by
  have base := shortCheck 14 0 11 1443136 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  obtain ⟨f,hf,ht,hl⟩ := base
  refine ⟨f,?_,ht,hl⟩
  have per : repeatsFrom f 0 11 := hl.1
  intro n
  have z := hf n
  have imp14 : ∀ v, 14 ≤ n ∧ f (n-14) = v → 3 ≤ n ∧ f (n-3) = v := by
    rintro v ⟨hn,hv⟩
    rw [show n-3 = n-14+11 by omega, per.2 _ (by omega)]
    exact ⟨by omega,hv⟩
  have imp : ∀ v, c ≤ n ∧ f (n-c) = v →
      (3 ≤ n ∧ f (n-3) = v ∨ 8 ≤ n ∧ f (n-8) = v) := by
    rintro v ⟨hn,hv⟩
    have mod := Nat.mod_add_div c 11
    rw [Nat.mul_comm] at mod
    rw [← tailShift per (n-c) (c/11) (by omega)] at hv
    rcases hm with hm|hm
    · left
      rw [show n-3 = n-c+c/11*11 by omega]
      exact ⟨by omega,hv⟩
    · right
      rw [show n-8 = n-c+c/11*11 by omega]
      exact ⟨by omega,hv⟩
  dsimp only at z ⊢
  simp only [Finset.mem_insert, Finset.mem_singleton, exists_eq_or_imp, exists_eq_left] at z ⊢
  have eq : ∀ v, (3 ≤ n ∧ f (n-3) = v ∨ 8 ≤ n ∧ f (n-8) = v ∨ c ≤ n ∧ f (n-c) = v) ↔
      (3 ≤ n ∧ f (n-3) = v ∨ 8 ≤ n ∧ f (n-8) = v ∨ 3 ≤ n ∧ f (n-3) = v) := by
    intro v
    specialize imp v
    tauto
  have eq14 : ∀ v, (3 ≤ n ∧ f (n-3) = v ∨ 8 ≤ n ∧ f (n-8) = v ∨ 14 ≤ n ∧ f (n-14) = v) ↔
      (3 ≤ n ∧ f (n-3) = v ∨ 8 ≤ n ∧ f (n-8) = v ∨ 3 ≤ n ∧ f (n-3) = v) := by
    intro v
    specialize imp14 v
    tauto
  simp only [eq14] at z
  simp only [eq]
  exact z

-- Four rows cover the preperiod. Subsequent rows repeat row four.
-- The extra witness in row four certifies a failure at distance 11.
theorem seed38 (c l p w : ℕ) (hp : 100 ≤ p) (hc : 8 < c) (hl : l ≤ 4*p)
    (h : (let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
          (List.range (l+p+c)).all fun n =>
            let s := fun v => (3 ≤ n && g (n-3) == v) || (8 ≤ n && g (n-8) == v) ||
              (c ≤ n && g (n-c) == v)
            !(s (g n)) && (List.range (g n)).all s) = true)
    (e : (let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
          (l == 0 || g (l-1+p) != g (l-1)) &&
          ((List.range 5).all fun j => (List.range (p-33)).all fun k =>
            g (j*p+(k+15)+11) == g (j*p+(k+15))) &&
          ((List.range p).any fun i => g (4*p+i+11) != g (4*p+i))) = true) :
    ∃ g, game38 c g ∧ repeatsFrom g l p ∧
      (l = 0 ∨ g (l-1+p) ≠ g (l-1)) ∧
      (∀ j i : ℕ, 15 ≤ i → i+18 < p → g (j*p+i+11) = g (j*p+i)) ∧
      ∃ i < p, g (4*p+i+11) ≠ g (4*p+i) := by
  let g := fun n : ℕ => (w >>> (2 * (if n < l then n else l + (n-l)%p))) % 4
  obtain ⟨hg,rep⟩ := finiteGame c l p w (by omega) hc h
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, bne_iff_ne, List.all_eq_true,
    List.any_eq_true, List.mem_range] at e
  refine ⟨g,hg,rep,e.1.1,?_,e.2⟩
  intro j i hi hi'
  have b : ∀ k < 5, g (k*p+i+11) = g (k*p+i) := by
    intro k hk
    have z := e.1.2 k hk (i-15) (by omega)
    rw [Nat.sub_add_cancel hi] at z
    exact z
  by_cases hj : j < 5
  · exact b j hj
  have t := tailShift rep (4*p+i+11) (j-4) (by omega)
  have s := tailShift rep (4*p+i) (j-4) (by omega)
  change g (4*p+i+11+(j-4)*p) = g (4*p+i+11) at t
  change g (4*p+i+(j-4)*p) = g (4*p+i) at s
  have eq : (j-4)*p+4*p = j*p := by rw [← Nat.add_mul, Nat.sub_add_cancel (by omega)]
  change g (j*p+i+11) = g (j*p+i)
  rw [show j*p+i+11 = 4*p+i+11+(j-4)*p by omega, show j*p+i = 4*p+i+(j-4)*p by omega,
      t,s,b 4 (by decide)]

theorem large38 (c : ℕ) (hc : 100 ≤ c) (hm : c%11 ≠ 3) (hm' : c%11 ≠ 8) :
    ∃ g, game38 c g ∧ repeatsFrom g (period38 c).1 (period38 c).2 ∧
      ((period38 c).1 = 0 ∨ g ((period38 c).1-1+(period38 c).2) ≠ g ((period38 c).1-1)) ∧
      (∀ j i : ℕ, 15 ≤ i → i+18 < (period38 c).2 →
        g (j*(period38 c).2+i+11) = g (j*(period38 c).2+i)) ∧
      ∃ i < (period38 c).2, g (4*(period38 c).2+i+11) ≠ g (4*(period38 c).2+i) := by
  induction c using Nat.strong_induction_on with
  | h c ih =>
    by_cases h : c < 111
    · interval_cases c
      · exact seed38 100 104 103 14557446930178296319528417966497505919659858198644586656810047729609453516830144956114637338775718208102027584945300021052736 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 101 0 104 141548772895550492236517298696181692835757580181245387571856704 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · omega
      · exact seed38 103 0 111 5848663266127438053899331398706420484726904530384382212351683069248 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 104 0 112 20184298969509785093153422917146058084136499391784129981844764886336 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 105 336 108 710073294506670040388817527322805371944537766007302969349406643171974875576155745656623697718333599281072513383098297431379987766019097728140225954280211810407442302438626537576255635983048482058344556860381920133213322927124116951949128828627865203199834952645870912 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 106 110 109 244222436870643939156826273400887677957759892438301651986148272180444655207800796330871336962771718744285349193270907384139152229696 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · omega
      · exact seed38 108 0 116 2378110054382931983199116513062701464199147858051422395167234065827136 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 109 0 117 23959547361437019138830062090221915818445681968295150666290674070324544 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
      · exact seed38 110 351 113 780733843916814021543017910171529573490395176481587809638712576009479082027210644693625262531571392982535521956407024221242024812513421241545849040597234053129870458893051313252036069102548865559016661756703627550326610716976861687713161432019904506074039276647106709596992308544 (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
    obtain ⟨a,rfl⟩ : ∃ a, c = a+11 := ⟨c-11,by omega⟩
    have H := ih a (by omega) (by omega) (by omega) (by omega)
    have ha : 100 ≤ a := by omega
    simp only [period38, if_neg (by omega : a ≠ 11), if_neg (by omega : a ≠ 22),
      if_neg (by omega : a ≠ 12), if_neg (by omega : a ≠ 17),
      if_neg (by omega : a+11 ≠ 11), if_neg (by omega : a+11 ≠ 22),
      if_neg (by omega : a+11 ≠ 12), if_neg (by omega : a+11 ≠ 17), Nat.add_mod_right] at H ⊢
    have hr : a%11 < 11 := Nat.mod_lt _ (by decide)
    generalize he : a%11 = r at H ⊢
    have hb : r < 11 := by omega
    interval_cases r
    · have z := stretch38 a (3*a+21) (a+3) 3 12 (by omega) (by omega) (by omega) (by decide) H
      rw [show 3*(a+3+11)+12 = 3*(a+11)+21 by omega,
          show a+3+11 = a+11+3 by omega] at z
      exact z
    · have z := stretch38 a (a+4) (a+3) 1 1 (by omega) (by omega) (by omega) (by decide) H
      rw [show 1*(a+3+11)+1 = a+11+4 by omega,
          show a+3+11 = a+11+3 by omega] at z
      exact z
    · have z := stretch38 a (0) (a+3) 0 0 (by omega) (by omega) (by omega) (by decide) H
      rw [show 0*(a+3+11)+0 = 0 by omega,
          show a+3+11 = a+11+3 by omega] at z
      exact z
    · omega
    · have z := stretch38 a (0) (a+8) 0 0 (by omega) (by omega) (by omega) (by decide) H
      rw [show 0*(a+8+11)+0 = 0 by omega,
          show a+8+11 = a+11+8 by omega] at z
      exact z
    · have z := stretch38 a (0) (a+8) 0 0 (by omega) (by omega) (by omega) (by decide) H
      rw [show 0*(a+8+11)+0 = 0 by omega,
          show a+8+11 = a+11+8 by omega] at z
      exact z
    · have z := stretch38 a (3*a+21) (a+3) 3 12 (by omega) (by omega) (by omega) (by decide) H
      rw [show 3*(a+3+11)+12 = 3*(a+11)+21 by omega,
          show a+3+11 = a+11+3 by omega] at z
      exact z
    · have z := stretch38 a (a+4) (a+3) 1 1 (by omega) (by omega) (by omega) (by decide) H
      rw [show 1*(a+3+11)+1 = a+11+4 by omega,
          show a+3+11 = a+11+3 by omega] at z
      exact z
    · omega
    · have z := stretch38 a (0) (a+8) 0 0 (by omega) (by omega) (by omega) (by decide) H
      rw [show 0*(a+8+11)+0 = 0 by omega,
          show a+8+11 = a+11+8 by omega] at z
      exact z
    · have z := stretch38 a (0) (a+8) 0 0 (by omega) (by omega) (by omega) (by decide) H
      rw [show 0*(a+8+11)+0 = 0 by omega,
          show a+8+11 = a+11+8 by omega] at z
      exact z

theorem grundyTable (c : ℕ) (hc : 8 < c) :
    ∃ g : ℕ → ℕ, game38 c g ∧
      IsLeast {t | ∃ l, repeatsFrom g l t} (period38 c).2 ∧
      IsLeast {l | repeatsFrom g l (period38 c).2} (period38 c).1 := by
  by_cases h : c%11 = 3 ∨ c%11 = 8
  · have ht : period38 c = (0,11) := by
      unfold period38
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      rcases h with h|h <;> rw [h] <;> rfl
    rw [ht]
    exact redundant38 c hc h
  by_cases hb : 100 ≤ c
  · have hh := large38 c hb (by omega) (by omega)
    refine longCheck c (period38 c).1 (period38 c).2 ?_ ?_ hh
    all_goals
      unfold period38
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      generalize he : c%11 = r
      have hr : r < 11 := by omega
      interval_cases r <;> first | omega | (simp <;> omega)
  interval_cases c
  · exact shortCheck 9 0 17 5919606080 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 10 0 18 59640251712 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 11 0 54 222999192148263066611084380472640 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 12 16 5 1515487364416 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 13 0 16 1477838144 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 15 0 23 61062893667648 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 16 0 24 210733913998656 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 17 72 5 7868860281745546283485410996375610757888738624 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 18 22 21 26621166802832618790716736 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 20 0 28 24828627461211456 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 21 0 29 250149346318091584 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 22 87 5 8449124391722970137603904900830739077170295000991663424 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 23 27 26 27915573279827147434848203179328 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 24 0 27 6198502440174912 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 26 0 34 256116339161792120128 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 27 0 35 883882098420220298560 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 28 105 31 2611114102341727886734375588434843615115388962181143176472204836644864777348580672 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 29 33 32 468324519109673718571000971288705893696 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 31 0 39 104138811475069056189760 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 32 0 40 1049202403859356804580672 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 33 120 36 2870950317097876939038385363128257653244148491060917527843391000115842513136115967860095190336 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 34 38 37 491095958675242015001602508163236820168344896 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 35 0 38 25998403578835395544384 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 37 0 45 1074229785811661336622794048 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 38 0 46 3707270220932323679132845376 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 39 138 42 808100673607882259399477093896130508052298933975647457290050262872730512739844449195002442885763032665163072 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 40 44 43 8238852069339036275424638820453524332659690482042176 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 42 0 50 436789833525128042652936570176 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 43 0 51 4400673839316915682879932335424 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 44 153 47 888516087083630183852207051055481582241020342917160383091359843067518943446014450603346575994922002276145900351252727104 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 45 49 48 8639451470675689223420245287062690639958511575420059911488 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 46 0 49 109045208124323614873393431872 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 48 0 56 4505646287548994390842331568145728 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 49 0 57 15549418316737328936681609893381440 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 50 171 53 250095044908171006822194792248013973278646019436780480187050232754739725616750585637188441368291969117805430968187649830381351775634752 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 51 55 54 144939418396234076729780019039467805280591543799103210164271318336 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 53 0 61 1832029345913778649811382468036920640 1 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 54 0 62 18457763886942296716366031714199668032 1 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 55 186 58 274982409937500377810949736101710318489922337333780828806826193601056791828206500483300961489845699737079073402154393879469541095508852838552175936 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 56 60 59 151986837593830147018135923709590974986552312552241081474832097388922176 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 57 0 60 457368752616683035157933564875900224 3 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 59 0 67 18898050246451897369487554665599900976448 7 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 60 0 68 65218987443564645708439423102249348760896 7 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 61 204 64 77400667429675040067734936781498899414869734142483426311881652752590218720106638685222771182875545789768610447999878641647860296354358873336283967131459012396352 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 62 66 65 2549801213596000784855694586055385432573185360607727763501573091752473716458816 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 64 0 72 7684088013683545446018480731217128389477696 23 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 65 0 73 77417472902057622886640912282994524426732864 23 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 66 219 69 85102933840204440252547344395072012892288116014602125685866237767610945646708494424441475090558524310648287040109175585100448633697701098560367750582666322900208404030424384 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 67 71 70 2673780723253099777317952353138459211316264345592312456891642569650241188541039510848 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 68 0 71 1918343588575164121095061382893247814567232 25 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 70 0 78 79264167740894178944431128484144327065121195328 29 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 71 0 79 273548259910492967753490306075456852505222579520 29 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 72 237 75 23954346319651643151808675996557775449382129097747544196021504846287187965294339390351564316409109136007028910655431339128740891430542787357073700551232876165057128801839816066355164480832 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 73 77 76 44856577325858545366407333177229877564148084360759225460695078225557439022309979177658746176 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 75 0 83 32229401092144949398417097804866926472499859686720 34 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 76 0 84 324712416262991895903929524952213065781143359849792 34 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 77 252 80 26338082315360950797062788523566906683134232850662081800115870981435863435906862533087926450434436259401166742202494268865952802160272467117844791810625305986216490332334808456818744277059780163798336 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 78 82 81 47037647925441700963145678644903629915885187130231778747919638394752850916290524943977195840603456 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 79 0 82 8046116186935165173765500338514680881630600889664 36 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 81 0 89 332458015812303418323343259925560487586546090050454848 40 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 82 0 90 1147344560735620296620335404733512978290065086172497216 40 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 83 270 86 7413511106001289881873781459253629889057781356308895147928564469663094364257929037516938093040257161418276604280540236185987072223142961824628389755386867734089711416068453509210165516729408874484201508503339533632 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 84 88 87 789125253632235878280609108012147081265562266771943582333297609158217864631616364115106882829875173262656 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 86 0 94 135179905918387929841578426991344569171312051483449886016 45 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 87 0 95 1361942586381531960957435222225167070658112718791423427904 45 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 88 285 91 8151241664044878725066614970281626006949848338347535631920224440097215440688836187364124664382812793142193126273782876763505166314157323304733784169611455153323530838782570327465332839002685183446451947818546959971147452908864 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 89 93 92 827495053396108705756456513796451072247456192976903064717277237962429810378570981032591083043080102093912409408 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 90 0 93 33747857307326911028985333131833480080546755833922716992 47 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 92 0 100 1394429985553607476687271928478818055326200611682982972228928 51 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 93 0 101 4812311880471655152595859269415392418893933151193649764500800 51 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 94 303 97 2294370557451459941953873245971818597512122919803334673361451047683219096075914489415257054092571218036068913909846223725040950559238821492219887400351630960941693273932762595968477924977067867507282702335909646479698516152522019063807214912 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 95 99 98 13882438274245256431915224391155315854448411553124836472435774966947257473773113153296734501283633499385331443649873216 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · omega
  · exact shortCheck 97 0 105 566985620113118167686251762643504491853510822785239790717896000 56 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 98 0 106 5712401237830405029971614382319907145129604808877742449352901952 56 (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  · exact shortCheck 99 318 102 2522687106453086413378389472146380368337002835877039260884305142462599727329794372981536820498036815503574875996152825560983687263407268585739086176633490351946694019018256763233070432397346402971754011966013075762634042418510360298289345398500125705536 0 (by decide) (by decide) (by decide +kernel) (by decide +kernel)

#print axioms grundyTable
