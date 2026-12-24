# ANS-634 — Referee report on NOTE30

**Overall verdict: PROVED, with the stated hypotheses and dependencies.** I found no unresolved gap in Theorem 1 or Corollaries 2–3. The 15 remaining triples are covered. All four principal computational logs were reproduced byte for byte, and an independently written mex-based checker confirmed the reported counts.

Line references below refer to the reviewed `NOTE30.md`. This review uses the stated results of AMR-2026-061 and the repaired AMR-2026-063, including their connection between row periods and Grundy periods; it does not re-referee those dependencies in full.

| Requested item | Verdict |
|---|---|
| 1. Theorem 1: \(h/q\mid k\), hence divisibility of both sign counts | **PROVED** |
| 2. Corollary 2, including coprime counts and \(|K|\le3\) | **PROVED**, under the common hypotheses |
| 3. Corollary 3 for \(\delta\le5\) | **PROVED** |
| 4. Coverage of the 15 remaining triples | **PROVED using the verified finite certificates** |
| 5. Computational ranges, counts and controls | **PROVED as an accurate report of finite computations; NUMERICAL evidence only beyond the proved statements** |
| 6. General mixed-word primitivity remains open | **PROVED as an accurate statement of the note’s scope** |

**1. Theorem 1 — PROVED (lines 9–11 and 25–37).**

Write
\[
\phi(n,j)=nr+ja\pmod h,\qquad
\Lambda=\ker\phi.
\]
The coprimality assumption makes \(\phi\) surjective. Since \(q\mid h\), the larger lattice
\[
\Lambda'=\{(n,j):nr+ja\equiv0\pmod q\}
\]
satisfies
\[
[\Lambda':\Lambda]=h/q.
\]

The proof’s geometric and algebraic steps are valid.

- **Contours and their order, line 27 — PROVED.** Stationarity excludes overlaps. Every kink survives, and successive walls on a line have odd separation at least three. Each wall moves by one position, so contours cannot exchange order. A contour associated with a cycle of length \(\ell\) and sign sum \(\sigma\) satisfies
  \[
  j_{n+\ell}=j_n+\sigma.
  \]
  Consequently \(j_n-(\sigma/\ell)n\) is bounded. Two contours with different slopes would exchange order for sufficiently large positive or negative \(n\), which is impossible. Thus all contours have the same slope. In a mixed row every cycle must therefore contain both signs: a constant-sign cycle would have slope \(1\) or \(-1\), forcing every cycle to have that same constant sign.

- **Confinement of disagreement components, line 29 — PROVED.** Horizontal edges joining equal field values cannot cross a wall. A vertical edge crossing a contour moving by one position connects endpoints of consecutive walls. Their parities differ, so the wall-endpoint rule gives different values of \(S\). Such an edge cannot belong to either \(P\) or \(M\). Diagonals can be omitted by AMR-2026-063, line 179, because the stationary row has no overlaps. Every component is therefore contained in one band.

- **Contour stabilizer, line 31 — PROVED.** If \(w=v^k\), with \(v\) primitive, put
  \[
  \ell_0=\ell/k,\qquad
  \mu_0=(\ell_0,\sigma/k).
  \]
  The translation stabilizer of the contour is exactly \(\mathbb Z\mu_0\). A stabilizing translation in \(\Lambda\) returns the starting kink to the same residue, so its time coordinate is a multiple of the cycle length \(\ell\). Hence
  \[
  \Lambda\cap\mathbb Z\mu_0=\mathbb Z(k\mu_0).
  \]

- **Finding a translated contour adjacent to disagreement, lines 33–34 — PROVED.** Choose \(\rho_1\) with \(\phi(\rho_1)=1\). An indefinitely continuing chain of \(S\)-contours \(C+i\rho_1\) would put every residue in \(K\), which is impossible. At the last contour \(C'\), suppose every wall were also an \(R\)-wall. Different continuation signs would produce two \(R\)-walls at separation two on the next line, contradicting the separation bound. The continuations therefore agree, making \(C'\) an \(R\)-contour and \(C'+\rho_1\) an \(S\)-contour, contrary to maximality. Thus some wall of \(C'\) is not an \(R\)-wall. At one endpoint the two fields disagree, supplying a component \(U\) in an adjacent band.

- **The index argument, lines 36–37 — PROVED.** Condition \((*)\), component monotonicity and initial connectedness give one \(\Lambda\)-orbit of disagreement components. For each \(\lambda'\in\Lambda'\), choose \(\lambda\in\Lambda\) with
  \[
  U+\lambda'=U+\lambda.
  \]
  Then \(\lambda'-\lambda\) preserves \(U\), its unique containing band, and both boundary contours. In particular it belongs to \(\mathbb Z\mu_0\).

For clarity, the final subgroup argument can be written explicitly. Set
\[
H=\Lambda'\cap\mathbb Z\mu_0.
\]
The preceding construction makes \(H\to\Lambda'/\Lambda\) surjective, with kernel
\[
H\cap\Lambda=\mathbb Z(k\mu_0).
\]
Therefore
\[
\Lambda'/\Lambda
\cong H/\mathbb Z(k\mu_0)
\le \mathbb Z\mu_0/\mathbb Z(k\mu_0)
\cong\mathbb Z/k\mathbb Z.
\]
Taking orders proves \(h/q\mid k\). Since each sign count in \(w=v^k\) is a multiple of \(k\), it follows that
\[
h/q\mid n_+,\qquad h/q\mid n_-.
\]

This makes the subgroup identification at line 37 explicit; it repairs no mathematical gap.

**2. Corollary 2 — PROVED (lines 13 and 43).**

The common hypotheses include that the row is reached by the game, \((*)\) holds throughout its trajectory, and (H) holds with \(K\ne\varnothing\).

A primitive cycle word has \(k=1\), so Theorem 1 gives \(h/q=1\).

If \(\gcd(n_+,n_-)=1\) for one cycle, then \(k\), which divides both counts, is one. These are **counts within one cycle**, not necessarily the totals over the row.

Finally, every cycle of a mixed row contains both signs, as proved above. A nonprimitive mixed word has at least two copies of a word containing both signs, so its length is at least four. Thus \(|K|\le3\) ensures primitivity and \(q=h\).

**3. Corollary 3 — PROVED (lines 15 and 45–48).**

The reduction by \(e=\gcd(a,b,c)=\gcd(a,b,r)\) is valid: \(h,\delta,r\) scale by \(e\), and the stated ratio and inner-residue conditions are preserved. The exact scaling of least periods is supplied by the earlier dependency. It therefore suffices to consider \(\gcd(a,b,r)=1\).

The cases outside (H), with empty \(K\), and with a uniform final row are covered by the cited earlier results. Consider a mixed row and suppose some cycle word has \(k\ge2\). With \(N=|K|\), the bounds
\[
\ell\le N\le\delta\le5,\qquad N\equiv\delta\pmod2
\]
and mixedness imply \(\ell\ge4\).

A length-five nonprimitive word would have repetition count five and be constant, which is impossible. Therefore
\[
\ell=4,\quad k=2,\quad n_+=n_-=2,\quad \sigma=0.
\]
Also \(N=\delta\in\{4,5\}\), using the parity condition.

For an inner residue, \(N=\delta\) permits AMR-2026-063, Theorem 1.3, giving \(q=h\).

For an outer residue with \(b\ge3a\), cycle closure gives
\[
4r\equiv0\pmod h.
\]
Set \(r'=\min(r,h-r)<\delta\). If \(r'=0\), the \(r=0\) argument makes every sign positive, contradicting mixedness. Otherwise
\[
h\le4r'<4\delta\le4a\le a+b=h,
\]
a contradiction.

Thus the mixed case also has \(q=h\). The cited row-to-period classification then gives the full gcd statement. For fixed \(a,b\), taking the maximum of the thresholds over the finitely many relevant residues gives the asserted “all sufficiently large \(c\)” formulation.

**4. The 15 remaining triples — PROVED using verified finite certificates (line 19).**

I reproduced `rest15.py` exactly and independently obtained the following stationary rows and words. Multiplicity denotes separate cycles with the displayed word.

| \((a,b,r)\) | First stationary lap | Cycle word(s) | \(q=h\) |
|---|---:|---|---:|
| \((5,11,8)\) | 2 | \(-+\) | 16 |
| \((5,19,12)\) | 3 | \(-+\) | 24 |
| \((7,17,12)\) | 2 | \(+-\) | 24 |
| \((9,19,14)\) | 2 | \(3\times(-+)\) | 28 |
| \((10,18,7)\) | 4 | \(-++-\) | 28 |
| \((7,25,16)\) | 3 | \(-+\) | 32 |
| \((9,23,16)\) | 4 | \(+-\) | 32 |
| \((10,22,13)\) | 4 | \(+---\) | 32 |
| \((10,22,19)\) | 4 | \(+-++\) | 32 |
| \((10,22,29)\) | 4 | \(--+-\) | 32 |
| \((11,21,8)\) | 4 | \(++--\) | 32 |
| \((12,21,4)\) | 2 | \(+--\) | 33 |
| \((12,21,7)\) | 3 | \(-++\) | 33 |
| \((11,23,15)\) | 3 | \(2\times(--+)\) | 34 |
| \((11,23,19)\) | 3 | \(2\times(-++)\) | 34 |

Condition \((*)\) holds through stationarity in every case. Thereafter it holds automatically because a stationary row has no overlaps and hence no type-X kinks.

Thirteen triples have coprime sign counts in a cycle. The two exceptions have counts \((2,2)\), but their words \(-++-\) and \(++--\) are primitive. A length-four mixed word could repeat only with period two; neither word does.

Consequently all 15 triples fall under Corollary 2. The finite computations certify the canonical trajectories, and the earlier large-\(c\) results extend the conclusion to sufficiently large \(c\) in their respective residue classes.

**5. Computational claims — reproduced, with the stated limitations (lines 52–55).**

The frozen checksum manifest passed. These supplied reruns all completed with exit status zero and produced byte-identical logs:

```text
rest15.py
power.py 3 50
band.py 3 40
cycles.py 3 46
```

The independently written `independent.cpp` imports no supplied code and computes Grundy values directly by mex. For \(\delta\ge1\), \(\gcd(a,b,r)=1\), and \(a+b\le50\), it examined 15,855 triples and computed 1,086,913,228 Grundy values.

It reproduced:

| Check | Result |
|---|---:|
| Stationary rows with nonempty \(K\) | 2,975 |
| Cycles in those rows | 5,865 |
| Mixed rows | 1,833 |
| Mixed rows with \(k=1\) and \(q=h\) | 1,833 |
| Mixed rows in Corollary 3’s range | 496 |
| Failures of the false control “always \(k=1\)” | 418, all uniform |
| Failures of the mixed-cycle length-\(\le3\) control | 1,420 |

Every cycle passed \(h/q\mid k\) and
\[
\ell r+\sigma a\equiv0\pmod h.
\]
The wall-spacing and equal-\(k\) checks also passed.

The independent checker additionally checked \((*)\) in 604,772 canonical transitions. For stationary cases it verified the computed Grundy period on a full recurrence window of length \(c\). For the other 12,518 triples, it verified isolated kinks with uniform intrinsic signs, or empty \(K\), and a nonstationary translation. Those structural conditions persist under translation, excluding a later stationary row beyond the cutoff.

For \(a+b\le40\), both implementations reproduced:

| Step check or control | Result |
|---|---:|
| Stationary rows with nonempty \(K\) | 1,584 |
| Cycles | 2,861 |
| Crossing vertical edges joining different \(S\)-values | 7,962 |
| Opposite-edge control failures | 7,962 |
| Rows with a nonzero closed-walk displacement | 834 |
| Cycles requiring translation to reach disagreement | 1,277 |

All closed-walk displacement, translated-contact and equal-slope checks passed. The independent graph calculation included all six edge directions, including diagonals.

For \(a+b\le46\), the reproduced cycle classification is:

- 1,409 mixed rows;
- 1,257 with coprime cycle sign counts;
- 152 with noncoprime counts: 112 inner without vanishing, four inner with vanishing, and 36 edge cases.

The four inner vanishing cases first occur at \(h=46\), as reported.

**The limitation at line 53 is accurate.** Every tested row satisfied the stronger equality \(h/q=k\). Thus these computations supply no example distinguishing the proved divisibility from equality. They do not prove equality in general.

**6. Open status — accurately stated (lines 21 and 59–63).**

The note explicitly leaves “every mixed cycle word is primitive” unproved. Under \((*)\), establishing that assertion would settle the remaining mixed-row case through Corollary 2.

The contour-autonomy and shifted-component observations in Section 4 are labelled computational evidence and possible approaches. They are not presented as proofs. I did not rerun those exploratory programs; the four reruns above cover the requested principal certificates and counts.

No new literature search or novelty claim was made in this review.

The environment rejected the requested `nice -n 15` priority adjustment with `Operation not permitted`; the invoked computations nevertheless ran and completed successfully. No alternative priority mechanism was attempted. No Lean process, outward write, or answer-file write was performed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE30, written before the final form of [AMR-2026-063](../papers/subtraction-games-large-third-move-gcd/paper.md). The note is not included, and the line numbers refer to it. Theorem 1 of NOTE30 is the first part of Theorem 1.4 of the paper, Corollary 2 is its second part, and Corollary 3 is Corollary 1.5. In the report "AMR-2026-063" is the form of the paper without these results, after the correction of [ANS-631](ANS-631-codex-063-wardgcd.md). The English form of these results, in Sections 1 and 7, was not reviewed. The programs of the review are not included. The number in the title was replaced, and the name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `ccb7a2a7889bc8e5a8795297e0519df2367c3b579556cbb4307023350b068e9a`.
