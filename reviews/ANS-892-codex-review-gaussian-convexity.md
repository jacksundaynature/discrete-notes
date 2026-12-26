# ANS-892 — Referee report on report 126, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-126](../papers/gaussian-distance-to-convexity/paper.md), which it calls version 1; the line numbers refer to it. The published version 1 is later and has these changes: the wording about the modified inequalities and the factor L in Section 1; the hypothesis "C², L-Lipschitz" before the table; "at most one nonzero entry"; a direct proof of the inequality on the half-line in Proposition 2(b); the list of values of R; a corrected program and output (the values at R = 15, 20, 30 were inaccurate, the three rows printed in the report were right); the paragraph on the search; the status. They were not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `086b073af82eb087ecf70ac6491f1cacfc55a870735287f569847e0ae5d042da`.

**Theorem 1, Proposition 2(a)–(c), and Corollary 3 are CORRECT.** The counterexample disproves Question 5 under the paper’s explicitly defined \(L^2\)-norm convention, even for bounded \(C^2\) functions in one dimension. The exponent \(1/2\) in Corollary 3 is optimal. I found two issues requiring correction before publication. Line 37 overstates the literature status of the proposed variants, and several large-\(R\) values in the supplementary output are inaccurate. The three rows printed in the report agree with my independent computation at the displayed precision.

All report line numbers refer to `paper.md` in the frozen version whose `SHA256SUMS` begins `6e204ec1`. I verified all five entries in that manifest. **PROVED** below denotes an argument given here. **COMPUTED** denotes a finite calculation or search. Interpretations of authorial intent are explicitly identified as judgments.

## 1. Source, wording, and scope

### Source check — CORRECT, lines 13–26 and 120

The latest version listed by arXiv was v2, dated 13 July 2026. The distance definition is in §1.1, printed p. 2, and Question 5 is in §1.3, printed p. 7. I compared the v2 PDF with the available TeX, including `sections/intro.tex` lines 39–43 and 274–280. The question also agrees with the v1 TeX, lines 259–265, and the proceedings version, p. 62:9. The acknowledgement cited at line 120 is accurate. [arXiv history](https://arxiv.org/abs/2511.11498) · [v2 PDF](https://arxiv.org/pdf/2511.11498v2) · [Proceedings, Question 5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol392-approx-random2026/html/LIPIcs.APPROX-RANDOM.2026.62/LIPIcs.APPROX-RANDOM.2026.62.html)

The following transcribes the source with mathematical typography restored.

> Given a function \(f\in L^2(\gamma)\), we will write \(\mathrm d_{\mathrm{conv}}^L(f)\) for the \(L^2(\gamma)\) distance of \(f\) to its nearest convex \(L\)-Lipschitz function. More formally,
> \[
> \mathrm d_{\mathrm{conv}}^L(f):=
> \inf_{\substack{g\,:\,\mathbb R^n\to\mathbb R\\
> g\ \text{convex, }L\text{-Lipschitz}}}
> \|f-g\|_{L^2(\gamma)}
> \quad\text{where}\quad
> \|f-g\|_{L^2(\gamma)}:=
> \mathbf E_{\boldsymbol x\sim N(0,I_n)}
> \left[(f(\boldsymbol x)-g(\boldsymbol x))^2\right]^{1/2}.
> \]

[§1.1, p. 2](https://arxiv.org/pdf/2511.11498v2#page=3)

> **Question 5.** Given an \(L\)-Lipschitz function \(f:\mathbb R^n\to\mathbb R\), is
> \[
> \mathrm d_{\mathrm{conv}}(f)\leq
> \mathrm{poly}(n)\cdot\mathbf E_{\boldsymbol x\sim N(0,I_n)}
> \left[\big\|\nabla^2_-f(\boldsymbol x)\big\|_{\mathrm{op}}\right]
> \]
> where \(\nabla^2_-f(\boldsymbol x)\) is the negative-definite part of \(\nabla^2 f(\boldsymbol x)\)?

[§1.3, p. 7](https://arxiv.org/pdf/2511.11498v2#page=8)

Section 3 repeats the definition with the following class.

> \[
> \mathcal C(L):=\{f:\mathbb R^n\to\mathbb R:f\text{ is }L\text{-Lipschitz and convex}\}.
> \]
> \[
> \mathrm d_{\mathrm{conv}}^L(f)=\inf_{g\in\mathcal C(L)}
> \|f-g\|_{L^2(\gamma)}.
> \]

[§3, p. 11](https://arxiv.org/pdf/2511.11498v2#page=12)

I found no separate definition of the bare \(\mathrm d_{\mathrm{conv}}\), no separate Hessian quantity named \(\nu\), and no further spectral definition of the negative part in the source. \(L\) is the Lipschitz bound. The Euclidean convention is also evident from the gradient bound used in the one-sided testing argument. In explicit notation the conventions used in this review are
\[
|f(x)-f(y)|\le L\|x-y\|_2,\qquad
\nu(x)=\max\{0,-\lambda_{\min}(\nabla^2 f(x))\}.
\]
The second formula is the operator norm in Question 5 under either sign convention for the negative spectral part. In one dimension it gives \(\nu=(-f'')_+\). These formulas explain the notation supplied by the report.

**Regularity qualification, lines 9, 28–37 and 78.** Lipschitz regularity alone does not supply a classical Hessian everywhere or even almost everywhere in general. If one simply ignores singular curvature and uses a pointwise almost-everywhere second derivative when available, \(f(x)=-|x|\) has \(\nu=0\) almost everywhere and positive distance to convexity. For example, its midpoint defect at \(t-1,t,t+1\) is \(1-|t|\) on \([-1,1]\), which gives a positive lower bound by the argument in §2 below. The \(C^2\) counterexample avoids this ambiguity. Put **“for \(C^2\), \(L\)-Lipschitz functions”** above the table at lines 30–35 so that the affirmative rows inherit Proposition 2’s hypotheses.

### Interpretation — CORRECT with qualifications, lines 9 and 26–37

**My judgment is that the most likely literal intent is the unsquared Gaussian \(L^2\) distance with the superscript \(L\) suppressed.** The principal competing reading is a squared \(L^2\) distance with an implicit normalization such as \(L=1\). The evidence favors the former for three reasons.

1. Sections 1.1 and 3 explicitly take a square root. The proof in §3 even writes \(\mathrm d_{\mathrm{conv}}^L(f)^2\le\operatorname{Var}(f)\le L^2\), distinguishing the distance from its square.
2. The displayed right side of Question 5 takes one expectation of an operator norm. The unsquared distance and this expectation both scale linearly under \(f\mapsto af,\ L\mapsto aL\) for \(a>0\).
3. The discussion appeals to the Boolean directed edge boundary and sampling the Hessian. This supports an average on the right. It does not select a unique replacement norm on the left. [Discussion](https://arxiv.org/pdf/2511.11498v2#page=8) · [Related work on directed inequalities](https://arxiv.org/abs/2404.17882)

**PROVED — Appendix A, Corollary 51, printed p. 41.** Line 28 correctly identifies the mismatch. Write
\[
S(f)=\sum_{i=1}^n\big(\widehat f(2e_i)^-\big)^2.
\]
The proof gives \(\|f-g\|_2^2\ge S(f)\) for each convex \(g\in L^2\), hence \(d^2\ge S(f)\) or \(d\ge\sqrt{S(f)}\). The printed \(d\ge S(f)\) can fail for an unsquared distance. Take \(n=1\), \(h_2(x)=(x^2-1)/\sqrt2\), and \(f=-a h_2\) with \(a>1\). Then \(S(f)=a^2\), while \(g=0\) gives \(d\le a\). In fact the proof gives \(d=a\). This example lies in the stated \(L^2\) domain of the corollary. A Lipschitz example is \(f=-a|x|\), for which \(S(f)=a^2/\pi\) and \(d\le a\), so \(a>\pi\) suffices. [Corollary 51 and proof](https://arxiv.org/pdf/2511.11498v2#page=42)

Two edits would make the interpretation precise.

- **GAP, line 28.** “Proposition 2(c) shows that that form is true for \(n=1\).” The factor \(L\) matters. With \(d^2\) on the left and exactly the printed right side, a coefficient depending only on \(n\) fails by scaling any smooth example with \(d>0\) and \(0<\mathbb E\nu<\infty\). The left scales as \(a^2\) and the right as \(a\). Say explicitly that the positive result is for \(L=1\) or with the factor \(L\) displayed in line 35.
- **GAP, line 37.** “The natural repaired forms remain open for \(n\ge2\).” The searches support only “This report does not decide the three modified inequalities for \(n\ge2\).” The preceding table already uses that more precise scope. Line 28 could also describe matching norms as a motivation for the variants without assigning a particular norm to the authors.

**Does the report claim to settle Question 5?** Lines 9, 32, and 37 explicitly give a negative answer to the question as read with the defined norm. Lines 9, 26, and 28 acknowledge uncertainty over intent. The report therefore claims a resolution of the literal inequality and leaves the intended reformulation uncertain. To make this distinction unambiguous, replace the final sentence of line 37 with “Theorem 1 rules out the displayed inequality under either unsquared \(L^2\) interpretation of the distance. The authors’ intended convention is unclear.”

## 2. Theorem 1 — CORRECT, PROVED

### Lines 41–54 — construction and regularity

On \(0\le t\le1\),
\[
h'(t)=3t^2-2t^3,\qquad h''(t)=6t(1-t).
\]
The triples \((h,h',h'')\) at \(0,1\) are respectively \((0,0,0)\) and \((1/2,1,0)\), matching both exterior pieces. Thus \(h\in C^2\), \(h'\) increases from 0 to 1, \(0\le q=h''\le3/2\), and \(\int q=1\).

Writing \(z=x-R\) gives
\[
f_R=-\int_{z-2}^z h'(u)\,du,\qquad
f_R'=h'(z-2)-h'(z),\qquad
f_R''=q(z-2)-q(z).
\]
The range is contained in \([-2,0]\), the derivative in \([-1,0]\), and the two curvature bumps have disjoint supports. The derivative equals \(-1\) for \(1<z<2\). Thus the Lipschitz constant really is 1.

### Lines 49 and 54–58 — mean negative curvature

The negative part is \(q(z)\). Therefore
\[
0<m_R:=\mathbb E\nu
=\int_0^1 6t(1-t)\varphi(R+t)\,dt
\le\varphi(R).
\]
The strict positivity justifies division later.

### Lines 50 and 60–72 — distance from every convex competitor

At \(R+t-1,R+t,R+t+1\) the values are \(0,-h(t),-t-1/2\) for \(0\le t\le1\). The chord joining \((0,0)\) to \((1,1/2)\) lies above \(h\), so the midpoint defect satisfies
\[
\delta(t)=\tfrac14+\tfrac t2-h(t)
=\tfrac14+\tfrac12t(1-t)(1+t-t^2)\ge\tfrac14.
\]
For \(e=g-f_R\), convexity gives
\[
\delta(t)\le \tfrac12e(R+t-1)-e(R+t)+\tfrac12e(R+t+1).
\]
The coefficient vector has squared norm \(3/2\). Hence the sum of the three squared errors is at least \(1/24\). Integration over \(t\in[0,1]\) covers three adjacent unit intervals with disjoint interiors. Since \(R-1\ge0\),
\[
\mathbb E e(X)^2\ge\varphi(R+2)\int_{R-1}^{R+2}e(x)^2\,dx
\ge\frac{\varphi(R+2)}{24}.
\]
This also covers competitors of infinite Gaussian squared error.

### Lines 52 and 74 — divergence and dimensions

For either competitor class,
\[
\frac{d(f_R)}{m_R}
\ge \frac{\sqrt{\varphi(R+2)/24}}{\varphi(R)}
=\frac{(2\pi)^{1/4}}{\sqrt{24}}
  \exp(R^2/4-R-1)\longrightarrow\infty .
\]
For \(f(x)=f_R(x_1)\), the Hessian is \(\operatorname{diag}(f_R''(x_1),0,\ldots,0)\). The operator norm of its negative part is \(\nu(x_1)\). Every line restriction of a convex competitor parallel to the first axis is convex. Tonelli’s theorem gives the identical lower bound after integrating over the other coordinates. In line 74, “at most one nonzero entry” would be literally accurate even where \(f_R''=0\).

## 3. Proposition 2 and Corollary 3 — CORRECT, PROVED

### Lines 78–86 — the correction \(c\)

For \(x\ge0\), \(c(x)=\int_0^x(x-s)\nu(s)\,ds\). For \(x<0\), it equals \(\int_x^0(s-x)\nu(s)\,ds\). Consequently \(c'(x)=\int_0^x\nu(s)\,ds\) on both sides, \(c(0)=c'(0)=0\), and continuity of \(\nu\) gives \(c''=\nu\) also at zero. No derivative of \(\operatorname{sign}x\) is needed.

### Line 92 — the same competitor works for all three bounds

Set \(H=f'+c'\) and let \(P\) be projection onto \([-L,L]\). Then \(H'=(f'')_+\ge0\), so \(P\circ H\) is continuous and nondecreasing. Define
\[
g(x)=f(0)+\int_0^x P(H(t))\,dt .
\]
This makes \(g\) convex and \(L\)-Lipschitz. Since \(P(f')=f'\), the projection inequality gives \(|g'-f'|\le |c'|\). On each half-line \(c'\) has constant weak sign, and integrating its absolute value along the segment from 0 to \(x\) gives \(c(x)\). The bound \(|g'-f'|\le2L\) gives the other estimate. Thus
\[
|g(x)-f(x)|\le\min\{c(x),2L|x|\}.
\]

### Lines 88 and 94 — part (a)

Write \(Q(s)=\int_s^\infty\varphi(x)\,dx\). For \(s\ge0\),
\[
\int_s^\infty(x-s)\varphi(x)\,dx=\varphi(s)-sQ(s)\le\varphi(s).
\]
Tonelli on the two half-lines gives
\[
\mathbb E c(X)=\int_0^\infty
   [\nu(s)+\nu(-s)]\,[\varphi(s)-sQ(s)]\,ds
\le\mathbb E\nu(X).
\]
The integrands before subtraction are nonnegative, so infinite curvature expectation causes no issue.

### Lines 89 and 96 — part (b)

The odd-extension argument is correct. There is a minor omitted integrability justification when applying Gaussian Poincaré first to \(c\). The following supplies it without assuming that \(c,c'\in L^2(\gamma)\) in advance.

For \(u\in C^1[0,\infty)\) with \(u(0)=0\), Cauchy–Schwarz gives
\[
u(x)^2\le x\int_0^x u'(s)^2\,ds .
\]
Integration and Tonelli give directly
\[
\int_0^\infty u^2\varphi
\le\int_0^\infty u'(s)^2\!\int_s^\infty x\varphi(x)\,dx\,ds
=\int_0^\infty u'^2\varphi .
\]
Apply this to \(c'\), then to \(c\), and to the corresponding derivatives of \(x\mapsto c(-x)\). Both functions and their first derivatives vanish at zero where required. Adding the two estimates gives
\[
\mathbb E(f-g)^2\le\mathbb E c^2\le\mathbb E\nu^2.
\]
If \(\mathbb E\nu^2=\infty\) the assertion is automatic. I classify line 96 as **CORRECT** with a suggested clarification. The direct half-line proof also removes the need for a Sobolev-domain qualification.

### Lines 90 and 98 — part (c)

Multiplying the two nonnegative bounds on \(|f-g|\) gives \((f-g)^2\le2L|x|c(x)\). Using \(-\varphi'(x)=x\varphi(x)\),
\[
\int_s^\infty x(x-s)\varphi(x)\,dx
=[-(x-s)\varphi(x)]_s^\infty+Q(s)=Q(s).
\]
For \(s\ge0\),
\[
\frac{Q(s)}{\varphi(s)}
=\int_0^\infty e^{-st-t^2/2}\,dt
\le\int_0^\infty e^{-t^2/2}\,dt=\sqrt{\pi/2}.
\]
The two half-lines therefore give
\[
\mathbb E|X|c(X)=\int_0^\infty[\nu(s)+\nu(-s)]Q(s)\,ds
\le \sqrt{\pi/2}\,\mathbb E\nu .
\]
Multiplication by \(2L\) yields the stated \(\sqrt{2\pi}\,L\). This proves the constant as an upper bound. The report makes no claim that it is the least possible constant.

### Lines 100–104 — Corollary 3 and exponent optimality

Take the infimum and square root in part (c). For each fixed \(\alpha>1/2\), Theorem 1 gives
\[
\frac{d_{\mathrm{conv}}^1(f_R)}{m_R^\alpha}
\ge\frac{(2\pi)^{\alpha/2-1/4}}{\sqrt{24}}
  \exp\!\left(\frac{2\alpha-1}{4}R^2-R-1\right).
\]
The quadratic coefficient is positive and \(m_R\to0\). Thus no uniform finite constant works with a larger exponent, even in the bounded \(C^2\) family of Theorem 1. The same argument works for the distance to all convex functions.

## 4. Independent computation and audit of the supplied output

**COMPUTED.** I wrote `moments.py` independently, evaluated every integer \(1\le R\le30\) at 90 and 130 decimal digits, and compared all six reported quantities between the two runs. Every relative difference was below \(10^{-55}\). This is a precision comparison, not a certified quadrature error bound. I also evaluated the midpoint defect with rational arithmetic for all 998 points \(k/997\), \(0\le k\le997\), obtaining minimum \(1/4\).

The method uses \(M_k(a,b)=\int_a^b(x-a)^k\varphi(x)\,dx\). I computed \(M_0\) from complementary error functions, \(M_1=\varphi(a)-\varphi(b)-aM_0\), and for \(k\ge2\)
\[
M_k=(k-1)M_{k-2}-aM_{k-1}-(b-a)^{k-1}\varphi(b),
\]
with zero boundary term at infinity. For \(M=M(R,R+1)\) and \(T=M(R+1,\infty)\), the formulas are
\[
m_R=6(M_1-M_2),\qquad
U_R^2=M_6-M_7+\tfrac14M_8+T_2+T_1+\tfrac14T_0.
\]
Here \(U_R=\|h(X-R)\|_2\) because the competitor in line 108 cancels the second hinge. It is convex and 1-Lipschitz. Write \(B_R=\sqrt{\varphi(R+2)/24}\).

| \(R\) | \(m_R\) | \(B_R\) | \(U_R\) | \(B_R/m_R\) |
|---:|---:|---:|---:|---:|
| 4 | 2.476713168e−5 | 1.591105859e−5 | 5.636768437e−4 | 0.6424263736 |
| 8 | 3.446546169e−16 | 1.790553758e−12 | 6.761229929e−10 | 5195.211874 |
| 15 | 1.264043912e−51 | 5.402230301e−33 | 3.541367179e−28 | 4.273767906e18 |
| 20 | 7.404127230e−90 | 3.636780601e−54 | 1.414819334e−47 | 4.911828886e35 |
| 30 | 9.141116912e−199 | 8.530255606e−113 | 1.920417375e−102 | 9.331743252e85 |

- **CORRECT, lines 108–114**, for the displayed table and the analytic interpretation of both bounds. **GAP, line 108**, if “\(R=1,\ldots,30\)” means every integer. `programs/verify.py:17` runs only \(1,2,4,6,8,10,15,20,30\). List the nine values or change the loop.
- **WRONG at the printed precision, `output/verify.txt:9–11`.** At \(R=15\) the file gives \(3.54181\times10^{-28}\) for \(U_R\). At \(R=20\) it gives \(7.40374\times10^{-90}\) for \(m_R\). At \(R=30\) it gives \(1.9184\times10^{-102}\) for \(U_R\). The table above gives the corrected values. Recompute the dependent ratios as well. I reproduced the supplied values by running the original program. Its lines 19 and 21 integrate very small unscaled quantities at 40 decimal digits. Factoring out \(\varphi(R)\) and integrating against \(e^{-Rt-t^2/2}\) at 50 digits independently reproduced the moment results for \(R=15,20,30\) to 13 significant digits. This repair also avoids subtracting the two translated hinges in the upper-bound integral.
- **CORRECT as a numerical report, line 116.** I reran the supplied 150 trials and obtained maxima \(0.7504166163,\ 0.5159755924,\ 0.5727759226\), with 4,059 detected violations in the half-correction control. The piecewise linear derivatives have corners, and the code estimates curvature by grid differences. These are discrete checks of the construction. The \(C^2\) theorem rests on the proof above.

## 5. Prior work and search limitations

**COMPUTED / source inspection, 2026-12-26 JST.** No earlier answer to this particular question surfaced in the material inspected. The following records the coverage and the blocks. I make no claim of novelty or of an exhaustive citation list.

### DataCite

Live DataCite API and Commons requests were inaccessible through the web tool. I inspected the saved DataCite response bodies and decoded their recorded queries. The successful description searches were `"distance to convexity" AND Hessian` (0), `"distance to convexity"` (2), `convex* AND Hessian AND Gaussian AND counterexample` (11), `"convex functions" AND "negative part" AND Hessian` (0), `"2511.11498"` (0), `"testing convex functions"` (2), and `"Gaussian distance" AND convex*` (6). The title query `"convex functions" AND testing` returned 2. The last title search and the testing-phrase search returned the arXiv and proceedings records of the source itself. The two distance-phrase hits concerned approximate submodularity. I inspected the other returned titles and found no apparent answer. Two overload responses were excluded from the counts. The saved source records have zero indexed citations, which is insufficient to establish citation coverage. [arXiv DOI](https://doi.org/10.48550/arXiv.2511.11498) · [Proceedings DOI](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2026.62) · [Approximate submodularity record](https://arxiv.org/abs/2010.02912)

### Citing papers and wider search

I checked the three identifiers at line 122 against their PDFs, including the passages citing the source. The following are the citation contexts.

| Citing paper | Location and use of the source |
|---|---|
| [Efficient Proper Agnostic Learning of Halfspaces](https://arxiv.org/pdf/2611.02344#page=12) | p. 11, prior proper agnostic learners for Lipschitz convex functions |
| [Proper Agnostic Learning of Functions of Halfspaces under Gaussian Marginals](https://arxiv.org/pdf/2605.27594#page=3) | p. 2, history of matching proper and improper learning runtimes |
| [Sandwiching Polynomials for Geometric Concepts with Low Intrinsic Dimension](https://arxiv.org/pdf/2602.24178#page=1) | Introduction, low-degree polynomial approximation in learning |

The PDF searches for “Hessian” returned no matches in the three papers. I found no proposed solution in those citation contexts. Direct Semantic Scholar and OpenAlex API lookups were unavailable through the web tool, and the saved OpenAlex response reports an exhausted quota. I could verify the three citations individually but could not independently establish that the list was complete.

I also searched the web and indexed arXiv material using the identifier, the exact title, author names, “Question 5”, “distance to convexity”, “distance to convex functions”, “negative part”, “Hessian”, “Gaussian”, “directed Poincaré”, and “testing convexity” in combinations. The directed inequalities I located concern first derivatives and monotonicity. The analogy is relevant to line 28, but those statements alone do not give the reported convexity estimates. [Directed Poincaré inequalities](https://arxiv.org/abs/2307.02193) · [Directed isoperimetry and monotonicity testing](https://arxiv.org/abs/2404.17882)

### GitHub

I searched indexed code in the seven repositories below for the identifier, exact paper title, “distance to convexity”, “Marcussen”, “Gaussian distance to convexity”, and related Hessian wording. I searched issues and pull requests by repository for the identifier, “distance to convexity”, “Marcussen” with “convex”, and “convexity” with “Gaussian”. I also searched globally for the exact title in issue and pull-request titles and bodies.

- [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing)
- [lefttosolve2/open-math-agents](https://github.com/lefttosolve2/open-math-agents)
- [aadrianvv/kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop)
- [AccelerateHumanity/open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm)
- [Okidoki9903/unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues)
- [google-deepmind/formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025)
- [google-deepmind/formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)

The exact-title issue hits were two arXiv digests. The apparent distance-phrase hit in trureturing concerned a Nyman problem. The unsolved-science Gaussian/convexity hit was a catalogue audit. I found no relevant solution among the returned matches. A combined code query for `"2511.11498v2"` hit HTTP 429. Broad numerical and Hessian queries reached the result cap. The search covered indexed results and has those limitations. [First digest](https://github.com/Greenteagodie/DailyArXiv/issues/43) · [Second digest](https://github.com/mpoppel/qml-paper-filter/issues/45) · [Nyman issue](https://github.com/the-omega-institute/trureturing/issues/42955) · [Catalogue audit](https://github.com/Okidoki9903/unsolved-science/issues/4)

**Line 122 — CORRECT as a bounded search report, GAP as support for line 37.** The three citation contexts can now replace the title-only screening. The higher-dimensional status needs the narrower wording given above. The review also supersedes the “not reviewed” status for Proposition 2 and Corollary 3 at lines 5 and 76 and in `README.md:7`.
