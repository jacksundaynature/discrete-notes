**Overall verdict: PROVED.** Theorem R follows from the hand argument and the certified finite inequalities in `finite.py`. I found no mathematical gap in the redistribution argument, Lemma 3, Lemma 5, or either concluding case split.

There is one harmless reference error: `NOTE.md`, line 12, says that “Lemma 2” fails for unequal parts. The scalar Lemma 2 remains valid under its stated hypotheses. The redistribution estimates fail when extended to unequal parts; an exact counterexample is given below.

All line references below refer to the submitted files.

| Claim or step | Verdict | Finding |
|---|---|---|
| Stage decomposition and identity (1), `NOTE.md:17–25` | **CORRECT** | All \(N\) stages are accounted for, including the transitions between cores. |
| Properties of \(G,P,E\) and Lemma 1, lines 27–35 | **CORRECT** | The analytic argument covers \(y\ge4\); the certified boxes cover \(1\le y\le4\). |
| Payment cancellation and payment bounds, lines 39–45 | **CORRECT** | Every transfer occurs once with each sign. The outgoing bound and Jensen bound have the required directions. |
| Lemma 2, lines 47–48 | **CORRECT** | Including the \(q=0\) case, interpreted separately. |
| Lemma 3(a), lines 50–54 | **CORRECT** | Both the stage cost and outgoing payments vanish under its hypotheses. |
| Lemma 3(b), lines 55–61 | **CORRECT** | All three asserted monotonicities hold. |
| Lemma 3(c), lines 62–67 | **CORRECT** | Both derivative comparisons with \(P\) are valid. |
| Lemma 4, lines 69–72 | **CORRECT** | The shifted finite sums and the separate treatment of \(w\le1\) are valid. |
| Lemma 5, lines 74–77 | **CORRECT** | The latest witness time gives one prefix containing the entire selected set on that side. |
| Summation for \(w>1\), lines 81–88 | **CORRECT** | The interpolation errors are absorbed by the stated \(\delta\). |
| Summation for \(w\le1\), lines 90–98 | **CORRECT** | The selection of two cores covers every possibility and reserves enough interpolation error. |
| Inequality (4), lines 102–105 | **CORRECT** | The weighted AM–GM and logarithmic estimates have the required directions. |
| Coverage of (A) and (B), lines 107–114 | **CORRECT** | The analytic regions and finite regions exhaust the parameters. |
| Reference to failure of “Lemma 2” for \(a\ne b\), line 12 | **WRONG literally** | Replace this reference by “the redistribution estimates used in Lemma 3.” This does not affect Theorem R. |

**The rate decomposition and redistribution are sound.** Directly from the graph definition,
\[
\rho_k
=
c_k\!\!\sum_{\substack{i\le k\\i\text{ on the same side as }k}}\frac1{d_i}
+
g_k\!\!\sum_{\substack{i<k\\i\text{ on the opposite side}}}\frac1{d_i}.
\]
During the filling of core \(k\)'s leaves, occupied leaves contribute nothing to the outward rate, so the rate is
\[
\rho_k+\frac r{d_k}=\frac{r+\kappa_k}{d_k}.
\]
Thus the expression for \(C\) in line 25 is correct. The reduction from \(C\le G(j)\) to (II) also follows directly: for any \(j\) stages \(\mathcal J\),
\[
\sum_{t\in\mathcal J}\log\frac{x}{A_t}
\le \sum_t\log^+\frac{x}{A_t}
\le j\log j-\log j!.
\]

Transfers are made only between cores preceding \(m\), and \(m\) neither pays nor receives. Consequently,
\[
\sum_{k<m}p_k=\sum_{k<m}R_k,
\]
which proves identity (2) exactly.

For a fixed paying core \(i\), the later opposite-side recipients have distinct values of \(g_k\) in
\(\{1,\ldots,c_i-1\}\). The last opposite-side core is excluded from receiving. This proves
\[
p_i\le G_{c_i-1}(y_i/\lambda).
\]
For a receiving core, multiplication of the displayed rate formula by \(d_k\) gives
\[
\kappa_k\ge c_k+\tau,
\qquad
\tau=\sum_i\frac{g_k y_k}{y_i}.
\]
The function
\[
\theta\longmapsto\log^+\frac{y_k}{\lambda\theta}
\]
is convex on \((0,\infty)\), so Jensen gives precisely the lower bound in line 45.

**The monotonicity in Lemma 3(b) is valid.** Write \(h(t)=\log^+t\). For \(0<A\le B\),
\[
h(y/A)-h(y/B)
=
\begin{cases}
0,&y\le A,\\
\log(y/A),&A<y\le B,\\
\log(B/A),&y>B.
\end{cases}
\]
It is nondecreasing in \(y\). This establishes the first asserted monotonicity in line 61, term by term.

For fixed \(w>1\), each term
\[
h(w\zeta/r)-h(\zeta/r)
\]
is likewise nondecreasing in \(\zeta\), establishing the second monotonicity. The third term,
\(q\,h(q\zeta/\tau)\), is nondecreasing as well. At \(\zeta=1\), the required inequality reduces exactly to Lemma 2. When \(q=0\), the receipt term is zero and should be handled without writing an undefined \(0/0\).

The inactive case in lines 55–57 uses the same elementary monotonicity correctly. The case \(w\le1\) follows by splitting \(G(y)\) at \(r=c\) and discarding the nonnegative receipt.

**The comparisons in Lemma 3(c) are also valid.** Here \(c=0\), so there are no outgoing payments and the rate formula gives \(\kappa_k=\tau\).

For \(w\le1\), the argument gives
\[
net_k
\le G(y)-s\log s-(s-1)\log(y/\tau)
\le G(y)-s\log s.
\]
Since \(s\ge2\), this absorbs the interpolation error when \(y\ge1\); when \(y<1\), the net contribution is negative.

For \(w>1\) and \(\tau<w\), the function \(f\) in line 64 satisfies \(f(w)\le0\). Away from its breakpoints,
\[
f'(y)=\frac{\lceil y-\tau\rceil-s}{y}
\le1-\frac1y
\le1-\frac1{2\lfloor y\rfloor}
\le P'(y).
\]
The functions are continuous, so integrating the almost-everywhere inequality is legitimate.

For \(w\le\tau<y\), the decreasing-summand integral estimate gives
\[
f(y)\le y-\tau-(\tau+1)\log(y/\tau).
\]
This upper bound vanishes at \(y=\tau\), and its derivative is
\[
1-\frac{\tau+1}{y}\le1-\frac2y\le P'(y).
\]
Thus both branches prove the asserted bound.

**Lemma 5’s “latest time” argument works.** It is important to choose the latest *witness time*, rather than merely the latest core belonging to \(I\).

For each \(k\in I\), choose a witness:

- If \(c_k\ge1\) and \(\rho_k<x\), use time \(k\).
- If \(k\) makes a positive payment, use the time of one corresponding recipient.

At the first kind of witness,
\[
\sum_{\substack{i\le k\\i\text{ on the selected side}}}\frac1{y_i}
<\frac1{c_k}\le1.
\]
At the second kind, the recipient has \(g\ge1\), and
\[
\sum_{\substack{i<k'\\i\text{ on the paying side}}}\frac1{y_i}
<\frac1g\le1.
\]

Take the latest of these witnesses for one fixed side. Every member of \(I\) on that side has already been occupied at that time. Its reciprocal sum is bounded by the corresponding prefix sum, proving
\[
\sum_{k\in I}\frac1{y_k}<1.
\]
This includes all positively paying cores on that side and any eligible \(z\). Therefore the total \(E\)-error on either side is strictly less than \(1/8\).

**Both summation arguments close.** For \(w>1\), the two sides together contribute interpolation error less than \(1/4\). When \(s=2\), only two cores remain after excluding \(z,m\), and their combined error is less than \(2(0.06)=3/25\). These are exactly the reserves supplied by (A). Convexity then allows each increment \(y_k-w\) to be added at the current argument, which remains at least \(w\). Unused increments are nonnegative, so identity (1) gives the final comparison with \(P(j)\).

For \(w\le1\), let \(r=|Q|\). The cases \(r=0,1\) are valid as written. For \(r\ge2\),
\[
j\ge\sum_{k\in Q}y_k-(r-2)w-x
\ge\sum_{k\in Q}y_k-(r-2)-\frac12.
\]

The two-core selection in lines 95–97 is exhaustive:

- If \(m\in Q\) and \(I\cap Q\ne\varnothing\), select one \(I\)-core and \(m\).
- If \(m\in Q\) and \(I\cap Q=\varnothing\), every other member of \(Q\) lies in \(T\).
- If \(m\notin Q\), select two \(I\)-cores when available; otherwise select every available \(I\)-core and complete the pair from \(T\).

In the first case, the remaining error is at most
\((2-1/y_u)/8\). With two selected \(I\)-cores, it is at most
\((2-1/y_u-1/y_v)/8\), which is smaller. In the other cases no \(I\)-error remains. Thus (B) always supplies enough reserve. The repeated use of
\[
P(X)+P(y)\le P(X+y-1),\qquad X,y\ge1,
\]
is justified by convexity and \(P(1)=0\).

**The case split proving (A) is complete.** First separate \(b=0\). For \(b\ge1\):

1. If \(s\ge3\) and \(x\le2/5\), inequality (4) handles \(M\ge3\), and B3 handles \(M=2\).
2. If \(s\ge3\), \(x>2/5\), and \(w\ge4\), monotonicity of \(H\) reduces the estimate to H4.
3. Otherwise, \(3\le s\le9\) and
   \[
   2/5<x\le\min(1,4/s).
   \]
4. For \(s=2\), \(w>1\) means exactly \(1/2<x\le1\).

B4 checks regions 3 and 4. Its tail reduction covers every \(a\ge16\) or \(b\ge16\), including the case where both are large.

The few coarse logarithmic comparisons outside the named finite checks can also be established without decimal approximations. For example,
\[
\log(64/27)>\frac67,\qquad
\log(9/4)>\frac{79}{104},\qquad
\log2>\frac{69}{100}.
\]
The positive atanh series proves the first and third using two terms and the second using one term. These bounds suffice for the corresponding comparisons in lines 107, 110 and 111.

**`finite.py` certifies the required finite regions with sound outward rounding.**

| Check | Covered region |
|---|---|
| E, lines 49–57 | \(1\le y\le4\), split into \(3\cdot4096\) intervals |
| B2, lines 58–67 | Both orientations of \((\lfloor y_1\rfloor,\lfloor y_2\rfloor)=(1,2)\), and \((1,1)\) |
| B3, lines 68–73 | \(1\le y_1,y_2<2\) |
| H4, lines 74–75 | \(P(7)-2P(4)-1/16\ge1/4\) |
| B4, lines 76–89 | Every remaining \(s,x,a,b\), using 160 \(x\)-intervals and the monotone tails at 16 |

The endpoint handling in the E check is valid: at the last interval of each unit interval, line 55 supplies the appropriate endpoint upper bound directly.

For B4’s direct boxes, the positive \(P\)-term is evaluated at the lower \(x\)-endpoint and the subtracted \(G\)-terms at the upper endpoint. For the tails, the code evaluates \(H\) at lower bounds for its two positive variables and uses the upper endpoint for the subtracted \(x\). The interpolation errors are bounded using the lower \(y\)-endpoints. These are all conservative choices.

For the logarithm enclosure, `_atlo` rounds every positive power and summand down. `_at` rounds powers and summands up. After stopping, the remaining tail is bounded by
\[
\frac{2p}{k(1-t^2)}\le\frac{9p}{4k}<\frac{3p}{k},
\qquad 0\le t\le\frac13,
\]
which justifies line 16. Range reduction, factorial sums, and interpolation preserve the enclosure.

One description should be made more precise: line 48 contains floating-point startup sanity assertions, and printing uses floating point. **The proof inequalities themselves use integer interval comparisons.**

I reran both modes. The ordinary and control outputs matched `finite.out` and `finite_ctl.out` byte for byte. The ordinary run reported `ALL True`. Conservative lower bounds on the margins were:

| Check | Lower bound |
|---|---:|
| B2 | \(0.06815\) |
| B3 | \(0.05242\) |
| H4 | \(0.04946\) |
| B4, \(s=2\), minimum over both branches | \(0.088\) |
| B4, \(s=3\) | \(0.096\) |
| B4, \(s=4\) | \(0.216\) |
| B4, \(s=5,\ldots,9\) | At least \(0.382\) |

The certified small-\(y\) upper bound for \(E\) is below \(0.059830\).

I also repeated every finite box after replacing the logarithm routine by an independent enclosure implementation. It uses exact rational powers, 26 exact atanh terms, and the exact remainder bound
\[
\frac{2t^{53}}{53(1-t^2)}.
\]
Every check passed. This second computation shares the audited box layout, but independently implements the logarithm bounds.

**The controls detect failures.** In `finite.py 1`, E, B2, B3, H4, and B4 for \(s=2,3,4\) report failure; B4 for \(s=5,\ldots,9\) still passes. The final result is `ALL False`. The process nevertheless exits with status zero, so automation must inspect the reported result.

With fresh seed 538, I also ran `steps.py` on 1,500 ordinary orders and 300 orders for each control:

| Mode | Lemma 3(b) failures | Sampled \(C\le P(j)\) failures |
|---|---:|---:|
| Ordinary | 0 | 0 |
| \(\lambda=1\) | 2,160 | 0 |
| Replace \(g_k\) by 1 | 548 | 0 |
| Unequal parts | 814 | 0 |

These are floating-point tests with the program’s tolerance, not proof certificates. Their results support the stated distinction between failure of the allocation estimates and failure of (II).

**There is an exact unequal-part counterexample to the extended redistribution estimate.** Take the leafless \(K_{2,3}\), with core order
\[
A_1,B_1,A_2,B_2,B_3,
\qquad N=4,\quad j=3,\quad x=\frac34.
\]
Use the natural side-dependent extension employed by `steps.py`:
\[
\lambda_A=\max(1,3x)=\frac94,\qquad
\lambda_B=\max(1,2x)=\frac32.
\]

After \(B_2\) is occupied, its completed-core rate is \(2/3<x\), and \(g_{B_2}=1\). Therefore \(A_1\) pays it
\[
\log\frac{x\,d(A_1)}{g_{B_2}\lambda_B}
=\log\frac{9/4}{3/2}
=\log\frac32.
\]
Core \(A_1\) has zero cost and receives nothing. Hence
\[
net_{A_1}=\log(3/2)>0,
\]
whereas the proposed Lemma 3(b) bound is
\[
G(y_{A_1})-G(w_A)=G(9/4)-G(9/4)=0.
\]
The outgoing-payment bound fails here too: \(y_{A_1}/\lambda_A=1\), so its proposed upper bound is zero.

This confirms the intended limitation to balanced parts. It does **not** contradict the scalar Lemma 2, or (II) for \(K_{2,3}\).

**Independent checks from the graph definition.** My separate program constructs the graph and computes each rate directly as
\[
A(S)=\sum_{v\in S}\frac{|N(v)\setminus S|}{d(v)}.
\]
It enumerated all balanced core-by-core orders with \(n\le10\), after fixing the first two core sides as \(A,B\) by side exchange, and every compatible nonnegative leaf vector. This gave 2,650 orders.

The checks comprised:

- 22,426 exact product comparisons for (II), covering every \(j\);
- 22,426 exact comparisons of stage rates with the claimed decomposition;
- 44,852 exact side reciprocal-sum checks;
- 93,604 exact multiplicative versions of Lemma 3(b);
- exact payment cancellation, outgoing bounds, and Lemma 4 throughout;
- 7,868 floating-point checks of Lemma 3(c).

There were no failures. The programs and outputs remain in the assigned working directory as `independent.py`, `independent.out`, `independent_finite.py`, and the rerun output files.

The proved scope is exactly Theorem R: balanced \(K_{s,s}\), \(s\ge2\), arbitrary nonnegative leaf counts, and core-by-core orders. Leaf-first starts are covered by the rate-preserving initial swap. The proof makes no assertion for arbitrary orders, unequal parts, or (P), and it does not use the false assertion (C). No novelty claim or external priority search is made in this review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE.md`) and its programs, written before the text of [AMR-2026-043](../papers/colonization-balanced-bipartite-core-by-core/paper.md); the note is not included, and the line numbers refer to it and to the programs of that time. Theorem R of the note is Theorem 1.1 of the paper; Lemmas 1, 2, 3, 4 and 5 are Lemmas 2.1, 3.1, 3.2, 3.3 and 3.4; the identities (1) and (2) and inequality (4) are (2.2), (3.1) and (5.1); (A) and (B) have the same names. The statement (P) is described in Section 1 of the paper and is not proved; (C) is a statement in an earlier note and is not in the paper. The programs `finite.py` and `steps.py` are included with changed comments, and `finite.py` now has a nonzero exit status if a check fails, which it did not have at the time of the report; `finite_ctl.out` is included as `finite_control.out`. One word (“frozen”) was replaced in the text; nothing else was changed. The programs written for the review are not included. SHA-256 of the original report: `670417c2caba6e391fa54616cd3fb5aa77a3dc8c61befe5a51f2d4443e9c936d`.
