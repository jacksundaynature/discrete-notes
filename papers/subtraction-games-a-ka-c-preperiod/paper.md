# Subtraction games {a, ka, c} with even k: an explicit preperiod, and the bound k − 1 for its slope

2026-12-24 (version 4). Version 4 adds the statements about the Lean files for the rest of Theorem 2. Version 3 added those for Theorem 1. Version 2 added those for a part of Theorem 2. The theorems, proofs, programs and data are those of version 1.

> **Status.** AMR-2026-041, a supplement to AMR-2026-035, which is cited below as [A]. Written by an AI system (Anthropic Claude), and reviewed by another AI system (OpenAI Codex). Report ANS-522 was about an earlier note; it found the first part of Theorem 2 proved, that is the bounds for $`E`$ and $`\ell`$. Report ANS-524 was about this text; it found Theorems 1 and 2 and Corollary 3 proved, and no gap. After it no statement and no proof was changed; the file `README.md` lists the changes in Sections 8 to 10 and in the programs. A confirmation review (report ANS-530) found these changes correct, except for the reference to Zhang for $`k=4`$, which is corrected here. Partly checked in Lean, in the files of [A] ([`lean/README.md`](../subtraction-games-a-ka-c/lean/README.md)): Theorem 1 under condition (1), including its exact formula for the preperiod, all four rows of the table, and the additional 4 for $`m=2`$ (`theorem1_041`); the bound $`E\le k-1`$ of Theorem 2, with $`E`$ defined and without condition (1) (`lastTurn_le`); the bound $`E\le k-3`$ for odd $`j`$, also without condition (1) (`lastTurn_le_odd`); the family with $`E=k-1`$ and, under condition (1), its formula $`\ell=(k-1)c-m`$ (`slope_family`); the bound $`\ell\le(k+2)c`$ under condition (1), and that the class that survives decides the period (`theorem2_first`); Lemma 4 in a reformulation (`lemma4`); and the table of [A, Theorem 1] for the class that survives (`surv_iff`). Lemmas 5 and 6 are there only in the restricted forms that the proof of Theorem 1 needs. Not checked in Lean: Corollary 3, and Lemma 5 (1) for $`\gamma\ge2`$. The theorem `theoremF` in these files is not a formalization of this report. Codex compared the Lean statements with this text and found that they agree ([ANS-535](../../reviews/ANS-535-codex-lean041.md) for `theorem2_first`, `lemma4` and `surv_iff`; [ANS-543](../../reviews/ANS-543-codex-lean041-thm1.md) for `theorem1_041`, `lastTurn_le` and the restricted forms of Lemmas 5 and 6; [ANS-548](../../reviews/ANS-548-codex-lean-cor2.md) for `lastTurn_le_odd` and `slope_family`). It did not compile the files, and Claude compiled them. The texts added in versions 2, 3 and 4 were not reviewed. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 says what was read and searched.

## Abstract

Let $`k\ge4`$ be even. The report [A] determines the least period of the subtraction game with the moves $`a,ka,c`$ for all large $`c`$, and bounds its preperiod $`\ell`$ by a constant times $`c`$, where the constant depends on $`a`$. Here we give $`\ell`$ explicitly. It has the form $`Ec+\beta`$ with an integer $`0\le E\le k-1`$, for every $`a`$, and the value $`k-1`$ occurs. The number $`E`$ and the term $`\beta`$ come from a short recursion along a two-letter word. If $`s`$ is the residue of $`c`$ modulo $`a`$, then for fixed $`k`$ there are finitely many ranges of $`s/a`$, cut at the fractions with denominators up to $`k`$, such that on each range $`E`$ is constant and $`\beta`$ is one linear form in $`a`$ and $`s`$. The proof is by hand and uses the state machine of [A].

## 1 Results

Notation is as in [A]: $`g`$ is the Grundy sequence of $`\lbrace a,ka,c\rbrace`$, $`\ell`$ its least preperiod, $`k=2m`$ with $`m\ge2`$, $`K=k+1`$, $`c=Kaq+ja+s`$ with $`0\le j\le k`$ and $`0\le s<a`$. We assume

```math
\frac ca\ \ge\ 2\bigl(k(k+2)+(m+8)(k+1)\bigr).\qquad\text{(1)}
```

**Classes and lives.** To each $`w\in\lbrace0,\dots,a-1\rbrace`$ (a *particle*) we give a class and a life. Let $`d=j+1`$ if $`(w+s)\bmod a<s`$, and $`d=j`$ otherwise; read $`d=K`$ as $`d=0`$. If $`d=2i+1`$, the class is O and the life is $`l_w=i`$. If $`d=2i`$, the class is S and the life is $`l_w=m-i`$.

**The recursion.** Let $`B_w(0)=0`$ and, with $`w'=(w+s)\bmod a`$ and $`t\ge0`$,

```math
B_w(t+1)=\begin{cases}\max(0,\ B_{w'}(t)-l_w)&\text{class O},\\ \min(t+1,\ B_{w'}(t)+l_w+1)&\text{class S}.\end{cases}\qquad\text{(2)}
```

The *loss* of $`w`$ up to turn $`t`$ is $`f_w(t)=\min(l_w,B_{w'}(t))`$ for class O and $`f_w(t)=\min(l_w,t-B_{w'}(t))`$ for class S. We say that $`w`$ is *hit* in turn $`t\ge1`$ if $`f_w(t)>f_w(t-1)`$. A class *survives* if one of its particles has $`f_w(t)<l_w`$ for all $`t`$. Let $`D`$ be the last turn in which some particle is hit, and $`D=0`$ if there is none.

By [A, Theorem 1], and again by Section 4, at most one class survives; $`p=c+a`$ if S survives, $`p=c+ka`$ if O survives, and $`p\mid Ka`$ if none does. If S survives, let $`l`$ be the largest life in class S and $`E=\max(D,l-1)`$. In the other cases let $`E=D`$.

**Theorem 1.** *Assume (1). If $`E=0`$, then $`\ell=0`$. If $`E\ge1`$, then*

```math
\ell=Ec+\max_w\,(w+1+a\,C_w),
```

*where $`w`$ and $`C_w`$ are as follows, with $`f=f_w(E-1)`$.*

| survivor | $`w`$ runs over | $`C_w`$ |
|---|---|---|
| S, $`E\ge l`$ | the $`w`$ of class S that are hit in turn $`E`$ | $`2l-k-2+E+f(k-1)`$ |
| S, $`E=l-1`$ | all $`w`$ of class S with life $`l`$ | $`E(k+2)-k-1`$, and 4 more if $`m=2`$ |
| O | the $`w`$ of class O that are hit in turn $`E`$ | $`Ek-2(l_w-f)`$ |
| none | the $`w`$ that are hit in turn $`E`$ | $`Ek-2`$ for class O; $`l_w(k+1)+E-2k-1`$ for class S |

**Theorem 2.** *$`E\le k-1`$ for every $`a`$, $`j`$ and $`s`$, and $`E\le k-3`$ if $`j`$ is odd. Under (1), $`\ell\le(k+2)c`$. For $`j=k-2`$, $`s=1`$ and $`a\ge m+2`$ we have $`E=k-1`$ and $`\ell=(k-1)c-m`$.*

So the condition on $`c`$ is a constant times $`a`$, and the bound for $`\ell/c`$ does not depend on $`a`$. In [A] the corresponding numbers contain $`T=N(N+m)`$ with $`N=a/\gcd(a,s)`$.

**Corollary 3.** *Fix $`k`$ and $`j`$. Let $`\Phi`$ be the set of fractions in $`[0,1]`$ with denominator at most $`k`$. On each open interval between neighbours of $`\Phi`$, and at each point of $`\Phi`$, the survivor and $`E`$ are constant as functions of $`s/a`$, and $`\ell=Ec+ua-vs`$ with integers $`u,v`$ on an interval, and $`\ell=Ec+ua`$ with a rational $`u`$ at a point.*

So for every even $`k`$ the preperiod is given by a finite table, which a program can write down. This answers the first open point of [A, Section 11].

## 2 The sequence of signs

We use the particles, turns, states, anchors and signs of [A, Section 5]. In turn $`t`$ the particle $`w`$ visits the column $`w+(t+1)s`$, and the visitor of this column in turn $`t-1`$ was $`w'=w+s`$. In [A] the following is shown. In turn 0 the particle $`w`$ gets the class and the life above, and the sign of its column becomes 1 for class S and $`-1`$ for class O, also if the life is 0. In a turn $`t\ge1`$, a particle that arrives with a positive remaining life loses one unit if the sign of the column is that of the other class. In each case it leaves the sign of its own class. A particle without remaining life changes nothing.

Let $`\Sigma_w`$ be the sequence of the signs that $`w`$ leaves in turns $`0,1,2,\dots`$, written with the letters O and S.

**Lemma 4.** *$`B_w(t)`$ is the number of letters S among the first $`t`$ terms of $`\Sigma_w`$, and $`f_w(t)`$ is the loss of $`w`$ in the turns up to $`t`$.*

*Proof.* In turn $`t\ge1`$ the particle $`w`$ sees the term with index $`t-1`$ of $`\Sigma_{w'}`$. This gives the statement on $`f_w`$. Let $`l=l_w`$ and let $`\theta`$ be the least number such that the first $`\theta`$ terms of $`\Sigma_{w'}`$ contain $`l`$ letters of the other class; $`\theta=\infty`$ if there are fewer than $`l`$, and $`\theta=0`$ for $`l=0`$. The particle arrives alive in the turns $`1,\dots,\theta`$. So the first $`\theta+1`$ terms of $`\Sigma_w`$ are the letter of $`w`$, and from index $`\theta+1`$ on, the term with index $`t`$ of $`\Sigma_w`$ is the term with index $`t-1`$ of $`\Sigma_{w'}`$. Let $`B`$ count the letters S.

Class O. If $`t\le\theta`$, then $`B_w(t+1)=0`$ and $`B_{w'}(t)\le l`$. If $`t\ge\theta`$, the first $`\theta`$ terms of $`\Sigma_{w'}`$ contain exactly $`l`$ letters S, and $`B_w(t+1)=B_{w'}(t)-l\ge0`$.

Class S. If $`t\le\theta`$, then $`B_w(t+1)=t+1`$, and the first $`t`$ terms of $`\Sigma_{w'}`$ contain at most $`l`$ letters O, so $`B_{w'}(t)+l+1\ge t+1`$. If $`t\ge\theta`$, then $`l`$ letters O are replaced by S and one letter S is added, so $`B_w(t+1)=B_{w'}(t)+l+1\le t+1`$. ∎

If the letters O and S are exchanged, $`t-B_w(t)`$ satisfies the same rules. We call this *duality*.

## 3 The word of the classes

Number the particles of one orbit by $`n\in\mathbb Z`$ such that $`n-1`$ is the predecessor $`w'`$ of $`n`$. Suppose that $`s>0`$ and $`j<k`$. Then both classes occur, all particles of class O have the same life $`l_O`$, and all particles of class S have the same life $`l_S`$:

- $`j=2i`$: $`l_O=i`$, $`l_S=m-i`$. Put $`W=m+1`$. The proportion of class S is $`\sigma=1-s/a`$.
- $`j=2i+1`$: $`l_O=i`$, $`l_S=m-1-i`$. Put $`W=m`$. The proportion of class S is $`\sigma=s/a`$.

In both cases $`l_O+l_S+1=W`$. The classes are read from a rotation by $`s`$ and an interval of length $`s`$, so among any $`L`$ consecutive particles there are $`\lfloor L\sigma\rfloor`$ or $`\lceil L\sigma\rceil`$ of class S. Let $`\delta=-l_O`$ for class O and $`\delta=l_S+1`$ for class S. The sum of $`\delta`$ over $`L`$ consecutive particles with $`q`$ of class S is $`Wq-Ll_O`$.

For $`s=0`$ there is only one class, and for $`j=k`$ all particles have class S. In these cases there is no loss, $`D=0`$, and $`E\le m-1`$.

## 4 Proof of Theorem 2, first part

Let $`T=2W-3`$. This is $`k-1`$ for even $`j`$ and $`k-3`$ for odd $`j`$, and $`T\ge W-1`$. Let $`s>0`$ and $`j<k`$.

**(a) If $`W\sigma\ge l_O`$, then every particle of class O has lost its life by turn $`T`$.** Let $`n`$ have class O. We show $`B_{n-1}(T)\ge l_O`$. Among the $`W`$ particles that end with $`n`$ there are at least $`\lfloor W\sigma\rfloor\ge l_O`$ of class S, and $`n`$ is not one of them. So the sum of $`\delta`$ over the $`W-1`$ particles before $`n`$ is at least $`Wl_O-(W-1)l_O=l_O`$. We follow (2) back through these particles, from $`B_{n-1}(T)`$ to a value at the time $`T-(W-1)\ge0`$. If the minimum in (2) is never attained by $`t+1`$ only, then $`B_{n-1}(T)\ge l_O`$, since the maximum with 0 can only increase the value. Otherwise let $`n-1-h`$ be the last particle where the value is $`t+1`$, with $`0\le h\le W-2`$. The value there is $`T-h`$. Let $`q`$ be the number of particles of class S among the $`h`$ particles $`n-h,\dots,n-1`$. Then $`B_{n-1}(T)\ge T-h+Wq-hl_O`$. Since $`n`$ has class O, $`q`$ is also the number for the $`h+1`$ particles that end with $`n`$, so $`q>(h+1)\sigma-1`$ and $`Wq>(h+1)l_O-W`$, hence $`Wq\ge(h+1)l_O-W+1`$. So $`B_{n-1}(T)\ge T-h-W+1+l_O\ge l_O`$.

**(b)** By duality, if $`W(1-\sigma)\ge l_S`$, that is $`W\sigma\le l_O+1`$, then every particle of class S has lost its life by turn $`T`$.

**(c) If $`W\sigma<l_O`$, no particle of class O is hit after turn $`T`$.** Any $`W`$ consecutive particles contain at most $`\lceil W\sigma\rceil\le l_O`$ of class S, so the sum of $`\delta`$ over them is at most 0. Let $`\beta_n\ge0`$ be the maximum of 0 and the sums of $`\delta`$ over the intervals that end with $`n`$. Without the minimum, (2) gives $`B_n(t)\le\beta_n`$ for all $`t`$. If $`\beta_n>0`$, it is attained on an interval $`[n_0,n]`$ of length at most $`W-1`$, because the first $`W`$ particles of a longer interval can be left out, and an interval of length $`W`$ has a sum $`\le0`$.

We show $`B_n(T)\ge\beta_n`$. This is clear for $`\beta_n=0`$. Otherwise follow (2) through $`[n_0,n]`$. If $`t+1`$ is not needed as the minimum, then $`B_n(T)\ge\beta_n`$. If $`h\in[n_0,n]`$ is the last particle where the value is $`t+1`$, then $`B_n(T)\ge T-(n-h)+\sum_{h<i\le n}\delta_i`$, and this is at least $`\beta_n`$ if $`\sum_{n_0\le i\le h}\delta_i+(n-h)\le T`$. An interval of length $`L`$ has a sum $`Wq-Ll_O`$ with $`q<L\sigma+1<Ll_O/W+1`$, so the sum is less than $`W`$. Hence the left side is at most $`(W-1)+(W-2)=T`$.

So $`B_n(t)=\beta_n`$ for $`t\ge T`$, and $`\Sigma_n`$ has only the letter O from index $`T`$ on. A particle of class O that is hit in turn $`t`$ sees the letter S with index $`t-1`$. So $`t\le T`$.

**(d)** By duality, if $`W\sigma>l_O+1`$, no particle of class S is hit after turn $`T`$.

*Conclusion.* If $`W\sigma<l_O`$, then (b) and (c) give $`D\le T`$, and class O survives: otherwise $`B_{n-1}(t)\ge l_O`$ for all $`n`$ of class O and large $`t`$, the maximum with 0 is never needed, and the limit $`\beta_n`$ of $`B_n(t)`$ would change by $`\sum\delta<0`$ along one period of the word, although it is periodic. The case $`W\sigma>l_O+1`$ is dual. If $`l_O\le W\sigma\le l_O+1`$, then no class survives, and $`D\le T`$. Inserting $`\sigma`$ gives the table of [A, Theorem 1] again. Finally $`l_S-1\le T`$. So $`E\le T`$ in all cases with $`j<k`$ and $`s>0`$, and $`E\le m-1\le k-1`$ for $`s=0`$ or $`j=k`$. For odd $`j`$ and $`s=0`$ there is only class O, and $`E=0`$.

**The bound for $`\ell`$.** By [A, Lemma 6], an alive particle of class S with index $`i`$ and second index $`u`$ raises $`i`$ or $`u`$ by 1 in each turn until $`i+u=m`$, and then keeps $`i+u=m`$. It starts with $`u=0`$ and $`i=m+1-l_w`$. So $`i+u=m`$ from turn $`l_w-1`$ on. Hence all states are constant after turn $`E\le k-1`$. The arguments of [A, Sections 5 and 6] now hold with $`T`$ replaced by $`k-1`$; condition (1) is the condition of [A, Theorem 1] for this value. They give the period and $`\ell\le(k+2)c`$. In particular, by (1), all changes in turn $`t`$ lie in bands $`J_t`$, and $`J_{t+1}`$ lies completely after $`J_t`$.

## 5 Where the output differs from the shifted input

Rows and coordinates are those of the input state, as in [A, Sections 3 and 4]: row 1 starts at the anchor $`A`$, and the place $`(r,x)`$ has the distance $`(r-1)K+x`$ from $`A`$.

**Lemma 5.** *Let a particle arrive with the alive state $`X`$ in a column of sign $`\varepsilon`$.*

1. *$`X=\mathbf S_{i,u}`$, $`\gamma=m-i-u`$. The last place $`y`$ of the visit with $`G(y)\ne u(y-1)`$ is $`A+\lambda`$ with $`\lambda=1`$ for $`\gamma=0`$ and $`\varepsilon=-1`$; $`\lambda=(u+1)(k-1)`$ for $`\gamma=1`$, except that $`\lambda=k+3`$ for $`m=2`$ and $`X=\mathbf S_{1,0}`$; $`\lambda=2k-1+u(k-1)`$ for $`\gamma\ge2`$. For $`\gamma=0`$ and $`\varepsilon=1`$ there is no such place.*
2. *$`X=\mathbf O_i`$. The last place with $`G(y)\ne u(y-k)`$ is $`A+k+1`$ for $`\varepsilon=1`$. For $`\varepsilon=-1`$ there is no such place.*
3. *The last place with $`G(y)\ne G(y-K)`$ is $`A+\mu`$ with $`\mu=2K`$ for $`\mathbf O_1`$, $`\varepsilon=-1`$; $`\mu=2K+2`$ for $`\mathbf O_2`$, $`\varepsilon=1`$; $`\mu=2k+1`$ for $`\mathbf S_{m-1,u}`$, $`\varepsilon=-1`$; $`\mu=k+2`$ for $`\mathbf S_{m,0}`$, $`\varepsilon=1`$. For $`\mathbf O_1`$, $`\varepsilon=1`$, and for $`\mathbf S_{m,0}`$, $`\varepsilon=-1`$, there is no such place.*

*Proof.* (1) Let first $`\varepsilon=1`$. After a move by one place the output is the state $`X'=\mathbf S_{i,\min(u+1,m-i)}`$ with row 1 at the same place as in $`X`$. So $`\lambda-1`$ is the last place where the states $`X'`$ and $`X`$ differ. For $`\gamma=0`$ they are equal. Let $`R_u=(10)^{i-1}1(23)^{m-u-i}2(01)^u0`$ be row $`u+1`$ of $`\mathbf S_{i,u}`$, $`u\ge1`$.

Let $`\gamma\ge2`$. Row $`u+2`$ is $`R_{u+1}`$ in $`X'`$. In $`X`$ it is $`T_{2i-1}=(10)^{i-1}12(01)^{m-i}0`$, or $`13(01)^{m-1}0`$ for $`(i,u)=(1,0)`$. The last 2 of $`R_{u+1}`$ is at $`x=2i-1+2(\gamma-1)`$, where the row of $`X`$ has the letter 1; after it both rows are equal. The rows after row $`u+2`$ are $`T_{2i-1}`$ in both states. So $`\lambda-1=(u+1)K+2i+2\gamma-3=(u+1)K+k-2u-3=2k-2+u(k-1)`$.

Let $`\gamma=1`$. Then $`R_{u+1}=T_{2i-1}`$, so the rows from row $`u+2`$ on are equal, except for $`\mathbf S_{1,0}`$ with $`m=2`$, where row 2 is $`13010`$ in $`X`$ and $`12010`$ in $`X'`$; this gives $`\lambda-1=K+1`$. Otherwise the last difference is in row $`u+1`$. For $`u\ge1`$ this row is $`T_{2i+1}=(10)^i12(01)^{m-i-1}0`$ in $`X'`$ and $`(10)^{i-1}1232(01)^u0`$ in $`X`$. They differ at $`x=2i`$ (1 and 3) and are equal after it. For $`u=0`$ we have $`i=m-1`$, and the rows are $`2(01)^{m-1}20`$ and $`2(01)^{m-2}2320`$, which differ last at $`x=2m-2=2i`$. So $`\lambda-1=uK+2i=uK+k-2u-2=(u+1)(k-1)-1`$.

Let now $`\varepsilon=-1`$. By [A, Section 4], the outputs for the two signs differ only at the places 0 and 1 of row 1. For $`\gamma\ge1`$ the place found above is after them, so $`\lambda`$ is the same. For $`\gamma=0`$ the output for $`\varepsilon=1`$ is the shifted input, and the last difference between the two outputs is at $`x=1`$.

(2) By [A, Section 4.2] and the end of its proof, the output for $`\varepsilon=-1`$ is the state $`X`$ moved by $`k`$. By [A, Sections 4.1 and 4.2], the outputs for $`\varepsilon=1`$ and $`\varepsilon=-1`$ have the rows 2 equal to $`1(23)^{i-1}2(01)^{m-i}0`$ and $`(32)^i(01)^{m-i}0`$, which differ only at $`x=0`$, and the rows from row 3 on are equal. This is the distance $`K`$.

(3) We compare consecutive rows of the output in [A, Section 4]. *Class O:* row 3 is $`T_{2i-1}=(10)^{i-1}12(01)^{m-i}0`$. Row 2 is $`(32)^i(01)^{m-i}0`$ for $`\varepsilon=-1`$ and $`1(23)^{i-1}2(01)^{m-i}0`$ for $`\varepsilon=1`$. The last difference is at $`x=2i-2`$, that is at the distance $`2K+2i-2`$, except for $`i=1`$, $`\varepsilon=1`$, where the rows are equal; in that case also rows 0, 1 and 2 are equal. *Class S:* for $`\varepsilon=-1`$ and $`i=m`$ all rows are $`T_k`$. For $`\varepsilon=1`$ and $`i=m`$, row 1 is $`12(01)^{m-1}2`$ and row 2 is $`T_k=(01)^m2`$; the last difference is at $`x=1`$, at the distance $`K+1`$. For $`i=m-1`$ the last row that differs from its predecessor is row 2 for $`u=0`$, and also for $`u=1`$: it is $`T_{k-2}=(01)^{m-1}201`$, by (b) or (a) of [A, Section 4.4], and row 1 ends with $`012`$. The last difference is at $`x=k`$, at the distance $`K+k`$. ∎

For turn 0 the input starts at the place $`e_x`$ and has type $`k`$. We measure from $`e_x`$.

**Lemma 6.** *Let a particle get the life 1 in turn 0. The last place with $`G(y)\ne G(y-K)`$ in its column in turn 0 is $`e_x+2k-1`$ for class O and $`e_x+2`$ for class S. (Before $`e_x`$, the letters are those of the column before turn 0.)*

*Proof.* Class O with life 1 has $`P=k-3`$ in [A, Lemma 7]. By [A, Section 4.5], row 0 is $`(10)^{m-2}12320`$ and row 1 is $`T_{k-1}=(10)^{m-1}120`$; they differ last at $`x=k-2`$, and all later rows are equal to row 1. Class S with life 1 has $`P=2`$. Then all rows from row 0 on are $`T_0`$, and the row before is $`T_2=012(01)^{m-1}`$, which differs from $`T_0`$ last at $`x=2`$. ∎

## 6 Proof of Theorem 1

Let $`p_0=c+a`$, $`c+ka`$ or $`Ka`$ if S, O or no class survives. Then $`\ell-1`$ is the last $`n\ge0`$ with $`g(n)\ne g(n+p_0)`$, and $`\ell=0`$ if there is none.

**Anchors.** Let $`w`$ be in column $`x`$ in turn $`t`$. The sum of its delays is $`E_t`$ with $`aE_t=(t+1)c+w-x`$. If $`w`$ has class O, its anchor after turn 0 has the distance $`P=k-1-2l_w`$ from $`e_x`$; if it has class S, this distance is $`P-K=2l_w-K`$. By [A, Lemma 6], in each later turn the anchor moves by the delay and, for class O, by $`K+1`$ if $`w`$ is hit and $`k`$ if not; for class S by $`k`$ if it is hit and 1 if not. So after turn $`t`$ the anchor $`A`$ in the column $`x`$ satisfies

```math
aA=(t+1)c+w-x+a\Delta,\qquad \Delta=\begin{cases}k-1-2l_w+tk+2f_w(t)&\text{class O},\\ 2l_w-K+t+f_w(t)(k-1)&\text{class S}.\end{cases}\qquad\text{(3)}
```

**Class S survives.** Then $`G_x(y)=u(y-1)`$ holds outside of the visits in all columns with sign 1. If a column had sign $`-1`$ after its visit in turn $`E`$, the next particle of class S that arrives there alive would be hit after turn $`E`$, which is impossible. So from turn $`E`$ on all signs are 1, and there is no difference after the visits in turn $`E`$. Particles that arrive in turn $`E`$ alive and of class O, or that arrive dead in a column of sign $`-1`$, do not exist for the same reason. So the last differences come from particles of class S, by Lemma 5 (1), if there are any in turn $`E`$; they come after all differences of earlier turns, since the bands $`J_t`$ are ordered.

Let $`E\ge1`$, and let $`w`$ arrive in turn $`E`$ with the state $`\mathbf S_{i,u}`$. It was not hit in $`E-1-f`$ of the turns $`1,\dots,E-1`$, where $`f=f_w(E-1)`$. Before $`i+u=m`$ is reached, $`i+u`$ grows by 1 in each turn. So $`\gamma=m-i-u=\max(0,l_w-E)`$. If $`E\ge l_w`$, then $`\gamma=0`$, and there is a difference if and only if $`w`$ is hit. Let the input column be $`x'`$. The place $`y`$ of the output with the distance $`\lambda`$ from the anchor corresponds to $`n+p_0`$ with $`n=a(A+\lambda-1)+x'`$, where $`A`$ is the anchor in the column $`x'`$ after turn $`E-1`$. By (3), $`n+1=Ec+w+1+a(\Delta+\lambda-1)`$.

- $`E\ge l`$: $`\lambda=1`$ and $`\Delta=2l-K+E-1+f(k-1)`$. This gives the first row of the table. (The particles with a life less than $`l`$ exist only for $`j=k`$, have life 0, and are never hit.)
- $`E=l-1`$: for $`l_w=l`$ we have $`\gamma=1`$ and $`u=E-1-f`$, so $`\lambda=(E-f)(k-1)`$, or $`k+3`$ for $`m=2`$ (then $`E=1`$ and $`f=0`$, because $`l\le2`$). So $`\Delta+\lambda-1=2l-K+E-1+E(k-1)-1`$, and with $`l=E+1`$ this is $`E(k+2)-k-1`$; for $`m=2`$ it is $`k+3-(k-1)=4`$ more.

If $`E=0`$, then $`l\le1`$, all signs are 1 after turn 0, and no particle has class O. A particle of life 1 has $`P=2`$, and row 0 and the later rows of its column are $`T_0`$ from $`e_x`$ on, while the input is $`T_k,T_k,\dots`$. So $`G(y)=u(y-1)`$ for all $`y>e_x`$. Particles of life 0 have $`P=0`$, with the same conclusion. So $`\ell=0`$.

**Class O survives.** In the same way, all signs are $`-1`$ from turn $`E`$ on, and the last differences in turn $`E`$ come from the particles of class O that are hit, with $`\lambda=k+1`$. So $`n+1=Ec+w+1+a(\Delta+\lambda-k)`$ with $`\Delta=k-1-2l_w+(E-1)k+2f`$. This is the third row. If $`E=0`$, all particles have class O and all signs are $`-1`$ after turn 0. For $`P=2t+1`$ the rows of the output from row 1 on are $`T_{k-1}`$, and the last letter of row 0 is 0. This is the input moved by $`k`$, so $`\ell=0`$.

**No class survives.** After turn $`E`$ all particles are dead. If $`E=0`$, all particles have life 0, every column keeps its type for all $`y`$, and $`\ell=0`$. Let $`E\ge1`$. The particles that are alive after turn $`E-1`$ have remaining life 1 and are hit in turn $`E`$. In turn $`E`$ they arrive as $`\mathbf O_1`$ with $`\varepsilon=1`$ or as $`\mathbf S_{m,0}`$ with $`\varepsilon=-1`$, so there is no difference, by Lemma 5 (3). So the last differences come from the visits in turn $`E-1`$ of the particles that are alive after it. If the output has the last difference at the distance $`\mu`$ from the input anchor $`A`$, then $`n+p_0=a(A+e_x+\mu)+x`$, and by (3), with $`t=E-2`$ for the anchor, $`n+1=Ec+w+1+a(\Delta+\mu-K)`$. Let $`E\ge2`$ and $`l=l_w`$.

- Class O, not hit in turn $`E-1`$: the state is $`\mathbf O_1`$, $`\mu=2K`$, $`f_w(E-2)=l-1`$, $`\Delta=k-1-2l+(E-2)k+2(l-1)=(E-1)k-3`$. So $`\Delta+\mu-K=Ek-2`$.
- Class O, hit in turn $`E-1`$: the state is $`\mathbf O_2`$, $`\mu=2K+2`$, $`f_w(E-2)=l-2`$, and $`\Delta`$ is smaller by 2. The result is the same.
- Class S, not hit in turn $`E-1`$: the state is $`\mathbf S_{m,0}`$, $`\mu=k+2`$, $`f_w(E-2)=l-1`$, $`\Delta=2l-K+E-2+(l-1)(k-1)`$. So $`\Delta+\mu-K=l(k+1)+E-2k-1`$.
- Class S, hit in turn $`E-1`$: the state is $`\mathbf S_{m-1,u}`$, $`\mu=2k+1`$, $`f_w(E-2)=l-2`$. $`\Delta`$ is smaller by $`k-1`$ and $`\mu`$ is larger by $`k-1`$. The result is the same.

For $`E=1`$, Lemma 6 gives $`n+1=a(e_x+\mu-K)+x+1=c+w+1+a(\mu-K)`$ with $`\mu=2k-1`$ for class O and $`\mu=2`$ for class S, where the life is 1. These are $`Ek-2`$ and $`l(k+1)+E-2k-1`$ again. ∎

**The slope $`k-1`$ occurs.** Let $`j=k-2`$, $`s=1`$ and $`a\ge m+2`$. Then $`w=a-1`$ has class O with life $`m-1`$, and all others have class S with life 1. Since $`(m+1)s<a`$, class S survives. Number the particles from $`n=0`$ for $`w=a-1`$; then $`n=h`$ is $`w=a-1-h`$. We claim $`\Sigma_0=O^mS^\infty`$, $`\Sigma_h=S^{2h}O^{m-h}S^\infty`$ for $`1\le h\le m`$, and $`\Sigma_h=S^\infty`$ for $`m\le h\le a-1`$. By the proof of Lemma 4, the term of $`\Sigma_h`$ with index $`t`$ is determined by the terms of $`\Sigma_{h-1}`$ with smaller indices, where $`\Sigma_{-1}=\Sigma_{a-1}`$. So by induction on $`t`$ it is enough that the claimed sequences satisfy the rule of that proof. For $`h=0`$: $`\Sigma_{a-1}=S^\infty`$ because $`a-1>m`$, so $`\theta=m-1`$, and $`\Sigma_0=O^mS^\infty`$. For $`1\le h\le m`$: in $`\Sigma_{h-1}`$ the first O has the index $`2h-2`$, so $`\theta=2h-1`$; the first $`2h`$ terms of $`\Sigma_h`$ are S, and the rest is $`\Sigma_{h-1}`$ without its first $`2h-1`$ terms, which is $`O^{m-h}S^\infty`$. For $`h>m`$ there is no O. So $`n=h`$ with $`1\le h\le m`$ sees its first letter O in turn $`2h-1`$, and $`E=2m-1=k-1`$. Only $`h=m`$ is hit in this turn, with $`w=a-1-m`$, $`l=1`$ and $`f=0`$. So $`C_w=2-k-2+k-1=-1`$ and $`\ell=(k-1)c+(a-m)-a=(k-1)c-m`$. ∎

## 7 Proof of Corollary 3

By Theorem 2, everything in Theorem 1 is determined by the turns up to $`k-1`$. The values $`B_w(t)`$ and $`f_w(t)`$ for $`t\le k-1`$ depend on the classes of $`w,w+s,\dots,w+(k-1)s`$, that is on whether $`(w+hs)\bmod a<s`$ for $`1\le h\le k`$. So they depend only on the position of $`w`$ relative to the cuts $`Q_h=(-hs)\bmod a`$, $`0\le h\le k`$. We have $`Q_h=a\lceil hs/a\rceil-hs`$. If $`s/a`$ is in an open interval between neighbours of $`\Phi`$, then the cuts are different from each other, their order is fixed, and all numbers $`\lceil hs/a\rceil`$ are fixed. So the set of patterns that occur is fixed, and with it the survivor, $`D`$ and $`E`$. The numbers $`C_w`$ are constant on each arc between neighbouring cuts. Since $`1\le w+1\le a`$, the maximum in Theorem 1 is attained on the arcs with the largest $`C_w`$, at the largest $`w`$ in these arcs, where $`w+1`$ is a cut or $`a`$. This is a linear form in $`a`$ and $`s`$ with integer coefficients. At a point $`s/a=p'/q'`$ of $`\Phi`$ in lowest terms, all cuts are multiples of $`a/q'`$, and the same argument gives a rational multiple of $`a`$. ∎

## 8 Checks and literature

**Numerical checks** (not used in the proofs). Where a modified input was also tried, to see that the check can fail, this is stated here or in the saved outputs.

- Lemma 4 against a direct simulation of the rules: all 4,680 cyclic words of length at most 4 with lives at most 3, and 4,000 random words. No difference. Without the term $`+1`$ in (2), 7,620 of the 8,680 words fail.
- Survivor and $`E`$ against the state machine of [A]: 18,972 residues with $`4\le k\le20`$. No difference. The largest $`E`$ for each of these $`k`$ was $`k-1`$ for even $`j`$ and $`k-3`$ for odd $`j`$.
- The intermediate statements of Section 4, with $`T=2W-3`$, for 53,300 words with $`2\le W\le10`$. No failure. With $`T-1`$ in place of $`T`$ there are failures for each of these $`W`$.
- Lemma 5 (1), (2) against the mex rule for all states with $`2\le m\le12`$, the same for a general form of (3), and Lemma 6: no difference.
- Theorem 1 against the least preperiod from a direct computation of $`g`$, for 750 residues with $`k=4,6,8,10,12`$ and $`a\le10,7,5,3,3`$, at values of $`c`$ from $`a((k+1)(k+2)+(m+5)(k+1)+2)+1`$ on, which is less than (1) requires. No difference. With $`C_w+1`$ in place of $`C_w`$, 600 residues fail.
- Theorem 1 against all 284 rows of the tables of [A, Theorem 4] for $`k=4,6,8,10`$, for all $`a\le40`$: 26,103 residues, no difference. So the tables, which were obtained by a computer-assisted proof, agree with the formula.
- Corollary 3 for $`4\le k\le12`$ and $`a\le60`$ ($`a\le40`$ for $`k\ge10`$): 2,524 ranges, counting the points of $`\Phi`$, with 58,110 residues. No violation.
- The example in Theorem 2: 162 cases with the formula, 9 of them also with a direct computation at smaller $`c`$. No difference.

The reviewer checked Lemmas 5 and 6 for $`2\le m\le24`$ with a separate program, and compared the preperiods from Theorem 1 with a separate direct computation for all residues with $`4\le k\le20`$ and $`a\le12`$ (9,126 games), again at values of $`c`$ below (1). There was no difference (report ANS-524; `codex_checks/`).

**Literature.** On 2026-12-24 we searched DataCite (five queries), arXiv and the web. We did not find a formula for the preperiod of $`\lbrace a,ka,c\rbrace`$ for general $`a`$ and even $`k`$, or the bound of Theorem 2. This was a limited search, and we do not claim novelty. Related work that we read in part (statements, not proofs):

- For $`a=1`$ the preperiod and the period were known: Zhang [Z, Example 2.4(3) for $`k=4`$, and Proposition 2.5 for $`k\ge6`$] gives both for $`\lbrace1,k,c\rbrace`$, $`k`$ even, and the slopes of $`\ell`$ go up to $`k/2-1`$. Theorem 1 agrees with this for $`4\le k\le30`$, for three values of $`c`$ in each residue class modulo $`k+1`$ (756 games). The exception in the source for $`k=4`$, $`c\equiv0`$, corresponds to the term 4 for $`m=2`$ in Theorem 1.
- L. Eriksson, 10.5281/zenodo.24641740, gives period and preperiod for $`\lbrace1,k,M(k-1)-1\rbrace`$ with $`k\ge6`$ even and $`M\ge2`$. This is the case $`a=1`$ and $`c\equiv-1`$ modulo $`k-1`$. Our formula agrees with it for the 2,776 pairs $`(k,M)`$ with $`6\le k\le16`$ that we compared.
- A. Brink, 10.5281/zenodo.24485895, gives period and preperiod for $`\lbrace a,3a-1,c\rbrace`$, $`a\ge3`$, $`c>(a-1)(4a-1)`$. Here $`b`$ is not a multiple of $`a`$.
- M. Jo, 10.5281/zenodo.25294953 with the Lean sources 10.5281/zenodo.25242933, treats $`\lbrace a,a+p,2p-a\rbrace`$ with $`p>2a`$. For $`a+p=ka`$ the third move is $`(2k-3)a`$, which is far below (1).
- QingCaiA, 10.5281/zenodo.25131891, treats a region with $`2a<b<c<3a`$, which contains no pair with $`b=ka`$, $`k`$ an integer.

## 9 Open points

- Condition (1) is not the best possible.
- The case $`k=2`$ is not covered by the proof; there the preperiod is known [Z, Proposition 3.1].

## 10 Provenance, programs and data

The statements, proofs and programs are by Claude. The reviewer noted that $`M\ge2`$ was missing in the entry on Eriksson. `programs/` contains the programs, `data/` the tables of [A] that are used for the comparison and the saved outputs, and `codex_checks/` programs written by the reviewer. The Lean files, written by Claude, are in the folder of [A]. `README.md` lists the evidence for each claim, the review status and the commands. The command `python3 formula.py k a c` prints the preperiod of one game.

## References

- [A] Report AMR-2026-035: Subtraction games {a, ka, c}: the period for all large c, and Zhang's linearity conjecture for the bases {a, ka} (2026).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, *Theoretical Computer Science* 985 (2024), 114350; author's version of 2025-07-30.
