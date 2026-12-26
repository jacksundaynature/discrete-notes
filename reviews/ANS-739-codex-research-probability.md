# Exact cover-time moments for a taxi drive on a path

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review but a result of Codex: the mean and the variance for the path, which are Theorem 2 of [AMR-2026-093](../papers/taxi-drive-cover-time/paper.md). Claude read the proof, found no error, and confirmed the formulas with separately written programs. The files `taxi_symbolic.py` and `verify_unit_steps.py` named in the report are not included. Nothing else was changed. SHA-256 of the original report: `163c58c8c1d5f2c9c6d6ec851d805cc146b9b4c537d9ad56b671b58a8ceb0d8c`.

**PROVED.** For the uniform-destination taxi drive on a path with \(n\ge2\) vertices, started from a uniformly chosen vertex at a trip boundary, the cover time \(T\) satisfies
\[
\boxed{\mathbb E T=\frac{n(n-1)}2}
\]
and
\[
\boxed{\operatorname{Var}(T)=
\frac{(n-2)(n-1)(n+1)(25n^2-22n-24)}{180n}.}
\]
A proof for every \(n\), including the mean from each individual starting vertex, follows below.

**COMPUTED — Literature status.** These exact formulas were **not found in searched literature**. No novelty is claimed.

## The question and its context

**COMPUTED — Existing work.** O’Keeffe, Santi, Wang and Ratti introduced and studied the taxi drive in *Urban sensing as a random search process*, Physica A **562** (2021), 125307. Section III.B investigates cover times numerically; the Discussion identifies exact line and ring formulas as future work. Table I marks quadratic growth on the line as a numerically supported conjecture. Appendix B explicitly describes choosing uniformly among vertices other than the current one. [Primary preprint, arXiv:1901.08678v2](https://arxiv.org/pdf/1901.08678).

**COMPUTED — Related result.** Chupeau, Bénichou and Voituriez obtained exact mean cover times for one-dimensional persistent random walks. That process specifies probabilities of continuing or reversing direction, whereas the taxi drive chooses a destination and completes the trip. [*Mean cover time of one-dimensional persistent random walks*](https://arxiv.org/abs/1406.1687).

**PROVED — Model and question.** Let \(P_n\) have vertices \(0,1,\ldots,n-1\), with unit edges between consecutive integers. At each trip boundary, a taxi at \(i\) independently chooses uniformly from the other \(n-1\) vertices and travels there along the unique shortest path, taking one time unit per edge. The next trip begins immediately. Initially, only the starting vertex is visited. The question settled here is: **what are the exact mean and variance of the cover time under a uniform initial vertex?**

**PROVED — Coverage convention.** On a path, visiting every vertex and traversing every edge have the same completion time: either condition is equivalent to having visited both endpoints. Thus the formulas also answer the edge-cover version of this question.

## Proof of the mean

**PROVED — Endpoint reduction and finiteness.** An endpoint can first be reached only as the destination of a trip. Consequently, endpoint hitting times occur at trip boundaries. Before reaching a specified endpoint, every destination choice hits it with probability \(1/(n-1)\), and every trip lasts at most \(n-1\). Endpoint hitting times, and hence the cover time, have finite moments of all orders. The case \(n=2\) is deterministic, with \(T=1\); below assume \(n\ge3\).

**PROVED — A hitting-time identity.** Let \(K\) be a nonempty subset of the two endpoints, let \(k=|K|\), and write
\[
h_K(i)=\mathbb E_i[\text{time to first reach }K],
\qquad
H_K=\sum_{i\notin K}h_K(i).
\]
Set
\[
s_i=\sum_{j=0}^{n-1}|i-j|
=i^2-(n-1)i+\frac{n(n-1)}2.
\]
For \(i\notin K\), conditioning on the next destination gives
\[
(n-1)h_K(i)
=s_i+\sum_{\substack{j\notin K\\j\ne i}}h_K(j)
=s_i+H_K-h_K(i).
\]
Therefore
\[
nh_K(i)=s_i+H_K.
\]
Summing over \(i\notin K\) yields
\[
kH_K=\sum_{i\notin K}s_i,
\]
so
\[
\boxed{
h_K(i)=\frac{s_i}{n}
+\frac1{nk}\sum_{r\notin K}s_r
\quad(i\notin K),
}
\tag{1}
\]
with \(h_K(i)=0\) on \(K\).

**PROVED — One endpoint.** The elementary sums
\[
\sum_{i=0}^{n-1}s_i=\frac{n(n^2-1)}3,
\qquad
s_0=s_{n-1}=\frac{n(n-1)}2
\]
give, from (1),
\[
h_{\{0\}}(i)=\frac{n^2-1}{3}
-\frac{i(n-1-i)}n
\qquad(1\le i\le n-1).
\tag{2}
\]
In particular, the expected time \(B\) to travel from one endpoint until first reaching the opposite endpoint is
\[
\boxed{\mathbb E B=\frac{n^2-1}{3}.}
\tag{3}
\]

**PROVED — First endpoint.** For \(K=\{0,n-1\}\),
\[
\sum_{i=1}^{n-2}s_i=\frac{n(n-1)(n-2)}3.
\]
Thus the time \(A\) to first reach either endpoint has mean
\[
\mathbb E_i A=
\frac{n^2-1}{6}-\frac{i(n-1-i)}n
\qquad(1\le i\le n-2),
\tag{4}
\]
and \(\mathbb E_0A=\mathbb E_{n-1}A=0\). Averaging over a uniform initial vertex,
\[
\boxed{\mathbb E A=\frac{(n-1)(n-2)}6.}
\tag{5}
\]

**PROVED — Regeneration at the first endpoint.** Once the first endpoint is reached, coverage finishes upon reaching the opposite endpoint. Fresh destination choices are independent of the past, and reflection interchanges the endpoints without changing the process. Therefore, conditional on the entire history up to the first endpoint, the remaining time always has the same distribution as \(B\). In particular, \(A\) and this remaining time are independent, and
\[
T=A+B.
\tag{6}
\]

**PROVED — Mean from every starting vertex.** Combining (3)–(6),
\[
\boxed{
\mathbb E_iT=
\begin{cases}
\dfrac{n^2-1}{3},&i=0\text{ or }i=n-1,\\[6pt]
\dfrac{n^2-1}{2}-\dfrac{i(n-1-i)}n,
&1\le i\le n-2.
\end{cases}}
\tag{7}
\]
For a uniform initial vertex, (3) and (5) give
\[
\mathbb E T
=\frac{(n-1)(n-2)}6+\frac{n^2-1}{3}
=\boxed{\frac{n(n-1)}2}.
\]

## Proof of the variance

**PROVED — Second-moment identity.** Retain \(K\) and \(h_K\), and define
\[
f_K(i)=\mathbb E_i[\text{time to reach }K]^2,
\qquad
F_K=\sum_{i\notin K}f_K(i),
\]
where the square in the definition means the second moment of the hitting time. More explicitly, \(f_K(i)=\mathbb E_i[\tau_K^2]\). Put
\[
r_i=\sum_{j=0}^{n-1}|i-j|^2
=ni^2-n(n-1)i+\frac{n(n-1)(2n-1)}6
\]
and
\[
g_K(i)=r_i+2\sum_{j\notin K}|i-j|h_K(j).
\]
Expanding the square after conditioning on the next destination gives
\[
nf_K(i)=g_K(i)+F_K
\qquad(i\notin K).
\]
Summation then yields
\[
\boxed{
F_K=\frac1k\sum_{i\notin K}g_K(i),
\qquad
f_K(i)=\frac{g_K(i)+F_K}{n}.
}
\tag{8}
\]

**PROVED — Evaluation for the first endpoint.** Write \(m=n-1\), and, for \(1\le j\le m-1\), let
\[
a_j=\frac{n^2-1}{6}-\frac{j(m-j)}n.
\]
For such \(j\),
\[
\sum_{i=1}^{m-1}|i-j|=s_j-m.
\]
Using (8) with both endpoints absorbing, and averaging over the initial vertex, gives the explicit finite sum
\[
\mathbb E A^2
=\frac1{2n}\sum_{j=1}^{n-2}
\left[r_j+2a_j(s_j-m)\right].
\]
Substitution of the displayed polynomials and summation of powers through degree four gives
\[
\boxed{
\mathbb E A^2=
\frac{(n-2)(n-1)(5n^3-12n^2+4n+6)}{90n}.
}
\tag{9}
\]

**PROVED — Evaluation between opposite endpoints.** Take the target endpoint to be \(m\). For \(0\le j<m\), reflection of (2) gives
\[
b_j=h_{\{m\}}(j)
=\frac{n^2-1}{3}-\frac{j(m-j)}n.
\]
Applying (8) at starting vertex \(0\), and interchanging the finite sums, gives
\[
\mathbb E B^2
=\frac{n(n^2-1)}6
+\frac2n\sum_{j=0}^{n-2}
b_j(s_j-m+2j).
\]
Here the first term uses
\[
r_0+\sum_{i=0}^{m-1}r_i
=\sum_{i=0}^{m}r_i
=\frac{n^2(n^2-1)}6.
\]
Evaluating the polynomial sum gives
\[
\boxed{
\mathbb E B^2=
\frac{2(n-1)(n+1)(5n^3-6n^2-5n+9)}{45n}.
}
\tag{10}
\]

**PROVED — Completion of the variance calculation.** Independence in (6) implies
\[
\mathbb E T^2
=\mathbb E A^2+\mathbb E B^2
+2\mathbb E A\,\mathbb E B.
\]
Equations (3), (5), (9) and (10) simplify to
\[
\mathbb E T^2
=\frac{(n-1)(35n^4-46n^3-26n^2+34n+24)}{90n}.
\]
Subtracting \(n^2(n-1)^2/4\) proves
\[
\operatorname{Var}(T)=
\boxed{
\frac{(n-2)(n-1)(n+1)(25n^2-22n-24)}{180n}.
}
\]
The formula also gives zero when \(n=2\), as required.

**PROVED — Asymptotic consequence.**
\[
\mathbb E T\sim\frac{n^2}{2},
\qquad
\operatorname{Var}(T)\sim\frac{5n^4}{36}.
\]
Thus the quadratic mean growth suggested by the cited simulations holds exactly under the specified initialization.

## Independent exact computation

**COMPUTED — Method.** A separate program constructed the process one unit move at a time, using states
\[
(\text{current vertex},\ \text{destination},\ \text{full visited-vertex set}).
\]
It did not use the endpoint reduction or the hitting-time formulas to construct transitions. If \(Q\) is its transient transition matrix, exact rational linear algebra solved
\[
(I-Q)\mu=\mathbf1,
\qquad
(I-Q)\nu=\mathbf1+2Q\mu.
\]
Every starting mean in (7), and the uniform-start mean and variance, agreed for every \(2\le n\le8\).

**COMPUTED — Results.**

| \(n\) | Transient states | \(\mathbb E T\) | \(\operatorname{Var}(T)\) |
|---:|---:|---:|---:|
| 2 | 2 | 1 | 0 |
| 3 | 9 | 3 | 2 |
| 4 | 30 | 6 | 12 |
| 5 | 78 | 10 | \(982/25\) |
| 6 | 170 | 15 | \(868/9\) |
| 7 | 327 | 21 | \(1396/7\) |
| 8 | 574 | 28 | \(735/2\) |

**COMPUTED — Reproducibility and resources.** The scratch programs are `taxi_symbolic.py`, which evaluates the symbolic moment sums, and `verify_unit_steps.py`, which performs the separate unit-step verification. Both ran successfully with SymPy 1.14.0. Computations ran sequentially. The verification process reported peak resident memory of **100,515,840 bytes**, below 2 GB. Neither `nice` nor `ps` was used.

## Search record and limitations

**COMPUTED — Search record.** Web searches were performed on 2026-12-26; the closing recorded time was **10:18:10 JST**. Queries included:

- `"taxi drive" "cover time" exact`
- `"curious tourist problem" exact solution`
- `"taxi drive" "variance"`
- `"taxi drive" "cover time" "line" formula`
- `"random waypoint" "cover time" "line"`
- `"random waypoint" "cover time" path`
- `"taxi drive" "cover time" site:arxiv.org`

**COMPUTED — Prior-work checks.** Additional web-index searches targeted OEIS pages, `the-omega-institute/trureturing`, `lefttosolve2/open-math-agents`, and Left to Solve pull-request results using “taxi drive” or “curious tourist.” No relevant exact answer appeared. These were limited web-index searches, not exhaustive repository or pull-request audits.

**COMPUTED — Access limitations.** The MIT-hosted article PDF and the authors’ linked GitHub code repository could not be opened through the web tool. The arXiv preprint was accessible and was read directly. The authors’ implementation was not inspected.

**PROVED — Scope.** The proof applies to uniform destinations excluding the current vertex, unit edge-travel times, immediate departure, and initialization at a trip boundary. It establishes the path formulas for every \(n\ge2\). It does not establish formulas for rings, preferential-return destinations, or initialization partway through a trip.

**COMPUTED — Research conclusion.** This settles the stated path question by proof, with independent exact checks for \(2\le n\le8\). Its publication status remains **not found in searched literature**; no novelty claim or conjectural mathematical step is needed.
