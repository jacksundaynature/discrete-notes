**ANS-644 — Review of NOTE37**

All line references refer to the frozen `NOTE37.md`, unless another filename is specified.

**Verdict: all requested mathematical results are PROVED.** I found no false theorem statement or substantive proof gap. The supplied computations reproduce their saved logs and support the stated bounded claims.

| Requested item | Verdict | References |
|---|---|---|
| Theorem 1: characterization, uniqueness, and final word | **PROVED** | Lines 26–39 |
| Theorem 3: generating function and denominator | **PROVED** | Lines 57–85 |
| Corollaries 4 and 5, including the diagonal formula for `--++` | **PROVED** | Lines 87–97 |
| Claims about program coverage and controls | **PROVED as a bounded computational report**; numerical evidence only | Lines 99–106 |

**Method limitation.** I read the full note before completing a separate derivation, so I did not satisfy the prescribed derive-before-reading order. The additional numerical verifier was written from the simultaneous integer update and imports none of the supplied programs.

**1. Theorem 1 — PROVED**

The boundary rule (S) and the no-disappearance criterion (T), quoted in lines 13–14 from NOTE36, suffice.

First, two neighboring runs cannot disappear in the same update. Before the update,
\[
\beta_{j+2}-\beta_j\ge2.
\]
Each boundary increment is either zero or one, so this difference remains at least one. Consequently three consecutive old boundaries cannot coincide afterward. This proves line 31.

At the first disappearance, retain the old labels through the update, before merging. If run \(j+1\) disappears, then
\[
\beta_j=\beta_{j+1},\qquad E_{j+1}=0.
\]
Because the \(x\)-values have remained invariant up to this update,
\[
x_j\ge x_{j+1}<x_{j+2}.
\]
The strict inequality follows from the impossibility of neighboring disappearances.

If this is the only disappearing run, its neighbors merge. Their new boundary invariant is
\[
\beta_{j+2}+E_j+E_{j+2}
=x_{j+2}+x_j-\beta_j
=x_j-x_{j+1}+x_{j+2}.
\]
Thus lines 33–35 give the correct merged value.

For necessity, losing exactly one pair means that exactly one run disappears at the first loss and that no later disappearance occurs. Each disappearing run removes two boundaries; simultaneous nonneighboring disappearances would therefore lose at least two pairs. The remaining \(x\)-values must satisfy (T). These are exactly the inequalities \((R_i)\), and (T) supplies the stated final boundaries and signs.

For sufficiency, suppose \((R_i)\) holds and put
\[
y=x_i-x_{i+1}+x_{i+2}.
\]
Then
\[
x_{i+2}\le y<x_{i+3}.
\]
Hence the only possible descents \(x_j\ge x_{j+1}\), modulo \(K\), occur at \(j=i\) and possibly \(j=i-1\). Criterion (T) guarantees a first disappearance. The preceding necessary local condition restricts the disappearing run to \(i+1\) or \(i\). But disappearance of run \(i\) would require
\[
x_i<x_{i+1},
\]
contrary to \((R_i)\). Therefore exactly run \(i+1\) disappears.

After merging, the boundary invariants are
\[
y,x_{i+3},\ldots,x_{i+K-1},
\]
which are strictly cyclically ordered by \((R_i)\). Criterion (T) excludes further disappearances and identifies the final word. Any index satisfying \((R_j)\) must identify this same first disappearing run, proving uniqueness.

Thus whether exactly one pair disappears, and the final word in that case, depend only on the initial \(x_i\).

The remark in line 41 is appropriately limited: arbitrary deletion order for multiple losses is not justified. No stronger claim about multiple losses is needed here.

**2. Lemma 2 and Theorem 3 — PROVED**

The parametrization in Lemma 2 is correct. For the unique merged final run \(k\), write its three initial constituent runs as \(A,B,C\), and set
\[
a=x_A-x_B\ge0,\qquad c=x_C-x_B\ge1.
\]
Since their merged invariant is \(\xi_k\),
\[
x_A=\xi_k-c,\qquad
x_B=\xi_k-a-c,\qquad
x_C=\xi_k-a.
\]
Subtracting consecutive initial boundaries \(\beta=x-E\) gives exactly
\[
\begin{aligned}
L_A&=\kappa_k-c-E_A+E_{k-1},\\
L_B&=E_A-a-E_B,\\
L_C&=c-E_C+E_B,
\end{aligned}
\]
and the ordinary-run formulas in lines 48–49. The effective predecessor excess for run \(k+1\) is indeed \(E_C+a\).

Conversely, positive lengths reconstruct the initial boundaries and signs, and the reconstructed \(x\)-values satisfy \((R_i)\). There is no rotational multiplicity: \(w\) is a labelled token word, and \(k\) identifies a particular boundary of that word.

One useful implicit check can be made explicit. The reconstructed data satisfy the standing admissibility assumption. Direct summation of the length formulas gives
\[
\sum_n u_n=\sum_j s_j\kappa_j=\sum_n w_n.
\]
Since \(w\) has both signs, this lies strictly between \(-\ell\) and \(\ell\). Thus applying Theorem 1 in the converse is legitimate.

For a run of length \(L\), distributing excess \(E\) contributes
\[
\binom{E+L-1}{E}.
\]
This proves the counting interpretation of Lemma 2 and the ordinary transfer operators
\[
(A_jh)(z)=(1+w_jz)^{\kappa_j-1}h(1+w_jz).
\]

For the exceptional triple, put
\[
n=\kappa_k-1+e,\qquad
v=1+wz,\quad X=1+\bar wv,\quad U=1+wX.
\]
Its transfer operator is exactly the finite sum in line 68. Successively summing \(E_C,E_B,a,E_A\) gives
\[
B_kz^e
=\frac1{X-z}\sum_{c=1}^{n}
v^{c-1}\bigl(U^{n-c}-v^{n-c}\bigr).
\]
Using \(U-v=w(X-z)\), this becomes
\[
B_kz^e
=w\,F[U,v,v],\qquad F(y)=y^n.
\]
For \(n<2\), both sides are zero. The apparent divisions in lines 72–73 are polynomial divided differences, so there is no singularity issue.

The trace representation also has the correct orientation:
\[
\operatorname{tr}\bigl(A_{k-1}\cdots A_{k+1}B_k\bigr).
\]
The exponent passed from \(B_k\) to the following ordinary run is \(E_C+a\), as required.

The formal trace argument in lines 69 and 79 is valid. Work modulo \((p,q)^N\). The last ordinary operator \(A_{k-1}\) gives every output coefficient of \(z^d\) a factor \(w_{k-1}^d\). Hence the full product has image in
\[
\operatorname{span}(1,z,\ldots,z^{N-1}).
\]
This finite free module is preserved by translation. It is the module of bounded-degree polynomials, rather than the quotient ring by \(z^N\), so translation and finite-matrix trace invariance apply.

Now set
\[
\omega=t^\rho,\qquad z=z^*_{k-1}+\eta.
\]
The ordinary operators yield the affine coordinates stated in line 75. At the argument supplied to \(B_k\),
\[
v=z^*_{k-1}+\omega\eta,\qquad
U=z^*_{k-1}+t\omega\eta.
\]
Write
\[
(z^*_{k-1}+\eta)^{\kappa_k-1}=\sum_jc_j\eta^j,\qquad
\prod_{j\ne k}z_{j-1}^{\kappa_j-1}=\sum_ig_i\eta^i.
\]
For an input \(\eta^r\), the divided-difference identity gives
\[
w_k\sum_{i,j}g_ic_j\,
\eta^i(\omega\eta)^{r+j-2}
h_{r+j-2}(t,1,1),
\]
with terms of negative index omitted. A diagonal contribution requires \(i+j=2\). For each such \(j\),
\[
\sum_{r\ge0}\omega^{r+j-2}h_{r+j-2}(t,1,1)
=\sum_{m\ge0}\omega^m h_m(t,1,1)
=\frac1{(1-t\omega)(1-\omega)^2}.
\]
Also,
\[
\sum_{i+j=2}g_ic_j=[\eta^2]H_k(\eta).
\]
Summing over the uniquely determined \(k\) therefore proves
\[
\boxed{
\sum_{J_+,J_-\ge0}g(J_+,J_-)p^{J_+}q^{J_-}
=
\frac{\displaystyle\sum_k w_k[\eta^2]H_k(\eta)}
{(1-t^\rho)^2(1-t^{\rho+1})}.
}
\]

The positivity and denominator statement in line 63 is correct. Put \(D=\ell-2\rho\). Each term contributing to \([\eta^2]H_k\) selects two slope factors and \(D-2\) fixed-point factors. The latter have denominator \(1-t\) and nonnegative polynomial numerators; the slopes are monomials. Thus, when \(D\ge2\), the numerator after clearing \((1-t)^{D-2}\) has nonnegative integer coefficients. When \(D<2\), the coefficient is zero.

**3. Corollaries 4 and 5 — PROVED**

For Corollary 4, let
\[
A=\frac{1+p}{1-t},\qquad B=\frac{1+q}{1-t}.
\]
The two contributions to the numerator in Theorem 3 are
\[
p[\eta^2](A+\eta)^{P-1}(B+q\eta)^{M-1}
\]
and
\[
q[\eta^2](B+\eta)^{M-1}(A+p\eta)^{P-1}.
\]
Combining their three types of selections gives
\[
\begin{aligned}
&\binom{P-1}{2}p(1+t)A^{P-3}B^{M-1}\\
&\quad+2(P-1)(M-1)tA^{P-2}B^{M-2}\\
&\quad+\binom{M-1}{2}q(1+t)A^{P-1}B^{M-3}.
\end{aligned}
\]
Every nonzero term contains \(\ell-4\) fixed-point factors. Together with Theorem 3’s denominator for \(\rho=1\), this gives precisely lines 87–89. Omitting zero-coefficient terms correctly handles small values of \(P\) and \(M\).

For Corollary 5, losing at least two pairs would require at least
\[
2\rho+4
\]
initial runs and therefore at least that many sites. Under \(\ell\le2\rho+3\), only zero losses and one-pair losses are possible. These are disjoint classes counted by NOTE36 Theorem 6 and NOTE37 Theorem 3.

For \(w=--++\), their contributions are
\[
F_0=\frac{(1+p)(1+q)}{(1-t)^3},\qquad
F_1=\frac{2t}{(1-t)^2(1-t^2)}.
\]
Consequently
\[
F_0+F_1
=\frac{(1+p)(1+q)(1+t)+2t}
{(1-t)^2(1-t^2)}.
\]
The denominator contains equal powers of \(p\) and \(q\) only. The equal-power part of its numerator is
\[
1+4t+t^2.
\]
Therefore the claimed diagonal generating function is proved:
\[
\boxed{
\sum_{j\ge0}\#\{\text{start words of }--++:
J_+=J_-=j\}\,x^j
=
\frac{1+4x+x^2}{(1-x)^2(1-x^2)}.
}
\]

Its first coefficients are
\[
1,6,13,24,37,54,73.
\]

**4. Program coverage — confirmed numerical evidence**

I executed byte-identical working copies of the supplied suite. `run_all.sh` exited successfully and reported
```text
one same
algebra same
```
Both generated logs match the frozen saved logs byte for byte. Inspection found no failed substantive check.

The enumeration in `one.py`, lines 16–28, covers every initial sign word with both signs, every pair \(0\le J_+,J_-\le B\), and every distribution of those excesses, subject to \(|\sum u_n|<\ell\).

| Length | Bound \(B\) on each excess | Initial words with \(K\ge4\) | Exactly one pair lost |
|---:|---:|---:|---:|
| 2 | 8 | 0 | 0 |
| 3 | 8 | 0 | 0 |
| 4 | 12 | 4,550 | 4,536 |
| 5 | 6 | 13,720 | 13,440 |
| 6 | 4 | 28,960 | 25,356 |
| 7 | 3 | 50,400 | 37,898 |
| 8 | 2 | 39,990 | 25,840 |
| **Total** | | **137,620** | **107,070** |

These reproduce the totals in line 101.

The checks have the following precise scope:

| Claim | Implementation and coverage |
|---|---|
| Theorem 1, equivalence and uniqueness | `one.py`, lines 30–32; all 137,620 eligible initial words |
| Theorem 1, final signed boundaries | Lines 33–35; all 107,070 one-pair cases |
| Lemma 2 counts | Lines 36–59 and 105; every coefficient in the stated excess rectangles |
| Theorem 3 | Lines 72–83 and 104; all **494** labelled final words |
| Corollary 4 | Lines 89–97 and 103; **168** final words with \(\rho=1\) |
| Corollary 5, first statement | Line 101; **226** final words satisfying the length hypothesis |
| Operator identity and specializations | `algebra.py`, lines 4–27 |

Thus line 101’s “to which they apply” qualification is sound. For maximum clarity, it could explicitly distinguish the 494 general final words from the 168 and 226 applicable subsets.

The controls in line 102 are meaningful:

- Omitting \(x_{i+1}<x_{i+2}\) produces nonunique candidate indices. For example, \(u=(-1,1,-5,3)\) has \(x=(0,1,4,4)\); the weakened test accepts indices \(2\) and \(3\).
- Replacing \(y\) by \(x_{i+2}\) gives wrong final boundaries. For \(u=(-5,1,-1,3)\), \(x=(2,1,2,4)\), the correct merged boundary is \(3\), whereas the altered rule gives \(2\).
- Replacing \(1-t^{\rho+1}\) by \(1-t^\rho\) fails. For `--++`, the correct one-pair series is
  \[
  \frac{2t}{(1-t)^2(1-t^2)}.
  \]
  Its coefficient at \(J_+=J_-=2\) is \(4\); the altered denominator gives \(6\).
- Extending Corollary 5 beyond its hypothesis fails. The initial word
  \[
  (-5,1,-1,1,-1,1)
  \]
  has \(J_+=0,J_-=2\), starts with six runs, and finishes with token word
  \[
  (-----+),
  \]
  which has two runs. It loses two pairs at length six.

The saved logs also support the stated qualifications: the denominator control fails at every tested length from four onward, while the unrestricted-total control fails at every tested length from six onward. Some individual comparisons still agree within the bounded excess ranges, as the note explicitly acknowledges.

`algebra.py` checks the exceptional operator in exactly 18 parameter cases. Its altered divided-difference control agrees in six cases and fails in twelve. These are finite symbolic checks, not a general proof; the note does not present them as one.

The scripts accumulate Boolean results rather than asserting every substantive claim, and `run_all.sh` compares against saved logs. Log equality alone would therefore be insufficient. Here, inspection of the actual Boolean rows confirms that all substantive comparisons passed.

**Additional independent numerical verification.** The new `verify_independent.py` uses the simultaneous integer update and no supplied imports. It exhaustively checked:

| Length | Bound on each of \(J_+,J_-\) | Initial words | Result |
|---:|---:|---:|---|
| 2 | 9 | 20 | PASS |
| 3 | 8 | 486 | PASS |
| 4 | 9 | 10,310 | PASS |
| 5 | 6 | 31,850 | PASS |
| 6 | 4 | 47,170 | PASS |
| 7 | 3 | 67,760 | PASS |
| 8 | 2 | 48,222 | PASS |
| 9 | 2 | 140,946 | PASS |
| **Total** | | **346,764** | **PASS** |

This covers **1,004 labelled final words**, including **261,022** initial words with at least four runs and **179,368** one-pair cases. It verifies Theorem 1, the final signed boundaries, Lemma 2’s length equations and reconstruction, the stars-and-bars counts in **39,546** observed data fibers, Theorem 3’s coefficients, Corollary 4, and Corollary 5 wherever its hypothesis holds. The process exited with code zero; its output is in `independent.log`.

**No novelty overstatement found.** Lines 5 and 110 explicitly disclaim novelty and describe the literature search as short and limited to titles and summaries. I did not independently reproduce that search or verify its history. Nothing in this review establishes priority, and none of the proofs above relies on a novelty claim.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a second working note in English, NOTE37, written before [AMR-2026-067](../papers/signed-cyclic-words/paper.md). The note is not included, and the line numbers refer to it. NOTE36 is the note of [ANS-643](ANS-643-codex-signed-words.md). Theorem 1 of NOTE37 is Theorem 7.1 of the paper, Lemma 2 is Lemma 7.2, Theorem 3 is Theorem 7.3, and Corollaries 4 and 5 are Corollaries 7.4 and 7.5. The remark in line 41 of NOTE37, on more than one lost pair, was withdrawn; Theorem 8.1 replaces it, see [ANS-645](ANS-645-codex-067-sec8.md). The programs `one.py` and `algebra.py` correspond to `check_one.py` and `check_algebra.py`. On GitHub two formulas in part 3 of the report are shown as links, and a factor of each is hidden. They are `p [\eta^2] (A+\eta)^{P-1} (B+q\eta)^{M-1}` and `q [\eta^2] (B+\eta)^{M-1} (A+p\eta)^{P-1}`. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `e2c4e406653a068a059e0031362bc1686cc1601d80bcc7efb1d173298d3fb9ce`.
