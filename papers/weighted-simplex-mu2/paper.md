# The second covering minimum of weighted simplices: the projection formula fails

2027-01-02 (version 1)

> **Status.** AMR-2027-021, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-022](../../reviews/CLA-022-claude-review-AMR-2027-021.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Codenotti, Santos and Schymura [CSS, Conjecture 5.3] conjectured that the $`j`$-th covering minimum of the simplex $`S(\omega)`$ is attained by the projection to the first $`j`$ coordinates, and proved it for $`j=1`$ and $`j=d`$; the conjecture is restated as open in [K, Section 5]. We show that it is false for $`j=2`$ in every dimension $`d\ge3`$, give an explicit open region of weights where it fails, determine the covering radius of the projection that beats it when $`\omega_0=\omega_1`$, and state a corrected conjecture for $`d=3`$, supported by exact computation. As far as we know, all of this is new. Section 7 says what was searched and what could not be read.
>
> **What rests on what.** Lemma 1, Theorem 2, Corollaries 3 and 5 and Proposition 6 are proved by hand; the proofs use only the definitions and, for Proposition 6, the formula [CSS, Theorem 1.4]. Theorem 4 uses in addition the planar discrete Hadwiger bound [CSS, Corollary 4.11], whose statement we read through a text-extraction tool and whose normalization we fixed by its equality case (Section 5). Conjecture 7 is supported by exact rational computations (Section 6) that cover finitely many weights and finitely many directions; it is not proved. Nothing here was formalized in a proof assistant.

## Abstract

For positive weights $`\omega_0\le\omega_1\le\dots\le\omega_d`$ let $`S(\omega)=\mathop{\mathrm{conv}}\nolimits\{-\omega_0\mathbf 1,\omega_1e_1,\dots,\omega_de_d\}\subset\mathbb R^d`$. Codenotti, Santos and Schymura conjectured that the covering minima of $`S(\omega)`$ with respect to $`\mathbb Z^d`$ are attained by the coordinate projections, so that $`\mu_j(S(\omega))=\sigma_{j-1}(\omega_0,\dots,\omega_j)/\sigma_j(\omega_0,\dots,\omega_j)`$, and proved this for $`j=1`$ and $`j=d`$. We show that the conjecture fails for $`j=2`$ and every $`d\ge3`$. The projection $`(x_1,x_2+x_3)`$, which merges the vertices $`\omega_2e_2`$ and $`\omega_3e_3`$, shows that
```math
\mu_2(S(\omega))\ \ge\ \frac{2\omega_0+\omega_1+\omega_3}{\omega_1\omega_3+2\omega_0\omega_1+\omega_0\omega_3},
```
and this exceeds the conjectured value, for example, whenever $`\omega_2=\omega_3`$ and $`\omega_1^2<\omega_0\omega_3`$. For $`\omega=(1,1,2,2)`$, the smallest integral vector with this property, the bound is $`5/6`$ and the conjecture predicts $`4/5`$; for $`\omega=(1,1,c,c)`$ the bound is $`(c+3)/(2c+2)`$ against $`(c+2)/(2c+1)`$, for every real $`c>1`$. When $`\omega_0=\omega_1`$ we prove that this projection has exactly this covering radius. Exact computations for 66 weight vectors, over all primitive directions with entries of absolute value at most 2 (at most 3 for eight of them), agree with the formula $`\mu_2(S(\omega))=\max\{\sigma_1/\sigma_2(\omega_0,\omega_1,\omega_2),\ (2\omega_0+\omega_1+\omega_3)/(\omega_1\omega_3+2\omega_0\omega_1+\omega_0\omega_3)\}`$ in dimension 3, which we state as a conjecture.

## 1. The conjecture

Let $`K\subset\mathbb R^n`$ be a convex body and $`\Lambda`$ a lattice of rank $`n`$. The *covering radius* $`\mu(K,\Lambda)`$ is the least $`\mu>0`$ with $`\mu K+\Lambda=\mathbb R^n`$; it does not change when $`K`$ is translated. For $`1\le j\le n`$ the $`j`$-th *covering minimum* of Kannan and Lovász [KL] is the least $`\mu`$ such that $`\mu K+\Lambda`$ meets every affine subspace of dimension $`n-j`$. Equivalently, as in [CSS, Section 1],
```math
\mu_j(K,\Lambda)=\max_\pi\ \mu(\pi K,\pi\Lambda),
```
where $`\pi`$ runs over the linear maps $`\mathbb R^n\to\mathbb R^j`$ for which $`\pi\Lambda`$ is a lattice. We only use the inequality $`\mu_j(K,\Lambda)\ge\mu(\pi K,\pi\Lambda)`$, which is immediate from the first definition: if a point $`y\in\mathbb R^j`$ is not in $`\mu\,\pi K+\pi\Lambda`$, then the affine subspace $`\pi^{-1}(y)`$, of dimension $`n-j`$, does not meet $`\mu K+\Lambda`$. We write $`\mu_j(K)`$ and $`\mu(K)`$ when $`\Lambda=\mathbb Z^n`$. One has $`\mu_1\le\mu_2\le\dots\le\mu_n=\mu`$.

For $`\omega=(\omega_0,\dots,\omega_d)\in\mathbb R^{d+1}_{>0}`$, Codenotti, Santos and Schymura [CSS] put
```math
S(\omega)=\mathop{\mathrm{conv}}\nolimits\{-\omega_0\mathbf 1_d,\ \omega_1e_1,\ \dots,\ \omega_de_d\}.
```
A permutation of the vertices is induced by a unimodular map, so one may assume $`\omega_0\le\omega_1\le\dots\le\omega_d`$. Writing $`\sigma_k`$ for the elementary symmetric functions, they proved [CSS, Theorem 1.4] that
```math
\mu(S(\omega))=\frac{\sigma_{d-1}(\omega)}{\sigma_d(\omega)}=\frac{\sum_{i<{}k}1/(\omega_i\omega_k)}{\sum_i 1/\omega_i}. \qquad\text{(1)}
```
Projecting away the last $`d-j`$ coordinates maps $`S(\omega)`$ onto $`S(\omega_0,\dots,\omega_j)`$ (the origin lies in $`S(\omega_0,\dots,\omega_j)`$), so $`\mu_j(S(\omega))\ge\sigma_{j-1}/\sigma_j(\omega_0,\dots,\omega_j)`$ [CSS, inequality (12)], and among coordinate projections this is the largest value, because $`S(\omega)\subseteq S(\bar\omega)`$ when $`\omega\le\bar\omega`$ entrywise, so that the value decreases in each weight [CSS, Section 5.2].

**Conjecture 5.3 of [CSS].** *For every $`\omega\in\mathbb R^{d+1}_{>0}`$ with $`\omega_0\le\omega_1\le\dots\le\omega_d`$ and every $`j\in\{1,\dots,d\}`$, the $`j`$-th covering minimum of $`S(\omega)`$ is attained by the projection to the first $`j`$ coordinates:*
```math
\mu_j(S(\omega))=\mu_j(S(\omega_0,\dots,\omega_j))=\frac{\sigma_{j-1}(\omega_0,\dots,\omega_j)}{\sigma_j(\omega_0,\dots,\omega_j)}.
```

It is stated as a common generalization of (1) and of the conjecture $`\mu_j(T_d)=j/2`$ for the standard terminal simplex $`T_d=S(\mathbf 1)`$ (Conjecture B of [CSS], after González Merino and Schymura [GMS]). The cases $`j=d`$ (this is (1)) and $`j=1`$ are proved in [CSS]. Krivokuća [K, Section 5] restates Conjecture 5.3 and writes that it "is known to hold for i=1 and i=d".

For $`d=3`$ and $`j=2`$ the conjectured value is
```math
F(\omega):=\frac{\omega_0+\omega_1+\omega_2}{\omega_0\omega_1+\omega_0\omega_2+\omega_1\omega_2}. \qquad\text{(2)}
```

## 2. Results

Put
```math
G(\omega):=\frac{2\omega_0+\omega_1+\omega_3}{\omega_1\omega_3+2\omega_0\omega_1+\omega_0\omega_3}. \qquad\text{(3)}
```
Note that $`F`$ does not depend on $`\omega_3`$ and $`G`$ does not depend on $`\omega_2`$.

**Theorem 2.** Let $`d=3`$ and $`0<\omega_0\le\omega_1\le\omega_2\le\omega_3`$. Let $`\pi(x_1,x_2,x_3)=(x_1,x_2+x_3)`$, the projection along $`(0,1,-1)`$. Then $`\pi\mathbb Z^3=\mathbb Z^2`$,
```math
\pi S(\omega)=T:=\mathop{\mathrm{conv}}\nolimits\{(-\omega_0,-2\omega_0),\ (\omega_1,0),\ (0,\omega_3)\},
```
and $`\mu(T)\ge G(\omega)`$. Hence
```math
\mu_2(S(\omega))\ \ge\ \max\{F(\omega),\,G(\omega)\}.
```

**Corollary 3.** Conjecture 5.3 of [CSS] fails for $`d=3`$, $`j=2`$ at every $`\omega`$ with $`0<\omega_0\le\omega_1\le\omega_2\le\omega_3`$ and
```math
\omega_2\,(\omega_1^2+\omega_0\omega_1+2\omega_0^2)\ >\ \omega_3\,(\omega_1^2+\omega_0\omega_1+\omega_0^2)+\omega_0\omega_1^2 . \qquad\text{(4)}
```
This set is relatively open in the cone $`\{0<\omega_0\le\dots\le\omega_3\}`$ and has interior points, for example $`(1,\,11/10,\,3,\,301/100)`$. If $`\omega_2=\omega_3`$, condition (4) says $`\omega_1^2<\omega_0\omega_3`$, and then
```math
G(\omega)-F(\omega)=\frac{\omega_0(\omega_0\omega_3-\omega_1^2)}{(\omega_0\omega_1+\omega_0\omega_3+\omega_1\omega_3)(\omega_1\omega_3+2\omega_0\omega_1+\omega_0\omega_3)} .
```
In particular, for $`\omega=(1,1,c,c)`$ and every real $`c>1`$,
```math
\mu_2(S(1,1,c,c))\ \ge\ \frac{c+3}{2c+2}\ >\ \frac{c+2}{2c+1}=F(1,1,c,c),
```
the difference being $`(c-1)/((2c+2)(2c+1))`$. Among integral weight vectors, $`(1,1,2,2)`$ is the smallest that satisfies (4), both by the sum and by the largest entry, with $`5/6>4/5`$. Whether a smaller integral vector such as $`(1,1,1,2)`$ fails through some other projection is part of Conjecture 7; our computations say no. In this family the ratio $`G/F`$ is largest at $`c=1+\sqrt6`$, where it equals $`7/2-\sqrt6\approx1.0505`$.

So the proven margin is small, at most about 5% in the family $`(1,1,c,c)`$, but it occurs on a set with interior points. The true $`\mu_2`$ could be larger still (Proposition 6), though Conjecture 7 says it is not. The weights with $`\omega_2<\omega_3`$ can also fail, for example $`(1,1,2,21/10)`$, where $`G=51/62>4/5`$.

**Theorem 4.** If $`\omega_0=\omega_1`$, the projection of Theorem 2 has covering radius exactly $`G(\omega)`$:
```math
\mu(T)=\frac{\omega_3+3\omega_0}{2\omega_0(\omega_0+\omega_3)} .
```
For $`\omega=(1,1,c,c)`$ this is $`(c+3)/(2c+2)`$. So the gap in Corollary 3 cannot be widened by a better analysis of this projection.

For $`\omega_1>\omega_0`$ we found $`\mu(T)=G(\omega)`$ in every case we computed (Section 6), but we have no proof.

**Corollary 5.** For every $`d\ge3`$, Conjecture 5.3 of [CSS] fails for $`j=2`$: if $`0<\omega_0\le\dots\le\omega_d`$ and $`(\omega_0,\omega_1,\omega_2,\omega_3)`$ satisfies (4), then $`\mu_2(S(\omega))\ge G(\omega_0,\dots,\omega_3)>\sigma_1/\sigma_2(\omega_0,\omega_1,\omega_2)`$.

**Proposition 6.** For $`\omega=(1,1,c,c)`$ with $`c\ge1`$,
```math
\frac{c+3}{2c+2}\ \le\ \mu_2(S(1,1,c,c))\ \le\ \frac{c^2+4c+1}{2c(c+1)}=\frac{c+3}{2c+2}+\frac1{2c}.
```

**Conjecture 7.** For $`d=3`$ and all $`0<\omega_0\le\omega_1\le\omega_2\le\omega_3`$,
```math
\mu_2(S(\omega))=\max\{F(\omega),\,G(\omega)\},
```
and $`\mu(T)=G(\omega)`$ for the triangle $`T`$ of Theorem 2. In particular $`\mu_2(S(1,1,c,c))=(c+3)/(2c+2)`$, and Conjecture 5.3 holds for $`d=3`$, $`j=2`$ exactly when (4) fails.

The evidence for Conjecture 7 is in Section 6: for 66 weight vectors we computed exactly the largest covering radius of the projections along all primitive directions $`v`$ with $`\max_i|v_i|\le2`$ (for eight of them $`\le3`$), and it equals $`\max\{F,G\}`$ every time; the largest value always comes from $`e_3`$ or $`(0,1,-1)`$ or, when several weights coincide, from a direction equivalent to one of them.

## 3. A certificate for lower bounds on the covering radius of a triangle

Let $`T\subset\mathbb R^2`$ be a triangle with vertices $`V_0,V_1,V_2`$ and let $`\beta_0,\beta_1,\beta_2`$ be the barycentric coordinates with respect to $`T`$: the affine functions with $`\beta_k(V_i)=\delta_{ki}`$, so that $`\beta_0+\beta_1+\beta_2=1`$ and $`y=\sum\beta_k(y)V_k`$.

**Lemma 1.** Let $`z_0,z_1,z_2\in\mathbb Z^2`$ and
```math
t=\beta_0(z_0)+\beta_1(z_1)+\beta_2(z_2)-1 .
```
Suppose $`t>0`$ and that there is no $`z\in\mathbb Z^2`$ with $`\beta_k(z)<\beta_k(z_k)`$ for $`k=0,1,2`$. Then $`\mu(T,\mathbb Z^2)\ge t`$.

*Proof.* The covering radius does not change under translation. Neither do $`t`$ and the hypothesis: if $`T`$ is replaced by $`T+a`$, the barycentric coordinates become $`\beta_k(y-a)=\beta_k(y)-L_k(a)`$ with $`L_k`$ the linear part of $`\beta_k`$, and $`\sum_kL_k=0`$ because $`\sum_k\beta_k\equiv1`$; so the differences $`\beta_k(z)-\beta_k(z_k)`$ and the sum defining $`t`$ do not change. Hence we may assume that the origin is an interior point of $`T`$. Then $`\lambda_k:=\beta_k(0)>0`$ and $`\sum\lambda_k=1`$. The functions
```math
\ell_k(y)=1-\beta_k(y)/\lambda_k\qquad(k=0,1,2)
```
are linear (they vanish at $`0`$), $`\ell_k=1`$ on the edge of $`T`$ opposite $`V_k`$, and $`T=\{y:\ell_k(y)\le1,\ k=0,1,2\}`$, because $`\ell_k(y)\le1`$ means $`\beta_k(y)\ge0`$. Hence for $`\mu>0`$ and $`z\in\mathbb R^2`$,
```math
x\in\mu T+z\iff \ell_k(x-z)\le\mu\ \text{ for } k=0,1,2. \qquad\text{(5)}
```
Moreover $`\sum_k\lambda_k\ell_k(y)=\sum\lambda_k-\sum\beta_k(y)=0`$ for all $`y`$.

Consider the three linear equations $`\ell_k(x)=t+\ell_k(z_k)`$, $`k=0,1,2`$. Two of the $`\ell_k`$ are linearly independent, so the equations for $`k=0`$ and $`k=2`$ (say) have exactly one solution $`x`$, and it satisfies the third equation too, because
```math
\sum_k\lambda_k\bigl(t+\ell_k(z_k)\bigr)=t+\sum_k\lambda_k-\sum_k\beta_k(z_k)=t+1-(t+1)=0
```
while $`\sum\lambda_k\ell_k(x)=0`$ and $`\lambda_1\neq0`$. Now let $`0<\mu<t`$ and suppose $`x\in\mu T+z`$ for some $`z\in\mathbb Z^2`$. By (5), $`\ell_k(x)-\ell_k(z)\le\mu<t`$, that is $`\ell_k(z)>\ell_k(x)-t=\ell_k(z_k)`$, that is $`\beta_k(z)<\beta_k(z_k)`$, for $`k=0,1,2`$. This contradicts the hypothesis. So $`x\notin\mu T+\mathbb Z^2`$ for every $`\mu<t`$, and $`\mu(T)\ge t`$. ∎

The set $`\{z:\beta_k(z)<\beta_k(z_k),\ k=0,1,2\}`$ is the interior of the triangle $`x-tT`$, and $`z_k`$ lies on its edge opposite $`x-tV_k`$; the lemma says that a lattice-free homothet of $`-T`$ with lattice points on its three edges bounds $`\mu(T)`$ from below. This is the familiar relation between deep holes and lattice-free bodies; the formula for $`t`$ in terms of barycentric coordinates makes the certificate easy to check.

## 4. Proof of Theorem 2

*The projection.* The map $`\pi(x_1,x_2,x_3)=(x_1,x_2+x_3)`$ is integral, its kernel is spanned by $`(0,1,-1)`$, and $`\pi(e_1)=(1,0)`$, $`\pi(e_2)=(0,1)`$, so $`\pi\mathbb Z^3=\mathbb Z^2`$. The vertices of $`S(\omega)`$ go to
```math
V_0=(-\omega_0,-2\omega_0),\quad V_1=(\omega_1,0),\quad (0,\omega_2),\quad V_2=(0,\omega_3).
```
Write $`r=\omega_0`$, $`p=\omega_1`$, $`q=\omega_3`$, so $`p\ge r`$ and $`q\ge r`$. For $`y=(y_1,y_2)`$ the barycentric coordinates with respect to $`T=\mathop{\mathrm{conv}}\nolimits\{V_0,V_1,V_2\}`$ are
```math
\beta_0(y)=\frac{pq-qy_1-py_2}{\Delta},\qquad \beta_1(y)=\frac{y_1+r\beta_0(y)}{p},\qquad \beta_2(y)=\frac{y_2+2r\beta_0(y)}{q},
\qquad \Delta:=pq+2pr+qr .
```
Indeed $`\beta_0V_0+\beta_1V_1+\beta_2V_2=(-r\beta_0+y_1+r\beta_0,\,-2r\beta_0+y_2+2r\beta_0)=y`$, and $`\beta_0+\beta_1+\beta_2=\beta_0(1+r/p+2r/q)+y_1/p+y_2/q=\beta_0\Delta/(pq)+y_1/p+y_2/q=1`$. At the origin all three are positive, so $`0`$ is an interior point of $`T`$. Since $`\omega_2\le\omega_3`$, the point $`(0,\omega_2)`$ lies on the segment from $`0`$ to $`V_2`$, hence in $`T`$, and $`\pi S(\omega)=T`$.

*The certificate.* Take $`z_0=(0,0)`$, $`z_1=(1,1)`$, $`z_2=(0,1)`$. Then
```math
\beta_0(0,0)=\frac{pq}{\Delta},\qquad
\beta_1(1,1)=\frac{\Delta+r(pq-q-p)}{p\Delta}=\frac{q+r+qr}{\Delta},\qquad
\beta_2(0,1)=\frac{\Delta+2r(pq-p)}{q\Delta}=\frac{p+r+2pr}{\Delta},
```
and
```math
t=\frac{pq+(q+r+qr)+(p+r+2pr)}{\Delta}-1=\frac{p+q+2r}{pq+2pr+qr}=G(\omega)>0 .
```
For $`z=(i,j)\in\mathbb Z^2`$ the three conditions $`\beta_k(z)<\beta_k(z_k)`$ read, after multiplying by the positive numbers $`\Delta`$, $`p\Delta`$ and $`q\Delta`$ and simplifying:
```math
\text{(A)}\ \ qi+pj>0,\qquad
\text{(B)}\ \ (q+2r)\,i-rj<{}q+r,\qquad
\text{(C)}\ \ (p+r)(j-1)<2ri .
```
For (B): $`p\Delta\beta_1(z)=i\Delta+r(pq-qi-pj)=i(pq+2pr)-prj+pqr`$, and this is less than $`p(q+r+qr)`$ exactly when $`i(q+2r)-rj<q+r`$. For (C): $`q\Delta\beta_2(z)=j\Delta+2r(pq-qi-pj)=jq(p+r)-2qri+2pqr`$, and this is less than $`q(p+r+2pr)`$ exactly when $`(p+r)(j-1)<2ri`$.

We show that (A), (B), (C) have no common integer solution.

- If $`i\le0`$, then (C) gives $`(p+r)(j-1)<0`$, so $`j\le0`$, and then $`qi+pj\le0`$, against (A).
- If $`i=1`$, then (B) gives $`rj>r`$, so $`j\ge2`$, while (C) gives $`j<1+2r/(p+r)\le2`$ because $`p\ge r`$.
- If $`i\ge2`$, then (B) and $`q\ge r`$ give $`rj>q(i-1)+2ri-r\ge r(3i-2)`$, so $`j>3i-2\ge i+1`$, while (C) and $`p\ge r`$ give $`j<1+2ri/(p+r)\le1+i`$.

So Lemma 1 applies and $`\mu(T)\ge G(\omega)`$. Finally $`\mu_2(S(\omega))\ge\mu(\pi S(\omega),\pi\mathbb Z^3)=\mu(T)`$ by Section 1, and $`\mu_2(S(\omega))\ge F(\omega)`$ by [CSS, (12)] (the projection to the first two coordinates). ∎

The point of the proof of Lemma 1 can be written down: with the origin as gauge centre, $`x`$ is the solution of $`\ell_0(x)=t`$, $`\ell_2(x)=t+\ell_2(0,1)`$. For $`\omega=(1,1,c,c)`$ it is $`x=(1/2,\,c/(c+1))`$; there the three translates $`T_c+(0,0)`$, $`T_c+(0,1)`$ and $`T_c+(1,1)`$ of $`T_c=\frac{c+3}{2c+2}\mathop{\mathrm{conv}}\nolimits\{(-1,-2),(1,0),(0,c)\}`$ reach $`x`$ on their boundaries and no translate contains it in its interior.

## 5. Proofs of Corollaries 3 and 5, Theorem 4 and Proposition 6

*Corollary 3.* Both $`F`$ and $`G`$ are quotients of positive quantities. Clearing denominators, with $`r=\omega_0`$, $`p=\omega_1`$, $`c=\omega_2`$, $`q=\omega_3`$,
```math
G-F=\frac{c(p^2+pr+2r^2)-q(p^2+pr+r^2)-p^2r}{(pq+2pr+qr)(pc+rc+pr)},
```
which is positive exactly under (4). (This identity, and the ones below, were also checked in exact arithmetic at 300 random rational points; `identities.py`.) Both sides of (4) are continuous in $`\omega`$, so the set is open. For $`c=q`$ the numerator is $`r(qr-p^2)`$, which gives the displayed formula. For $`\omega=(1,1,c,c)`$: $`G=(c+3)/(2c+2)`$, $`F=(c+2)/(2c+1)`$, and $`(c+3)(2c+1)-(c+2)(2c+2)=c-1`$. The ratio $`R(c)=(c+3)(2c+1)/((2c+2)(c+2))`$ has $`R'(c)=0`$ exactly when $`c^2-2c-5=0`$; the positive root is $`1+\sqrt6`$, and $`R(1+\sqrt6)=7/2-\sqrt6`$. For $`(1,1,2,21/10)`$: $`G=(2+1+21/10)/(21/10+2+21/10)=51/62`$. Theorem 2 gives $`\mu_2\ge G>F`$ in all these cases, while Conjecture 5.3 asserts $`\mu_2=F`$. ∎

*Corollary 5.* For $`d\ge3`$ let $`\pi(x)=(x_1,x_2+x_3)`$. It maps $`\mathbb Z^d`$ onto $`\mathbb Z^2`$, sends $`\omega_ke_k`$ to $`0`$ for $`k\ge4`$, and sends the other vertices of $`S(\omega)`$ to the four points in the proof of Theorem 2. Since $`0\in T`$, $`\pi S(\omega)=T`$, and Theorem 2 gives $`\mu_2(S(\omega))\ge G(\omega_0,\dots,\omega_3)`$. The value conjectured for $`j=2`$ is $`\sigma_1/\sigma_2(\omega_0,\omega_1,\omega_2)=F`$. ∎

*Theorem 4.* The lower bound is Theorem 2. For the upper bound we use the planar case of the discrete Hadwiger bound of [CSS]. For a $`d`$-simplex $`S=\mathop{\mathrm{conv}}\nolimits\{v_0,\dots,v_d\}`$ with the origin in its interior and rational vertex directions, let $`\pi_i`$ be the linear projection that vanishes on $`v_i`$, and put
```math
\mathop{\mathrm{Surf}}\nolimits(S)=\sum_{i=0}^d\mathop{\mathrm{Vol}}\nolimits_{\pi_i(\mathbb Z^d)}(\pi_i S).
```
[CSS, Corollary 4.11] states that for $`d=2`$
```math
\mu(S)\le\frac12\,\frac{\mathop{\mathrm{Surf}}\nolimits(S)}{\mathop{\mathrm{Vol}}\nolimits(S)} . \qquad\text{(6)}
```
We read the statement through a text-extraction tool, not from the full text. The volume in (6) has to be the normalized volume, twice the area for triangles: with this normalization, (6) is an equality for every $`S(a,b,c)`$, as [CSS] say it is, because $`\mathop{\mathrm{Surf}}\nolimits(S(a,b,c))=(b+c)+(a+c)+(a+b)`$ and $`2\mathop{\mathrm{area}}\nolimits(S(a,b,c))=ab+ac+bc`$, so that the right side is (1) for $`d=2`$; with the area itself the right side would be twice (1), which is false for $`S(1,1,1)`$, whose covering radius is $`1`$.

Now take $`T`$ as in Section 4, with the origin inside. Its vertex directions $`(-1,-2)`$, $`(1,0)`$, $`(0,1)`$ are rational. The projection vanishing on $`V_0`$ is $`y\mapsto2y_1-y_2`$, which maps $`\mathbb Z^2`$ onto $`\mathbb Z`$ and $`T`$ onto $`[-q,2p]`$; the one vanishing on $`V_1`$ is $`y\mapsto y_2`$, with image $`[-2r,q]`$; the one vanishing on $`V_2`$ is $`y\mapsto y_1`$, with image $`[-r,p]`$. So $`\mathop{\mathrm{Surf}}\nolimits(T)=3p+2q+3r`$, while $`2\mathop{\mathrm{area}}\nolimits(T)=(p+r)(q+2r)-2r^2=pq+2pr+qr`$. Hence
```math
\mu(T)\le\frac{3p+2q+3r}{2(pq+2pr+qr)}=G(\omega)+\frac{p-r}{2(pq+2pr+qr)} .
```
For $`p=r`$, that is $`\omega_1=\omega_0`$, the two bounds agree, and $`G=(q+3r)/(2r(q+r))`$. ∎

For $`p>r`$ the bound (6) is larger than $`G`$, also when the origin is moved to other interior points with rational directions (we tried all points of a grid of step $`1/12`$ for six integral triangles). The unimodular map $`(y_1,y_2)\mapsto(-y_1,\,y_2-2y_1)`$ sends $`T(p,q,r)=\mathop{\mathrm{conv}}\nolimits\{(p,0),(0,q),(-r,-2r)\}`$ to $`T(r,q,p)`$ (observed by the reviewer), so $`\mu(T(p,q,r))`$ is symmetric in $`p`$ and $`r`$; so is the bound (6), while $`G`$ is not: the conjectured value is $`(\max\{p,r\}+q+2\min\{p,r\})/(pq+2pr+qr)`$, which is $`G`$ in our setting $`p\ge r`$.

*Proposition 6.* The lower bound is Corollary 3. The upper bound is $`\mu_2\le\mu_3=\mu`$ and (1): for $`(1,1,c,c)`$, $`\sigma_2=1+4c+c^2`$ and $`\sigma_3=2c+2c^2`$. ∎

## 6. Computations

All programs are in `programs/` and use exact rational arithmetic (Python `fractions`), except where a floating-point step only filters candidates, as described. `run_checks.sh` reruns the fast ones and compares with `output/`.

*Covering radius of a polygon* (`covrad.py`). For a convex polygon $`P`$ with rational vertices, $`f(y)=\min_{z\in\mathbb Z^2}g(y-z)`$, with $`g`$ the gauge of $`P`$ about its centroid, is piecewise linear and $`\mu(P)=\max f`$. The maximum is attained at a point where three affine pieces $`\ell_k(y-z)`$ take the same value. The program lists all pieces $`(k,z)`$ that can be active on the unit square (a window derived from a grid upper bound), solves every triple of them, evaluates $`f`$ at the solutions in floating point, and then evaluates exactly, with fractions, every candidate whose floating value is within $`10^{-7}`$ of the largest. The result is an exact lower bound attained at an explicit point; that it is the maximum relies on the floating filter and on the window.

*Projections* (`proj.py`). For a primitive $`v\in\mathbb Z^3`$ the program finds integral rows $`r_1,r_2`$ with $`r_1\times r_2=v`$; then $`y\mapsto(r_1\cdot y,r_2\cdot y)`$ maps $`\mathbb Z^3`$ onto $`\mathbb Z^2`$ with kernel $`\mathbb Rv`$, and the projection of $`S(\omega)`$ is the convex hull of the four images.

*Scans* (`scan.py`, `scan_check.py`). We computed $`\max_v\mu(\pi_vS(\omega))`$ over all primitive $`v`$ with $`\max|v_i|\le2`$ (49 directions up to sign) for
- the 35 weight vectors $`(1,a,b,c)`$ with $`1\le a\le b\le c`$ from $`\{1,3/2,2,3,5\}`$ (`output/scan_grid_B2.txt`);
- 30 random vectors with entries in $`\{1,5/4,\dots,6\}`$, half of them with $`\omega_3-\omega_2\in\{0,1/8,1/4\}`$ (`output/scan_random_B2.txt`);

and over all primitive $`v`$ with $`\max|v_i|\le3`$ (145 directions up to sign) for the eight vectors $`(1,1,2,2)`$, $`(1,1,3,3)`$, $`(1,1,3/2,3/2)`$, $`(1,2,5,5)`$, $`(1,2,2,2)`$, $`(1,3/2,3,3)`$, $`(1,1,2,3)`$ and $`(1,1,2,21/10)`$ (`output/scan_B3.txt`). These are 66 different vectors; 17 of them satisfy (4). In every case the maximum equals $`\max\{F,G\}`$, attained at $`e_3`$ when $`F\ge G`$ and at $`(0,1,-1)`$ when $`G>F`$ (ties: also at equivalent directions). In the grid, the conjecture fails exactly for $`(1,1,c,c)`$ with $`c\in\{3/2,2,3,5\}`$, $`(1,3/2,3,3)`$, $`(1,3/2,5,5)`$ and $`(1,2,5,5)`$, which are exactly the grid vectors that satisfy (4) (for $`\omega_2=\omega_3`$ this is $`\omega_1^2<\omega_0\omega_3`$); $`(1,2,3,3)`$ and $`(1,3/2,2,2)`$ satisfy the conjecture, with $`\omega_1^2>\omega_0\omega_3`$. The grid was computed with an earlier version of `covrad.py` that checked only the 40 best candidates exactly; the random and the larger scans used the final version.

*Triangles, a second method* (`triples.py`, no floating point, no shared code). For $`T(p,q,r)=\mathop{\mathrm{conv}}\nolimits\{(p,0),(0,q),(-r,-2r)\}`$ it computes the largest $`t=\beta_0(z_0)+\beta_1(z_1)+\beta_2(z_2)-1`$ over triples with $`z_0=0`$ and $`z_1,z_2`$ in $`[-4,4]^2`$ for which no lattice point satisfies the three strict inequalities of Lemma 1 (checked exactly in a box containing the homothet). By Lemma 1 this is a lower bound; at a deep hole a maximal lattice-free homothet of $`-T`$ has lattice points on all three edges, so with a large enough window it is $`\mu(T)`$. For $`r=1`$ and $`p,q\in\{1,5/4,3/2,2,5/2,3,4,6\}`$ (64 triangles) it returns exactly $`G`$ (`output/triangle_triples.txt`); `covrad.py` gives the same values for 25 of them. This supports the second part of Conjecture 7 also for $`p>r`$.

*Algebra* (`identities.py`). The barycentric values, (A)–(C), the absence of integer solutions of (A)–(C) in $`[-15,15]^2`$, the certificate point (the minimum of the gauge over all translates in a large box equals $`G`$ exactly), the formula for $`G-F`$ and criterion (4), the surface area computation and its calibration, and the family $`(1,1,c,c)`$, each at many rational points.

*Limits.* The scans cover finitely many weights and directions with small entries. We have no argument that reduces $`\mu_2`$ to finitely many directions, so Conjecture 7 is not proved for any single $`\omega`$ with $`\omega_1>\omega_0`$, nor for $`(1,1,c,c)`$, where the gap between Proposition 6's bounds is $`1/(2c)`$.

## 7. Prior work and searches

*Sources read.* The conjecture was read on 2027-01-02 in the arXiv text of [CSS] (definition of $`S(\omega)`$, Theorem 1.4, Section 5.2 with inequality (12), Conjecture 5.3 and the remark on the cases $`j=1,d`$), and in the journal version (PubMed Central copy), through a text-extraction tool; the wording and the weight convention agree between the two and with [K, Section 5, Conjecture 5.3]. We did not read the last sixth of the arXiv text (the references and part of Section 5) and the statement of [CSS, Corollary 4.11] only through the tool's summary; Section 5 explains how its normalization was fixed. An earlier session read Krivokuća's master's thesis (2025), which restates the conjecture as Conjecture 5.11 without computations for $`d=3`$, $`j=2`$.

*Searches* (2027-01-02, nine web searches over three sessions, among them "covering minima weighted simplex Codenotti Santos Schymura conjecture counterexample", "covering minima simplices 2026 arXiv lattice projection terminal simplex conjecture", "weighted simplices covering minimum Conjecture 5.3 disproved 2026", and searches of two collections of AI-produced results). No counterexample, proof or corrected formula for weighted simplices was found. Nearby:
- Horace-Maxwell, *ai4math-results*, release v1.25.0 (November 2026), reports a proof of Conjecture B of [CSS], $`\mu_i(T_d)=i/2`$ for the unweighted simplex; not checked by us. Our results do not contradict it: for equal weights $`G=F`$.
- F. Xue, *On $`\kappa`$-covering minima*, arXiv:2610.39034: does not treat $`S(\omega)`$.
- Y. Fang, *A sharp discrete surface-to-volume bound for the covering radius of simplices*, Zenodo 24520635: concerns the discrete Hadwiger bound of [CSS] by its title; not opened.
- Krivokuća [K] (January 2026) proves upper bounds for covering minima of general convex bodies and lists Conjecture 5.3 as open.
- One further page (globalresearchspace.com) could not be read.

## 8. Questions

1. Is $`\mu_2(S(\omega))=\max\{F,G\}`$ for $`d=3`$ (Conjecture 7)? Even $`\mu_2(S(1,1,2,2))=5/6`$ is open; it would need a bound on $`\mu(\pi_vS)`$ for all directions $`v`$.
2. Is $`\mu(T(p,q,r))=G`$ also for $`p>r`$? By the symmetry in Section 5, this is the same as $`\mu(T(p,q,r))=(p+q+2r)/(pq+2pr+qr)`$ for $`p<r`$, where Lemma 1 with our triple no longer applies.
3. For $`d\ge4`$ and $`3\le j\le d-1`$, does merging the vertices $`\omega_je_j`$ and $`\omega_{j+1}e_{j+1}`$ beat the conjectured value in the same way? We did not compute covering radii of simplices of dimension at least 3.
4. What is the right general formula for $`\mu_j(S(\omega))`$? Our data for $`d=3`$ suggest that only two projections matter.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, worked without the web, and did not see our programs. It checked every proof line by line, with symbolic computation for the identities, and found no error in a theorem. With its own program it computed the covering radius of $`\mathop{\mathrm{conv}}\nolimits\{(-1,-2),(1,0),(0,c)\}`$ for $`c=3/2,2,3,5`$ and of 42 triangles $`T(p,q,1)`$ (all equal to $`G`$), the largest covering radius over the 49 directions with entries at most 2 for ten weight vectors (all equal to $`\max\{F,G\}`$), and over the directions with entries at most 3 for $`(1,1,2,2)`$ and $`(1,2,2,2)`$ (the same values). It also tested (6), read with the normalized volume, on 40 random triangles, with no violation.

It reported one wrong count (171 directions instead of 145 primitive ones), claims that went too far (that $`(1,1,2,2)`$ is the smallest integral counterexample, that the failure is at most 5%, that the set of weights is open), a missing sentence in the proof of Lemma 1 about translation, a wrong factor in Section 4, a missing reason in Section 1, and an imprecise remark on the grid. All were corrected. It observed the symmetry $`p\leftrightarrow r`$ in Section 5, which we added. The corrected text was not reviewed again. No human has checked anything.

## References

[CSS] G. Codenotti, F. Santos, M. Schymura, The covering radius and a discrete surface area for non-hollow simplices, Discrete Comput. Geom. (2021), doi:10.1007/s00454-021-00330-3; arXiv:1903.02866.

[GMS] B. González Merino, M. Schymura, On densities of lattice arrangements intersecting every i-dimensional affine subspace, Discrete Comput. Geom. 60 (2018); arXiv:1605.00443.

[K] K. Krivokuća, Upper bounds on covering minima of convex bodies, arXiv:2601.15173 (2026).

[KL] R. Kannan, L. Lovász, Covering minima and lattice-point-free convex bodies, Ann. of Math. 128 (1988), 577–602.
