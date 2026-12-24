**Referee report**

**Theorem C is PROVED**, under the inherited conventions that graphs are finite, simple, and connected, and orders are admissible: every vertex after the first has an earlier neighbour. I found no error affecting the new threshold \(45\).

References below are to the submitted `NOTE.md` and `constants_b.py`, unless another file is specified.

| Requested item | Verdict |
|---|---|
| Section 2, inequalities (2), (3), and Proposition 1 | **PROVED** |
| Lemma 4 | **PROVED** |
| Long-interval counting and the sufficient finite conditions | **PROVED** |
| `constants_b.py`, invocation `58 1000 45 90 v` | **CORRECT**, with exact finite verification |
| Compatibility with the repairs and qualifications in ANS-590 | **PROVED / compatible** |

The details below supply some intermediate arguments that are compressed in the note, especially positivity of denominators, the tail count, and conservative substitution of rational constants.

**1. Extra boundary edges and the small-step bound — PROVED**

References: `NOTE.md`, lines 7–25.

Assume \(T\ge1\). Every nonroot candidate set contains \(w_i\), and the root candidate set contains \(u_1\), so all the chosen vertices \(x_i\) exist. Since \(D_i\) is the maximum degree among the selected endpoints in interval \(I_i\), every selected half-edge incident with that interval contributes at least \(1/D_i\).

The neighbourhood decomposition gives
\[
D_i\le s_i-1+p_i+q_i,\qquad q_i<\varepsilon D_i,
\]
and hence
\[
(1-\varepsilon)D_i\le s_i-1+\bar p_i.
\]
Thus (1) is correct.

For later use, condition (S) also implies
\[
\delta>\frac1\varepsilon.
\]
Indeed, \(1/\varepsilon-\theta>0\), so (S) forces \(\beta-\theta\varepsilon>0\), and
\[
\delta\ge
\frac{1/\varepsilon-\theta}{\beta-\theta\varepsilon}
>\frac1\varepsilon.
\]

Fix a parent \(a\), and consider a child \(j\), with \(m\) children remaining from \(j\) onward. At cut \(t_j\):

- The inside half-edges of their selected edges contribute at least \(m/D_a\).
- Their outside half-edges, except that of \(e_j\), contribute at least
  \(\sum_{l>j,\ a(l)=a}1/D_l\).
- The edges from \(S_{t_j}\) to \(x_j\), together with \(e_j\), provide at least \(\bar p_j\) outside half-edges in \(I_j\), each contributing at least \(1/D_j\).

The last assertion covers both possibilities. If \(x_j=w_j\), the \(p_j\) incoming edges already include \(e_j\). If \(x_j\ne w_j\), the outside half-edge of \(e_j\) is distinct from those incident with \(x_j\).

These counted half-edges are distinct. Sharing a vertex does not identify different half-edges. Consequently,
\[
A_{t_j}\ge
r_m+\frac{\bar p_j-1}{D_j},
\]
which proves **(2)**.

For **(3)**, write
\[
\pi=\bar p_j-1,\qquad D=D_j,\qquad r=r_m.
\]
Then
\[
0\le\pi\le D(\varepsilon-r),
\]
and
\[
y_j+\theta\pi+\frac{\alpha}{r}
\le
\frac1{r+\pi/D}+\theta\pi+\frac{\alpha}{r}.
\]
The right side is convex in \(\pi\), so its endpoints suffice.

At \(\pi=0\), the required bound is precisely the Cauchy–Schwarz estimate underlying Lemma 3. For the first child,
\[
\alpha D_a+\beta D
\ge\frac{1+\alpha}{1/D_a+1/D}
=\frac{1+\alpha}{r_1}.
\]
For subsequent children,
\[
\frac{\alpha}{r_{m-1}}+\beta D
\ge\frac{1+\alpha}{r_{m-1}+1/D}
\ge\frac{1+\alpha}{r_m}.
\]

At \(\pi=D(\varepsilon-r)\), using \(Dr\ge1\), the bound is
\[
\begin{aligned}
\frac1\varepsilon+\theta D(\varepsilon-r)+\frac{\alpha}{r}
&\le
\frac1\varepsilon+\theta\varepsilon D-\theta+\frac{\alpha}{r}\\
&\le \beta D+\frac{\alpha}{r}.
\end{aligned}
\]
The second inequality follows from (S), \(D\ge\delta\), and
\(\beta-\theta\varepsilon>0\). Finally,
\[
\frac{\alpha}{r_m}\le\frac{\alpha}{r_{m-1}},
\]
or, in the first-child case, \(\alpha/r_1\le\alpha D_a\). This proves (3), including its first-child convention.

Summing over the children of one parent telescopes the remainder terms. Summing over parents, and adding the nonnegative unused root and leaf budgets, gives
\[
\sum_{j=1}^{T}y_j+
\theta\sum_{i=0}^{T}(\bar p_i-1)
\le
(\alpha+\beta)\sum_{i=0}^{T}D_i
=
\phi\sum_{i=0}^{T}D_i.
\]
Here \(\bar p_0=1\), since \(S_{t_0}=\varnothing\). Thus (4) is correct.

Combining this with (1),
\[
\sum_{j=1}^{T}y_j\le\theta n.
\]
More precisely, for
\[
h_i=s_i-1+\bar p_i-(1-\varepsilon)D_i,
\]
the same argument gives the stronger global allocation
\[
\boxed{\displaystyle
\sum_{j=1}^{T}y_j
\le\sum_{i=0}^{T}\theta(s_i-h_i).
}
\]
This is the allocation subsequently used in Section 4. The improvement to denominator \(1-\varepsilon\) is therefore justified.

**2. Lemma 4 — PROVED**

References: `NOTE.md`, lines 28–33.

First, its denominators are positive in the application. If \(p\ge1\), then
\[
s-1-h=(1-\varepsilon)D-p>(1-2\varepsilon)D>0.
\]
If \(p=0\), then
\[
s-1-h=(1-\varepsilon)D-1>0,
\]
using \(\varepsilon D>1\) and \(\varepsilon<1/2\). In particular, \(s-h>0\).

Suppose \(x\notin S_k\). At most \(m'-1\) neighbours of \(x\) lie in the uninformed portion of its interval, and \(q<\varepsilon D\) lie after the interval. Therefore the number \(N_b\) of informed neighbours satisfies
\[
N_b\ge(1-\varepsilon)D-m'+1=m+\bar p-h.
\]
It follows that
\[
A_k\ge
(1-\varepsilon)\frac{m+\bar p-h}{s-1+\bar p-h}.
\]
This expression is nondecreasing in \(\bar p\), because its derivative has the sign of \(m'-1\). Setting \(\bar p=1\) proves
\[
A_k\ge L_1.
\]

Suppose instead that \(x\in S_k\). Counting neighbours outside \(S_k\) gives
\[
A_k\ge1-\frac{p+m-1}{D}.
\]
For \(p\ge1\), substitute
\[
D=\frac{s-1+p-h}{1-\varepsilon}.
\]
When \(m<s-h\), the resulting expression decreases with \(p\). The constraint \(p<\varepsilon D\) gives
\[
p<
\frac{\varepsilon(s-1-h)}{1-2\varepsilon}.
\]
Substitution of this limiting value yields
\[
1-\varepsilon-\frac{(m-1)(1-2\varepsilon)}{s-1-h}
=
\varepsilon+
\frac{(1-2\varepsilon)(m'-h)}{s-1-h}
=L_2.
\]
For \(p=0\), the neighbour-count bound is at least the corresponding expression with \(p=1\); the same comparison is permitted because \(\varepsilon D>1\).

If \(m\ge s-h\), then \(m'\le h\), and consequently \(L_2\le\varepsilon\).

Together with the stated assumption \(A_k\ge\varepsilon\), these arguments prove
\[
\boxed{\displaystyle
A_k\ge\max\{\varepsilon,\min(L_1,L_2)\}.
}
\]
No maximum-degree assumption enters this argument.

**3. Window bounds and long-interval counting — PROVED**

References: `NOTE.md`, lines 35–45.

Put \(d=\delta+1\) and
\[
c_m=\frac{m(d-m)}{\delta}.
\]

The window bound is valid for partial as well as full windows. If the minimum occurs with \(a\) positions to its left and \(b\) to its right, then \(a+b\le\delta\). The left distances use indices \(1,\ldots,a\); symmetry \(c_m=c_{d-m}\) maps the right distances to indices \(d-b,\ldots,\delta\). These sets are disjoint. Their reciprocal bounds are therefore at most the largest \(a+b\) terms from the full multiset.

For fixed \(\mu\), sorting the \(c_m\) increasingly selects those largest terms. Between consecutive breakpoints \(c_m/2\), the objective is convex; beyond the largest breakpoint it decreases. Thus its maximum over \(\mu\ge\lambda\) occurs at \(\lambda\) or at an eligible breakpoint. This justifies the finite computation of \(G_{\mathrm{ln}}(\lambda)\).

For a long interval, the middle windows have starts
\[
a_j=jd,\qquad j=1,\ldots,N,
\]
and ends
\[
b_j=\min((j+1)d-1,s-1-\delta).
\]
Their exact number is
\[
N=\left\lceil\frac{s-1-2\delta}{d}\right\rceil
=\left\lfloor\frac{s}{d}\right\rfloor-1
\le\frac{s}{d}-1.
\]

Both \(L_1\) and \(L_2\) decrease as \(h\) increases. Across a window, \(L_1\) increases with the position and \(L_2\) decreases. Hence the stated bound
\[
\lambda=\max\{\varepsilon,\min(L_1(a_j),L_2(b_j))\}
\]
is correct. Evaluating its rate lower bound at \(h_0+1\), and the available budget at \(h_0\), conservatively covers every \(h\in[h_0,h_0+1)\).

For the infinite tail, fix a level \(\ell>\varepsilon\), and write
\[
u=\frac{\ell}{1-\varepsilon},
\qquad
v=\frac{\ell-\varepsilon}{1-2\varepsilon}.
\]

Failure of the left bound means
\[
L_1(a_j)<\ell
\quad\Longrightarrow\quad
a_j+1<h+u(s-h).
\]
Since starts are positive multiples of \(d\), the number of such windows is at most
\[
\frac{h+u(s-h)}d.
\]

Failure of the right bound means
\[
L_2(b_j)<\ell
\quad\Longrightarrow\quad
s-b_j<h+v(s-1-h).
\]
The regular window ends are spaced by \(d\); shortening the final window contributes at most one extra window. Therefore their number is at most
\[
\frac{h+v(s-1-h)}d+1.
\]

Taking the union proves the count in line 45:
\[
\boxed{\displaystyle
\#\{\lambda<\ell\}
\le
\frac{(u+v)s+(2-u-v)h-v}{d}+1.
}
\]

Let \(g_j\) be conservative, nonincreasing bounds for the full-window costs at levels \(\ell_j\), and put \(\Delta_j=g_{j-1}-g_j\ge0\). The layer decomposition gives
\[
R\le C_0+C_s s+C_h h,
\]
where
\[
\begin{aligned}
C_0&=2P_\varepsilon-g_K+
 \sum_j\Delta_j\left(1-\frac{v_j}{d}\right),\\
C_s&=\frac{g_K+\sum_j\Delta_j(u_j+v_j)}d,\\
C_h&=\frac{\sum_j\Delta_j(2-u_j-v_j)}d.
\end{aligned}
\]
These are precisely the coefficients computed by `constants_b.py`, lines 31–35.

Consequently,
\[
C_h\le\theta,\qquad C_s<1-\theta,
\]
and
\[
C_0+\frac53\le(1-\theta-C_s)s_0
\]
are sufficient for every \(s\ge s_0\). Indeed,
\[
\theta(s-h)+R+\frac53
\le
(\theta+C_s)s+C_0+(C_h-\theta)h+\frac53
\le s.
\]
This validates the reduction to \(h=0\) and \(s=s_0\).

The separate \(T=0\) argument is also correct. For long intervals, \(n\ge(N+1)d\), so
\[
G(\varepsilon)\le d,\qquad
2P_\varepsilon+G(\varepsilon)+\frac53\le2d
\]
imply
\[
2P_\varepsilon+NG(\varepsilon)\le n-\frac53.
\]
For short intervals, the checked condition with the additional positive allocation \(\theta n\) is stronger than necessary.

For \(T\ge1\), summing the certified interval inequalities yields
\[
F\le n-\frac53(T+1)\le n-\frac53.
\]

**4. `constants_b.py`: conditions and arithmetic — CORRECT**

The documented invocation checks the required conditions.

- **Lines 6–7:** the rational bounds
  \[
  \phi<\frac{6181}{10000},\qquad
  \beta>\frac{4472}{10000}
  \]
  are established by exact squaring.
- **Lines 11–12:** condition (S) and the endpoint costs are checked conservatively.
- **Lines 14–24:** window costs are bounded using the breakpoint argument above, with upward rounding.
- **Line 26:** both \(T=0\) long-interval conditions are checked.
- **Lines 28–29:** all short-interval conditions are checked.
- **Lines 31–39:** the infinite-tail slopes and starting point are checked.
- **Lines 41–50:** every intervening integer size is covered, including all necessary real-\(h\) bins.

Two rounding details deserve explicit mention.

First, set
\[
\theta_+=\frac{6181}{9420},
\qquad
\gamma_+=1-\theta_+=\frac{3239}{9420}.
\]
The condition-(S) comparison is conservative because, throughout the documented range, \(\varepsilon\delta>1\):
\[
\beta\delta-\theta(\varepsilon\delta-1)-\frac1\varepsilon
\ge
\beta_-\delta-\theta_+(\varepsilon\delta-1)-\frac1\varepsilon.
\]
Also, replacing \(\theta(s-h)\) by \(\theta_+(s-h)\) is legitimate because \(s-h>0\), as proved above.

Second, the direct checks use an upward-rounded cost, a downward-rounded \(\gamma_+\), and a downward-rounded saving \(\theta_+h_0\). The grid indices in line 48 are exact integer floors of rational rate bounds. Thus every approximation weakens the certificate.

For indices above \(1/2\), line 21 retains some candidate values below the requested lower bound. This only overestimates the window cost; it cannot create a false pass.

All pass/fail decisions use integers or `Fraction`. The floating-point conversions in line 38 affect printed diagnostics only.

The stopping rule in line 44 is sound: once the uniform \(G(\varepsilon)\) cost is paid for at \(h_0\), it remains paid for at every larger \(h\), since the available saving increases.

**5. Exact verification performed**

I reran
```text
constants_b.py 58 1000 45 90 v
```
The process exited with status **0**. All **93 result lines** matched the submitted output exactly, including
```text
eps 29/500 delta 45 .. 90 | fails: []
```

I also wrote `independent_certificate.py`, which imports no author module. It independently constructs the rational window envelopes, rounds total candidate costs at scale \(10^9\), derives the tail coefficients, and checks the finite interval conditions with integer arrays. This differs from the author’s per-term rounding at scale \(10^{12}\).

| Independent exact check | Completed range or count |
|---|---:|
| Degree parameters | \(45\le\delta\le90\), 46 cases |
| Short-interval inequalities | 3,151 |
| Intermediate long-interval sizes | 14,077 |
| Real-\(h\) bins | 7,293,142 |
| Window-bound evaluations within those bins | 584,924,845 |

All passed; the verifier exited with status **0**. All 46 independently calculated tail starting points matched the submitted output.

Selected starting points were:

| \(\delta\) | \(s_0\) |
|---:|---:|
| 45 | 6207 |
| 46 | 1993 |
| 50 | 580 |
| 60 | 247 |
| 70 | 176 |
| 85 | 136 |
| 90 | 128 |

At \(\delta=45\), independent diagnostic values were:

| Quantity | Approximate value |
|---|---:|
| Conservative condition-(S) slack | \(1.8262077\) |
| Full-window cost at \(\varepsilon\) | \(26.0503373\) |
| Minimum short-interval slack | \(5.3411481\) |
| Minimum directly checked long-interval slack | \(6.1929040\) |
| Tail coefficient of \(s\) | \(0.3408862094\) |
| Available slope minus tail slope | \(0.0029566776\) |
| Tail inequality slack at \(s_0=6207\) | \(0.0001172485\) |

These decimals are diagnostic displays; the comparisons were exact.

**Numerical corroboration from graph definitions.** Separately, `independent_graphs.py` constructed cut rates directly from edge sets, by adding each edge’s contribution over the interval of cuts it crosses. It used exact rational arithmetic and exact comparisons in \(\mathbb Q(\sqrt5)\).

It checked 100 admissible orders on trees of cliques, including 50 with minimum degree at least 45. Among the 71 orders having small cuts, it checked:

| Check | Count |
|---|---:|
| Small-cut intervals | 209 |
| Inequality (2) | 138 |
| Payment inequality (3) | 138 |
| Lemma 4 step bounds | 15,889 |
| Global payment and refined small-step allocation | 71 |

The cases included 108 intervals with \(p=0\) and eight with \(p\ge2\). All checks passed, and the program exited with status **0**. These finite graph checks corroborate the proof; they are not its justification.

Priority lowering with `nice` was denied by the environment, although the computations themselves continued and completed. I did not independently measure peak memory or certify the author’s resource figures.

**6. Interaction with ANS-590**

The new proof uses the already established two-cut inequality, separation of small cuts, selected-edge tree, and Cauchy–Schwarz remainder from Lemma 3. None requires modification.

The inherited qualifications remain:

- The old `steps.py` chain-order defect remains an error in that supplementary test. The new proof and `constants_b.py` do not use those permutations.
- The weighted-tree observations near \(0.533\) and \(0.594\) remain numerical or heuristic where ANS-590 classified them that way. The threshold-\(45\) proof does not depend on them.
- “Every order” must retain the admissibility convention. Selecting an earlier neighbour of \(w_j\) uses it essentially.
- The result is an orderwise bound for finite simple connected graphs. No claim of optimality of threshold \(45\) follows.

The note’s use of the old corollary for \(\delta\ge86\) is valid. There is also a simplification: every argument here permits \(\delta\) to be a **guaranteed lower bound** on all degrees, rather than the exact minimum. Therefore the independently verified \(\delta=45\) certificate already proves the result for every graph of minimum degree at least \(45\), without needing the old threshold-\(86\) certificate.

No conjectural step is needed for Theorem C. No novelty or exhaustive literature-search claim is made in this report.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a second note in Japanese (`NOTE.md`) and its programs, written before the text of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md); the note is not included, and the line numbers refer to it and to the programs of that time. Theorem C of the note is Theorem 1.4 of the paper, Proposition 1 is Lemma 5.2, Lemma 4 is Lemma 5.3, and Lemma 3 is Lemma 4.1. Condition (S) is (5.4), and (1), (2), (3), (4) are (5.5) to (5.8). The number $\varphi$ of the paper is written $\phi$ in the report. The program `constants_b.py` was rewritten as `min_degree.py`, which checks only $\delta=45$, as the last section of the report suggests, and the tests of the note were rewritten as `check_min_degree.py`. “The old corollary for $\delta\ge86$” is a result of the first note, see [ANS-590](ANS-590-codex-pp6.md); it is not used in the paper. The English text and the programs in their present form were reviewed in [ANS-597](ANS-597-codex-057-45-confirm.md). The programs and logs written for the review are not included. The request number and the name of a folder were removed, and the word “frozen” was replaced; nothing else was changed. The names of theorems, sections and programs of the paper in this note refer to version 1 of the paper. SHA-256 of the original report: `c4faf38c83009f7324c28b693b26d2dfe324689b4791ec55975259ef55f15b5b`.
