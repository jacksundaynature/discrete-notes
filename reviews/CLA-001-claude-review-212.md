# CLA-001: review of AMR-2026-212

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Anthropic Claude (model claude-opus-5-5) in a separate session and is about version 1 of [AMR-2026-212](../papers/error-correcting-ld-triangular-king-grids/paper.md). The reviewer reran the checks and verified the bounds. Most fixed-period results were outside the review. The reviewer’s own verification programs are not included. In this copy a title and this note are added; progress messages before the verdict are left out; local paths are shortened to file names. Nothing else was changed. SHA-256 of the original report: `6b9ee69c343efb274b97df281b68c3ca23c9773dc874fe147f14a92a4783ee01`.

CORRECT

The main results hold. I found no error in the theorems, the certificates or the two periodic sets. Two small wording issues are noted below; neither changes any stated bound. Most of the Section 4 table I did not recompute.

## Per item

**Lemma 1 (lines 24–26), CORRECT, checked by proof.**
- Part (1): the Hamming distance between the two report vectors equals |D(u,v) ∩ S|. Two radius-1 balls in Hamming space are disjoint exactly when the distance is at least 3. Both directions of the proof are right, including the case where one state is "no intruder".
- Part (2): if d ≥ 3 then N[u] and N[v] are disjoint, so D(u,v) is their disjoint union.
- I also checked the side claim D(∅, v) = N[v].

**Grid facts (lines 15–16), CORRECT, checked by my own program.**
- I checked the triangular distance formula max(|x|, |y|, |x−y|) against a breadth-first search, and the ball sizes 1+3r(r+1) for r ≤ 7.
- The king-grid formulas are immediate.

**Window admissibility (lines 28–32), CORRECT, checked by proof.** The constraint is the threshold 3 minus the number of sites outside the window, used only when this is positive. It is implied by validity, so X contains every pattern a valid code produces.

**Theorem 1 (lines 51–60), CORRECT, checked by proof.** I assumed nothing from AMR-2026-211; I redid the proof.
- Writing α as v ↦ Av + d gives α⁻¹(w + t) = α⁻¹(w) + A⁻¹t, so the potential terms telescope. The remainder is at most M_q·|Ω △ (Ω + A⁻¹t_q)|, and the sign handling is right.
- The periodic case wraps around with no boundary error.
- The proof uses only α(W) = W; it never needs α to be a graph automorphism. That is harmless.
- **Minor wording issue (line 54), not a gap in the stated bounds.** "growing rectangles" is only covered when both side lengths go to infinity, i.e. along a Følner sequence. For 1×n strips the boundary term E(Ω)/|Ω| does not go to 0.

**Theorem 2 (lines 62–83), CORRECT, checked by proof.**
- The detectors seen in the window at b, for the translated code S − τ, are those seen at τ + b for S, so the box hypothesis applies at every τ.
- The other steps also hold: Ω_B ⊆ Ω because (0,0) is in B; each point is counted at most HL times; g ≥ 0. In the periodic case each coset is counted exactly HL times.

**Box-exclusion reduction (line 85), CORRECT, checked by proof and by my own program.** A valid code whose windows are tight at every point of B gives a walk of L stacks. The pruning constraints are all genuine D(u,v) constraints, so the pruning is sound.

**Certificates (lines 89–102), CORRECT.** Checked by my own C program (`win.c`). It builds W from the definitions at lines 93–94, generates constraints directly from the report vectors, and uses the Γ written in the paper, which I confirmed preserves W and adjacency. It enumerates X and evaluates F.

| | King (`king26.txt`) | Triangular (`tri27.txt`) |
|---|---|---|
| Admissible patterns | 22,731,533 | 21,645,292 |
| Minimum θ | 31/72 | 93/190 |
| Tight patterns | 190 | 643 |
| Gap ε | 1523/1462500 | 5243/51300000 |
| Potential sizes | 116,498 / 83,492 / 35,262 nonzero; \|L\| = 21, 20, 18 | 93,652 / 12,852 nonzero; \|L\| = 21, 16 |

All of these match the paper.

- **Box step, checked by my own Python program (`box.py`).** It gives 272 and 12,181 stacks, and no walks of 17 and 18 stacks respectively.
- **Strict bounds, checked by exact arithmetic.** θ + ε/(HL) equals 8028706/18646875 and 4519805243/9234000000. The numerator/denominator identities on line 102 are also right.
- **Minor wording issue: the "Cons." column (80 and 184).** These counts include redundant constraints from distance-3 pairs. Using only the pairs with d ≤ 2 that the paper specifies, I get 71 and 126 distinct constraints. The admissible set X is the same either way, as Lemma 1(2) predicts, so this is a reporting point only.

**Periodic sets (lines 104–119), CORRECT, checked by my own program (`sets.py`).**
- I checked the bitstring against the residue list and the density 22/51.
- The lattice has index 51, the reduction to x − 16y mod 51 is right, and the set is invariant under (−3,3).
- The minimum |D ∩ S| over all u and all v with v = ∅ or offset in [−3,3]² is 3 for both sets.
- No single-orbit deletion is accepted in either set.
- For the triangular set, the rows match the coordinate list and the density is 24/49.

**Abstract intervals (lines 11–14), CORRECT, checked by arithmetic.**
- 31/72 > 15/38 and 93/190 > 3/7, so the new lower bounds improve the published ones; 22/51 < 7/16 and 24/49 < 1/2, so the new upper bounds do too.
- The decimals are right, and each new lower bound is below its upper bound.

**Supplied programs (run_checks.sh), CORRECT, by rerunning them.** The checksums and all diffs passed ("ALL CHECKS PASSED"). I also read `check_window.py` and `checkcert.cpp`. Their symmetry action (h·x)_z = x_{h⁻¹(z)}, their potential indexing and their walk length L match the paper.

**Section 4 table (lines 121–161), CORRECT where checked; the cylinder minima themselves were not checked.** Here is what I did check:
- **Counts.** King has 28 exact minima, 1 lower bound and 3 open; triangular has 23 exact and 6 lower bounds.
- **Consistency with the proved bounds.** Every exact minimum and every lower bound of the form "≥" or ">" lies at or above the proved lower bound.
- **Strict lower bounds.** Every triangular lower bound is above 24/49.
- **Periods.** The (7,0) and (−3,3) entries match the periods of the two constructions.
- **Representatives.** No two listed vectors are in the same point-group orbit (sizes 8 and 12).

The (−3,3) king entry of 22/51 rests on `check_cylinder.py`, which I reran. That program uses 7 of 9 constraint layers, which still gives a valid lower bound, and it is matched by the explicit set.

## Assumed
- The published intervals from [1, Thm 4.7–4.8] and [2, Cor. 4.3]: [3/7, 1/2] and [15/38, 7/16].
- That the ERR:LD definition on line 20 matches [1]. I did not compare it with the source.

## Not checked
- Every cylinder minimum and lower bound in Section 4 except (−3,3) for the king grid; I did not read or run `programs/mmc_cyl.cpp`.
- The details of `check_cylinder.py`'s transfer graph: the 120,983 states, 759,944 edges, 25 rounds and potential 174.
- The status-line value 12601/29400 for a 4×4 king window, and the "initial weaker certificates".
- The literature and prior-work statements.
