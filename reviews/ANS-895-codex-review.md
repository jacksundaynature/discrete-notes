> **Editorial note.** Review of version 1 of AMR-2026-116 by OpenAI Codex, 2026-12-26, reproduced below this note; only the request number in the title and a link to the program `review.py` are replaced. The recommended edits were made in version 2. The program `review.py` is not included. SHA-256 of the original file: `7e6dde160bb5ad16946796f71c3afce26769558302574b052c967ad7ba0da2f1`.

# ANS-895 — Referee report on AMR-2026-116

**Theorem 1 and Theorem 2 are both CORRECT — PROVED.** The constructions give a common prediction fixed before play, a known horizon, and exactly the prescribed accuracy for each agent on every branch. Theorem 1 answers the positive-lower-bound question for general additive valuations, including \(a=1/2\). Theorem 2 strictly improves the numerical accuracy threshold in Theorem 9 of the source for \(1/2<a<1\) except at \(a=2/3\).

**Two corrections are needed.** Lines 9 and 50 overlook equality at \(a=1\). Line 163 attributes the repeated small goods and adaptive large good to the present construction, although both already occur in the source’s proof of Theorem 4, case (ii). Neither correction affects either theorem.

I reviewed the 188-line version of `paper.md` dated 2026-12-26. Its SHA-256 begins `aa4fb47e` and the enclosing `SHA256SUMS` begins `c197cdb8`, as specified. All report line numbers below refer to that version.

## 1. Verdicts by result

| Report lines | Verdict | Finding |
|---|---|---|
| 9, 13–19 | **CORRECT — PROVED** | The report uses the known, equal-horizon specialization of the source model. The overlap identity and the all-goods EFX test are correct. |
| 21 | **CORRECT with a scope clarification** | The quoted question is accurate. Page 14 uses \(0<a<1/2\), while p. 15 includes \(1/2\). Theorem 9 starts strictly above \(1/2\). |
| 25–31, 56–98 | **CORRECT — PROVED** | Theorem 1 holds on the full stated interval \(0<a\le1\), including \(\eta=0\) and all four allocation cases. |
| 33–39, 104–143 | **CORRECT — PROVED** | Theorem 2 holds, including its five-good clause and both branches of the choice of \(a'\). |
| 41–48 | **CORRECT — PROVED** | The displayed bounds and ratios hold on the displayed cases. Add \(D^*(1)=0\) to complete the definition at the endpoint. |
| 9, 50 | **WRONG at \(a=1\)** | The strict improvement also vanishes at \(1\). The abstract’s ratio \(3/2\) at \(1\) is \(0/0\) if read as a quotient. Both edits are local. |
| 52, 154–159 | **CORRECT — COMPUTED** | I reproduced the two rational grids and the 15-good example independently. The best factor in the example is exactly \(3/35\). |
| 100 | **GAP in the informal explanation** | The midpoint calculation bounds the error on \(z\) alone. The full TV bound needs the chunk prediction. The formal proof already supplies it. |
| 119–135 | **CORRECT — PROVED** | All eight witnesses work for either recipient of the zero-valued fifth good. Its assignment can affect the achieved EFX factor. |
| 147–150 | **GAP if used as an optimality claim** | The floating-point optimization is explicitly uncertified. Neither the formulation nor certificates are supplied. The two proofs are independent of it. |
| 163 | **WRONG in part** | The source already has the sequence of small goods and an adaptive residual good. The equal-accuracy prediction deserves separate attribution. |
| 164–165 | **CORRECT as to the mathematical comparison** | The earlier bound improves by \(1/2\) on its domain. Chen uses a different error measure. |
| 167, 171–178 | **Scope and provenance** | The search record can be updated with the citation results below. I make no novelty or priority claim. |

## 2. Source check

The [arXiv submission history](https://arxiv.org/abs/2508.04779) listed **v1, 6 August 2025**, as the latest version when checked. I used the [versioned PDF](https://arxiv.org/pdf/2508.04779v1), with its printed page numbers. The quotations below are verbatim excerpts with mathematical typography restored and line-break hyphenation removed. The surrounding formulas and qualifications give the full content used in the review.

### Open question

Immediately before Theorem 9, §4.2.1, p. 14, the authors write:

> but it is an open question whether there is a positive lower bound on the accuracy.

The preceding interval is **\((0,1/2)\)**. Page 15 says “For some \(a\in(0,1/2]\), it is still possible that there is an algorithm” and discusses a guarantee at error bounded away from one. The authors say they have no such algorithm. Line 21 quotes the question correctly. For precision, cite the two intervals separately. The page 15 possibility is compatible with Theorem 1, since a sufficiently small constant error already works by Corollary 6. [MP, pp. 14–15](https://arxiv.org/pdf/2508.04779v1#page=14)

### Definitions and information available to the algorithm

- **Prediction, p. 5.** “Each agent \(i\) first receives a prediction, that is, a vector \(p_i=(p_i(g_1),p_i(g_2),\ldots,p_i(g_{T'}))\)” with \(T'\ge1\), nonnegative entries and sum one. The true vector is normalized over \(T\) arrivals. The report takes \(T'=T\). [MP, p. 5](https://arxiv.org/pdf/2508.04779v1#page=5)
- **Online decisions, p. 3.** “An algorithm takes as input the predictions \((p_i)_{i\in N}\) and the accuracy levels \((\eta_i)_{i\in N}\)” and, after the current values are revealed, “the algorithm has to irrevocably allocate the good to an agent.” The final allocation is evaluated. Giving the true horizon in advance is legitimate for the lower bounds. [MP, pp. 3, 5](https://arxiv.org/pdf/2508.04779v1#page=3)
- **Error and accuracy, pp. 3, 6.** “The quantity \(\eta_i=1-d_i\) is the prediction accuracy of agent \(i\)” and the error is \(d_i:=\operatorname{TV}(p_i,v_i)=\frac12\sum_{t\le\max(T,T')}|p_i(g_t)-v_i(g_t)|\), with the shorter vector zero-padded. The aggregate quantities are \(D=\max_i d_i\) and \(\eta=1-D\). [MP, p. 3](https://arxiv.org/pdf/2508.04779v1#page=3) · [MP, p. 6](https://arxiv.org/pdf/2508.04779v1#page=6)
- **Approximate EFX, pp. 5–6.** “Under allocation \(A\) and valuation \(f_i\), agent \(i\) \(a\)-envies up to any good (\(a\)-EFX-envies) agent \(j\) if \(f_i(A_i)<a\cdot f_i({}^{x}A_j)\) for some \(a\in[0,1]\).” Here the deletion maximizes the remaining value to \(i\), and the empty bundle stays empty. Absence of such envy is exactly line 19, including deletion of goods worth zero. [MP, pp. 5–6](https://arxiv.org/pdf/2508.04779v1#page=5)

**PROVED.** For normalized \(p,v\), summing \(2\min(p_t,v_t)=p_t+v_t-|p_t-v_t|\) gives line 16. The report enforces the stronger property \(\eta_1=\eta_2=\eta\), so the distinction between individual and worst-agent accuracy causes no problem.

### Results used from the source

- **Theorem 4, p. 8.** “For any given \(a\in(0,1]\), there is no algorithm that guarantees an \(a\)-EFX allocation, even if the time horizon is known.” The hypotheses are two agents, additive normalized valuations and no predictions. Page 7 lists Theorem 4 among the results overlapping with [NPT25]. [MP, pp. 7–9](https://arxiv.org/pdf/2508.04779v1#page=8)
- **Theorem 9, p. 14.** “Then, there is no algorithm that guarantees an \(a\)-EFX allocation, even when \(T'=T=4\), and the predictions and the true valuations are 4-value functions.” The hypotheses are two agents, additive normalized valuations, \(1/2<a\le1\) and \(\eta<1-(1-a)/\min\{6a,4\}\). [MP, p. 14](https://arxiv.org/pdf/2508.04779v1#page=14)
- **Corollary 6, p. 11.** “Given an \(\tilde a\)-EFX allocation \(A^o\) according to \((p_i(g_t))_{i\in[n],t\in[T']}\), we can compute in polynomial time an allocation \(B\) which is \(a\)-EFX according to the true valuations \((v_i(g_t))_{i\in[n],t\in[T]}\).” Its hypotheses are \(n\ge2\), additive normalized valuations, \(0\le a\le\tilde a\le1\) and \(D\le(\tilde a-a)/[(2n-2+\tilde a)(1+a)]\). [MP, p. 11](https://arxiv.org/pdf/2508.04779v1#page=11)
- **Footnote 6, p. 15.** “there is a simple offline algorithm (cut-and-choose) that guarantees an exact EFX” for the two-agent additive case. Agent 1 partitions by LPT on \(p_1\), and agent 2 chooses her preferred bundle under \(p_2\). [MP, p. 15](https://arxiv.org/pdf/2508.04779v1#page=15)

**PROVED.** The cut-and-choose step works even with zeros. In decreasing order of \(p_1\), put each good in a currently lighter bundle. For the final heavier bundle, just before its last addition its value was at most the other bundle’s final value. That last good is a minimum-value good in the heavier bundle. Removing any good from it therefore leaves at most the lighter bundle’s value. The chooser has no envy, and the cutter has EFX whichever bundle she gets. Substitution of \(n=2,\tilde a=1\) gives \((1-a)/(3(1+a))\). With equal horizons the predicted allocation can be followed irrevocably. This proves the use at lines 21 and 41–48.

**Qualification on Theorem 9.** Lines 21 and 50 correctly compare with its stated threshold. Its proof on pp. 14–15 chooses a rational \(\lambda\), with \(\varepsilon=1/6-\lambda\) or \(\lambda\). Those ranges supply errors arbitrarily close above the threshold, enough for an error-budget impossibility. The final paragraph’s assertion that this parameterization gives every larger exact error is too broad. For example, at \(a=3/5\) it gives \(\varepsilon\le1/6\), so it cannot realize \(D=1/2\). Report 116 proves its own exact-error quantifiers independently. [MP, proof of Theorem 9](https://arxiv.org/pdf/2508.04779v1#page=14)

## 3. Theorem 1 — CORRECT, PROVED

### Parameters and online validity, lines 25–31 and 56–75

Choose
\[
\max(0,\eta-\tfrac12)<b<\frac{a}{1+a}.
\]
The interval is nonempty by the strict hypothesis, including when \(a=1\). Both \(b\) and \(1-b-b/a\) are positive. It suffices to choose
\[
m>\frac{1-2b}{\min\{b,\,1-b-b/a\}},\qquad s=\frac{1-2b}{m}.
\]
Then \(0<s\le b<a(1-b-s)\). In particular \(1-b-s>0\).

The first values are \((b,b)\). After the first assignment the roles \(R,O\) are known. The value of chunk \(c_i\) to \(O\) is determined by whether \(O\) received any **earlier** chunk. At \(z\), the number \(j\) of positive chunks is known. The residual \(1-b-js\) lies in \([b,1-b-s]\). Both rows are nonnegative and sum to one. Receipt of the very last chunk belongs to S with \(j=m\). In N the same number of chunks is positive, and all went to \(R\).

For a fixed deterministic algorithm, simulate these replies using the announced prediction, horizon and accuracies. Freeze the two resulting valuation vectors. Replay gives the same history by induction because the next pair of values depends only on past decisions. Thus one fixed input defeats that algorithm. The horizon and common prediction are independent of the algorithm. This proves the quantifier order at line 31 and also applies to line 39.

### Four EFX witnesses, lines 77–82

The last good \(y\) can go to either agent. All values below are in the complaining agent’s valuation.

| Lines | Case | Recipient of \(z\) | Complainant | Good removed | Own value | Other value after removal |
|---|---|---|---|---|---:|---:|
| 79 | S | \(O\) | \(R\) | \(c_j\) | \(b\) | \(1-b\) |
| 80 | S | \(R\) | \(O\) | \(g\) | \(s\) | \(1-b-s\) |
| 81 | N | \(O\) | \(O\) | any chunk | \(b\) | \(1-b-s\) |
| 82 | N | \(R\) | \(O\) | \(g\) | \(0\) | \(1-b\) |

**All four are CORRECT.** In the first row \(c_j\) is worth zero to \(R\), and the source permits that deletion. In the second row the retained value is \((j-1)s+1-b-js=1-b-s\). In the third row it is \(b+(m-1)s=1-b-s\). In the fourth row the chunks and \(z\) together have value \(ms+b=1-b\). Each row has own value strictly below \(a\) times the last column. This also proves the uniform upper bound \(\max(b,s)/(1-b-s)\) used in §6 whenever the denominator is positive.

### Exact accuracy, lines 84–98

Let \(r_i=1-b-is\). Put \(\beta=\min(b,\eta)\), \(\zeta=\eta-\beta\) and \(h(i)=(\zeta-r_i)_+\). Since \(0\le\zeta<1/2<r_0\), \(h(0)=0\). The positive-part function is increasing and 1-Lipschitz, so \(0\le h(i)-h(i-1)\le s\). These quantities are fixed before play.

The forecast mass before \(y\) is \(\beta+\zeta+(\zeta-b)_+\). If \(\zeta\le b\) this is at most \(2b<1\). Otherwise it is \(2\zeta<1\), since \(\beta=b\). Thus the forecast is a probability vector, including at \(\eta=0\).

For \(R\), the overlap is \(\beta+0+\zeta+0=\eta\). For \(O\), precisely the first \(j\) chunks contribute their full predicted masses. All later ones contribute zero. Hence
\[
\sum_t\min(p_t,v_O(t))
=\beta+h(j)+\min(\zeta,r_j)
=\beta+(\zeta-r_j)_++\min(\zeta,r_j)
=\eta.
\]
This calculation includes both outcomes at \(j=m\) and every assignment of the zero goods. It proves **exact** accuracy for both agents.

**Line 100 — GAP in the intuition, repairable.** Before the stopping decision, the eventual value of \(z\) to \(O\) depends on future decisions. For fixed \(m\) it takes discrete values. The midpoint bounds the absolute discrepancy on \(z\), while TV also counts the other coordinates. A precise replacement is to take the limiting forecast \(\beta=b,\ \zeta=1/2\) in lines 84–90. Then \(h(m)=1/2-b\), \(p(y)=0\), and the same overlap calculation gives TV exactly \(1/2-b\) on every branch. This explains the limiting error and the role of the chunk forecasts.

## 4. Theorem 2 — CORRECT, PROVED

### Normalization, error and information order, lines 104–117

Write \(t=a'\), \(N=2+3t\). The common prediction in units of \(1/N\) is \((t-x,1,1+t,t,x)\). All entries in the table are nonnegative for \(1/2<t<1\) and \(0\le x\le t\). Every row sums to \(N\). The first good has values \((t,t)\), the second has role values \((t,1)\), and only then does the second recipient determine the remaining \(O\)-row.

Subtracting the prediction from the truth gives the following unnormalized differences.

| True row | Difference vector |
|---|---|
| \(R\) | \((x,-(1-t),1-t,0,-x)\) |
| \(O\), second good to \(R\) | \((x,0,-(1-t),1-t,-x)\) |
| \(O\), second good to \(O\) | \((x,0,1-t,-(1-t),-x)\) |

Each has half-\(\ell_1\) norm \(x+1-t\). Division by \(N\) proves (2) with equality in every history.

### All eight allocations, lines 119–135

The word records recipients of \(g_2,g_3,g_4\), after \(g_1\) went to \(R\). Each ratio is own value divided by the other bundle’s value after the specified deletion.

| Line | Word | Agent | Delete | Ratio |
|---|---|---|---|---:|
| 123 | RRR | \(O\) | \(g_1\) | \(0/(2+2t)\) |
| 124 | RRO | \(O\) | \(g_1\) | \(1/(1+2t)\) |
| 125 | ROR | \(O\) | \(g_1\) | \(2t/2\) |
| 126 | ROO | \(R\) | \(g_4\) | \(2t/2\) |
| 130 | ORR | \(O\) | \(g_4\) | \(1/(t+2)\) |
| 131 | ORO | \(O\) | \(g_1\) | \(2t/2\) |
| 132 | OOR | \(R\) | \(g_2\) | \(2t/2\) |
| 133 | OOO | \(R\) | \(g_2\) | \(t/(2+t)\) |

**All eight are CORRECT.** The only nontrivial strict comparisons are \(2t^2+t-1=(2t-1)(t+1)>0\) and \(t^2+2t-1>0\) for \(t>1/2\). The denominators are positive. Each witness gives a factor at most \(t<a\).

Line 119 is valid for these witnesses. A zero good can introduce another EFX inequality when removed. The safe wording is that each displayed witness survives either placement of \(g_5\). For example, at \(t=3/4\) in RRO, giving \(g_5\) to \(R\) lets \(O\) compare \(1\) with \(1+3t\) by deleting \(g_5\), a stronger test than the displayed deletion. The proof needs only one witness.

### Choice of \(a'\), lines 137–143

Let \(D=1-\eta\) and \(F(t)=(1-t)/(2+3t)\).

- If \(D\ge2/7\), then \(D\ge2/7>1/6>(1-a)/(2(1+a))\). Theorem 1 applies, including at \(D=2/7\).
- If \(0<D<2/7\), then \(e=(1/D-2)/3>1/2\). The upper constraint on \(D\) is equivalent to \(t\le e\). The lower constraint \(F(t)<D\) is equivalent to \(t>\ell=(1-2D)/(1+3D)\). The hypothesis gives \(\ell<a\).
- If \(e<a\), then \(t=e\) gives \(D=1/(2+3t)>F(t)\) and \(x=t\).
- If \(e\ge a\), take \(t=(a+\max\{1/2,\ell\})/2\). Then \(1/2<t<a\le e\) and \(t>\ell\). This supplies an explicit choice for the continuity argument, including \(e=a\).

In either five-good branch, \(x=(2+3t)D-(1-t)\) lies in \((0,t]\). The construction therefore realizes the announced error exactly. Since \(\eta>5/7\) is equivalent to \(D<2/7\), line 39 follows. The strict inequality \(t<a\) handles the equal-ratio rows in the table.

### Comparison with Theorem 9, lines 9 and 50

**PROVED.** Write \(U_9=(1-a)/\min\{6a,4\}\) and \(U_2=(1-a)/(2+3a)\). Then
\[
U_9-U_2=
\begin{cases}
\dfrac{(1-a)(2-3a)}{6a(2+3a)},&1/2<a\le2/3,\\[2mm]
\dfrac{(1-a)(3a-2)}{4(2+3a)},&2/3\le a\le1.
\end{cases}
\]
On the requested open interval the difference is positive except at \(2/3\), where both values equal \(1/12\). At \(a=1\) both are zero. The denominator comparison on line 50 is correct. The inference of strict improvement on the entire stated domain is **WRONG**. Restrict it to \(1/2<a<1\) or give both exceptions. The comparison concerns the accuracy threshold. MP’s Theorem 9 also gives a four-good restriction that the stated five-good theorem does not reproduce. [MP, Theorem 9](https://arxiv.org/pdf/2508.04779v1#page=14)

### Error frontier, lines 9 and 41–48

**CORRECT — PROVED** for the displayed ranges. A guarantee under an error budget \(D\) must cover inputs with both errors exactly \(D\), including when the algorithm is told those exact values. The two impossibility results thus give the claimed upper bounds on the supremum. Corollary 6 gives the lower bound. At \(a=1\), the two bounds are zero and perfect predictions suffice, so \(D^*(1)=0\).

For \(0<a<1\), the first upper bound divided by the sufficient error is \(3/2\). For \(1/2<a<1\) the improved ratio is \(3(1+a)/(2+3a)\), with derivative \(-3/(2+3a)^2\) and one-sided limits \(9/7,6/5\). Replace “for all \(a\)” in the abstract’s ratio claim by “for \(0<a<1\)”. The identity between the first upper bound and \(3/2\) times the sufficient bound remains valid at \(1\).

## 5. Independent exhaustive verification — COMPUTED

I wrote and ran `review.py` (the reviewer's program, not included) in the assigned working folder. It uses `Fraction` and exact integer units from common denominators. It constructs the first forecast by filling the last chunks backwards with mass \((\zeta-b)_+\). It computes the second construction’s final positive value from the remaining row total. The program checks accuracy by absolute differences and tests **every possible deletion**, including zero-valued goods.

At each internal node it reveals the next valuation pair from the past recipient sequence **before** branching on the next recipient. At the leaves it checks normalization and TV for both agents, and calculates
\[
q(A)=\min\left(\{1\}\ \cup\
\left\{\frac{v_i(A_i)}{v_i(A_{3-i}\setminus\{g\})}:
 i=1,2,\ g\in A_{3-i},\ v_i(A_{3-i}\setminus\{g\})>0\right\}\right).
\]
The reported best factor is the maximum of \(q(A)\) over leaves. Every deterministic algorithm follows one such path. Conversely, on a fixed tree a prescribed sequence of choices is implementable by an algorithm that uses the time step alone. This gives exhaustive coverage for each tested tree.

### Selected instances

| Theorem 1 target \(a\) | \(b\) | \(m\) | \(\eta\) | Leaves | Best factor |
|---:|---:|---:|---:|---:|---:|
| \(1/10\) | \(1/20\) | 12 | \(1/2\) | 32,768 | \(3/35\) |
| \(1/3\) | \(1/5\) | 6 | \(2/3\) | 512 | \(1/4\) |
| \(1/2\) | \(1/4\) | 4 | \(7/10\) | 128 | \(1/3\) |
| \(3/4\) | \(1/3\) | 2 | \(5/7\) | 32 | \(1/2\) |
| \(1\) | \(2/5\) | 2 | \(89/100\) | 32 | \(2/3\) |

| Theorem 2 target \(a\) | \(D\) | \(a'\) | \(x\) | Leaves | Best factor |
|---:|---:|---:|---:|---:|---:|
| \(3/5\) | \(1/4\) | \(11/20\) | \(37/80\) | 32 | \(11/20\) |
| \(2/3\) | \(1/10\) | \(25/39\) | \(1/30\) | 32 | \(25/39\) |
| \(3/4\) | \(1/16\) | \(113/152\) | \(1/128\) | 32 | \(113/152\) |
| \(9/10\) | \(7/25\) | \(11/21\) | \(11/21\) | 32 | \(11/21\) |
| \(1\) | \(1/100\) | \(201/206\) | \(1/40\) | 32 | \(201/206\) |

The fourth five-good example uses \(e<a\) and saturates \(x=a'\). The first chunk example has \(s=3/40>b\). It satisfies the more general bound in §6 and falls outside the sufficient parameter choice \(s\le b\) in (1). Its four witnesses still work since \(\max(b,s)/(1-b-s)=3/35<1/10\).

### Reproduction of lines 154–159

- **Theorem 1 — CORRECT, COMPUTED.** The 14 pairs \((b,m)\) were \(1/100:\{4,7\}\), \(1/10:\{2,5,9\}\), \(1/4:\{2,4,8\}\), \(1/3:\{2,6\}\), \(2/5:\{1,3\}\), \(9/20:\{1,4\}\). For each I used \(0,b/2,b,b+1/50,2b,1/3,1/2,1/2+b/2,1/2+b\). All **126 runs and 76,608 leaves** passed. There are repeated accuracy choices and tests at the auxiliary boundary \(\eta=1/2+b\). The invalid forecast for \(b=1/4,m=4,\eta=4/5\) was rejected.
- **Theorem 2 — CORRECT, COMPUTED.** All 138 distinct reduced fractions \(1/2<a'<1\) with denominator at most 30, each with \(x=0,a'/3,a'\), gave **414 runs and 13,248 leaves**. The maximum factor equaled \(a'\) in every run.
- **Comparison — CORRECT, COMPUTED on the interior grid.** I tested \(a=k/1000\), \(1\le k\le1000\), including the endpoint. I tested \(2/3\) separately in the exact five-good example, and the symbolic difference above settles the equality cases. The report’s grid ends at \(999/1000\), which explains why it misses \(a=1\).

The final run of `python3 -B review.py` exited successfully. The exact checks establish these finite results. The proofs in §§3–4 establish the continuous ranges.

## 6. Prior-work and citation audit

**Search date: 2026-12-26 JST.** This is a record of the accessible results and their scope. I make no novelty claim.

### Direct antecedents and the conference version

**Line 163 — WRONG in part.** In case (ii) of MP’s Theorem 4 the first recipient gets the first good, later goods have value \((0,\varepsilon)\) until the other agent first receives one or the normalization limit is reached, and the next large good has values \((1-\varepsilon,1-(t-1)\varepsilon)\). This is already a sequence of declined chunks with a stopping-dependent residual. Case (i) also has an adaptive residual. The claim of a new chunk mechanism should be removed. A precise description would credit MP for the stopping rule and residual good, then describe the report’s symmetric first values, reserved residual \(b\), fixed positions, and prediction increments that equalize accuracy. [MP, pp. 8–9](https://arxiv.org/pdf/2508.04779v1#page=8)

**Line 164 — CORRECT.** The supplied ANS-785 excerpt, lines 25–34 and 172, gives the threshold \(a/(1+a)\) for \(0<a\le1/2\). Subtraction gives exactly \(1/2\). Theorem 1 also covers larger factors.

The AAMAS 2026 extended abstract reports the general two-agent lower bound with denominator \(\min\{6a,4\}\) for \(a>1/2\), Corollary 6’s transfer bound as Theorem 2.2, and separate results for identical valuations. Its statement for three or more agents does not resolve the two-agent question. I checked the indexed proceedings text. A direct PDF download timed out. [AAMAS 2026 extended abstract, pp. 3519–3521](https://www.ifaamas.org/Proceedings/aamas2026/pdfs/PGMH4700.pdf#page=2)

**Line 165 — CORRECT on the error model.** Chen’s item-value error is multiplicative, with an EFX dependence of order \(E^{-2}\). A TV error can be arbitrarily small while a zero entry opposite a positive entry gives unbounded multiplicative error. The guarantees therefore cannot be substituted directly in the report’s formulas. [Chen, model and Theorem 4.8](https://arxiv.org/pdf/2612.26547) 

### DataCite

I queried the DataCite DOI API with the following terms. Counts are returned records, including versions and incidental matches.

| Query | Records |
|---|---:|
| `EFX AND prediction*` | 8 |
| `"online fair division" AND prediction*` | 12 |
| `"2508.04779" OR "Online EFX Allocations with Predictions" OR "PGMH4700"` | 1 |
| `creators.name:"He, Zixuan" AND (EFX OR "fair division" OR "fair allocation")` | 11 |
| `creators.name:"He, Zixuan" AND (online OR prediction*) AND (fairness OR allocation OR EFX OR "fair division")` | 4 |
| `creators.name:"He, Zixuan" AND (EFX OR "fair division" OR "online allocation" OR "envy-free")` | 10 |

The topic results included MP, Chen, frequency predictions and work on recourse. The author-restricted results included Borda drafts, EF1 repair, lotteries, allocation across groups and other topics. None of the returned titles identified a proof of either TV threshold. A first unrestricted-fields request timed out during transfer. I obtained complete responses to the listed queries using selected metadata fields. [DataCite topic query](https://api.datacite.org/dois?query=EFX%20AND%20prediction%2A) · [DataCite author and topic query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28EFX%20OR%20%22fair%20division%22%20OR%20%22fair%20allocation%22%29)

### Papers citing the preprint or conference paper

I searched by title, arXiv identifier, authors and proceedings DOI, and queried OpenAlex and Semantic Scholar. OpenAlex returned 13 citing records for the conference work. Semantic Scholar returned 13 entries, including two records for the same oblivious-adversary paper. Its direct arXiv lookup returned HTTP 429. I supplemented the conference list with searches for the arXiv number in bibliographies. The following groups show the overlap and what I checked. [OpenAlex citation list](https://api.openalex.org/works?filter=cites:W7162249836&select=title,doi&per_page=100) · [Semantic Scholar conference record](https://api.semanticscholar.org/graph/v1/paper/DOI:10.65109/PGMH4700?fields=title,citations.title,citations.externalIds)

- **Both versions cited together.** The frequency-prediction paper studies value multisets without arrival positions. The temporal papers concern fairness over time or mixed items. Their references identify the conference paper and full version. [Frequency predictions](https://arxiv.org/pdf/2610.34625#page=20) · [Mixed manna](https://arxiv.org/pdf/2608.20033#page=17) · [Goods and chores](https://arxiv.org/pdf/2611.23782#page=26)
- **Preprint cited explicitly.** I found the arXiv identifier in papers on reordering buffers, scheduling, chores with recourse, MMS advice and maximin-share information. The prediction models or fairness objectives differ from the two-agent TV question. [Reordering buffers](https://arxiv.org/pdf/2607.01159#page=24) · [Scheduling](https://arxiv.org/pdf/2601.12835#page=24) · [Chores](https://arxiv.org/pdf/2611.00432#page=16) · [MMS advice, reference 49](https://arxiv.org/html/2611.40073v1) · [Maximin-share information](https://arxiv.org/pdf/2612.05266#page=39)
- **Conference citations.** I inspected the relevant references and surrounding discussion in work on proportionality, oblivious adversaries, recourse, competitive analysis, and multiplicative predictions. I found no statement resolving the specified TV lower-bound question in those passages. [Closing Gaps](https://arxiv.org/pdf/2609.05310) · [Approximate proportionality](https://arxiv.org/pdf/2609.13650) · [Oblivious adversary](https://arxiv.org/pdf/2609.28333) · [Upgrade recourse](https://arxiv.org/pdf/2610.16943) · [Multiple fairness notions](https://arxiv.org/pdf/2606.15404) · [Unreliable predictions](https://arxiv.org/pdf/2612.26547)
- **Limited access.** The binary-valuations paper appeared in the citation results and indexed references. The direct AAAI PDF was inaccessible, so its full text remains unverified. The MMS-advice PDF was also inaccessible, but its HTML bibliography was available. [AAAI paper](https://doi.org/10.1609/aaai.v40i20.38778) · [MMS-advice HTML](https://arxiv.org/html/2611.40073v1)

### GitHub and supplementary searches

I searched indexed default-branch code across all seven requested repositories for `2508.04779`, `2508.04779v1`, `Online EFX`, the title, author surnames, and `2612.26547`. I also searched issues, comments and pull requests, with separate searches for open-math-agents PRs and unsolved-science issues. The broad `EFX` search reached the 30-result code cap. The visible matches concerned offline EFX existence, Borda drafts, menus, unrelated strings and a catalogue audit. Exact identifier and online-title searches returned no relevant treatment. [trureturing](https://github.com/the-omega-institute/trureturing) · [open-math-agents PRs](https://github.com/lefttosolve2/open-math-agents/pulls) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)

Supplementary web searches used the exact title, `2508.04779`, `online EFX`, `prediction accuracy`, `total variation`, `positive lower bound`, the author/topic combination and site-restricted searches of arXiv, Zenodo, OEIS and GitHub. I found no matching threshold result in the returned material. The indexing limits, blocked full-text access and unavailable separate preprint citation count leave the search incomplete.

## 7. Recommended edits before release

1. **Lines 9, 45, 48, 50.** State strict numerical improvement for \(1/2<a<1,\ a\ne2/3\). Add \(D^*(1)=0\). Give ratios only where the denominator is positive.
2. **Line 21.** Give the p. 14 interval as \((0,1/2)\) and the p. 15 interval as \((0,1/2]\).
3. **Lines 100 and 163.** Credit the stopping rule and adaptive residual to MP Theorem 4(ii). Explain the midpoint forecast using the chunk mass \(h(m)=1/2-b\).
4. **Lines 119 and 147–150.** Say that the witnesses survive either assignment of the dummy good. Keep the solver observations explicitly numerical and uncertified.
5. **Lines 163–167.** Cite the AAMAS extended abstract directly and report the limited citation search.

**Final verdict: Theorems 1 and 2 are CORRECT — PROVED.** The strict-improvement claim needs the endpoint correction, and the related-work paragraph needs the attribution correction. The independently enumerated games support both proofs over the stated finite ranges.
