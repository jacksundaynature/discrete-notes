# REQ-464 — Referee report on Conjecture II for a complete core with pendant leaves

**Verdict: the three stated results are PROVED after the repairs below.**

Proposition 13.1 is correct. Theorem 13.2 needs an explicit clarification of the lossy-slot comparison. The refined model underlying Corollary 13.3 gives valid lower bounds for products, but two stronger interpretations of its justification are false. The frozen double-precision calculations alone leave a rigor gap; I repaired that gap with a separate certificate using exact rational model construction and outward-rounded logarithms.

References below are to the frozen `NOTE13.md`, unless a program is named.

| Claim or step | Reference | Verdict |
|---|---|---|
| Proposition 13.1 | Lines 9, 20–23 | **PROVED / CORRECT** |
| Individual stage bounds | Lines 27–34 | **PROVED / CORRECT** |
| Slot assignment | Line 36 | **PROVED**, with the construction below |
| Losses occur only in the final part | Lines 36–43 | **GAP in the stated explanation; repaired below** |
| Factorial estimate and reduction to (C2) | Lines 45–49 | **PROVED / CORRECT** |
| Corollary 13.3 for \(m\ge11\) | Lines 53–61 | **PROVED / CORRECT**, with elementary rational endpoint bounds below |
| Refined model for small \(m\) | Lines 64–67; `small.py` | **PROVED for products**, with corrected justification |
| “A core stage alone cannot be selected” for the actual paired stages | Line 66 | **WRONG literally**; an unnecessary assertion, repaired below |
| Coordinatewise domination by the refined model | Possible reading of `small.py`, lines 2–3 | **WRONG**; replace by domination of all smallest-product functions |
| Frozen numerical proof for small \(m\) | Lines 68, 75 | **GAP** from unbounded floating-point error; **repaired by a new certificate** |
| Conjecture I, continuous-time stochastic order, and bridge extension | Line 16 | **PROVED**, using the repaired Corollary 13.3 |

## 1. Proposition 13.1

**PROVED.**

Starting at a leaf can be reduced to starting at its core neighbour: interchange the first two vertices. Both first-stage rates are \(1\), and all later occupied sets agree.

Write \(V_k=DA_k\). While some core vertex remains unoccupied,
\[
V_k\ge p(m-p)\ge M.
\]
After the entire core is occupied, if \(i\) leaves remain, then
\[
V_k\ge i.
\]

Suppose \(J\) contains \(a\) stages after the core is complete. Their remaining-leaf counts are distinct positive integers, so their product is at least \(a!\). The other \(j-a\) selected values are at least \(M\). Hence
\[
\prod_{k\in J}V_k\ge a!M^{j-a}.
\]
For \(j\le M\),
\[
a!M^{j-a}\ge a!(a+1)\cdots j=j!.
\]
Therefore
\[
\prod_{k\in J}A_k\ge\frac{j!}{D^j}\ge\frac{j!}{N^j}.
\]

This proves exactly the stated range, without any restriction on the leaf attachment.

## 2. Theorem 13.2

### 2.1 Individual stage bounds

**CORRECT at lines 29–34.**

Before \(h\) is occupied,
\[
V\ge\kappa(pb+R).
\]
After \(h\) is occupied,
\[
V\ge b+r+\kappa((p-1)b+R).
\]
These follow directly from the degrees \(D\) at \(h\) and at most \(d_2\) at every other core vertex.

Consequently:

- A leaf at \(h\), before core completion, has value at least \(M+r\).
- A core birth before \(h\) has value at least \(\kappa pb\ge\kappa M\).
- A core birth after \(h\) has value at least
  \[
  r_0+b+\kappa(p-1)b.
  \]
  This is at least \(r_0+M\); for \(p\ge2\), it is also at least \(\theta=\kappa(M-1)\).
- Another leaf born before \(h\) has value at least \(\kappa(M+1)\).
- Another leaf born after \(h\), before core completion, has value at least
  \[
  r_0+\kappa M.
  \]

For the final phase, first replace the actual values by their lower bounds \(r+\kappa R\). Interchanging adjacent births “leaf at \(h\), other leaf” decreases the one intervening lower-bound value from
\[
r-1+\kappa R
\quad\text{to}\quad
r+\kappa(R-1).
\]
Repeated interchanges therefore give the stated lower multiset
\[
\{r_0+\kappa R:1\le R\le R_0\}\cup\{1,\ldots,r_0\}.
\]
The domination here really is coordinatewise after sorting.

### 2.2 Slot assignment

**CORRECT, with the following explicit construction supplementing line 36.**

The leaves at \(h\) fill the slots
\[
1,\ldots,r_0,\qquad M+r_0+1,\ldots,D.
\]
There remain exactly \(M\) slots \(r_0+1,\ldots,r_0+M\), and exactly \(M\) core-birth stages.

Use \(t\) final-phase other leaves to fill slots \(r_0+1,\ldots,r_0+t\), displacing \(t\) core stages to the extras.

If \(p_0=1\), reserve the \(p=1\) core stage for slot \(r_0+M\); the definition \(t\le M-1\) permits this. Every displaced core stage then has \(p\ge2\), and is at least \(\theta\).

If \(p_0\ge2\), every core stage is at least \(\theta\): before \(h\), it is at least \(\kappa M\); after \(h\), \(p\ge2\).

The other extras also have value at least \(\theta\). In particular, the unused final-phase leaves satisfy \(R\ge M\), whenever that class is nonempty.

The number of extras is
\[
t+(R_0-t)+(C'-R_0)=C'.
\]

### 2.3 Repair of the lossy-slot argument

**The explanation at lines 36–43 needs clarification. The theorem itself is correct.**

For a slot of ideal value \(s\), assigned to a core stage before \(h\), use the actual lower model value
\[
w_s=\min\{s,\kappa p(m-p)\}.
\]
Then
\[
\frac{w_s}{s}
\ge
\min\left\{1,\frac{p(m-p)}{d_2}\right\},
\]
because \(s\le D\).

A slot is genuinely reduced only when \(s>\kappa p(m-p)\). For such a slot,
\[
w_s=\kappa p(m-p)\ge\kappa M>\theta.
\]
Its ideal value is also greater than \(\theta\).

This proves the needed assertion: **both endpoints of every genuine reduction lie strictly above \(\theta\)**. Thus the initial segment through all values at most \(\theta\) is unchanged by these reductions.

This distinction matters. Applying the weaker factor \(\min(1,pb/d_2)\) to a small slot can produce an artificial value below \(\theta\). The clipped value \(w_s\) avoids that problem.

For every \(j\), the product of the \(j\) smallest reduced model values is at least \(\lambda Q_j\): every individual reduction factor is at least its corresponding factor in \(\lambda\), and multiplying all such factors is conservative even when only some reduced entries are selected.

Before the final part, the reductions have no effect. In the final part, the estimate \(\lambda Q_j\) applies.

### 2.4 Product comparison and condition (C2)

**CORRECT after the preceding clarification.**

For the ideal multiset
\[
\{1,\ldots,D\}\cup\{\theta\}^{C'},
\]
the ratios
\[
\rho_j=\frac{Q_jN^j}{j!D^j}
\]
have exactly the behaviour described at lines 39–41:

1. Before the \(\theta\)-entries, \(\rho_j=(N/D)^j\ge1\).
2. Across the \(\theta\)-entries, the successive ratios decrease, so \(\log\rho_j\) is concave.
3. After them,
   \[
   \frac{\rho_j}{\rho_{j-1}}
   =\frac{(j-C')N}{jD}\le1.
   \]

Consequently \(\lambda\rho_N\ge1\) suffices for every \(j\).

The factorial estimate at line 45 is valid. An elementary justification is that
\[
s_k=\frac{k!e^k}{k^{k+1/2}}
\]
decreases, since
\[
\log(1+x)>\frac{2x}{2+x}\qquad(x>0).
\]
Therefore
\[
\rho_N
\ge
\left(\frac{M-1}{d_2}\right)^{C'}e^{C'}\sqrt{\frac DN}.
\]

Put
\[
a=1+\log\frac{M-1}{d_2}.
\]
Using \(D\ge d_2\),
\[
\log(\lambda\rho_N)
\ge
F(C')
=
\log\lambda+aC'-\frac12\log(1+C'/d_2).
\]
Condition (C2) is \(F(c_2)\ge0\). Since \(\log\lambda\le0\), it implies
\[
a\ge\frac{\log(1+c_2/d_2)}{2c_2}
\ge\frac1{2(d_2+c_2)}.
\]
Hence, for \(C'\ge c_2\),
\[
F'(C')=a-\frac1{2(d_2+C')}\ge0.
\]
Thus \(F(C')\ge0\), completing the proof.

**Theorem 13.2 is PROVED for every stated \(c_1\), without an additional size restriction.**

## 3. Corollary 13.3 for \(m\ge11\)

**PROVED by hand.**

The estimate for \(\lambda\), the expression \(G(c)\), and its strict concavity at lines 55–59 are correct. For \(M\ge10\), only \(p=1,2,M-1,M\) can contribute a nontrivial factor to \(\lambda\).

The endpoint monotonicity assertions are also correct. In particular,
\[
G(1)
=
1+3\log\frac{M-1}{M+1}
-\frac12\log\frac{M+2}{M+1}
\]
increases with \(M\).

In \(G(M)\), all variable terms increase with \(M\). For the less immediate one,
\[
\frac{d}{dM}\left[M\log(1-1/M)\right]
=
-\log\left(1+\frac1{M-1}\right)+\frac1{M-1}>0.
\]

The decimal endpoint evaluations can be replaced by elementary rational bounds, so this part needs no computer calculation.

At \(M=10\),
\[
G(1)=1-3\log(11/9)-\frac12\log(12/11)
>
1-\frac23-\frac1{22}
=\frac{19}{66}>0.
\]

Also,
\[
G(M)\big|_{M=10}
=
10-12\log2-12\log(10/9)-\frac12\log(3/2).
\]
The series
\[
\log2
=
2\sum_{r\ge0}\frac{3^{-(2r+1)}}{2r+1}
<
\frac23+\frac1{36}
=\frac{25}{36}
\]
and \(\log(1+x)<x\) give
\[
G(M)\big|_{M=10}
>
10-\frac{25}{3}-\frac43-\frac14
=\frac1{12}>0.
\]

Concavity now proves \(G(c)>0\) throughout \(1\le c\le M\), and therefore (C2).

The case \(c_2=0\) has diameter at most two, as stated.

## 4. The refined model for small \(m\)

### 4.1 The necessary comparison is a product comparison

The refined construction is valid, but its mathematical invariant should be stated precisely:

> For every \(j\), the product of the \(j\) smallest true stage values is at least the corresponding lower-model product.

Coordinatewise domination of the sorted values is stronger and can fail.

For example, take
\[
m=3,\qquad(c_1,c_2,c_3)=(4,1,0),\qquad D=6.
\]
Start at \(h\), occupy its four leaves, then the core vertex with one leaf, then the remaining core vertex, then the final leaf. The values \(DA_k\) are
\[
6,5,4,3,2,5,2.
\]
For the corresponding case \(p_0=1,R_0=1,r_0=0\), the refined model is
\[
1,2,3,4,5,6,\ 3+2\sqrt2.
\]
After sorting, the sixth true value is \(5\), whereas the sixth model value is \(3+2\sqrt2>5\).

Thus a coordinatewise reading of “dominate a model multiset” in `small.py`, lines 2–3, is **WRONG**. The product comparison used by the program remains valid.

### 4.2 The paired-stage argument

**The bound is correct; the justification at line 66 should be replaced as follows.**

For a paired final-phase leaf and displaced core stage, put
\[
u=r_0+R,\qquad
L=u+(\kappa-1)R,\qquad
K=u+\kappa(M-R)R.
\]
Here \(1\le R\le M-1\), so
\[
u\le L\le K.
\]

Define
\[
X_R
=
\min_{u\ge R+x_0D}
\frac{(u+(\kappa-1)R)(u+\kappa(M-R)R)}u.
\]
Then
\[
LK\ge uX_R,
\qquad
\min(L,K)\ge u\ge\min(u,X_R).
\]
Thus replacing the pair \((L,K)\) by \((u,X_R)\) decreases neither the one-entry nor the two-entry lower product.

This two-entry comparison remains valid after union with any other multiset: the minimum product of \(j\) entries is the minimum over the possibilities of choosing zero, one, or two entries from this pair. Repeating this operation proves the required full product comparison.

This argument does **not** require an ordering assertion about the actual paired stage values.

### 4.3 Counterexample to the literal ordering assertion

At line 66, the assertion that the leaf’s value is at most the core stage’s value is false if it refers to the actual stages.

Take
\[
m=3,\qquad(c_1,c_2,c_3)=(11,2,1),\qquad D=13.
\]
Use the order:

1. \(h\), followed by its eleven leaves;
2. the core vertex with two leaves, followed by those leaves;
3. the last core vertex, followed by its leaf.

The scaled rates are
\[
13,12,11,10,9,8,7,6,5,4,3,2,
\frac{43}{4},\frac{15}{2},\frac{17}{4},\frac{13}{3}.
\]
For the paired stages,
\[
V_{\text{core}}=\frac{17}{4}<\frac{13}{3}=V_{\text{leaf}}.
\]
Indeed, the four smallest values are
\[
2,3,4,\frac{17}{4},
\]
so this selection includes the core stage without the final leaf.

**Repair:** apply the preceding two-entry lemma to the lower bounds \(L,K\). Those lower bounds have \(L\le K\), and that is sufficient.

### 4.4 Grid intervals, losses, and the remaining extras

**CORRECT at lines 64–66 and `small.py`, lines 17–34.**

For \(2\le p_0\le M\), let
\[
t=\min(R_0,M),\qquad k=\min(t,p_0-1).
\]
Displace \(k\) pre-\(h\) core stages, using those with the smallest \(pb\). Pair the remaining \(t-k\) displaced core stages with the final leaves indexed \(R=1,\ldots,t-k\).

For the remaining pre-\(h\) stages, order their distinct values of \(b\) increasingly. Their rank is at most \(b\), so they can be assigned slots satisfying
\[
s\le r_0+\min(M,b+t).
\]
When \(r_0/D\in[x_0,x_1]\), this gives
\[
\frac{s}{D}\le\min(1,x_1+b'/D),
\qquad b'=\min(M,b+t).
\]
Consequently the loss factor
\[
\min\left(1,
\frac{pb/d_2}{\min(1,x_1+b'/D)}
\right)
\]
is valid.

The other normalized extras are also valid:

| Stage class | Lower bound divided by \(D\) |
|---|---:|
| Displaced pre-\(h\) core | \(pb/d_2\) |
| Unpaired final other leaf | \(x_0+R/d_2\) |
| Other leaf before core completion | \(\min((M+1)/d_2,\ x_0+M/d_2)\) |
| \(p_0=m\), final other leaf | \(1-M/D+R/d_2\) |
| \(p_0=m,R_0=0\), leaf of a core with \(r\) own leaves remaining | \((M+r)/d_2\) |

For \(p_0=m\), the base slots are exactly \(1,\ldots,c_1\). The \(M\) core stages are extras. In the \(R_0=0\) subcase, enumerating the remaining leaf partitions retains all required attachment information.

## 5. Uniform extension to all larger \(D\)

**The mathematical tail argument is correct. Its compressed explanation at line 67 needs the following details.**

### 5.1 Monotonicity of normalized extras

The only non-obvious extra is \(X_R/D\). Write
\[
a=\frac R{d_2}-\frac RD,\qquad
\beta=\frac{(M-R)R}{d_2},\qquad
\ell=x_0+\frac RD.
\]
Then
\[
\frac{X_R}{D}
=
\min_{v\ge\ell}\frac{(v+a)(v+\beta)}v.
\]

If the minimum is interior, its value is
\[
(\sqrt a+\sqrt\beta)^2,
\]
which increases with \(D\).

If it occurs at \(v=\ell\), its value is
\[
(\ell+a)\left(1+\frac\beta\ell\right).
\]
Here \(\ell+a=x_0+R/d_2\) is constant and \(\ell\) decreases, so this value also increases. The branches meet continuously.

All other normalized extras plainly do not decrease with \(D\). The loss factors also do not decrease, because their denominators \(\min(1,x_1+b'/D)\) do not increase.

### 5.2 Required-product bound

Write \(C=C'\), and suppose a smallest-product selection contains \(i\) base entries and \(e\) extras. Put
\[
w=\frac iN,\qquad \eta=\frac{e+1}{2N}.
\]
Then
\[
\begin{aligned}
\log\frac{(i+e)!D^i}{i!N^{i+e}}
&=
\sum_{r=1}^e\log\frac{i+r}{N}
-i\log\frac ND\\
&\le e\log(w+\eta)-wC.
\end{aligned}
\]
The first estimate is AM–GM; the second uses
\[
\log(N/D)\ge C/N.
\]

### 5.3 Why the tail test covers every later degree

Fix a threshold \(D_0\). Freeze the normalized extras and loss factors at their lower values for \(D_0\). They remain lower bounds at every \(D'\ge D_0\).

Let \(\delta\in\{0,M\}\) be the missing-base count, and let \(y_1\le\cdots\le y_E\) be the frozen normalized extras. Put \(N_0=D_0+C\), \(z_0=D_0/N_0\). Sorting gives the uniform lower bound
\[
w\ge
\max\left(
0,\,
\min(y_e,1-\delta/D_0)z_0-\frac1{N_0}
\right)
\]
when \(e>0\). The next unselected extra gives
\[
w\le\min(y_{e+1},1),
\]
or \(w\le1\) when every extra is selected.

The loss threshold gives the additional lower bound used in the lossy branch and the additional upper bound used in the loss-free branch.

Also \(\eta(D')\le\eta(D_0)\). Thus one maximizes a fixed concave upper bound
\[
e\log(w+\eta_0)-wC
\]
over an interval covering every later selection. Its stationary point is \(w=e/C-\eta_0\), clipped to that interval.

The truncation at \(w+\eta_0=1\) is conservative: the actual AM–GM argument is at most \(1\), and beyond that truncation the resulting upper envelope decreases.

This supplies the uniform argument needed by `small.py`, lines 43–55.

## 6. Rigorous computational repair

### 6.1 Status of the frozen double-precision calculation

**GAP as a rigorous certificate.**

Treating margins at most \(10^{-6}\) as failures is sensible, but does not itself bound floating-point error. Exact verification of the 14 rejected shapes does not certify the remaining accepted model cases.

A rigorous completion needs outward-rounded bounds or an explicit error analysis covering the arithmetic and decisions.

### 6.2 New certificate

I implemented the repair in the assigned working folder:

- `certify.py`: independent exact-rational construction of the refined cases and rigorous direct/tail checks;
- `conditions.py`: certified signs of (C2) and the additional reported initial ranges;
- `independent_exact.py`: exact verification from labelled vertices and adjacency sets;
- `certify_exact.out`, `certified_witnesses.json`, `conditions.out`, and `independent_exact.out`: retained results.

The certificate uses:

1. Exact rational model parameters and grid endpoints.
2. Integer square-root lower bounds for the paired extras.
3. Downward rounding of normalized extras and loss factors to multiples of \(10^{-12}\).
4. Seventy-digit Decimal division rounded outward, followed by correctly rounded logarithms expanded outward by one representable step.
5. Integer lower and upper logarithmic bounds scaled by \(10^{18}\).
6. Conservative widening of the tail optimization intervals.

No floating-point approximation is used to construct or accept a case in this certificate.

**Certified result:** all **545,480** model cases passed, apart from the same **14 graph shapes** requiring direct exact verification. The largest tail threshold was \(D=53\).

The frozen floating-point enumeration has 554,609 cases over these 18 parameter pairs. Exact rational deduplication merges mathematically identical cases that some floating-point string representations distinguish.

| \(M\) | Exceptional \(c_2\) | Certified model cases | Largest tail threshold \(D\) |
|---:|---|---:|---:|
| 2 | 1, 2 | 128 | 14 |
| 3 | 1–3 | 1,181 | 22 |
| 4 | 1–4 | 6,600 | 27 |
| 5 | 3–5 | 21,633 | 26 |
| 6 | 5, 6 | 46,630 | 25 |
| 7 | 6, 7 | 106,108 | 33 |
| 8 | 8 | 124,197 | 42 |
| 9 | 9 | 239,003 | 53 |

The smallest certified margin among the nontrivial direct and tail tests was at least
\[
\frac{49\,848\,990\,957\,673}{10^{18}}
>4.9848\cdot10^{-5}.
\]
Unpenalized selections containing only an initial base prefix are handled analytically; this number is not asserted to be a uniform positive margin for every \(j\) as \(D\to\infty\).

### 6.3 Independent exact verification of the 14 exceptions

The independent checker constructs the actual graph, retains individual labelled leaves, permits every starting vertex, and advances occupied subsets. It does not use the supplied active-core state representation.

For each occupied set and each number of selected stages, it retains the minimum product over histories reaching that set. The rate is computed directly as
\[
A(S)=\sum_{v\in S}\frac{|N(v)\setminus S|}{d(v)}
\]
using rational arithmetic.

The 14 shapes are:

| \(M\) | Leaf-count vectors |
|---:|---|
| 2 | \((1,1,0)\); \((a,2,0)\) for \(a=2,3,4,6\); \((2,2,1)\); \((2,2,2)\) |
| 3 | \((2,2,0,0)\); \((3,3,0,0)\); \((3,3,1,0)\); \((4,3,0,0)\); \((5,3,0,0)\); \((7,3,0,0)\) |
| 4 | \((4,4,0,0,0)\) |

All passed for every \(j\). The smallest exact ratio was
\[
\min\frac{P_jN^j}{j!}=\frac54,
\]
attained for \((6,2,0)\) at \(j=1\).

Thus the certified model checks and independent exact exceptions complete the small-\(m\) proof.

**Corollary 13.3 is PROVED with this computational repair.**

### 6.4 Other computations actually repeated

I also obtained the following fresh results:

- The original double-precision model enumeration over the 18 exceptional parameter pairs: 554,609 cases, the same 14 exceptional shapes, maximum threshold \(D=53\).
- `two.py`: all 304 shapes in its stated ranges passed. Its output matched the frozen `two.out` byte for byte.
- `val2.py`: 482,223 comparisons, no detected violations; controls reproduced \(0,520,5239,2440\). Its output matched the frozen `val2.out` byte for byte.

These double-precision validation comparisons remain **numerical evidence**, separate from the new certificate.

`conditions.py` certified the signs of (C2) for all 44 pairs \(2\le M\le9,\ 1\le c_2\le M\), confirming exactly the 18 failures listed in the note. It also certified the reported initial ranges:
\[
(M,c_{2,\max})=(20,27),(50,78),(100,164),(1000,1711),
\]
including failure at the next integer in each case.

## 7. Consequences

### 7.1 Conjecture I and stochastic ordering

**PROVED from the repaired Corollary 13.3 and release-v2 Lemma 2.2.**

For each admissible order, let \(a_1\ge\cdots\ge a_N\) be the sorted reciprocal rates. Conjecture II gives
\[
\prod_{i=1}^j a_i\le\frac{N^j}{j!}.
\]
The comparison means \(N,N/2,\ldots,N/N\) are the independent exponential-spacing means for the maximum of \(N\) independent exponentials of mean \(N\).

Lemma 2.2 therefore gives
\[
\sum_{k=1}^N\frac1{A_k}\le NH_N
\]
for every order and
\[
\tau(G,v)\le_{\rm st}\max(E_1,\ldots,E_N),
\qquad E_i\ \text{independent, mean }N,
\]
for every starting vertex.

Consequently
\[
T(G,v)\le nNH_N.
\]

This strengthens Corollary 6.5 on its stated attachment class. The stochastic assertion concerns continuous time; the displayed mean relation gives the corresponding discrete-time expectation bound.

### 7.2 Extension through bridges

**PROVED**, provided the condition is imposed on the paper’s **pieces**, including their pendant representatives of bridges.

Suppose every piece has diameter at most two or is a complete core with pendant leaves satisfying \(c_2\le m-1\).

Induct on the number of vertices. If every bridge has a leaf endpoint, Lemma 3.3(a) identifies the graph with one of its pieces, so Conjecture II holds by the diameter-two result or the repaired Corollary 13.3.

Otherwise cut a bridge without a leaf endpoint. Both augmented sides are smaller. Their pieces are original pieces or single edges, so the induction hypothesis applies. Proposition 3.2 transfers Conjecture II to the original graph.

Lemma 2.2 then supplies Conjecture I and the same continuous-time stochastic comparison.

## 8. Required amendments to the note

1. **Lines 36–43:** define the pre-\(h\) slot lower value as
   \[
   \min\{s,\kappa p(m-p)\}.
   \]
   Explain that every genuine reduction has both its ideal and reduced values above \(\theta\).

2. **Line 66:** remove the assertion about the ordering of actual paired stages. Replace it with the two-entry product comparison in Section 4.2 of this report.

3. **`small.py`, lines 2–3:** describe domination of products of the \(j\) smallest entries, rather than coordinatewise domination of the refined model multiset.

4. **Lines 68 and 75:** retain the accurate description of the frozen computations as double precision, and add the new outward-rounded certificate and independent exact verification.

5. **Lines 60–61:** the elementary bounds in Section 3 above can replace the decimal endpoint checks, preserving a wholly hand-proved argument for \(m\ge11\).

With these amendments, Proposition 13.1, Theorem 13.2, Corollary 13.3, and the stated consequences have complete arguments.

No novelty claim is made, and no external literature search was performed. No Lean compilation or outward write was attempted. The attempt to reduce scheduling priority with `nice` was denied with `setpriority: Operation not permitted`; no permission bypass was used.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE13.md`, not included) from which Section 8 of version 3 of [AMR-2026-024](../papers/colonization-times/paper.md) was written. Proposition 13.1, Theorem 13.2 with condition (C2), and Corollary 13.3 are Proposition 8.1, Theorem 8.2 with condition (8.1), and Corollary 8.3 of the paper; Conjectures I and II are the statements (I) and (II). The consequences in Section 7 of the report are Corollary 8.4 and Theorem 1.3. “Release-v2” is version 2 of the paper. The repairs that the report supplies are in the text. The programs `certify.py`, `conditions.py` and `independent_exact.py` and the file `certified_witnesses.json` are included in [`pendant_product_certificate`](../papers/colonization-times/programs/pendant_product_certificate/certify.py). The programs `small.py`, `two.py` and `val2.py` are not included. The report above is unchanged. SHA-256 of the original report: `a089392af27f35b0d5760a5014411ad711a2156826b63efd737ce5682a72eca9`.
