# Colonization times: core-by-core orders in balanced complete bipartite graphs with pendant leaves

2026-12-24 (version 2). Version 2 adds Appendix A on unequal sides, and references to it. Theorem 1.1, its proof and the programs for it are those of version 1.
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/colonization-balanced-bipartite-core-by-core/).
> **Status.** AMR-2026-043, a supplement to [AMR-2026-042](../colonization-complete-bipartite-leaves/paper.md). Written by Claude (an AI system of Anthropic), reviewed by Codex (an AI system of OpenAI; [ANS-538](../../reviews/ANS-538-codex-colon-kab8.md): proved; [ANS-541](../../reviews/ANS-541-codex-043.md), on the text of version 1: correct; for Appendix A see below). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.
>
> - *Reviewed:* the proof was written as a note in Japanese. Report ANS-538 found Theorem 1.1 proved, with no gap.
> - *Changes after ANS-538:* this English text was written from the note. The points raised in the report are included: the remark on unequal sides now names the estimates that fail there, not Lemma 3.1; the case $`q=0`$ is treated separately in the proof of Lemma 3.2(b); the proof of Lemma 3.4 says that the latest *time* is chosen; and `finite.py` now returns a nonzero exit status if a check fails. The example for unequal sides in Section 6 is taken from the report. The three examples for overlapping stars in Section 6 are new. In `finite.py` and `steps.py` only comments and this exit status were changed, and their outputs are the same as before.
> - *This English text, without Appendix A,* was reviewed in a second report, ANS-541. It found the text correct, asked for no correction, and reproduced the three new examples with an independent exact program. After that report only this status note, one paragraph in Section 7, one entry in Section 8 and the corresponding lines of the README were changed.
> - *Version 2* adds Appendix A. Its statements were reviewed as notes, in [ANS-550](../../reviews/ANS-550-codex-colon-kab14.md) and [ANS-557](../../reviews/ANS-557-codex-colon-propR.md), and found proved. A third report, [ANS-582](../../reviews/ANS-582-codex-043appendix.md), checked in the English text the arguments that the notes had left out, the third example, the program `unequal_examples.py` and the statements about what is open, and found them correct; it was not a full audit of the text of the appendix. After that report only this status note, the sentences about the reviews, the wording about the table in Section A.4, the sentences about the appendix in the abstract and in Sections 1, 6, 7 and 8, and the README were changed or added. These changes have not been reviewed.

## Abstract

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen, and if it is occupied, it occupies a uniformly random neighbour. In earlier reports we stated a product inequality (II) for the growth rates along every occupation order, which implies that the star with the same number of vertices takes the longest time to be filled. For complete bipartite graphs with pendant leaves it was proved when at most two vertices have leaves. Here all vertices of $`K_{s,s}`$, $`s\ge2`$, may have pendant leaves, in any numbers, but the orders are restricted: we prove the inequality in (II) for all *core-by-core* orders, in which all leaves at a vertex of $`K_{s,s}`$ are occupied before the next vertex of $`K_{s,s}`$. The proof uses finitely many inequalities that were checked with exact integer enclosures. **The theorem says nothing about other orders, so it does not prove (II), or a bound for the colonization time, for these graphs.** We give three exact examples that show one difficulty of the general case. An appendix treats $`K_{a,b}`$ with $`a\ne b`$. It proves parts of the argument, and shows by explicit orders that three ways to complete it fail. These orders are not counterexamples to (II), as far as they were tested, and for $`a\ne b`$ the inequality remains open even for core-by-core orders.

## 1. Result

Let $`G`$ be a connected graph with $`n`$ vertices and $`N=n-1`$. For a set $`S`$ of occupied vertices let $`A(S)=\sum_{v\in S}o_S(v)/d(v)`$, where $`o_S(v)`$ is the number of neighbours of $`v`$ outside $`S`$. In an *admissible order* $`v_1,\dots,v_n`$ each $`v_k`$ with $`k\ge2`$ has an earlier neighbour. The *rate* of stage $`k`$ is $`A_k=A(\lbrace v_1,\dots,v_k\rbrace)`$, $`1\le k\le N`$. We say that (II) *holds for an order* if

```math
\prod_{k\in\mathcal J}A_k\ge\frac{j!}{N^j}\qquad\text{for every set }\mathcal J\text{ of }j\text{ stages}. \tag{1.1}
```

Statement (II) of [C] for $`G`$ is that this is true for every admissible order. It implies $`T(G,v)\le n(n-1)H_{n-1}`$ for the mean colonization time from any vertex $`v`$ [C, Lemma 2.2].

Let $`G`$ be $`K_{s,s}`$ with pendant leaves. The $`2s`$ vertices of $`K_{s,s}`$ are called *cores*; a core together with its leaves is called a *star*. A *core-by-core order* is an admissible order in which, whenever a core has been occupied, all its leaves are occupied before the next core. An order may also start with a leaf, followed by its core and the other leaves of this core. Exchanging the first two vertices then changes no rate, so we assume that the order starts with a core.

**Theorem 1.1.** *Let $`s\ge2`$, and let $`G`$ be $`K_{s,s}`$ with any numbers of pendant leaves, possibly zero, at its vertices. Then (1.1) holds for every core-by-core order of $`G`$.*

**What is not covered.**

- *All orders.* In general several stars can be filled at the same time. For such orders nothing is proved here. So Theorem 1.1 implies neither (II) nor the bound for the colonization time for these graphs. If at most two cores have leaves, both are proved in [B].
- *Unequal sides.* For $`K_{a,b}`$ with $`a\ne b`$ the estimates used in Lemma 3.2 fail; see Section 6 and Appendix A. For these graphs the statement of the theorem is open.
- *The table inequality.* For $`K_{a,b}`$, $`a\le b`$, with $`L`$ leaves in total and $`D=b+L`$, our computations suggest a stronger statement: the product of the $`j`$ smallest rates is at least the product of the $`j`$ smallest of the $`N`$ numbers $`i/D`$ $`(1\le i\le D)`$ and $`\min(a-1,2g)/a`$ $`(1\le g\le a-1)`$. It is called (P) in our notes and in ANS-538. It is not proved here, not even for core-by-core orders.

## 2. Notation and three functions

Fix a core-by-core order. Number the cores $`1,\dots,m`$, $`m=2s`$, in the order in which they are occupied. Core $`k`$ has $`l_k`$ leaves and degree $`d_k=s+l_k`$. Let $`c_k`$ and $`g_k`$ be the numbers of cores after $`k`$ on the *opposite* side and on the *same* side as $`k`$, and let $`q_k`$ be the number of cores before $`k`$ on the opposite side. So $`c_k+q_k=s`$. Let $`\rho_k`$ be the rate when the cores $`1,\dots,k`$ and all their leaves are occupied. A full star contributes only through empty cores, so

```math
\rho_k=c_k\sum_{\substack{i\le k\\ \text{same side as }k}}\frac1{d_i}+g_k\sum_{\substack{i<{}k\\ \text{opposite side}}}\frac1{d_i}. \tag{2.1}
```

Put $`\kappa_k=d_k\rho_k`$. While the leaves at $`k`$ are being occupied, the rates are $`(r+\kappa_k)/d_k`$ with $`r=l_k,\dots,1`$ empty leaves. The next core is occupied at the rate $`\rho_k`$, which is the same expression for $`r=0`$. For the last core $`\rho_m=0`$, and there is no such stage. These are all $`N=\sum_kl_k+2s-1`$ stages.

Fix $`1\le j\le N`$ and put $`x=j/N`$, $`w=xs`$, $`y_k=xd_k=w+xl_k`$. Then $`0<x\le1`$, $`y_k\ge w`$ and

```math
j=xN=\sum_k(y_k-w)+2w-x. \tag{2.2}
```

Let $`\ln^+t=\max(0,\ln t)`$, and let $`C=\sum\ln^+(x/A)`$, where $`A`$ runs over the rates of all $`N`$ stages. If

```math
C\le j\ln j-\ln j!, \tag{2.3}
```

then (1.1) holds for all sets $`\mathcal J`$ of $`j`$ stages, because $`\sum_{k\in\mathcal J}\ln(x/A_k)\le C`$ and $`x^j\,j!/j^j=j!/N^j`$. So it is enough to prove (2.3). We have

```math
C=\sum_{k<{}m}\mathrm{cost}_k+L_m,\qquad \mathrm{cost}_k=\sum_{r=0}^{l_k}\ln^+\frac{y_k}{r+\kappa_k},\qquad L_m=\sum_{r=1}^{l_m}\ln^+\frac{y_m}r .
```

**The functions $`G`$, $`P`$, $`E`$.** For $`y>0`$ and an integer $`i\ge0`$ let

```math
G(y)=\sum_{r\ge1}\ln^+\frac yr=\max_{n\ge0}\ln\frac{y^n}{n!},\qquad G_i(y)=\sum_{r=1}^i\ln^+\frac yr .
```

$`G`$ does not decrease, and $`G(j)=j\ln j-\ln j!`$ for integers $`j\ge1`$. Let $`P`$ be the function on $`[0,\infty)`$ that is linear between consecutive integers and equal to $`G`$ at the integers, with $`P(0)=0`$. Its slope on $`(n,n+1)`$ is $`\sigma_n=n\ln(1+\frac1n)`$, with $`\sigma_0=0`$. These slopes increase, $`\sigma_1=\ln2`$, and $`\sigma_n\ge1-\frac1{2n}`$ for $`n\ge1`$. So $`P`$ is convex and does not decrease. Between integers $`G`$ is concave, so $`E:=G-P\ge0`$. On $`(0,1]`$ all three functions are $`0`$.

**Lemma 2.1.** *For $`y\ge1`$ we have $`E(y)\le\frac1{8y}`$ and $`E(y)<0.06`$.*

*Proof.* Let $`y=n+t`$ with $`0\le t<1`$. For $`n\le3`$ this is a computation (Section 7). Let $`n\ge4`$. Then $`E=n\ln(1+\frac tn)-t\sigma_n`$. From $`\ln(1+v)\le v-\frac{v^2}2+\frac{v^3}3`$ and $`\sigma_n\ge1-\frac1{2n}+\frac1{3n^2}-\frac1{4n^3}`$ we get

```math
yE\le\Bigl(1+\frac tn\Bigr)\Bigl[\frac{t(1-t)}2-\frac{t(1-t^2)}{3n}+\frac t{4n^2}\Bigr].
```

After expansion the term with $`\frac1n`$ is $`t(1-t)(\frac t6-\frac13)\le-\frac{t(1-t)}6`$, the term with $`\frac1{n^2}`$ is at most $`\frac t4`$, and the term with $`\frac1{n^3}`$ is $`\frac{t^2}4`$. So with $`A=\frac12-\frac1{6n}`$, $`B=\frac1{4n^2}`$ and $`D=\frac1{4n^3}`$

```math
yE\le At(1-t)+Bt+Dt^2\le\frac{(A+B)^2}{4(A-D)} .
```

With $`\alpha=\frac1{6n}`$ the right side is at most $`\frac18`$ if and only if $`(\alpha-B)^2\le\frac\alpha2-B-\frac D2`$. Since $`0\le\alpha-B\le\alpha`$, this follows from $`\frac1{12}\ge\frac1{4n}+\frac1{8n^2}+\frac1{36n}`$, whose right side is less than $`0.078`$ for $`n\ge4`$. Finally $`\frac1{8y}\le\frac1{32}<0.06`$. $`\square`$

## 3. Payments between cores

Let $`\lambda=\max(1,w)`$, and let $`z`$ be the last core on the side that does not contain $`m`$. Then $`c_z\ge1`$, and $`g_k\ge1`$ for every core $`k\ne z,m`$.

**The payments.** Let $`k\ne z,m`$ be a core with $`\rho_k<x`$, that is, $`\kappa_k<y_k`$. Every core $`i<k`$ on the opposite side pays to $`k`$ the amount

```math
\ln^+\frac{y_i}{g_k\lambda}.
```

There are no other payments. Let $`R_k`$ be the sum that $`k`$ receives and $`p_k`$ the sum that $`k`$ pays, and let $`\mathrm{net}_k=\mathrm{cost}_k+p_k-R_k`$. The core $`z`$ receives nothing, and $`m`$ neither pays nor receives. The payments cancel, so

```math
C=\sum_{k<{}m}\mathrm{net}_k+L_m. \tag{3.1}
```

*What $`i`$ pays.* The cores $`k`$ that receive from $`i`$ are after $`i`$, on the opposite side, and not the last one there. Their numbers $`g_k`$ are different elements of $`\lbrace1,\dots,c_i-1\rbrace`$. So

```math
p_i\le G_{c_i-1}(y_i/\lambda),\qquad\text{and }p_i=0\text{ if }c_i=0. \tag{3.2}
```

*What $`k`$ receives.* Let $`q=q_k\ge1`$, and for the cores $`i<k`$ on the opposite side let $`\theta_i=g_ky_k/y_i`$ and $`\tau=\sum_i\theta_i`$. By (2.1), $`\kappa_k\ge c_k+\tau`$. The payment of $`i`$ is $`\ln^+(y_k/(\lambda\theta_i))`$, a convex function of $`\theta_i>0`$. So by Jensen's inequality

```math
R_k\ge q\ln^+\frac{q\,y_k}{\lambda\tau}. \tag{3.3}
```

If $`q_k=0`$, then $`R_k=0`$, and we put $`\tau=0`$.

**Lemma 3.1.** *Let $`c,q\ge0`$ be integers with $`c+q=s`$, let $`0<w\le s`$, and let $`\tau>0`$ if $`q\ge1`$, $`\tau=0`$ if $`q=0`$. Then*

```math
\sum_{r\ge0}\ln^+\frac w{r+c+\tau}\le q\ln^+\frac q\tau ,
```

*where the right side is $`0`$ if $`q=0`$.*

*Proof.* The left side does not decrease in $`w`$, so let $`w=s=c+q`$. The number of integers $`r\ge0`$ with $`r+c+\tau<s`$ is $`0`$ if $`\tau\ge q`$, and in particular if $`q=0`$. If $`\tau<q`$, it is $`\lceil q-\tau\rceil\le q`$, and every such term is at most $`\ln\frac{c+q}{c+\tau}\le\ln\frac q\tau`$. $`\square`$

**Lemma 3.2.** *Let $`k\ne z,m`$, $`c=c_k`$ and $`y=y_k`$.*

- *(a) If $`\rho_k\ge x`$ and $`k`$ makes no positive payment, then $`\mathrm{net}_k\le0`$.*
- *(b) If $`c\ge1`$, then $`\mathrm{net}_k\le G(y)-G(w)`$.*
- *(c) If $`c=0`$, then $`\mathrm{net}_k\le P(y)-P(w)`$.*

*Proof.* (a) If $`\rho_k\ge x`$, then $`\kappa_k\ge y_k`$ and $`\mathrm{cost}_k=0`$.

(b) We use the following fact. For $`0<e\le f`$ the function $`\zeta\mapsto\ln^+(\zeta/e)-\ln^+(\zeta/f)`$ does not decrease: it is $`0`$ up to $`e`$, then $`\ln(\zeta/e)`$ up to $`f`$, and then constant.

*Case $`w\le1`$.* Then $`\lambda=1`$ and $`G(w)=0`$. Since $`\kappa_k\ge c`$ by (2.1), $`\mathrm{cost}_k\le\sum_{r\ge c}\ln^+(y/r)`$. With (3.2), $`\mathrm{net}_k\le\sum_{r\ge c}\ln^+(y/r)+G_{c-1}(y)=G(y)`$.

*Case $`w>1`$.* Then $`\lambda=w`$. Put $`\zeta=y/w\ge1`$. First let $`\rho_k<x`$. By (3.2) and (3.3), and since $`\kappa_k\ge c+\tau`$, it is enough to show

```math
\sum_{r\ge0}\Bigl[\ln^+\frac{w\zeta}{r+c}-\ln^+\frac{w\zeta}{r+c+\tau}\Bigr]+\bigl[G_{c-1}(w\zeta)-G_{c-1}(\zeta)\bigr]+q\ln^+\frac{q\zeta}\tau\ \ge\ G(w), \tag{3.4}
```

where the last term on the left is replaced by $`0`$ if $`q=0`$. For fixed $`w`$, $`c`$, $`\tau`$ each of the three terms does not decrease in $`\zeta`$, by the fact above; for the second term note that $`\ln^+(w\zeta/r)-\ln^+(\zeta/r)`$ has the form in the fact with $`e=r/w`$ and $`f=r`$. So we may take $`\zeta=1`$. There $`G_{c-1}(1)=0`$, and the first and the second term together are $`G(w)-\sum_{r\ge0}\ln^+\frac w{r+c+\tau}`$. So (3.4) is Lemma 3.1.

Now let $`\rho_k\ge x`$. Then $`\mathrm{cost}_k=R_k=0`$, and we need $`G(y)-G_{c-1}(y/w)\ge G(w)`$. The left side is $`[G_{c-1}(w\zeta)-G_{c-1}(\zeta)]+\sum_{r\ge c}\ln^+(w\zeta/r)`$, which does not decrease in $`\zeta`$ and is $`G(w)`$ for $`\zeta=1`$.

(c) Now $`q=s`$, $`k`$ pays nothing, and $`\kappa_k=\tau>0`$ by (2.1). If $`\rho_k\ge x`$, then $`\mathrm{net}_k=0\le P(y)-P(w)`$. Let $`\rho_k<x`$, so $`\tau<y`$.

*Case $`w\le1`$.* By (3.3) with $`\lambda=1`$

```math
\mathrm{net}_k\le\ln\frac y\tau+G(y)-s\ln\frac{sy}\tau\le G(y)-s\ln s .
```

Here $`s\ln s\ge2\ln2>0.06`$. If $`y\ge1`$, the right side is less than $`P(y)`$ by Lemma 2.1. If $`y<1`$, it is negative. In both cases $`P(w)=0`$ gives the claim.

*Case $`w>1`$.* Then

```math
\mathrm{net}_k\le f(y):=\sum_{r\ge0}\ln^+\frac y{r+\tau}-s\ln^+\frac{sy}{w\tau}.
```

We keep $`\tau`$ and $`w`$ fixed and let $`y`$ vary. Let $`n=\lfloor y\rfloor\ge1`$, so $`y\le2n`$. All functions are continuous and piecewise smooth, so it is enough to compare slopes.

- *Let $`\tau<w`$.* Then $`f(w)\le0`$ by Lemma 3.1 with $`c=0`$. For $`y\ge w`$ we have $`sy/(w\tau)>1`$, and the slope of $`f`$ is $`(\lceil y-\tau\rceil-s)/y\le(y+1-s)/y\le1-\frac1y\le1-\frac1{2n}\le\sigma_n`$. So $`f(y)\le P(y)-P(w)`$.
- *Let $`w\le\tau<y`$.* Since $`s\ge w`$,

```math
f(y)\le\sum_{r\ge1}\ln^+\frac y{r+\tau}-(s-1)\ln\frac y\tau\le\int_\tau^y\ln\frac yt\,dt-\ln\frac y\tau=y-\tau-(\tau+1)\ln\frac y\tau .
```

The right side is $`0`$ at $`y=\tau`$, and its slope is $`1-\frac{\tau+1}y\le1-\frac2y\le\sigma_n`$. So $`f(y)\le P(y)-P(\tau)\le P(y)-P(w)`$. $`\square`$

**Lemma 3.3.** $`\mathrm{net}_z\le G_{l_z+1}(y_z)`$.

*Proof.* Let $`h=c_z\ge1`$, $`y=y_z`$, $`l=l_z`$. The core $`z`$ receives nothing, and $`\kappa_z\ge h`$. So by (3.2)

```math
\mathrm{net}_z\le\sum_{r=h}^{h+l}\ln^+\frac yr+\sum_{r=1}^{h-1}\ln^+\frac y{\lambda r}.
```

*Case $`w\le1`$.* The right side is $`G_{h+l}(y)`$, and $`y=w+xl\le1+l`$. So its terms with $`r>l+1`$ are $`0`$.

*Case $`w>1`$.* We have $`\sum_{r=1}^{l+1}-\sum_{r=h}^{h+l}=\sum_{r=1}^{h-1}-\sum_{r=l+2}^{l+h}`$ for sums of the same terms. So it is enough to show for $`1\le r\le h-1`$ that

```math
\ln^+\frac y{wr}+\ln^+\frac y{l+1+r}\le\ln^+\frac yr .
```

If at most one term on the left is positive, this is clear. If both are, it says $`y\le w(l+1+r)`$, which is true since $`y=w(1+l/s)`$. $`\square`$

**Lemma 3.4.** *For one side, let $`I`$ be the set of the cores $`k\ne m`$ on this side for which $`c_k\ge1`$ and $`\rho_k<x`$, or which make a positive payment. Then $`\sum_{k\in I}1/y_k<1`$.*

*Proof.* We give each $`k\in I`$ a *time*. If $`c_k\ge1`$ and $`\rho_k<x`$, let the time be $`k`$. By (2.1)

```math
x>\rho_k\ge c_k\sum_i\frac1{d_i}\ge\sum_i\frac1{d_i}
```

where $`i`$ runs over all cores of this side up to $`k`$. If $`k`$ makes a positive payment, let the time be $`k'`$, where $`k'`$ is one of the cores that receive it. Then $`x>\rho_{k'}\ge g_{k'}\sum_i1/d_i\ge\sum_i1/d_i`$, where $`i`$ runs over all cores of this side before $`k'`$. In both cases $`\sum_i1/y_i<1`$. If both conditions hold for $`k`$, choose either time. Now take the latest of the times of all $`k\in I`$ (not the time of the latest core in $`I`$). At this time all cores in $`I`$ are occupied, so $`\sum_{k\in I}1/y_k`$ is at most the sum for this time. $`\square`$

By Lemma 2.1, the sum of $`E(y_k)`$ over the $`k\in I`$ on one side is less than $`\frac18`$; note that $`E(y)=0`$ for $`y\le1`$.

## 4. The sum

Let $`I`$ now be the union of the two sets in Lemma 3.4, let $`I_0=I\setminus\lbrace z\rbrace`$, and let $`T`$ be the set of the cores $`k\ne z,m`$ with $`c_k=0`$. A core of $`T`$ pays nothing, so $`I_0`$ and $`T`$ are disjoint. If $`z\notin I`$, then $`\mathrm{net}_z\le0`$. By (3.1) and Lemma 3.2

```math
C\le\sum_{k\in I_0}[G(y_k)-G(w)]+\sum_{k\in T}[P(y_k)-P(w)]+\mathrm{net}_z+L_m. \tag{4.1}
```

We use two inequalities that are proved in Section 5.

- **(A)** If $`w>1`$, then $`\mathrm{net}_z+L_m\le P(X_0)-\delta`$ with $`X_0=y_z+y_m-x`$, and $`\delta=\frac14`$ for $`s\ge3`$, $`\delta=\frac3{25}`$ for $`s=2`$. This also holds with $`0`$ in place of $`\mathrm{net}_z`$.
- **(B)** If $`u,v\ge1`$, then $`G(u)+G(v)+\frac18\bigl(2-\frac1u\bigr)\le P(u+v-\frac12)`$.

**The case $`w>1`$.** By Lemma 2.1, $`G(y)-G(w)\le P(y)-P(w)+E(y)`$. The sum of $`E(y_k)`$ over $`I_0`$ is less than $`\frac14`$. For $`s=2`$ there are only two cores other than $`z`$ and $`m`$, so then it is less than $`2\cdot0.06=\frac3{25}`$. With (A)

```math
C\le P(X_0)+\sum_{k\in I_0\cup T}[P(y_k)-P(w)].
```

Since $`y_z,y_m\ge w`$ we have $`X_0\ge2w-x\ge w`$. By convexity, $`P(X+u)-P(X)\ge P(w+u)-P(w)`$ for $`X\ge w`$ and $`u\ge0`$. We add the numbers $`u=y_k-w`$ for all $`k\ne z,m`$ one after the other. By (2.2) the last argument is $`j`$, so $`C\le P(j)=G(j)`$.

**The case $`w\le1`$.** Now $`G(w)=P(w)=0`$ and $`x=w/s\le\frac12`$. A core $`k`$ contributes at most $`G(y_k)`$ to $`C`$ if $`k\in I`$ (for $`z`$ by Lemma 3.3) or $`k=m`$, and at most $`P(y_k)`$ if $`k\in T`$; the others contribute at most $`0`$. Let $`Q`$ be the set of the cores in $`I\cup T\cup\lbrace m\rbrace`$ with $`y_k>1`$. Only these can have a positive contribution.

If $`Q`$ is empty, then $`C\le0`$. If $`Q=\lbrace k\rbrace`$, then $`j\ge y_k+w-x\ge y_k`$ by (2.2), and $`C\le G(y_k)\le G(j)`$. Let $`|Q|\ge2`$. By (2.2)

```math
j\ge\sum_{k\in Q}y_k-(|Q|-2)w-x\ge\sum_{k\in Q}y_k-(|Q|-2)-\tfrac12 .
```

We choose two cores $`u,v\in Q`$:

- If $`m\in Q`$ and $`I\cap Q\ne\emptyset`$, let $`u\in I\cap Q`$ and $`v=m`$. By Lemmas 2.1 and 3.4 the sum of $`E`$ over the rest of $`I\cap Q`$ is at most $`\frac18(2-\frac1{y_u})`$.
- If $`m\in Q`$ and $`I\cap Q=\emptyset`$, let $`v=m`$ and $`u\in T`$. The rest is in $`T`$.
- If $`m\notin Q`$, choose $`u,v`$ in $`I\cap Q`$ if possible. Then the sum of $`E`$ over the rest of $`I\cap Q`$ is at most $`\frac18(2-\frac1{y_u}-\frac1{y_v})`$. If $`I\cap Q`$ has at most one element, choose it, and choose the others in $`T`$. Then the rest is in $`T`$.

In all cases (B) gives $`C\le P(y_u+y_v-\frac12)+\sum P(y_k)`$, where the sum is over the rest of $`Q`$. For $`X,y\ge1`$ we have $`P(X)+P(y)\le P(X+y-1)`$, by convexity and $`P(1)=0`$. So

```math
C\le P\Bigl(\sum_{k\in Q}y_k-\tfrac12-(|Q|-2)\Bigr)\le P(j)=G(j).
```

This proves (2.3) and Theorem 1.1, apart from (A) and (B). $`\square`$

## 5. Proof of (A) and (B)

For integers $`n_1,n_2\ge1`$ and $`M=n_1+n_2`$ let

```math
\gamma(n_1,n_2)=-\ln\Bigl[\binom M{n_1}\frac{n_1^{n_1}n_2^{n_2}}{M^M}\Bigr].
```

It increases in both variables, since $`(1+\frac1{n_1})^{n_1}<(1+\frac1M)^M`$. Let $`y_1,y_2\ge1`$, $`n_i=\lfloor y_i\rfloor`$ and $`Y=y_1+y_2\ge M`$. By the weighted inequality of the arithmetic and the geometric mean, $`y_1^{n_1}y_2^{n_2}\le Y^Mn_1^{n_1}n_2^{n_2}/M^M`$, so $`G(y_1)+G(y_2)\le\ln(Y^M/M!)-\gamma(n_1,n_2)`$. For $`0<\varepsilon<1`$ we have $`Y-\varepsilon\ge1`$ and

```math
P(Y-\varepsilon)\ge G(Y-\varepsilon)-\frac1{8(Y-\varepsilon)}\ge\ln\frac{(Y-\varepsilon)^M}{M!}-\frac1{8(Y-\varepsilon)},\qquad
M\ln\frac Y{Y-\varepsilon}\le\frac{Y\varepsilon}{Y-\varepsilon}=\varepsilon+\frac{\varepsilon^2}{Y-\varepsilon}.
```

Together,

```math
P(Y-\varepsilon)-G(y_1)-G(y_2)\ge\gamma(n_1,n_2)-\varepsilon-\frac{\varepsilon^2+\frac18}{Y-\varepsilon}. \tag{5.1}
```

**Proof of (B).** Take $`\varepsilon=\frac12`$. It is enough that the right side of (5.1) is at least $`\frac14`$.

- $`M\ge5`$: $`\gamma\ge\min(\gamma(1,4),\gamma(2,2))>0.89`$, and $`\frac34+\frac{0.375}{4.5}<0.834`$ is needed.
- $`M=4`$: $`\gamma\ge\gamma(1,3)>0.862`$, and $`\frac34+\frac{0.375}{3.5}<0.858`$ is needed.
- $`M=2,3`$: computation B2 of Section 7. $`\square`$

**Proof of (A).** Put $`a=l_z+1\ge1`$ and $`b=l_m\ge0`$. By Lemma 3.3, $`\mathrm{net}_z\le G_a(y_z)`$, and $`L_m=G_b(y_m)`$. Here $`y_z=x(s+a-1)`$ and $`y_m=x(s+b)`$ are at least $`w>1`$. The upper bounds are nonnegative, so the last sentence of (A) is also covered.

1. *$`b=0`$.* Then $`L_m=0`$ and $`X_0=y_z+w(1-\frac1s)`$. The slope of $`P`$ is at least $`\ln2`$ on $`(1,\infty)`$. So $`P(X_0)-G(y_z)\ge w(1-\frac1s)\ln2-0.06`$, which is more than $`0.40`$ for $`s\ge3`$ and more than $`0.28`$ for $`s=2`$.
2. *$`b\ge1`$, $`s\ge3`$, $`x\le\frac25`$.* Since $`X_0\ge Y-\frac25`$ with $`y_1=y_z`$, $`y_2=y_m`$, we use (5.1) with $`\varepsilon=\frac25`$. For $`M\ge4`$, $`\gamma>0.862`$, and $`0.65+\frac{0.285}{3.6}<0.73`$ is needed. For $`M=3`$, $`\gamma(1,2)>0.81`$, and $`0.65+\frac{0.285}{2.6}<0.76`$ is needed. For $`M=2`$ see computation B3.
3. *$`b\ge1`$, $`s\ge3`$, $`x>\frac25`$, $`w\ge4`$.* This includes all $`s\ge10`$ with $`x>\frac25`$. Let $`H(y_1,y_2,x)=P(y_1+y_2-x)-P(y_1)-P(y_2)`$. By convexity $`H`$ does not decrease in $`y_1`$ and $`y_2`$ if both are at least $`x`$, and it does not increase in $`x`$. So $`H\ge H(4,4,1)=P(7)-2P(4)`$. By Lemma 2.1, $`E(y_z)+E(y_m)\le\frac1{16}`$. Computation H4 gives $`P(7)-2P(4)-\frac1{16}\ge\frac14`$.
4. *The rest.* Either $`3\le s\le9`$ and $`\frac25<x\le\min(1,\frac4s)`$, or $`s=2`$ and $`\frac12<x\le1`$. Computation B4: the interval for $`x`$ is cut into 160 parts. For $`a,b\le15`$ the inequality is checked directly on each part. If $`a\ge16`$ or $`b\ge16`$, it is checked with $`H`$ and Lemma 2.1, where $`a`$ and $`b`$ are replaced by $`\min(a,16)`$ and $`\min(b,16)`$. This is allowed by the monotonicity of $`H`$. $`\square`$

## 6. Where the proof stops

**Unequal sides.** The following exact example is from ANS-538. In $`K_{2,3}`$ without leaves take the order $`A_1,B_1,A_2,B_2,B_3`$ and $`j=3`$. Then $`N=4`$ and $`x=\frac34`$. With the degree of the side in place of $`s`$, the natural choice is $`w_A=3x=\frac94`$ and $`w_B=2x=\frac32`$, with $`\lambda=\max(1,w)`$ for the side of the core that receives. When $`B_2`$ is full, the rate is $`\frac23<x`$, and $`g_{B_2}=1`$. So $`A_1`$ pays $`\ln(\frac94/\frac32)=\ln\frac32`$. It has no cost and receives nothing, so $`\mathrm{net}_{A_1}=\ln\frac32>0`$, while Lemma 3.2(b) would give $`G(\frac94)-G(\frac94)=0`$. So the distribution of the costs fails. This does not contradict (II) for $`K_{2,3}`$, which has diameter two. Lemma 3.1 is an inequality for numbers and is not affected. Appendix A uses other payments and shows how far they lead.

**Overlapping stars.** A way to all orders could be to show that the largest value of $`C`$ is attained by an order of a simple form. We tried the following form. The order is core by core until, for the first time, a core is occupied while some star, say $`p`$, has an occupied core and an empty leaf. After this only one thing is required: a star with at least one leaf, other than $`p`$, is not completed while some core is empty. So stars are filled side by side only near the end, apart from $`p`$. All core-by-core orders have this form.

**This is not enough.** In the table, $`C`$ is compared for fixed $`j`$ in rational arithmetic (`overlap.py`). The ratio is $`e^{C_1-C_2}`$, where $`C_1`$ is the maximum of $`C`$ over all admissible orders and $`C_2`$ the maximum over the orders of this form.

| Leaves on the two sides | $`N`$ | $`j`$ | ratio |
|---|---|---|---|
| $`(2,2)`$ and $`(2,40)`$ | 49 | 49 | $`16339475243952/15395353758125\approx1.0613`$ |
| $`(3,3)`$ and $`(3,40)`$ | 52 | 38 | $`323921997/293827456\approx1.1024`$ |
| $`(0,6,6)`$ and $`(0,0,30)`$ | 47 | 44 | $`116602373459/115938682748\approx1.0057`$ |

In the orders found for the maximum $`C_1`$, the star with the most leaves starts first and keeps one empty leaf, other stars are started and completed, and this leaf is occupied after all other vertices. In particular, core-by-core orders do not always give the largest $`C`$, so Theorem 1.1 does not imply (II). The examples are not counterexamples to (II): in all three, $`C_1<G(j)`$, so (1.1) holds for every order and this $`j`$.

## 7. The computations

The programs for Appendix A are described in Section A.6. No statement outside the appendix uses them.

**Part of the proof.** `finite.py` checks the inequalities in the table. Every logarithm is enclosed between two integer multiples of $`2^{-70}`$. All other operations are exact or rounded outwards, and no decision about an inequality uses floating point. The margins are rounded down.

| Name in the output | Statement | Margin |
|---|---|---|
| E | Lemma 2.1 for $`1\le y\le4`$, on 12,288 intervals | |
| B2 | (B) for $`1\le y_1,y_2<3`$, not both $`\ge2`$ | $`0.068`$ |
| B3 | $`P(y_1+y_2-\frac25)-G(y_1)-G(y_2)\ge\frac14`$ for $`1\le y_1,y_2<2`$ | $`0.052`$ |
| H4 | $`P(7)-2P(4)-\frac1{16}\ge\frac14`$ | $`0.049`$ |
| B4 | (A) in the range of step 4, for all $`a,b\ge1`$ | $`0.088`$ for $`s=2`$; $`0.096`$ for $`s=3`$; $`0.216`$ or more for $`4\le s\le9`$ |

With larger requirements (`finite.py 1`) the checks E, B2, B3, H4, and B4 for $`s=2,3,4`$ fail, as they should. B4 for $`5\le s\le9`$ still passes, because its margins are larger than the change.

**Not part of the proof.** `steps.py` is an attempt to break the proof. It takes 1,500 random core-by-core orders for $`s\in\lbrace2,3,4,5,7\rbrace`$ and at most 16 values of $`j`$ for each, and tests with floating point numbers (tolerance $`10^{-9}`$) the bound (3.2), Lemmas 3.2 to 3.4, (A), (3.1), and the final inequality. It found no violation. There are three controls, with 300 orders each. If $`\lambda`$ is replaced by $`1`$, Lemma 3.2(b) fails 2,276 times. If $`g_k`$ is replaced by $`1`$ in the payments, it fails 550 times. For unequal sides it fails 806 times. The final inequality $`C\le P(j)`$ did not fail in any control, so these controls show nothing about the power of the test for this inequality. The tests of Lemma 3.2(a) and (c), Lemma 3.4, (A) and (3.1) also did not fail in any control. `overlap.py` computes the examples of Section 6, and a small graph for which the two maxima are equal.

**Computations of the reviewer.** Report ANS-538 ran `finite.py` again with the same output, and repeated all its checks with an independent enclosure of the logarithm. With a separate program that computes rates directly from the definition of $`A(S)`$ it checked (1.1) in exact arithmetic for all 2,650 core-by-core orders of the graphs with $`n\le10`$ (up to exchanging the sides) and all $`j`$, together with Lemma 3.2(b) and Lemma 3.4. There were no failures. Report ANS-541 ran `finite.py`, `steps.py` and `overlap.py` with their controls again with the same output, and computed the three ratios of Section 6 with an independent exact program.

## 8. Provenance and earlier work

- Claude: the theorem, the proof, the programs, the examples for overlapping stars, and this text.
- Codex, report ANS-538: the review of the note in Japanese. It judged every step correct and Theorem 1.1 proved, in exactly the scope of Section 1. Its only correction was that the note named the wrong lemma for the failure with unequal sides. It also supplied the example for $`K_{2,3}`$.
- Codex, report ANS-541: the review of the English text of version 1, including Section 6. It found no error.
- Claude: Appendix A with its programs, except as stated next.
- Codex, reports [ANS-550](../../reviews/ANS-550-codex-colon-kab14.md) and [ANS-557](../../reviews/ANS-557-codex-colon-propR.md): the reviews of the notes on unequal sides. They found Propositions A.1 and A.3 and Lemma A.2 proved, and confirmed the examples of the table in Section A.3 with their own programs. ANS-550 proposed to use one common budget for the deficits before and after $`z`$, which is (A.8), and corrected a remark of the note that is not in this text. ANS-557 supplied the example against the use of $`P(y_z)`$ at the end of Section A.3.
- Codex, report [ANS-582](../../reviews/ANS-582-codex-043appendix.md): the confirmation review of Appendix A, in the scope given at the top. It asked for no correction of the mathematics. It ran the programs of the appendix again with the same output, computed the four margins of Section A.3 once more with its own program, and proposed the wording about its rerun in Section A.4.

The question which graph is slowest is from [KT]. For earlier results see [C, Section 11] and [B, Section 8]. We made no separate search of the literature for Theorem 1.1, and we do not claim novelty.

**Open.** For $`K_{a,b}`$ with leaves at three or more vertices, (II) is open, also for $`a=b`$. For $`n\le15`$ it was checked in [B]. For $`a\ne b`$ it is open even for core-by-core orders; see Appendix A.

## Appendix A. Unequal sides: partial results and obstructions

**This appendix does not prove (II) for $`K_{a,b}`$ with $`a\ne b`$, not even for core-by-core orders, and it contains no counterexample to (II).** It records which parts of the proof of Theorem 1.1 survive for unequal sides, and three natural ways to complete it that fail. Everything here is about core-by-core orders. The notes with Propositions A.1 and A.3 and Lemma A.2 were reviewed in reports ANS-550 and ANS-557, which found them proved. Report ANS-582 checked parts of this English text and `unequal_examples.py`, and found them correct; its scope is given in the status note at the top.

### A.1 A different payment rule

Let $`2\le a\le b`$, and let $`G`$ be $`K_{a,b}`$ with pendant leaves. The side $`A`$ has $`a`$ cores, which have degree $`b`$ without their leaves; the side $`B`$ has $`b`$ cores, which have degree $`a`$ without their leaves. Let $`l_k,d_k,c_k,g_k,q_k,\rho_k,\kappa_k,x,y_k,\mathrm{cost}_k,L_m,C`$ and $`z`$ be as in Sections 2 and 3, now with $`m=a+b`$ cores and $`N=a+b-1+\sum l_k`$. The side of $`k`$ now matters: put $`w_k=xb`$ if $`k`$ is on side $`A`$, and $`w_k=xa`$ if $`k`$ is on side $`B`$. So $`y_k=w_k+xl_k`$, and $`c_k+q_k=b`$ on side $`A`$. As in Section 2, $`C\le P(j)=G(j)`$ implies (1.1) for all sets of $`j`$ stages. A core $`k<m`$ is *active* if $`\rho_k<x`$.

The payments of Section 3 contain a number $`\lambda`$. The bound (3.2) for the payer $`i`$ is used with $`\lambda\ge w_i`$, and the bound (3.3) for the receiver $`k`$ with $`\lambda\le w_k`$. If $`a\ne b`$, both cannot hold in both directions. We therefore change the payments.

**The payments.** Every core $`i\ne z`$ pays to every later active core $`k\ne z,m`$ on the opposite side the amount

```math
\ln^+\frac{y_i}{g_k}-\ln^+\frac{w_i}{g_k}\ge0. \tag{A.1}
```

Now $`z`$ neither pays nor receives. Let $`\mathrm{net}_k`$ be $`\mathrm{cost}_k`$ plus what $`k`$ pays minus what it receives. For $`k\ne z,m`$ let

```math
B_k=G(y_k)-G(w_k)\ \text{ if }c_k\ge1,\qquad B_k=P(y_k)-P(w_k)\ \text{ if }c_k=0,
```

but $`B_k=0`$ if $`k`$ is not active and pays nothing. These are the bounds of Lemma 3.2. The *deficit* of $`k`$ is $`\max(0,\mathrm{net}_k-B_k)`$. Let $`\Delta_-`$ be the sum of the deficits of the cores before $`z`$, and $`\Delta_+`$ the sum of the deficits of the cores after $`z`$ and before $`m`$. Then

```math
C\le\sum_{k\ne z,m}B_k+\Delta_-+\Delta_++\mathrm{cost}_z+L_m. \tag{A.2}
```

### A.2 What can be proved

**Proposition A.1.** *A core $`k`$ of the smaller side $`A`$ that comes before $`z`$ has no deficit.*

*Proof.* Since $`z`$ or $`m`$ is on side $`B`$ and comes after $`k`$, we have $`c:=c_k\ge1`$. Let $`y=y_k`$ and $`w=w_k=xb`$. The numbers $`g`$ of the cores that receive from $`k`$ are different elements of $`\lbrace1,\dots,c-1\rbrace`$, so $`k`$ pays at most $`G_{c-1}(y)-G_{c-1}(w)`$.

*Case $`w\le1`$, or $`\rho_k\ge x`$.* If $`\rho_k\ge x`$, then $`\mathrm{cost}_k=0`$, and $`\mathrm{net}_k\le G_{c-1}(y)-G_{c-1}(w)\le G(y)-G(w)`$. If $`k`$ is active and $`w\le1`$, then $`\mathrm{cost}_k\le\sum_{r\ge c}\ln^+(y/r)`$ gives $`\mathrm{net}_k\le G(y)=G(y)-G(w)`$.

*Case $`w>1`$ and $`\rho_k<x`$.* The cores $`i<k`$ on side $`B`$ have $`w_i=xa\le w`$, and none of them is $`z`$. The payment of $`i`$ to $`k`$ is at least $`\ln^+\frac{y_i}{g_kw}`$: if $`w_i\ge g_k`$, it is $`\ln\frac{y_i}{w_i}`$, and $`g_kw\ge w_i`$; if $`w_i<g_k`$, it is $`\ln^+\frac{y_i}{g_k}`$. So (3.3) holds with $`q=q_k`$ and $`\lambda=w`$. As in the proof of Lemma 3.2(b), with $`\zeta=y/w`$ and $`s=b`$, it is enough to show (3.4), where now the second term on the left is $`G_{c-1}(w\zeta)-[G_{c-1}(w\zeta)-G_{c-1}(w)]=G_{c-1}(w)`$. This does not depend on $`\zeta`$. The other terms do not decrease in $`\zeta`$, and for $`\zeta=1`$ the inequality is the same as in Section 3. It is Lemma 3.1 with $`s=b`$. $`\square`$

For the rest of this section $`z`$ may be on either side. Let $`\alpha\in\lbrace a,b\rbrace`$ be the number of cores on the side of $`z`$, let $`i`$ run over these cores, and let $`w`$ be their common value $`w_i`$. Put $`1/H=\sum_i1/y_i`$. The cores $`k\ne m`$ after $`z`$ are on the side of $`m`$. They have $`c_k=0`$, $`w_k=x\alpha`$ and $`\kappa_k=y_kg_k/H`$, so they are active if and only if $`g_k<H`$. Their numbers $`g_k`$ are $`1,\dots,c_z-1`$. For $`1\le g<H`$ let

```math
X_g=\ln\frac Hg+G(\alpha)-\sum_{i\ne z}\Bigl[\ln\frac{y_i}g-\ln^+\frac wg\Bigr].
```

Here $`y_i>H>g`$. We also use, for integers $`\alpha,n\ge1`$,

```math
G(\alpha n)\ge G(n)+nG(\alpha). \tag{A.3}
```

Indeed $`q_\alpha=\frac{(\alpha n)!}{(\alpha!)^nn^{\alpha n}}`$ satisfies $`\frac{q_{\alpha+1}}{q_\alpha}=\prod_{i=1}^n\frac{\alpha n+i}{(\alpha+1)n}\le1`$, so $`q_\alpha\le q_1=n!/n^n`$, which is (A.3).

**Lemma A.2.** *(i) A core $`k\ne m`$ after $`z`$ has deficit at most $`\max(0,X_{g_k})`$ if it is active, and $`0`$ otherwise. (ii) $`\sum_{1\le g<H}\max(0,X_g)\le G(y_z)`$.*

*Proof of (i).* The core $`k`$ pays nothing, because $`c_k=0`$. If it is not active, then $`\mathrm{net}_k=0`$. Let it be active, and let $`y=y_k=x(\alpha+l)`$ with $`l=l_k`$, $`n=\lfloor y\rfloor`$. The term $`r=0`$ of $`\mathrm{cost}_k`$ is $`\ln(H/g_k)`$, and what $`k`$ receives is the sum in $`X_{g_k}`$. So it is enough that

```math
\sum_{r=1}^l\ln^+\frac yr\le P(y)-P(x\alpha)+G(\alpha). \tag{A.4}
```

*Let $`l\le n-1`$.* The left side does not contain the term $`r=n`$ of $`G(y)`$, so it is at most $`G(y)-\ln\frac yn=P(y)+E(y)-\ln\frac yn`$. With $`t=y-n`$ we have $`E(y)-\ln\frac yn=(n-1)\ln(1+\frac tn)-t\sigma_n\le t\bigl(1-\frac1n-\sigma_n\bigr)\le0`$, since $`\sigma_n\ge1-\frac1{2n}`$. And $`P(x\alpha)\le G(\alpha)`$.

*Let $`l\ge n`$.* The left side is at most $`G(y)=P(y)+E(y)`$. If $`x\alpha\le1`$, then $`P(x\alpha)=0`$ and $`E(y)<0.06<\ln2\le G(\alpha)`$. Let $`x\alpha>1`$. Since $`l>y-1`$, we have $`y=x\alpha+xl>x\alpha+x(y-1)`$, so $`x<1`$ and $`\frac1y<\frac{1-x}{x(\alpha-1)}`$. By Lemma 2.1

```math
E(y)\le\frac1{8y}<\frac{1-x}{8x(\alpha-1)}<\frac{\alpha(1-x)}{8(\alpha-1)}\le\alpha(1-x)\ln2\le P(\alpha)-P(x\alpha),
```

because the slope of $`P`$ is at least $`\ln2`$ on $`(1,\infty)`$.

*Proof of (ii), case $`H\ge w`$.* For $`g<H`$ the sum in $`X_g`$ is $`\sum_{i\ne z}\ln\frac{y_i}{\max(g,w)}\ge\sum_{i\ne z}\ln\frac{y_i}H`$. The inequality of the means, applied to the numbers $`H/y_i`$ with sum $`1`$, gives $`\sum_i\ln\frac{y_i}H\ge\alpha\ln\alpha`$, where $`z`$ is included. So

```math
X_g\le\ln\frac Hg+G(\alpha)-\alpha\ln\alpha+\ln\frac{y_z}H=\ln\frac{y_z}g-\ln\alpha!\le\ln\frac{y_z}g, \tag{A.5}
```

and the sum over $`g<H\le y_z`$ is at most $`G(y_z)`$.

*Proof of (ii), case $`H<w`$.* Now $`g<w`$, and the sum in $`X_g`$ is $`\sum_{i\ne z}\ln\frac{y_i}w`$, which does not depend on $`g`$. So $`X_g>0`$ exactly for $`g=1,\dots,n`$ with some $`n<H`$. For $`n=0`$ there is nothing to show. Let $`n\ge1`$. We need $`\Psi\ge0`$ for

```math
\Psi=G(y_z)+n\sum_{i\ne z}\ln\frac{y_i}w-n\ln H+\ln n!-nG(\alpha).
```

Keep $`n`$ and $`w`$ fixed and let the $`y_i`$ vary with $`y_i\ge w`$ and $`H\ge n`$. There $`\Psi`$ does not decrease in any $`\ln y_i`$: the slope is $`n(1-H/y_i)\ge0`$ for $`i\ne z`$, and $`\lfloor y_z\rfloor-nH/y_z\ge0`$ for $`z`$, since $`y_z\ge H\ge n`$. So we may lower the $`y_i`$ towards $`w`$ until all are equal to $`w`$ or $`H=n`$.

- *All $`y_i=w`$.* Then $`w=\alpha H\ge\alpha n`$ and $`\Psi=G(w)-n\ln\frac w\alpha+\ln n!-nG(\alpha)`$. This does not decrease in $`w`$ for $`w\ge\alpha n`$, and for $`w=\alpha n`$ it is $`G(\alpha n)-G(n)-nG(\alpha)\ge0`$ by (A.3).
- *$`H=n`$.* Write $`y_i=n\nu_i`$, $`w=n\omega`$ and $`\nu=\nu_z`$. Then $`\sum_i1/\nu_i=1`$, $`\nu>1`$, $`\omega\le\nu_i`$, and $`\Psi=\Psi_n`$ with

```math
\Psi_n=G(n\nu)-G(n)+n\sum_{i\ne z}\ln\frac{\nu_i}\omega-nG(\alpha). \tag{A.6}
```

We show $`\Psi_n\ge0`$ under these conditions. If $`\nu\ge\alpha`$, this follows from (A.3), because the sum is not negative. Let $`\nu<\alpha`$. Since $`\sum_{i\ne z}1/\nu_i=1-1/\nu`$ and $`\omega\le\nu`$, the inequality of the means gives $`\sum_{i\ne z}\ln\frac{\nu_i}\omega\ge(\alpha-1)\ln\frac{\alpha-1}{\nu-1}`$. With this in place of the sum, the right side of (A.6) has in $`\nu`$ the slope $`\frac{\lfloor n\nu\rfloor}\nu-\frac{n(\alpha-1)}{\nu-1}\le n-n=0`$ on $`(1,\alpha)`$, and for $`\nu=\alpha`$ it is not negative by (A.3). $`\square`$

**Proposition A.3.** $`\mathrm{cost}_z+\Delta_+\le G(y_z)`$.

*Proof.* Let $`h=c_z\ge1`$ and $`y=y_z`$. Then $`\kappa_z=hy/H`$. If $`h\ge H`$, then $`z`$ is not active, $`\mathrm{cost}_z=0`$, and Lemma A.2 gives the claim. Let $`h<H`$. Put $`\nu_i=y_i/H`$, $`\nu=\nu_z>1`$ and $`\omega=w/H\le\nu_i`$, so $`\sum_i1/\nu_i=1`$, $`\kappa_z=h\nu`$ and $`\mathrm{cost}_z\le\sum_{r\ge0}\ln^+\frac y{r+h\nu}`$. The cores that contribute to $`\Delta_+`$ have $`g_k\in\lbrace1,\dots,h-1\rbrace`$.

*Case $`H\ge w`$.* By (A.5) their deficits have sum at most $`\sum_{g<h}\ln\frac yg`$. Since $`h\nu\ge h`$, $`\mathrm{cost}_z\le\sum_{r\ge h}\ln^+\frac yr`$. Together this is at most $`G(y)`$.

*Case $`H<w`$.* Let $`T=\sum_{i\ne z}\ln(\nu_i/\omega)\ge0`$. As before, $`X_g>0`$ with $`g<h`$ holds exactly for $`g=1,\dots,n`$ with some $`0\le n\le h-1`$. We need $`\Phi(H)\ge0`$ for

```math
\Phi(H)=G(H\nu)-\sum_{r\ge0}\ln^+\frac{H\nu}{r+h\nu}+nT-n\ln H+\ln n!-nG(\alpha).
```

Keep $`\nu_i,\omega,h,n`$ fixed and lower $`H`$ to $`h`$. The function $`\Phi`$ is continuous, and between its finitely many break points its slope in $`\ln H`$ is $`\lfloor H\nu\rfloor-\lceil H\nu-h\nu\rceil-n`$. The integer $`\lfloor H\nu\rfloor-\lceil H\nu-h\nu\rceil`$ is greater than $`h\nu-2`$, so it is at least $`\lfloor h\nu\rfloor-1\ge h-1\ge n`$. Hence $`\Phi(H)\ge\Phi(h)`$. For $`H=h`$ the sum over $`r`$ is $`0`$, and

```math
\Phi(h)=G(h\nu)+n\bigl(T-G(\alpha)\bigr)-(n\ln h-\ln n!),\qquad n\ln h-\ln n!\le G(h).
```

If $`T\ge G(\alpha)`$, then $`\Phi(h)\ge G(h\nu)-G(h)\ge0`$. If $`T<G(\alpha)`$, then $`n\le h`$ gives $`\Phi(h)\ge G(h\nu)-G(h)+h(T-G(\alpha))`$. This is $`\Psi_h`$ in (A.6), so it is not negative. $`\square`$

### A.3 Three ways to finish, and why they fail

With (A.2) and Proposition A.3, $`C\le P(j)`$ would follow from

```math
\sum_{k\ne z,m}B_k+G(y_z)+L_m+\Delta_-\le P(j). \tag{A.7}
```

It would also follow from the two inequalities

```math
\mathrm{cost}_z+\Delta_-+\Delta_+\le G(y_z), \tag{A.8}
```

```math
\sum_{k\ne z,m}B_k+G(y_z)+L_m\le P(j). \tag{A.9}
```

A third way is to keep the payments $`\ln^+\frac{y_i}{g_k\lambda}`$ of Section 3, with $`\lambda=\max(1,xb)`$ on both sides and with the deficits defined by $`\mathrm{net}_k`$ for these payments. Then one would need

```math
\mathrm{net}_z+\Delta_-+\Delta_+\le G(y_z) \tag{A.10}
```

together with (A.9). **None of (A.7) to (A.10) holds in general.** In the table $`A(l)`$ and $`B(l)`$ are cores with $`l`$ leaves, an exponent means repetition, and the margin is the right side minus the left side.

| Fails | Graph and order | $`N`$, $`j`$ | Margin | (II) for this order |
|---|---|---|---|---|
| (A.10) | $`K_{2,14000}`$; begins $`A(1638000),B(0),z=A(0)`$; the other cores of $`B`$ have 3,136 leaves; full order in `unequal_order.txt` | $`N=j=1655137`$ | $`-29.7021\dots`$ | holds for all $`j`$ |
| (A.8), $`z`$ on side $`B`$ | $`K_{2,48}`$; $`A(0),B(48000)^{46},B(1),z=B(0),A(0)`$ | $`N=j=2208050`$ | $`-0.08568\dots`$ | holds for all $`j`$ |
| (A.8), $`z`$ on side $`A`$ | $`K_{800,3200000}`$; see below | $`j=N/2`$ | $`-4982.8388\dots`$ | $`C<P(j)`$ for this $`j`$; other $`j`$ not tested |
| (A.7), (A.9) | $`K_{2,30}`$; $`A(4),B(0),z=A(8),B(0)^{29}`$ | $`N=43`$, $`j=3`$ | $`-0.00309\dots`$ | holds for all $`j`$ |

All entries of the last two columns are certified by `unequal_examples.py` (Section A.6), with exact rates and enclosures that are rounded outwards. The reviewer confirmed them with separate programs: the first line in ANS-550, the others in ANS-557, except (II) for $`j<N`$ in the second line. So no line of the table is a counterexample to (II), with the restriction given in the third line. Each line is about one order and says nothing about other orders of the same graph.

**The fourth example by hand.** Here $`x=\frac3{43}`$. The cores of $`B`$ have $`y_k=w_k=\frac6{43}<1`$, so their $`B_k`$ are $`0`$, and $`L_m=0`$. The core $`A(4)`$ is not active, but it pays to the active core of $`B`$ with $`g_k=1`$ after $`z`$, and its bound is $`G(34x)-G(30x)=2\ln\frac{34}{30}`$, since $`34x`$ and $`30x`$ are between $`2`$ and $`3`$. Further $`G(y_z)=G(38x)=\ln\frac{(114/43)^2}2`$. The core $`B(0)`$ before $`z`$ is not active, because its rate is $`\frac12+\frac{29}{34}>x`$, and it pays nothing. With Proposition A.1 we get $`\Delta_-=0`$, so (A.7) and (A.9) are the same here. The exponential of the left side of (A.9) is therefore $`\bigl(\frac{34}{30}\bigr)^2\frac{(114/43)^2}2=\frac{208658}{46225}=4.5139\dots`$, and that of $`P(3)`$ is $`\frac{27}6=4.5`$.

**The second example by hand.** Here $`x=1`$. The rates when the stars $`B(1)`$ and $`z`$ are full are $`u=\frac1{48}+\frac{46}{48002}+\frac13`$ and $`v=\frac{46}{48002}+\frac13+\frac12`$. No core of $`A`$ has leaves, so by (A.1) nobody on side $`A`$ pays. The core $`B(1)`$ has $`\mathrm{cost}=-\ln\bigl(u(u+\frac13)\bigr)`$ and the bound $`G(3)-G(2)=\ln\frac94`$, and $`\mathrm{cost}_z=-\ln v`$. So the left side of (A.8) is at least $`-\ln\bigl(\frac94u(u+\frac13)v\bigr)>0.778`$, while $`G(y_z)=G(2)=\ln2<0.694`$.

**The third example.** Let $`a=800`$, $`b=3200000`$ and $`L=1000b`$. The order is $`A(0)`$, $`B(L)`$, $`A(0)^{798}`$, $`B(L)^{b-142}`$, then 140 cores of $`B`$ with $`457-\lfloor269t/139\rfloor`$ leaves, $`t=0,\dots,139`$, then $`z=A(b)`$ and $`m=B(0)`$. Then $`N=10239548806446018`$, $`j=\frac N2`$ and $`x=\frac12`$.

- *Only the 140 light cores can have a deficit.* The first two cores have rates at least $`\frac{b-1}b`$ and the next cores $`A(0)`$ have rates at least $`\frac{2(b-1)}b`$, so they are not active. Hence no core of $`B`$ pays, and the cores $`A(0)`$ pay nothing because $`y_i=w_i`$. Each of the other cores $`B(L)`$ has $`g_k\ge141`$ and so $`\kappa_k\ge(a+L)\,141\,\frac{a-1}b>w_k+1`$. With $`K=\lfloor\kappa_k\rfloor-1\ge\lfloor w_k\rfloor`$ its cost is at most $`G(y_k)-G_K(y_k)\le G(y_k)-G(w_k)`$.
- *The margin.* The program computes $`\Delta_-=18724.4725\dots`$ from the light cores, $`G(y_z)=3199991.5917\dots`$ and $`\mathrm{cost}_z=3186249.9580\dots`$, and $`\Delta_+=0`$ because no core is between $`z`$ and $`m`$.
- *$`C<P(j)`$.* An active core $`k<m`$ has $`\kappa_k\ge c_k\ge1`$, so its cost is at most $`G(y_k)\le y_k`$. A core $`B(L)`$ is active only if $`g_k<\frac b{2(a-1)}`$, so there are few of them. Since $`j^j/j!\ge2^{j-1}`$, $`P(j)>\frac{j-1}2`$, which is much larger than the sum of these $`y_k`$.

For $`a=700,600,400`$ we take the same form of order with $`b=5a^2`$ and with 122, 105, 70 light cores; their leaves go from 400 to 165, from 345 to 142 and from 235 to 97, and $`m=B(1)`$ for $`a=400`$. The margins of (A.8) are $`-2504.88\dots`$, $`-597.85\dots`$ and $`+1593.72\dots`$, certified by the same program.

**Remarks on the reasons.** These are heuristic, except where a computation is named. In (A.10) a core with many leaves can have a large unused bound and still pay little. In (A.8), if $`z`$ is on side $`B`$ and has no leaves, $`G(y_z)=G(xa)`$ is small, while several cores of $`B`$ can have deficits. If $`z`$ is on side $`A`$ and $`x<1`$, $`\mathrm{cost}_z`$ can use almost all of $`G(y_z)`$, and in the third example what is left grows more slowly with $`a`$ than $`\Delta_-`$. In (A.9), if $`b`$ is large, the values $`y_k`$ on side $`B`$ are near $`0`$ and almost all of $`j`$ is on the few cores of $`A`$; then nothing absorbs the differences $`G-P`$ between integers.

**A strengthening that also fails.** One could try to use $`P(y_z)`$ in place of $`G(y_z)`$ in Proposition A.3, and so gain $`E(y_z)`$ in (A.7). This is false; the example is from ANS-557, and `unequal_examples.py` repeats it. Take $`K_{2,3}`$ with the order $`A(9998),B(0),B(0),z=A(2),m=B(0)`$ and $`j=\frac N2=5002`$. Then $`y_z=\frac52`$, $`\kappa_z=\frac{10006}{10001}`$, $`\Delta_+=0`$, and $`e^{\mathrm{cost}_z}=\frac{2500500025}{800760168}>3`$, but $`P(\frac52)=\ln3`$.

### A.4 Computations on (II) for small unequal sides

The table is about (II) itself. It covers all graphs with the given core graph and at most 30 leaves in total, all core-by-core orders and all $`j\ge2`$; for $`j=1`$, (1.1) is trivial. The program computes upper and lower bounds with outward rounding after every operation. There was no failure and no undecided case.

| Core graph | Graphs | Pairs (graph, $`j`$) | Smallest $`\ln(j^j/j!)-C`$, rounded |
|---|---|---|---|
| $`K_{2,3}`$ | 35,979 | 996,426 | 0.02985 |
| $`K_{2,4}`$ | 71,820 | 2,102,237 | 0.02899 |
| $`K_{2,5}`$ | 115,701 | 3,547,597 | 0.02817 |
| $`K_{3,4}`$ | 163,705 | 5,035,307 | 0.05716 |

The smallest values occur for $`j=2`$, with all 30 leaves at one core of the smaller side. A second program takes the rates from the definition of $`A(S)`$ in rational arithmetic. It was run on 156 graphs of these four kinds (6,372 orders); it found no failure, and its smallest values agree with those of the first program in all printed digits. As a control, increasing the degrees by $`1`$ gave 120 failing or undecided cases for $`K_{2,3}`$ with at most 12 leaves. The program is `unequal_margin.cpp`, the second program is `unequal_orders.py`. The table was computed by the author. The confirmation review ANS-582 reran the supplied programs and reproduced their outputs; it did not independently reimplement the exhaustive search. It says nothing about large $`b`$, which is where (A.7) to (A.10) fail.

**A caution.** Three times a search without a failure was followed by a counterexample outside its range: (A.10) had been tested mainly for $`b-a\le14`$, (A.8) with $`z`$ on side $`A`$ for $`a\le50`$ and $`b\le3000`$, and (A.9) mainly on random orders with $`b-a\le14`$.

### A.5 What is open

It is open whether (1.1) holds for all core-by-core orders of $`K_{a,b}`$, $`a\ne b`$, with pendant leaves. By (A.2) and Proposition A.3 it is enough to prove $`C\le P(j)`$ by an estimate that combines the bounds $`B_k`$, the deficits $`\Delta_-`$ of the cores of the larger side before $`z`$, and the differences between $`G`$ and $`P`$ at $`y_z`$ and $`y_m`$. The examples show that these cannot be treated separately in the ways tried here. For orders that are not core by core nothing is proved in this appendix.

### A.6 The programs

No statement of Section A.2 depends on a program. The table and the last example of Section A.3 do. For the second and the fourth example the margins are also derived by hand there.

| Program | What it checks | Control |
|---|---|---|
| `unequal_examples.py` | all margins of Section A.3, (1.1) for every $`j`$ for the first, second and fourth order, $`C<P(j)`$ for the third, and the example against $`P(y_z)`$ | `control`: changed orders, payments or rates; all 8 statements that are tested become false |
| `unequal_examples.py selftest` | the enclosures against exact fractions (3,000 random products, logarithms compared with floating point); for 400 small random orders the rates against the definition of $`A(S)`$, the value of $`C`$, (A.2) for both rules of payment, (1.1) for all $`j`$ against exact products, and Proposition A.3 | rates changed by $`10^{-6}`$: 400 of 400 orders are detected |
| `unequal_margin.cpp` | the table of Section A.4 | degrees increased by $`1`$: 120 cases |
| `unequal_orders.py` | the second computation of Section A.4 | – |

In `unequal_examples.py` a sum of logarithms is computed as the logarithm of a product. The product is kept between two integers of 160 bits times a power of $`2`$, rounded outwards after every multiplication; the logarithm is taken at the end, by a series with a bound for the rest. For (1.1) no logarithm is needed: the products of the $`j`$ smallest numbers $`NA_k/i`$, $`i=1,\dots,j`$, must be at least $`1`$ for every $`j`$. No decision uses floating point. The script `run_unequal.sh` runs everything in about 66 seconds with less than 140 MB on a laptop, and stops with an error if a check fails or a control does not fail.

## References

- [B] AMR-2026-042, *Colonization times: a product bound for complete bipartite graphs with pendant leaves at two vertices*, 2026, [papers/colonization-complete-bipartite-leaves](../colonization-complete-bipartite-leaves/paper.md).
- [C] AMR-2026-024, *Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph*, version 4, 2026, [papers/colonization-times](../colonization-times/paper.md).
- [KT] L. Kopfová, J. Tkadlec, Colonization times in Moran process on graphs, *PLOS Computational Biology* 21(5) (2025), e1012868; arXiv:2410.09476.
