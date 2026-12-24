# Colonization times: a product bound for complete bipartite graphs with pendant leaves at two vertices

2026-12-24 (version 1)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/colonization-complete-bipartite-leaves/).
> **Status.** AMR-2026-042. Written by an AI system (Anthropic Claude); a second AI system (OpenAI Codex) reviewed the proof. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> - *Reviewed:* the proofs were written as notes in Japanese. Report [ANS-521](../../reviews/ANS-521-codex-colon-kab.md) found the results of Sections 3 and 4 proved, and report [ANS-525](../../reviews/ANS-525-codex-colon-kab4.md) those of Sections 5 and 6. No mathematical correction was needed.
> - *This English text* was written from the notes. A third report ([ANS-528](../../reviews/ANS-528-codex-colon-kab-paper.md)) reviewed it, including Corollary 1.2 and the arguments of Sections 3 and 6.3 that differ from the notes. It found Theorem 1.1 and Corollary 1.2 proved, and ran all programs again with the same output. After that report only this status note, the version line above it, one sentence in Section 7.2, the last entry of Section 9 and the corresponding lines of the README were changed.

## Abstract

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen, and if it is occupied, it occupies a uniformly random neighbour. Kopfová and Tkadlec asked which undirected graph with $`n`$ vertices takes the longest time to be filled. In an earlier report we stated a product inequality (II) for the growth rates along every occupation order, which implies that the star is the slowest graph. It is known for graphs of diameter at most two and for complete graphs with pendant leaves. Here we prove (II) for every complete bipartite graph $`K_{a,b}`$, $`a,b\ge2`$, in which at most two vertices have pendant leaves, with any numbers of leaves. When the two vertices are on the same side and this side is not the larger one, the proof uses the theorem on complete graphs. The rest is elementary, apart from a finite number of comparisons of rational numbers.

## 1. Results

Let $`G`$ be a connected graph with $`n\ge2`$ vertices and $`N=n-1`$. For a set $`S`$ of occupied vertices let

```math
A(S)=\sum_{v\in S}\frac{o_S(v)}{d(v)},
```

where $`o_S(v)`$ is the number of neighbours of $`v`$ outside $`S`$. An *admissible order* is an order $`v_1,\dots,v_n`$ of the vertices in which each $`v_k`$ with $`k\ge2`$ has an earlier neighbour. Put $`A_k=A(\lbrace v_1,\dots,v_k\rbrace)`$ for $`1\le k\le N`$, the *rate* of stage $`k`$; the vertex $`v_{k+1}`$ is *born at stage* $`k`$. Let $`T(G,v)`$ be the mean number of steps until all vertices are occupied, starting from $`v`$, and let $`\tau(G,v)`$ be the completion time of the continuous-time process in which every vertex acts at rate one. As in [C, Section 2], consider the statements

- **(I)** for every admissible order, $`\displaystyle\sum_{k=1}^N\frac1{A_k}\le NH_N`$;
- **(II)** for every admissible order and every set $`\mathcal J`$ of $`j`$ stages, $`\displaystyle\prod_{k\in\mathcal J}A_k\ge\frac{j!}{N^j}`$.

It is conjectured in [C] that they hold for every connected graph. By [C, Lemma 2.2], (II) implies (I) and the stochastic bound in Corollary 1.2 below.

**Theorem 1.1.** *Let $`a,b\ge2`$, and let $`G`$ be the complete bipartite graph $`K_{a,b}`$ with pendant leaves at no more than two of its vertices, in any numbers. Then (II) holds for $`G`$.*

As in [C], cut $`G`$ at its bridges. For every component $`B`$ of what remains, the *piece* of $`B`$ is $`B`$ together with one pendant leaf for every bridge at a vertex of $`B`$.

**Corollary 1.2.** *Let $`G`$ be a connected graph with $`n\ge2`$ vertices in which every piece has diameter at most two, or is a complete graph $`K_m`$, $`m\ge3`$, with pendant leaves, or is a graph as in Theorem 1.1. Then (II) and (I) hold for $`G`$. For every vertex $`v`$, $`\tau(G,v)\le_{\rm st}\max(E_1,\dots,E_N)`$ with independent exponential variables $`E_i`$ of mean $`N`$, and $`T(G,v)\le n(n-1)H_{n-1}`$.*

The right sides are the values for the star $`K_{1,N}`$. We do not discuss equality. The proof is that of [D, Corollary 1.2], with Theorem 1.1 as a further case for the graphs that are equal to one of their pieces.

**What is used from the earlier reports.** Theorem 1.1 uses one of their results, and only in Section 5:

- [D, Theorem 1.1]: (II) holds for $`K_m`$, $`m\ge3`$, with any numbers of pendant leaves at its vertices. The proof of this includes finite computations in interval arithmetic.

If no vertex of $`K_{a,b}`$ has a leaf, the diameter is two, and (II) is [C, Corollary 4.2]; the case $`L=0`$ of Section 3 also contains it. The case $`a=1`$ or $`b=1`$ is a tree, for which (II) is proved in [C].

**Notation.** The sides of $`K_{a,b}`$ are $`\mathcal A`$ with $`a`$ vertices and $`\mathcal B`$ with $`b`$ vertices. The vertices of $`K_{a,b}`$ are called *cores*, and the cores with leaves are called *centres*. A vertex is *empty* if it is not occupied. If an order starts with a leaf, its second vertex is the neighbour of this leaf; exchanging the two changes no rate, because the first rate is $`1`$ in both orders and all later occupied sets agree. So we assume that every order starts with a core. Then the occupied leaves at a core are born after this core, and a core is born at a stage in which a core of the other side is occupied.

**Plan.** Section 2 has three simple tools. Section 3 treats one centre, Section 4 two centres on opposite sides. Two centres on the same side $`\mathcal A`$ are treated in Section 5 if $`b\ge a`$ and in Section 6 if $`a>b`$. Section 7 describes the computations.

## 2. Tools

**2.1 Rates below one.** We prove (II) by induction on $`j`$, for a fixed order; for $`j=0`$ it is trivial. If a stage in $`\mathcal J`$ has rate at least $`1`$, remove it. The product of the other rates is at least $`(j-1)!/N^{j-1}\ge j!/N^j`$, since $`j\le N`$. So **we may assume that all rates of the stages in $`\mathcal J`$ are less than $`1`$.** This is assumed from now on.

**2.2 Binomial probabilities.** For $`x,y\ge0`$ with $`x+y\ge1`$ let

```math
\beta(x,y)=\binom{x+y}x\frac{x^xy^y}{(x+y)^{x+y}}\qquad(0^0=1).
```

This is the largest value of $`\binom{x+y}x\theta^x(1-\theta)^y`$ for $`0\le\theta\le1`$. It does not increase in either variable: $`\beta(x+1,y)/\beta(x,y)=(1+\frac1x)^x/(1+\frac1{x+y})^{x+y}\le1`$ for $`x\ge1`$, and $`\beta(1,y)\le1=\beta(0,y)`$. We use

```math
\beta(1,1)=\tfrac12,\quad\beta(1,2)=\tfrac49,\quad\beta(2,2)=\tfrac38,\quad\beta(2,3)=\tfrac{216}{625},\quad\beta(1,t)=\Bigl(\frac t{t+1}\Bigr)^t>\frac1e .
```

If $`N=N_1+N_2`$ with $`N_1,N_2>0`$ and $`j=x+y`$, then

```math
\frac{j!}{N^j}=\pi\,\frac{x!}{N_1^x}\,\frac{y!}{N_2^y},\qquad \pi=\binom jx\Bigl(\frac{N_1}N\Bigr)^x\Bigl(\frac{N_2}N\Bigr)^y\le\beta(x,y)\le1. \tag{2.1}
```

So if the stages are divided into two classes which satisfy the inequality in (II) with $`N_1`$ and $`N_2`$ in place of $`N`$, then (II) follows. The numbers $`x`$, $`y`$ need not be at most $`N_1`$, $`N_2`$. The same holds for three classes with a trinomial probability.

**2.3 No centre occupied.** The rate of a set $`S`$ without centres, with $`p`$ occupied cores in $`\mathcal A`$ and $`q`$ in $`\mathcal B`$, is $`(b-q)p/b+(a-p)q/a`$.

**Lemma 2.1.** *Let $`0\le p\le a-1`$ and $`0\le q\le b-1`$, and let $`p,q\ge1`$ or $`p+q=1`$. Then $`(b-q)p/b+(a-p)q/a\ge1`$.*

*Proof.* If $`p+q=1`$ the value is $`1`$. Let $`p,q\ge1`$. For fixed $`q`$ the expression is linear in $`p`$, and we may replace the range of $`p`$ by $`0\le p\le a-1`$. For $`p=0`$ it is $`q\ge1`$. For $`p=a-1`$ it is $`(a-1)(b-q)/b+q/a`$, which is linear in $`q`$. For $`q=1`$ this is at least $`(a-1)/2+1/a\ge(a-1)/a+1/a=1`$. For $`q=b-1`$ it is $`(a-1)/b+(b-1)/a=(a^2+b^2-a-b)/(ab)\ge2-\frac1a-\frac1b\ge1`$. $`\square`$

## 3. One centre

Let only $`c\in\mathcal A`$ have leaves, and let $`L\ge0`$ be their number. We do not assume $`a\le b`$. Put $`\alpha=a-1`$, $`D=d(c)=b+L`$, so $`N=D+\alpha`$. Let $`e`$ be the number of occupied cores in $`\mathcal A\setminus\lbrace c\rbrace`$, $`f`$ the number of occupied cores in $`\mathcal B`$, $`r`$ the number of empty leaves, $`i=(b-f)+r`$ the number of empty neighbours of $`c`$, and $`g`$ the number of empty cores in $`\mathcal A`$. If $`c`$ is occupied, the rate is

```math
(b-f)\Bigl(\frac eb+\frac1D\Bigr)+\frac{gf}a+\frac rD\ \ge\ \frac iD,\qquad e=\alpha-g.
```

**Lemma 3.1.** *Let $`f,g\ge1`$. If $`c`$ is occupied, the rate is at least $`y_g:=\min(\alpha,2g)/a`$. If $`c`$ is empty, it is at least $`\min(1,2g/a)`$.*

*Proof.* In both cases the rate is at least $`(b-f)e/b+gf/a`$, which is linear in $`f`$. For $`f=b`$ this is $`gb/a\ge2g/a`$. For $`f=1`$ it is at least $`\frac e2+\frac ga\ge\frac{e+g}a`$. Here $`e+g=\alpha`$ if $`c`$ is occupied, and $`e+g=a`$ if $`c`$ is empty. $`\square`$

Now let $`\mathcal J`$ be as in 2.1. A stage of $`\mathcal J`$ at which a neighbour of $`c`$ is born has $`c`$ occupied: a leaf is born after $`c`$, and a birth in $`\mathcal B`$ with $`c`$ empty has rate at least $`1`$ by Lemma 2.1. Its rate is at least $`i/D`$, and the numbers $`i\in\lbrace1,\dots,D\rbrace`$ are different for different stages. At the other stages of $`\mathcal J`$ a core of $`\mathcal A`$ is born. Then $`f\ge1`$, the numbers $`g`$ are different, and $`g\le\alpha`$, since for $`g=a`$ the rate is $`f\ge1`$. The rate is at least $`y_g`$. Let $`m`$ and $`t`$ be the numbers of stages of the two kinds. Since $`y_g`$ does not decrease in $`g`$,

```math
\prod_{k\in\mathcal J}A_k\ge\frac{m!}{D^m}\prod_{g=1}^ty_g,\qquad 0\le m\le D,\quad 0\le t\le\alpha .
```

**Lemma 3.2.** *For $`0\le m\le D`$ and $`0\le t\le\alpha`$ the right side is at least $`(m+t)!/N^{m+t}`$.*

*Proof.* By (2.1) with $`N_1=D`$, $`N_2=\alpha`$ we have to show

```math
Q_t:=\prod_{g=1}^t\frac{\alpha\min(\alpha,2g)}{(\alpha+1)g}\ \ge\ \pi .
```

A factor with $`2g\le\alpha`$ is $`2\alpha/(\alpha+1)\ge1`$. A factor with $`2g>\alpha`$ is $`\alpha^2/((\alpha+1)g)`$, which is at least $`1`$ for $`g\le\alpha-1`$ and is $`\alpha/(\alpha+1)`$ for $`g=\alpha`$. So $`Q_t\ge1`$ if $`t\le\alpha-1`$. If $`t=\alpha\ge3`$, the factors for $`g=1`$ and $`g=\alpha`$ have the product $`2\alpha^2/(\alpha+1)^2\ge\frac{18}{16}`$, and the others are at least $`1`$.

If $`t=\alpha=2`$, then $`Q_2=\frac89`$. For $`m\ge1`$, $`\pi\le\beta(2,1)=\frac49`$; for $`m=0`$, $`\pi=(2/N)^2\le\frac14`$, since $`N\ge4`$.

If $`t=\alpha=1`$, then $`Q_1=\frac12`$. For $`m\ge1`$, $`\pi\le\beta(1,1)=\frac12`$; for $`m=0`$, $`\pi=1/N\le\frac13`$. $`\square`$

This proves Theorem 1.1 if at most one vertex has leaves.

## 4. Two centres on opposite sides

Let $`c_1\in\mathcal A`$ and $`c_2\in\mathcal B`$ have $`L_1,L_2\ge1`$ leaves. Put $`D_1=b+L_1`$ and $`D_2=a+L_2`$, so $`D_1,D_2\ge3`$. Every vertex is a neighbour of exactly one of $`c_1`$, $`c_2`$. So $`n=D_1+D_2`$ and

```math
N=D_1+D_2-1 .
```

By symmetry let $`c_1`$ be occupied before $`c_2`$. Let $`i_1`$, $`i_2`$ be the numbers of empty neighbours of $`c_1`$, $`c_2`$. Let $`e`$ and $`f`$ be the numbers of occupied cores in $`\mathcal A\setminus\lbrace c_1\rbrace`$ and $`\mathcal B\setminus\lbrace c_2\rbrace`$.

**Lemma 4.1.** *Let $`c_1`$ be occupied and $`c_2`$ empty, let $`f\ge1`$, and let $`g=a-1-e\ge1`$ cores of $`\mathcal A`$ be empty. Then $`R:=(b-f)e/b+gf/a\ge1`$, except in two cases:*

- *$`e=0`$, $`f=1`$, where $`R=1-\frac1a`$;*
- *$`(a,b)=(3,2)`$, $`e=f=1`$, where $`R=\frac56`$.*

*Proof.* Since $`c_2`$ is empty, $`1\le f\le b-1`$. If $`e=0`$, then $`R=(a-1)f/a`$, which is at least $`2(a-1)/a\ge1`$ for $`f\ge2`$. Let $`e\ge1`$, so $`a\ge3`$ and $`e\le a-2`$. Since $`R`$ is linear in $`f`$ and in $`e`$, it is enough to look at the corners.

- $`f=1`$, $`e=1`$: $`R=2-\frac1b-\frac2a`$. This is at least $`1`$ if $`a\ge4`$, or if $`a=3`$ and $`b\ge3`$. For $`(a,b)=(3,2)`$ it is $`\frac56`$.
- $`f=1`$, $`e=a-2`$, $`a\ge4`$: $`R=(a-2)(b-1)/b+\frac1a\ge(a-2)/2\ge1`$.
- $`f=b-1`$, $`e=1`$: $`R=\frac1b+(a-2)(b-1)/a`$. For $`a\ge4`$ this is at least $`\frac1b+\frac{b-1}2\ge1`$. For $`a=3`$ it is $`\frac1b+\frac{b-1}3`$, which is at least $`1`$ for $`b\ge3`$.
- $`f=b-1`$, $`e=a-2`$, $`a\ge4`$: $`R=(a^2-2a+b^2-b)/(ab)\ge2-\frac2b-\frac1a\ge1`$ for $`b\ge3`$. For $`b=2`$, $`R=\frac{a-2}2+\frac1a\ge1`$.

For $`a=3`$ the only value of $`e`$ is $`1`$, and for $`(a,b)=(3,2)`$ also $`f=1`$ is the only value. $`\square`$

Let $`\mathcal J`$ be as in 2.1. By Lemma 2.1 no stage of $`\mathcal J`$ has both centres empty. Let $`m`$ stages of $`\mathcal J`$ be births of neighbours of $`c_1`$, and $`t`$ births of neighbours of $`c_2`$.

- At the $`m`$ stages of the first kind $`c_1`$ is occupied. The rates are at least $`i_1/D_1`$, with different $`i_1`$.
- At a stage of the second kind with $`c_2`$ occupied the rate is at least $`i_2/D_2`$, and the $`i_2`$ are different.
- At a stage of the second kind with $`c_2`$ empty a core of $`\mathcal A\setminus\lbrace c_1\rbrace`$ is born, $`f\ge1`$, and the rate is at least $`i_1/D_1+R`$ with $`R`$ from Lemma 4.1. So only the two exceptional cases are possible, each at most once. We call these stages *deficient*. Let $`\delta\le2`$ be their number.
- The vertex $`c_1`$ is a neighbour of $`c_2`$. It is the first vertex, or it is born at a stage with both centres empty, which is not in $`\mathcal J`$. So $`t\le D_2-1`$. Clearly $`m\le D_1`$.

At a deficient stage $`i_1\ge1`$, since $`c_2`$ is empty. The product of the deficient rates is at least $`\frac12+\frac1{D_1}`$. For one stage this is clear. For two stages it is at least $`(\frac23+\frac1{D_1})(\frac56+\frac1{D_1})\ge\frac59+\frac3{2D_1}`$. The other $`t-\delta`$ rates of the second kind have a product of at least

```math
\frac{(t-\delta)!}{D_2^{t-\delta}}=\frac{t!}{D_2^t}\cdot\frac{D_2^\delta}{t\cdots(t-\delta+1)}\ge\frac{t!}{D_2^t}\cdot\frac{D_2}t\qquad(\delta\ge1).
```

With $`j=m+t`$ and

```math
\pi'=\binom jm\frac{D_1^mD_2^t}{N^j}
```

(II) therefore follows from the next lemma: part 1 is the case $`\delta=0`$, and part 2 the case $`\delta\ge1`$.

**Lemma 4.2.** *Let $`D_1,D_2\ge3`$, $`N=D_1+D_2-1`$, $`0\le m\le D_1`$, $`0\le t\le D_2-1`$ and $`j=m+t\ge1`$. Then*

1. *$`\pi'\le1`$;*
2. *if $`t\ge1`$, then $`\pi'\le\bigl(\frac12+\frac1{D_1}\bigr)\frac{D_2}t`$.*

*Proof.* Put $`s=D_1-1\ge2`$, so $`N=D_2+s`$. Since $`D_1+D_2=N+1`$,

```math
\pi'\le\beta(m,t)\Bigl(1+\frac1N\Bigr)^j. \tag{4.1}
```

*$`t=0`$.* $`\pi'=(D_1/N)^m\le1`$.

*$`m=0`$.* $`\pi'=(D_2/N)^t\le1`$. Since $`s\ge2`$, $`\frac12N^t\ge\frac12(D_2^t+tsD_2^{t-1})\ge tD_2^{t-1}`$, which gives part 2.

*Part 1 for $`m=1`$ or $`t=1`$.* The bounds $`m\le D_1`$ and $`t\le D_2-1`$ are not used here, so by symmetry let $`m=1`$, $`j\ge2`$. We have to show $`j(1+s)D_2^{j-1}\le(D_2+s)^j`$. The right side is at least $`D_2^j\bigl(1+\frac{sj}{D_2}+\frac{s^2j(j-1)}{2D_2^2}\bigr)`$, so $`D_2^2-jD_2+\frac{s^2j(j-1)}2\ge0`$ is sufficient. The discriminant is $`j^2-2s^2j(j-1)\le j^2-8j(j-1)=j(8-7j)<0`$.

*Part 2 for $`t=1`$.* The right side is larger than $`D_2/2\ge\frac32`$, so part 1 is sufficient.

*Part 2 for $`m=1`$, $`t\ge2`$.* Put $`v=j(j-1)/D_2^2`$. Since $`j=t+1\le D_2`$, $`v<1`$, and $`j/D_2\ge\sqrt v`$. As $`\frac12+\frac1{D_1}=\frac{s+3}{2(s+1)}`$, we have to show $`\kappa v\le(1+s/D_2)^j`$ with $`\kappa=2(s+1)^2/(s+3)`$. The right side is at least $`1+s\sqrt v+\frac{s^2}2v`$. For $`s\ge4`$, $`\kappa\le s^2/2`$, because $`s^3-s^2-8s-4`$ is $`12`$ for $`s=4`$ and increases for $`s\ge4`$. For $`s=2`$ and $`s=3`$ the inequalities $`1+2\sqrt v+2v\ge\frac{18}5v`$ and $`1+3\sqrt v+\frac92v\ge\frac{16}3v`$ hold for $`0\le v\le1`$.

*Part 1 for $`m,t\ge2`$.* If $`(m,t)=(2,2)`$, then by (4.1) and $`N\ge5`$, $`\pi'\le\frac38(\frac65)^4<0.78`$. Otherwise $`\beta(m,t)\le\beta(2,3)=0.3456`$, and $`\pi'<0.3456\,e<1`$, since $`j\le N`$.

*Part 2 for $`m,t\ge2`$.* Fix $`m`$ and $`t`$, put $`Y(x)=\frac12+\frac1x`$ and

```math
h(D_1,D_2)=\frac{t\,\pi'}{D_2Y(D_1)}=\binom jmt\,\frac{D_1^mD_2^{t-1}}{(D_1+D_2-1)^jY(D_1)} .
```

We show $`h\le1`$ for all real $`D_1\ge m^*:=\max(m,3)`$, $`D_2\ge t+1`$. If $`D_1`$ or $`D_2`$ or both tend to infinity, $`h`$ tends to $`0`$. At an interior critical point

```math
\frac jN=\frac{t-1}{D_2}=\frac{m'}{D_1},\qquad m'=m+\frac2{D_1+2},
```

and $`D_1+D_2=N+1`$ gives $`m'=m+1+\frac jN>m+1`$, which contradicts $`m'<m+1`$. So the maximum is on the boundary. On the line $`D_1=m^*`$, $`h`$ decreases in $`D_2`$ for $`D_2>(t-1)(m^*-1)/(m+1)`$, hence for $`D_2\ge t+1`$. So it is enough to consider $`D_2=t+1`$, where $`h=H(D_1)/Y(D_1)`$ with

```math
H(x)=\binom jmt(t+1)^{t-1}\frac{x^m}{(x+t)^j},
```

which decreases for $`x\ge m`$.

Let $`m\ge3`$. Then $`H(m)=\Gamma(m,t):=\beta(m,t)(1+\frac1t)^{t-1}`$, which decreases in $`m`$. For all $`t\ge2`$

```math
\Gamma(3,t)\le0.62,\qquad\Gamma(5,t)\le0.55,\qquad\Gamma(8,t)\le\tfrac12. \tag{4.2}
```

These are finite computations with rational numbers for $`t<t_0`$, and follow from $`\Gamma(m,t)\le\beta(m,t_0)\,e`$ for $`t\ge t_0`$, with $`t_0=83,15,11`$ (Section 7). For $`m\le D_1\le2m`$, $`Y(D_1)\ge\frac12+\frac1{2m}`$, which is at least $`0.62`$ for $`m=3,4`$, at least $`0.55`$ for $`m=5,6,7`$, and at least $`\frac12`$ for $`m\ge8`$. So $`h\le1`$. For $`D_1\ge2m`$,

```math
H(D_1)\le H(2m)=\Gamma(m,t)\,2^m\Bigl(1+\frac mj\Bigr)^{-j}\le0.62\cdot\frac14\Bigl(1+\frac1{m+1}\Bigr)^{m+2}\le0.62\cdot\frac14\Bigl(\frac54\Bigr)^5<\frac12 ,
```

because $`(1+m/j)^j`$ increases in $`j\ge m+2`$, and $`(1+\frac1{m+1})^{m+2}`$ decreases in $`m`$.

Let $`m=2`$, so $`H(x)=\frac{(t+2)t(t+1)^t}2\cdot\frac{x^2}{(x+t)^{t+2}}`$ and $`D_1\ge3`$. For $`t\le12`$, $`H(3)\le0.7`$ by a computation with rational numbers. For $`t\ge12`$ put $`X=t+3\ge15`$; then

```math
H(3)=\frac92\Bigl(1-\frac3X\Bigr)\Bigl(1-\frac1X\Bigr)\Bigl(1-\frac2X\Bigr)^{X-3}\le\frac92e^{-2+2/X}\le\frac92e^{-2+2/15}<0.7 .
```

For $`c=2,3`$ the function $`(1+\frac c{t+3})^{t+2}`$ increases in $`t`$: the derivative of its logarithm is $`\ln(1+\frac c{t+3})-\frac{c(t+2)}{(t+3)(t+3+c)}\ge\frac c{t+3+c}-\frac{c(t+2)}{(t+3)(t+3+c)}>0`$. So, with the values at $`t=2`$,

- for $`3\le D_1\le5`$: $`H\le0.7\le Y`$;
- for $`5\le D_1\le6`$: $`H\le H(5)=\frac{25}9H(3)(1+\frac2{t+3})^{-(t+2)}\le\frac{25}9\cdot0.7\cdot1.4^{-4}<0.51<\frac23\le Y`$;
- for $`D_1\ge6`$: $`H\le H(6)=4H(3)(1+\frac3{t+3})^{-(t+2)}\le2.8\cdot1.6^{-4}<0.43<Y`$. $`\square`$

## 5. Two centres on the same side $`\mathcal A`$: the case $`b\ge a`$

**Notation for Sections 5 and 6.** Let $`c_1,c_2\in\mathcal A`$ have $`L_1,L_2\ge1`$ leaves, and let $`c_1`$ be occupied before $`c_2`$. Put $`D_1=b+L_1`$ and $`D_2=b+L_2`$, so

```math
N=a+b+L_1+L_2-1 .
```

Let $`e`$ be the number of occupied cores in $`\mathcal A\setminus\lbrace c_1,c_2\rbrace`$, $`f`$ the number of occupied cores in $`\mathcal B`$, $`w=b-f`$, $`r_1,r_2`$ the numbers of empty leaves at $`c_1,c_2`$, and $`g`$ the number of empty cores in $`\mathcal A`$. If $`c\in\lbrace0,1,2\rbrace`$ centres are occupied, then $`e=a-c-g`$. The other cores contribute

```math
R_c(g,f)=\frac{(b-f)(a-c-g)}b+\frac{gf}a ,
```

and the rate is $`R_c(g,f)`$, plus $`(w+r_1)/D_1`$ if $`c_1`$ is occupied, plus $`(w+r_2)/D_2`$ if $`c_2`$ is occupied.

In this section $`b\ge a\ge2`$.

**Lemma 5.1.** *Let $`1\le f\le b`$, $`g\ge1`$ and $`e=a-c-g\ge0`$. Then $`R_c(g,f)\ge1`$, except for*

- *$`c=1`$, $`e=0`$, $`f=1`$, with the value $`1-\frac1a`$;*
- *$`c=2`$, $`e=0`$, $`f=1`$, with the value $`1-\frac2a`$;*
- *$`a=3`$, $`c=2`$, $`e=0`$, $`f=2`$, with the value $`\frac23`$.*

*Proof.* If $`e=0`$, then $`R_c=(a-c)f/a`$. This is $`f`$ for $`c=0`$; it is at least $`2(a-1)/a\ge1`$ for $`c=1`$, $`f\ge2`$; and for $`c=2`$, $`f\ge2`$ it is at least $`2(a-2)/a\ge1`$ if $`a\ge4`$, and $`f/3`$ if $`a=3`$.

Let $`e\ge1`$. Since $`R_c`$ is linear in $`f`$, we look at $`f=b`$ and $`f=1`$. For $`f=b`$ it is $`gb/a\ge1`$. For $`f=1`$ it is $`\frac{e(b-1)}b+\frac{a-c-e}a`$, which is linear in $`e`$, and for fixed $`e`$ it decreases in $`c`$.

- $`c=2`$: here $`a\ge4`$ and $`1\le e\le a-3`$. For $`e=1`$ the value is $`2-\frac1b-\frac3a\ge2-\frac4a\ge1`$. For $`e=a-3`$, $`a\ge5`$, it is at least $`2\cdot\frac45`$.
- $`c=1`$: for $`e\le a-3`$ use $`c=2`$. For $`e=a-2`$: if $`a=3`$ the value is $`2-\frac1b-\frac23\ge1`$; if $`a\ge4`$ it is at least $`2\cdot\frac34`$.
- $`c=0`$: for $`e\le a-2`$ and $`a\ge3`$ use $`c=1`$. For $`e=a-1`$ the value is $`\frac{(a-1)(b-1)}b+\frac1a`$, which is at least $`\frac12+\frac12`$ for $`a=2`$ and at least $`2\cdot\frac23`$ for $`a\ge3`$. $`\square`$

**The stages of $`\mathcal J`$.** Let $`\mathcal J`$ be as in 2.1. By Lemmas 2.1 and 5.1, no stage of $`\mathcal J`$ has both centres empty, and no stage of $`\mathcal J`$ has $`c_2`$ empty and $`e\ge1`$ or $`f\ge2`$. So the stages of $`\mathcal J`$ are of the following kinds.

- **(P)** $`c_2`$ is empty, $`e=0`$, and either $`f=0`$, or $`f=1`$ and a leaf at $`c_1`$ is born. While $`f=0`$ (then the order starts with $`c_1`$), only leaves at $`c_1`$ are born, until the first core of $`\mathcal B`$ is born; the rate is $`(b+r_1)/D_1`$. While $`e=0`$ and $`f=1`$ the rate is at least $`(b-1+r_1)/D_1`$. Let $`\rho`$ be the value of $`r_1`$ when the state $`(e,f)=(0,1)`$ is left. Then the rates of the stages (P) are at least $`k/D_1`$ with *different* $`k\in\lbrace\rho+b,\dots,D_1\rbrace`$.
- **(S1)** $`c_2`$ is empty, $`e=0`$, $`f=1`$, and a core is born. This happens at most once, since the state $`(0,1)`$ or the phase with $`c_2`$ empty is then left. The rate is at least $`1-\frac1a`$.
- **(S2)** $`c_2`$ is occupied and a core of $`\mathcal A`$ is born. Then $`e=0`$, so this happens at most once. The rate is at least $`1-\frac2a`$ (at least $`\frac13`$ if $`a=3`$). If $`a=2`$ there is no such stage.
- **(C)** $`c_2`$ is occupied, and a core of $`\mathcal B`$ or a leaf is born. Then $`r_1\le\rho`$, $`w\le b-1`$, and the rate is at least $`\frac{w+r_1}{D_1}+\frac{w+r_2}{D_2}`$. The numbers $`u=w+r_1+r_2`$ are different.

If $`c_1`$ is the first vertex, the state $`(e,f)=(0,1)`$ with $`c_1`$ occupied and $`c_2`$ empty occurs. If this state does not occur, there are no stages (P) and (S1), and we put $`\rho=L_1`$.

In (C) an empty leaf at $`c_1`$ contributes $`1/D_1`$, an empty leaf at $`c_2`$ contributes $`1/D_2`$, and an empty core of $`\mathcal B`$ contributes $`\frac1{D_1}+\frac1{D_2}`$. So the rate is at least $`V(u)`$, the sum of the $`u`$ smallest contributions among $`\rho`$ leaves at $`c_1`$, $`L_2`$ leaves at $`c_2`$ and $`b-1`$ cores of $`\mathcal B`$. The leaves come first in this sum, and

```math
V(\rho+L_2+\ell)=\frac{\rho+\ell}{D_1}+\frac{L_2+\ell}{D_2}\qquad(0\le\ell\le b-1). \tag{5.1}
```

Let $`i`$, $`m`$, $`t`$ be the numbers of stages of $`\mathcal J`$ of the kinds (P), (C), and (S1) or (S2). Then $`j=i+m+t`$ and $`t\le\min(2,a-1)`$. Let $`\sigma`$ be the product of the lower bounds given for (S1) and (S2). So

```math
\prod_{k\in\mathcal J}A_k\ge\Pi(m,i)\,\sigma,\qquad \Pi(m,i)=\prod_{u=1}^mV(u)\prod_{k=\rho+b}^{\rho+b+i-1}\frac k{D_1}.
```

Fix $`\rho`$, $`t`$ and $`\sigma`$, and let $`F(m,i)=\Pi(m,i)\,\sigma N^j/j!`$ for $`0\le m\le\rho+L_2+b-1`$ and $`0\le i\le L_1-\rho+1`$. In this range $`j\le b+L_1+L_2+t\le N`$. **It is enough to show $`F\ge1`$ at a pair $`(m,i)`$ where $`F`$ is smallest.** We fix such a pair.

### 5.1 The case $`i=0`$ or $`m\le\rho+L_2`$

Put $`N_0=b+L_1+L_2=N-(a-1)`$ and $`j_0=m+i`$. We claim $`\Pi(m,i)\ge j_0!/N_0^{j_0}`$.

If $`i=0`$, this holds because every contribution is at least $`1/\max(D_1,D_2)`$, so $`V(u)\ge u/N_0`$.

If $`m\le\rho+L_2`$, let $`G_0`$ be the complete graph $`K_{b+1}`$ with $`L_1`$ and $`L_2`$ leaves at two of its vertices. It has $`N_0+1`$ vertices, and the degrees of the two vertices are $`D_1`$ and $`D_2`$. Consider the order that starts with the first of them, then takes $`L_1-\rho`$ of its leaves, then the other $`b`$ vertices of $`K_{b+1}`$, and then the other leaves, those with the larger value of $`1/D`$ first. The rates of the first $`L_1-\rho+1`$ stages are $`k/D_1`$ for $`k=D_1,\dots,\rho+b`$. The rates of the last $`\rho+L_2`$ stages are $`V(\rho+L_2),\dots,V(1)`$. So $`\Pi(m,i)`$ is the product of $`j_0`$ rates of this order, and the claim is [D, Theorem 1.1].

By (2.1) with $`N_1=a-1`$ and $`N_2=N_0`$, it remains to show $`\sigma(a-1)^t/t!\ge\pi`$, where $`\pi\le\beta(t,j_0)`$, and $`\pi=((a-1)/N)^t`$ if $`j_0=0`$.

- $`t=0`$: clear.
- $`t=1`$: for $`a=2`$, $`\sigma\ge\frac12`$, and $`\pi\le\beta(1,1)=\frac12`$ or $`\pi=\frac1N`$. For $`a=3`$, $`2\sigma\ge\frac23`$, and $`\pi\le\frac12`$ or $`\pi=\frac2N\le\frac23`$. For $`a\ge4`$, $`\sigma(a-1)\ge\frac32`$.
- $`t=2`$: for $`a=3`$ the left side is at least $`\frac23\cdot\frac13\cdot2=\frac49`$, and $`\pi\le\beta(2,1)=\frac49`$ or $`\pi=\frac4{N^2}`$. For $`a\ge4`$ it is at least $`\frac34\cdot\frac12\cdot\frac92>1`$.

### 5.2 The case $`i\ge1`$ and $`m=\rho+L_2+\ell`$ with $`\ell\ge1`$

Put $`\theta=j/N\le1`$. Since $`F(m-1,i)\ge F(m,i)`$ and $`F(m,i-1)\ge F(m,i)`$, we get $`V(m)\le\theta`$ and $`(\rho+b+i-1)/D_1\le\theta`$. Put

```math
D=D_2=L_2+b,\quad K=N-D_1=L_2+a-1,\quad v=b-\ell\in\lbrace1,\dots,b-1\rbrace,\quad r=\rho+\ell\ge1 .
```

Since $`b\ge a`$, $`K<D`$. The second inequality gives $`i\le\theta D_1-\rho-b+1`$, so $`\theta N=j\le L_2+1-v+t+\theta D_1`$, that is, $`\theta K\le K-(a-2+v-t)`$. The first inequality is $`\theta\ge\frac r{D_1}+1-\frac vD`$ by (5.1). Together

```math
\frac{a-2+v-t}K+\frac r{D_1}\le\frac vD. \tag{5.2}
```

If $`t\le a-2`$, the left side is larger than $`v/K>v/D`$, a contradiction. So $`t=a-1`$, and since $`t\le2`$, **$`(a,t)=(2,1)`$ or $`(3,2)`$**. Then (5.2) is $`\frac{v-1}K+\frac r{D_1}\le\frac vD`$. We show $`F\ge1`$ directly. Put $`c=b-a+1=\ell+v-a+1`$, so $`D=K+c`$.

**Bounds for $`D_1`$ and $`i`$.** Since $`(v-1)/K\ge(v-1)/D`$, (5.2) gives $`D_1\ge rD`$. It also gives $`h:=D-vc=vK-(v-1)D>0`$ and $`D_1\ge rDK/h`$. If $`v\ge2`$, then

```math
\frac{D(D-c)}{D-vc}=(2v-1)c+h+\frac{v(v-1)c^2}h\ge(2v-1)c+2c\sqrt{v(v-1)}\ge(4v-3)c,\qquad\text{so}\quad D_1\ge(4v-3)rc. \tag{5.3}
```

Further $`j\ge N\bigl(1-\frac vD+\frac r{D_1}\bigr)\ge N-\frac{vN}D+r`$, and $`N=D_1+K`$ with $`K<D`$. Put $`x=r+i`$; since $`L_2+t=K`$, $`x=j-K`$. Hence $`x\ge D_1-\frac{vD_1}D-v+r`$, that is,

```math
i\ge D_1\Bigl(1-\frac vD\Bigr)-v. \tag{5.4}
```

**The product.** At the birth of a leaf the sum $`V`$ is at least the contribution of the empty leaves at the same centre. So $`\prod_{u\le\rho+L_2}V(u)\ge\frac{\rho!}{D_1^\rho}\cdot\frac{L_2!}{D^{L_2}}`$. By (2.1) with $`N_1=D_1`$, $`N_2=K`$ and the numbers $`x`$ and $`K`$,

```math
F\ge\frac{E_1E_2E_3E_4\,\sigma}{\pi},\qquad \pi\le\beta(x,K),
```

```math
E_1=\prod_{q=1}^\ell\Bigl(1+\frac{(L_2+q)D_1}{(\rho+q)D}\Bigr),\quad E_2=\prod_{q=1}^{v-1}\frac{r+i+q}{r+q},\quad E_3=\Bigl(\frac KD\Bigr)^{L_2},\quad E_4=\frac{K^t}{(L_2+1)\cdots(L_2+t)} .
```

Here $`E_1`$ comes from the cores of $`\mathcal B`$ in (5.1), and $`E_2`$ is the quotient of $`(\rho+\ell)!\prod_{q=0}^{i-1}(\rho+b+q)`$ and $`x!`$. We have

- $`E_1\ge(L_2+2)^\ell\ge3^\ell`$, because $`D_1\ge rD\ge(\rho+q)D`$;
- $`E_2\ge\bigl(1+\frac i{r+v-1}\bigr)^{v-1}`$, so $`E_2\ge e^{v-1}`$ if $`i\ge1.7183\,(r+v-1)`$;
- $`E_3\ge(1+\frac cK)^{-K}\ge e^{-c}`$;
- $`E_4=1`$ if $`a=2`$, and $`E_4=\frac{L_2+2}{L_2+1}\ge1`$ if $`a=3`$.

By (5.3), (5.4) and $`\frac vD<\frac1c`$, for $`v\ge2`$

```math
i\ge r(c-1)(4v-3)-v. \tag{5.5}
```

If $`v\ge2`$ and $`c\ge3`$, this gives $`i\ge1.7183(r+v-1)`$: for $`r=1`$ because $`2(4v-3)-v=7v-6\ge1.7183v`$, and the coefficient of $`r`$ is larger on the left. So $`E_2\ge e^{v-1}`$ in this case.

*The case $`a=2`$, $`t=1`$.* Here $`\sigma\ge\frac12`$, $`\pi\le\beta(1,1)=\frac12`$ and $`c=\ell+v-1`$. We show $`E_1E_2E_3\ge1`$. If $`v=1`$, it is at least $`3^\ell e^{-\ell}`$. If $`v\ge2`$ and $`E_2\ge e^{v-1}`$, it is at least $`3^\ell e^{v-1-c}=3^\ell e^{-\ell}`$. This leaves $`c=2`$, that is, $`\ell=1`$, $`v=2`$, $`b=3`$, where (5.5) is $`i\ge5r-2`$. For $`r\ge2`$ this is at least $`1.7183(r+1)`$. For $`r=1`$ we have $`i\ge3`$ and $`E_2\ge\frac52`$; also $`D>vc=4`$ gives $`L_2\ge2`$ and $`E_1\ge4`$, so $`E_1E_2\ge10>e^2`$.

*The case $`a=3`$, $`t=2`$.* Here $`\sigma\ge\frac29`$, $`x\ge2`$ and $`K\ge3`$, so $`\pi\le\beta(2,3)=\frac{216}{625}`$, and $`c=\ell+v-2\ge1`$. We show $`E_1E_2E_3\ge1.5552=\frac{216}{625}\cdot\frac92`$. If $`v=1`$, it is at least $`3^\ell e^{1-\ell}\ge3`$. If $`v\ge2`$ and $`E_2\ge e^{v-1}`$, it is at least $`3^\ell e^{v-1-c}=3^\ell e^{1-\ell}\ge3`$. This leaves $`c\le2`$.

- $`c=2`$, $`(\ell,v)=(2,2)`$: $`r\ge2`$, and (5.5) gives $`i\ge5r-2\ge1.7183(r+1)`$.
- $`c=2`$, $`(\ell,v)=(1,3)`$: (5.5) gives $`i\ge9r-3\ge1.7183(r+2)`$.
- $`c=1`$, $`(\ell,v)=(1,2)`$, $`b=3`$: $`D=L_2+3\ge4`$ and $`D_1\ge rD(D-1)/(D-2)`$. By (5.4), $`i\ge r(D-1)-2\ge3r-2`$, so $`E_2\ge1+\frac{3r-2}{r+1}\ge\frac32`$. With $`E_1\ge3`$ and $`E_3\ge e^{-1}`$ the product is at least $`\frac9{2e}>1.65`$.

So $`F\ge1`$, and (II) is proved for $`b\ge a`$. $`\square`$

## 6. Two centres on the same side $`\mathcal A`$: the case $`a>b`$

The notation is that of Section 5, now with $`a>b\ge2`$. Put

```math
K=L_2+a-1,\qquad N=D_1+K,\qquad M=a-1-b\ge0,\qquad N=D_1+D_2+M .
```

Since $`b\le a-1`$, $`D_2\le K`$. For $`1\le g\le a-1`$ let

```math
\hat y_g=\min\bigl(1,\min_{1\le f\le b}R_1(g,f)\bigr),\qquad y_g=\min\bigl(\hat y_g,\min_{1\le f\le b}R_2(g,f)\bigr),
```

where $`R_2`$ is used only for $`g\le a-2`$. For $`f=b`$ and $`f=1`$ one sees that $`R_c(g,f)\ge g/a`$, so $`y_g\ge g/a`$.

**Lemma 6.1.** *Every stage of $`\mathcal J`$ is of one of the following kinds.*

- **(X)** *A core of $`\mathcal B`$ or a leaf at $`c_1`$ is born, and $`c_1`$ is occupied. The rate is at least $`i_1/D_1`$ with $`i_1=w+r_1`$, and the $`i_1`$ are different.*
- **(Y)** *$`c_2`$ is occupied, and a core of $`\mathcal A`$ or a leaf at $`c_2`$ is born. The rate is at least $`(g+r_2)/K`$, and the numbers $`g+r_2`$ are different. If a leaf is born, the rate is also at least $`r_2/D_2`$.*
- **(G)** *$`c_2`$ is empty and a core of $`\mathcal A`$ is born. The numbers $`g\in\lbrace1,\dots,a-1\rbrace`$ are different, and the rate is at least $`\hat y_g`$.*

*Proof.* (X): if $`c_1`$ is empty, then so is $`c_2`$, and a birth in $`\mathcal B`$ has rate at least $`1`$ by Lemma 2.1. (Y): the rate is at least $`\frac ga+\frac{r_2}{D_2}`$, and $`a\le K`$, $`D_2\le K`$. (G): if $`c_1`$ is empty, then $`R_0(g,f)\ge R_1(g,f)`$ for $`g\le a-1`$, and for $`g=a`$ the rate is $`f\ge1`$. $`\square`$

Let $`x`$, $`y`$, $`\delta`$ be the numbers of stages of the kinds (X), (Y), (G), and $`s=y+\delta`$. The numbers $`g+r_2`$ in (Y) and $`g+L_2`$ in (G) are all different and at most $`K`$, so $`s\le K`$. By (2.1) with $`N_1=D_1`$, $`N_2=K`$, and since $`(y+1)\cdots(y+\delta)\le s^\delta`$, (II) follows from

```math
\prod_{(G)}\hat y_g\ \ge\ \pi\Bigl(\frac sK\Bigr)^\delta,\qquad\pi=\binom jx\Bigl(\frac{D_1}N\Bigr)^x\Bigl(\frac KN\Bigr)^s. \tag{6.1}
```

This is clear for $`\delta=0`$. Let $`\delta\ge1`$. If $`x=0`$, the right side of (6.1) is at most $`\bigl(1+\frac{D_1}K\bigr)^{-s}\frac sK\le\frac{s/K}{1+sD_1/K}\le\frac1{1+D_1}\le\frac14`$. If $`x\ge1`$, it is at most $`\beta(1,\delta)`$. Since $`\beta(1,\delta)>\frac1e`$, (6.1) follows from

- **(H2)** the product of any $`\delta`$ of the numbers $`\hat y_g`$ that can occur in (G) is at least $`\beta(1,\delta)`$.

### 6.1 The case $`b<a<2b`$

Here $`\hat y_1=\frac ba`$, $`\hat y_{a-1}=1-\frac1a`$, and all other $`\hat y_g`$ are $`1`$. Indeed, $`R_1(g,b)=gb/a`$, which is larger than $`1`$ for $`g\ge2`$, and $`R_1(g,1)=\frac{(b-1)(a-1-g)}b+\frac ga`$. For $`g=a-1`$ this is $`1-\frac1a`$. For $`g=1`$ it is $`\frac{(b-1)(a-2)}b+\frac1a`$, which is at least $`1`$ if $`a\ge4`$, and $`\frac56>\frac ba`$ if $`(a,b)=(3,2)`$. For $`2\le g\le a-2`$ we have $`a\ge4`$ and $`b\ge3`$, and $`R_1(g,1)`$ is linear in $`g`$; for $`g=a-2`$ it is $`2-\frac1b-\frac2a\ge1`$, and for $`g=2`$, $`a\ge5`$, it is at least $`\frac23\cdot2`$.

(H2) holds: $`\frac ba>\frac12=\beta(1,1)`$ and $`1-\frac1a\ge\frac23`$; and since $`b\ge\frac{a+1}2`$, $`\frac ba\bigl(1-\frac1a\bigr)\ge\frac{a^2-1}{2a^2}\ge\frac49=\beta(1,2)`$.

### 6.2 The case $`a\ge2b`$: three classes

Now $`M\ge b-1\ge1`$. Let $`z`$ stages of $`\mathcal J`$ be births of leaves at $`c_2`$, and $`t`$ births of cores of $`\mathcal A`$. By Lemma 6.1 the product of the rates is at least $`\frac{x!}{D_1^x}\cdot\frac{z!}{D_2^z}\cdot\prod y_g`$ with $`t`$ different $`g`$. In the version of (2.1) with the classes $`D_1`$, $`D_2`$, $`M`$, the trinomial probability is at most the probability of $`t`$ successes in $`j`$ trials, so at most $`\beta(1,t)`$ if $`t\ge1`$ and $`x+z\ge1`$. If $`x+z=0`$, (II) follows from $`y_g\ge g/a\ge g/N`$. So (II) follows from

- **(H3)** for $`1\le t\le a-1`$, the product of the $`t`$ smallest $`y_g`$, times $`M^t/t!`$, is at least $`\beta(1,t)`$.

**Lemma 6.2.** *(H3) holds for $`a\ge2b`$, except for $`(a,b)=(4,2),(5,2),(6,2),(6,3),(7,3),(8,4),(10,5)`$.*

*Proof.* For $`a\le19`$ this is a computation with rational numbers (Section 7). Let $`a\ge20`$. Then $`y_g=\min(1,gb/a)`$ for $`g\le a-3`$, $`y_{a-2}=1-\frac2a`$ and $`y_{a-1}=1-\frac1a`$. This follows from $`R_c(g,b)=gb/a`$ and from $`R_2(g,1)=\frac{(b-1)(a-2-g)}b+\frac ga`$, which is linear in $`g`$, at least $`1`$ for $`g=1`$ and $`g=a-3`$, and at most $`R_1(g,1)`$. Put

```math
P_t=\prod_{g=1}^t\min\Bigl(1,\frac{gb}a\Bigr)\frac Mg .
```

The quantity in (H3) is at least $`(1-\frac1a)(1-\frac2a)P_t\ge0.85P_t`$, so $`P_t\ge1`$ is sufficient. A factor with $`gb\le a`$ is $`bM/a`$. Since $`b(a-1-b)`$ is concave in $`b`$, $`bM/a`$ is smallest for $`b=2`$ or $`b=a/2`$, and it is at least $`1`$. A factor with $`gb>a`$ is $`M/g`$, which is at least $`1`$ for $`g\le M`$ and less than $`1`$ for $`g>M`$. So $`P_t\ge\min(1,P_{a-1})`$.

Let $`q`$ be the largest integer below $`a/b`$. Then $`\prod_{g\le q}\frac{gb}a\ge\frac{q!}{(q+1)^q}\ge e^{-q}\ge e^{-a/b}`$. With $`(a-1)!\le e\sqrt{a-1}\bigl(\frac{a-1}e\bigr)^{a-1}`$ we get

```math
\ln P_{a-1}\ge(a-1)\Bigl(1+\ln\Bigl(1-\frac b{a-1}\Bigr)\Bigr)-\frac ab-1-\frac12\ln(a-1).
```

The right side is concave in $`b`$, so for $`2\le b\le a/2`$ it is smallest at an end. For $`b=2`$ it is at least $`\frac a2-4.24-\frac12\ln(a-1)>0`$, because $`(a-1)\ln(1-\frac2{a-1})\ge-\frac{2(a-1)}{a-3}\ge-2.24`$. For $`b=\frac a2`$ it is at least $`(a-1)(1-\ln2)-\frac{a-1}{a-2}-3-\frac12\ln(a-1)`$, which is larger than $`0.29`$ for $`a=20`$ and increases with $`a`$. $`\square`$

### 6.3 The seven remaining pairs

A stage (G) with $`\hat y_g=1`$ has rate at least $`1`$, so it is not in $`\mathcal J`$. In both cases below only the $`g`$ with $`\hat y_g<1`$ have to be considered. (With further factors $`1`$ some of the inequalities would be false.)

**No stage (G) with $`g=1`$ in $`\mathcal J`$.** Then (H2) holds with the numbers $`\hat y_g`$, $`g\ge2`$ (computation).

**A stage (G) with $`g=1`$ in $`\mathcal J`$.** Then $`c_2`$ is the last core of $`\mathcal A`$ to be born, and only leaves at $`c_2`$ are born in (Y). We use the classes $`D_1`$, $`D_2`$, $`M`$ again, now with the $`\delta`$ stages (G) in the third class. Since $`M/N\le\mu_0:=\frac M{a+b+1}`$, the trinomial probability is at most

```math
\Sigma(\delta)=\sup_{n\ge0,\ \mu\le\mu_0}\binom{\delta+n}n\mu^\delta(1-\mu)^n .
```

For $`n\le\delta(1-\mu_0)/\mu_0`$ the supremum over $`\mu`$ is attained at $`\mu_0`$; for larger $`n`$ it is at most $`\beta(\delta,n)`$, which decreases in $`n`$. So $`\Sigma(\delta)`$ is bounded by the largest of finitely many rational numbers. By computation, $`\frac{M^\delta}{\delta!}\prod_{(G)}\hat y_g\ge\Sigma(\delta)`$ for all possible sets (G) with $`g=1`$, except for $`(a,b)=(4,2)`$ and $`\delta=2`$.

**The pair $`(4,2)`$ with $`\delta=2`$.** Here $`\hat y_1=\frac12`$, $`\hat y_2=1`$, $`\hat y_3=\frac34`$, so the product is $`\frac38`$. We show that the right side of (6.1) is at most $`\frac38`$. We have $`K\ge4`$, $`D_1\ge3`$ and $`2\le s\le K`$. For $`x=0`$ it is at most $`\frac14`$. For $`x\ge2`$, $`\pi\le\beta(2,2)=\frac38`$. For $`x=1`$, $`s=2`$ it is at most $`\frac49\cdot\frac14`$. Let $`x=1`$ and $`s\ge3`$, so $`\pi=(s+1)D_1K^s/(D_1+K)^{s+1}`$. If $`K\ge3s`$, the right side of (6.1) is at most $`\frac19`$. If $`K<3s`$, then $`\pi`$ decreases in $`D_1\ge3>K/s`$, and we may take $`D_1=3`$. With $`\eta=\frac{s+1}K\le\frac54`$ and $`\zeta=\frac sK\le1`$,

```math
\pi\zeta^2\le\frac{3\eta\zeta^2}{1+3\eta+\frac92\eta\zeta}\le\frac{15/4}{1+15/4+45/8}<0.362<\frac38 ,
```

since the middle term increases in $`\eta`$ and in $`\zeta`$. This completes the proof of Theorem 1.1. $`\square`$

## 7. The computations

### 7.1 Computations that are part of the proof

All of them compare rational numbers exactly (Python integers and `Fraction`).

| Program | Statement |
|---|---|
| `opposite_inequality.py` | (4.2): the values for $`t<t_0`$, the tail bounds $`\beta(m,t_0)\cdot2.7183`$ for $`t_0=83,15,11`$, and $`H(3)\le0.7`$ for $`m=2`$, $`t\le12`$ |
| `same_small.py` | Lemma 6.2 for $`2b\le a\le19`$, and the two computations in Section 6.3 for the seven pairs |

Section 5 also depends on the finite computations in the proof of [D, Theorem 1.1].

### 7.2 Tests

These are not part of the proof. They use exact rational arithmetic, except for a plausibility check with decimals in the last line of the output of `same_steps.py`. None found a violation.

| Program | What is tested | Range | Control |
|---|---|---|---|
| `scan.py` | (II) itself, for all orders and all $`j`$ | all $`K_{a,b}`$, $`a,b\ge2`$, with leaves at *any* vertices (at least one leaf), $`5\le n\le15`$: 3,351 graphs | with core degrees larger by one, or one leaf fewer in the numerator, graphs with a violation are found |
| `brute.py` | the values of `scan.py` against a list of all orders | $`n\le7`$, 18 graphs | |
| `one_centre.py` | the bounds and Lemma 3.2 in Section 3 | $`a,b,L\le8`$; $`\alpha\le10`$, $`D\le30`$ | changed bounds fail |
| `opposite_rates.py`, `opposite_inequality.py` | Lemmas 4.1 and 4.2 | $`a,b\le9`$; $`D_1,D_2\le26`$ | changed bounds fail |
| `opposite_orders.py` | the bound in Section 4 against the exact minimum over all orders | $`n\le13`$ | a bound larger by 5% exceeds the minimum |
| `same_steps.py` | Lemma 5.1, the bound in Section 5 against the exact minimum over all orders, (Y) in Lemma 6.1, the formula for $`y_g`$ and (H3) | $`n\le13`$ for the orders; $`a\le60`$ for (H3) | a bound larger by 25% exceeds the minimum |
| `same_table.py`, `same_local.py` | $`F\ge1`$, and the estimates in Section 5.2 | $`b\le5`$, and $`b\le8`$ | a changed estimate (5.4) fails |
| `same_conditions.py` | (H2) for $`b<a<2b`$ | $`a\le80`$ | |

The author's programs do not compare the bounds of Section 6 with exact values over all orders. In report ANS-525 an independent program checked (II) and all bounds for the kinds of stages in Sections 5 and 6 on the 80 graphs with both centres in $`\mathcal A`$ and $`n\le11`$, for all orders, in rational arithmetic.

## 8. Earlier work and open questions

The question is from [KT]; the earlier results on it, and the literature on related protocols, are described in [C, Section 11]. On 2026-12-24 we made two web searches, for colonization times of complete bipartite graphs with pendant leaves and for extremal graphs of the asynchronous push protocol, and read the titles and excerpts of the results. We did not find Theorem 1.1. The searches were not exhaustive, and we do not claim novelty.

**What remains open.** Statements (I) and (II) are open for general connected graphs. By [C, Proposition 3.2] it is enough to consider graphs without bridges to which pendant leaves are attached. For complete bipartite graphs with leaves at three or more vertices, (II) is checked here only for $`n\le15`$.

## 9. Provenance

- Claude: the proofs, the programs and this text.
- Codex, report ANS-521: the review of the notes with Sections 3 and 4. It found the results proved, repeated the finite computations of (4.2) with rational numbers, and confirmed the values of `scan.py` for $`5\le n\le15`$ with an independent program. Its only correction concerned the description of the precision of a program that is not used here.
- Codex, report ANS-525: the review of the note with Sections 5 and 6. It found the result proved, recomputed the finite comparisons of Sections 6.2 and 6.3 with independent programs, and asked for the explanation about the factors $`1`$ in Section 6.3.
- Codex, report ANS-528: the review of this English text. It found Theorem 1.1 and Corollary 1.2 proved, checked the seven exceptional pairs of Section 6.3 and the finite comparisons of (4.2) again with independent programs, and ran all programs again. It suggested the exception for `same_steps.py` that is now stated in Section 7.2.

## References

- [C] AMR-2026-024, *Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph*, version 4, 2026, [papers/colonization-times](../colonization-times/paper.md).
- [D] AMR-2026-038, *Colonization times: a product bound for complete graphs with pendant leaves*, 2026, [papers/colonization-complete-graphs-leaves](../colonization-complete-graphs-leaves/paper.md).
- [KT] L. Kopfová, J. Tkadlec, Colonization times in Moran process on graphs, *PLOS Computational Biology* 21(5) (2025), e1012868; arXiv:2410.09476.
