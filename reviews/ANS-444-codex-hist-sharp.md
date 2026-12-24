# Referee report: REQ-444

**Overall verdict: CORRECT, with minor repairs and expanded justification.**

The argument proves
\[
N\log4-\log h^-_{N+1}
=\Theta\!\left(N^{3/5}(\log N)^{-2/5}\right).
\]
The FKG application is valid, the cases establishing (D) cover all possibilities, and the constants can be chosen in the order \(n_0\), then \(Q\), then \(C_0\), without circular dependence.

The principal repairs are to avoid division by zero in the total-positivity argument and to clarify that \(R_l(\kappa)\), rather than \(\rho_l(\kappa)\), decreases with \(l\). Neither changes the result. Complete replacement text is supplied below.

All line references to `SHARP.md` refer to the frozen version supplied for this review. Logarithms are natural unless a base is indicated.

## 1. Verdicts on the individual steps

| Location | Verdict | Finding |
|---|---|---|
| Lines 12–19: notation and decomposition (A) | **CORRECT** | Iterating the chain recurrence gives (A), with the stated indexing. |
| Line 28: total positivity and reduction to \(k=t\) | **CORRECT, with a notation repair** | The kernel and its powers are TP2. The displayed quotient can have zero denominators; use cross-products of minors, as below. |
| Lines 30–32: word representation | **CORRECT** | There are \(n+1\) up-steps in the complete word, including the initial up-step. The remaining word has \(n\) up-steps and \(n+k-1\) down-steps. The event \(x_r\ge k\) is exactly \(J\ge r\). |
| Line 34: FKG | **CORRECT** | Fixed-content paths ordered by height form a finite distributive lattice. Uniform weights satisfy the FKG lattice condition with equality. Both events are increasing. |
| Lines 36–40: hypergeometric estimate | **CORRECT** | The variance, pairing formula, and constants work. The argument actually gives \(P(J\ge r)\ge23/54>2/5\). |
| Line 47: order of constants | **CORRECT** | The conditions imposed on \(n_0\) can all be made independent of \(Q,C_0\). One may subsequently take \(Q=40\), then \(C_0=8Qn_0\). |
| Line 49: initial sizes | **CORRECT** | This includes \(n=1\), interpreted separately or through \(C(0,k)=1\). |
| Lines 51–53: shifted chain comparison | **CORRECT** | Keeping paths whose shifted coordinates remain at least \(2\) gives (C). |
| Lines 55–59: induction above the first branching | **CORRECT** | Lemma A applies with continuation size \(m-1\): \(m-1\ge q\ge n_0\). All subtree sizes used by induction are smaller than \(n\). |
| Line 61: comparison of chain factors | **CORRECT inequality; monotonicity wording needs repair** | Only \(R_l(\kappa)\) needs to decrease with \(l\). If the sentence asserts that \(\rho_l(\kappa)\) decreases, that assertion is **WRONG**: \(\rho_1(1)=1/4<1/2=\rho_2(1)\). |
| Line 63: case \(p<n_0\) | **CORRECT** | For \(p\ge2\), the \(p\)-th power is at least \(4\). For \(p=1\), the stronger lower bound \(n_0\) supplies the conclusion. |
| Line 64: case \(\kappa\ge6p\) | **CORRECT** | The lower bound tends to \(1.2\) per vertex and exceeds \(1.1\) for the stipulated large \(p\). |
| Lines 65–68: \(t(q)\le\kappa\le\sqrt p\) | **CORRECT** | Estimate (E) is valid for large \(p\); \(Q=40\) suffices. |
| Lines 69–71: \(\sqrt p\le\kappa\le6p\) | **CORRECT; expand the justification** | On the first \(\lfloor\sqrt p/8\rfloor\) indices, the two bounds combine to give a logarithmic surplus of at least \(1/2\) per index. The calculation is written below. |
| Lines 73–75: Corollary C | **CORRECT** | Apply (E) with \(p=n\), \(\kappa=t(n)\), after handling the initial sizes. |
| Lines 79–81: shallow vertices sent to the root | **CORRECT** | The shallow set is closed under taking ancestors. The remaining components have allowance exactly \(d_v+1\), and their histories combine independently. |
| Lines 82–86: counting shallow vertices | **CORRECT** | The subtree-size restriction gives the additional factor \(d^{-2/3}\); balancing the two bounds produces the claimed logarithmic factor. |

The finite-distributive-lattice version of FKG used here is the standard one for a log-supermodular weight and two increasing functions. Its hypotheses match this application. See the [Encyclopedia of Mathematics statement of FKG](https://encyclopediaofmath.org/wiki/FKG_inequality).

## 2. Replacement text for Sections 3.2 and 3.3

The following text retains Section 3.1, including its estimates (5) and (6), and replaces Sections 3.2 and 3.3.

### 3.2 A comparison without size-dependent shifts

Put
\[
\widehat B_S(a)=4^{-|S|}B_S(a),\qquad
\mu(n,a)=\min_{|S|=n}\widehat B_S(a),
\]
and retain the notation \(b(n,k)=4^{-n}C(n,k)\) from Section 3.1. Define
\[
t(n)=\min\{k\ge1:k2^k\ge n^{3/2}\}.
\]
Then \(t(n)\) is nondecreasing and \(t(n)=O(\log(n+1))\). All allowance and path parameters below are integers.

Let \(W_r(k,i)\) count sequences
\[
x_0=k,\quad x_r=i,\qquad
2\le x_j\le x_{j-1}+1\quad(1\le j\le r).
\]
Iterating the chain recurrence gives
\[
C(m+r,k)=\sum_iW_r(k,i)C(m,i). \tag{12}
\]

**Lemma 5 (retaining sufficient allowance along a chain).**
There is \(m_0\) such that, whenever
\[
m\ge m_0,\qquad r\ge1,\qquad
1\le t\le\sqrt m/100,\qquad k\ge t,
\]
one has
\[
\sum_{i\ge t}W_r(k,i)C(m,i)
\ge \frac25 C(m+r,k). \tag{13}
\]

*Proof.*
First we reduce to \(k=t\). The kernel
\[
K(k,i)=\mathbf1_{\{2\le i\le k+1\}}
\]
is totally positive of order two: all its ordered \(2\times2\) minors are nonnegative. Its powers \(W_r\) have the same property by Cauchy–Binet. The products involved can be restricted to finite index sets, since only finitely many states are reachable in \(r\) steps.

Write
\[
A_k=\sum_{i\ge t}W_r(k,i)C(m,i),\qquad
L_k=\sum_{j<t}W_r(k,j)C(m,j).
\]
For \(k<k'\), total positivity gives
\[
\begin{aligned}
A_{k'}L_k-A_kL_{k'}
={}&\sum_{\substack{i\ge t\\j<t}}C(m,i)C(m,j)\\
&\quad\cdot
\bigl(W_r(k',i)W_r(k,j)-W_r(k,i)W_r(k',j)\bigr)
\ge0.
\end{aligned}
\]
Consequently \(A_k/(A_k+L_k)\) is nondecreasing in \(k\). This argument includes zero entries without taking their ratios.

Now take \(k=t\) and put \(n=m+r\). A path counted by \(C(n,k)\) corresponds to a nearest-neighbor word starting at height \(k\), whose first step is up, which stays at height at least \(2\) thereafter, and ends at height \(2\). There are \(n+1\) up-steps in total. The states \(x_j\) are the heights immediately before successive up-steps.

After removing the initial up-step, the remaining word starts at height \(k+1\) and contains \(n\) up-steps and \(n+k-1\) down-steps. If \(J\) counts the up-steps among its first \(2r\) letters, then
\[
x_r\ge k\quad\Longleftrightarrow\quad J\ge r. \tag{14}
\]
Indeed, if \(d\) down-steps precede the \(r\)-th remaining up-step, then \(x_r=k+r-d\); that up-step occurs among the first \(2r\) letters exactly when \(d\le r\).

Order all words with these fixed numbers of up-steps and down-steps by pointwise comparison of their height paths. Pointwise minimum and maximum are again such paths, so this is a finite distributive lattice. The uniform weight satisfies the log-supermodularity condition with equality. Both
\[
H=\{\text{all heights are at least }2\},
\qquad
E=\{J\ge r\}
\]
are increasing events. FKG therefore gives
\[
P(E\mid H)\ge P(E). \tag{15}
\]
Under conditioning on \(H\), the endpoint \(x_r\) has probabilities proportional to \(W_r(k,i)C(m,i)\).

Without conditioning, \(J\) is hypergeometric, with sample size \(2r\), population size
\[
M=2n+k-1,
\]
and \(U=n\) up-steps and \(D=n+k-1\) down-steps. Hence
\[
0\le r-EJ=\frac{r(k-1)}M\le\frac k2
\]
and
\[
\operatorname{Var}J
=2r\frac{UD}{M^2}\frac{M-2r}{M-1}
\le\frac{M-2r}{4}
=\frac{2m+k-1}{4}\le m.
\]
Since \(k\le\sqrt m/100\), Chebyshev's inequality gives
\[
P(|J-r|>5\sqrt m)
\le(5-1/200)^{-2}<\frac1{24}. \tag{16}
\]

For every integer \(1\le x\le5\sqrt m\) for which \(P(J=r-x)>0\), both paired indices are feasible once \(m\) is sufficiently large, and
\[
\frac{P(J=r+x)}{P(J=r-x)}
=\prod_{y=r-x}^{r+x-1}\frac{U-y}{D-y}
=\prod_{y=r-x}^{r+x-1}
\left(1-\frac{k-1}{D-y}\right).
\]
Here
\[
D-y\ge m+k-x\ge m/2.
\]
Using \(\prod_j(1-a_j)\ge1-\sum_j a_j\), we obtain
\[
\frac{P(J=r+x)}{P(J=r-x)}
\ge1-\frac{4xk}{m}\ge\frac45.
\]
Thus, writing \(P_+=P(J\ge r)\),
\[
P(r-5\sqrt m\le J<r)\le\frac54P_+.
\]
Together with (16), this yields
\[
\frac{23}{24}
\le\left(1+\frac54\right)P_+,
\qquad
P_+\ge\frac{23}{54}>\frac25.
\]
Equations (14)–(15) and the monotonicity in the starting allowance prove (13). \(\square\)

We shall also use the following elementary estimate:
\[
b(p-1,\kappa)
\ge\frac1{12}\,\kappa2^\kappa p^{-3/2}
\qquad
\left(p\ge4,\quad1\le\kappa\le\sqrt p\right). \tag{17}
\]
To see this, put \(e=p-1\). Then
\[
\binom{2e+\kappa}{e}
=\binom{2e}{e}\,2^\kappa
\prod_{j=1}^{\kappa}
\left(1-\frac{j}{2(e+j)}\right).
\]
The last product is at least
\[
1-\frac{\kappa(\kappa+1)}{4e}\ge\frac12.
\]
Using
\[
4^{-e}\binom{2e}{e}\ge\frac1{2\sqrt p},
\qquad 2e+\kappa\le3p,
\]
in the ballot formula proves (17).

**Proposition 6.**
There are integers \(Q,C_0\ge1\) such that, for every nonempty tree \(S\) of size \(n\) and every \(k\ge t(n)\),
\[
\widehat B_S(k+C_0)\ge Q\,b(n-1,k). \tag{18}
\]

*Proof.*
Choose \(n_0\ge\max(m_0+1,100)\) so large that, for every integer \(u\ge n_0\),
\[
t(u)\le\frac{\sqrt u}{100}, \tag{19}
\]
and
\[
\frac1{4u^{3/2}}
\exp\left(\frac12\left\lfloor\frac{\sqrt u}{8}\right\rfloor\right)
\ge\frac{16}{7}. \tag{20}
\]
These choices are possible: \(t(u)=O(\log u)\), and the exponential in (20) dominates every power of \(u\).

Having fixed \(n_0\), set
\[
A=2n_0,\qquad Q=40,\qquad C_0=4QA=8Qn_0.
\]
Thus the choice of \(n_0\) does not depend on either later constant.

For \(n\le A\), we prove (18) for every \(k\ge1\). Put \(a=k+C_0\). For \(n\ge2\),
\[
C(n-1,k)
=\frac{k(2n+k-3)!}{(n-1)!(n-1+k)!}
\le\frac{(k+2n)^{n-1}}{(n-1)!}
\le\frac{a^{n-1}}{(n-1)!}.
\]
The same final bound holds for \(n=1\). Consequently, by (6),
\[
Qb(n-1,k)
\le\frac{4Qn}{a}\frac{a^n}{n!\,4^n}
\le\mu(n,a),
\]
because \(a\ge C_0\ge4Qn\).

Define
\[
(Tf)(a)=\frac14\sum_{i=2}^{a+1}f(i).
\]
Adding \(r\) vertices with one child above a tree replaces its normalized profile by \(T^r f\). If \(f\ge0\), then keeping only paths whose coordinates, after subtracting \(C_0\), remain at least \(2\) gives
\[
(T^rf)(k+C_0)
\ge4^{-r}\sum_iW_r(k,i)f(i+C_0)
\qquad(r\ge1). \tag{21}
\]
In particular, if (18) holds for a tree at every \(k\ge1\), then it also holds at every \(k\ge1\) after adding any number of vertices with one child. This proves (18) for chains.

We now use strong induction on \(n>A\). Write \(S\) as a chain of \(s\ge0\) vertices above a vertex with two nonempty subtrees \(P,P'\), of sizes \(p\le q\). Put \(m=p+q\), so \(n=m+s+1\). If \(m+1\le A\), the initial-size result and (21) suffice. Otherwise \(m\ge A\), and \(q\ge n_0\).

We claim that, for every \(\kappa\ge t(q)\),
\[
\widehat B_P(\kappa+C_0)b(q-1,\kappa)
\ge\frac52\,b(m-1,\kappa). \tag{22}
\]
Since \(R_l(\kappa)\) decreases with \(l\), and \(\rho_l(\kappa)\le R_l(\kappa)\), Section 3.1 gives
\[
b(m-1,\kappa)\le R^p b(q-1,\kappa),
\qquad
R=1+\frac{\kappa^2}{4q(q+\kappa)}
\le1+\frac{\kappa}{4q}.
\]
It is therefore enough to prove
\[
\widehat B_P(\kappa+C_0)\ge\frac52R^p. \tag{23}
\]

There are three cases.

**Case 1: \(p<n_0\).**
By (6),
\[
\frac{\widehat B_P(\kappa+C_0)^{1/p}}R
\ge
\frac{\kappa+C_0}{2(p+1)(1+\kappa/(4q))}
\ge\frac{\min(C_0,4q)}{2(p+1)}
\ge\frac{2n_0}{p+1}.
\]
For \(p\ge2\), its \(p\)-th power is at least \(2^p\ge4\). For \(p=1\), the bound is \(n_0\ge100\). Thus (23) holds.

**Case 2: \(p\ge n_0\) and \(\kappa\ge6p\).**
Since \(q\ge p\), (6) gives
\[
\frac{\widehat B_P(\kappa+C_0)^{1/p}}R
\ge\frac{4p\kappa}{2(p+1)(4p+\kappa)}
\ge\frac{6p}{5(p+1)}
\ge1.1.
\]
Since \(p\ge n_0\ge100\), this again implies (23).

**Case 3: \(p\ge n_0\) and \(t(q)\le\kappa\le6p\).**
Here \(\kappa\ge t(p)\), so induction gives
\[
\widehat B_P(\kappa+C_0)\ge Qb(p-1,\kappa).
\]
Put
\[
R'=R_p(\kappa)
=1+\frac{\kappa^2}{4p(p+\kappa)}\ge R.
\]

If \(\kappa\le\sqrt p\), (17) and the definition of \(t(p)\) give
\[
b(p-1,\kappa)\ge\frac1{12}.
\]
Moreover,
\[
(R')^p\le\exp\left(\frac{\kappa^2}{4(p+\kappa)}\right)
\le e^{1/4}.
\]
Since \(Q=40>30e^{1/4}\), we have
\[
Qb(p-1,\kappa)\ge\frac52(R')^p.
\]

It remains to consider \(\sqrt p\le\kappa\le6p\). Write
\[
x(y)=\frac{\kappa^2}{4y(y+\kappa)},\qquad
g(y)=\log(1+x(y)),\qquad g_p=\log R'.
\]
Since \(x(p)\le9/7<2\), whenever \(y\le p/4\),
\[
x(y)\ge4x(p),\qquad
1+4x(p)\ge(1+x(p))^2,
\]
and hence \(g(y)\ge2g_p\).

For \(y\le\sqrt p/8\), we also have \(\kappa\ge8y\), so
\[
x(y)\ge\frac{\kappa}{4y(9/8)}\ge\frac{16}{9},
\qquad g(y)>1.
\]
These two bounds together imply
\[
g(y)-g_p\ge\max(g_p,1-g_p)\ge\frac12
\qquad
\left(y\le\left\lfloor\frac{\sqrt p}{8}\right\rfloor\right).
\]
All other terms \(g(y)-g_p\), for \(1\le y\le p-1\), are nonnegative. Therefore
\[
\sum_{y=1}^{p-1}g(y)
\ge(p-1)g_p+
\frac12\left\lfloor\frac{\sqrt p}{8}\right\rfloor.
\]
Estimate (5), condition (20), and \(R'\le16/7\) now give
\[
\begin{aligned}
b(p-1,\kappa)
&\ge\frac1{4p^{3/2}}(R')^{p-1}
\exp\left(\frac12\left\lfloor\frac{\sqrt p}{8}\right\rfloor\right)\\
&\ge(R')^p.
\end{aligned}
\]
Since \(Q=40\), (23) follows. This completes the proof of (22).

Apply induction also to \(P'\). For \(\kappa\ge t(q)\),
\[
\widehat B_P(\kappa+C_0)
\widehat B_{P'}(\kappa+C_0)
\ge\frac52Q\,b(m-1,\kappa).
\]
The product is nonnegative at smaller arguments. Since
\[
\widehat B_S=T^{s+1}
\bigl(\widehat B_P\widehat B_{P'}\bigr),
\]
equation (21) gives, for \(k\ge t(n)\ge t(q)\),
\[
\widehat B_S(k+C_0)
\ge\frac52Q\,4^{-(s+1)}
\sum_{\kappa\ge t(q)}
W_{s+1}(k,\kappa)b(m-1,\kappa).
\]
Lemma 5 applies with continuation size \(m-1\), because
\[
m-1\ge q\ge n_0,\qquad
t(q)\le\sqrt q/100\le\sqrt{m-1}/100.
\]
Using (12)–(13), we obtain
\[
\widehat B_S(k+C_0)
\ge Qb(m+s,k)=Qb(n-1,k).
\]
The induction is complete. \(\square\)

**Corollary 7.**
For all \(n\ge1\) and \(k\ge t(n)\),
\[
\mu(n,k+C_0)\ge1. \tag{24}
\]

*Proof.*
For \(n\le A\), this follows from (6), since \(C_0\ge2(A+1)\). For \(n>A\), (19) permits (17) at \(p=n\), \(\kappa=t(n)\), giving
\[
b(n-1,t(n))\ge\frac1{12}.
\]
Monotonicity in the allowance and Proposition 6 yield
\[
\mu(n,k+C_0)\ge Q/12>1.
\]
\(\square\)

### 3.3 Counting the shallow vertices

Let \(T\) have \(N\) vertices. For a vertex \(v\), let \(d_v\) be its depth, with the root at depth zero, and let \(n_v=|S_v|\) be its subtree size.

Call \(v\) *deep* if
\[
d_v+1-C_0\ge t(n_v),
\]
and let \(U\) be the set of vertices that are not deep. Every child of a deep vertex is deep, because its depth increases and its subtree size decreases. Thus \(U\) is closed under taking ancestors. The remaining vertices form disjoint subtrees \(S_v\), rooted at a set \(V\).

Send every vertex of \(U\) to the root of \(T\). Within \(S_v\), the root may use itself and its \(d_v\) proper ancestors, giving allowance \(d_v+1\). Independent histories on the subtrees therefore combine into distinct matching histories on \(T\). By (24),
\[
h(T)\ge\prod_{v\in V}B_{S_v}(d_v+1)
\ge4^{\sum_{v\in V}|S_v|}
=4^{N-|U|}.
\]
Consequently
\[
N\log4-\log h(T)\le |U|\log4. \tag{25}
\]

Let \(u_d\) count the vertices of \(U\) at depth \(d\). Always \(u_d\le2^d\). If \(d\ge2C_0\), put \(k=d+1-C_0\ge d/2\). For \(v\in U\) at this depth, \(k<t(n_v)\), and hence
\[
n_v^{3/2}>k2^k\ge2^{-C_0}d2^d.
\]
The subtrees rooted at depth \(d\) are disjoint, so
\[
u_d\le
\min\left(2^d,\,
2^{2C_0/3}N(d2^d)^{-2/3}\right). \tag{26}
\]

Set
\[
X=N^{3/5}(\log N)^{-2/5},
\qquad D=\lfloor\log_2X\rfloor.
\]
For sufficiently large \(N\), we have \(D\ge2C_0\), \(D\asymp\log N\), and \(X/2<2^D\le X\). Summing (26),
\[
\begin{aligned}
|U|
&\le\sum_{d=0}^{D}2^d+
2^{2C_0/3}N\sum_{d>D}d^{-2/3}2^{-2d/3}\\
&=O\left(2^D+ND^{-2/3}2^{-2D/3}\right)\\
&=O\left(X+N(\log N)^{-2/3}X^{-2/3}\right)\\
&=O\left(N^{3/5}(\log N)^{-2/5}\right).
\end{aligned}
\]
Together with (25), this proves the upper bound on the deficit, uniformly over all trees. Taking the minimum of \(h(T)\), and combining with the lower bound on the deficit proved in Section 4, completes Theorem 2. \(\square\)

## 3. Required changes elsewhere in the paper

In the frozen `paper.md`:

- **Abstract, lines 14–16:** replace the upper bound by
  \[
  cN^{3/5}(\log N)^{-2/5}
  \le N\log4-\log h^-_m
  \le KN^{3/5}(\log N)^{-2/5}.
  \]

- **Theorem 2, lines 45–49:** make the same replacement, with \(m=N+1\).

- **Line 51:** replace the obsolete open-question sentence by:

  > Theorem 2 determines the order of the deficit, including its logarithmic factor. It implies Theorem 1's limit, although the proof of Theorem 1 is much shorter and independent.

- **Section 4:** retain its proof. The final sentence at line 279 can be replaced by:

  > Taking \(M\) of order \(N^{3/5}\) instead makes the bracket \(-\log\log N+O(1)\); the smaller scale used above matches the order established in Section 3.

- **Provenance:** describe the sharp upper bound as having received this mathematical confirmation review. Keep the distinction between proof review and the independent verification status of the numerical tables.

- **References:** add the FKG source:

  > C. M. Fortuin, P. W. Kasteleyn and J. Ginibre, Correlation inequalities for some partially ordered sets, *Communications in Mathematical Physics* 22 (1971), 89–103.

## 4. Numerical verification and broken control

**Numerical; not used in the proof.**

I ran the supplied `sharp_check.py` **once**, using the frozen `data/g_values.txt` as its argument. It completed with exit status zero and reproduced the supplied output.

| Check | Tested range | Observed result |
|---|---|---|
| Decomposition, monotonicity, and FKG comparison | \(1\le m\le8\), \(1\le r\le6\), \(1\le k\le8\); thresholds \(1\le t\le9\) | All reported checks passed |
| Free hypergeometric probability | \(m=10000,40000\); permitted \(k\le\sqrt m/100\); \(r=1,2,5,30,200,1000\) | Minimum \(0.5088\ldots>2/5\) |
| Estimate (E) | Multiples \(p=7,14,\ldots,399\), all integers \(1\le k\le\sqrt p\) | Exact rational checks passed |
| Sampled required comparison constant | Seven sizes \(p=100,\ldots,10^{10}\), with the program's sampled allowances | Reported logarithms: \(1.81,1.82,2.15,1.85,1.63,2.00,1.72\) |
| Cut inequality | 3,000 seeded random trees of sizes 2–30 | Zero violations |
| Incorrect allowance increased by one | Same random tests | 1,612 violations |

The program's sampled values in part (d) do not certify a supremum over every allowance.

I also wrote an independent exact check (`independent_check.py`) directly from nearest-neighbor words and the history recurrence. It enumerated **73,080 words** for all **48 triples**
\[
1\le m\le4,\qquad1\le r\le3,\qquad1\le k\le4.
\]
It verified the endpoint counts \(W_r(k,i)C(m,i)\), total counts, event correspondence, and FKG comparison. All assertions passed.

An explicit broken control was detected independently. Let \(T\) have a root with two children, each a single internal vertex. Cutting below the root gives
\[
h(T)=B_{\bullet}(2)^2=4.
\]
Increasing the two component allowances by one would incorrectly assert
\[
h(T)\ge B_{\bullet}(3)^2=9.
\]
Thus the incorrect allowance convention fails already on this three-vertex tree.

Two checking-code descriptions should be corrected:

1. **`sharp_check.py:46`, “threshold without the factor \(k\)” — WRONG label.** The expression actually uses a deliberately lowered threshold,
   \[
   \left\lfloor\frac32\log_2p-2\log_2\log p\right\rfloor.
   \]
   Replace the label by “deliberately lowered allowance threshold.” Removing \(k\) from the defining condition \(k2^k\ge p^{3/2}\) would increase the required threshold.

2. **Lines 68–73 — floating-point labeling.** Parts (f) and (g) use floating-point arithmetic and should be marked accordingly, consistently with the file's opening description.

The ratios \(2.099,2.213,2.260,2.246\) were reproduced arithmetically from the supplied \(G\)-values. This run did **not** independently certify those minima.

## 5. Status and limits

**Proved:** Lemma A, Proposition B, Corollary C, the shallow-vertex counting argument, and therefore the sharp order
\[
N\log4-\log h^-_{N+1}
=\Theta\!\left(N^{3/5}(\log N)^{-2/5}\right).
\]

**Numerical:** the finite checks and controls described above.

**Unresolved:** convergence or the value of a limiting normalized deficit, and the exact minimizing shapes for large sizes.

This was a confirmation review of the supplied frozen material. The external lookup concerned the FKG theorem; no new novelty claim or exhaustive literature search is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note (`SHARP.md`, not included) from which Section 3 of [AMR-2026-025](../papers/min-coalescent-histories/paper.md) was written, and Section 3 of the report is about the text of version 1, which was not published separately. Lemma A, Proposition B and Corollary C of the report are Lemma 5, Proposition 6 and Corollary 7 of the paper. The repairs are in the published text. The program `sharp_check.py` is not included. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `7f7c95fe8338e893d83f1c667666c6d7ee142551a6dce6b4bcb232b8b5f50e82`.
