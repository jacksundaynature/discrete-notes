# Confirmation review of AMR-2026-056

**Verdict: CORRECT.** Theorems 1–3 and Corollary 4 reproduce the proved results, including the repairs from ANS-583 and ANS-586. The newly written arguments are valid. Section 8.1 needs careful reading of its explicitly introduced effective bracket word; a clarification is recommended below.

References to `paper.md` mean the submitted version. This was a non-blind confirmation review, not a new complete review of Parts I–III. The numerical programs written for this review import none of the author’s programs.

## 1. Statements and incorporation of the earlier repairs

| Item | Verdict | References |
|---|---|---|
| Theorem 1 | **CORRECT** | `paper.md:36–51`; NOTE17:11–23 |
| Theorem 2 | **CORRECT** | `paper.md:53–62`; NOTE18:11–18 |
| Theorem 3 | **CORRECT** | `paper.md:64–77`; NOTE19:7–14 |
| Corollary 4 | **CORRECT** | `paper.md:79–81, 575–583` |
| ANS-583 least-period repair | **CORRECTLY incorporated** | `paper.md:325–327` |
| ANS-586 range repair | **CORRECTLY incorporated** | `paper.md:169–175, 263–267, 410–430` |

**Proved.** Every entry of Theorem 1’s outer-row table agrees with NOTE17. The middle-row table agrees with Theorem 2 of Part II.

Theorem 2 preserves both exceptional families and their strict parameter restrictions. For its second exception,
\[
(c+h+D-a+y)-(a+c+y)=h+D-2a=4a
\]
because \(N=3\), \(\sigma=-1\), and \(h=6a-D\). Thus its formulation as \(f+4a\) is exactly equivalent to NOTE18.

Theorem 3 retains the \(Q=0\) exception, the additional middle-row exception \(P\ge Q,\ 2y'=D'\), the normalization after a type-O stop, and both first-passage formulas. Its wording “Whenever \(L\) is used” also incorporates ANS-586’s clarification concerning the undefined counts in the exceptional cases.

The odd-value-run argument at line 327 repairs precisely the \(D=a,\sigma=+1\) problem from ANS-583. The windows (10), Lemma 2, and their use in Lemma 4 retain the upper restrictions missing from NOTE18’s original argument.

## 2. Previously unreviewed arguments

### 2.1 Section 3: comparison and scheme — CORRECT

**References:** `paper.md:235–259`.

**Proved.** Positive-threshold comparisons determine a positive integer uniquely. They also determine a nonnegative integer uniquely when both quantities being compared are known to be nonnegative. They do not distinguish two nonpositive quantities.

Consequently, the restriction \(K^\ast\ge N\) is sufficient: \(x_K\ge x_N\ge1\) throughout the relevant comparison range. In the separate \(K^\ast=-1\) case, \(\Phi(s)\le k\) implies
\[
x'_0=x_k-s\ge0,
\]
and hence \(x'_K,A'_K\ge0\) for every \(K\ge0\). This justifies the zero-preperiod application.

Separate cutoff places \(v_\Phi,v_\Psi\) cause no difficulty. Each independently proves equality of the corresponding threshold sets. The resulting initial block of \(J+1\) equal pairs propagates by recurrence (4).

**Numerical illustration of why the repair matters.** For
\[
(N,D,I,y,M)=(3,1,0,1,5)
\]
in row (A), \(x_0=0\) but \(x'_0=-1\). Both have identical comparisons against every positive threshold. Thus NOTE17’s unrestricted equivalence was genuinely false, and the English correction addresses it.

### 2.2 Lemma 2 — CORRECT

**References:** `paper.md:261–267`.

**Proved.** For \(t\le M-1\), Lemma 1 applies throughout the stated range because
\[
\max(t,N)-M\le-1.
\]

In row (H), the final-profile statement from Lemma II.11 applies after \(T\).

In row (A), put
\[
t_0=\max(T,N-2),\qquad v_0=v(1,t_0,-1).
\]
The finite-range comparison establishes, for \(F=\Phi,\Psi\),
\[
F(v+Y)=F(v)+J+1
\quad(v_0\le v<v_0+Y).
\]
For \(v\ge v_0+Y\), both predecessors \(v-Y\) and \(v-D\) are at least \(v_0\) and smaller than \(v\). Recurrence (7), computing \(\Psi\) before \(\Phi\), therefore extends this identity by induction.

After \(t_0\), packet values are unchanged, and the profile expressions shift by \(J+1\). This gives the claimed formulas at every later level, including the \(i=M,\ w\le y\) fringe. No unrestricted-\(i\) extension is being asserted.

### 2.3 Section 5: combined period proof and \(a<2D\) — CORRECT

**References:** `paper.md:321–341`.

**Proved.** The recovery of \((j,s')\) from a late period is valid:

- For \(\sigma=-1\), zero blocks and intervening one blocks remain nonempty whenever \(a>D\), regardless of whether the other blocks have standard values.
- For \(\sigma=+1\), the maximal odd-value runs used at line 327 remain distinguishable even when zero blocks are empty.

For row (A), compatibility of the two late translations gives
\[
ks'=jY.
\]
Indeed, evaluating their iterates at the common index increment \(jk\) gives equal value increments. Bézout’s identity then supplies a late translation \((j_0,s_0)\), where
\[
j_0=\gcd(j,k),\qquad s_0=\frac{j_0Y}{k}.
\]
Writing \(n=k/j_0\) gives \(ns_0=Y\).

If \(n\ge2\), then \(0<s_0\le Y/2\). The nonempty clusters of \(E\) have diameter at most \(D-1\), repeat at displacement \(Y\), and are preserved by \(s_0\). Translating the last point of a cluster therefore requires
\[
s_0\ge Y-(D-1)>Y/2,
\]
a contradiction.

This argument establishes that every late Grundy period is a multiple of \(q\), without assuming beforehand that \(q\) itself is a Grundy period. Section 7 subsequently proves that \(q\) is a late period for the remaining small-\(a\) cases. There is no circularity, including in the \(N=2\) case with persistent nonstandard values.

### 2.4 Section 7.1: proof of (17) — CORRECT

**References:** `paper.md:381–385`.

The corrected first candidate in the minimum defining \(x_{i+J-1}\) is
\[
Q'_{i+J}=A_{i-1}+Y.
\]
Its required lower bound follows from
\[
A_i\le x_{i-1}+D\le A_{i-1}+D,
\]
so
\[
A_{i-1}+Y\ge A_i+Y-D.
\]

The other two candidates have lower bounds
\[
A_i+Y-D-e,\qquad A_i+Y-D.
\]
Their minimum therefore proves (17). The simultaneous induction is well founded: the proof of (16) uses (17) only at the earlier index \(i-J-1\).

### 2.5 Section 8.1: bracket count — CORRECT with its effective-word convention

**References:** `paper.md:497–519`.

**Proved.** If \(P\le Q\), each J contributes \(j\) ones. Its preceding O has debt reduced by \(P\). Over a complete O-to-J segment, the balance is therefore
\[
n_Jj-(n_OQ-n_JP)
=n_J(j+P)-n_OQ=S.
\]
For \(P=0\), the correction vanishes; no separation assumption concerning consecutive J letters is needed.

If \(Q<P<Q+o\), let \(e=P-Q\). As line 513 explicitly specifies, use the effective word at time \(\tau+Q\), adding the ones that the J packets will produce during the following \(e\) steps. Each J then contributes \(j+e\) ones, its preceding O is zero, and the balance is
\[
n_J(j+e)-(n_O-n_J)Q=S.
\]
The last one lies \(e\) steps beyond the J’s earlier position. Since
\[
\tau+Q+e=t_1,
\]
the matching time is exactly (20).

**Recommended clarification.** Qualify the italic count sentence to say explicitly that the second case uses this effective word. It should not be read as an unrestricted assertion about arbitrary O-to-J intervals at actual time \(t_1\).

**Numerical boundary example.** For
\[
(N,D,I,y)=(13,7,9,5),
\]
the terminal state is
\[
(P,Q,j,o;y',D')=(3,1,1,3;1,3),\quad \tau=8,\quad t_1=11.
\]
Taking the zero O packet originating at \(7\) and the J packet originating at \(5\), the literal actual-time interval has balance \(2\), whereas \(S=3\). The effective interval at time \(9\), with the two future ones added, has balance \(3\), as required. Thus the stated change of convention is essential; it is not a flaw in the first-passage proof.

### 2.6 Section 8.4 and the slope paragraph — CORRECT

**References:** `paper.md:83, 575–583`.

**Proved.** When the first-passage formula is used, \(Q,o\ge1\), and
\[
\begin{aligned}
T
&\le t_1+(\lambda-1)o+Qj\\
&=t_1+N-o\\
&=2N-1-Q-o
\le2N-3.
\end{aligned}
\]
The equality uses \(N=jQ+oP+jo\) and \(\lambda=j+P\). In the exceptional cases,
\[
T=t_1\le N-1\le2N-3.
\]
This also proves \(\max(N,T)+2\le2N\) for every \(N\ge2\).

For fixed parameters other than \(M\), the packet data are fixed. Each applicable formula is affine in \(c\), with slope
\[
i=
\begin{cases}
N-I-2,&\text{in (A), if }T\le N-I-2,\\
T,&\text{otherwise}.
\end{cases}
\]
Both exceptional corrections in Theorem 2 are independent of \(c\), so they leave this slope unchanged. The asserted increment holds throughout the stated range.

## 3. NOTE18 (31): confirm the index correction — CORRECT

**References:** NOTE18:37; ANS-586, paragraph beginning “The simultaneous induction”; `paper.md:385`.

Yes: **\(A_i+Y\) must be replaced by \(A_{i-1}+Y\)** in the list of candidates defining \(x_{i+J-1}\).

ANS-586 repeated the incorrect candidate and its overly strong lower bound. The corrected lower bound is \(A_i+Y-D\), which is sufficient because \(e\ge0\). The inequality, induction, and subsequent theorems remain valid.

## 4. Section 10: attribution — CORRECT, with the scopes kept explicit

**References:** `paper.md:599–605`.

Miklós–Post’s arXiv Theorem 4.1, case (vii), concerns the outcome sequence. Substituting
\[
b=2N,\quad r=2I+2,\quad q=M,\quad
\gamma=(b-r-2)/2=N-I-2
\]
gives exactly
\[
\ell_{\mathrm{out}}
=(N-I-2)(b+c+2)-b-1.
\]
Thus the manuscript correctly distinguishes their outcome result from its Grundy preperiod, which is larger by one. [Miklós–Post, §4, Theorem 4.1](https://arxiv.org/pdf/2312.02426).

Eriksson’s cached primary abstract and Theorem 3.1 state both preperiods for the restricted family \(\{1,2k,m(2k-1)-1\}\). Its Phase-I formula agrees algebraically on the overlap: set \(k=N\), \(m=q(2N+1)+\rho\), and \(I=N-\rho-1\). Then the manuscript’s expression becomes
\[
(\rho-1)q(4N^2-1)
+(\rho^2-2)(2N-1)+2(\rho-2)+1,
\]
which is the stated Grundy formula. The cited concept DOI is legitimate; the cached version DOI is 10.5281/zenodo.24641740. [Eriksson’s versioned record](https://doi.org/10.5281/zenodo.24641740).

Live Zenodo retrieval failed. I used the cached primary text and metadata; the cached PDF’s MD5 matches its metadata.

The attribution is fair because the paragraph distinguishes outcomes from Grundy values and names Eriksson’s restricted family. For greater precision, “Known results for \(a=1\)” would be a better heading than “The case \(a=1\) was known”: the paragraph should not imply that Eriksson covers every \(a=1\) game or that Miklós–Post prove the general Grundy formula.

## 5. Numerical verification and limitations

The independent checks completed with no failed assertions:

| Check | Range | Result |
|---|---|---|
| Lemma 2 | \(2\le N\le6,\ 1\le D\le6,\ I=0\), all \(y\); levels through \(M+2\), full stated \(i\)-range | 135 parameter sets; 38,920 triples |
| Equation (17) | \(2\le N\le6,\ 1\le D\le5\), all \(I,y\), \(M=2,N+2\), \(0\le i<3(J+N)\) | 800 sets; 63,000 inequalities |
| Theorem 3 and Corollary 4 | \(2\le N\le8,\ 2\le D\le10\), all \(I,\ 0<y<D\) | 600 (A), 600 (B), 375 (H) |
| Section 10’s nonzero \(a=1\) branch | \(3\le N\le6,\ 0\le I\le N-3,\ M=2N,2N+1,2N+2\) | 30 exact mex/state-cycle computations |

The two exceptional examples independently give
\[
(\ell,p)=(55,58)\quad\text{for }\{4,9,54\},
\qquad
(\ell,p)=(129,111)\quad\text{for }\{4,17,107\}.
\]

The programs and outputs are `independent_checks.py`, `independent_checks.log`, `bracket_count_check.py`, and `bracket_count_check.log` in the designated working folder. All 15 entries of the submitted `SHA256SUMS` were verified.

The complete author-suite replay **did not complete**. The attempted command reported `nice: setpriority: Operation not permitted`; my copied data directory also retained its read-only permissions, causing `mkdir new` to fail. I stopped that replay and did not bypass the restrictions. Accordingly, the archived totals in Section 9 are not claimed as freshly reproduced in this confirmation review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-056](../papers/subtraction-games-near-odd-multiple-preperiods/paper.md) before its last changes; its line numbers refer to that text. NOTE17 and NOTE18 are earlier notes, which are not included; see [ANS-583](ANS-583-codex-oddband-outer-rows.md) and [ANS-586](ANS-586-codex-oddband-small-a.md). After the report the clarification in Section 8.1 was made, and the status note, Section 12 and `README.md` were changed; these changes were not reviewed. The heading proposed in Section 4 of the report was not taken over. The programs written for the review are not included. The name of an internal folder was replaced in two places, and the word “frozen” was removed in one place; nothing else was changed. SHA-256 of the original report: `5ee0ee2cb8817b25eeb74e157651bb210932374f2d868170519d743eb21f47e1`.
