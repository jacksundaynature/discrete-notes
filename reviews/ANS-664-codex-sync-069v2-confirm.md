# Confirmation review of AMR-2026-069 version 2 and AMR-2026-066 version 3

**Verdict: all four items are ADEQUATE. No wording changes are required.** Theorems 4 and 5 remain **PROVED**, including Theorem 5’s equality characterization.

References below are to the submitted manuscripts unless another file is named. Exact finite computations are labelled **NUMERICAL**, distinct from mathematical proofs.

| Requested item | Verdict |
|---|---|
| 1. English statements and Sections 4.1–4.2 | **ADEQUATE** |
| 2. New twelve-vertex degree-seven example | **ADEQUATE** |
| 3. Corrected `degree6_local.py` enumeration | **ADEQUATE** |
| 4. Status, review tables, READMEs, and AMR-2026-066 v3 changes | **ADEQUATE** |

## 1. Theorem statements and English proofs — ADEQUATE

**PROVED.** The statements at AMR-2026-069 `paper.md:27–35` preserve the reviewed hypotheses, protocols, bounds, and equality assertion:

\[
\mathbb E T_s\le(3-\sqrt2)n-\frac{3+d(s)}2,
\]

and, for maximum degree at most six,

\[
\mathbb E T_s\le\frac43n-2,
\]

with equality exactly for a path started at an end.

The individual proof steps are **CORRECT**:

| Passage | Confirmation |
|---|---|
| Lemma 4, lines 222–247 | The positive-loss classification, corrected synchronous singleton estimate, and double-set estimate are valid. The pull-only comparison is used under the required positive-loss assumption. |
| Lemmas 5–6, lines 251–275 | The containment and intersection arguments correctly identify every possible overlap. |
| Groups and disjointness, lines 277–286 | The groups are pairwise disjoint. A surviving overlap can involve only consecutive double sets; the prescribed deletion removes it. |
| Group payments and conclusion, lines 288–307 | All four payment estimates hold. The resulting charge is \(\kappa'n\), giving exactly the stated additive constant. |
| Probability bounds and Lemmas 7–8, lines 322–356 | The marginal bounds, joint avoidance inequality, singleton-loss estimate, and strict drift bound for \(k\ge2\) are correct. |
| Paying-state construction and Lemma 9, lines 358–404 | The three types exhaust the possibilities. Different losses receive different paying states, and every stated gain exceeds its assigned loss. |
| Final argument, lines 406–412 | The corrected removal statement and the equality characterization are valid. |

In particular, line 286 explicitly supplies the step requested in ANS-658:

> “It remains to see that \(x_j\) does not come back into the group of \(S\) through a set \(A_h\) …”

The reason given is sufficient: \(x_j\in A_j\), while the selected \(A_h\) and \(A_j\) are disjoint.

The other requested additions are also present: \(S_0=\varnothing\) at line 255, the distinction between structural charging tests and actual transition sampling at line 446, and the precision qualification for `losses.py` at line 431.

The repaired sentence at line 406 correctly permits removing a nonpositive, unpaired state. It makes no claim about arbitrary subcollections of states. The leaf-start argument at line 410 removes exactly such a state.

**NUMERICAL.** Independent rational calculations also reproduce the Section 4.1 example:

\[
p=\frac{173}{297},\qquad D_{1/2}=\frac{593}{594},
\qquad L=\frac1{346},
\]

and the degree-six example at line 416:

\[
p=\frac{56}{81},\qquad D_{1/3}=\frac{272}{243},
\qquad \text{gain}=\frac{29}{168}.
\]

## 2. New degree-seven example — ADEQUATE

**PROVED — `paper.md:414`.** The graph has twelve vertices. Its distinguished degrees are \(d(u)=7\) and \(d(v)=5\); every other degree is at most five.

At the state \(X\) consisting of the six clique vertices, the boundary is \(\{a,v\}\). The leaf \(a\) certainly learns the rumour, while

\[
\Pr(v\in H)=1-\frac67\frac45=\frac{11}{35}.
\]

Thus \(p(X)=1\), and

\[
D_{1/3}(X)
=1+\frac{11}{35}\left(1+\frac43\right)
=1+\frac{11}{15}.
\]

Its gain is therefore \(11/15\).

With positive probability \(v\) does not learn the rumour. The next distinct state is \(C=X\cup\{a\}\), where the loss is

\[
L(C)=\frac{35}{11}-1-\frac43
=\frac{28}{33}.
\]

Consequently,

\[
L(C)-\text{gain}(X)=\frac{19}{165}>0.
\]

These states are reachable: start at a clique vertex other than \(u\), and let all other clique vertices call that start in the first round. Then \(X\) occurs before either \(a\) or \(v\) learns the rumour.

This proves the claimed obstruction to paying each loss with its prescribed single state. It does not contradict Conjecture 1.4.

**NUMERICAL — independent exact calculation.** I constructed round transitions directly by combining individual callers’ choices and computed the maximum course sum for all twelve starts. Writing \(W(s)\) for that maximum, the smallest slack is

\[
\min_s\left(\frac{d(s)-2}{3}-W(s)\right)
=\frac{28001}{5775}
=4.848658008\ldots.
\]

This confirms the sentence “by more than \(4.8\).”

## 3. `degree6_local.py` — ADEQUATE

**CORRECT — program lines 8–25.** The corrected loops include every possible number \(z\) of common informed neighbours, including \(z\ge2\), which the earlier program omitted.

The endpoint reduction at lines 1–4 is valid. For fixed structural data, the drift \(D\) and departure probability \(p\) are affine in each informed caller’s reciprocal degree separately. Hence \(D\), and the ratio \((D-1)/p\) with positive denominator, attain their coordinatewise extrema at endpoints:

- exclusive informed neighbours: degrees \(1\) or \(6\);
- shared informed neighbours: degrees \(2\) or \(6\).

The enumeration therefore covers all extrema needed for the claim. It need not list every intermediate-degree assignment individually. Allowing locally specified configurations without imposing every global realizability condition is harmless here; the reported minima are attained by the stated graph example.

**NUMERICAL.** Fresh executions reproduced both saved outputs byte for byte:

| Degree limit | Configurations | Minimum \(D\) | Minimum gain | Exit status |
|---|---:|---:|---:|---:|
| 6 | 24,070 | \(272/243\) | \(29/168\) | 0 |
| 7, control | 62,906 | \(53/49\) | \(4/33\) | 3, as intended |

A separate exact implementation, combining callers’ infection effects, independently recovered all 24,070 degree-six cases and both minima. The minimizing configuration is

\[
(M_1,M_2,b,i_1,i_2,z,m,a_1,a_2,a)
=(3,3,1,1,1,0,1,1,1,0).
\]

## 4. Status, review records, and AMR-2026-066 v3 — ADEQUATE

**CORRECT as statements of review history.** I checked:

- AMR-2026-069 `paper.md:5`, provenance at lines 468–471, and `README.md:9–20`;
- its `REPO-ROWS.md:6,9–10`, including the proposed reviews-table entries;
- AMR-2026-066 `paper.md:3–5,53,60,232–234,267,280–281`, its README, and its proposed repository-table row.

These distinguish the Japanese-note reviews from subsequent English presentation and acknowledge both ANS-661 corrections. The published review copies preserve the mathematical content; their differences from the originals are the disclosed editorial substitutions, added title, and editorial notes.

The AMR-2026-066 range

\[
c\in\left[\frac43,\,3-\sqrt2\right]
\]

is supported by the path and Theorem 4. The Section 6 comparison with Theorem 2 is also accurate. More precisely, Theorem 2 is stronger when

\[
d(s)>0.6502022389\ldots\,n-1.5080666151\ldots,
\]

consistent with “larger than about \(0.65n\).”

The revised descriptions correctly separate **PROVED** results for trees and maximum degree six, exact finite computations through eight vertices, and the uncertified floating-point evidence for nine vertices. The remaining general claim stays a **CONJECTURE**.

The statements that the new English text had not been reviewed separately accurately describe the history before this confirmation. This report now confirms the requested passages; it does not constitute a review of every part of either manuscript.

Both supplied paper-directory checksum manifests passed completely. This round did not repeat the exhaustive graph computations through eight or nine vertices, independently regenerate their catalogues, or conduct a literature search. No novelty claim is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about drafts of [AMR-2026-069](../papers/push-pull-synchronous-average/paper.md) version 2 and [AMR-2026-066](../papers/push-pull-guaranteed-time/paper.md) version 3; the line numbers are those of the drafts. After it only the descriptions of the reviews, one sentence in Section 6 of AMR-2026-069 (removed) and two programs, `states.py` and `degree6_courses.py`, were changed: they had used floating-point numbers for some sets. In this copy the title was changed, the file name was changed and one word was replaced. SHA-256 of the original report: `18236a6f8637de77200a0a3caa4486b91589e24cc6661de09185ff914f8f3c2f`.
