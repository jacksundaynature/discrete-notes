# Colonization times: core-by-core orders in balanced complete bipartite graphs with pendant leaves

2026-12-24 (version 1)

> **Status.** AMR-2026-043, a supplement to [AMR-2026-042](../colonization-complete-bipartite-leaves/paper.md). Written by Claude (an AI system of Anthropic), reviewed by Codex (an AI system of OpenAI; [ANS-538](../../reviews/ANS-538-codex-colon-kab8.md): proved; [ANS-541](../../reviews/ANS-541-codex-043.md), on this text: correct). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.
>
> - *Reviewed:* the proof was written as a note in Japanese. Report ANS-538 found Theorem 1.1 proved, with no gap.
> - *Changes after ANS-538:* this English text was written from the note. The points raised in the report are included: the remark on unequal sides now names the estimates that fail there, not Lemma 3.1; the case $q=0$ is treated separately in the proof of Lemma 3.2(b); the proof of Lemma 3.4 says that the latest *time* is chosen; and `finite.py` now returns a nonzero exit status if a check fails. The example for unequal sides in Section 6 is taken from the report. The three examples for overlapping stars in Section 6 are new. In `finite.py` and `steps.py` only comments and this exit status were changed, and their outputs are the same as before.
> - *This English text* was reviewed in a second report, ANS-541. It found the text correct, asked for no correction, and reproduced the three new examples with an independent exact program. After that report only this status note, one paragraph in Section 7, one entry in Section 8 and the corresponding lines of the README were changed.

## Abstract

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen, and if it is occupied, it occupies a uniformly random neighbour. In earlier reports we stated a product inequality (II) for the growth rates along every occupation order, which implies that the star with the same number of vertices takes the longest time to be filled. For complete bipartite graphs with pendant leaves it was proved when at most two vertices have leaves. Here all vertices of $K_{s,s}$, $s\ge2$, may have pendant leaves, in any numbers, but the orders are restricted: we prove the inequality in (II) for all *core-by-core* orders, in which all leaves at a vertex of $K_{s,s}$ are occupied before the next vertex of $K_{s,s}$. The proof uses finitely many inequalities that were checked with exact integer enclosures. **The theorem says nothing about other orders, so it does not prove (II), or a bound for the colonization time, for these graphs.** We give three exact examples that show one difficulty of the general case.

## 1. Result

Let $G$ be a connected graph with $n$ vertices and $N=n-1$. For a set $S$ of occupied vertices let $A(S)=\sum_{v\in S}o_S(v)/d(v)$, where $o_S(v)$ is the number of neighbours of $v$ outside $S$. In an *admissible order* $v_1,\dots,v_n$ each $v_k$ with $k\ge2$ has an earlier neighbour. The *rate* of stage $k$ is $A_k=A(\lbrace v_1,\dots,v_k\rbrace)$, $1\le k\le N$. We say that (II) *holds for an order* if

```math
\prod_{k\in\mathcal J}A_k\ge\frac{j!}{N^j}\qquad\text{for every set }\mathcal J\text{ of }j\text{ stages}. \tag{1.1}
```

Statement (II) of [C] for $G$ is that this is true for every admissible order. It implies $T(G,v)\le n(n-1)H_{n-1}$ for the mean colonization time from any vertex $v$ [C, Lemma 2.2].

Let $G$ be $K_{s,s}$ with pendant leaves. The $2s$ vertices of $K_{s,s}$ are called *cores*; a core together with its leaves is called a *star*. A *core-by-core order* is an admissible order in which, whenever a core has been occupied, all its leaves are occupied before the next core. An order may also start with a leaf, followed by its core and the other leaves of this core. Exchanging the first two vertices then changes no rate, so we assume that the order starts with a core.

**Theorem 1.1.** *Let $s\ge2$, and let $G$ be $K_{s,s}$ with any numbers of pendant leaves, possibly zero, at its vertices. Then (1.1) holds for every core-by-core order of $G$.*

**What is not covered.**

- *All orders.* In general several stars can be filled at the same time. For such orders nothing is proved here. So Theorem 1.1 implies neither (II) nor the bound for the colonization time for these graphs. If at most two cores have leaves, both are proved in [B].
- *Unequal sides.* For $K_{a,b}$ with $a\ne b$ the estimates used in Lemma 3.2 fail; see Section 6.
- *The table inequality.* For $K_{a,b}$, $a\le b$, with $L$ leaves in total and $D=b+L$, our computations suggest a stronger statement: the product of the $j$ smallest rates is at least the product of the $j$ smallest of the $N$ numbers $i/D$ $(1\le i\le D)$ and $\min(a-1,2g)/a$ $(1\le g\le a-1)$. It is called (P) in our notes and in ANS-538. It is not proved here, not even for core-by-core orders.

## 2. Notation and three functions

Fix a core-by-core order. Number the cores $1,\dots,m$, $m=2s$, in the order in which they are occupied. Core $k$ has $l_k$ leaves and degree $d_k=s+l_k$. Let $c_k$ and $g_k$ be the numbers of cores after $k$ on the *opposite* side and on the *same* side as $k$, and let $q_k$ be the number of cores before $k$ on the opposite side. So $c_k+q_k=s$. Let $\rho_k$ be the rate when the cores $1,\dots,k$ and all their leaves are occupied. A full star contributes only through empty cores, so

```math
\rho_k=c_k\sum_{\substack{i\le k\\ \text{same side as }k}}\frac1{d_i}+g_k\sum_{\substack{i<k\\ \text{opposite side}}}\frac1{d_i}. \tag{2.1}
```

Put $\kappa_k=d_k\rho_k$. While the leaves at $k$ are being occupied, the rates are $(r+\kappa_k)/d_k$ with $r=l_k,\dots,1$ empty leaves. The next core is occupied at the rate $\rho_k$, which is the same expression for $r=0$. For the last core $\rho_m=0$, and there is no such stage. These are all $N=\sum_kl_k+2s-1$ stages.

Fix $1\le j\le N$ and put $x=j/N$, $w=xs$, $y_k=xd_k=w+xl_k$. Then $0<x\le1$, $y_k\ge w$ and

```math
j=xN=\sum_k(y_k-w)+2w-x. \tag{2.2}
```

Let $\ln^+t=\max(0,\ln t)$, and let $C=\sum\ln^+(x/A)$, where $A$ runs over the rates of all $N$ stages. If

```math
C\le j\ln j-\ln j!, \tag{2.3}
```

then (1.1) holds for all sets $\mathcal J$ of $j$ stages, because $\sum_{k\in\mathcal J}\ln(x/A_k)\le C$ and $x^j\,j!/j^j=j!/N^j$. So it is enough to prove (2.3). We have

```math
C=\sum_{k<m}\mathrm{cost}_k+L_m,\qquad \mathrm{cost}_k=\sum_{r=0}^{l_k}\ln^+\frac{y_k}{r+\kappa_k},\qquad L_m=\sum_{r=1}^{l_m}\ln^+\frac{y_m}r .
```

**The functions $G$, $P$, $E$.** For $y>0$ and an integer $i\ge0$ let

```math
G(y)=\sum_{r\ge1}\ln^+\frac yr=\max_{n\ge0}\ln\frac{y^n}{n!},\qquad G_i(y)=\sum_{r=1}^i\ln^+\frac yr .
```

$G$ does not decrease, and $G(j)=j\ln j-\ln j!$ for integers $j\ge1$. Let $P$ be the function on $[0,\infty)$ that is linear between consecutive integers and equal to $G$ at the integers, with $P(0)=0$. Its slope on $(n,n+1)$ is $\sigma_n=n\ln(1+\frac1n)$, with $\sigma_0=0$. These slopes increase, $\sigma_1=\ln2$, and $\sigma_n\ge1-\frac1{2n}$ for $n\ge1$. So $P$ is convex and does not decrease. Between integers $G$ is concave, so $E:=G-P\ge0$. On $(0,1]$ all three functions are $0$.

**Lemma 2.1.** *For $y\ge1$ we have $E(y)\le\frac1{8y}$ and $E(y)<0.06$.*

*Proof.* Let $y=n+t$ with $0\le t<1$. For $n\le3$ this is a computation (Section 7). Let $n\ge4$. Then $E=n\ln(1+\frac tn)-t\sigma_n$. From $\ln(1+v)\le v-\frac{v^2}2+\frac{v^3}3$ and $\sigma_n\ge1-\frac1{2n}+\frac1{3n^2}-\frac1{4n^3}$ we get

```math
yE\le\Bigl(1+\frac tn\Bigr)\Bigl[\frac{t(1-t)}2-\frac{t(1-t^2)}{3n}+\frac t{4n^2}\Bigr].
```

After expansion the term with $\frac1n$ is $t(1-t)(\frac t6-\frac13)\le-\frac{t(1-t)}6$, the term with $\frac1{n^2}$ is at most $\frac t4$, and the term with $\frac1{n^3}$ is $\frac{t^2}4$. So with $A=\frac12-\frac1{6n}$, $B=\frac1{4n^2}$ and $D=\frac1{4n^3}$

```math
yE\le At(1-t)+Bt+Dt^2\le\frac{(A+B)^2}{4(A-D)} .
```

With $\alpha=\frac1{6n}$ the right side is at most $\frac18$ if and only if $(\alpha-B)^2\le\frac\alpha2-B-\frac D2$. Since $0\le\alpha-B\le\alpha$, this follows from $\frac1{12}\ge\frac1{4n}+\frac1{8n^2}+\frac1{36n}$, whose right side is less than $0.078$ for $n\ge4$. Finally $\frac1{8y}\le\frac1{32}<0.06$. $\square$

## 3. Payments between cores

Let $\lambda=\max(1,w)$, and let $z$ be the last core on the side that does not contain $m$. Then $c_z\ge1$, and $g_k\ge1$ for every core $k\ne z,m$.

**The payments.** Let $k\ne z,m$ be a core with $\rho_k<x$, that is, $\kappa_k<y_k$. Every core $i<k$ on the opposite side pays to $k$ the amount

```math
\ln^+\frac{y_i}{g_k\lambda}.
```

There are no other payments. Let $R_k$ be the sum that $k$ receives and $p_k$ the sum that $k$ pays, and let $\mathrm{net}_k=\mathrm{cost}_k+p_k-R_k$. The core $z$ receives nothing, and $m$ neither pays nor receives. The payments cancel, so

```math
C=\sum_{k<m}\mathrm{net}_k+L_m. \tag{3.1}
```

*What $i$ pays.* The cores $k$ that receive from $i$ are after $i$, on the opposite side, and not the last one there. Their numbers $g_k$ are different elements of $\lbrace1,\dots,c_i-1\rbrace$. So

```math
p_i\le G_{c_i-1}(y_i/\lambda),\qquad\text{and }p_i=0\text{ if }c_i=0. \tag{3.2}
```

*What $k$ receives.* Let $q=q_k\ge1$, and for the cores $i<k$ on the opposite side let $\theta_i=g_ky_k/y_i$ and $\tau=\sum_i\theta_i$. By (2.1), $\kappa_k\ge c_k+\tau$. The payment of $i$ is $\ln^+(y_k/(\lambda\theta_i))$, a convex function of $\theta_i>0$. So by Jensen's inequality

```math
R_k\ge q\ln^+\frac{q\,y_k}{\lambda\tau}. \tag{3.3}
```

If $q_k=0$, then $R_k=0$, and we put $\tau=0$.

**Lemma 3.1.** *Let $c,q\ge0$ be integers with $c+q=s$, let $0<w\le s$, and let $\tau>0$ if $q\ge1$, $\tau=0$ if $q=0$. Then*

```math
\sum_{r\ge0}\ln^+\frac w{r+c+\tau}\le q\ln^+\frac q\tau ,
```

*where the right side is $0$ if $q=0$.*

*Proof.* The left side does not decrease in $w$, so let $w=s=c+q$. The number of integers $r\ge0$ with $r+c+\tau<s$ is $0$ if $\tau\ge q$, and in particular if $q=0$. If $\tau<q$, it is $\lceil q-\tau\rceil\le q$, and every such term is at most $\ln\frac{c+q}{c+\tau}\le\ln\frac q\tau$. $\square$

**Lemma 3.2.** *Let $k\ne z,m$, $c=c_k$ and $y=y_k$.*

- *(a) If $\rho_k\ge x$ and $k$ makes no positive payment, then $\mathrm{net}_k\le0$.*
- *(b) If $c\ge1$, then $\mathrm{net}_k\le G(y)-G(w)$.*
- *(c) If $c=0$, then $\mathrm{net}_k\le P(y)-P(w)$.*

*Proof.* (a) If $\rho_k\ge x$, then $\kappa_k\ge y_k$ and $\mathrm{cost}_k=0$.

(b) We use the following fact. For $0<e\le f$ the function $\zeta\mapsto\ln^+(\zeta/e)-\ln^+(\zeta/f)$ does not decrease: it is $0$ up to $e$, then $\ln(\zeta/e)$ up to $f$, and then constant.

*Case $w\le1$.* Then $\lambda=1$ and $G(w)=0$. Since $\kappa_k\ge c$ by (2.1), $\mathrm{cost}_k\le\sum_{r\ge c}\ln^+(y/r)$. With (3.2), $\mathrm{net}_k\le\sum_{r\ge c}\ln^+(y/r)+G_{c-1}(y)=G(y)$.

*Case $w>1$.* Then $\lambda=w$. Put $\zeta=y/w\ge1$. First let $\rho_k<x$. By (3.2) and (3.3), and since $\kappa_k\ge c+\tau$, it is enough to show

```math
\sum_{r\ge0}\Bigl[\ln^+\frac{w\zeta}{r+c}-\ln^+\frac{w\zeta}{r+c+\tau}\Bigr]+\bigl[G_{c-1}(w\zeta)-G_{c-1}(\zeta)\bigr]+q\ln^+\frac{q\zeta}\tau\ \ge\ G(w), \tag{3.4}
```

where the last term on the left is replaced by $0$ if $q=0$. For fixed $w$, $c$, $\tau$ each of the three terms does not decrease in $\zeta$, by the fact above; for the second term note that $\ln^+(w\zeta/r)-\ln^+(\zeta/r)$ has the form in the fact with $e=r/w$ and $f=r$. So we may take $\zeta=1$. There $G_{c-1}(1)=0$, and the first and the second term together are $G(w)-\sum_{r\ge0}\ln^+\frac w{r+c+\tau}$. So (3.4) is Lemma 3.1.

Now let $\rho_k\ge x$. Then $\mathrm{cost}_k=R_k=0$, and we need $G(y)-G_{c-1}(y/w)\ge G(w)$. The left side is $[G_{c-1}(w\zeta)-G_{c-1}(\zeta)]+\sum_{r\ge c}\ln^+(w\zeta/r)$, which does not decrease in $\zeta$ and is $G(w)$ for $\zeta=1$.

(c) Now $q=s$, $k$ pays nothing, and $\kappa_k=\tau>0$ by (2.1). If $\rho_k\ge x$, then $\mathrm{net}_k=0\le P(y)-P(w)$. Let $\rho_k<x$, so $\tau<y$.

*Case $w\le1$.* By (3.3) with $\lambda=1$

```math
\mathrm{net}_k\le\ln\frac y\tau+G(y)-s\ln\frac{sy}\tau\le G(y)-s\ln s .
```

Here $s\ln s\ge2\ln2>0.06$. If $y\ge1$, the right side is less than $P(y)$ by Lemma 2.1. If $y<1$, it is negative. In both cases $P(w)=0$ gives the claim.

*Case $w>1$.* Then

```math
\mathrm{net}_k\le f(y):=\sum_{r\ge0}\ln^+\frac y{r+\tau}-s\ln^+\frac{sy}{w\tau}.
```

We keep $\tau$ and $w$ fixed and let $y$ vary. Let $n=\lfloor y\rfloor\ge1$, so $y\le2n$. All functions are continuous and piecewise smooth, so it is enough to compare slopes.

- *Let $\tau<w$.* Then $f(w)\le0$ by Lemma 3.1 with $c=0$. For $y\ge w$ we have $sy/(w\tau)>1$, and the slope of $f$ is $(\lceil y-\tau\rceil-s)/y\le(y+1-s)/y\le1-\frac1y\le1-\frac1{2n}\le\sigma_n$. So $f(y)\le P(y)-P(w)$.
- *Let $w\le\tau<y$.* Since $s\ge w$,

```math
f(y)\le\sum_{r\ge1}\ln^+\frac y{r+\tau}-(s-1)\ln\frac y\tau\le\int_\tau^y\ln\frac yt\,dt-\ln\frac y\tau=y-\tau-(\tau+1)\ln\frac y\tau .
```

The right side is $0$ at $y=\tau$, and its slope is $1-\frac{\tau+1}y\le1-\frac2y\le\sigma_n$. So $f(y)\le P(y)-P(\tau)\le P(y)-P(w)$. $\square$

**Lemma 3.3.** $\mathrm{net}_z\le G_{l_z+1}(y_z)$.

*Proof.* Let $h=c_z\ge1$, $y=y_z$, $l=l_z$. The core $z$ receives nothing, and $\kappa_z\ge h$. So by (3.2)

```math
\mathrm{net}_z\le\sum_{r=h}^{h+l}\ln^+\frac yr+\sum_{r=1}^{h-1}\ln^+\frac y{\lambda r}.
```

*Case $w\le1$.* The right side is $G_{h+l}(y)$, and $y=w+xl\le1+l$. So its terms with $r>l+1$ are $0$.

*Case $w>1$.* We have $\sum_{r=1}^{l+1}-\sum_{r=h}^{h+l}=\sum_{r=1}^{h-1}-\sum_{r=l+2}^{l+h}$ for sums of the same terms. So it is enough to show for $1\le r\le h-1$ that

```math
\ln^+\frac y{wr}+\ln^+\frac y{l+1+r}\le\ln^+\frac yr .
```

If at most one term on the left is positive, this is clear. If both are, it says $y\le w(l+1+r)$, which is true since $y=w(1+l/s)$. $\square$

**Lemma 3.4.** *For one side, let $I$ be the set of the cores $k\ne m$ on this side for which $c_k\ge1$ and $\rho_k<x$, or which make a positive payment. Then $\sum_{k\in I}1/y_k<1$.*

*Proof.* We give each $k\in I$ a *time*. If $c_k\ge1$ and $\rho_k<x$, let the time be $k$. By (2.1)

```math
x>\rho_k\ge c_k\sum_i\frac1{d_i}\ge\sum_i\frac1{d_i}
```

where $i$ runs over all cores of this side up to $k$. If $k$ makes a positive payment, let the time be $k'$, where $k'$ is one of the cores that receive it. Then $x>\rho_{k'}\ge g_{k'}\sum_i1/d_i\ge\sum_i1/d_i$, where $i$ runs over all cores of this side before $k'$. In both cases $\sum_i1/y_i<1$. If both conditions hold for $k$, choose either time. Now take the latest of the times of all $k\in I$ (not the time of the latest core in $I$). At this time all cores in $I$ are occupied, so $\sum_{k\in I}1/y_k$ is at most the sum for this time. $\square$

By Lemma 2.1, the sum of $E(y_k)$ over the $k\in I$ on one side is less than $\frac18$; note that $E(y)=0$ for $y\le1$.

## 4. The sum

Let $I$ now be the union of the two sets in Lemma 3.4, let $I_0=I\setminus\lbrace z\rbrace$, and let $T$ be the set of the cores $k\ne z,m$ with $c_k=0$. A core of $T$ pays nothing, so $I_0$ and $T$ are disjoint. If $z\notin I$, then $\mathrm{net}_z\le0$. By (3.1) and Lemma 3.2

```math
C\le\sum_{k\in I_0}[G(y_k)-G(w)]+\sum_{k\in T}[P(y_k)-P(w)]+\mathrm{net}_z+L_m. \tag{4.1}
```

We use two inequalities that are proved in Section 5.

- **(A)** If $w>1$, then $\mathrm{net}_z+L_m\le P(X_0)-\delta$ with $X_0=y_z+y_m-x$, and $\delta=\frac14$ for $s\ge3$, $\delta=\frac3{25}$ for $s=2$. This also holds with $0$ in place of $\mathrm{net}_z$.
- **(B)** If $u,v\ge1$, then $G(u)+G(v)+\frac18\bigl(2-\frac1u\bigr)\le P(u+v-\frac12)$.

**The case $w>1$.** By Lemma 2.1, $G(y)-G(w)\le P(y)-P(w)+E(y)$. The sum of $E(y_k)$ over $I_0$ is less than $\frac14$. For $s=2$ there are only two cores other than $z$ and $m$, so then it is less than $2\cdot0.06=\frac3{25}$. With (A)

```math
C\le P(X_0)+\sum_{k\in I_0\cup T}[P(y_k)-P(w)].
```

Since $y_z,y_m\ge w$ we have $X_0\ge2w-x\ge w$. By convexity, $P(X+u)-P(X)\ge P(w+u)-P(w)$ for $X\ge w$ and $u\ge0$. We add the numbers $u=y_k-w$ for all $k\ne z,m$ one after the other. By (2.2) the last argument is $j$, so $C\le P(j)=G(j)$.

**The case $w\le1$.** Now $G(w)=P(w)=0$ and $x=w/s\le\frac12$. A core $k$ contributes at most $G(y_k)$ to $C$ if $k\in I$ (for $z$ by Lemma 3.3) or $k=m$, and at most $P(y_k)$ if $k\in T$; the others contribute at most $0$. Let $Q$ be the set of the cores in $I\cup T\cup\lbrace m\rbrace$ with $y_k>1$. Only these can have a positive contribution.

If $Q$ is empty, then $C\le0$. If $Q=\lbrace k\rbrace$, then $j\ge y_k+w-x\ge y_k$ by (2.2), and $C\le G(y_k)\le G(j)$. Let $|Q|\ge2$. By (2.2)

```math
j\ge\sum_{k\in Q}y_k-(|Q|-2)w-x\ge\sum_{k\in Q}y_k-(|Q|-2)-\tfrac12 .
```

We choose two cores $u,v\in Q$:

- If $m\in Q$ and $I\cap Q\ne\emptyset$, let $u\in I\cap Q$ and $v=m$. By Lemmas 2.1 and 3.4 the sum of $E$ over the rest of $I\cap Q$ is at most $\frac18(2-\frac1{y_u})$.
- If $m\in Q$ and $I\cap Q=\emptyset$, let $v=m$ and $u\in T$. The rest is in $T$.
- If $m\notin Q$, choose $u,v$ in $I\cap Q$ if possible. Then the sum of $E$ over the rest of $I\cap Q$ is at most $\frac18(2-\frac1{y_u}-\frac1{y_v})$. If $I\cap Q$ has at most one element, choose it, and choose the others in $T$. Then the rest is in $T$.

In all cases (B) gives $C\le P(y_u+y_v-\frac12)+\sum P(y_k)$, where the sum is over the rest of $Q$. For $X,y\ge1$ we have $P(X)+P(y)\le P(X+y-1)$, by convexity and $P(1)=0$. So

```math
C\le P\Bigl(\sum_{k\in Q}y_k-\tfrac12-(|Q|-2)\Bigr)\le P(j)=G(j).
```

This proves (2.3) and Theorem 1.1, apart from (A) and (B). $\square$

## 5. Proof of (A) and (B)

For integers $n_1,n_2\ge1$ and $M=n_1+n_2$ let

```math
\gamma(n_1,n_2)=-\ln\Bigl[\binom M{n_1}\frac{n_1^{n_1}n_2^{n_2}}{M^M}\Bigr].
```

It increases in both variables, since $(1+\frac1{n_1})^{n_1}<(1+\frac1M)^M$. Let $y_1,y_2\ge1$, $n_i=\lfloor y_i\rfloor$ and $Y=y_1+y_2\ge M$. By the weighted inequality of the arithmetic and the geometric mean, $y_1^{n_1}y_2^{n_2}\le Y^Mn_1^{n_1}n_2^{n_2}/M^M$, so $G(y_1)+G(y_2)\le\ln(Y^M/M!)-\gamma(n_1,n_2)$. For $0<\varepsilon<1$ we have $Y-\varepsilon\ge1$ and

```math
P(Y-\varepsilon)\ge G(Y-\varepsilon)-\frac1{8(Y-\varepsilon)}\ge\ln\frac{(Y-\varepsilon)^M}{M!}-\frac1{8(Y-\varepsilon)},\qquad
M\ln\frac Y{Y-\varepsilon}\le\frac{Y\varepsilon}{Y-\varepsilon}=\varepsilon+\frac{\varepsilon^2}{Y-\varepsilon}.
```

Together,

```math
P(Y-\varepsilon)-G(y_1)-G(y_2)\ge\gamma(n_1,n_2)-\varepsilon-\frac{\varepsilon^2+\frac18}{Y-\varepsilon}. \tag{5.1}
```

**Proof of (B).** Take $\varepsilon=\frac12$. It is enough that the right side of (5.1) is at least $\frac14$.

- $M\ge5$: $\gamma\ge\min(\gamma(1,4),\gamma(2,2))>0.89$, and $\frac34+\frac{0.375}{4.5}<0.834$ is needed.
- $M=4$: $\gamma\ge\gamma(1,3)>0.862$, and $\frac34+\frac{0.375}{3.5}<0.858$ is needed.
- $M=2,3$: computation B2 of Section 7. $\square$

**Proof of (A).** Put $a=l_z+1\ge1$ and $b=l_m\ge0$. By Lemma 3.3, $\mathrm{net}_z\le G_a(y_z)$, and $L_m=G_b(y_m)$. Here $y_z=x(s+a-1)$ and $y_m=x(s+b)$ are at least $w>1$. The upper bounds are nonnegative, so the last sentence of (A) is also covered.

1. *$b=0$.* Then $L_m=0$ and $X_0=y_z+w(1-\frac1s)$. The slope of $P$ is at least $\ln2$ on $(1,\infty)$. So $P(X_0)-G(y_z)\ge w(1-\frac1s)\ln2-0.06$, which is more than $0.40$ for $s\ge3$ and more than $0.28$ for $s=2$.
2. *$b\ge1$, $s\ge3$, $x\le\frac25$.* Since $X_0\ge Y-\frac25$ with $y_1=y_z$, $y_2=y_m$, we use (5.1) with $\varepsilon=\frac25$. For $M\ge4$, $\gamma>0.862$, and $0.65+\frac{0.285}{3.6}<0.73$ is needed. For $M=3$, $\gamma(1,2)>0.81$, and $0.65+\frac{0.285}{2.6}<0.76$ is needed. For $M=2$ see computation B3.
3. *$b\ge1$, $s\ge3$, $x>\frac25$, $w\ge4$.* This includes all $s\ge10$ with $x>\frac25$. Let $H(y_1,y_2,x)=P(y_1+y_2-x)-P(y_1)-P(y_2)$. By convexity $H$ does not decrease in $y_1$ and $y_2$ if both are at least $x$, and it does not increase in $x$. So $H\ge H(4,4,1)=P(7)-2P(4)$. By Lemma 2.1, $E(y_z)+E(y_m)\le\frac1{16}$. Computation H4 gives $P(7)-2P(4)-\frac1{16}\ge\frac14$.
4. *The rest.* Either $3\le s\le9$ and $\frac25<x\le\min(1,\frac4s)$, or $s=2$ and $\frac12<x\le1$. Computation B4: the interval for $x$ is cut into 160 parts. For $a,b\le15$ the inequality is checked directly on each part. If $a\ge16$ or $b\ge16$, it is checked with $H$ and Lemma 2.1, where $a$ and $b$ are replaced by $\min(a,16)$ and $\min(b,16)$. This is allowed by the monotonicity of $H$. $\square$

## 6. Where the proof stops

**Unequal sides.** The following exact example is from ANS-538. In $K_{2,3}$ without leaves take the order $A_1,B_1,A_2,B_2,B_3$ and $j=3$. Then $N=4$ and $x=\frac34$. With the degree of the side in place of $s$, the natural choice is $w_A=3x=\frac94$ and $w_B=2x=\frac32$, with $\lambda=\max(1,w)$ for the side of the core that receives. When $B_2$ is full, the rate is $\frac23<x$, and $g_{B_2}=1$. So $A_1$ pays $\ln(\frac94/\frac32)=\ln\frac32$. It has no cost and receives nothing, so $\mathrm{net}_{A_1}=\ln\frac32>0$, while Lemma 3.2(b) would give $G(\frac94)-G(\frac94)=0$. So the distribution of the costs fails. This does not contradict (II) for $K_{2,3}$, which has diameter two. Lemma 3.1 is an inequality for numbers and is not affected.

**Overlapping stars.** A way to all orders could be to show that the largest value of $C$ is attained by an order of a simple form. We tried the following form. The order is core by core until, for the first time, a core is occupied while some star, say $p$, has an occupied core and an empty leaf. After this only one thing is required: a star with at least one leaf, other than $p$, is not completed while some core is empty. So stars are filled side by side only near the end, apart from $p$. All core-by-core orders have this form.

**This is not enough.** In the table, $C$ is compared for fixed $j$ in rational arithmetic (`overlap.py`). The ratio is $e^{C_1-C_2}$, where $C_1$ is the maximum of $C$ over all admissible orders and $C_2$ the maximum over the orders of this form.

| Leaves on the two sides | $N$ | $j$ | ratio |
|---|---|---|---|
| $(2,2)$ and $(2,40)$ | 49 | 49 | $16339475243952/15395353758125\approx1.0613$ |
| $(3,3)$ and $(3,40)$ | 52 | 38 | $323921997/293827456\approx1.1024$ |
| $(0,6,6)$ and $(0,0,30)$ | 47 | 44 | $116602373459/115938682748\approx1.0057$ |

In the orders found for the maximum $C_1$, the star with the most leaves starts first and keeps one empty leaf, other stars are started and completed, and this leaf is occupied after all other vertices. In particular, core-by-core orders do not always give the largest $C$, so Theorem 1.1 does not imply (II). The examples are not counterexamples to (II): in all three, $C_1<G(j)$, so (1.1) holds for every order and this $j$.

## 7. The computations

**Part of the proof.** `finite.py` checks the inequalities in the table. Every logarithm is enclosed between two integer multiples of $2^{-70}$. All other operations are exact or rounded outwards, and no decision about an inequality uses floating point. The margins are rounded down.

| Name in the output | Statement | Margin |
|---|---|---|
| E | Lemma 2.1 for $1\le y\le4$, on 12,288 intervals | |
| B2 | (B) for $1\le y_1,y_2<3$, not both $\ge2$ | $0.068$ |
| B3 | $P(y_1+y_2-\frac25)-G(y_1)-G(y_2)\ge\frac14$ for $1\le y_1,y_2<2$ | $0.052$ |
| H4 | $P(7)-2P(4)-\frac1{16}\ge\frac14$ | $0.049$ |
| B4 | (A) in the range of step 4, for all $a,b\ge1$ | $0.088$ for $s=2$; $0.096$ for $s=3$; $0.216$ or more for $4\le s\le9$ |

With larger requirements (`finite.py 1`) the checks E, B2, B3, H4, and B4 for $s=2,3,4$ fail, as they should. B4 for $5\le s\le9$ still passes, because its margins are larger than the change.

**Not part of the proof.** `steps.py` is an attempt to break the proof. It takes 1,500 random core-by-core orders for $s\in\lbrace2,3,4,5,7\rbrace$ and at most 16 values of $j$ for each, and tests with floating point numbers (tolerance $10^{-9}$) the bound (3.2), Lemmas 3.2 to 3.4, (A), (3.1), and the final inequality. It found no violation. There are three controls, with 300 orders each. If $\lambda$ is replaced by $1$, Lemma 3.2(b) fails 2,276 times. If $g_k$ is replaced by $1$ in the payments, it fails 550 times. For unequal sides it fails 806 times. The final inequality $C\le P(j)$ did not fail in any control, so these controls show nothing about the power of the test for this inequality. The tests of Lemma 3.2(a) and (c), Lemma 3.4, (A) and (3.1) also did not fail in any control. `overlap.py` computes the examples of Section 6, and a small graph for which the two maxima are equal.

**Computations of the reviewer.** Report ANS-538 ran `finite.py` again with the same output, and repeated all its checks with an independent enclosure of the logarithm. With a separate program that computes rates directly from the definition of $A(S)$ it checked (1.1) in exact arithmetic for all 2,650 core-by-core orders of the graphs with $n\le10$ (up to exchanging the sides) and all $j$, together with Lemma 3.2(b) and Lemma 3.4. There were no failures. Report ANS-541 ran `finite.py`, `steps.py` and `overlap.py` with their controls again with the same output, and computed the three ratios of Section 6 with an independent exact program.

## 8. Provenance and earlier work

- Claude: the theorem, the proof, the programs, the examples for overlapping stars, and this text.
- Codex, report ANS-538: the review of the note in Japanese. It judged every step correct and Theorem 1.1 proved, in exactly the scope of Section 1. Its only correction was that the note named the wrong lemma for the failure with unequal sides. It also supplied the example for $K_{2,3}$.
- Codex, report ANS-541: the review of this English text, including Section 6. It found no error.

The question which graph is slowest is from [KT]. For earlier results see [C, Section 11] and [B, Section 8]. We made no separate search of the literature for Theorem 1.1, and we do not claim novelty.

**Open.** For $K_{a,b}$ with leaves at three or more vertices, (II) is open, also for $a=b$. For $n\le15$ it was checked in [B].

## References

- [B] AMR-2026-042, *Colonization times: a product bound for complete bipartite graphs with pendant leaves at two vertices*, 2026, [papers/colonization-complete-bipartite-leaves](../colonization-complete-bipartite-leaves/paper.md).
- [C] AMR-2026-024, *Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph*, version 4, 2026, [papers/colonization-times](../colonization-times/paper.md).
- [KT] L. Kopfová, J. Tkadlec, Colonization times in Moran process on graphs, *PLOS Computational Biology* 21(5) (2025), e1012868; arXiv:2410.09476.
