# Confirmation review of *A single nondegenerate fold for spherical minimal annuli*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on the corrected draft of [AMR-2026-333](../papers/spherical-minimal-annuli/paper.md), version 1, in a separate session of the same kind of system as the author. The [first review](ANS-1817-codex-review-AMR-2026-333.md) returned GAP. The reviewer verified the repair, reproduced both outputs, confirmed all five expected rejections, and independently checked all four bracket endpoints at 45-digit precision. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This heading, note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2f77081df19b403ca23b4faa09a7639fc2951967d268e4b775947c7952d9960e`.

CORRECT

All line references below refer to the corrected release.

1. **CORRECT — PROVED.** `paper.md:102–129, 215`. Both cancellations hold. Expanding with \(S^2=1-C^2\) gives \(Hq-2bS^2=(C-b)E\) and \(2bD+HC-2bS^2=CE\). The old discrepancy is exactly \(-bE<0\).
   Dividing \(Hf_b+\partial_t(2Sf)\) by \(f\) gives \(-b+2C+(HC-2bS^2)/(2D)-2(C-b)=CE/(2D)\). Multiplication by \(f\) and integration give both identities at lines 97–99. The lower endpoint terms vanish, and the compact-interval bounds justify differentiation.

2. **CORRECT — PROVED.** `paper.md:44–84, 131–144`. The phase change gives \(F_w=W_k>1\). Cauchy–Schwarz at \(w=\pi/4\) forces \(U>1\), hence \(q<0\) at the first crossing. The small-interval bound \(\sqrt{\pi\delta}\) controls the limit as \(k\downarrow0\). Both endpoint radii tend to \(\pi/2\), with an interior maximum. Since \(J\le S<4S\sqrt D/E\), the repaired formula gives \(F_b<0\) and \(T'>0\).

3. **CORRECT — PROVED.** `paper.md:137–162`. At \(K=1\), substitution of \(T'=-S/(bq)\) gives \(D'=D/q\) and the moving-limit contribution \(-C/(2D)\) to \(J'/J\). All terms in line 158 are positive, including \(J_b/J\). Thus every stationary point has \(r''<0\). Two would force an interior minimum between them. The derivative signs, factor \(R''=4r''\), and exact two-preimage count follow.

4. **CORRECT — PROVED coverage and COMPUTED regression checks.** `README.md:11–18`, `programs/identities.py:19–43`, `run_checks.sh:4–29`, `paper.md:216`. The README identifies the nine checks and their assumptions. Lines 24–26 test both cancellations separately. I ran the release script serially. All seven checksums and both reference outputs matched. All five mutations failed at the intended checks, including restoration of \(CE\) in the first cancellation.

5. **CORRECT — PROVED error analysis.** `paper.md:166–201`, `programs/enclose.py:15–119`. The substitutions and integer ratios agree. The disc bounds give \(|g|<17\), \(|L|<15\), so 300 suffices for both integrands. The two Simpson errors and \(32\delta\) cover quadrature and flooring. The negative tail derivative orders the endpoint bounds for \(\beta_b\) correctly. The signs of \(q,F_b\) give the stated product bounds throughout each bracket.

6. **CORRECT — NUMERICAL cross-check.** `paper.md:19–24, 168–173`. I independently integrated \(f\) and the integrand of \(J\) at 45-digit precision at all four bracket endpoints. Using \(M=\sqrt{D/2}\,(S-bqJ/(2\sqrt D))/h\) and monotonicity of \(J\) across each bracket gave the following estimates in units of \(10^{-11}\).

   | \(b\) | Left residual | Right residual | \(M\) across bracket |
   |---|---:|---:|---:|
   | 0.79572489 | −6.886143 | 6.396566 | [302.82, 305.67] |
   | 0.79572490 | −9.401811 | 17.163606 | [−408.20, −402.52] |

   The opposite corner radii were approximately \(1.99684503884418\) and \(1.99684508407763\). These agree with both published bounds. The release’s rational computation supplies the rigorous enclosures.

7. **CORRECT — PROVED scope.** `paper.md:1–26, 203–209`, `README.md:1–7`. The title and opening summary describe the single scalar fold on the specified first branch. The intrinsic core length distinguishes the two annuli. The reflection-even rotational dimension agrees with Pigazzini v5, Theorem 5.13(iii)–(iv), in the local extraction. Full nullity and higher branches remain open here. I relied on the cited geometric theorems.

8. **CORRECT — Status at submission.** `paper.md:5`, `README.md:5`. The Status makes no claim of human verification, formal proof or novelty. The sentence “This corrected version has not yet been independently reviewed” becomes outdated with this review. Update both copies before release.
