Theorems A, B, and C are **CORRECT**, with minor conventions that should be stated explicitly. I found no substantive error in the exchange inequalities, the nested induction, or the classification of equality cases. There is one false explanatory sentence outside the theorems, and one incorrect bibliographic attribution.

This report concerns the frozen `NOTE.md`, SHA-256 `1c4cee417d41d1a5eca3590ec8b748a632d93c60de9360c2097fe01146b2cd5c`. All line references below refer to that version.

The mathematical arguments below are **PROVED** unless explicitly marked **NUMERICAL** or **CONJECTURE**. I read the note, including its proofs, before completing this review; therefore, this is not a blind reconstruction. I did not read the author’s programs. All computational checks were implemented independently from the tree definition.

**Verdict by item**

| Item and lines | Verdict | Finding |
|---|---|---|
| Setting and GFB splits, 7–14 | **CORRECT**, with a specification gap | State that trees are unordered, unlabeled rooted binary tree shapes, counted up to rooted isomorphism. |
| Theorem A.1, 18 | **CORRECT** | The listed root splits, recursively applied, characterize all minimizers. |
| Theorem A.2, 19–22 | **CORRECT**, with a notation gap | Explicitly extend \(m(1)=m(2)=0\), since the formula uses \(m(r)\) at \(r=2\). |
| Theorem A.3, 23–24 | **CORRECT** | The binary-digit count is correct for tree shapes. |
| Theorem B, 26–28 | **CORRECT** | Infinite total mass of \(\mu\) is allowed. The stated uniqueness condition suffices. |
| Theorem C, 30 | **CORRECT** | Both endpoints and both exclusion arguments are valid. |
| Explanatory sentence after C, 32 | **WRONG** | It omits the optional non-GFB minimizers at subtree sizes \(2^k+2\). |
| Prior-art description, 35–36 | **CORRECT** | Subject to the distinction between the arXiv and book proposition numbers explained below. |
| Attribution “Hamoudi … 1903.11670,” 37 | **WRONG** | That preprint is by Coronado and Rosselló. |
| Definitions, representative splits, and digit formula, 42–58 | **CORRECT** | The extension to \(r=J\) is valid and is needed at boundary cases. |
| (M), 61 | **CORRECT** | At \(\theta=2,A=x=1\), handle the separately defined value \(h(1,1)=0\) directly. |
| (S), 63–66 | **CORRECT** | The identity and complete equality list are correct. |
| (X)(i), 69 and 72–73 | **CORRECT** | The displayed strictly positive lower bound is valid. |
| (X)(ii), 70 and 74–75 | **CORRECT** | Both branches, including the derivative argument, are valid. |
| (X)(iii), 71 and 76–77 | **CORRECT** | The factorization, signs, and exceptional equality case are correct. |
| (G), 79–85 | **CORRECT** | The induction and the comparison of decreases work, including \(r=J-1\). |
| (G1), 87–90 | **CORRECT** | Its use of induction is legitimate when placed inside the main induction. |
| (G2), 92–97 | **CORRECT** | Both branches work, including \(r=J-1\) and the smallest possible \(J\). |
| Descending induction for \(U(n,s)\), 100–109 | **CORRECT** | There is no circular dependence. |
| Exhaustiveness and exceptional exchange equality, 111–117 | **CORRECT** | No type pair is omitted. |
| C5 and C6, 119–122 | **CORRECT** | Both comparisons are strict. |
| C2, 124–131 | **CORRECT** | All three orderings of \(A,B,P\) are covered. |
| C3, 133–141 | **CORRECT** | Both subcases are valid, including their common boundary. |
| C4, 143–148 | **CORRECT** | Both subcases work; in fact the displayed numerator \(N\) is strictly positive. |
| Derivation and count for A, 153–154 | **CORRECT** | Details are supplied below. |
| Integral and uniqueness argument for B, 156 | **CORRECT** | A rigorous justification without finite total mass is supplied below. |
| Derivation of C, 158–160 | **CORRECT** | The integral formula has exactly the stated range \(0<\alpha<1\). |
| Computational reports, 163–168 | **NUMERICAL** | Independent checks are reported below. I do not certify the author’s execution history or random-trial count. |
| Conjecture, 167 | **CONJECTURE** | Supported by my finite checks; no all-\(n\) proof obtained. |

The first two specification gaps are readily repaired. Add: “Throughout, trees are unordered, unlabeled rooted binary tree shapes, considered up to root-preserving isomorphism,” and define \(m(1)=m(2)=0\).

For the false explanatory sentence, line 32 says, in translation, that differences from GFB occur only at sizes \(2^k+1\), or in trees containing such subtrees. A counterexample is \(n=10\): the tree with perfectly balanced subtrees of sizes \(8\) and \(2\) is a minimizer, with
\[
m(10)=\frac{8-2}{10-2}=\frac34,
\qquad
\min I_2=\frac{3}{32}.
\]
It differs from the GFB tree, whose root split is \((6,4)\), and contains no subtree of size \(2^k+1\) for \(k\ge2\).

A correct replacement is:

> Departures from GFB arise from mandatory splits \((2^k,1)\) at subtree sizes \(2^k+1\), \(k\ge2\), and optional splits \((2^k,2)\) at subtree sizes \(2^k+2\), \(k\ge3\), recursively throughout the tree.

**Exchange lemma: CORRECT.** Write \(T=A+P+b\). Since \(b<P\),
\[
h(A+P,b)-h(A+b,P)
=\frac{\min\{2(P-b),2A\}}{T-\theta}>0.
\]
For (i), monotonicity gives \(h(A,P)\ge h(A,b)\), including the separately defined cherry case.

For (ii), first suppose \(P\le A+b\). The expression
\[
E(P)=\frac{P-A}{A+P-\theta}
+\frac{2(P-b)}{A+P+b-\theta}
-\frac{A-b}{A+b-\theta}
\]
is strictly increasing in \(P\ge A\). At \(P=A\), it equals
\[
\frac{(A-b)(b-\theta)}
     {(2A+b-\theta)(A+b-\theta)}
\ge0.
\]
Therefore \(P>A\) gives strict positivity.

For \(P>A+b\), put \(x=A+P-\theta\). The derivative condition is exactly
\[
\phi'(P)\ge0
\iff
\left(1+\frac b x\right)^2\ge\frac{2A}{2A-\theta}.
\]
For \(\theta\le0\), the right side is at most one. For \(\theta>0\), the assumptions give \(x\le3A-\theta\), \(b\ge\theta\), and \(A>b\), so
\[
\left(1+\frac b x\right)^2
\ge1+\frac{2b}{3A-\theta}
\ge1+\frac{\theta}{2A-\theta}
=\frac{2A}{2A-\theta}.
\]
The value at \(P=A+b\) is already strictly positive. This proves the remaining branch.

For (iii), direct simplification gives
\[
E=
\frac{(P-b)\bigl(2Pb-\theta T+\theta^2\bigr)}
{(A+P-\theta)(A+b-\theta)(T-\theta)}.
\]
All denominators are positive in the relevant cases.

If \(\theta\le0\), its numerator factor is positive. If \(0<\theta\le1\), \(b\ge2\), and \(A\le2P-1\), then
\[
2Pb-\theta T+\theta^2
\ge 2Pb-T+1
\ge(2P-1)b-3P+2
\ge P>0.
\]
If \(\theta=2\) and \(b\ge3\), it becomes
\[
2\bigl((P-1)(b-1)+1-A\bigr)
\ge2(2P-1-A)\ge0.
\]
Equality requires both \(b=3\) and \(A=2P-1\). Thus the equality statement is exact.

**(G), (G1), and (G2): CORRECT, including the boundary cases.** In (G), the formula for \(g(a)\) remains valid at \(r=J-1\), because the digit formula was explicitly extended to \(r+1=J\). There is no unhandled change of binary scale at this boundary.

When \(2^p\) is increased, putting \(K=2^{p+1}\), the decrease of the left side of the desired inequality is
\[
\frac{K-2}{(K+r-1)(K+r-2)},
\]
whereas the decrease of its right side is
\[
\frac{2K}{(K+r-1)(2K+r-1)}.
\]
The required comparison reduces to
\[
Kr+K+2r-2\ge0.
\]
Consequently, strictness at the initial scale propagates to every larger scale.

At the initial scale, if \(r=J/2\), the cross-multiplied difference is exactly
\[
\frac{J^2}{4}+J-1>0.
\]
Otherwise, the induction on \(r\) applies. Here \(r\ge2\) forces \(J\ge4\); \(J=2\) is not an omitted case.

For (G1), the use of
\[
f(r+1)-f(r)\le h(r,1)
\]
is legitimate because \(r+1<a+1\). At \(r=J-1\), the extended digit formula again gives the displayed difference formula without modification. The smallest boundary \(r=1,J=2\) is valid: \(f(2)-f(1)=h(1,1)=0\).

For (G2), the branch \(r+2\le J\) uses only the smaller-total inequality at total \(r+2\). This includes \(r=2\), where
\[
f(4)-f(2)=h(2,2)=0.
\]

For its other branch, \(r=J-1\), one has \(J\ge4\) and \(2J\le2^p\). An exact form of the difference being bounded is
\[
\begin{aligned}
S_p(J+1)-S_p(J-1)
={}&\frac{J-1}{3J-1}-\frac13-\frac1{2J-3}\\
&+\sum_{K=4J,8J,\ldots,2^p}
\frac{2(K-2)}{(K+J-1)(K+J-3)}.
\end{aligned}
\]
The first two terms together are negative, and each summand is less than \(2/K\). Therefore this expression is strictly less than \(1/J\), including when the sum is empty.

Repeated H decompositions give \(f(J-1)\ge f(3)=1=f(J+1)\). Hence
\[
f(a+2)-f(a)<\frac1J\le\frac14<1-\frac2a.
\]
The last inequality is valid because a \(\theta=2\) L-type size is at least \(10\). This completes the boundary argument.

**Order of induction in §4.1: CORRECT.** A fully explicit formulation is:

Fix \(\theta=2\) or \(\theta\le1\). Assume \((*)\) for all smaller totals than \(n\). At total \(n\), prove
\[
U(n,s):F(n-2^s,2^s)\ge0
\]
in descending order of \(s\), over \(2^s<n\). Then prove the cases with neither summand a power of two.

In the exchange branch \(b<P\), the same-total invocation is \(U(n,\log_2P)\). Since \(P>b=2^s\), its exponent is strictly larger than \(s\), so it has already been proved. The other invocation has total \(A+b=n-P<n\).

The uses of (G1) and (G2) require only totals \(r+1<n\) and \(r+2<n\), respectively. The other branches use representative splits or explicit formulas. Thus no branch invokes the statement currently being proved.

**Exhaustiveness and strictness in §4.2: CORRECT.** Since \(b\) is not a power of two, \(b=P\) cannot occur. For \(b>P\), the classification is exhaustive:

| Type of \(a\) | Range of \(b\) | Possible cases |
|---|---|---|
| U | \(P<b\le a=P+1\) | \(b=a\) |
| H | \(P<b\le a<2P\) | U gives C5; H gives C2; L gives C3 |
| L | \(2P<b\le a<3P\) | U gives C5; L gives C2 |
| L | \(P<b<2P\) | U gives C6; H gives C2; L gives C4 |

For \(\theta\le1\), the U entries are absent.

When \(b<P\), the only possible non-strict exchange is
\[
\theta=2,\quad b=3,\quad A=2P-1.
\]
Here \(P\ge4\), and the subsequent power-summand comparison has the other summand
\[
A+b=2P+2.
\]
This is L-type with representative power \(P\); the \(b=P\) branch of §4.1 is strict. Consequently the original comparison is strict too. The exceptional exchange equality produces no additional minimizing root split.

For the U/U case, the displayed strict inequality can be made explicit:
\[
F(2^p+1,2^p+1)
=2-\left(1-2^{-p}\right)
=1+2^{-p}>0.
\]

C5 uses (G) with exactly the needed denominator, since \(\lfloor\log_2a\rfloor=p\) and
\[
n-2=a+2^p-1.
\]
In C6, the difference between the proposed lower and upper bounds is
\[
h(A,P)+\frac{2(A-P)}{n-2}>0.
\]
Both cases are correct.

**C2: CORRECT in all three subcases.** The same-total comparison uses the already established power-summand result with power \(2P\); the comparison at total \(A+B\) uses the outer induction.

In the mixed case \(A>P>B\), the identity
\[
h(A,P)+h(B,P)-h(A,B)
=
\frac{uv}{K+u-v}
\left(\frac1{K-v}-\frac1{K+u}\right)\ge0
\]
is correct, and the remaining root difference is strictly positive.

In the H/H case, the first lower-bound step can be checked by the exact identity
\[
\begin{aligned}
&(2B-\theta)(n-\theta)
 -(P+B-\theta)(A+B-\theta)\\
&\quad-\bigl(2P(P-\theta)-B(A+B-\theta)\bigr)
=(2B-P)(n-\theta)\ge0.
\end{aligned}
\]
The subsequent estimate uses integer bounds \(A,B\le P-1\) and gives
\[
P(4-\theta)-2-\theta\ge0.
\]
The restrictions on \(P\), including the exclusion of U-type cases at \(\theta=2\), are sufficient. The first term in the bracket is already strictly greater than \(1/(n-\theta)\), so a possible equality in this auxiliary estimate does not destroy strictness of \(E_2\).

**C3: CORRECT in both subcases.** For \(\theta=2\), exclusion of U-type \(b\) gives \(v\ge2\). Thus
\[
A+B\ge2Q+2,
\]
and the representative-split expressions for \(f(A+B)\) are valid. This exclusion is essential and is correctly stated.

For \(v\le u\), the first bracket is at least \(v/(n-\theta)\), the second positive term is strictly greater than \(v/(n-\theta)\), and the third bracket is nonnegative. They dominate the negative term \(-2v/(n-\theta)\).

For \(v\ge u\), the key identity is
\[
\begin{aligned}
&(2Q-\theta)(n-\theta)
 -(2Q+v-\theta)(2Q+v-u-\theta)\\
&\qquad=4Q(2Q-\theta)-v(2Q+v-u-\theta)
\ge Q(5Q-3\theta)>0.
\end{aligned}
\]
It holds for \(Q\ge2\) and \(\theta\le2\). The other bracket is nonnegative, and
\[
\frac{u}{4Q-u-\theta}>\frac{u}{n-\theta}.
\]
Therefore this branch is strict as well.

At \(v=u\), either representation may be used; both are valid and both yield strict positivity. There is no missing equality case there.

**C4: CORRECT; \(N>0\).** The stated expansion of \(N\) is exact. There is also a simpler uniform proof of its sign. Put \(t=r-Q\ge0\). As a function of \(\theta\),
\[
N(\theta)=t\theta^2-2t(r+2Q)\theta
+r(2Q^2+5Qt+t^2).
\]
For \(\theta\le2\),
\[
N'(\theta)=2t(\theta-r-2Q)\le0.
\]
Consequently,
\[
\begin{aligned}
N(\theta)\ge N(2)
={}&2Q^3+Qt(7Q-12)\\
&+t^2(6Q-4)+t^3+4t>0,
\end{aligned}
\]
because \(Q\ge2\). This covers \(t=0\) too. The note’s weaker conclusion \(N\ge0\) is therefore sufficient and correct.

In the \(r<Q\) branch, the root difference is exactly \(2r/(n-\theta)>0\). The remaining inequality follows from
\[
\frac r{2Q+r-\theta}
+\frac{r'}{2Q+r'-\theta}
\ge
\frac{|r-r'|}{2Q+r+r'-\theta}.
\]
For example, if \(r\ge r'\), the first term alone is at least the right side. Hence this case is strict.

**Equality cases and Theorem A: CORRECT.** The proof establishes strict positivity whenever neither root summand is a power of two. The remaining branches give precisely:

- equal powers of two;
- the representative split;
- at \(\theta=2\), the additional split \((2^k,2)\);
- at \(\theta=1\), the additional split \((2^k,1)\).

At \(\theta=2\), the extra split coincides with the representative split at \(n=6\); it becomes a genuinely different split only at \(n=2^k+2\), \(k\ge3\). At \(\theta=1\), the extra leaf split becomes genuinely different at \(n=2^k+1\), \(k\ge2\).

The recursively defined candidate tree realizes \(f(n)\). Conversely, the inequality \((*)\), followed inductively down the tree, proves that every tree has cost at least \(f(n)\). Equality requires both an allowed root split and minimizing subtrees. This proves the asserted recursive characterization.

The minimum-value formula is exactly the digit formula for \(f\), now identified with \(m\). In particular,
\[
m(2^k+2)
=\frac12+\sum_{i=3}^{k}2^{1-i}
=1-2^{1-k}.
\]

For counting, every minimizing split has a power-of-two child, whose minimizing tree is unique. Apart from a perfectly balanced split, the child sizes are unequal, so no additional symmetry factor enters. Therefore
\[
c(6)=1,\qquad
c(2^k+2)=1+c(2^{k-1}+2)\quad(k\ge3),
\]
and hence
\[
c(2^k+2)=k-1\quad(k\ge2).
\]
Also \(c(2^k+1)=1\).

For \(r\ge3\), stripping the larger binary scales encounters only unique root choices until the remaining size is \(r\). Thus \(c(2^k+r)=c(r)\). Eventually either no exceptional size is encountered, or the remaining size has precisely the two lowest set bits \(2^k\) and \(2\). This proves A.3, including the assertion that all other counts are one.

**Theorem B with infinite mass: CORRECT.** Define
\[
C_\theta(T)=
\sum_{v:n_v>2}\frac{|a_v-b_v|}{n_v-\theta},
\qquad
C(T)=\sum_v|a_v-b_v|.
\]
The fixed-\(\theta\) result proves that the GFB tree \(G_n\) minimizes \(C_\theta\) for every \(\theta\le1\), uniquely for every \(\theta<1\).

The hypothesis \(w(3)<\infty\) gives
\[
\int_{(-\infty,1]}\frac{d\mu(\theta)}{3-\theta}<\infty.
\]
For every fixed tree,
\[
0\le C_\theta(T)\le\frac{C(T)}{3-\theta}.
\]
Thus its integral is finite even when \(\mu((-\infty,1])=\infty\). Tonelli’s theorem gives
\[
W(T)=\kappa C(T)+\int C_\theta(T)\,d\mu(\theta).
\]
All these quantities are finite, so subtraction is legitimate.

The ordinary Colless contribution is minimized by GFB. This follows either from the cited ordinary-Colless result or, self-containedly, by multiplying the fixed-\(\theta\) inequality by \(-\theta\) and taking \(\theta\to-\infty\) in the finite vertex sums.

Therefore
\[
W(T)-W(G_n)
=\kappa\bigl(C(T)-C(G_n)\bigr)
+\int\bigl(C_\theta(T)-C_\theta(G_n)\bigr)\,d\mu(\theta)
\ge0.
\]

If \(T\ne G_n\), then the integrand is strictly positive for every \(\theta<1\). Hence \(\mu((-\infty,1))>0\) makes the integral strictly positive. No uniform positive lower bound in \(\theta\) is needed.

If a value at cherries is desired, define
\[
w(2)=\kappa+\int\frac{d\mu(\theta)}{2-\theta}.
\]
It is finite because \(1/(2-\theta)\le2/(3-\theta)\) for \(\theta\le1\). Alternatively, simply omit cherry terms, whose imbalance is zero.

The stated equality description for the pure weight \(1/(n-1)\) follows from the \(\theta=1\) equality cases already established.

**Theorem C: CORRECT, including \(\alpha=1\).** For \(0<\alpha<1\), substituting \(c=nt\) gives
\[
\int_0^\infty\frac{c^{-\alpha}}{n+c}\,dc
=n^{-\alpha}\int_0^\infty\frac{t^{-\alpha}}{1+t}\,dt
=n^{-\alpha}\frac{\pi}{\sin(\pi\alpha)}.
\]
The integral converges at zero because \(\alpha<1\), and at infinity because \(\alpha>0\). This gives exactly the representation in the note, with positive measure supported on \(\theta<0\). Its total mass is infinite, but Theorem B permits that.

At \(\alpha=1\), use the separate identity \(w(n)=1/(n-0)\), namely \(\theta=0\). At \(\alpha=0\), use the constant weight. Thus GFB is minimizing for \(0\le\alpha\le1\), uniquely for \(0<\alpha\le1\).

For \(\alpha<0\), the two explicit six-leaf trees have costs
\[
2\,6^{-\alpha}
\quad\text{and}\quad
2\,3^{-\alpha},
\]
and the second is smaller.

For \(\alpha>1\), the GFB tree at \(n=2^k+1\) has cost
\[
\sum_{i=1}^{k}(2^i+1)^{-\alpha}\ge3^{-\alpha},
\]
whereas the tree with a leaf and a perfectly balanced \(2^k\)-leaf subtree has cost
\[
(2^k-1)(2^k+1)^{-\alpha}\longrightarrow0.
\]
This proves the converse.

**Independent exact checks — NUMERICAL.** The programs retained in the working folder are `referee_check.py`, `lemma_check.py`, `algebra_check.py`, and `weight_control.py`. Each computational job finished within the requested one-minute limit.

The dynamic program considers every unordered root-size split and uses exact rational arithmetic:
\[
M_\theta(n)=
\min_{1\le a\le n/2}
\left(M_\theta(a)+M_\theta(n-a)
+\frac{n-2a}{n-\theta}\right),
\]
with the cherry handled separately. It retains every minimizing split and counts minimizing unordered tree shapes. For equal child sizes, it uses combinations with repetition, rather than multiplying ordered counts.

| Check | Independently checked range | Result |
|---|---|---|
| Theorem A: values, complete root-split sets, and counts | \(1\le n\le768\) | All agree |
| Enumeration of every unordered rooted binary tree shape, scored directly | \(1\le n\le17\) | Values and counts agree; 24,631 shapes at \(n=17\) |
| \(\theta=1\): values and complete root-split sets | \(1\le n\le300\) | All agree |
| \(\theta=9/10,1/2,0,-1,-7,-100,-100000\) | \(1\le n\le320\) | Values and root-split sets agree; minimizer unique |
| Non-power type classification and strict \(F(a,b)>0\), plus the applicable G estimates and exchange checks | \(3\le b\le a\le300\), for the preceding eight parameters and \(\theta=2\) | All pass |
| Proposed middle-interval representative tree | \(1\le n\le320\), \(\theta=101/100,3/2,19/10\) | Values and unique root-split sets agree |

The following broken controls were detected:

1. Removing the valid split \((8,2)\) from the predicted minimizing set at \(n=10,\theta=2\) fails the split-set comparison.
2. Using GFB at \(n=5,\theta=2\) gives \(4/3\), whereas the independently computed minimum is \(1\).
3. Extending the proposed representative rule beyond the parameter range fails: at \(\theta=21/10,n=10\), the DP gives \(60/79\), whereas the representative candidate gives \(2360/3081\). At \(\theta=5/2\), a discrepancy already occurs at \(n=7\).

The author’s claim that monotonicity of \(w(n)\) and \(nw(n)\) is insufficient also has a deterministic, **PROVED** counterexample:
\[
w(n)=\max\left\{\frac1n,\frac16\right\}.
\]
This weight is nonincreasing, and \(nw(n)=\max\{1,n/6\}\) is nondecreasing. At \(n=13\), GFB has cost
\[
W(G_{13})=\frac13+\frac15+\frac36=\frac{31}{30}.
\]
The tree with root split \((7,6)\), with subtrees \((4,3)\) and \((4,2)\) and perfectly balanced power-of-two subtrees, has cost
\[
\frac13+\frac16+\frac26+\frac16=1<\frac{31}{30}.
\]
Thus the substantive assertion in the last line is correct, independently of the reported random experiment.

**Prior art and primary-source verification.** The literature check was completed by **2026-12-24 09:37:17 JST**.

| Source | Verified content and relevance |
|---|---|
| Fischer–Herbst–Kersting–Kühn–Wicke, [arXiv:2109.12281v2](https://arxiv.org/pdf/2109.12281) | Section 9.9, printed p. 42, explicitly leaves the arbitrary-\(n\) minimum, minimizing shapes, and their number open. Appendix A.1.7, Proposition 37, printed p. 97, proves that zero occurs exactly for powers of two and fully balanced trees. |
| Fischer et al., 2023 book, Chapter 14 | The authors’ [I₂ fact sheet](https://treebalance.wordpress.com/i%E2%82%82-index-equal-weights-colless-index/) identifies the corresponding book result as Proposition 14.4 and lists the non-power-of-two minimum questions as open. The publisher chapter endpoint was unavailable through the browsing tool; I verified the arXiv counterpart and the authors’ page. |
| Cleary–Fischer–St. John, [arXiv:2502.12854v3](https://arxiv.org/html/2502.12854v3#S4.SS1) | Theorem 4.1 proves unique GFB minimization for \(\sum_v f(n_v)\), with \(f\) strictly increasing and strictly concave. It does not directly cover a toll depending on both daughter sizes. |
| Coronado–Fischer–Herbst–Rosselló–Wicke, [arXiv:1907.05064v2](https://arxiv.org/pdf/1907.05064) | Gives the ordinary Colless minimum, characterizes its minimizers, and proves GFB minimality in Theorem 6. It supplies the \(\kappa\) contribution in B and the case \(\alpha=0\) in C. |
| Coronado–Rosselló, [arXiv:1903.11670v4](https://arxiv.org/pdf/1903.11670) | This is an ordinary-Colless predecessor, explicitly subsumed by 1907.05064. The note’s attribution to “Hamoudi” is incorrect. |
| Fischer–Hamann–Wicke, [“Metaconcepts of Rooted Tree Balance”](https://link.springer.com/article/10.1007/s11538-025-01509-y), 2025 | Studies families built from balance values, clade sizes, and leaf depths. I found no result there settling the daughter-size-weighted I₂ minimum or the resolvent-weight family in B. |
| Bauman–Rosenberg, [arXiv:2610.40894](https://arxiv.org/html/2610.40894) | Develops basis representations and Yule-model moments. Appendix A.10 represents I₂ using daughter numbers and states that it cannot be represented by the clade-number basis. Section 7.1 expressly describes the paper’s focus as probabilistic. I found no arbitrary-\(n\) I₂ minimum theorem there. |

The last source also strengthens the distinction from 2502.12854: the issue is not merely the appearance of a different local formula; I₂ lacks a representation in the clade-number basis used by that theorem. [Bauman–Rosenberg, Appendix A.10](https://arxiv.org/html/2610.40894#A1.SS10)

The searches included:

- `"equal weights Colless"` with `minimum`, `minimal`, and `minima`;
- `"I_2" "Colless" minimum tree`;
- `"I2" "Colless" "minimizers"`;
- `"weighted Colless" minimum`;
- `"Colless" "weights" "minimum" "GFB"`;
- `"Colless" "n^{-alpha}"`;
- OEIS-indexed searches for `Colless`;
- GitHub issue searches in `the-omega-institute/trureturing` for `Colless` and `2109.12281`;
- an all-state pull-request search in `lefttosolve2/open-math-agents` for `Colless`.

The GitHub searches returned no matching issues or pull requests; the OEIS-indexed search produced no relevant entry. In the sources and searches above, I did not locate an earlier arbitrary-\(n\) characterization equivalent to Theorem A, or an earlier statement of the full weight families in B and C. This is a bounded literature-search conclusion, not a proof of priority.

**The conjecture for \(1<\theta<2\): still CONJECTURE.** My exact checks agree with the proposed unique representative tree through \(n=320\) at the three parameters listed above. I did not obtain a short proof for all \(n\).

Two exact comparisons explain the proposed changes at the endpoints. At five leaves,
\[
C_\theta(G_5)-C_\theta((4,1))
=\frac1{3-\theta}-\frac2{5-\theta}
=\frac{\theta-1}{(3-\theta)(5-\theta)}>0.
\]
Thus the GFB split loses immediately above \(\theta=1\).

At ten leaves, comparing the two \(\theta=2\) minimizing shapes gives
\[
C_\theta((8,2))-C_\theta((6,4))
=\frac4{10-\theta}-\frac2{6-\theta}
=\frac{2(2-\theta)}{(10-\theta)(6-\theta)}>0,
\]
where the six-leaf subtree has split \((4,2)\). Thus this endpoint tie breaks in favor of the representative split below \(\theta=2\).

These comparisons are proved, but they do not establish global optimality against every other tree. The conjecture should remain explicitly labeled as such.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`NOTE.md`, not included), written before the text of [AMR-2026-023](../papers/equal-weights-colless/paper.md). Section 10 of the paper lists what was taken over from the report. The reference to Theorem 6 of arXiv:1907.05064 should be to Proposition 6; see ANS-424. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `c311ae6b0d64c2930d1c266ae2e619966397cf16c412f0036470d9b810652f9f`.
