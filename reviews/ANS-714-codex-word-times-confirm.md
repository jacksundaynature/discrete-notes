**Confirmation review of AMR-2026-082**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of version 1 of [AMR-2026-082](../papers/extremal-word-waiting-times/paper.md) before its last changes; the line numbers and the SHA-256 of `paper.md` refer to that text. The changes made afterwards are listed in Section 8 of the paper; among them are the two changes of wording proposed here and the algebraic argument for the boundary case r = 4. The programs of the reviewer are not included. In this copy the title is added, since the report has none. Nothing else was changed. SHA-256 of the original report: `f5b0c5a633f92b4a58b35b6e0cb2e3edbd6ddd50ab5ebc2e926b573bbe2d8ad5`.

**Verdict: PROVED.** Theorem 4 is correct for every \(r\ge2\), \(N\ge0\) satisfying its stated condition, and every \(0<p<1\). Its value and complete equality classification are valid, including the boundary cases \(r=3\) and \(r=4\). No counterexample was found.

**English and earlier-review attribution: ADEQUATE.** The substantive revisions required by ANS-707 have been made. Blom–Thorburn remains a limitation of the literature assessment; its unread full text prevents a conclusion about overlap with the extremal results.

References below are to the frozen `paper.md` unless another filename is specified. Its SHA-256 is `4797f4dc825b553aeb1798868d2398cb4fbaef08064db74eeda5b657975204a1`. All **13 entries** in `SHA256SUMS` matched.

**NUMERICAL — independent exact counterexample search.**

Before inspecting the supplied programs, I wrote `independent_check.py`. It enumerates words directly, finds borders by literal prefix–suffix comparisons, and evaluates their expectations exactly. For \(p=A/D\), multiplying the expectation by \(A^r(D-A)^N\) makes every border contribution an integer, so extremal comparisons use no floating-point arithmetic.

The following ranges include every word whenever the hypothesis of Theorem 4 holds.

| \(r\) | Range of \(N\) | Admissible \((r,N)\) families | Words checked |
|---:|---:|---:|---:|
| 2 | \(0\)–\(40\) | 41 | 12,341 |
| 3 | \(0\)–\(32\) | 32 | 58,901 |
| 4 | \(0\)–\(24\) | 23 | 118,735 |
| 5 | \(0\)–\(18\) | 15 | 133,721 |
| 6 | \(0\)–\(15\) | 10 | 162,207 |
| 7 | \(0\)–\(12\) | 5 | 61,972 |
| 8 | \(0\)–\(10\) | 4 | 43,616 |
| **Total** | | **130** | **591,493** |

Each word was checked at
\[
p\in\left\{
\frac1{1000},\frac1{100},\frac15,\frac13,\frac12,
\frac23,\frac45,\frac{99}{100},\frac{999}{1000}
\right\}.
\]
All **5,323,437 word/bias evaluations** agreed with the proposed maximum and its complete set of maximizers. The checker also verified the border classification, inequality (4), and the strict comparison \(X(w)<Y\) for words lacking the \(i=1\) border.

To check the expectation calculation independently of the border formula, I constructed first-step equations on proper-prefix states, using literal suffix comparisons for transitions. All **1,530 rational linear systems** agreed with the border sum: every binary word of lengths \(1\)–\(8\), at \(p=1/100,1/2,99/100\).

The critical numerical examples were:

| \(r,N,b\) | Unique maximizing word | Fair-coin maximum |
|---|---|---:|
| \(3,2,1\) | `10101` | 42 |
| \(4,3,1\) | `1010101` | 170 |
| \(4,6,2\) | `1001001001` | 1,170 |

These are finite checks, not the justification for arbitrary real biases.

**PROVED — Section 5, step by step.**

| Location | Verdict | Finding |
|---|---|---|
| Lines 106–110, formula (3) | **PROVED** | The fair-betting argument extends to biased letters and gives the stated reciprocal-probability border sum. |
| Lines 112–113, border classification | **PROVED** | The conditions are necessary and sufficient; each \(i\) determines at most one border. |
| Lines 114–116, covering inequality (4) | **PROVED** | Every relevant window has sum at most \(L_i\); the required number of windows covers all gap coordinates. |
| Lines 118–122, optimization with border \(i=1\) | **PROVED** | Strict monotonicity determines the internal gaps and balancing determines both endpoints. |
| Lines 124–132, strict comparison | **PROVED** | Inequality (5) and its reduction when all exponents are positive are valid. |
| Line 135, \(r\ge5\) | **PROVED** | The hypothesis makes every exponent in (5) positive. |
| Line 136, \(r=4\) | **PROVED** | The exceptional equality case excludes border \(i=3\), as required. |
| Line 137, \(r=3\) | **PROVED** | The only exceptional positive-\(N\) case is \(N=2\); its possible contributions are strictly below \(Y\). |

Here are details for the steps most susceptible to boundary errors.

For a border containing \(r-i\) ones, matching the first one in its prefix copy with the \((i+1)\)-st one of the word gives
\[
L_i=g_1+\cdots+g_i.
\]
Equality of the two copies is equivalent to
\[
g_\ell=g_{\ell+i}\quad(1\le\ell\le r-1-i),
\qquad a\le g_i,\qquad c\le g_{r-i}.
\]
Thus internal windows of \(i\) gap coordinates have sum \(L_i\), and endpoint windows have sum at most \(L_i\). Covering the \(r+1\) coordinates with \(\lceil(r+1)/i\rceil\) such windows proves (4).

If \(i=1\) exists, all internal gaps equal \(g\), and \(g\ge b\). The one-containing-border contributions strictly decrease with \(g\), while the largest possible \(\min(a,c)\) does not increase. Consequently equality requires
\[
g=b,\qquad
\{a,c\}=\left\{
\left\lfloor\frac{N-(r-1)b}{2}\right\rfloor,
\left\lceil\frac{N-(r-1)b}{2}\right\rceil
\right\}.
\]
These choices are feasible because
\[
0\le N-(r-1)b\le2b.
\]
This establishes both the claimed value and uniqueness up to reversal within this class.

For words without \(i=1\), put \(u=\min(a,c)\). The zero-only borders contribute, after division by \(Y\),
\[
p^{r-2}q^{N-b-u}(1-q^u)
<
p^{r-2}q^{\lceil N/2\rceil-b}.
\]
This justifies the strict inequality in (5), including when \(u=0\).

If every exponent in (5) is at least one, its right-hand side is at most
\[
p+p^{r-2}(1-2p).
\]
For \(p\ge1/2\) this is at most \(p<1\); for \(p<1/2\), it is at most \(2p(1-p)<1\). The remaining task is exactly the exceptional-exponent analysis below.

**PROVED — the \(r=4\) boundary.**

Suppose border \(i=2\) exists and \(L_2=b\). The hypothesis and (4) force \(N=3b\). Write
\[
g_1=g_3=x,\qquad g_2=y.
\]
Then
\[
x+y=b,\qquad a,c\le y,
\]
and
\[
3b=N=a+c+2x+y.
\]
Substituting \(b=x+y\) gives
\[
a+c=x+2y.
\]
Since \(a+c\le2y\), necessarily
\[
x=0,\qquad a=c=y=b.
\]
Border \(i=3\) would require \(a\le g_3=0\), impossible because \(b\ge1\). Therefore (5) is bounded above by
\[
p+p^2q<1,
\]
using
\[
1-p-p^2q=q(1-p^2)>0.
\]

This supplies an explicit algebraic justification for the compressed covering argument in line 136. Moreover, \(b=\lceil3b/5\rceil\) forces \(b=1\) or \(2\), so its only positive-\(N\) instances are \(N=3,6\).

**PROVED — the \(r=3\) boundary.**

The only positive-\(N\) exception to the positive-exponent argument is \(N=2b\). Since \(b=\lceil N/4\rceil\), this forces \(b=1,N=2\).

There is at most one one-containing proper border, namely \(i=2\). Its contribution is either
\[
\frac1{pq}\quad\text{or}\quad\frac1p.
\]
Both are strictly below \(Y=1/(p^2q)\).

A zero-only border requires \(a=c=1\), producing the single word `01110`. Its internal gaps vanish, so it has no \(i=2\) border, and its excess is
\[
X=\frac1q<\frac1{p^2q}=Y.
\]
Thus the potentially troublesome contributions cannot coexist. The strict comparison is complete.

For \(N=0\), there is only \(1^r\), and the theorem gives its usual run expectation. The condition statements in line 33 are also correct.

**ADEQUATE — English statements and review provenance.**

I found no substantive mathematical overstatement or incorrect allocation of the earlier reviews.

- The abstract’s claim for every \(s\ge2\) is now supported by the complete lower-bound argument in lines 101–102.
- Lines 23 and 99 correctly specify the asymptotic regime for the sharp coefficient \(1\).
- Line 5 accurately limits ANS-707 to the working note and identifies the additional lower-bound proof supplied there. It does not claim that ANS-707 reviewed the new \(r\ge3\) theorem.
- The attribution of the two-one theorem and the square counterexample to ANS-705 is accurate.
- Observation 5 and the statements outside Theorem 4’s hypothesis remain explicitly finite computations.
- The precise computational dependency of Theorem 2 is disclosed in line 151.

Two small wording improvements are advisable:

1. In line 114, replace “Any \(i\) consecutive ones among the \(g\)” with “Any \(i\) consecutive internal gap coordinates.” This avoids confusion with binary ones.
2. In the abstract, explicitly say \(r\ge2\), matching Theorem 4.

After incorporating this confirmation, the “not reviewed” entries in line 5 and `README.md:12` can be updated to cite it. The AI-only and no-human-check qualifications should remain.

**ADEQUATE — required revisions from ANS-707.**

| Earlier requirement | Frozen manuscript |
|---|---|
| Identify the pair theorem’s computational base case precisely | Implemented at lines 83 and 151 |
| Include self-overlaps in Proposition 1 | Implemented at line 15 |
| Credit Móri for the universal lower bound | Implemented at line 160 |
| State the asymptotic regime for coefficient \(1\) | Implemented at lines 23 and 99 |
| Supply a proof for uniform order over every \(s\ge2\) | Implemented at lines 101–102, with correct credit |
| Preserve the unresolved Blom–Thorburn limitation | Implemented at line 163 |
| Make the two auxiliary checkers fail on disagreement | Implemented in `check_cases.py:41` and `triples.py:14` |

I reran all five supplied programs through `run_all.sh`, directing outputs into the working folder. The command exited **0**, reported `ALL OK`, and all five outputs matched their frozen counterparts byte for byte. In particular, `weight_cases.py` reported **zero failures**, including its two critical \(r=4,N=3b\) words.

**ADEQUATE — literature corrections; full-text priority assessment unresolved.**

The source checks were conducted on **2026-12-26 JST**, between clock readings **09:27:33** and **09:30:36** obtained using `TZ=Asia/Tokyo date`. I used title/author searches for the cited works and targeted Blom–Thorburn searches with “maximal waiting,” “extremal,” “two patterns maximum,” and “fixed weight waiting.” No MathOverflow source was accessed.

Móri’s **Lemma 2** explicitly gives the linear system, and **Lemma 5(a)** contains \(q^k/s\le\mathbb ET_S\). Taking its overlap parameter \(\delta=1\) makes its hypotheses applicable to every set here. Line 160 correctly acknowledges this. The equality characterization is not stated in that lemma. Móri also explicitly credits Li for Lemma 2, so adding a complete Li (1980) reference would improve the bibliography. [Móri (1990), full text](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/45752F53CA7AEFFC7E52A51FF3F29B8C/S0008414X00005678a.pdf/more_on_the_waiting_time_till_each_of_some_given_patterns_occurs_as_a_run.pdf#page=1)

Chee–Kiah–Purkayastha–Wang, **Section IV-C**, attributes the first-match distribution, expectation and variance for cross-bifix-free codes to Bajić and collaborators. The manuscript’s expressly secondary attribution at line 161 is appropriate. I did not read the original Bajić papers. [Chee et al., Section IV-C](https://web.spms.ntu.edu.sg/~ccrg/documents/crossbifixfree.pdf#page=5)

Khovanova–Li’s **Proposition 6.2** gives the claimed complementary-pair special case under the binary letter-swap action. Line 162 accurately distinguishes this from optimization over arbitrary pairs. [Khovanova–Li, Proposition 6.2](https://arxiv.org/pdf/2009.06080#page=20)

For **Blom and Thorburn**, the verified bibliographic details are:

Gunnar Blom and Daniel Thorburn, *How many random digits are required until given sequences are obtained?*, **Journal of Applied Probability 19**(3) (1982), 518–531, DOI **10.2307/3213511**.

The publisher’s abstract explicitly covers the mean time until the first of several prescribed sequences occurs, together with broader collection rules. Thus the general first-of-several expectation problem is unquestionably prior work. The accessible publisher page provides the abstract and references but requires access for the full article; I did not obtain or read that full text. [Publisher’s abstract and bibliographic record](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/how-many-random-digits-are-required-until-given-sequences-are-obtained/D8C1F08601B728936B89D3D0C8063477)

**Recollection:** I have no reliable recollection of a specific extremal-pair or prescribed-weight classification in that paper. That absence of recollection is not evidence that it contains none.

Accordingly, line 163’s limitation and the manuscript’s refusal to claim novelty are appropriate. The grouped citation at line 159 should be understood as background attribution, not certification that every displayed identity was checked in every listed source.

**Verification scope and retained artifacts.**

The new checker, its complete output and structured results remain as `independent_check.py`, `independent_check.log`, and `independent_results.json`. Its measured peak RSS was **11,599,872 bytes**. Computation was sequential; no `nice` or Lean was used.

I read the manuscript before constructing the checker, but inspected the supplied programs only after the independent computation finished. The computation therefore uses an independent implementation; this was not a blind review. The outstanding limitation is the full-text literature comparison with Blom–Thorburn, not a gap in Theorem 4’s proof.
