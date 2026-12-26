# ANS-937 (excerpt for AMR-2026-174): adaptive steps in Frank-Wolfe

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review: the section on adaptive steps, which is the source of Theorem 1 of [AMR-2026-174](../papers/frank-wolfe-adaptive-steps-distance-rate/paper.md). The other sections treat other questions and are not included; neither are the programs. In this copy every `\operatorname` is replaced by `\mathrm`; otherwise the text of the excerpt is unchanged. SHA-256 of the complete report: `5d247e65f81350b7a8e862a5e441bd175182773e9bd9f787c18ba93c224dc4e9`.

## 2. PROVED — Adaptive single-vertex steps cannot improve the distance order

The target is the last iterate \(x_{k+1}=(1-\gamma_k)x_k+\gamma_k s_k\), with \(s_k\) an exact minimizing vertex and \(\gamma_k\in[0,1]\) chosen by any rule, even after seeing \(s_k\). The source's Theorem 2 fixes the schedule before constructing the trajectory. Here one instance and one start work simultaneously for every choice of steps and vertices. [Harks, Theorems 1–2 and §5.3](https://arxiv.org/pdf/2610.17127v1)

**Theorem.** In \(\mathbb R^2\) take
\[
K=\mathrm{conv}\{(-1,0),(1,0),(-4,1),(4,1)\},
\qquad f(x,y)=\tfrac12(x^2+y^2)+\tfrac12 y .
\]
Use \(\Phi=\nabla f\), \(x_*=(0,0)\) and start at \(x_0=(0,1)\). For every admissible trajectory, writing \(d_i=\|x_i-x_*\|\),
\[
\boxed{\displaystyle \sum_{i=0}^T d_i\ \ge\ \frac{\log(T+1)}{13}.}
\tag{16}
\]
In particular \(d_k=o(1/k)\) is impossible. The same holds for \(\mathbb E d_k\) under arbitrary randomization.

**Proof.** The Hessian is the identity. The unique solution is in the relative interior of the bottom edge, which is exactly the face exposed by \(\Phi(x_*)\). This satisfies the source's coercivity condition (5) with constant one and has strict complementarity.

Write \((x,y)\) and \((x',y')\) for consecutive iterates. A selected vertex \((a,b)\) has horizontal coordinate of opposite sign to \(x\) whenever \(x\ne0\). The bottom and top minimum scores are \(-|x|\) and \(-4|x|+y+1/2\). Hence a bottom choice implies
\[
|x|\le(y+1/2)/3\le1/2 .
\tag{17}
\]
Moreover \(\gamma\le |x-x'|\le |x|+|x'|\), since \(|a-x|\ge1\).

Consider
\[
r(x,y)=\max\{y,(|x|-1/2)/4\}.
\]
It is at most one and at most \(\|(x,y)\|\). We show \(r'\ge r/16\) at every update.

* For a top choice, \(y'\ge y\) and \(y'\ge\gamma\). Since \(|x'-x|\le8\gamma\), the second term in \(r\) is at most \(r'+2\gamma\le3r'\).
* For a bottom choice, (17) gives \(r=y\). If \(\gamma\le5/6\), then \(y'\ge y/6\). Otherwise \(|x'|\ge\gamma-(1-\gamma)/2>3/4\), and hence \(r'\ge1/16\).

Thus \(r\) stays positive from \(r_0=1\), even after full steps. This is where the longer top edge matters. On a rectangle a full step to a bottom endpoint could be followed by an exact move to the solution.

Let \(s=d_i+d_{i+1}\). If \(s\le1/2\), both potentials equal the corresponding heights, and \(y'\ge(1-\gamma)y\) with \(\gamma\le s\). Thus \(\log(r/r')\le2s\). If \(s>1/2\), the global bound gives \(\log(r/r')\le\log16\le6s\). Summing, every \(j\le T\) satisfies
\[
r_j\ge \exp(-12S_T),\qquad S_T=\sum_{i=0}^T d_i.
\]
Consequently \(S_T\ge(T+1)e^{-12S_T}\). Taking logarithms and using \(\log S_T\le S_T\) proves (16). Any sequence \(d_k=o(1/k)\) would have \(S_T=o(\log T)\). Taking expectations of (16) gives the same contradiction for an expected \(o(1/k)\) guarantee. \(\square\)

The lower bound concerns a rate valid at every sufficiently late iteration. An algorithm free to return a selected earlier iterate or recombine several past vertices has a different output model.
