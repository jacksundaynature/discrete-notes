# ANS-869 — Confirmation review of AMR-2026-113 v1, Section 5

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about Section 5 of [AMR-2026-113](../papers/temporal-droop-pav/paper.md). The program of the reviewer is not included. In this copy the request number in the title and a link to that program are replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `5cdfb0c5b8acbee77274f62d26196cbac9e0fde272ce97c801977c4f85378580`.

**Verdict: CORRECT.** Proposition 4, including strictness under (P2), and Corollary 5 hold as written. The claimed ranges follow. The definition on line 20 matches Definition 3.5 of the cited paper after replacing the Hare level by the Droop level. No repair is needed.

Line numbers refer to the frozen `paper.md`. I verified that its SHA-256 and that of `programs/check_c.py` match the manifest, whose SHA-256 starts with `4c30b169`.

## 1. Definition and stability

**Lines 15, 17, 20 — CORRECT.** In [Phillips, Elkind, Teh and Wąs, Definition 3.5, p. 6](https://arxiv.org/pdf/2505.22513v1#page=6), the witnessing suboutcome can choose a candidate independently in each of the \(\tau\) rounds. Thus cohesiveness is equivalent to having at least \(\tau\) rounds in each of which some candidate has at least \(\sigma\) supporters in \(S\). This implies \(\sigma\le |S|\). The definition quantifies over every round with a nonempty common approval set. Its second alternative holds exactly when the selected candidate belongs to that intersection. Negating this alternative gives the trigger on line 20.

The replacement level is
\[
k=\left\lceil\frac{(\tau+1)\sigma}{n}\right\rceil-1
  =\left\lfloor\frac{(\tau+1)\sigma-1}{n}\right\rfloor .
\]
In particular, exact divisibility requires the subtraction of one from the quotient. The proof of [Theorem 3.9, p. 8](https://arxiv.org/pdf/2505.22513v1#page=8) does use the existence of a commonly approved candidate distinct from the winner. That trigger can hold even when the winner is unanimously approved. Section 5 works for both triggers because it uses only the existence of a common candidate and the utility shortfall.

**Line 91 — CORRECT.** The sign of (P2) is correct. Choose a global PAV maximizer and, among all such maximizers, maximize \(\min_i u_i\). The finite nonempty outcome space guarantees existence. A profitable one-round change contradicts the first maximization. An equal-score change lowering the minimum is possible from some global maximizers, but the stated second maximization alone does **not** exclude such a change from the chosen maximizer. To establish existence with the stated (P2), choose instead a global PAV maximizer **minimizing** \(\min_i u_i\). Then any equal-score change lowering the minimum contradicts this second choice. This proves line 91 directly.

## 2. Proposition 4

**Lines 93–99 — CORRECT.** A violation entails \(\max_{i\in S}u_i\le k-1\). Since utilities are nonnegative, a violation at level zero is impossible. The proof covers every possible violation.

**Lines 101–105, equation (3) — CORRECT.** The unanimous round itself qualifies for the threshold \(\sigma\), so it can replace any one of the witnessing rounds if necessary. Write \(A_r\) for the full set of supporters of \(c_r\). The exact PAV change is
\[
\Delta_r
=-q_r+\sum_{i\in A_r\setminus W_r}\frac1{u_i+1}
       +\sum_{i\in A_r\cap W_r}\frac1{u_i}.
\]
The intersection term restores the contribution subtracted in \(q_r\). Every denominator there is positive. Since \(\Delta_r\le0\) and \(B_r\subseteq A_r\), dropping the extra supporters gives (3). This identity also covers \(c_r=o_r\).

**Lines 107–110, equation (4) — CORRECT.** Extend \(v_i\) to all voters and put \(p_i=v_i/u_i\) for \(u_i>0\), otherwise \(p_i=0\). Then
\[
\sum_{i\in S}X_i\le\sum_{r\in R}q_r
=\sum_{i\in S}p_i+\sum_{i\notin S}p_i
\le\sum_{i\in S}p_i+n-s .
\]
This gives (4) with the stated zero convention. Equality requires equality in every round of (3) and \(p_i=1\) for each outsider.

**Lines 113–119 — CORRECT.** For \(k=1\), every group member has zero utility. The \(B_r\) contribute \(\tau\sigma+d\) in total, and (4) adds another \(s\). Thus \(n\ge(\tau+1)\sigma+2d\), contradicting the strict Droop threshold. Also \(kn<(\tau+1)\sigma\le(\tau+1)n\) implies \(k\le\tau\), and membership in \(B_{r_0}\) gives \(\tau-m_i\ge1\).

**Lines 121–123, equation (5) — CORRECT.** For \(u_i=k-1\), put \(x=k-1-v_i\) and let \(a_i\) count rounds in which \(i\in B_r\cap W_r\). The exact excess over \((\tau-m_i)/k\), in units of \(1/[k(k-1)]\), is
\[
a_i+kx\ \ge\ (k-1-m_i-x)_++kx
\ \ge\ (k-1-m_i)_++(k-1)x ,
\]
where \(z_+=\max(0,z)\). This proves the bound including its zero branch and forces \(x=0\) at equality. For \(1\le u_i\le k-2\), the excess in the same units is at least \(\tau-m_i\), strictly greater than \((k-1-m_i)_+\) since \(\tau\ge k\) and \(\tau-m_i\ge1\). For \(u_i=0\), the left side is \(\tau-m_i+1\) and the right side is at most \((\tau-m_i+1)/k\). Both latter cases are strict.

**Line 125 — CORRECT.** The unanimous round contributes zero omissions and each other round contributes \(d\). Summing (5), using \(\sum_i z_i^+\ge(\sum_i z_i)^+\), and multiplying (4) by \(k\) gives precisely (2).

**Line 127 — CORRECT.** If \(\tau\le2k-1\), the maximum in (2) is at least \(s-2d\), even when this is negative. The resulting lower bound is \(\tau\sigma+d+s-2d=(\tau+1)\sigma>nk\).

### Equality and the role of (P2)

**Line 129 — CORRECT.** All slack terms in the chain are nonnegative. Equality in (2) forces equality in each instance of (3) and (5), in (4), and in the positive-part bound. The calculation above forces \(u_i=v_i=k-1\) throughout \(S\). For outsiders \(p_i=1\) forces \(u_i=v_i>0\). Hence every voter has positive utility and all approved winning choices lie in \(R\).

More explicitly, equality in (3) gives
\[
\Delta_r=
\sum_{i\in A_r\setminus B_r}
\begin{cases}
1/u_i,&i\in W_r,\\
1/(u_i+1),&i\notin W_r .
\end{cases}
\]
Every summand is positive. By (P1) the sum must be empty, so \(A_r=B_r\) and \(\Delta_r=0\). This justifies the full-supporter assertion even for an extra supporter who also approves the old winner.

**Line 131 — CORRECT.** Let \(j\) attain the global minimum. A loss by \(j\) in any of these tied changes would lower the minimum by at least one, contrary to (P2). Since \(v_j=u_j>0\), there is a round in \(R\) with \(j\in W_r\). Thus \(j\in B_r\subseteq S\), and the minimum is \(k-1\). Every member of \(S\) now attains that minimum, so the same argument excludes every loss by a member of \(S\). Consequently \(a_i=k-1\) for all \(i\in S\). Equality in (5) gives
\[
k-1=(k-1-m_i)_+ .
\]
As \(k\ge2\), every \(m_i=0\). Thus \((\tau-1)d=0\), whence \(d=0\), and (2) would require \(nk\ge(\tau+1)\sigma\). This contradicts the Droop threshold. The argument also covers a round with \(c_r=o_r\), since then equality forces \(W_r=B_r\) and nobody loses.

## 3. Corollary 5 and the arithmetic boundaries

**Lines 133–138 — CORRECT.** The bound \(\tau\ge2k\ge4\) settles \(\ell\le3\) under (P1). For stability put \(z=nk-\tau\sigma\). Strictness and integrality give
\[
d+1\le z\le\sigma-1,\qquad
(k-1)(2d+1)<(\tau-1)d .
\]
In particular \(1\le d\le\min(n-\sigma,\sigma-2)\) and \(\sigma\ge3\). Multiplying the second inequality by \(\sigma\) and using \(\tau\sigma<nk-d\) gives
\[
k\big((2d+1)\sigma-dn\big)<(d+1)\sigma-d^2 .
\]

**Line 141 — CORRECT.** For \(n\le9\), the constraints \(\sigma\ge d+2\) and \(\sigma+d\le9\) give \(d\le3\). Write \(D=(2d+1)\sigma-dn\). For \(d=1\), \(D=3\sigma-n\) is positive except at \((9,3,1)\), where \(z=2\) contradicts \(3\mid z\). At \(\sigma=3\) with \(D>0\), \(k<5\). At \(\sigma\ge4\), \(k<(2\sigma-1)/(3\sigma-9)\le7/3\). For \(d=2\), \(4\le\sigma\le7\) gives \(D\ge5\sigma-18>0\) and \(k<(3\sigma-4)/(5\sigma-18)\le4\). For \(d=3\), \(5\le\sigma\le6\) gives \(D\ge7\sigma-27>0\) and \(k<(4\sigma-9)/(7\sigma-27)\le11/8\). Hence \(k\le4\) throughout the remaining cases and \(\tau<nk/\sigma\le12\).

For an independent finite check, \(2k\le\tau\) and \(\tau\sigma<nk\) imply \(2\sigma<n\). Also \(0<z<\sigma\) forces \(\tau=\lfloor nk/\sigma\rfloor\). For each \(k,\sigma\) it therefore suffices to take \(1\le d\le z-1\) and check
\[
L=(z-d)(k-1)>M=\max\{0,(\sigma+d)(k-1)-(\tau-1)d\}.
\]
The table lists all rows left before this last comparison, using \(k\le4\) for \(n\le9\), \(\tau\le5\) for \(n=10\), and \(\tau\le12\) for \(n=11\). Pairs are in increasing order of \(d\), starting at 1.

| \(n\) | \(k\) | \(\sigma\) | \(\tau\) | \((L,M)\) |
|---:|---:|---:|---:|---|
| 7 | 2 | 3 | 4 | (1,1) |
| 8 | 4 | 3 | 10 | (3,3) |
| 9 | 2 | 4 | 4 | (1,2) |
| 9 | 3 | 4 | 6 | (4,5), (2,2) |
| 11 | 2 | 4 | 5 | (1,1) |
| 11 | 2 | 5 | 4 | (1,3) |
| 11 | 3 | 5 | 6 | (4,7), (2,4) |
| 11 | 4 | 5 | 8 | (9,11), (6,7), (3,3) |

No pair has \(L>M\). For \(n=10\), neither possible \(\tau\) survives the preliminary constraints. Existence follows from line 91 for every finite nonempty candidate set.

**Line 143 — CORRECT.** The first arithmetically admissible rows are as follows.

| \(n\) | First \(\tau\) | All \((k,\sigma,d)\) at that \(\tau\) |
|---:|---:|---|
| 10 | 6 | \((2,3,1)\) |
| 11 | 13 | \((5,4,2)\) |
| 12 | 4 | \((2,5,2), (2,5,3)\) |

These are boundaries of the necessary conditions. The final sentence of line 143 follows from the stated uniqueness in Proposition 2, since a unique global PAV maximizer satisfies both stability conditions. I took Proposition 2 as given, in accordance with the Section 5 scope.

## 4. Independent exact checks

**Numerical.** I wrote and ran `verify.py` with seed `869`. It enumerates all outcomes and all single-round neighbors, scoring with harmonic numbers scaled by \(\operatorname{lcm}(1,\ldots,\ell)\). For every (P1) outcome it enumerates all nonempty voter subsets, every \(\sigma\le |S|\), and every feasible \(\tau\). It tests the literal definition and the distinct-alternative trigger separately. It checks (2) by integer cross-multiplication at every violation, including strictness for stable outcomes.

The general sample used 24 profiles per \((n,\ell)\) for \(1\le n\le9\), \(1\le\ell\le5\), with two or three candidates and approval probabilities chosen from \(1/4,1/2,3/4\). The targeted sample used seven voters, four rounds and two candidates, with 100 random winner-support profiles and 100 randomized assignments of outsider roles in the equality example below.

| Sample | Profiles | Outcomes | (P1) | Stable | (P1) violations, literal / distinct-alternative | Equality outcomes among violations |
|---|---:|---:|---:|---:|---:|---:|
| General random | 1,080 | 45,900 | 3,569 | 3,545 | 0 / 0 | 0 |
| Targeted | 200 | 3,200 | 457 | 351 | 100 / 100 | 100 |

All assertions passed. The independent integer search also reproduced the bounds \(4,3,1\) on \(k\) for \(d=1,2,3\), respectively, after excluding the modular exception, and the first admissible rows above. I separately reran the frozen `programs/check_c.py`, which finished with `ALL OK`.

### Exact equality control under (P1)

**Proved by direct calculation.** Let \(S=\{0,1,2,3\}\), with voters \(0,\ldots,6\). In each round the two candidates have the following supporter sets. Select the first column of candidates throughout.

| Round | Selected candidate | Alternative |
|---:|---|---|
| 1 | \(\{4,5,6\}\) | \(\{0,1,2,3\}\) |
| 2 | \(\{0,3\}\) | \(\{1,2,3\}\) |
| 3 | \(\{1,4\}\) | \(\{0,2,3\}\) |
| 4 | \(\{2,6\}\) | \(\{0,1,3\}\) |

Utilities are \((1,1,1,1,2,1,2)\). The four changes have respective PAV gains and losses of \(2,1,3/2,3/2\) on each side, so all tie. The first change takes voter 5 from 1 to 0, violating (P2). The group witnesses a literal violation with \((\sigma,\tau,k,d)=(3,4,2,1)\), and
\[
nk=14=12+1+\max(0,4-3).
\]
Thus equality genuinely occurs under (P1). The minimum-satisfaction argument on lines 129–131 excludes it under stability exactly as required.
