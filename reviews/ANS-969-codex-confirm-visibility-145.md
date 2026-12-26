# ANS-969 — Confirmation review of report 145, frozen v2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the changes made in [AMR-2026-145](../papers/rational-conics-and-polygon-degree/paper.md) after the review [ANS-946](ANS-946-codex-review-visibility-145.md); the line numbers refer to a draft. The one correction it asks for was made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `25ab087088d46761d38bd21b766a425166aa98c11ec820a94dc7a7eb80dd38e0`.

**Theorem 1 — CORRECT, PROVED. Theorem 2 — CORRECT, PROVED. Lemma 3 — CORRECT, PROVED as rewritten.** The argument on line 85 covers links running along a cut, including a last link ending at a reflex vertex. The remaining error is in **line 117 — WRONG, COMPUTED**. The fourth trace uses the bend \((0.6,0.5)\). The reported minimum gradient is correct for that bend.

I verified all eight entries of the v2 `SHA256SUMS`, whose SHA-256 begins `adfead15`. The v2 `paper.md` SHA-256 is `6fe1699f621bc4086d666e1ae4f8ff94806425129f11ea47d7c7d4cacad4da8c`. I compared the two frozen versions and reviewed only the changes. The copy of ANS-946 in v2 agrees byte for byte with the original after its editorial preface.

## 1. Results and scope

| `paper.md` lines | Verdict | Finding |
|---|---|---|
| 1 | **CORRECT** | The title gives priority to the uniform degree bound and accurately describes the rational-conic result. |
| 5 | **CORRECT** as a record of the review history at the v2 freeze | The summary identifies the defects found in ANS-946. The new numerical values repair the old lower bound. Line 117 still needs the parameter correction below. |
| 9 | **CORRECT — PROVED** | Theorem 2 answers the second sentence of Problem 10.2 uniformly in \(K\). Theorem 1 answers the separate question immediately following it. |
| 13–52 | **CORRECT — SOURCE CHECK** | The quoted wording agrees with the v1 PDF and TeX under the stated conventions. Details follow in §2. |
| 57 | **CORRECT — PROVED** | The source uses restriction to a line in §10.2 before Problem 10.2 and in the proof of Theorem 4.11. Example 5.5 gives the stated degree-two result over \(K\) for this guard. |
| 81–92 | **CORRECT — PROVED** | The revised path argument and rational trimming close the two gaps identified in ANS-946 §§3.1–3.2. |
| 97, 99, 105 | **CORRECT — PROVED** | The local crossing argument, junction count and field-of-definition remark are correct. |
| 117 | **WRONG — COMPUTED** | The common-bend description conflicts with the fourth call in `programs/tube_trace.py`, line 125. The revised sampled gradients and the warning about the endpoint test are correct for the actual calls. |
| 123 | **CORRECT — PROVED** | The degree-seven example excludes rational descent at degree six. The same construction with arbitrarily large extension degree proves the general assertion. |
| 136 | **CORRECT** as a summary of ANS-946 §5 | The earlier review records zero citing works in the retrieved OpenAlex record, an empty OpenCitations response and unsuccessful global GitHub code search. This verdict concerns the search record. |

## 2. Quotations and conventions — ANS-946 item 1

I compared the indented passages with the local v1 PDF and `arithmetic_kernel.tex` source, using the printed page numbers. The PDF agreed byte for byte with the independent copy retained from ANS-946. The adjacent plain-text extraction changes the wording. The PDF and TeX agree on the passages below. [Barrett, *Arithmetic Visibility in Polygons: Curved Sight in the Art Gallery*, v1](https://arxiv.org/pdf/2610.19506v1)

| Lines | Verdict | Source comparison |
|---|---|---|
| 13 | **CORRECT** | The stated rendering conventions account for the changes in display, typography and cross-references. The version statement agrees with the record reported in ANS-946. |
| 15, 17 | **CORRECT** | Page 4, opening of §2. The excerpt ends at “including its boundary points.” The source has a footnote marker there. |
| 19, 21 | **CORRECT** | Page 4, Definition 2.1. The heading, sign convention, primitivity, absolute irreducibility, degree range and height condition agree. |
| 23, 25 | **CORRECT** | Page 4, regular trace. Both descriptions of \(\mathrm R_F(P)\) agree, including the nonzero-gradient condition. |
| 27, 29 | **CORRECT** | Page 5, Definition 2.2. The connected-component condition and separate self-visibility clause agree. |
| 31, 33 | **CORRECT** | Page 19, Definition 5.3. The marked omission covers the height measurement and the sees-or-guards sentence. The final sentence about omitting \(H\) agrees. |
| 35, 37 | **CORRECT** | Page 19, Definition 5.4. The quantifier over \(T\), the guard set \(G\), and all three omission conventions agree. The trailing omission is marked. |
| 39, 41 | **CORRECT** | Page 18, §5 and Proposition 5.2. The gallery, guard, nonsquare condition, interval, target and height \(24b\) agree. |
| 43, 45 | **CORRECT** | Page 33, §10.2, Problem 10.2. The heading and all three questions agree in order and wording. |
| 47, 49 | **CORRECT** | Page 33. The question is outside the numbered problem. Its reference expands to Proposition 5.2. |
| 51 | **CORRECT** | Pages 5–6, Remarks 2.3 and 2.7. For distinct points the connecting arc must stay in the regular trace of one carrier in \(P\). Line 29 supplies the coincidence convention. The example \(Y^2-2X^2\) splits over \(\overline{\mathbb Q}\). |

Lines 11 and 53 delimit the revised section. The intervening blank lines carry no mathematical assertions.

## 3. Lemma 3 — ANS-946 items 3–4

### Line 81 — CORRECT, PROVED

Removing a straight-angle vertex preserves the region and the reflex count. At a reflex vertex with interior angle \(\theta\in(\pi,2\pi)\), the allowable angles measured from one bounding ray are
\[
\theta-\pi<\alpha<\pi.
\]
This interval is nonempty. Excluding the directions through \(g\) and other current vertices removes finitely many directions. A rational vector can be chosen in the remainder.

The ray starts in the interior and first returns to the boundary in the relative interior of a side. The intersection is transverse. A collinear hit would either follow an incident side from the start or encounter a side endpoint first. The endpoint therefore comes from intersecting two nonparallel rational lines. The cut is a simple crosscut, and both new angles at each end are strictly below \(\pi\). All other vertices retain their angles in exactly one child. The total reflex count decreases by one at each cut. After \(r\) cuts the \(r+1\) pieces are convex. Every open cut lies in the interior of the piece being split and hence in \(\operatorname{int}P\). Avoiding \(g\) keeps it interior to a unique piece.

### Line 83 — CORRECT, PROVED

An old positive-length interface retains a positive-length subsegment in at least one child. If a cut ends in its relative interior, both children can retain part of it. The two children are adjacent, so connectivity follows inductively.

The pieces are closed. Minimizing over all pieces containing \(t\) gives \(t\notin C_{k-1}\), hence \(t\ne x_k\). Convexity excludes \(k=0\), and a shortest chain visits at most \(r+1\) pieces. Each shared segment has rational endpoints by rational polygon intersection. Its relative interior contains rational points. At any such point the two convex pieces fill opposite local half-discs, since their interiors are disjoint. Their union contains a disc about the point. Thus \(x_i\in\operatorname{int}P\), even when the interface is only part of a longer side.

Successive portals are distinct. Equality would put three distinct cells at a point where the first two already fill opposite half-discs, leaving no room for the third cell’s interior. This gives \(m=k+1\) nonzero links before simplification.

### Line 85 — CORRECT, PROVED

The rewritten argument works sentence by sentence.

1. **“A maximal segment of its boundary.” — CORRECT.** For a convex piece, a point in the relative interior of such a side has a sufficiently small neighbourhood in which the piece is a closed half-disc. This includes subdivision points along the side.

2. **“Form a closed subset of it.” — CORRECT.** For \(I=\operatorname{relint}s\), the set \(I\cap\partial P\) is relatively closed in \(I\).

3. **“The angle of \(P\) at \(z\) is at least \(\pi\).” — CORRECT.** The local sector of \(P\) contains the half-disc of \(C\). A convex original vertex cannot contain it.

4. **“It would have been cut, and then no piece would have an angle \(\pi\) at \(z\).” — CORRECT.** Before its own cut, an original reflex vertex persists in one piece because other cuts avoid current vertices. Its own cut creates two angles strictly below \(\pi\). Every later descendant containing \(z\) lies in one of those two sectors. Neither sector can contain a half-disc at \(z\). This proves the assertion even if later cuts end on earlier cuts.

5. **“Near \(z\) the side \(s\) runs along this edge.” — CORRECT.** With straight-angle vertices removed, the remaining possibility is an original edge interior. The local half-disc of \(C\) is contained in the local half-disc of \(P\) with the same center. Their bounding lines and inward sides must agree. Thus \(I\cap\partial P\) is relatively open.

6. **“Either in \(\partial P\) or in \(\operatorname{int}P\).” — CORRECT.** The interval \(I\) is connected, and \(C\subseteq P\). The relatively open and closed subset is empty or all of \(I\).

7. **“Unless both ends are on one side.” — CORRECT.** If an interior point of a chord lies on a supporting line, the supporting affine functional is extremal at a strict convex combination of the endpoints. It is therefore extremal at both endpoints. The corresponding face contains the whole chord.

8. **“The point \(x_i\) lies in the relative interior of a side.” — CORRECT.** A shared segment belongs to the boundaries of both pieces. A point interior to that segment has boundary points on both sides of it along the segment, so it is interior to a maximal side of each piece. In the exceptional case of a chord along that side, every point of the open chord belongs to the side’s relative interior, even if the other endpoint is a vertex. The presence of \(x_i\in\operatorname{int}P\) rules out the boundary alternative in step 6. This covers collinear interfaces and a last link following a cut.

9. **“The first link starts at the interior point \(g\).” — CORRECT.** No supporting line of \(C_0\) contains \(g\), so the open first link is interior to \(C_0\).

10. **“Its direction at \(t\) lies strictly inside the angle of \(P\) there.” — CORRECT.** Near \(t\) the polygon is a closed sector or half-plane. A direction along either bounding ray would give boundary points arbitrarily close to \(t\) on the open last link. A direction outside the sector would give exterior points. Both contradict the open-link conclusion. This argument applies at reflex vertices as well.

The proof establishes strict inwardness in \(P\), which is exactly what the construction needs. It allows the terminal link to lie on a side of \(C_k\).

### Line 87 — CORRECT, PROVED

For a transverse meeting, solving the two line equations gives \(z\in K^2\). For an overlap, either endpoint of the intersection is an old endpoint and belongs to \(K^2\). The splice replaces at least three links by at most two. Truncation at \(t\) and deletion of zero links preserve the image containment. Merging consecutive collinear links gives a segment contained in their union, including during backtracking. Delete a zero link also if created by a merge.

Each operation decreases the link count. The eventual path has no nonadjacent intersection or adjacent overlap. Its open links remain interior to \(P\), so the local direction argument at a boundary target still applies. A one-link path would contradict \([g,t]\not\subset P\).

## 4. Construction and descent — ANS-946 items 3, 5 and 6

| Lines | Verdict | Verification |
|---|---|---|
| 89 | **CORRECT — PROVED** | The rational constants are now distinguished from points and vectors over \(K\). |
| 91 | **CORRECT — PROVED** | Each new end is \((1-\lambda)p_i+\lambda p_j\) for adjacent vertices, hence in \(K^2\). At an incident bend its distance from the center is \(<\rho/2\). The opposite end is at distance at least \((1-\lambda)\lvert p_j-p_{j-1}\rvert>2\rho\). The radial crossing is unique and transverse. Simplicity and positive trimming separate the compact segments. |
| 97 | **CORRECT — PROVED** | At \(\eta=0\) the sole incident crossing has \(0<s_0<1\) and \(\lvert\partial_s c_i\rvert=2\rho\lvert B_j-A_j\rvert>0\). On a small interval about \(s_0\), continuity preserves the derivative sign and opposite endpoint signs on both perturbed sides. Uniform convergence excludes roots on the compact complement. This justifies the added parenthesis. |
| 99 | **CORRECT — PROVED** | At each bend the selected arc enters the circle from one ellipse and leaves it for the other. That gives two distinct junctions per bend, hence \(2(m-1)\). The product has \(m+(m-1)=2m-1\) factors. |
| 105 | **CORRECT — PROVED** | A regular \(K\)-point on the arc suffices. The unique vanishing factor there is fixed up to scale by every automorphism over \(K\). Normalization removes the scalar. The choice \(g\) works, and \(t\) would also work. |
| 123 | **CORRECT — PROVED** | With \(\alpha=2^{1/7}\), Eisenstein at \(2\) gives \([\mathbb Q(1+\alpha/2):\mathbb Q]=7\). Thus \(F(1/2,Y)\) of degree at most six vanishing at \(1+\alpha/2\) is identically zero. Absolute irreducibility forces the carrier to be \(X=1/2\), which misses \(g\). For any proposed bound \(D\) at \(r=1\), choose an integer \(n>\max(D,1)\) and replace \(7\) by \(n\). Eisenstein still applies and \(1<1+2^{1/n}/2<2\). This proves the stated failure of every bound depending only on \(r\) for rational coefficients. |

The changed parts of Theorem 2 therefore support the bound \(4r+2\) over \(K\). Theorem 1’s changed attribution and scope agree with ANS-946 item 2.

## 5. Computations — ANS-946 item 7 and §4.1

### Line 117 — WRONG parameter description, repairable

The phrase “bend \((1/2,1/2)\) and four targets” assigns the same bend to all four runs. `programs/tube_trace.py`, lines 119–125, passes \((0.6,0.5)\) explicitly for \((1,2)\). The difference affects the reported gradient.

**COMPUTED.** I reran both orientations of the ANS-946 continuation routine at maximum steps \(2\cdot10^{-4}\) and \(10^{-4}\), with \(\epsilon=10^{-6}\), for the four frozen cases and the fourth case with the bend stated in line 117. The following rounded values agreed at both step sizes. The selected branch has zero sampled violation, taking the larger minimum gradient if both qualify.

| Target | Bend | Selected minimum \(\lVert\nabla F_\epsilon\rVert\) | Other branch’s maximum sampled violation |
|---|---|---:|---:|
| Theorem 1 target | \((0.5,0.5)\) | \(1.49\cdot10^{-4}\) | \(0\) |
| \((0,2)\) | \((0.5,0.5)\) | \(1.83\cdot10^{-4}\) | \(5.1\cdot10^{-4}\) |
| \((0.3,2)\) | \((0.5,0.5)\) | \(5.17\cdot10^{-5}\) | \(1.5\cdot10^{-4}\) |
| \((1,2)\) | \((0.6,0.5)\) | \(5.32\cdot10^{-5}\) | \(1.9\cdot10^{-4}\) |
| \((1,2)\) | \((0.5,0.5)\) | \(6.53\cdot10^{-5}\) | \(1.8\cdot10^{-4}\) |

**CORRECT** for the revised minima at the actual program parameters, the \(4h\) exclusion, the \(10^{-9}\) tolerance and the \((0.3,2)\) explanation. The saved output gives \(1.61\cdot10^{-4}\) for the additionally accepted branch. The finer trace detects its excursion. The frozen stopping rule at distance \(<1.5h\) supports saying “reaches the stopping neighbourhood of \(t\).” The finer traces establish sampled containment only.

A replacement for the parameter sentence is

> It builds \(F_\epsilon\) of degree \(6\) for \(\mathcal L\) with \(g=(3/2,1/2)\). The bend is \((1/2,1/2)\) for the target of Theorem 1, \((0,2)\) and \((0.3,2)\), and \((0.6,0.5)\) for \((1,2)\).

### Exact control wording and output — CORRECT

- **`programs/conic_obstruction.py`, line 126 — CORRECT, PROVED.** The rational part of \(t=(1/2,1+\sqrt2/2)\) is \((t+t')/2=(1/2,1)\). The control conic takes value \(-4\) there, so its restriction to the line through that point and \(g\) is nonzero.
- **`output/conic_obstruction.out`, line 6 — CORRECT, COMPUTED.** I reran the exact program and obtained byte-for-byte agreement with the saved output, including the revised wording, the 107 retained targets and the dimension-three control.

## 6. README and review status

| `README.md` lines | Verdict | Finding |
|---|---|---|
| 3 | **CORRECT** | The title matches `paper.md`, line 1. |
| 11 | **CORRECT** at the freeze | The row records the earlier verdict and the scope of the repairs. The rewritten Lemma 3 and trimming now have the confirmation above. |
| 12 | **CORRECT** | Theorem 1’s attribution and the exact-program reference agree with ANS-946 §§2 and 4.1. |
| 13 | **CORRECT — COMPUTED** | ANS-946 independently traced the four examples. The bend exception belongs in `paper.md`, line 117. |
| 14–15 in v1, deleted | **CORRECT** | The pending-review statement had become obsolete. |
| 32 | **CORRECT** | The included review matches ANS-946 after the editorial note. |

**Final disposition.** All seven findings in the ANS-946 opening table have been addressed. The changed mathematical arguments are **CORRECT — PROVED**. The one remaining **WRONG** statement describes the fourth floating-point input on line 117. Correcting the bend there preserves the reported numerical values.
