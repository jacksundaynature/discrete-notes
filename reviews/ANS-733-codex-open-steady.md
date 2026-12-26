# ANS-733 — Partial resolution of the fixed-common-gap problem

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is not a review; it is an attempt at the open questions of version 1 of [AMR-2026-086](../papers/power-law-reversible-reaction-steady-states/paper.md), which it calls the supplied paper. Its Theorems 1 and 2 are Theorems 4 and 5 of version 2, and its Theorem 3 is Theorem 6 there for equal gaps. The program and the log that it mentions are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `48c6dc46f20702740917e4fee5e7117ea3170a363db4623420dbcdee27413d88`.

**PROVED.** Three partial results are established below:

1. Under assumption (S) of the supplied paper, an \(n\)-species system has at most \(3n\) positive steady states, including degenerate ones.
2. For two species on the same side and any fixed common gap \(0<\delta<1\), the maximum is exactly **five**.
3. For species on one side, fixing \(\delta\) and bounding the spread of the normalized inflows \(\kappa_i/\nu_i\) gives an explicit bound independent of the number of species.

**CONJECTURED / UNRESOLVED.** The unrestricted assertion
\[
\forall\,\delta\in(0,1)\quad
\exists\,B_\delta<\infty\quad
\text{such that every system with common gap }\delta
\text{ has at most }B_\delta\text{ positive steady states}
\]
remains unproved and undisproved here.

**COMPUTED — Literature status.** No novelty is claimed. The specific sharp two-species result and the normalized-inflow criterion below were **not found in searched literature**. A known general theorem already implies a linear bound in \(n\); this is discussed in Section 5.

Status labels on a theorem and its proof apply to every mathematical statement within that block.

## 1. PROVED — A general bound of \(3n\)

Consider the system from the supplied paper:
\[
\dot x_i
=\nu_i\bigl(k_1x^\alpha-k_2x^\beta\bigr)+\kappa_i-c_ix_i,
\qquad i=1,\ldots,n,
\]
where \(\alpha,\beta\ge0\), the rate and flow constants are positive, and
\[
d_i:=\beta_i-\alpha_i
\]
is zero or has the sign of \(\nu_i\).

### Theorem 1

The number of positive steady states is at most \(3n\).

More strongly, the sum of the multiplicities of the corresponding scalar roots is at most \(3n\). Thus the assertion includes degenerate steady states and requires no genericity assumption.

### Proof

Put
\[
r_i=\frac{\kappa_i}{c_i}>0,\qquad
\sigma_i=\frac{\nu_i}{c_i},\qquad
x_i(t)=r_i+\sigma_it.
\]
Let \(I\) be the open interval on which every \(x_i(t)\) is positive. Positive steady states correspond bijectively to solutions of
\[
t=A(t)(1-w(t)),
\qquad
A=k_1x(t)^\alpha,\qquad
w=\frac{k_2}{k_1}x(t)^d.
\]
The sign assumption gives
\[
\frac{w'}w=\sum_i\frac{d_i\sigma_i}{x_i}\ge0.
\]

If \(w(0)=1\), only \(t=0\) can solve the equation. If \(w(0)>1\), exchange the reaction directions, replacing \(t\) by \(-t\). Hence it suffices to treat \(w(0)<1\); every solution then has \(t>0\).

On \(J=I\cap(0,\infty)\), define
\[
u=\frac tA,\qquad h=u+w.
\]
The steady-state equation is \(h=1\). Also put
\[
s=-\frac{tu'}u
=\sum_i\frac{\alpha_i\sigma_it}{x_i}-1.
\]
Direct differentiation gives
\[
s(0+)=-1,\qquad
s''=-2\sum_i\frac{\alpha_i r_i\sigma_i^2}{x_i^3}\le0.
\]
Consequently,
\[
Z:=\{t\in J:s(t)>0\}
\]
is an interval, possibly empty.

First suppose some gap is nonzero. Then \(w'>0\). Outside \(Z\), we have \(u'\ge0\), hence \(h'>0\). All zeros of \(h'\) therefore lie in \(Z\).

Define the polynomials
\[
P=\prod_i x_i,\qquad P_i=\prod_{j\ne i}x_j,
\]
\[
S=t\sum_i\alpha_i\sigma_iP_i-P,
\qquad
Q=\sum_i d_i\sigma_iP_i,
\qquad
B=\sum_i\beta_i\sigma_iP_i.
\]
Their degrees satisfy
\[
\deg P=n,\quad \deg S\le n,\quad
\deg Q,\deg B\le n-1.
\]
On \(Z\), \(S=sP>0\), while \(Q>0\) throughout \(J\).

Since
\[
u'=-\frac{s}{A},
\qquad
w'=w\frac QP,
\]
we obtain the exact identity
\[
\frac{-u'}{w'}
=\frac{S}{k_2Q\,x^\beta}.
\]
Thus, on \(Z\), let
\[
\varphi
=\log\frac{-u'}{w'}
=\log S-\log Q-\sum_i\beta_i\log x_i-\log k_2.
\]
Its derivative is
\[
\varphi'
=\frac{S'}S-\frac{Q'}Q-\frac BP
=\frac{N}{SQP},
\]
where
\[
N=S'QP-SQ'P-SQB.
\]
Every term has degree at most \(3n-2\), so
\[
\deg N\le3n-2.
\]

If \(Z\ne\varnothing\), its left endpoint \(z\) lies inside \(J\), with \(s(z)=0\). Therefore
\[
\varphi(t)\longrightarrow-\infty
\qquad(t\downarrow z).
\]
In particular, \(\varphi\) is not constant, and \(N\) is not the zero polynomial.

Because \(SQP\) does not vanish on \(Z\), the derivative \(\varphi'\) has at most \(3n-2\) zeros there, counted with multiplicity. Rolle’s theorem, with multiplicities, implies that \(\varphi\) has at most \(3n-1\) zeros.

But
\[
h'=w'(1-e^\varphi).
\]
The zeros of \(h'\) and \(\varphi\) have the same multiplicities. Hence \(h'\) has at most \(3n-1\) zeros on \(J\), and another application of Rolle’s theorem gives at most \(3n\) zeros of \(h-1\), counted with multiplicity. If \(Z\) is empty, \(h'>0\), giving at most one root.

Finally, suppose all gaps vanish. Then \(w\) is constant, and
\[
h'=u'=-\frac{su}{t}.
\]
If some \(\alpha_i>0\), the displayed formula gives \(s''<0\), so \(s\) has at most two zeros, counted with multiplicity. If every \(\alpha_i=0\), then \(s=-1\). Thus \(h=1\) has at most three roots in this case. This completes the proof. \(\square\)

## 2. PROVED — The exact two-species maximum is five

### Theorem 2

Suppose all species lie on the same side, and at least one gap is nonzero. Then
\[
\#\{\text{positive steady states}\}
\le
\begin{cases}
3n,&n\text{ odd},\\
3n-1,&n\text{ even}.
\end{cases}
\]
The same bound holds when scalar roots are counted with multiplicity.

In particular, two species on the same side have at most five positive steady states.

### Proof

Orient the reaction so that every \(\nu_i>0\), hence every \(d_i\ge0\).

If \(w(0)=1\), only \(t=0\) is possible. If \(w(0)>1\), exchange directions as in Section 1. In the resulting positive-\(t\) equation every \(\sigma_i<0\), so
\[
s=\sum_i\frac{\alpha_i\sigma_it}{x_i}-1<0.
\]
Consequently \(u'>0\), and \(h'=u'+w'>0\). There is at most one steady state.

It remains to consider \(w(0)<1\). Now \(J=(0,\infty)\), and
\[
h(0+)-1=w(0)-1<0.
\]
Since \(\sum_i d_i>0\),
\[
w(t)\longrightarrow\infty,
\qquad h(t)-1\longrightarrow\infty
\qquad(t\to\infty).
\]
The total multiplicity of the finitely many roots of \(h-1\) is therefore odd: roots of odd multiplicity change the sign, and roots of even multiplicity do not.

Theorem 1 bounds that total multiplicity by \(3n\). When \(n\) is even, \(3n\) is even, so the bound improves to \(3n-1\). \(\square\)

### Corollary: fixed common gap, two species

**PROVED — using Theorem 2 of the supplied paper for attainability.** For every fixed
\[
0<\delta<1,
\]
the maximum number of positive steady states with
\[
n=2,\qquad \nu_1,\nu_2>0,\qquad d_1=d_2=\delta
\]
is exactly **five**.

The upper bound is proved above. The supplied paper’s Theorem 2, explicitly specialized in its Section 1 remark to \(\nu=(1,1)\) and \(d=(\delta,\delta)\), supplies five nondegenerate steady states for every such \(\delta\).

**PROVED — using Theorem 1 of the supplied paper for opposite sides.** Two species on opposite sides have at most three positive steady states. Thus five is also the maximum over all two-species systems satisfying (S) with common absolute gap \(\delta\in(0,1)\).

**PROVED — consequence for growth with \(n\).** Combining the bound \(3n\) with the supplied paper’s Theorem 3 shows that the maximum over its full class grows as \(\Theta(n)\) when the gaps may depend on \(n\). This narrows the interval “between \(n\) and a constant times \(n^2\)” in the paper’s final open-problem paragraph to linear growth. It does not answer the fixed-\(\delta\) problem.

## 3. PROVED — A uniform bound under bounded normalized-inflow spread

This result allows arbitrarily many species with distinct normalized inflows.

### Theorem 3

Suppose
\[
\nu_i>0,\qquad d_i=\delta\in(0,1)
\quad\text{for every }i.
\]
Define
\[
a_i=\frac{\kappa_i}{\nu_i},\qquad
a_*=\min_i a_i.
\]
If
\[
\boxed{\displaystyle
\delta\sum_{i=1}^n\frac{a_*}{a_i}\ge1,
}
\tag{1}
\]
then the system has at most three positive steady states, including degenerate ones.

Consequently, fix \(R\ge1\) and restrict attention to systems satisfying
\[
\frac{\max_i a_i}{\min_i a_i}\le R.
\tag{2}
\]
For every number of species, the number of positive steady states is at most
\[
\boxed{\displaystyle
B_{\delta,R}
=3\left(\left\lceil\frac R\delta\right\rceil-1\right).
}
\tag{3}
\]
Moreover, whenever \(n\delta\ge R\), the stronger bound three holds.

### Proof of the three-state criterion

The cases \(w(0)\ge1\) have at most one steady state by the argument in Section 2. Assume \(w(0)<1\).

Since
\[
x_i(t)=\frac{\nu_i}{c_i}(t+a_i),
\]
the constants can be absorbed into a positive constant \(K\), giving
\[
w(t)=K\prod_i(t+a_i)^\delta.
\]
Put
\[
v_i=\frac1{t+a_i},\qquad
T_j=\sum_i v_i^j.
\]
Then
\[
\frac{w'}w=\delta T_1,
\qquad
G:=\frac{tw''}{w'}
=t\left(\delta T_1-\frac{T_2}{T_1}\right).
\tag{4}
\]

For every \(t\ge0\),
\[
\frac{T_1}{\max_i v_i}
=\sum_i\frac{t+a_*}{t+a_i}
\ge\sum_i\frac{a_*}{a_i}.
\]
Condition (1) therefore implies
\[
\delta T_1\ge\max_i v_i.
\tag{5}
\]
As \(T_2/T_1\) is a weighted mean of the \(v_i\), equations (4)–(5) give \(G\ge0\).

We also need \(G'\ge0\). Differentiating (4), and using \(T_1'=-T_2\), \(T_2'=-2T_3\), gives
\[
G'
=\delta\sum_i a_iv_i^2
-\frac{\sum_i a_iv_i^3}{T_1}
+t\left(\frac{T_3}{T_1}
-\frac{T_2^2}{T_1^2}\right).
\tag{6}
\]
The final parenthesis is the variance of the values \(v_i\) under weights \(v_i/T_1\), hence is nonnegative. Furthermore,
\[
\frac{\sum_i a_iv_i^3}{T_1}
\le
\frac{\max_i v_i}{T_1}\sum_i a_iv_i^2
\le
\delta\sum_i a_iv_i^2
\]
by (5). Thus \(G'\ge0\).

Return to \(s,u,h,Z,\varphi\) from Section 1. On \(Z\), define
\[
D=t\varphi'
=\frac{ts'}s-s-1-G.
\]
At any zero of \(D\), put \(p=ts'/s\). Then
\[
p=1+s+G>0.
\]
Differentiation yields
\[
tD'
=p(1-p-s)+\frac{t^2s''}{s}-tG'.
\]
Since \(s''\le0\), \(G'\ge0\), and \(p\ge1+s\),
\[
tD'\le-2sp<0.
\tag{7}
\]
Every zero of \(D\) is therefore a strict downward crossing. There can be at most one such zero.

It follows that \(\varphi\) has at most two zeros, counted with multiplicity. Since \(h'=w'(1-e^\varphi)\), the derivative \(h'\) also has at most two zeros. Hence \(h=1\) has at most three roots, counted with multiplicity. \(\square\)

### Proof of the uniform bound

Under (2),
\[
\delta\sum_i\frac{a_*}{a_i}
\ge\frac{n\delta}{R}.
\]
Thus \(n\delta\ge R\) implies the three-state criterion.

Otherwise,
\[
n<\frac R\delta,
\qquad
n\le M:=\left\lceil\frac R\delta\right\rceil-1.
\]
Theorem 1 gives at most \(3n\le3M\) states. Since \(M\ge1\), the three-state bound for the remaining values of \(n\) is also at most \(3M\). This proves (3). \(\square\)

**PROVED — necessary feature of any unbounded family.** In the same-side, fixed-\(\delta\) setting, more than three steady states require
\[
\delta\sum_i\frac{a_*}{a_i}<1,
\qquad\text{and consequently}\qquad
\frac{\max_i a_i}{\min_i a_i}>n\delta.
\]
Therefore any family with an unbounded number of steady states must have unbounded normalized-inflow spread.

## 4. COMPUTED — Independent checks and an exact five-state example

**COMPUTED.** The working-folder program `verify.py` was run successfully. It performed:

- 150 exact rational evaluations of the logarithmic-derivative identity in Section 1, across 50 constructed systems with \(1\le n\le10\), including mixed signs.
- Exact polynomial-degree checks \(\deg N\le3n-2\) in those 50 systems.
- 400 exact rational checks of identity (6), with \(1\le n\le20\), together with its sign consequences whenever condition (1) held.
- Interval-arithmetic sign checks for the supplied paper’s example E2.

These finite checks support the derivations; the proofs above do not depend on them.

**COMPUTED.** For E2, use the exact parameters
\[
\nu=(1,1),\qquad \kappa=c=(1,10^{10}),
\]
\[
\alpha=(803/800,1),\qquad d=(1/2,1/2),
\]
\[
k_1=0.9659575375057,\qquad
k_2=3.997396933613\times10^{-6}.
\]
Thus
\[
x_1=1+t,\qquad x_2=1+t/10^{10},
\]
and
\[
h(t)=
\frac{t}{k_1x_1^{803/800}x_2}
+\frac{k_2}{k_1}(x_1x_2)^{1/2}.
\]
Using 70-digit interval arithmetic and exact rational input parameters produced the following rational enclosures:

| \(t\) | Enclosure for \(h(t)-1\) |
|---:|---:|
| \(1\) | \([-0.4840,-0.4830]\) |
| \(10^3\) | \([0.0078,0.0080]\) |
| \(10^6\) | \([-0.0130,-0.0129]\) |
| \(5\cdot10^8\) | \([0.0094,0.0095]\) |
| \(3\cdot10^9\) | \([-0.0078,-0.0077]\) |
| \(10^{10}\) | \([0.0600,0.0601]\) |

**PROVED — consequence of the certified signs and Theorem 2.** Each pair of consecutive test points brackets a root. There are therefore at least five distinct roots. The two-species upper bound, counting multiplicities, is five. Consequently E2 has **exactly five** positive steady states, and all five scalar roots are simple.

For completeness, simplicity implies nondegeneracy of the original steady state. If
\[
F(t)=t-k_1x(t)^\alpha+k_2x(t)^\beta=A(t)(h(t)-1),
\]
then at a root \(F'=Ah'\). The matrix determinant lemma gives
\[
\det D\dot x
=(-1)^n\left(\prod_i c_i\right)F'(t).
\]
Thus all five steady states in E2 are nondegenerate.

**COMPUTED.** Verification output is recorded in `verification.log`. The recorded peak resident memory was below 55 MB. Only one computation process ran at a time.

## 5. COMPUTED — Literature search and reading limits

**COMPUTED.** Web searches were conducted on **2026-12-26 JST**. Search strings included:

- `"power-law" "reversible reaction" "steady states" bound`
- `"fully open" "power-law" "steady states" reversible`
- `"fixed common gap" "steady states"`
- `"reversible reaction" "at most" "3n"`
- `Koiran Portier Tavenas Wronskian real roots sums products sparse polynomials real exponents`
- `site:github.com/the-omega-institute/trureturing "Feliu"`
- `site:github.com/the-omega-institute/trureturing "1807.02991"`
- `site:github.com/lefttosolve2/open-math-agents/pull "steady states"`

The repository-specific searches were searches of the web index, not exhaustive inspections of repository issues or pull requests.

**COMPUTED — Feliu–Helmer.** I inspected the introduction and relevant Section 4 statements, including Conjecture 4.1 and Propositions 4.4 and 4.6. Their setting is mass action. They give the scalar reduction, prove the three-state bound for a same-side case, and conjecture the general reversible three-state bound. These statements do not settle fractional common gaps. [Feliu and Helmer, *Multistationarity and Bistability for Fewnomial Chemical Reaction Networks*](https://arxiv.org/pdf/1807.02991).

**COMPUTED — Bihan–Sottile.** Their abstract states the fewnomial bound
\[
\frac{e^2+3}{4}\,2^{\binom{k}{2}}n^k
\]
for nondegenerate positive solutions, including real exponents. Taking \(k=2\) gives the quadratic bound quoted in the supplied paper. [Bihan and Sottile, *New fewnomial upper bounds from Gale dual polynomial systems*](https://arxiv.org/abs/math/0609544).

**COMPUTED — Koiran–Portier–Tavenas.** I inspected Theorems 9 and 13 and their surrounding text. Theorem 13 bounds zeros of sums of products of bounded-degree polynomials and explicitly permits real powers on intervals where the factors are positive. For a fixed number of summands, its bound is linear in the number of factors. [Koiran, Portier and Tavenas, *A Wronskian Approach to the Real \(\tau\)-Conjecture*](https://arxiv.org/pdf/1205.1015).

**PROVED — application of that existing theorem.** Our scalar equation
\[
k_1\prod_i x_i(t)^{\alpha_i}
-k_2\prod_i x_i(t)^{\beta_i}-t=0
\]
has three summands built from the \(n+1\) positive linear factors
\[
x_1(t),\ldots,x_n(t),t
\]
on \(J\). Thus their Theorem 13 already supplies an \(O(n)\) bound for distinct roots. Linear growth as an order of magnitude is therefore already a consequence of published general root-counting theory. Section 1 supplies a direct bound with constant \(3\), including multiplicities.

**COMPUTED — power-law injectivity literature.** I read the abstracts of Wiuf–Feliu and Müller–Feliu–Regensburger–Conradi–Shiu–Dickenstein. They describe determinant and sign-vector criteria for injectivity and preclusion of multistationarity. I did not verify a fixed-common-gap counting theorem in either paper. [Wiuf and Feliu](https://arxiv.org/abs/1202.3621), [Müller et al.](https://arxiv.org/abs/1311.5493).

**COMPUTED — unavailable source.** The supplied paper reports Correia’s 2026 mass-action proof. The web tool could not retrieve the cited [Zenodo version 2.1 DOI](https://doi.org/10.5281/zenodo.25021451), so I did not independently verify that proof. None of the proofs above depends on it.

**COMPUTED — search conclusion.** A resolution of the unrestricted fixed-\(\delta\) problem was **not found in searched literature**. The exact two-species maximum and criterion (1) were also **not found in searched literature**. These are limited search findings, not claims of novelty or priority.

## 6. CONJECTURED / UNRESOLVED — Remaining scope

The unrestricted fixed-common-gap question remains open in this answer. The bound \(3n\) still depends on the species count, and the uniform bound \(B_{\delta,R}\) requires a fixed restriction on normalized-inflow spread.

The results above settle the two-species case and the bounded-spread special case. They neither construct an unbounded family for one fixed \(\delta\) nor establish a bound depending on \(\delta\) alone.
