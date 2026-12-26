# ANS-922 — Referee report on AMR-2026-140

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-140](../papers/online-ramsey-stars-long-paths/paper.md); the line numbers refer to it. That draft presented its results for k at least 4. Afterwards an earlier claim of the exact value for k = 4 was found in another public repository, which the reviewer did not know; the text was rewritten to state results for k at least 5 only, and was not reviewed again. So the published report does not claim the statements below on k = 4 as new. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `a10b0082d39d2f1c0880998eb5ade95bd708acb893a125263865a7326a66fa9e`.

**Verdict: CORRECT for both theorems.** The repaired Painter inequality holds, including equality at \(k=4\). Builder’s stopping rule terminates, the exceptional joins cost only \(O_k(1)\) in total, and the cycle construction gives exactly the requested number of vertices.

For every fixed integer \(k\ge4\), the proofs establish
\[
\boxed{\frac{k+3}{4}+\frac1{4(k+1)}
\le L_k\le \min\!\left\{\frac{k}{2},\frac{k+3}{3}\right\}.}
\]
In particular,
\[
\boxed{\frac95\le L_4\le2,\qquad \frac{49}{24}\le L_5\le\frac52.}
\]
The strict improvement on the lower bound answers the sharpness question for every \(k\ge4\). The exact values remain undetermined by these arguments.

**Scope.** Line numbers refer to the frozen `paper.md`, counting blank lines. The SHA-256 of `SHA256SUMS` begins `0d138363`, as requested. All six files matched the manifest. I left the frozen folder untouched. The prior-work search was incomplete because several live bibliographic services were inaccessible. I make no novelty claim.

## 1. Source, question and normalization

**CORRECT — lines 9, 13, 75 and 77.** I compared the quotation on line 13 with the text of §3 of arXiv:2608.27405v2. It matches after normalizing whitespace and mathematical markup. My preliminary message reporting a discrepancy was mistaken.

The game is played on the infinite complete graph. Builder chooses a previously unexposed edge each round. Painter immediately and irrevocably chooses red or blue. Builder wins on a red copy of the first graph or a blue copy of the second. Copies need not be induced. The online Ramsey number is the least worst-case number of rounds Builder can guarantee. \(K_{1,k}\) has \(k\) edges, and \(P_n,C_n\) have \(n\) vertices. [Beilis, Curbelo and Koizumi, v2, §1](https://arxiv.org/html/2608.27405v2#S1)

### Verbatim source statements

The following quotations preserve the wording and formulas of v2, with Markdown math delimiters and normalized spacing.

**Proposition 1.1, p. 2**

> For every positive integer \(k\), there is an \(L_k>0\) such that
> \[
> \lim_{n\to\infty}\frac{\tilde r(K_{1,k},P_n)}n
> =L_k=\lim_{n\to\infty}\frac{\tilde r(K_{1,k},C_n)}n.
> \]

**Section 3, p. 10**

> In this paper, we improved the asymptotic upper bounds for the online Ramsey numbers of a fixed star versus a long path or cycle. In particular, for every fixed positive integer \(k\), we proved
> \[
> \tilde r(K_{1,k},P_n)\leq\left(\frac{k+3}{3}\right)n+o(n),
> \]
> and, consequently,
> \[
> \tilde r(K_{1,k},C_n)\leq\left(\frac{k+3}{3}\right)n+o(n).
> \]
> Together with the previously known lower bounds, this gives
> \[
> \left(\frac{k+3}{4}+o(1)\right)n
> \leq\tilde r(K_{1,k},P_n),\,\tilde r(K_{1,k},C_n)
> \leq\left(\frac{k+3}{3}+o(1)\right)n.
> \]
> For each fixed \(k\), Proposition 1.1 shows that the path and cycle problems have the same asymptotic coefficient. It is therefore natural to define
> \[
> L_k=\lim_{n\to\infty}\frac{\tilde r(K_{1,k},P_n)}n
> =\lim_{n\to\infty}\frac{\tilde r(K_{1,k},C_n)}n.
> \]
> Our results imply
> \[
> \frac{k+3}{4}\leq L_k\leq\frac{k+3}{3}.
> \]
> Determining \(L_k\) for \(k\geq4\) remains open and interesting. In particular, it would be worthwhile to determine whether the known lower bound is asymptotically sharp for values of \(k\) beyond \(k=3\), or whether further improvements to both the Builder and Painter strategies are possible.

[Source, §3, p. 10](https://arxiv.org/pdf/2608.27405v2#page=10)

The finite bounds quoted in the introduction of the source are

> \[
> \frac12\left\lfloor\frac n2\right\rfloor(k-1)+n-1
> \leq\tilde r(K_{1,k},P_n)\leq k(n-2)+1
> \]
> and
> \[
> \frac{k+3}{4}n\leq\tilde r(K_{1,k},C_n)\leq kn.
> \]

[Source, §1, p. 1](https://arxiv.org/pdf/2608.27405v2#page=1)

### Additive constants and limits — PROVED

Write \(a_n=\tilde r(K_{1,k},P_n)\) and \(c_n=\tilde r(K_{1,k},C_n)\). The proof of Theorem 1.6 in the earlier paper gives, for \(n\ge k+2\),

> \[
> \begin{aligned}
> \tilde r(K_{1,k},P_n)
> &\leq\tilde r(K_{1,k},C_n)\\
> &\leq\tilde r(K_{1,k},P_{n+2k})+3k\\
> &\leq\tilde r(K_{1,k},P_n)+3k+2k^2.
> \end{aligned}
> \]

Thus \(0\le c_n-a_n\le 3k+2k^2\) in that range. The earlier paper’s Theorems 1.4–1.6 establish existence and equality of the limits. The source’s \(o(n)\) upper-bound error and the frozen paper’s \(O_k(1)\) upper-bound error are distinct assertions. [Beilis and Curbelo, arXiv:2604.15643v2, §4](https://arxiv.org/html/2604.15643v2#S4)

There is also a short independent verification. Play two path strategies on disjoint fresh vertex sets, then use the joining strategy of line 53. This gives \(a_{i+j}\le a_i+a_j+3k-1\), since the resulting path has \(i+j+1\) vertices. Consequently \(a_n+3k-1\) is subadditive, so \(a_n/n\) converges by Fekete’s lemma. For \(n\ge3\), take a blue \(P_n\), discard one end from the selected path, and join the two ends of the remaining \(P_{n-1}\) through a fresh vertex. Hence \(a_n\le c_n\le a_n+3k-1\). This also proves the common-limit assertion and gives a smaller sufficient additive constant.

## 2. Painter — Theorem 1, lines 15–47

**CORRECT — PROVED.** The rule works for all edge orders. The essential point is that the invariant holds simultaneously for every eligible choice of \(F\), even when an endpoint already has blue edges outside \(F\).

### Constants, weights and induction

**Lines 15–16 and 22–25 — CORRECT.** Put
\[
D=k-1\ge3,\qquad \varepsilon=\frac1{D+2},\qquad
m=\frac{D+\varepsilon}{4},\qquad T=2m.
\]
Then
\[
0<\varepsilon\le\tfrac15,\qquad
4m=(D+1)(1-\varepsilon)=D+\varepsilon,\qquad
m=\frac{k^2}{4(k+1)}.
\]
In particular \(m\ge4/5\), \(T\ge8/5\). For red degree \(d\), the unmarked weights are
\[
A_0=0,\quad A_d=d-\varepsilon\ (1\le d\le D-2),\quad
A_{D-1}=D-1,\quad A_D=4m.
\]
A vertex is marked once incident to any blue edge. For its degree \(b=0,1,2\) in \(F\), the three marked weights are
\[
C_d=(1-\varepsilon)(d+1),\quad
B_d=m+(C_d-T)_+=\max(m,C_d-m),\quad T.
\]
They are nonnegative, with \(C_D=4m,\ B_D=3m\). At any finite time only finitely many vertices have nonzero weight.

**Lines 27–28 — CORRECT.** Initially \(F=\varnothing\) and every vertex has weight \(A_0=0\). For any eligible \(F\) after a move, delete the new edge if present to obtain an eligible old \(F'\). Only the two exposed endpoints can change weight. The induction requires
\[
\Delta W+2(|F|-|F'|)\le2.
\]
This includes arbitrary disconnected sets \(F\) of maximum degree two, including cycles.

**Lines 20 and 30 — CORRECT.** Red degree never exceeds \(D\) by line 32. For a blue \(P_n\), the \(n-2\) internal vertices have weight \(T\). For a blue \(C_n\), all \(n\) vertices have weight \(T\). Dividing the invariant by two gives
\[
a_n\ge n-1+m(n-2)\quad(n\ge2),\qquad
c_n\ge n+mn\quad(n\ge3).
\]
The path bound holds at \(n=2\) with empty interior. In fact the two path ends each have weight at least \(m\), so the same argument even gives \(a_n\ge(1+m)(n-1)\). This strengthening is immediate from the stated weights.

### Red and omitted-blue moves

**Line 32 — CORRECT.** Subtracting consecutive \(A\)'s yields the following red increment bounds.

| Pre-move status | Increment |
|---|---:|
| Marked, \(d<D\) | \(1-\varepsilon\) |
| Unmarked, \(d=0\) | \(1-\varepsilon\) |
| Unmarked, \(1\le d\le D-3\) | \(1\) |
| Unmarked, \(d=D-2,D-1\) | \(1+\varepsilon\) |

At \(D=3\) the unit-increment range is empty. An endpoint of degree \(D\) forces blue. With both degrees below \(D\), the sum **equal to 2** permits red. That equality is essential.

**Line 34 — CORRECT.** A red edge leaves \(F\) and the marks unchanged. The increment of \(C_d\) is \(1-\varepsilon\). The map \(x\mapsto(x-T)_+\) is nondecreasing and 1-Lipschitz, so \(B_d\) increases by at most \(1-\varepsilon\), even across the breakpoint. The weight \(T\) is constant. The rule therefore bounds the total increase by 2 and preserves the degree cap.

**Line 36 — CORRECT.** For an omitted blue edge only newly marked endpoints change. Direct subtraction gives
\[
C_d-A_d=
\begin{cases}
1-\varepsilon&d=0,\\
1-d\varepsilon&1\le d\le D-2,\\
2\varepsilon&d=D-1,\\
0&d=D.
\end{cases}
\]
The last two values use \(C_{D-1}=D-1+2\varepsilon\) and \(C_D=A_D\). Each change is at most 1.

### Selected blue edge and the repaired inequality

**Line 38 — CORRECT.** The new edge costs 2 in the term \(2|F|\), leaving a budget of zero for the two endpoint weight changes together. An unmarked endpoint has old \(F'\)-degree zero and changes by \(u_d=B_d-A_d\). A previously marked endpoint has old \(F'\)-degree zero or one and changes by \(B_d-C_d\) or \(T-B_d\). Old degree two is impossible when the edge is selected.

**Lines 40–41 — CORRECT.** For a marked endpoint,
\[
B_d-C_d=\max(m-C_d,-m)\le m,\qquad T-B_d\le m.
\]
At \(D\) both are \(-m\). At an unmarked vertex of degree zero, \(C_0=1-\varepsilon<T\), so \(u_0=m\).

**Line 42 — CORRECT.** For \(1\le d\le D-2\),
\[
u_d=m+\max\{-A_d,\ C_d-T-A_d\}.
\]
The first term of the maximum is at most \(-1+\varepsilon\le-4\varepsilon\). The second is \(1-d\varepsilon-T\le1-\varepsilon-T\). The precise check is
\[
T-1-3\varepsilon
=\frac{D^2-9}{2(D+2)}\ge0.
\]
This proves \(u_d\le m-4\varepsilon\). Both inequalities can be tight at \(D=3,d=1\).

**Lines 43–44 — CORRECT.** Since
\[
C_{D-1}-T=T-2(1-\varepsilon)
=\frac{D^2-2D-3}{2(D+2)}\ge0,
\]
we have \(u_{D-1}=2\varepsilon-m\). Also
\[
T-6\varepsilon=\frac{(D+1)^2-12}{2(D+2)}>0
\]
for \(D\ge3\), giving \(u_{D-1}\le m-4\varepsilon\). Finally \(u_D=3m-4m=-m\).

**Line 45 — CORRECT, including the repaired branch.** The two alternatives in the maximum give the exact identity
\[
u_{D-2}=\max\{m-(D-2)+\varepsilon,\ 4\varepsilon-m\}.
\]
Indeed, \(C_{D-2}=4m-2(1-\varepsilon)\) and \(A_{D-2}=D-2-\varepsilon\). To bound the first alternative by the second one needs
\[
T\le D-2+3\varepsilon.
\]
The difference has the factorization
\[
\boxed{D-2+3\varepsilon-T
=\frac{(D-3)(D+1)}{2(D+2)}\ge0.}
\]
This is equality at \(k=4\). It also shows that \(u_{D-2}=4\varepsilon-m\) throughout. The branch \(C_{D-2}<T\) really occurs at \(D=3\), since
\[
C_{D-2}-T=\frac{(D+1)(D-3)}{2(D+2)}.
\]
Thus \(D=3\) gives equality here as well, and \(D\ge4\) gives strict positivity. In particular, the strict branch is empty. The displayed upper bound on \(T\) is independently valid in all cases.

**Small-degree check.** At \(k=4\), \(D=3,\ \varepsilon=1/5,\ m=4/5,\ T=8/5\). The full table is

| \(d\) | \(A_d\) | \(C_d\) | \(B_d\) | \(u_d\) | Unmarked red increment |
|---:|---:|---:|---:|---:|---:|
| 0 | 0 | \(4/5\) | \(4/5\) | \(4/5\) | \(4/5\) |
| 1 | \(4/5\) | \(8/5\) | \(4/5\) | 0 | \(6/5\) |
| 2 | 2 | \(12/5\) | \(8/5\) | \(-2/5\) | \(6/5\) |
| 3 | \(16/5\) | \(16/5\) | \(12/5\) | \(-4/5\) | Forced blue |

At \(k=5\), \(D=4,\ \varepsilon=1/6,\ m=25/24,\ T=25/12\). The unmarked red increments are \(5/6,1,7/6,7/6\). The five values of \(u_d\) in degree order are \(25/24,5/24,-9/24,-17/24,-25/24\). This checks the first nonempty unit-increment range and both exceptional high degrees.

**Line 47 — CORRECT.** Every endpoint change is at most \(m\). A saturated endpoint contributes \(-m\), which suffices. Otherwise a blue edge requires a sum strictly larger than 2. At least one increment must be \(1+\varepsilon\), and the other must exceed \(1-\varepsilon\). Both vertices are therefore unmarked of positive red degree. One is at \(D-2\) or \(D-1\) and contributes at most \(4\varepsilon-m\). The other contributes at most \(m-4\varepsilon\). This covers two high increments as well. Their sum is at most zero, completing the induction.

**Lines 1, 9 and 20 — CORRECT for the lower bound.** Dividing by \(n\) gives
\[
L_k\ge1+m=\frac{k+3}{4}+\frac1{4(k+1)}.
\]
The gap is positive for each fixed \(k\ge4\). The proof makes no assertion of a uniform positive gap as \(k\) grows.

## 3. Builder — Theorem 2, lines 49–65

**CORRECT — PROVED.** A concrete choice of additive constants is
\[
a_n\le \frac{k}{2}n+B_k,\qquad
c_n\le \frac{k}{2}n+B_k+3k-1,\qquad
B_k=k-2+2k(3k-3).
\]
These constants are deliberately loose. The proof below accounts for all failed trials at joins.

**Line 53 — CORRECT.** The general join is [source Lemma 2.1](https://arxiv.org/html/2608.27405v2#S2). In \(2k-1\) edges from \(x\) to fresh vertices, either \(k\) are red or at least \(k\) are blue. Trying \(y\) against those \(k\) blue neighbors costs at most \(k\) more. A blue success supplies one new path vertex. Other exposed edges can be ignored because the target is a subgraph. For two ends already at red degree \(D\), each edge to the same fresh vertex must be blue or immediately lose for Painter. The two-round special case is immediate from the red-star condition.

**Line 55 — CORRECT.** Every blue response merges two paths at vertices of degree at most one. Singleton components are allowed. The first stage therefore remains a linear forest. In a stalled position with any available vertex \(x\), at most one other available vertex lies in its component. Every available vertex outside it is adjacent to \(x\) by an exposed red edge, because blue would place it in the same component. There are at most \(D-1\) such vertices, giving \(1+1+D-1=D+1=k\). The zero-available case satisfies the same bound.

For termination, \(p\ge1\) gives \(M=v+p-1\ge v\). Additions occur only when \(M<n\), hence \(v<n\). There are at most \(n-1\) additions, and only finitely many edges can be exposed on those vertices. Initially \(M=1\). Each addition raises \(M\) by 2 from an integer below \(n\), red leaves it fixed, and blue lowers it by 1. Thus \(M\le n+1\) throughout, and the stopping test supplies \(M\ge n\). This remains valid when a blue response takes \(M\) back below \(n\).

**Line 57 — CORRECT.** Every vertex that becomes internal has red degree at most \(D-1\) at its second blue edge and receives no more first-stage queries. A nontrivial path has two ends and a singleton contributes one vertex, so \(q\le2p\). All first-stage red edges have both ends in the \(v\)-set. The handshake lemma gives
\[
2r\le(D-1)(v-q)+Dq\le(D-1)v+2p.
\]
The forest has \(v-p\) blue edges. Those counts apply before any joins.

**Line 59 — CORRECT.** Fix a component order and orientation in advance. Each original endpoint has at most one joining role, except that a singleton can have two. Each joining vertex is internal immediately. A joining endpoint of red degree below \(D\) was available at the first-stage stop, since red degrees can only increase. Thus at most \(2k\) joins require the general bound. This counts singleton reuse explicitly. A general join costs at most \(3k-3\) above the two-round allowance. The total extra cost is at most \(2k(3k-3)\). Auxiliary blue edges from failed candidates can increase actual blue degrees, but the designated path still exists and the joining procedure needs only fresh vertices.

**Lines 60–61 — CORRECT.** Put \(\alpha=(D-1)/2=(k-2)/2\ge1\). For a completed path,
\[
\begin{aligned}
r+s
&\le \alpha v+p+(v-p)+2(p-1)+2k(3k-3)\\
&=M-1+\alpha v+p+2k(3k-3)\\
&\le M-1+\alpha(M+1)+2k(3k-3)\\
&\le \tfrac k2 n+(k-2)+2k(3k-3).
\end{aligned}
\]
The penultimate inequality uses \(v+p=M+1\). At \(k=4\) it is equality.

The red-win prefix also fits this budget. In the forest stage, both queried vertices have red degree at most \(D-1\) before the move. A first red star can therefore arise only later. For a join ending in red, charge the current attempt its full allowance, count only exceptional joins reached so far, and bound the number of attempted joins by \(p-1\). The same calculation applies. If the blue target appears early, its first appearance only shortens the required play.

**Line 63 — CORRECT.** For paths, a blue \(P_M\) contains \(P_n\). For cycles, targeting \(n-2\) gives \(M=n-2\) or \(n-1\). From \(n-2\), use at most \(k\) trials at one end to extend once, or win in red. From the resulting \(P_{n-1}\), use the fresh common-neighbor construction on the two distinct ends. The proof of the join uses just these ends and fresh edges, so it also works when the ends belong to the same path. The result is exactly \(C_n\). For \(n=3\) the starting path can be a singleton, which first extends to a single edge. The additional cost is at most \(k+3k-1\), and replacing \(n\) by \(n-2\) saves \(k\) in the linear term. This gives the displayed cycle constant.

**Lines 9, 51 and 65 — CORRECT for the upper bounds and comparisons.** The difference between the source’s upper coefficient and \(k/2\) is \((6-k)/6\). Thus the improvement is \(1/3\) at \(k=4\), \(1/6\) at \(k=5\), and zero at \(k=6\). For \(k>6\) retain the source upper bound. The lower coefficients are \(7/4+1/20=9/5\) and \(2+1/24=49/24\).

## 4. Independent checks — COMPUTED

### All local Painter moves with a negative control

I wrote `local_moves.py` independently of the frozen programs. It uses integer weights scaled by \(4(k+1)\). For each \(k=4,\ldots,100\), an endpoint has \(k\) possible red degrees and four statuses: unmarked, marked with \(b=0\), marked with \(b=1\), or marked with \(b=2\).

I iterated over all ordered pairs of these states, determined the color by the rule, and computed the new weights directly. For blue I tested omission and also selection whenever both old \(F\)-degrees permit selection. This includes locally possible pairs even if a particular global history cannot realize them. The tested quantity was
\[
4(k+1)\bigl(\Delta W+2\Delta|F|-2\bigr).
\]

| Original rule, \(4\le k\le100\) | Transitions | Positive excesses |
|---|---:|---:|
| Red | 5,234,508 | 0 |
| Blue, omitted | 178,868 | 0 |
| Blue, selected | 108,931 | 0 |
| **Total** | **5,522,307** | **0** |

**Control.** Changing the red threshold from \(\le2\) to \(<2\) produced **49,584 violations** among 5,861,807 transitions, all with the new blue edge selected. The first example occurs at \(k=4\) with unmarked degrees 0 and 1. It is reachable. Expose \(xy\) red, then \(xz\) with \(z\) fresh. The altered rule colors \(xz\) blue at equality. With \(F=\{xz\}\) the weights on \(x,y,z\) are \(4/5,4/5,4/5\), so
\[
W(F)+2|F|=22/5>4.
\]
This example also checks that the local test detects an actual failure of the global invariant.

### Builder and frozen computations

I independently enumerated labeled forest states in `forest.py` for \(k=4,5,6\) and each target \(1\le n\le6\), branching over every legal first-stage edge and both answers. The state retained the path order in every component and the set of red edges. At terminal states I checked the stopping interval, available-vertex count, singleton reuse, exceptional joins and the explicit path budget above, charging the local worst case for each general join.

| \(k\) | Distinct states at target \(n=6\) | Terminal states | Violations |
|---:|---:|---:|---:|
| 4 | 2,196 | 1,010 | 0 |
| 5 | 3,303 | 1,544 | 0 |
| 6 | 3,303 | 1,544 | 0 |

All smaller targets passed as well. These computations test the proposed strategies. They do not determine minimax Ramsey numbers.

**Line 69 — CORRECT within the stated experimental scope.** I also reran the two frozen programs sequentially with bytecode writing disabled. Both exited successfully and their concatenated output matched the frozen output byte for byte. The Painter program enumerates boards for \(2\le n\le5,\ 4\le k\le7\), and samples ten-vertex play for \(k=4,5,6\). Its two altered controls produce 450 and 335 violating boards. The Builder output covers \(k=4,5,6\), four Painter types, and \(n=200,800,2000\). Its recorded comparisons concern the path construction. The cycle endgame is justified by the proof above.

## 5. Prior work and limits of the search

**Search date: 2026-12-26 JST.** I found no immediate deduction of the strict lower improvement or the \(k=4,5\) upper improvements from the results I could verify. The following distinctions matter for attribution.

- **Immediate from known results.** The common limit is the earlier paper’s Theorem 1.6. The general \(3k-1\) join is the source’s Lemma 2.1. The transfer of an asymptotic path bound to cycles follows directly from Proposition 1.1. The earlier paper’s bounded additive comparison also transfers a path upper bound of the form \(an+O_k(1)\) to cycles. [Earlier paper, §§3–4](https://arxiv.org/html/2604.15643v2#S4) · [Source, §§1–2](https://arxiv.org/html/2608.27405v2#S2)
- **Painter.** Grytczuk, Kierstead and Prałat’s star lower bound in Proposition 4.1 uses the vertex-cover number of the target. Substitution of \(\lfloor n/2\rfloor\) for the path or \(\lceil n/2\rceil\) for the cycle gives coefficient \((k+3)/4\). The rounding contributes only \(O_k(1)\). The extra positive linear term requires a further argument. The exact claw results cited in the source concern \(k=3\). [Grytczuk, Kierstead and Prałat, §4](https://math.ryerson.ca/~pralat/papers/2008_online_ramsey.pdf) · [Claw versus paths](https://arxiv.org/abs/2302.08787) · [Claw versus cycles](https://dmtcs.episciences.org/en/articles/17271/download)
- **Builder.** The source already uses red-degree accounting and a forest of paths. Its Corollary 2.3 gives \((k+1)/2\), and Theorem 2.5 iterates to \((k+3)/3\). Neither coefficient yields \(k/2\) at \(k=4,5\). The additional argument in lines 55–60 caps the red degree of internal vertices at \(k-2\) and pays for potentially many remaining components by using saturated ends. [Source, Lemmas 2.2–2.4 and Theorem 2.5](https://arxiv.org/html/2608.27405v2#S2)
- **Citations and subsequent papers.** I searched the arXiv identifier, exact title, title fragments, author names individually and together, and later online Ramsey papers using star, path, cycle, sharpness, Builder and Painter terms. I included searches after the August posting and November revision. I identified the source, its predecessor and related special cases. I could not verify a later paper by the authors or a citing paper settling these bounds. Semantic Scholar, OpenAlex, OpenCitations and DataCite citation requests failed through DNS or inaccessible web endpoints. The empty Semantic Scholar list reported on line 71 therefore remains independently unverified. [Source record](https://arxiv.org/abs/2608.27405) · [Predecessor](https://arxiv.org/abs/2604.15643)
- **DataCite — partial coverage.** I attempted `online Ramsey`, `on-line Ramsey` with star/path/cycle terms, `stars versus long paths`, `2608.27405`, and `creators.name:"He, Zixuan"` combined with Ramsey, each source surname, and the disjunction of the three surnames. Live API requests failed at name resolution and the web tool could not retrieve the query endpoints. I searched 194 locally available DataCite response files containing 2,276 distinct records, including 543 with the creator name `He, Zixuan` or `Zixuan He`. I checked topic terms and the identifier across metadata, and Ramsey or any source surname among those creator records. No relevant hit appeared in that sample. Indexed DataCite and Zenodo searches also yielded no matching answer. A complete live DataCite search remains outstanding. [DataCite Commons](https://commons.datacite.org/) · [Zenodo](https://zenodo.org/)
- **GitHub.** I searched the seven requested repository trees for the identifier, online/on-line Ramsey variants and star–path title terms. I also searched available content snapshots and the local Open Math Agents `upstream/main`. The 2026 formal-papers checkout lacked working files, so its local check used the saved tree. Some live code queries were rate-limited. Issue and pull-request searches included `2608.27405`, `online Ramsey`, `on-line Ramsey`, `stars versus long paths`, and Ramsey with Painter. The Open Math Agents hit concerns \(P_4\) versus \(P_n\). The two broad Unsolved Science Ramsey hits concern bounties and a general audit. I found no matching solution in the material searched. [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents PR 123265](https://github.com/lefttosolve2/open-math-agents/pull/123265) · [Kiwi Math](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

**Lines 9 and 71 — GAP in verification of the literature-wide status only.** The sentence “The exact value of \(L_k\) remains unknown for every \(k\ge4\)” goes beyond what the proofs establish. The search limitations prevent me from certifying that universal status claim. A supportable replacement is “These bounds leave a nonzero interval for every \(k\ge4\).” Indeed the gap to \(k/2\) is \((k^2-2k-4)/(4(k+1))>0\), and the gap to \((k+3)/3\) is \(k(k+4)/(12(k+1))>0\).

**Final mathematical disposition.** Theorem 1, Theorem 2, the negative answer to asymptotic sharpness, and both numerical intervals are **CORRECT — PROVED**. The finite checks are **COMPUTED** over the ranges stated above. The only unresolved review item is completeness of the prior-work search.
