# Referee report: extremal waiting times for sets of words

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`), from which Sections 2 to 4 of [AMR-2026-082](../papers/extremal-word-waiting-times/paper.md) are made; the note is not included, and the line numbers and its SHA-256 refer to it. Observation 4 of the note is Observation 5 of the paper. The revisions asked for in Section 7 of the report were made, and inequality (2) of the report is the lower bound (2.1) of the paper, with the proof given here. The programs of the reviewer are not included. Nothing else was changed. SHA-256 of the original report: `f0b9ecaedb44c1cfc972b74ad216c6b427241a2dbd4924de7577756a8b76eb51`.

**Verdict:** Theorem 2, including its four equality families and the count \(3q(q-1)\), is **PROVED**, with a correctly disclosed computational base case. Proposition 1 and both upper bounds in Theorem 3 are **PROVED**. The asymptotic constant \(1\) along the sizes \(s_j\) is also **PROVED**. The literature section **NEEDS FIX**: Móri (1990) explicitly contains the underlying linear system and the lower bound.

No counterexample to these mathematical statements was found.

All line references below refer to the frozen `NOTE.md`, unless another filename is specified. Its SHA-256 is
`40a50d178f2ed0b233cd63c57ebd00556889a723e2bdce3e4e667e73fbf52918`.
All eight entries in `SHA256SUMS` matched.

## 1. Counterexample search and computational verification

**NUMERICAL — exact arithmetic.** I first wrote a first-step solver from the stopping-time definition, without importing the supplied programs or using the correlation formula. Its states are the proper prefixes of the target words. A transition either completes a target or moves to the longest suffix that is a proper target prefix. The equations are
\[
q e_x-\sum_{\substack{a\in\mathcal A\\\text{nonabsorbing transition}}}
e_{\delta(x,a)}=q.
\]
They were solved using rational arithmetic.

The independent checks gave the following results.

| Check | Range | Result |
|---|---|---|
| Pair upper bound and exact equality list | \(q=2,\ 2\le k\le6\); \(q=3,\ 2\le k\le3\); \(q=4,\ k=2\) | All 3,173 pairs passed |
| Proposition 1, including its equality characterization, and the first upper bound of Theorem 3 | Every nonempty set for \((q,k)=(2,2),(2,3),(3,2)\) | All 781 sets passed |
| Same general-set checks | 100 sampled sets for \((2,4)\), 50 for \((2,5)\), 50 for \((3,3)\), seed 707 | All 200 passed |
| Run-set cardinality and waiting-time estimates | \(q=2,\ 2\le k\le7\); \(q=3,\ 2\le k\le5\); every \(1\le j\le\lfloor k/2\rfloor\) | All 18 cases passed |

After this first-step search, I wrote a separate integer checker for the pair formula. It checked **250,106 pairs**, covering all the pair ranges advertised in line 82:
\[
\begin{array}{c|c}
q&k\\ \hline
2&2,\ldots,9\\
3&2,\ldots,5\\
4&2,\ldots,4\\
5&2,3.
\end{array}
\]
Every pair satisfied the bound, and the equality sets were exactly the four stated families.

I also reran `check.py`, `check_cases.py`, and `triples.py`. Each output was byte-for-byte identical to its frozen `.out` file. Thus the reported 29 PASS results, zero intermediate-check failures, and the triple tables were reproduced.

The independent programs and results are retained as `independent_check.py`, `independent_results.json`, `extended_checks.py`, and `extended_results.json`. Computation was sequential. The supplied-program rerun process recorded a peak RSS of 14,090,240 bytes.

## 2. Linear system and Proposition 1

### Linear system: **PROVED**

Lines 20–25 correctly define
\[
C(u,v)=u*v
=\sum_{m=1}^k q^m
\mathbf1\{\operatorname{suffix}_m(u)=\operatorname{prefix}_m(v)\}
\]
and establish
\[
\sum_{u\in S}p_uC(u,v)=\mathbb E T_S.
\tag{1}
\]

The stopping argument is valid. In particular,
\[
\Pr(T_S>nk)\le(1-sq^{-k})^n,
\]
by inspecting disjoint blocks, so \(T_S\) is integrable. Before stopping, the active capital of gamblers targeting \(v\) is bounded by \(R_k\); at stopping with \(u\), it is \(C(u,v)\). Stopping at \(T_S\wedge n\) and then taking limits justifies (1).

### Proposition 1: **PROVED**

The argument in line 27 is complete:
\[
s\mathbb E T_S
=\sum_{u\in S}p_u\sum_{v\in S}C(u,v)
\ge q^k.
\]
Moreover,
\[
p_u\ge\Pr((X_1,\ldots,X_k)=u)=q^{-k}>0.
\]
Consequently equality holds precisely when every row sum is \(q^k\). Since the diagonal already contributes \(q^k\), this means
\[
C(u,u)=q^k,\qquad C(u,v)=0\quad(u\ne v).
\]
Equivalently,
\[
\operatorname{suffix}_m(u)\ne\operatorname{prefix}_m(v)
\quad
(u,v\in S,\ 1\le m<k).
\]

The definition must include **self-overlaps**, as the proof does. With that convention, “non-overlapping” and “cross-bifix-free” are appropriate.

This determines the minimum whenever a cross-bifix-free set of the prescribed size exists. It does not determine the minimum for the remaining sizes; lines 89–90 correctly leave that problem open.

## 3. Theorem 2: pairs

### Reduction: **PROVED**

Lines 31–37 are correct. Writing
\[
\alpha=C(A,A),\quad \gamma=C(B,B),\quad
b=C(A,B),\quad d=C(B,A),
\]
equation (1) gives
\[
\mathbb E T_{\{A,B\}}
=\frac{\alpha\gamma-bd}{\alpha+\gamma-b-d}.
\]
The denominator is positive because
\[
\alpha,\gamma\ge q^k,\qquad b,d<q^k.
\]

For \(a'=R-\alpha\), \(c'=R-\gamma\), the expansion
\[
(\alpha+\gamma-b-d)(R-2\mathbb E T)
=
R(a'+c'-b-d)-2a'c'+2bd
=:F
\]
is correct. On the stated box, its derivatives have the claimed signs:
\[
\partial_{a'}F,\partial_{c'}F>0,\qquad
\partial_bF,\partial_dF<0,
\]
since \(R>2\rho\).

### Case-by-case verdicts

| Location | Verdict | Verification |
|---|---|---|
| Case 1, lines 41–43 | **PROVED** | For a constant word, the cross-overlaps are exactly the leading and trailing runs of its letter in the other word. The exceptional end-run cases give \(F=0\); all remaining cases give \(F>0\). |
| Case 2, line 47 | **PROVED** | Mutual overlaps of length \(k-1\) force period two. Distinctness forces two different letters, giving the two alternating words. Their correlation sums give \(\mathbb E T=R/2\). |
| Case 3, line 49 | **PROVED** | Substituting \(a',c'\ge t\), \(x=t-b>0\), \(y=t-d>0\) yields \((R-2t)(x+y)+2xy>0\). |
| Case 4a, line 53 | **PROVED** | Both words are unbordered, \(a'=c'=b=\rho\), and \(d\le q\). The excluded reverse overlap prevents \(d=\rho\). |
| Case 4b, lines 55–61, \(q\ge3\) | **PROVED** | The bounds on \(u\) and \(D\) make the right side of (2) strictly positive. |
| Case 4b, lines 62–66, \(q=2,\ k\ge6\) | **PROVED** | Both period subcases and their numerical inequalities are valid. |
| Equality classification and count, line 68 | **PROVED** | All cases outside the four listed families are strict. The four families are disjoint and have the stated total size. |

The more delicate points are as follows.

**Case 1, binary alphabet.** With \(X=2^i\), \(Y=2^j\), the constraints
\[
XY\le t,\qquad 1\le X,Y\le t/2
\]
give \(b+d<t\) if one variable is \(1\). Otherwise,
\[
b+d=2X+2Y-4
\le2X+\frac{2t}{X}-4\le t,
\]
because the convex expression takes its maximum on \([2,t/2]\) at an endpoint. Since \(bd>0\), \(F>0\).

**Case 4b, non-period-two core.** The composition of an \(AB\) overlap of length \(k-1\) and a \(BA\) overlap of length \(k-2\) gives a border of \(A\) of length \(k-3\), hence period three. The word \(V\) in line 65 inherits period three. A border of \(V\) of length \(k-4\) would give period two as well; Fine–Wilf applies because \(|V|\ge4\). This would make \(V\), and then \(A\), constant. Thus the exclusions used to obtain
\[
d\le 2^{k-2}+R_{k-5}
\]
are justified.

**Case 4b, period-two binary core.** A nonconstant period-two binary word alternates. If \(A\) fails to alternate, its initial repeated pair can occur in \(B\) only at the end, giving reverse-overlap length at most two. If \(A\) alternates, the repeated pair at the end of \(B\) gives reverse-overlap length at most one. Therefore \(d\le6\), as claimed.

### Computational base case: **ADEQUATE**

Line 14 says “for \(q=2,k\le5\) by enumeration,” and line 62 identifies where enumeration is used. This is accurate, although it can be made more precise:

> The proof uses exhaustive computation only in Case 4b for \(q=2\) and \(3\le k\le5\); the other cases are proved analytically.

There is no nonconstant core in Case 4b when \(k=2\).

My first-step solver independently checked all 650 binary unordered pairs with \(2\le k\le5\). For the oriented Case 4b pairs specifically, it obtained:

| \(k\) | Number of pairs | Minimum \(R_k/2-\mathbb E T\) |
|---:|---:|---:|
| 2 | 0 | — |
| 3 | 6 | \(1\) |
| 4 | 22 | \(9/5\) |
| 5 | 54 | \(11/2\) |

Thus the required finite check establishes strictness, including the absence of additional equality cases.

### Four equality families and their count: **PROVED**

Their respective numbers of unordered sets are
\[
\binom q2,\qquad q(q-1),\qquad q(q-1),\qquad\binom q2.
\]
The first family contains two constant words; each middle family contains exactly one constant word; the last contains no constant word. The two middle families cannot coincide for \(k\ge2\). Hence the total is
\[
3q(q-1).
\]

The theorem is therefore established for every stated \(q,k\), with finite computation used only at the disclosed base cases.

## 4. Theorem 3

### Both upper bounds: **PROVED**

Line 72 is correct. Averaging (1) over targets gives
\[
\mathbb E T_S
=\frac1s\sum_u p_u\sum_v C(u,v)
\le\frac1s\max_u\sum_v C(u,v).
\]
For any fixed suffix of length \(m\), at most
\[
\min(s,q^{k-m})
\]
members of \(S\) can have that prefix. Therefore
\[
\mathbb E T_S
\le\frac1s\sum_{m=1}^k\min(sq^m,q^k).
\]

Put \(L=\log_qs\). After normalization, the sum is
\[
\sum_{i=0}^{k-1}\min(1,sq^{-i}).
\]
The indices \(i<L\) contribute at most \(\lceil L\rceil\), and the remaining geometric tail contributes at most \(q/(q-1)\). Thus
\[
\mathbb E T_S
\le\frac{q^k}{s}
\left(\lceil\log_qs\rceil+\frac q{q-1}\right).
\]
This also covers \(s=1\) and \(s=q^k\).

### Run-set construction and constant \(1\): **PROVED**

Lines 74–78 are correct for
\[
1\le j\le\lfloor k/2\rfloor.
\]
Write \(r=k-j\). Classify a word by the earliest occurrence of \(0^r\). If it starts at position one, there are \(q^j\) words. At any of the other \(j\) starting positions, the preceding letter must be nonzero, giving \((q-1)q^{j-1}\) words. Because \(r\ge j\), this excludes every earlier possible occurrence. Hence
\[
s_j=q^j+j(q-1)q^{j-1}.
\]

Every appearance of a member of \(S_j\) entails an appearance of \(0^r\), so
\[
\mathbb E T_{S_j}\ge R_r.
\]
This gives exactly line 76:
\[
\frac{s_j}{q^k}\mathbb E T_{S_j}
\ge
\left(j+\frac q{q-1}\right)(1-q^{-r}).
\]

Define
\[
M_{q,k}(s)=\max_{|S|=s}\mathbb E T_S.
\]
For fixed \(q\), \(j\to\infty\), and any \(k\ge2j\),
\[
\log_qs_j=j+O(\log j).
\]
Combining the construction and upper bound yields
\[
\frac{s_j}{q^k}M_{q,k}(s_j)
=\log_qs_j+O(\log j),
\]
and therefore
\[
M_{q,k}(s_j)
=(1+o(1))\frac{q^k}{s_j}\log_qs_j.
\]
The same asymptotic holds for the particular \(S_j\), not merely for the maximum.

Thus **the leading coefficient \(1\) is sharp along these sizes**. This is an asymptotic statement; it does not assert exact finite equality with \((q^k/s)\log_qs\).

### Interpolation and scope: **ADEQUATE with clarification**

The last sentence of line 78 is valid between consecutive available sizes. Indeed,
\[
\frac{s_{j+1}}{s_j}
=q\,\frac{q+(j+1)(q-1)}{q+j(q-1)},
\]
which is bounded for fixed \(q\). Taking an \(s\)-element subset of the larger run set can only increase its waiting time.

However, the construction as written covers only
\[
1\le j\le\lfloor k/2\rfloor.
\]
Its interpolation argument does not cover every size up to \(q^k\).

Accordingly:

- “The order is attained,” meaning along the displayed sizes, is **PROVED**.
- A claim of the same order uniformly over **every** \(2\le s\le q^k\) has a **GAP in the supplied argument**.
- The logarithmic order statement should exclude \(s=1\), or use \(1+\log_qs\).

A precise replacement for the sharpness clause is:

> For fixed \(q\), the upper bound has asymptotically sharp leading coefficient \(1\) along \(s=s_j\), uniformly for \(k\ge2j\) as \(j\to\infty\).

### A repair if a uniform order statement is intended

**PROVED — additional argument.** For every \(q\ge2\), \(k\ge2\), and \(2\le s\le q^k\),
\[
M_{q,k}(s)\ge
\frac1{8q}\frac{q^k}{s}\log_qs.
\tag{2}
\]
Together with the upper bound, this establishes the order uniformly in \(k,s\) for each fixed \(q\).

Here is a complete proof. Set \(p=s/q^k\) and \(L=\log_qs\). If \(p\ge1/4\), the deterministic bound \(T_S\ge k\ge L\) implies (2).

Suppose \(p<1/4\). Let \(A_r\) be the set of length-\(k\) words containing \(0^r\), with \(A_0\) the entire word space. Choose the largest \(r\) such that \(|A_r|\ge s\). Since \(s\ge2\), \(r\le k-1\). Put \(j=k-r\). Then
\[
\Pr(T_{0^{r+1}}\le k)<p.
\]

Let \(X\) count occurrences of \(0^{r+1}\) among its \(j\) possible starting positions. Its mean is
\[
\mu=jq^{-(r+1)}.
\]
Summing overlapping pairs and bounding the remaining pairs independently gives
\[
\mathbb E X^2
\le\mu^2+\mu\left(1+\frac2{q-1}\right)
\le\mu^2+3\mu.
\]
Cauchy–Schwarz therefore gives
\[
p>\Pr(X>0)\ge\frac{\mu}{\mu+3},
\qquad\text{so}\qquad \mu<4p.
\]

If \(r\ge1\), any \(s\)-element subset of \(A_r\) has expected waiting time at least \(q^r\). Also, the union bound gives
\[
s\le(j+1)q^j,\qquad L\le j+\log_q(j+1)\le2j.
\]
Consequently
\[
M_{q,k}(s)\ge q^r>\frac{j}{4qp}\ge\frac{L}{8qp},
\]
which is (2).

If \(r=0\), the same calculation gives \(k/q<4p\), and hence
\[
\frac{L}{8qp}\le\frac{k}{8qp}<\frac12.
\]
The deterministic bound \(T_S\ge k\) again suffices.

This repair proves a uniform order statement; it does not extend the sharp coefficient \(1\) to all size sequences.

## 5. Computational presentation

**ADEQUATE.** Lines 82–85 accurately describe the principal tested ranges. Observation 4 is correctly identified as numerical in the listed ranges and conjectural in general. Reproducing `triples.py` does not turn that conjecture into a general theorem.

Two small automation fixes are advisable:

- `check_cases.py`, line 41, prints its failure total but does not return a failing exit status.
- `triples.py`, line 12, prints `DIFF` on disagreement but likewise does not fail the process.

These do not invalidate the supplied outputs, which were reproduced and inspected. They should be fixed before treating exit status alone as verification.

## 6. Prior work

The literature search was conducted on **2026-12-26**; the final verification record was read at **09:23:59 JST**. Search terms included the author/title combinations for Móri and Blom–Thorburn, “expected waiting time” with “two patterns” and “maximum,” “sets of words,” and cross-bifix-free waiting times. I inspected the accessible passages identified below. These findings are source-based, rather than recollections.

### Móri (1990): **NEEDS FIX in the bibliography**

Móri’s *More on the Waiting Time Till Each of Some Given Patterns Occurs as a Run*, Canadian Journal of Mathematics **42** (1990), 915–932, contains the same leading-number linear system in **Lemma 2, p. 919**. **Lemma 5(a), pp. 921–922**, explicitly includes
\[
q^k/s\le\mathbb E T_S.
\]
Its overlap hypotheses can always be satisfied by choosing \(\delta=1\), so this supplies the universal lower bound. The equality characterization is not stated in those passages. The paper’s main results concern cover times, \(\max_{w\in S}T_w\); I did not find the present pair optimization or logarithmic sharpness construction in it. [Móri (1990), full text](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/45752F53CA7AEFFC7E52A51FF3F29B8C/S0008414X00005678a.pdf/more_on_the_waiting_time_till_each_of_some_given_patterns_occurs_as_a_run.pdf)

Thus line 97 should be updated: the inequality is explicitly available in prior literature.

### Blom–Thorburn (1982): **full-text assessment unresolved**

The paper is Gunnar Blom and Daniel Thorburn, *How many random digits are required until given sequences are obtained?*, Journal of Applied Probability **19**(3) (1982), 518–531, DOI **10.2307/3213511**.

Its abstract explicitly covers the expected time until one of several prescribed sequences appears, as well as more general collection rules. This confirms that the general expectation problem is classical. I could verify the abstract, but could not obtain usable full text through the sources accessed. I therefore cannot certify whether it contains any of the present extremal results. [Accessible abstract](https://www.researchgate.net/publication/265325939_How_many_random_digits_are_required_until_given_sequences_are_obtained)

### Cross-bifix-free waiting times: **known**

Chee–Kiah–Purkayastha–Wang, Section IV-C, explicitly attributes the first-match distribution, expectation, and variance for cross-bifix-free codes to Bajić and collaborators. Its references identify the 2003 and 2004 papers. This supports the note’s attribution of the cross-bifix-free waiting-time value. I read this passage directly; I did not read the original Bajić papers. [Chee et al., Section IV-C and references](https://ymchee66.github.io/home/PDF/crossbifixjournal.pdf)

### Khovanova–Li: **relevant special cases**

Proposition 6.2 gives the maximal expected waiting time among patterns arising from a fixed alphabet group action. For the binary letter-swap action, it yields the upper bound \(R_k/2\) for complementary pairs. The paper also treats the alternating orbit. This is relevant prior coverage of a restricted class of pairs. It does not establish the optimization over arbitrary pairs or the complete four-family equality classification. The note’s distinction is appropriate, but “not arbitrary pairs” is clearer than a broad suggestion that pairs are absent. [Khovanova–Li, Section 6](https://arxiv.org/pdf/2009.06080)

### Novelty assessment: **not established**

The sources inspected establish that the linear system, the lower bound, and cross-bifix-free waiting-time results are prior work. I found no source establishing the complete pair theorem or the displayed logarithmic sharpness construction. That unsuccessful search does **not** certify novelty, particularly while Blom–Thorburn and other classical sources remain unread.

The “no novelty is claimed” statement in line 3 is **ADEQUATE** and should remain.

## 7. Required revisions

1. **Retain Theorem 2.** Its proof and equality classification are valid. Describe its computational dependency precisely as binary Case 4b with \(3\le k\le5\).
2. **Retain Proposition 1**, defining cross-bifix-freeness to include self-overlaps, and add the Móri citation.
3. **Retain Theorem 3’s upper bounds and subsequence sharpness.** Explicitly state the asymptotic regime for coefficient \(1\).
4. If uniform order over every size is intended, add an argument such as (2). Otherwise restrict the sharpness wording to the proved sizes and interpolation range.
5. Update the literature section and retain the unresolved full-text limitation for Blom–Thorburn.
6. Make the two auxiliary verification programs return nonzero status on failure.
