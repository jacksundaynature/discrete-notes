# Bethe trees have the largest algebraic connectivity among trees of bounded degree

2026-12-26 (version 1).

> **Status.** AMR-2026-089. Produced by AI systems only. **An earlier proof is announced:** Z. He registered a preprint on 2026-11-30 whose abstract states that it proves Conjectures 4.1 and 4.2 of Kolokolnikov; Conjecture 4.2 is Theorem 1 below for trees with exactly as many vertices as the Bethe tree. We could not read that proof (Section 1). OpenAI Codex proved the cases d = 3, h = 3 and h = 4 ([ANS-715](../../reviews/ANS-715-codex-research-bethe.md)). Anthropic Claude found the proof for all degrees and heights given here; it uses the division into cases of ANS-715. Codex reviewed it ([ANS-727](../../reviews/ANS-727-codex-bethe-general.md)), found Theorem 1 proved, and asked for a correction of the statements about the preprint of He. These statements, and a few words on the tests, were changed after the review and were not reviewed again. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

The algebraic connectivity of a graph is the second smallest eigenvalue of its Laplacian. Let $`d\ge3`$. The Bethe tree of height $`h`$ is the tree in which all vertices except the leaves have degree $`d`$ and all leaves have distance $`h`$ from the centre. We prove that it has a larger algebraic connectivity than every other tree with maximum degree at most $`d`$ and at least as many vertices. For equal numbers of vertices this is Conjecture 4.2 of Kolokolnikov (2015), and a proof of that conjecture was announced earlier by Z. He. The proof uses explicit test functions and no computer calculation.

## 1 Result

Let $`d=b+1`$ with $`b\ge2`$, and let $`h\ge1`$. Let $`C_h`$ be the rooted tree with $`h`$ levels in which every vertex that is not on the last level has $`b`$ children. It has $`m=(b^h-1)/(b-1)`$ vertices. The *Bethe tree* $`B_h`$ consists of a centre joined to the roots of $`b+1`$ copies of $`C_h`$. It has $`n_h=(b+1)m+1`$ vertices. We write $`\alpha(T)`$ for the algebraic connectivity of $`T`$.

**Theorem 1.** Let $`T`$ be a tree with maximum degree at most $`b+1`$ and at least $`n_h`$ vertices. Then $`\alpha(T)\le\alpha(B_h)`$, with equality only for $`T=B_h`$.

**Earlier work.** Kolokolnikov [1] conjectured this for trees with exactly $`n_h`$ vertices (Conjecture 4.2) and checked it with a computer for $`d=3`$ and $`n=10,22`$. The eigenvalues of Bethe trees were studied before, see the references in [1].

A preprint of Z. He [2] was registered at DataCite on 2026-11-30. We read its registered abstract on 2026-12-26. It states a proof of Conjecture 4.1 of [1], an asymptotic upper bound for all trees of bounded degree, and of Conjecture 4.2 for all $`d\ge3`$ and all heights, with uniqueness of the maximizer. According to the abstract, "Both estimates compare the largest branch at a centroid with the others using test functions centred at a common graph-wide mean". So the announcement of Conjecture 4.2 is earlier than this report. We could not read the proof: on 2026-12-26 Zenodo answered the request for the record with the status 410 ("Record deleted"), and a search by title at DataCite and on the web gave no other copy. We draw no conclusion from this about the correctness of that proof, and cannot compare it with ours. The abstract does not mention trees with more than $`n_h`$ vertices.

Several papers of 2026 on "a conjecture of Kolokolnikov" are about a different conjecture, for graphs with $`2n-4`$ edges.

## 2 Rooted trees

For a rooted tree $`R`$ with root $`o`$ and a function $`f`$ on its vertices let

$$Q_R(f)=f(o)^2+\sum_{xy\in E(R)}(f(x)-f(y))^2-\mu\sum_xf(x)^2 .$$

Here $`\mu`$ is the smallest eigenvalue of the quadratic form without the last term for $`R=C_h`$. So $`Q_{C_h}\ge0`$. If $`R`$ is a branch of $`T`$ at a vertex $`c`$, then $`Q_R(f)`$ is the value of the form of $`L(T)-\mu`$ at $`f`$, extended by 0.

The eigenvector for $`\mu`$ is unique up to a factor, positive, and constant on the levels of $`C_h`$. Let $`\varphi_j`$ be its value on level $`j`$, where level 1 is the root, normalized by $`\varphi_1=1`$. Let $`\varphi_0=0`$. Summing the eigenvalue equation over the levels $`j,\dots,h`$ we get

$$b^{j-1}(\varphi_j-\varphi_{j-1})=\mu\sum_{i=j}^hb^{i-1}\varphi_i>0\qquad(1\le j\le h).\qquad(1)$$

So $`\varphi_j`$ is increasing. For a sequence $`0\le f_1\le\dots\le f_h`$ and a rooted tree $`R`$, let $`f`$ also denote the function on $`R`$ that has the value $`f_j`$ on level $`j\le h`$ and $`f_h`$ on all lower levels.

**Lemma 2.** Let $`R`$ be a rooted tree with $`r\ge m`$ vertices in which every vertex has at most $`b`$ children, and let $`0\le f_1\le\dots\le f_h`$. Then $`Q_R(f)\le Q_{C_h}(f)-\mu(r-m)f_h^2`$. In particular $`Q_R(\varphi)\le0`$. If $`R\ne C_h`$, then $`Q_R(\varphi)<0`$.

*Proof.* Let $`n_j\le b^{j-1}`$ be the number of vertices on level $`j`$, and $`f_0=0`$. Then

$$Q_R(f)=\sum_{j=1}^hn_j\bigl((f_j-f_{j-1})^2+\mu(f_h^2-f_j^2)\bigr)-\mu rf_h^2 .$$

The factors of the $`n_j`$ are not negative, so the right side does not decrease if we replace $`n_j`$ by $`b^{j-1}`$. This gives the first claim, and with $`Q_{C_h}(\varphi)=0`$ the second. For $`f=\varphi`$ the factors are positive by (1). So $`Q_R(\varphi)=0`$ implies $`r=m`$ and $`n_j=b^{j-1}`$ for $`j\le h`$, that is, $`R=C_h`$. ∎

**The algebraic connectivity of $`B_h`$ is $`\mu`$.** If we delete the centre of $`B_h`$, then $`b+1`$ equal blocks with smallest eigenvalue $`\mu`$ remain. By interlacing the second eigenvalue of $`L(B_h)`$ is between the first and the second eigenvalue of the remaining matrix, and both are $`\mu`$.

## 3 Two cases

Let $`T`$ be as in Theorem 1, $`T\ne B_h`$. We show that there is a two-dimensional space on which the form of $`L(T)-\mu`$ is negative definite. Then $`L(T)`$ has two eigenvalues less than $`\mu`$, so $`\alpha(T)<\mu`$. The branches at a vertex $`c`$ are the components of $`T-c`$, rooted at the neighbours of $`c`$. In a branch every vertex has at most $`b`$ children.

**Case 1: a vertex $`c`$ has at least two branches with at least $`m`$ vertices.** If all of these branches were equal to $`C_h`$, then $`T`$ would have at most $`1+(b+1)m`$ vertices, with equality only for $`T=B_h`$. So one of them, $`R_1`$, is not $`C_h`$. Let $`R_2`$ be another one. Let $`f_1`$ and $`f_2`$ be the functions $`\varphi`$ on $`R_1`$ and $`R_2`$, extended by 0. By Lemma 2 the form has a value $`-a<0`$ at $`f_1`$ and a value at most 0 at $`f_2`$. It has no mixed term, since no edge joins $`R_1`$ and $`R_2`$. Let $`f_2'=f_2+\eta e_c`$ with a small $`\eta>0`$. The mixed term of $`f_1`$ and $`f_2'`$ is $`-\eta`$, and the value at $`f_2'`$ is at most $`-2\eta+O(\eta^2)`$. The determinant $`a(2\eta-O(\eta^2))-\eta^2`$ is positive for small $`\eta`$, so the form is negative definite on the span of $`f_1`$ and $`f_2'`$.

**Case 2: every vertex has at most one branch with at least $`m`$ vertices.** Every vertex has exactly one, since $`1+(b+1)(m-1)\lt n_h`$. Go from each vertex to the neighbour in this branch. As $`T`$ is a finite tree, some edge $`uv`$ is used in both directions. Let $`A\ni u`$ and $`A'\ni v`$ be the components of $`T-uv`$, rooted at $`u`$ and $`v`$. All branches at $`u`$ except $`A'`$ have at most $`m-1`$ vertices, so $`|A|\le b(m-1)+1`$, and the same holds for $`A'`$. Since $`|A|+|A'|\ge(b+1)m+1`$, the numbers $`x=|A|-m`$ and $`y=|A'|-m`$ satisfy

$$x\ge b,\qquad y\ge b,\qquad x+y\ge(b-1)m+1=b^h.\qquad(2)$$

Here $`h\ge2`$, since $`m=1`$ would give $`|A|=|A'|=1`$. Let $`f`$ and $`g`$ be functions on $`A`$ and $`A'`$, extended by 0, with $`f(u)=g(v)=1`$. The form of $`L(T)-\mu`$ has the values $`Q_A(f)`$ and $`Q_{A'}(g)`$ at $`f`$ and $`g`$, and the mixed term is $`-1`$. So it is enough to find $`f`$ and $`g`$ with

$$Q_A(f)<0,\qquad Q_{A'}(g)<0,\qquad Q_A(f)\,Q_{A'}(g)>1.\qquad(3)$$

## 4 Identities for φ

In this section $`h\ge2`$. Let

$$\Phi=\varphi_h,\quad\delta=\Phi-1,\quad u=b^{1-h},\quad t=(b-1)\delta,\quad\theta=1-\mu m,\quad s=\delta^2/\Phi^2 .$$

**Lemma 3.**
(a) $`\mu\Phi^2=u`$.
(b) $`(b-1)\Phi^2(\theta-bs)=u-(1-t)^2`$.
(c) $`(b-1)\Phi^2(\theta-s)=2t-1+u`$.
(d) $`0\lt t<1`$ and $`2t-1+u>0`$. In particular $`\theta>s>0`$.

*Proof.* (a) We have $`b\varphi_{j+1}=(b+1-\mu)\varphi_j-\varphi_{j-1}`$ for $`1\le j\le h`$, where $`\varphi_{h+1}=\varphi_h`$ by definition; for $`j=h`$ this is the equation at the leaves. Let $`I_j=b\varphi_{j+1}^2-(b+1-\mu)\varphi_{j+1}\varphi_j+\varphi_j^2`$. For $`1\le j\le h`$ the recurrence gives $`I_j=\varphi_j^2-\varphi_{j+1}\varphi_{j-1}`$ and $`I_{j-1}=b\varphi_j^2-b\varphi_{j+1}\varphi_{j-1}=bI_j`$. Since $`I_0=b`$ and $`I_h=\mu\Phi^2`$, we get $`\mu\Phi^2=b^{1-h}`$.

(b), (c) From (a) we have $`\mu b^h=b/\Phi^2`$, so $`(b-1)\Phi^2\theta=(b-1)\Phi^2-b+u`$. With $`\Phi=1+\delta`$ and $`s\Phi^2=\delta^2`$ both identities follow by expanding.

(d) For $`j=1`$, (1) says $`\mu\sum_ib^{i-1}\varphi_i=1`$. So for $`j\ge2`$ the right side of (1) is less than 1, and $`0<\delta<\sum_{j\ge2}b^{1-j}=1/(b-1)`$. This gives $`0\lt t<1`$. For $`j=2`$ it is $`1-\mu`$, so $`\delta\ge(1-\mu)/b`$ and $`2t\ge2(1-\mu)(b-1)/b`$. For $`b=2`$ we get $`2t\ge1-\mu>1-\mu\Phi^2=1-u`$. For $`b\ge3`$ we get $`2t\ge\frac43(1-\mu)`$, and it is enough that $`\mu\le\frac14`$. By (a), $`\mu\lt u\le1/b`$, which is enough for $`b\ge4`$. For $`b=3`$ we have $`\mu<\frac13`$, so $`\Phi>1+\frac29`$ and $`\mu\le\frac13\cdot\frac{81}{121}<\frac14`$. ∎

## 5 End of the proof

Consider the sequences $`f_j=1+z(\varphi_j-1)`$ with $`z\ge1`$. They are increasing with $`f_1=1`$. We have $`Q_{C_h}(1)=1-\mu m=\theta`$. Since $`f=(1-z)\cdot1+z\varphi`$ and $`\varphi`$ is in the kernel of $`Q_{C_h}`$, we get $`Q_{C_h}(f)=(z-1)^2\theta`$. Let $`X=\mu x`$, $`Y=\mu y`$ and $`\zeta=z-1\ge0`$. Lemma 2 gives

$$-Q_A(f)\ge X(\Phi+\zeta\delta)^2-\theta\zeta^2=:P_X(\zeta),\qquad -Q_{A'}(g)\ge P_Y(\zeta')$$

for the functions $`f`$ and $`g`$ that belong to $`\zeta`$ and $`\zeta'`$. So (3) follows if

$$\sup_{\zeta\ge0}P_X(\zeta)\cdot\sup_{\zeta\ge0}P_Y(\zeta)>1.\qquad(4)$$

If $`X\delta^2\ge\theta`$, the first supremum is infinite, and $`P_Y(0)=Y\Phi^2>0`$, so (4) holds. The same applies to $`Y`$. Now let $`X\delta^2<\theta`$ and $`Y\delta^2<\theta`$. The maximum of $`P_X`$ is attained at $`\zeta=X\Phi\delta/(\theta-X\delta^2)>0`$ and is $`X\Phi^2\theta/(\theta-X\delta^2)`$. So (4) is the inequality

$$XY\Phi^4\theta^2>(\theta-X\delta^2)(\theta-Y\delta^2)=\theta^2-\theta\delta^2(X+Y)+XY\delta^4 .$$

By (2) and Lemma 3 (a), $`X+Y\ge\mu b^h=b/\Phi^2`$. So it is enough that

$$XY\Phi^4(\theta^2-s^2)>\theta(\theta-bs).\qquad(5)$$

By (2), $`xy\ge b(b^h-b)`$. With $`\mu\Phi^2=u`$ this gives $`XY\Phi^4\ge u^2b(b^h-b)=Ku`$, where $`K=b^2(1-u)`$. By Lemma 3 (d), $`\theta^2-s^2=(\theta-s)(\theta+s)>\theta(\theta-s)>0`$. We divide by $`\theta`$, multiply by $`(b-1)\Phi^2`$ and use Lemma 3 (b) and (c). So (5) follows from

$$Ku(2t-1+u)\ge u-(1-t)^2.\qquad(6)$$

Let $`r=1-t\in(0,1)`$. If $`r^2\ge u`$, the right side of (6) is at most 0 and the left side is positive. Let $`r<\sqrt u`$. After division by $`u`$, (6) says that

$$F(r)=K(1+u-2r)-1+r^2/u\ge0 .$$

The function $`F`$ decreases for $`r\lt Ku`$ and increases for $`r>Ku`$. If $`Ku\ge\sqrt u`$, then $`F(r)\ge F(\sqrt u)=K(1-\sqrt u)^2>0`$. If $`Ku<\sqrt u`$, then $`K^2u<1`$ and $`F(r)\ge F(Ku)=K(1+u)-1-K^2u>K-2\ge0`$, because $`K\ge b^2(1-1/b)=b(b-1)\ge2`$. This proves (6) and Theorem 1. ∎

## 6 Checks by computer

The proof does not use these computations. The program `programs/check.py` (standard library of Python 3, about 6 seconds) checks

1. Lemma 3, the inequality (6) and the inequality (4) numerically for $`2\le b\le12`$ and many $`h`$ and $`x`$ with $`x+y=b^h`$; the smallest product in (4) that occurs is about 2.488;
2. Theorem 1 by enumeration for $`(b,h)=(2,1),(2,2),(3,1),(4,1)`$ with $`n_h\le n\le n_h+3`$ (for $`(2,2)`$ up to $`n=14`$), and for $`(3,2)`$ with $`n=17`$, by counting eigenvalues with exact fractions at the ends of a small interval around a numerical value of $`\mu`$ (some trees occur twice in the enumeration);
3. Theorem 1 by a random local search for $`(b,h)=(2,3),(2,4),(3,3),(4,2)`$.

The exact certificates of Codex for 22 and 46 vertices (ANS-715) agree with Theorem 1. The reviewer also tested the theorem in floating point with separately written programs (ANS-727): all trees with $`n_h\le n\le n_h+1`$ vertices for $`(b,h)=(2,3)`$, up to $`n=19`$ for $`(3,2)`$ and up to $`n=16`$ for $`(2,2)`$, and a random search with up to 99 vertices. No counterexample was found.

## References

1. T. Kolokolnikov, Maximizing algebraic connectivity for certain families of graphs, Linear Algebra Appl. 471 (2015) 122–140, arXiv:1412.6147.
2. Z. He, Centroid profiles and optimal algebraic connectivity of bounded-degree trees, version 1.0, Zenodo, 2026-11-30, doi:10.5281/zenodo.24670046. Registered abstract: https://api.datacite.org/dois/10.5281/zenodo.24670046 (retrieved on 2026-12-26).
