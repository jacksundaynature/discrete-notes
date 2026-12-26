# Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band

2026-12-24 (version 2)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-near-odd-multiple-odd-band/).
> **Status.** AMR-2026-048. Written by an AI system (Anthropic Claude), and reviewed by another AI system (OpenAI Codex). Report ANS-576 is about this text. It found Theorems 1, 2 and 3 proved under their stated hypotheses, and found one error of scope in an explanation in Section 1 (on the bound $`C`$), which has been corrected here. **It has limits**: the reviewer read our proofs before deriving every step, so the review was not blind; it did not run our full set of programs again, but compared parts of the results with programs of its own; and it did not check the literature. Reports ANS-564, ANS-567 and ANS-570 were about earlier notes (not published here) with the results of Sections 2 to 9; the gaps that they found are repaired in this text. The changes made after ANS-576, listed in `README.md`, **have not been reviewed**. Version 2 only adds a sentence in Section 1, a sentence at the end of Section 14 and a reference to the sequel AMR-2026-056; this was not reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 13 says what was read and searched.

## Abstract

Let $`b=(2N-1)a\pm D`$ with $`1\le D\lt a`$. We consider the subtraction game with the moves $`a,b,c`$ for large $`c`$. Part I (AMR-2026-046) gives the period and the preperiod when the residue $`r`$ of $`c`$ modulo $`h=a+b`$ has at least the distance $`D`$ from the odd multiples of $`a`$, on one side. Here we treat the residues at a distance $`y\le D`$ on the same side, $`r=(2I+1)a\pm y`$; for the lower sign we assume that $`N\ge2`$ and that $`I\le N-2`$ or $`2D-y\le a`$. The least period is $`b+c`$, $`h`$ or $`a+c`$ according to whether $`Ny`$ is smaller than $`ID`$, between $`ID`$ and $`(I+1)D`$, or larger than $`(I+1)D`$; at the two boundaries it is an explicit divisor of $`h`$. In the middle case and on the boundaries we also give the preperiod for $`c\ge2Nh`$ (for the lower sign only if $`a\ge2D`$), up to a finite computation that involves only $`N,D,I,y`$. The proof replaces the game by a recurrence for two integer sequences, in which $`a`$ does not occur, and then by the iteration of a median map on $`N`$ integers.

## 1 Results

The Grundy sequence of the moves $`a,b,c`$ is $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$ for $`n\ge0`$, where terms with a negative argument are left out. Let $`\ell`$ be its least preperiod and $`p`$ its least period. Throughout, $`\sigma=\pm1`$ and

```math
\begin{gathered}
N\ge1,\quad 1\le D\le a,\quad b=(2N-1)a+\sigma D,\quad h=a+b=2Na+\sigma D,\\
0\le I\le N-1,\quad 0\le y\le D,\quad c=Mh+r,\quad r=(2I+1)a+\sigma y,\quad M\ge2.
\end{gathered}\qquad\text{(1)}
```

For $`\sigma=-1`$ we assume in addition that $`N\ge2`$, $`D\lt a`$, and

```math
I\le N-2\quad\text{or}\quad 2D-y\le a .\qquad\text{(2)}
```

The number $`D`$ is the $`\delta`$ of Part I. We do not assume that $`a`$ and $`D`$ are coprime.

**Theorem 1.** *Fix $`a,N,\sigma,D,I,y`$ as in (1), (2). There is a number $`C`$, which may depend on all of them, such that for all $`c\ge C`$ with $`c\equiv r`$ modulo $`h`$ the least period of $`g`$ is*

| | condition | $`p`$ |
|---|---|---|
| (B) | $`Ny\lt ID`$ | $`b+c`$ |
| (H) | $`Ny=ID`$ | $`\gcd(a+b,\,b+c)=h\gcd(N,I)/N`$ |
| (H) | $`ID\lt Ny\lt(I+1)D`$ | $`a+b=h`$ |
| (H) | $`Ny=(I+1)D`$ | $`\gcd(a+b,\,a+c)=h\gcd(N,I+1)/N`$ |
| (A) | $`Ny\gt(I+1)D`$ | $`a+c`$ |

*Moreover there is an integer $`i\ge0`$ with $`\ell(c+h)=\ell(c)+ih`$ for all such $`c`$.*

Here $`\gcd(N,0)=N`$. Note that $`\ell`$ is affine in $`c`$ with the integer slope $`i`$; it is the increment for the step $`h`$, not the slope, that is a multiple of $`h`$.

In terms of $`r`$: as $`h/N=2a+\sigma D/N`$, the first condition is $`\sigma r\lt\sigma(I\cdot\frac hN+a)`$ and the last one is $`\sigma r\gt\sigma((I+1)\frac hN-a)`$.

For the second theorem we need a small auxiliary process. Put $`D`$ *packets* on the cells $`1,\dots,D`$ of $`\mathbb Z/D`$, one on each. The packet from the cell $`w`$ has at first the value $`N-I-1`$ if $`w\le y`$ and $`-I`$ if $`w\gt y`$, and the cell $`w`$ has the bit $`1`$ if $`w\le y`$ and $`0`$ if $`w\gt y`$. In each step all packets move by $`+y`$. A positive packet that comes to a cell with bit $`0`$ changes the bit to $`1`$ and decreases by $`1`$; a negative packet that comes to a cell with bit $`1`$ changes the bit to $`0`$ and increases by $`1`$; otherwise nothing changes. In the case (H) all packets are $`0`$ after finitely many steps (Section 9). Let $`T`$ be the least number of steps after which this is so. If $`T\ge1`$, let $`W^+`$ and $`W^-`$ be the sets of the starting cells of the packets that are positive and negative after $`T-1`$ steps.

**Theorem 2.** *Assume (1), (2), the case (H), and $`a\ge2D`$ if $`\sigma=-1`$. Let $`M\ge\max(N,T)+2`$; by Theorem 3 below, $`M\ge2N`$ is enough. Then $`p`$ is as in Theorem 1. If $`T=0`$, then $`\ell=0`$. If $`T\ge1`$, then $`\ell`$ is the larger one of the following two numbers, or the only one that exists:*

| | if $`W^-\ne\emptyset`$ | if $`W^+\ne\emptyset`$ |
|---|---|---|
| $`\sigma=+1`$ | $`T(b+c)-a-y-(D-\max W^-)`$ | $`T(a+c)+(N-I-3)h+2a`$ |
| $`\sigma=-1`$ | $`T(b+c)-2a+D`$ | $`T(a+c)+(N-I-3)h+a+y+1-\min W^+`$ |

For $`\sigma=-1`$ and $`D\lt a\lt2D`$ the formula also holds in all cases that we computed, except if $`N=2`$, $`I=0`$, $`T\ge1`$ and $`a\lt D+y`$; there $`\ell`$ was larger by exactly $`a`$ (Section 12). We have no proof for $`a\lt2D`$.

**Theorem 3.** *In the case (H) with $`N\ge2`$ we have $`T\le2N-3`$.*

So $`\max(N,T)+2\le2N`$. For $`N=1`$ we have $`T=0`$ and $`x_K=A_K=KD`$ for all $`K`$ (Section 2), so here $`M\ge2`$ is enough. In all cases that we computed, $`2N-3`$ is attained for each $`N`$ (Section 12).

**Example.** Let $`a=7`$, $`b=40`$, so $`N=3`$, $`\sigma=+1`$, $`D=5`$, $`h=47`$. The table gives $`p`$, and $`\ell`$ in the case (H), for the residues $`r`$ of $`c`$.

| $`r`$ | 7 | 8 | 9–12 | 21, 22 | 23 | 24 | 25, 26 | 35–38 | 39 | 40 |
|---|---|---|---|---|---|---|---|---|---|---|
| $`(I,y)`$ | (0,0) | (0,1) | (0,2–5) | (1,0–1) | (1,2) | (1,3) | (1,4–5) | (2,0–3) | (2,4) | (2,5) |
| $`p`$ | 47 | 47 | $`c+7`$ | $`c+40`$ | 47 | 47 | $`c+7`$ | $`c+40`$ | 47 | 47 |
| $`T`$ | 0 | 2 | | | 3 | 3 | | | 2 | 0 |
| $`\ell`$ | 0 | $`2c+28`$ | | | $`3c+109`$ | $`3c-12`$ | | | $`2c+69`$ | 0 |

**The bound $`C`$ may depend on $`a`$.** Theorem 1 allows this. If $`M=1`$ were allowed in (1), then no number $`C`$ that is the same for all $`a`$ would be possible: for $`N=3`$, $`D=1`$, $`I=0`$, $`y=1`$, $`M=1`$ we are in the row (A), but $`\lbrace a,5a+1,7a+2\rbrace`$ ($`a\ge1`$) has $`\ell=9a+2`$, $`p=4a+1`$, and $`\lbrace a,5a-1,7a-2\rbrace`$ ($`a\ge2`$) has $`\ell=8a-1`$, $`p=4a-1`$. But (1) requires $`M\ge2`$, and for this range the two families do not show that $`C`$ has to depend on $`a`$. They were found by the reviewer; the reports ANS-564 and ANS-567 have proofs for all these $`a`$, and we computed them for $`a\le100`$. We give no explicit bound in the rows (A) and (B). In the case (H), $`M\ge\max(N,T)+2`$, and so $`M\ge2N`$, is enough for $`p`$ also if $`\sigma=-1`$ and $`a\lt2D`$ (Sections 10 and 11).

**What has been reviewed.** Report ANS-576 is about this text and gives a verdict on each of the following points: Section 10 with Lemma 11 and Theorem 2; Lemmas 3 and 4 with the values $`2`$ and $`3`$; Lemma 7 in all three cases; the repairs of the gaps found in the earlier notes, with Lemma 8 and Section 8.5; Section 11 with Theorem 3; and Theorem 1. All were found proved or correct, except for the explanation on $`C`$ mentioned above. The report does not discuss the proofs of Lemmas 1, 2, 6, 9 and 12 one by one. Lemmas 1, 2, 6 and 9 were in the earlier notes, which were reviewed in ANS-564, ANS-567 and ANS-570; for Lemma 12 the report confirms the statement (23).

**What remains open for large $`c`$.** For $`\sigma=+1`$, Part I and Theorem 1 leave the residues with $`r\bmod2a`$ in $`(0,D)`$. For $`\sigma=-1`$ they leave those with $`r\bmod2a`$ in $`(2a-D,2a)`$ and those with $`r\gt h-D`$. The last ones include the residues that (2) excludes, and there the table is false in general: for $`\lbrace3,7,189\rbrace`$, with $`N=2`$, $`D=2`$, $`I=1`$, $`y=0`$, we have $`p=2`$, and the table would give $`196`$. The preperiod is open in the rows (A) and (B) if $`0\lt y\lt D`$. (For $`y=D`$ it is given in Part I. For $`y=0`$ and $`\gcd(a,b,c)=1`$ the game is purely periodic by [M, Table 1].) The preperiod in the rows (A) and (B), and in the row (H) for $`\sigma=-1`$, $`D\lt a\lt2D`$, is given in the sequel [III], for $`c\ge2Nh`$.

## 2 A recurrence without $`a`$

Put $`J=MN+I`$ and $`Y=MD+y`$. Then

```math
c=(2J+1)a+\sigma Y,\qquad J\ge2N,\qquad MD\le Y\le(M+1)D .
```

We define integers $`x_K,A_K`$ for $`K\ge0`$. Let $`x_{-1}=0`$, $`A_0=0`$, and

```math
\begin{gathered}
P_K=x_{K-N}+D,\quad P'_K=A_{K-N}+D\quad(K\ge N),\qquad Q_K=x_{K-J-1}+Y,\quad Q'_K=A_{K-J-1}+Y\quad(K\ge J+1),\\
A_K=\max(x_{K-1},P_K,Q_K),\qquad x_K=\min(A_K,P'_{K+1},Q'_{K+1}).
\end{gathered}\qquad\text{(3)}
```

Terms that are not defined are left out. Neither $`a`$ nor $`\sigma`$ occurs in (3). By induction,

```math
x_K=A_K=D\lfloor K/N\rfloor\quad(0\le K\lt J),\qquad x_J=A_J=MD. \qquad\text{(4)}
```

```math
x_{K-1}\le x_K\le A_K\le A_{K+1}. \qquad\text{(5)}
```

*Proof of (5).* Induction. We have $`A_K\ge x_{K-1}`$. If $`K\ge N`$, then $`P'_{K+1}\ge P'_K\ge x_{K-1}`$ by the definition of $`x_{K-1}`$; for $`K=N-1`$, $`P'_N=D\gt0=x_{N-2}`$. If $`K\ge J+1`$, then $`Q'_{K+1}\ge Q'_K\ge x_{K-1}`$; for $`K=J`$, $`Q'_{J+1}=Y\ge MD\ge x_{J-1}`$. So $`x_K\ge x_{K-1}`$. Each term of $`A_K`$ has a term of $`A_{K+1}`$ that is at least as large. $`\square`$

For $`N=1`$ we have $`I=0`$, $`J=M`$, and by induction $`x_K=A_K=KD`$ for all $`K`$: the long terms are $`Q_K=(K-1)D+y\le KD`$ and $`Q'_{K+1}=KD+y\ge KD`$, and $`P'_{K+1}=(K+1)D`$.

**Lemma 1.** *For $`(d,w)`$ in $`\lbrace(0,0),\ \pm(N-1,D),\ \pm(J,Y),\ (N-1-J,\,D-Y)\rbrace`$ and all $`i`$ with $`i,i+d\ge0`$ we have $`A_i+w\le x_{i+d}+D`$.*

We shall use it in the following form. Whenever the terms are defined,

```math
\begin{gathered}
A_K\le x_K+D,\qquad A_K,\,P'_K,\,Q'_K\le x_{K-1}+D,\\
A_{K-1}\le P_K+D,\qquad A_{K-1}\le Q_K+D,\qquad P'_K\le Q_K+D,\qquad Q'_K\le Q_K+D. 
\end{gathered}\qquad\text{(6)}
```

Here $`A_K\le x_{K-1}+D`$ follows from $`P_K\le P'_K`$, $`Q_K\le Q'_K`$, and the other parts are the lemma for the vectors $`(0,0)`$, $`(N-1,D)`$, $`(J,Y)`$, $`-(N-1,D)`$, $`-(J,Y)`$, $`(N-1-J,D-Y)`$. (The vector $`(J-N+1,Y-D)`$ is missing in the lemma. The statement for it is false in general, and it is not needed.)

*Proof of Lemma 1.* For $`N=1`$ we have $`x_K=A_K=KD`$ and $`J=M`$, and the claim is $`w\le(d+1)D`$, which is clear for the six vectors. Let $`N\ge2`$. Write $`\mathbf p=(N-1,D)`$, $`\mathbf q=(J,Y)`$, $`S=\lbrace0,\mathbf p,\mathbf q\rbrace`$, and $`s=(d_s,w_s)`$ for $`s\in S`$. By (3), $`A_i`$ ($`i\ge1`$) is the maximum of the $`x_{i-1-d_s}+w_s`$ with $`s\in S`$, $`i-1-d_s\ge0`$, and $`x_{i'}`$ is the minimum of the $`A_{i'-d_{s'}}+w_{s'}`$ with $`s'\in S`$, $`i'-d_{s'}\ge0`$. Let $`v=(d,w)`$ be one of the vectors, $`i'=i+d`$. We use induction on $`i+i'`$ for all $`v`$ together.

*$`i=0`$.* Then $`d\ge0`$. For $`v=0,\mathbf p`$ the claim is clear, and for $`\mathbf q`$ it is $`Y\le x_J+D`$, which is true by (4).

*$`i'=0`$.* The claim $`A_{-d}+w\le D`$ is $`A_{N-1}-D\le D`$ for $`-\mathbf p`$, $`A_J-Y\le D`$ for $`-\mathbf q`$, and $`A_{J-N+1}+D-Y\le D`$ for $`\mathbf p-\mathbf q`$. All are true by (4).

*$`i,i'\ge1`$.* We have to show for all admissible $`s,s'`$ that

```math
x_{i-1-d_s}+w_s+w\le A_{i'-d_{s'}}+w_{s'}+D. \qquad\text{(7)}
```

*Case $`s=s'`$.* If $`i'-d_s\ge1`$, then $`x_{i-1-d_s}\le A_{i-1-d_s}`$ and $`A_{i'-d_s}\ge x_{i'-1-d_s}`$, and (7) is the induction hypothesis. If $`i'=d_s`$, then $`i-1-d_s=-d-1`$, and (7) follows from the case $`i'=0`$ and $`x_{-d-1}\le A_{-d}`$.

*Case $`s\ne s'`$ and $`\min(i,i')\ge1+d_s+d_{s'}`$.* Then $`x_{i-1-d_s}\le A_{i-1-d_s-d_{s'}}+w_{s'}`$ and $`A_{i'-d_{s'}}\ge x_{i'-1-d_s-d_{s'}}+w_s`$, and (7) follows from the induction hypothesis for the same $`v`$.

*Case $`s\ne s'`$ and $`\min(i,i')\le d_s+d_{s'}`$.* Here we use (4), $`A\ge0`$, and the following: $`A_K\ge(M-1)D`$ for $`K\ge J-N+1`$; $`x_K\le P'_{K+1}`$ for $`K\ge N-1`$; $`x_K\le Q'_{K+1}`$ for $`K\ge J`$. In particular

```math
x_{2N-3}\le D,\qquad x_{J+N-2}\le Y,\qquad x_{2J-1}\le MD+Y,\qquad x_{2J-N}\le(M-1)D+Y.
```

We go through the six pairs $`(s,s')`$ and the six vectors $`v`$.

(a) $`s=0`$, $`s'=\mathbf p`$: $`\ x_{i-1}+w\le A_{i'-N+1}+2D`$, where $`i'\ge N-1`$, $`\min(i,i')\le N-1`$.

- $`v=0`$, $`\mathbf p`$, $`\mathbf q`$: $`i\le N-1`$, so $`x_{i-1}=0`$. For $`\mathbf q`$ the index on the right is $`i+J-N+1`$, and $`Y\le(M-1)D+2D`$.
- $`-\mathbf p`$: $`i'=N-1`$, $`i=2N-2`$, $`x_{2N-3}\le D`$. $`\ -\mathbf q`$: $`i'=N-1`$, $`i=J+N-1`$, $`x_{J+N-2}\le Y`$. $`\ \mathbf p-\mathbf q`$: $`i'=N-1`$, $`i=J`$, $`x_{J-1}\le Y`$.

(b) $`s=\mathbf p`$, $`s'=0`$: $`\ x_{i-N}+D+w\le A_{i'}+D`$, where $`i\ge N`$, $`\min\le N-1`$.

- $`0,\mathbf p,\mathbf q`$ do not occur, since $`i'\ge i\ge N`$. $`\ -\mathbf p`$: $`i\le2N-2`$, $`x_{i-N}=0`$. $`\ -\mathbf q`$: $`i-N\le J-1`$, $`MD-Y\le0`$. $`\ \mathbf p-\mathbf q`$: $`i\le J`$, $`x_{i-N}\le(M-1)D`$, and $`(M-1)D+2D-Y\le D`$.

(c) $`s=0`$, $`s'=\mathbf q`$: $`\ x_{i-1}+w\le A_{i'-J}+Y+D`$, where $`i'\ge J`$, $`\min\le J`$.

- $`0`$: $`i=J`$, $`x_{J-1}\le MD`$. $`\ \mathbf p`$: $`i\le J`$, $`MD+D\le Y+D`$. $`\ \mathbf q`$: $`x_{i-1}\le A_i`$.
- $`-\mathbf p`$: $`i'=J`$, $`i=J+N-1`$, $`x_{J+N-2}\le Y`$. $`\ -\mathbf q`$: $`i'=J`$, $`i=2J`$, $`x_{2J-1}\le MD+Y`$. $`\ \mathbf p-\mathbf q`$: $`i'=J`$, $`i=2J-N+1`$, $`x_{2J-N}+D-Y\le MD`$.

(d) $`s=\mathbf q`$, $`s'=0`$: $`\ x_{i-J-1}+Y+w\le A_{i'}+D`$, where $`i\ge J+1`$, $`\min\le J`$.

- $`0,\mathbf p,\mathbf q`$ do not occur. $`\ -\mathbf p`$: $`i\le J+N-1`$, $`x_{i-J-1}=0`$, $`i'\ge J-N+2`$, and $`Y-D\le(M-1)D+D`$. $`\ -\mathbf q`$: $`x_{i'-1}\le A_{i'}`$. $`\ \mathbf p-\mathbf q`$: $`i-J-1=i'-N\le J-N`$, so $`x_{i-J-1}+D=D\lfloor i'/N\rfloor=A_{i'}`$.

(e) $`s=\mathbf p`$, $`s'=\mathbf q`$: $`\ x_{i-N}+D+w\le A_{i'-J}+Y+D`$, where $`i\ge N`$, $`i'\ge J`$, $`\min\le J+N-1`$.

- $`0`$: $`i-N\le J-1`$, $`x_{i-N}\le MD`$.
- $`\mathbf p`$: if $`i\le J`$, then $`x_{i-N}\le(M-1)D`$ and $`(M+1)D\le Y+D`$. If $`i\ge J+1`$, then $`A_{i'-J}=A_{i+N-1-J}\ge x_{i-1-J}+D`$, and $`x_{i-N}+D-Y\le x_{i-1-J}+D`$ is the induction hypothesis for $`\mathbf p-\mathbf q`$ at $`i-N`$.
- $`\mathbf q`$: $`A_i\ge x_{i-N}+D`$. $`\ -\mathbf p`$: $`i-N\ge J-1`$; if $`i-N=J-1`$, then $`x_{i-N}\le MD`$; otherwise $`x_{i-N}\le A_{i-N-J}+Y`$ and $`i-N-J\le i'-J`$.
- $`-\mathbf q`$: $`J\le i'=i-J\le J+N-1`$, so $`i-N\ge J`$ and $`x_{i-N}\le A_{i-N-J}+Y`$ with $`i-N-J\le J-1`$. So the left side is at most $`A_{i-N-J}+D=D\lfloor(i-J)/N\rfloor\le(M+1)D\le Y+D`$.
- $`\mathbf p-\mathbf q`$: $`i-N\le2J-N`$. If $`i-N\ge J`$, then $`x_{i-N}\le(M-1)D+Y`$, and the left side is at most $`(M+1)D`$. If $`i-N\le J-1`$, then the left side is at most $`(M+2)D-Y`$, and $`(M+1)D\le2MD\le2Y`$.

(f) $`s=\mathbf q`$, $`s'=\mathbf p`$: $`\ x_{i-J-1}+Y+w\le A_{i'-N+1}+2D`$, where $`i\ge J+1`$, $`i'\ge N-1`$, $`\min\le J+N-1`$.

- $`0`$: $`x_{i-J-1}=0`$, $`i-N+1\ge J-N+2`$, and $`Y\le(M-1)D+2D`$. $`\ \mathbf p`$: $`A_i\ge Q_i`$.
- $`\mathbf q`$: $`x_{i-J-1}=0`$. For $`j=i+J-N+1\ge J+2`$ we have $`A_j\ge x_{i-N}+Y`$, and $`x_{i-N}\ge(M-1)D`$ since $`J-N+1\le i-N\le J-1`$. So $`2Y\le(M-1)D+Y+2D`$ is enough.
- $`-\mathbf p`$: $`i\le J+2N-2`$, and the index on the right is $`i-2N+2\ge\max(0,J-2N+3)`$. If $`i-J-1\le N-2`$, then the left side is $`Y-D\le MD`$, and the right side is at least $`\max(0,(M-2)D)+2D`$. If $`i-J-1\ge N-1`$, then $`x_{i-J-1}\le D`$, the index on the right is at least $`J-N+2`$, and $`Y\le(M-1)D+2D`$.
- $`-\mathbf q`$: with $`m=i-J-1`$ the claim is $`x_m\le A_{m-N+2}+2D`$. For $`m\ge N-1`$ we have $`x_m\le A_{m-N+1}+D`$, and for $`m=N-2`$, $`x_m=0`$. $`\ \mathbf p-\mathbf q`$: $`x_{i-J-1}\le A_{i-J}`$. $`\square`$

**Lemma 2.** *Let $`N\ge2`$, and let $`E=0`$ if $`I\le N-2`$, $`E=D-y`$ if $`I=N-1`$. Then*

```math
A_i\le x_{i+N-2}+E\quad(i\ge0), \qquad\text{(8)}
```
```math
A_i\le x_{i-N-1}+2D\quad(i\ge N+1), \qquad\text{(9)}
```
```math
A_i+Y\le x_{i+J-N}+2D\quad(i\ge0). \qquad\text{(10)}
```

*Proof of (8).* Induction on $`i`$; $`i=0`$ is clear. The number $`x_{i+N-2}`$ is the least of $`A_{i+N-2}\ge A_i`$, of $`A_{i-1}+D\ge x_{i-1}+D\ge A_i`$, and, if $`i+N-2\ge J`$, of $`V=A_{i+N-2-J}+Y`$. We show $`A_i\le V+E`$. If $`A_i=x_{i-1}`$: for $`i-1\ge J`$ we have $`x_{i-1}\le A_{i-1-J}+Y\le V`$, and for $`i-1\lt J`$ we have $`x_{i-1}\le MD\le V`$. If $`A_i=Q_i=x_{i-J-1}+Y`$, it is clear. Let $`A_i=P_i=x_{i-N}+D`$.

If $`i-N\ge J`$, put $`j=i-N-J`$. Then $`x_{i-N}\le A_j+Y`$, and $`A_{i+N-2-J}=A_{j+2N-2}\ge x_{j+N-2}+D\ge A_j-E+D`$ by induction. So $`A_i\le A_j+Y+D\le V+E`$.

If $`i-N\lt J`$, then $`A_i=D\lfloor i/N\rfloor`$. If $`\lfloor i/N\rfloor\le M`$, then $`A_i\le MD\le V`$. Otherwise $`i=(M+1)N+i_0`$ with $`0\le i_0\le I-1`$, and $`i+N-2-J=2N-2-I+i_0`$. If this is at least $`N`$, then $`V\ge D+MD=A_i`$. It is smaller than $`N`$ only for $`I=N-1`$, $`i_0=0`$, and then $`V+E\ge MD+y+(D-y)=A_i`$.

*Proof of (9) and (10).* Induction on $`i`$ for both together, (9) before (10) for the same $`i`$.

(9): If $`A_i`$ is $`x_{i-1}`$ or $`P_i`$, then $`A_i\le P'_i=A_{i-N}+D`$, and $`A_{i-N}\le x_{i-N-1}+D`$ by (6). If $`A_i=Q_i`$, then $`A_i\le A_{i-J-1}+Y\le x_{i-N-1}+2D`$ by (10) for $`i-J-1`$.

(10): *$`i\lt N`$.* Then $`A_i=0`$, $`x_{i+J-N}\ge(M-1)D`$, and $`Y\le(M+1)D`$. *$`i=N`$.* Then $`A_N=D`$, $`x_J=MD`$, and $`D+Y\le(M+2)D`$. *$`i\ge N+1`$.* Then $`x_{i+J-N}`$ is the least of the following three numbers.

- $`A_{i+J-N}\ge Q_{i+J-N}=x_{i-N-1}+Y\ge A_i-2D+Y`$ by (9).
- $`Q'_{i+J-N+1}=A_{i-N}+Y`$. Here $`A_i\le A_{i-N}+2D`$: this is clear for $`x_{i-1},P_i\le A_{i-N}+D`$, and $`Q_i\le Q'_i\le x_{i-1}+D`$ by (6).
- $`V=A_{i+J-2N+1}+D`$. We show $`A_i+Y\le V+2D`$. If $`i\le2N-1`$, then $`A_i=D`$, the index is at least $`J-N+2`$, so $`V\ge MD`$, and $`D+Y\le(M+2)D`$. Let $`i\ge2N`$. Then $`V\ge Q_{i+J-2N+1}+D=x_{i-2N}+Y+D`$, so $`A_i\le x_{i-2N}+3D`$ is enough. The terms $`x_{i-1}`$ and $`P_i`$ are at most $`A_{i-N}+D`$, and $`A_{i-N}\le A_{i-N+1}\le x_{i-2N}+2D`$ by (9). Let $`A_i=Q_i=x_{i-J-1}+Y`$. If $`i-J-1\ge N-1`$, then $`x_{i-J-1}\le A_{i-J-N}+D`$, and $`A_{i-J-N}+Y\le x_{i-2N}+2D`$ by (10). If $`i-J-1\le N-2`$, then $`x_{i-J-1}=0`$, and $`x_{i-2N}\ge(M-2)D`$ because $`i-2N\ge J+1-2N`$; and $`Y\le(M+1)D`$. $`\square`$

Whenever the terms are defined, it follows that

```math
\begin{gathered}
A_K\le P_K+D,\qquad A_{K+1}\le P_K+D,\qquad A_K\le Q_K+D,\\
P'_{K+2}\le x_K+D+E,\qquad Q'_{K+2}\le P_{K+1}+D .
\end{gathered}\qquad\text{(11)}
```

The first two parts are (9) for $`i=K+1`$. The third holds because $`x_{K-1}\le Q'_K`$, $`P_K\le P'_K`$ and $`Q'_K,P'_K\le Q_K+D`$. The last two are (8) for $`i=K+2-N`$ and (10) for $`i=K+1-J`$. For $`N=1`$ the first and the third part of (11) are also true, since $`A_K=P_K`$ and by the same reason.

## 3 The words

**Lemma 3.** *Let $`\sigma=+1`$. With $`m=n-2aK`$, the interval $`x_{K-1}\le m\lt2a+x_K`$ ("unit $`K`$") is the union of*

| block | $`m`$ in | $`g(n)`$ |
|---|---|---|
| $`B_K`$ | $`[x_{K-1},\,A_K)`$ | $`2`$ |
| $`Z_K`$ | $`[A_K,\,a+x_K)`$ | $`0`$ |
| $`B^\ast_K`$ | $`[a+x_K,\,a+A_K)`$ | $`3`$ |
| $`O_K`$ | $`[a+A_K,\,2a+x_K)`$ | $`1`$ |

*Proof.* By (5), (6) and $`D\le a`$ the end points are in the right order. We use induction on $`n`$. The blocks of the units $`K-N`$ and $`K-N+1`$, moved by $`b`$, are in the coordinate $`m`$ of unit $`K`$

- $`B`$: $`[\,\cdot\,,-a+P'_K)`$, $`\ Z`$: $`[-a+P'_K,P_K)`$, $`\ B^\ast`$: $`[P_K,P'_K)`$, $`\ O`$: $`[P'_K,a+P_K)`$,
- $`B`$: $`[a+P_K,a+P'_{K+1})`$, $`\ Z`$: $`[a+P'_{K+1},2a+P_{K+1})`$, and then $`B^\ast`$, $`O`$, where $`O`$ begins at $`2a+P'_{K+1}`$.

For the units $`K-J-1`$, $`K-J`$ and the move $`c`$ it is the same with $`Q,Q'`$. The blocks moved by $`a`$ are

- $`Z_{K-1}`$: $`[A_{K-1}-a,x_{K-1})`$, $`\ B^\ast_{K-1}`$: $`[x_{K-1},A_{K-1})`$, $`\ O_{K-1}`$: $`[A_{K-1},a+x_{K-1})`$, $`\ B_K`$: $`[a+x_{K-1},a+A_K)`$, $`\ Z_K`$: $`[a+A_K,2a+x_K)`$.

*$`m`$ in $`Z_K`$.* No option has the value $`0`$: the moved blocks $`Z`$ end at $`P_K`$, $`Q_K`$, $`x_{K-1}`$, which are at most $`A_K`$, or they begin at $`a+P'_{K+1}`$, $`a+Q'_{K+1}`$, $`a+A_K`$, which are at least $`a+x_K`$. So $`g(n)=0`$.

*$`m`$ in $`O_K`$.* Then $`n-a`$ is in $`Z_K`$. No option has the value $`1`$, since the moved blocks $`O`$ end at $`a+P_K`$, $`a+Q_K`$, $`a+x_{K-1}`$ or begin at $`2a+P'_{K+1}`$, $`2a+Q'_{K+1}`$ or later. So $`g(n)=1`$.

*$`m`$ in $`B_K`$.* Then $`x_{K-1}\lt A_K`$, so $`A_K=R_K`$ with $`R=P`$ or $`R=Q`$. As $`-a+R'_K\le x_{K-1}`$ by (6), $`m`$ is in the block $`Z`$ moved by $`R`$, and one option is $`0`$. If $`m\ge A_{K-1}`$, then $`n-a`$ is in $`O_{K-1}`$, because $`A_K\le a+x_{K-1}`$. If $`m\lt A_{K-1}`$, then $`x_{K-1}\lt A_{K-1}`$, so $`x_{K-1}=S'_K`$ with $`S=P`$ or $`Q`$, and $`m`$ is in the block $`O`$ moved by $`S`$, because $`A_{K-1}\le a+S_K`$. So one option is $`1`$. No option is in a block $`B`$: for the move $`a`$, $`m\ge x_{K-1}\ge A_{K-1}-a`$ and $`m\lt a+x_{K-1}`$, so $`m`$ is between the moved $`B_{K-1}`$ and $`B_K`$; for the moves $`b,c`$ it is between the two blocks $`B`$ in the list above, since $`R'_K\le x_{K-1}+D`$ and $`A_K\le R_K+D`$ for $`R=P,Q`$ by (6), (11). (If the unit $`K-N`$ or $`K-J-1`$ does not exist, then there is no nonempty moved block $`B`$, since $`B_0`$ is empty.) By induction no option has the value $`2`$, so $`g(n)=2`$.

*$`m`$ in $`B^\ast_K`$.* Then $`x_K\lt A_K`$, so $`x_K=S'_{K+1}`$, and $`m`$ is in the block $`Z`$ moved by $`S`$, because $`A_K\le a+S_{K+1}`$ by (6). As $`A_K\gt x_K\ge x_{K-1}`$, we have $`A_K=R_K`$, and $`m`$ is in the block $`O`$ moved by $`R`$, because $`R'_K\le x_{K-1}+a\le x_K+a`$. And $`n-a`$ is in $`B_K`$, because $`x_K\ge x_{K-1}`$. So the options are $`0,1,2`$, and $`g(n)=3`$. $`\square`$

**Lemma 4.** *Let $`\sigma=-1`$. With $`m=n-2aK`$, the interval $`-A_K\le m\lt2a-A_{K+1}`$ ("unit $`K`$") is the union of*

| block | $`m`$ in | $`g(n)`$ | $`g(n)`$ if $`a\ge2D`$ |
|---|---|---|---|
| $`B_K`$ | $`[-A_K,\,-x_K)`$ | $`2`$ or $`3`$ | $`3`$ |
| $`Z_K`$ | $`[-x_K,\,a-A_{K+1})`$ | $`0`$ | $`0`$ |
| $`B^\ast_K`$ | $`[a-A_{K+1},\,a-x_K)`$ | $`2`$ or $`3`$ | $`2`$ |
| $`O_K`$ | $`[a-x_K,\,2a-A_{K+1})`$ | $`1`$ | $`1`$ |

*Proof.* By (2), $`D+E\le a`$. By (6), $`A_{K+1}\le x_K+D`$; so the end points are in the right order, and $`Z_K`$, $`O_K`$ have at least $`a-D\ge1`$ elements. We use induction on $`n`$. The blocks moved by $`b`$ are, in the coordinate of unit $`K`$,

- $`B`$: $`[-a-P'_K,-a-P_K)`$, $`\ Z`$: $`[-a-P_K,-P'_{K+1})`$, $`\ B^\ast`$: $`[-P'_{K+1},-P_K)`$, $`\ O`$: $`[-P_K,a-P'_{K+1})`$,
- $`B`$: $`[a-P'_{K+1},a-P_{K+1})`$, $`\ Z`$: $`[a-P_{K+1},2a-P'_{K+2})`$, $`\ B^\ast`$: $`[2a-P'_{K+2},2a-P_{K+1})`$, and then $`O`$.

For $`c`$ it is the same with $`Q,Q'`$. The blocks moved by $`a`$ are

- $`Z_{K-1}`$: $`[\,\cdot\,,-A_K)`$, $`\ B^\ast_{K-1}`$: $`[-A_K,-x_{K-1})`$, $`\ O_{K-1}`$: $`[-x_{K-1},a-A_K)`$, $`\ B_K`$: $`[a-A_K,a-x_K)`$, $`\ Z_K`$: $`[a-x_K,2a-A_{K+1})`$, $`\ B^\ast_K`$: $`[2a-A_{K+1},\,\cdot\,)`$.

*$`Z_K`$.* No option is $`0`$: the moved blocks $`Z`$ end at $`-P'_{K+1}`$, $`-Q'_{K+1}`$, $`-A_K`$, which are at most $`-x_K`$, or they begin at $`a-P_{K+1}`$, $`a-Q_{K+1}`$, $`a-x_K`$, which are at least $`a-A_{K+1}`$. So $`g(n)=0`$.

*$`O_K`$.* Then $`n-a`$ is in $`Z_K`$, and no option is $`1`$, since the moved blocks $`O`$ end at $`a-P'_{K+1}`$, $`a-Q'_{K+1}`$, $`a-A_K`$ or begin at $`2a-P_{K+1}`$, $`2a-Q_{K+1}`$ or later. So $`g(n)=1`$.

*$`B_K`$ not empty.* Then $`x_K\lt A_K`$, so $`x_K=R'_{K+1}`$ with $`R=P`$ or $`Q`$. By (4), $`K\gt J`$, so $`R_K`$ is defined. The moved block $`Z`$ from $`-a-R_K`$ to $`-x_K`$ contains $`B_K`$, because $`A_K\le R_K+a`$ by (11). So one option is $`0`$. As $`A_K\gt x_K\ge x_{K-1}`$, $`A_K=S_K`$, and the moved block $`O`$ from $`-S_K`$ to $`a-S'_{K+1}`$ contains $`B_K`$, because $`S'_{K+1}\le x_K+a`$ by (6). So one option is $`1`$.

*$`B^\ast_K`$ not empty.* Then $`A_{K+1}=S_{K+1}`$ with $`S=P`$ or $`Q`$. *One option is $`0`$:* If $`S=P`$, then the moved block $`Z`$ from $`a-P_{K+1}`$ to $`2a-P'_{K+2}`$ contains $`B^\ast_K`$, because $`P'_{K+2}\le x_K+a`$ by (11). If $`S=Q`$, then the $`m\lt2a-Q'_{K+2}`$ are in the block $`Z`$ moved by $`c`$; the others satisfy $`m\ge2a-Q'_{K+2}\ge a-P_{K+1}`$ by (11) and $`m\lt a-x_K\le2a-P'_{K+2}`$, so they are in the block $`Z`$ moved by $`b`$. *One option is $`1`$:* If $`m\ge a-A_K`$, then $`x_K\lt A_K`$, $`x_K=R'_{K+1}`$, and the moved block $`O`$ from $`-R_K`$ to $`a-x_K`$ contains $`m`$, because $`A_K\le R_K+a`$. If $`-x_{K-1}\le m\lt a-A_K`$, then $`n-a`$ is in $`O_{K-1}`$. If $`m\lt a-A_K`$ and $`m\lt-x_{K-1}`$, then $`A_{K+1}\gt x_{K-1}+a`$; so $`K\ge N`$, since $`A_{K+1}\le D`$ for $`K\lt N`$. The block $`O`$ moved by $`b`$, from $`-P_K`$ to $`a-P'_{K+1}`$, contains $`m`$, because $`A_{K+1}\le P_K+a`$ and $`P'_{K+1}\le x_{K-1}+a`$ by (11).

*The values if $`a\ge2D`$.* If $`m`$ is in $`B_K`$, then $`n-a`$ is in $`B^\ast_{K-1}`$ and has the value $`2`$ by induction. So the options are $`0,1,2`$, and $`g(n)=3`$. Let $`m`$ be in $`B^\ast_K`$. We show that no option is in a block $`B^\ast`$; then no option is $`2`$, and $`g(n)=2`$. For the move $`a`$, $`m\lt a-x_K\le2a-A_{K+1}`$, and $`m\ge a-A_{K+1}\ge-x_{K-1}`$, since $`A_{K+1}\le x_K+D\le A_K+D\le x_{K-1}+2D`$. For the moves $`b,c`$ we need, for $`S=P,Q`$, that $`a-A_{K+1}\ge-S_K`$ and $`a-x_K\le2a-S'_{K+2}`$. The second one follows from $`S'_{K+2}\le x_{K+1}+D\le x_K+2D`$. The first one is $`A_{K+1}\le P_K+D`$ from (11), and $`A_{K+1}\le Q_{K+1}+D\le Q'_{K+1}+D\le Q_K+2D`$; here $`Q'_{K+1}=A_{K-J}+Y\le x_{K-J-1}+D+Y=Q_K+D`$ by (6). $`\square`$

*Remark.* If $`D,Y`$ are replaced by $`-D,-Y`$ in (3), then the solution is $`A^-_K=-x_K`$, $`x^-_K=-A_{K+1}`$. This is where the blocks of Lemma 4 come from. It is not used.

## 4 Turns

A *state* is a nondecreasing map $`u:\mathbb Z\to\mathbb Z`$ with $`u_{K+N}=u_K+D`$. For a state $`u`$ let

```math
(\alpha u)_K=u_{K-I-1}+y=u_{K-J-1}+Y,\qquad(\beta u)_K=u_{K-I}+y=u_{K-J}+Y,\qquad G(u)=\mathop{\mathrm{med}}\nolimits(u,\alpha u,\beta u),
```

where the median is taken for each $`K`$. Then $`\alpha u\le\beta u`$ and $`(\beta u)_K=(\alpha u)_{K+1}`$. The maps $`\alpha,\beta`$ are invertible, they commute with each other and with the addition of constants, and

```math
\alpha^Nu=u+Ny-(I+1)D,\qquad\beta^Nu=u+Ny-ID. \qquad\text{(12)}
```

$`G`$ maps states to states, is monotone, and commutes with $`\alpha`$, $`\beta`$ and the addition of constants. If $`|u-v|\le m`$ everywhere, then $`|G(u)-G(v)|\le m`$ everywhere. Let $`e_K=D\lfloor K/N\rfloor`$, $`u^0=e`$, $`u^t=G(u^{t-1})`$. These states do not depend on $`M`$.

For $`t\ge0`$ let $`C_t`$ be the interval $`t(J+1+N)\le K\le(t+1)J-1`$, and for $`t\ge1`$ let $`R_t`$ be the interval $`tJ\le K\le t(J+1+N)-1`$. So $`C_0,R_1,C_1,R_2,\dots`$ follow each other as long as the $`C_t`$ are not empty. The length of $`C_t`$ is $`J-t(N+1)`$, and the length of $`R_t`$ does not depend on $`M`$. We call $`R_t\cup C_t`$ the *turn* $`t`$.

**Lemma 5.** *Let $`T'\ge0`$ be given, and let $`M`$ be so large that all $`C_t`$ with $`t\le T'`$ have at least $`N`$ elements. Then for $`t\le T'`$ we have $`x_K=A_K=u^t_K`$ on $`C_t`$, and on $`R_t`$ ($`t\ge1`$)*

```math
\min(u^{t-1}_K,u^t_K)\le x_K\le A_K\le\max(u^{t-1}_K,u^t_K).
```

This is a statement about finitely many turns: for fixed $`M`$ the $`C_t`$ become empty.

*Proof.* For $`t=0`$ it is (4). Let it hold up to $`t\lt T'`$, let $`u'=u^{t-1}`$, $`u=u^t`$, $`v=G(u)`$. (For $`t=0`$ leave $`u'`$ out below.) As $`\alpha u\le\beta u`$, we have

```math
v=\min(\beta u,\max(u,\alpha u))=\max(\alpha u,\min(u,\beta u)),\quad\max(u,v)=\max(u,\alpha u),\quad\min(u,v)=\min(u,\beta u),
```

and $`\alpha u'\le u\le\beta u'`$, since $`u`$ is the median of $`u',\alpha u',\beta u'`$. Let $`K`$ be in $`R_{t+1}\cup C_{t+1}`$. Then $`K-J-1`$ and $`K-J`$ are in $`R_t\cup C_t`$, or $`K-J-1`$ is the last element of $`C_{t-1}`$ (for $`t=0`$, $`K=J`$ the term $`Q_J`$ does not exist).

*Bounds.* We have $`Q_K\le\max(\alpha u',\alpha u)_K\le\max(u,\alpha u)_K`$ and $`Q'_{K+1}\ge\min(\beta u',\beta u)_K\ge\min(u,\beta u)_K`$. The maps $`\max(u,v)`$ and $`\min(u,v)`$ are states, and $`x=A=u`$ on the last $`N`$ places of $`C_t`$. So by induction on $`K`$, (3) gives $`A_K\le\max(u,v)_K`$ and $`x_K\ge\min(u,v)_K`$; here $`A_K\ge P_K`$ and $`P'_{K+1}=A_{K+1-N}+D`$ are used for the lower bound.

*Equality.* Let $`K\ge s`$ with $`s=t(J+1+N)+J+1`$. Then $`K-J-1`$ and $`K-J`$ are in $`C_t`$, so $`Q_K=(\alpha u)_K`$, $`Q'_{K+1}=(\beta u)_K`$. Hence $`x_K\le\min(\beta u,\max(u,\alpha u))_K=v_K`$ and $`A_K\ge\max(\alpha u,\min(u,\beta u))_K=v_K`$. If $`K\ge s+N-1`$, then $`P'_{K+1}=A_{K-N+1}+D\ge v_{K+1}\ge v_K`$, so $`x_K=v_K`$. If $`K\ge s+N`$, then also $`x_{K-1},P_K,Q_K\le v_K`$, so $`A_K=v_K`$. And $`s+N=(t+1)(J+1+N)`$ is the first element of $`C_{t+1}`$. $`\square`$

## 5 The orbits of $`G`$

**Lemma 6.** *There is a number $`T`$ such that $`u=u^T`$ satisfies the following.*

- *(A) If $`Ny\gt(I+1)D`$, then $`u\le\alpha u`$, and $`u^{T+k}=\alpha^ku`$ for $`k\ge0`$.*
- *(B) If $`Ny\lt ID`$, then $`u\ge\beta u`$, and $`u^{T+k}=\beta^ku`$ for $`k\ge0`$.*
- *(H) If $`ID\le Ny\le(I+1)D`$, then $`G(u)=u`$, that is $`\alpha u\le u\le\beta u`$.*

*Let $`T`$ be the least such number.*

*Proof.* If $`u\le\alpha u`$, then $`G(u)=\alpha u`$ and $`\alpha u\le\alpha(\alpha u)`$; the same holds for $`\beta`$ with $`\ge`$. So only the existence has to be shown.

(A) By (12), $`\alpha^Nu\ge u+1`$. Let $`v^t=\alpha^{-t}u^t`$ and $`(\tau v)_K=v_{K+1}`$, so $`\alpha^{-1}\beta=\tau`$. Then

```math
v^{t+1}=\mathop{\mathrm{med}}\nolimits(\alpha^{-1}v^t,v^t,\tau v^t)=\max(v^t,\min(\alpha^{-1}v^t,\tau v^t))\ge v^t .
```

Let $`w=\max_{i\ge0}\alpha^{-i}e`$. It exists, since $`\alpha^{-N}`$ lowers every state by the same positive number. We have $`w\le\alpha w`$, so $`G(w)=\alpha w`$, and by monotony $`v^t\le w`$. So $`v^t`$ is constant from some $`t`$ on, as it is given by $`N`$ integers. For this $`v=v^t`$ we have $`\min(\alpha^{-1}v,\tau v)\le v`$. If $`(\alpha^{-1}v)_K\gt v_K`$ for some $`K`$, then $`v_{K+1}=v_K`$ and $`(\alpha^{-1}v)_{K+1}\ge(\alpha^{-1}v)_K\gt v_{K+1}`$. So $`v`$ would be constant from $`K`$ on, in contradiction to $`v_{K+N}=v_K+D`$. Hence $`\alpha^{-1}v\le v`$, and $`u^t=\alpha^tv\le\alpha u^t`$.

(B) In the same way with $`v^t=\beta^{-t}u^t`$, $`v^{t+1}=\min(v^t,\max(\tau^{-1}v^t,\beta^{-1}v^t))\le v^t`$, and the lower bound $`\min_{i\ge0}\beta^{-i}e`$. At the end $`\max(\tau^{-1}v,\beta^{-1}v)\ge v`$. If $`(\beta^{-1}v)_K\lt v_K`$, then $`v_{K-1}=v_K`$ and $`(\beta^{-1}v)_{K-1}\le(\beta^{-1}v)_K\lt v_{K-1}`$, and so on, a contradiction. So $`v\le\beta^{-1}v`$, $`\beta v\le v`$.

(H) Now $`w=\max_{i\ge0}\alpha^ie`$ exists, and $`\alpha w\le w`$, so $`G(w)\le w`$. $`G`$ keeps the property $`\alpha w\le w`$. So $`u^t\le w`$ for all $`t`$, and in the same way $`u^t\ge\min_{i\ge0}\beta^ie`$. The orbit is bounded, so it is periodic from some time on. Assume that it is not constant there. Let $`m`$ be the maximum of $`u^{t+1}_K-u^t_K`$ over all $`K`$ and all $`t`$ in the periodic part. The sum of these differences over a period of $`t`$ is $`0`$ for each $`K`$, so $`m\gt0`$. By the monotony of $`G`$ the maximum over $`K`$ does not increase with $`t`$, so it is $`m`$ for each $`t`$. Let $`u^{t+1}_K-u^t_K=m`$. Then the value was raised, so $`u^{t+1}_K=(\alpha u^t)_K`$. As $`u^t\ge\alpha u^{t-1}`$,

```math
m=(\alpha u^t)_K-u^t_K\le(\alpha u^t-\alpha u^{t-1})_K=(u^t-u^{t-1})_{K-I-1}\le m .
```

So we have equality: the maximum is attained at $`(t-1,K-I-1)`$, and $`u^t_K=u^{t-1}_{K-I-1}+y`$. We repeat this $`kN`$ times, where the orbit has a period that divides $`kN`$. This gives $`u^t_K=u^t_{K-kN(I+1)}+kNy=u^t_K-k(I+1)D+kNy`$, so $`Ny=(I+1)D`$. The same argument for the minimum, which is negative, gives $`Ny=ID`$. Both together contradict $`D\gt0`$. $`\square`$

## 6 The late form of $`x`$ and $`A`$

**Lemma 7.** *Let $`M`$ be large, depending on $`N,D,I,y`$. There is a number $`t^\ast`$ that depends only on $`N,D,I,y`$ such that for all $`K`$ in the turns from $`t^\ast`$ on:*

- *in the case (H): $`x_K=A_K=u_K`$ with $`u=u^T`$;*
- *in the case (A): $`x_K=A_K=x_{K-J-1}+Y`$;*
- *in the case (B): $`x_K=A_{K-J}+Y`$, $`\ A_K=x_{K-N}+D=A_{K-J-N}+Y+D`$, and so $`x_K=x_{K-J-N}+Y+D`$.*

Here "the turns from $`t^\ast`$ on" means $`K\ge t^\ast J`$.

**Case (H).** Let $`M`$ be so large that Lemma 5 holds for $`T'=T+1`$ and that $`C_T,R_{T+1},C_{T+1}`$ have together at least $`J+N+1`$ elements. By Lemma 5, $`x=A=u`$ on them. The pair $`x=A=u`$ satisfies (3), because $`\alpha u\le u\le\beta u`$ and $`u_{K-1}\le u_K\le u_{K+1}`$. Each step of (3) uses only the $`J+1`$ places before it. So $`x_K=A_K=u_K`$ for all $`K\ge T(J+1+N)`$.

**Case (B).** Here $`I\ge1`$ and $`N\ge2`$. Since $`\beta^N`$ lowers all states by the same positive number, we can take $`T_1\ge T`$ such that $`u^t\le u^s`$ whenever $`t\ge T_1`$ and $`s\le t`$. Let $`M`$ be so large that Lemma 5 holds for $`T'=T_1+N+3`$. We use the following for the turns $`t`$ with $`T_1+1\le t\le T'`$. Let $`w=u^{t-1}`$, $`w'=u^t=\beta w\le w`$. Then

```math
\begin{gathered}
x_K,A_K\ge w'_K\ \text{ for all }K\text{ up to the end of }C_t,\qquad x_K,A_K\ge w_K\ \text{ for }K\lt tJ,\\
x_K,A_K\le w_K\ \text{ on }R_t\cup C_t,\qquad x_K=A_K=w'_K\ \text{ on }C_t .
\end{gathered}\qquad\text{(13)}
```

If moreover $`t\ge T_1+2`$ and $`K`$ is in the turn $`t`$, then $`K-J-1`$ is in the turn $`t-1`$ or the last place before it, so $`x_{K-J-1}\le u^{t-2}_{K-J-1}`$ and

```math
Q_K\le u^{t-2}_{K-J-1}+Y=(\beta u^{t-2})_{K-1}=w_{K-1}. \qquad\text{(14)}
```

*Claim 1. $`A_K\le A_{K-N}+D`$ for all $`K`$ in the turn $`T_1+N+2`$.*

A *defect* in the turn $`t`$ is a triple $`(k,n,s)`$ of integers $`n,s\ge0`$ with $`k`$ in the turn $`t`$ and $`A_z\lt x_k-nD`$ for $`z=k-nN+s`$. Then $`z\lt k`$, since otherwise $`A_z\ge A_k\ge x_k`$. So $`nN\gt s`$ and $`n\ge1`$. Moreover, for $`T_1+1\le t\le T'`$, both $`k`$ and $`z`$ are in $`R_t`$: if $`k`$ is in $`C_t`$, then $`A_z\ge w'_z\ge w'_k-nD=x_k-nD`$; if $`z\lt tJ`$, then $`A_z\ge w_z\ge w_k-nD\ge x_k-nD`$, by (13).

*Step.* Let $`t\ge T_1+2`$, and let $`(k,n,s)`$ be a defect in the turn $`t`$. We construct a defect $`(k^\ast,n^\ast,s^\ast)`$ in the turn $`t-1`$ with $`s^\ast\ge s+1`$.

First we change $`k`$ and keep $`z`$. We have $`x_k\le A_k`$. If $`A_k=x_{k-1}`$, then $`(k-1,n,s+1)`$ is a defect with the same $`z`$. If $`A_k=P_k`$, then $`(k-N,n-1,s)`$ is one. In both cases the new $`k`$ is larger than $`z`$, so it is still in $`R_t`$. We repeat this. It ends, and then $`A_k=Q_k`$. So, with the present $`k,n,s`$, where $`s`$ has not decreased,

```math
A_z\lt Q_k-nD,\qquad z=k-nN+s\in R_t . \qquad\text{(15)}
```

Now we change $`z`$ and keep $`k`$. In (15) the condition $`z\in R_t`$ follows from the inequality: if $`z\lt tJ`$, then $`A_z\ge w_z\ge w_k-nD\ge Q_k-nD`$ by (14). From $`x_{z-N}+D\le A_z`$ we get $`x_{z-N}\lt Q_k-(n+1)D`$, and $`z-N`$ is in $`R_t`$ by the same reason. By (3), $`x_{z-N}`$ is one of three numbers.

- $`A_{z-N}`$. Then (15) holds with $`(n+1,s)`$ instead of $`(n,s)`$, and $`z`$ is replaced by $`z-N`$.
- $`P'_{z-N+1}=A_{z-2N+1}+D`$. Then (15) holds with $`(n+2,s+1)`$, and $`z`$ is replaced by $`z-2N+1`$.
- $`Q'_{z-N+1}=A_{z-N-J}+Y`$. Then $`A_{z-N-J}\lt Q_k-Y-(n+1)D=x_{k^\ast}-(n+1)D`$ with $`k^\ast=k-J-1`$, and $`z-N-J=k^\ast-(n+1)N+(s+1)`$. So $`(k^\ast,n+1,s+1)`$ satisfies the inequality of a defect.

In the first two cases we repeat this. As $`R_t`$ is finite, the third case occurs. As $`k`$ is in $`R_t`$, $`k^\ast`$ is in the turn $`t-1`$ or it is the last place of $`C_{t-2}`$. In the second case all places up to $`k^\ast`$ satisfy $`A\ge u^{t-2}`$ by (13), and $`x_{k^\ast}=u^{t-2}_{k^\ast}`$, which contradicts the inequality. This proves the step.

*There is no defect with $`s\ge N`$ in a turn $`t\ge T_1+1`$.* Let $`s=N+s'`$. Then $`z=k-(n-1)N+s'`$ and $`w'_k-(n-1)D\le w'_z\le A_z\lt x_k-nD\le w_k-nD`$. So $`D\lt w_k-w'_k=w_k-w_{k-I}-y\le D-y`$, because $`I\le N-1`$. This is a contradiction.

*Proof of Claim 1.* Let $`K`$ be in the turn $`t=T_1+N+2`$ and $`A_K\gt A_{K-N}+D=P'_K`$. Since $`x_{K-1}\le P'_K`$ and $`P_K\le P'_K`$, we have $`A_K=Q_K`$, and this is the inequality in (15) with $`k=K`$, $`n=1`$, $`s=0`$, $`z=K-N`$. If $`K`$ were in $`C_t`$, then $`A_{K-N}\ge w'_{K-N}=w'_K-D=A_K-D`$, a contradiction. So $`K\in R_t`$, and the second half of the step gives a defect with $`s\ge1`$ in the turn $`t-1`$. After $`N-1`$ further steps we have a defect with $`s\ge N`$ in the turn $`t-N=T_1+2`$, a contradiction.

*Claim 2. Let $`K_0=(T_1+N+3)J`$. For all $`K\ge K_0`$: $`\ x_K=A_{K-J}+Y`$, $`\ A_K=P_K=A_{K-J-N}+Y+D`$.*

By induction on $`K\ge K_0`$ we prove this together with $`A_K\le A_{K-N}+D`$. The induction starts from two facts. By Claim 1, $`A_L\le A_{L-N}+D`$ for $`K_0-J\le L\lt K_0`$. And $`x_L=A_{L-J}+Y`$ for $`K_0-N\le L\lt K_0`$: these $`L`$ are in $`C_{T_1+N+2}`$, the places $`L-J`$ are in $`C_{T_1+N+1}`$, and $`u^{t}=\beta u^{t-1}`$. Let the statements hold for the smaller places, and note that $`K-J\ge K_0-J`$. Then

```math
P_K=x_{K-N}+D=A_{K-J-N}+Y+D\ge A_{K-J}+Y=Q'_{K+1},
```

and $`A_K\ge P_K`$, $`P'_{K+1}\ge P_K`$. So $`x_K=Q'_{K+1}=A_{K-J}+Y`$. Moreover $`x_{K-1}=A_{K-1-J}+Y\le P_K`$ and $`Q_K\le Q'_K=A_{K-J-1}+Y\le P_K`$, so $`A_K=P_K`$. Finally $`A_K=x_{K-N}+D\le A_{K-N}+D`$. This proves Claim 2, and the case (B) with $`t^\ast=T_1+N+5`$: for $`K\ge K_0+J+N`$ we get $`x_K=A_{K-J}+Y=A_{K-2J-N}+2Y+D=x_{K-J-N}+Y+D`$.

**Case (A).** Here $`I\le N-2`$. Let $`w=u^T`$ and $`v=\alpha w\ge w`$. We normalize the turns $`t\ge T+1`$: let

```math
X_t(k)=x_{k+(t-T-1)(J+1)}-(t-T-1)Y,\qquad B_t(k)=A_{k+(t-T-1)(J+1)}-(t-T-1)Y .
```

Since $`u^{t}=\alpha u^{t-1}`$ for $`t\ge T+1`$, the states on the left and on the right of $`R_t`$ become $`w`$ and $`v`$ for each $`t`$. The recurrence (3) becomes

```math
\begin{gathered}
B_t(k)=\max(X_t(k-1),\,X_t(k-N)+D,\,X_{t-1}(k)),\\
X_t(k)=\min(B_t(k),\,B_t(k-N+1)+D,\,B_{t-1}(k+1)).
\end{gathered}\qquad\text{(16)}
```

*An auxiliary map.* Let $`k_0\lt k_1`$ be the first element of $`R_{T+1}`$ and of $`C_{T+1}`$. Let $`\mathcal W`$ be the set of pairs $`(X,B)`$ of maps $`\mathbb Z\to\mathbb Z`$ with $`w\le X\le B\le v`$ and $`X=B=w`$ for $`k\lt k_0`$. For $`(X_{t-1},B_{t-1})\in\mathcal W`$ let $`\Theta(X_{t-1},B_{t-1})=(X_t,B_t)`$ be given by (16) for $`k\ge k_0`$, starting with $`X_t=B_t=w`$ for $`k\lt k_0`$. The pairs $`(w,w)`$ and $`(v,v)`$ satisfy (16) with themselves as input, and (16) is monotone. So $`\Theta`$ maps $`\mathcal W`$ to itself. Also (16) holds for $`k\lt k_0`$, because $`B_{t-1}(k+1)\ge w_{k+1}`$.

*A barrier.* Let $`(X,B)\in\mathcal W`$ with $`X=B=v`$ for $`k\ge k_1`$. We show that all $`\Theta^i(X,B)`$ are equal to $`(v,v)`$ for $`k\ge k_2:=k_1+(N-I-2)(N-1)`$. Let $`z_k=w_k`$ for $`k\lt k_1`$, and

```math
z_k=\min(v_k,w_{k+j+1})\quad\text{for }k=k_1+j(N-1)+i,\ j\ge0,\ 0\le i\le N-2 .
```

Then $`z\le X`$. We have $`z_{k-1}\le z_k`$; $`z_{k-N}+D\le z_k`$, because the number $`j`$ is smaller at $`k-N`$ (or $`z_{k-N}=w_{k-N}`$); and $`z_{k-N+1}+D\ge z_k`$, because $`j`$ is smaller by exactly $`1`$ at $`k-N+1`$, and for $`j=0`$ we have $`z_{k-N+1}+D=w_{k+1}`$. So $`(z,z)`$ satisfies (16) with itself as input, and by monotony $`\Theta^i(X,B)\ge(z,z)`$ for all $`i`$. If $`j\ge N-I-2`$, then $`w_{k+j+1}\ge w_{k-I-1+N}=w_{k-I-1}+D\ge v_k`$, so $`z_k=v_k`$.

*The turns are given by $`\Theta`$.* Let $`(X,B)`$ be the pair that is equal to $`w`$ for $`k\lt k_0`$, to $`(X_{T+1},B_{T+1})`$ on $`R_{T+1}`$, and to $`v`$ for $`k\ge k_1`$. By Lemma 5 it is in $`\mathcal W`$. Let $`\kappa=k_0-N`$, and let $`M`$ be so large that $`C_T`$ and $`C_{T+1}`$ have more than $`k_2-k_1+2N+2`$ elements. We claim that $`(X_t,B_t)=\Theta^{t-T-1}(X,B)`$ for $`\kappa\le k\le\kappa+J`$ and *all* $`t\ge T+1`$. For $`t=T+1`$ this is Lemma 5. For the step from $`t-1`$ to $`t`$ we use (16). The places before $`\kappa`$ in the turn $`t`$ are the last places of the turn $`t-1`$. There, by induction, the normalized values of the turn $`t-1`$ are $`v`$, and $`v_{k+J+1}-Y=w_k`$; so $`X_t=B_t=w`$ for $`\kappa-N\le k\lt\kappa`$. The inputs $`X_{t-1}(k)`$ and $`B_{t-1}(k+1)`$ are given by the induction hypothesis, except for $`B_{t-1}(k+1)`$ with $`k=\kappa+J`$. This number is $`B_t(\kappa)+Y`$, and $`B_t(\kappa)=w_\kappa`$ has been found at the beginning of the turn $`t`$; so it is $`v_{k+1}`$, as it should be. This proves the claim by induction on $`k`$ and $`t`$, for a fixed $`M`$.

*The sequence $`\Theta^i(X,B)`$ is constant from some $`i`$ on.* All its members are equal to $`w`$ for $`k\lt k_0`$, to $`v`$ for $`k\ge k_2`$, and lie between $`w`$ and $`v`$. There are only finitely many such pairs. So the sequence is periodic from some $`i`$ on. We consider the periodic part, continue it to all $`i\in\mathbb Z`$, write $`(X_i,B_i)`$ for its members, and put $`f_i=X_i-X_{i-1}`$, $`F_i=B_i-B_{i-1}`$. These are $`0`$ outside $`[k_0,k_2)`$. Let $`m`$ be the maximum of all $`f_i(k)`$, $`F_i(k)`$, and assume $`m\gt0`$.

- Let $`F_i(k)=m`$. By (16) $`B_i(k)`$ is one of three numbers. It is not $`X_{i-1}(k)\le B_{i-1}(k)`$. If it is $`X_i(k-1)`$, then $`f_i(k-1)=m`$, since $`B_{i-1}(k)\ge X_{i-1}(k-1)`$. If it is $`X_i(k-N)+D`$, then $`f_i(k-N)=m`$.
- Let $`f_i(k)=m`$. If $`X_{i-1}(k)`$ is $`B_{i-1}(k)`$, $`B_{i-1}(k-N+1)+D`$ or $`B_{i-2}(k+1)`$, then $`F_i(k)=m`$, $`F_i(k-N+1)=m`$ or $`F_{i-1}(k+1)=m`$, since $`X_i(k)`$ is at most the corresponding number for $`i`$.

So from a place $`k`$ with $`F_i(k)=m`$ we come to another one with $`F=m`$, and the place changes by one of $`-1,-N`$ plus one of $`0,-(N-1),+1`$. The sum is negative, except for $`-1+1`$. In this case $`B_i(k)=X_i(k-1)`$, and equality in $`X_i(k-1)\le B_{i-1}(k)`$, so $`F_i(k)=0`$, a contradiction. So the place decreases for ever, but $`F=0`$ for $`k\lt k_0`$, a contradiction. Hence $`m\le0`$.

Now let $`m`$ be the minimum, and assume $`m\lt0`$.

- Let $`F_i(k)=m`$. If $`B_{i-1}(k)`$ is $`X_{i-1}(k-1)`$, $`X_{i-1}(k-N)+D`$ or $`X_{i-2}(k)`$, then $`f_i(k-1)=m`$, $`f_i(k-N)=m`$ or $`f_{i-1}(k)=m`$.
- Let $`f_i(k)=m`$. If $`X_i(k)=B_i(k)`$, then $`F_i(k)=m`$. If $`X_i(k)=B_i(k-N+1)+D`$, then $`F_i(k-N+1)=m`$. And $`X_i(k)=B_{i-1}(k+1)\ge X_{i-1}(k)`$ is impossible.

The place changes by one of $`-1,-N,0`$ plus one of $`0,-(N-1)`$. The sum is negative except for $`0+0`$. In this case $`B_i(k)=X_{i-1}(k)`$ by equality in the estimate, and $`X_{i-1}(k)=B_{i-1}(k)`$, so $`F_i(k)=0`$, a contradiction. So we get a contradiction as before, and the periodic part is constant.

*End of the case (A).* So from some turn on, $`x_K=x_{K-J-1}+Y`$, $`A_K=A_{K-J-1}+Y`$. Then $`Q_K=x_K`$, so $`A_K=\max(x_K,P_K)`$ by (5), and $`Q'_{K+1}=A_{K+1}\ge A_K`$, $`P'_{K+1}\ge P_K`$. So $`x_K=\min(A_K,P'_{K+1})\ge P_K`$, and $`A_K=x_K`$.

*The number $`t^\ast`$.* In the cases (H) and (B) it is given by $`T`$, $`T_1`$ and $`N`$. In the case (A) use the coordinate $`k'=K-tMN`$ and the values minus $`tMD`$ in the turn $`t`$. The shift by $`(J+1,Y)`$ becomes the shift by $`(I+1,y)`$, and (16) and the interval $`R_{T+1}`$ do not depend on $`M`$ in this coordinate. By Lemma 8 (a) below the values on $`R_{T+1}`$ do not depend on $`M`$ either. So the number $`i`$ from which on the sequence is constant does not depend on $`M`$. $`\square`$

## 7 Profiles

**Lemma 8.** *Fix $`a,N,\sigma,D,I,y`$ and $`t\ge0`$. For large $`M`$ the following holds, for all indices for which the sequences are defined.*

*(a) The numbers $`x_{tMN+k}-tMD`$ and $`A_{tMN+k}-tMD`$ do not depend on $`M`$, for all $`k`$ with $`|k|\le k^\ast`$, where $`k^\ast`$ is any fixed number ("large $`M`$" depends on it).*

*(b) There is a number $`B_t`$ that does not depend on $`M`$, such that $`g(tMh+\nu)`$ does not depend on $`M`$ for $`|\nu|\le\nu^\ast`$, where $`\nu^\ast`$ is any fixed number, and that $`g(n+h)=g(n)`$ if $`n`$ and $`n+h`$ are in the interval from $`tMh+B_t`$ to $`(t+1)Mh-B_{t+1}`$.*

*Proof.* (a) For $`t=0`$ it is (4). Let $`t\ge1`$. The first place of $`R_t`$ is $`k=tI`$, and the first place of $`C_t`$ is $`k=t(I+1+N)`$. For $`k\lt tI`$ and for $`k\ge t(I+1+N)`$ within the fixed bounds the numbers are $`u^{t-1}_k`$ and $`u^t_k`$ by Lemma 5. On $`R_t`$ they are computed by (3), where the long terms are

```math
Q_{tMN+k}-tMD=\bigl(x_{(t-1)MN+(k-I-1)}-(t-1)MD\bigr)+y,\qquad Q'_{tMN+k+1}-tMD=\bigl(A_{(t-1)MN+(k-I)}-(t-1)MD\bigr)+y .
```

So (a) follows by induction on $`t`$.

(b) The end points of the blocks are $`2aK+\sigma x_K`$ and similar numbers, and $`2a\cdot tMN+\sigma tMD=tMh`$. So by (a) the blocks near $`tMh`$ do not depend on $`M`$, relative to $`tMh`$. On $`C_t`$ we have $`x=A=u^t`$, and the blocks are repeated with the period $`h`$. If $`\sigma=+1`$, or $`\sigma=-1`$ and $`a\ge2D`$, then $`g`$ is determined by the blocks (Lemmas 3 and 4), and we are done.

Let $`\sigma=-1`$ and $`a\lt2D`$. We have to look at the values $`2,3`$. Induction on $`t`$. Consider $`n`$ in a block $`B^\ast_K`$, where $`x=A=u^t`$ for the unit $`K`$ and for the $`N+1`$ units before it. There are no blocks $`B`$. We have $`P=P'`$ for these units, so the blocks $`O`$ and $`Z`$ moved by $`b`$ cover $`-P_K\le m\lt2a-P'_{K+2}`$, and by (11) this contains $`B^\ast_K`$. So $`g(n-b)\le1`$. Further, $`n-a`$ is in $`B^\ast_{K-1}`$ or in a block with value $`0`$ or $`1`$, and $`n-a`$, $`n-2a`$ are not both in blocks $`B^\ast`$: this would need $`A_{K+1}-x_{K-2}\gt2a`$, but $`A_{K+1}\le x_{K-N}+2D\le x_{K-2}+2D`$ by (9). By Lemma 4 two of the options are $`0`$ and $`1`$. So $`g(n)=3`$ if $`g(n-a)=2`$ or $`g(n-c)=2`$, and $`g(n)=2`$ otherwise, and $`g(n-a)`$ is given in the same way by $`g(n-a-c)`$. So on $`C_t`$, except near its ends, $`g`$ is given by a rule with the period $`h`$ from the values of $`g`$ at $`n-c`$ and $`n-a-c`$. (For $`t=0`$ there is no option $`n-c`$.) As $`c=Mh+r`$, these places are in the turn $`t-1`$ at the same relative place up to a bounded number. So the second part of (b) for $`t-1`$ gives the second part for $`t`$. For the first part of (b) for $`t+1`$, start at a fixed distance before $`(t+1)Mh`$. The $`a+b`$ values before this place are, by the second part, translates by a multiple of $`h`$ of values at a bounded distance from $`tMh`$, so they do not depend on $`M`$. From there on $`g`$ is computed from these values and from values at a bounded distance from $`tMh`$ (the option $`c`$). $`\square`$

## 8 The least period: rows (A) and (B), divisors in (H), and $`\ell(c+h)`$

### 8.1 A late period

By Lemma 7, late in the sequence $`(x,A)`$ is invariant under $`(K,\text{value})\to(K+k,\text{value}+v)`$ with $`(k,v)=(N,D)`$ in the case (H), $`(J+1,Y)`$ in (A), $`(J+N,Y+D)`$ in (B). So the blocks are invariant under the translation by $`2ak+\sigma v`$, which is $`h`$, $`a+c`$ and $`b+c`$. If $`\sigma=+1`$, or $`\sigma=-1`$ and $`a\ge2D`$, then this is a late period of $`g`$ by Lemmas 3 and 4.

*Boundaries of (H).* Let $`Ny=(I+1)D`$. Then $`\alpha^Nu=u`$ by (12), and $`\alpha u\le u`$ gives $`u=\alpha^Nu\le\alpha u`$, so $`\alpha u=u`$. So $`(x,A)`$ is also invariant under $`(J+1,Y)`$, and the blocks under the translation by $`a+c`$. Let $`Ny=ID`$. In the same way $`\beta u=u`$, and the blocks are invariant under $`2aJ+\sigma Y=c-a`$, and under $`b+c=h+(c-a)`$. In both cases $`x=A`$, and there is only one kind of blocks with values $`\ge2`$; so these numbers are periods of $`g`$ if $`g`$ is constant on these blocks. This is so by Lemmas 3 and 4, and by the next paragraph if $`\sigma=-1`$, $`a\lt2D`$.

*The values $`2`$ and $`3`$ for $`\sigma=-1`$, $`a\lt2D`$.* Let $`n`$ be late, $`m=n-2aK`$, and $`g(n)\ge2`$. Then two options are $`0`$ and $`1`$. So $`g(n)=3`$ if the third option is $`2`$, and $`g(n)=2`$ otherwise.

(H): *$`g(n)=2`$ on all late blocks $`B^\ast_K`$.* Here $`a-u_{K+1}\le m\lt a-u_K`$. The option $`n-a`$ is in $`O_{K-1}`$, because $`u_{K+1}\le u_{K-1}+D\le u_{K-1}+a`$. The option $`n-b`$ is in a block $`O`$ or $`Z`$, as in the proof of Lemma 8. In the same way, $`n-c`$ is in a block $`O`$ or $`Z`$ if $`u_{K+1}\le Q_K+a`$ and $`Q_{K+2}\le u_K+a`$, where $`Q_K=(\alpha u)_K`$. First, $`Q_K=u_{K-I-1}+y`$. If $`I\le N-2`$, then $`u_{K+1}\le u_{K-I-1}+D`$. If $`I=N-1`$, then $`u_{K+1}\le u_{K-N}+2D\le u_{K-N}+y+a`$ by (2). Second, $`Q_{K+2}=u_{K-I+1}+y`$. If $`I\ge1`$, this is at most $`u_K+D`$. If $`I=0`$, then $`\alpha u\le u`$ says that all differences $`u_{K+1}-u_K`$ are at least $`y`$; $`N\ge2`$ of them have the sum $`D`$, so each is at most $`D-y`$. So all options are $`0`$ or $`1`$.

(A): *$`g(n)=g(n-a-c)`$.* Here $`x=A`$, there are no blocks $`B`$, and $`g(n-b)\le1`$ as before. The place $`n-a-c`$ is in a block $`B^\ast`$, too, and the blocks of its options are those of the options of $`n`$, moved by $`a+c`$. If $`g(n-a)`$ and $`g(n-c)`$ are at most $`1`$, then $`g(n)=2`$, and the same holds at $`n-a-c`$. Otherwise exactly one of them is $`\ge2`$; let it be $`g(n-s)`$, $`s\in\lbrace a,c\rbrace`$. Then $`n-s`$ is in a block $`B^\ast`$, and $`n-a-c`$ is an option of it with a value $`\ge2`$. So $`g(n-s)=5-g(n-a-c)`$ and $`g(n)=5-g(n-s)=g(n-a-c)`$.

(B): *$`g(n)=g(n-b-c)`$.* Here $`I\ge1`$, $`x_K=Q'_{K+1}`$, $`A_K=P_K`$. We claim that $`g(n-b)`$ and $`g(n-c)`$ are $`0`$ and $`1`$ in some order. In $`B_K`$ this is in the proof of Lemma 4 with $`R=Q`$, $`S=P`$. In $`B^\ast_K`$ we have $`A_{K+1}=P_{K+1}`$, so $`n-b`$ is in a block $`Z`$. And $`n-c`$ is in the moved block $`O`$ from $`-Q_K`$ to $`a-Q'_{K+1}=a-x_K`$, because by (8)

```math
A_{K+1}=A_{K+1-J-N}+Y+D\le x_{K-J-1}+E+Y+D=Q_K+D+E\le Q_K+a .
```

So $`g(n)=3`$ if $`g(n-a)=2`$, and $`g(n)=2`$ otherwise. Consider the chain $`n,n-a,n-2a,\dots`$ as long as it stays in blocks $`B`$, $`B^\ast`$. From $`B_K`$ it goes to $`B^\ast_{K-1}`$; from $`B^\ast_K`$ it goes to $`B_K`$ or to $`B^\ast_{K-1}`$, or it ends. In a stretch of units with $`x=A`$ it ends after at most two steps, as shown in the proof of Lemma 8. Such stretches come again and again at bounded distances: by Lemma 5, $`x=A`$ on $`C_t`$ for $`t=T_1+N+4`$, if $`M`$ is large enough for $`T'=t`$, and by the invariance under $`(J+N,Y+D)`$ this interval is repeated with the period $`J+N`$; the gaps have the length $`J+N-|C_t|=N+t(N+1)`$. So the length of the chain has a bound that does not depend on $`M`$, and the values on it are determined by $`(x,A)`$. Hence $`b+c`$ is a late period of $`g`$.

### 8.2 Zeros

Let $`z(n)=1`$ if $`g(n)=0`$ and $`z(n)=0`$ otherwise. For a state $`u`$ let $`z_u`$ be the sequence on $`\mathbb Z`$ that belongs to the blocks $`Z_K`$ with $`x=A=u`$: its ones form the intervals

```math
[2aK+u_K,\,2aK+a+u_K)\ \ (\sigma=+1),\qquad[2aK-u_K,\,2aK+a-u_{K+1})\ \ (\sigma=-1).
```

They are not empty, and between them there are the nonempty blocks $`O_K`$. So the first elements $`2aK+\sigma u_K`$ of the maximal runs of ones are determined by $`z_u`$, and two of them have a distance larger than $`a`$ (at least $`2a`$ if $`\sigma=+1`$, at least $`2a-D`$ if $`\sigma=-1`$). Therefore:

```math
\text{if }z_u=z_{u'}\text{ and }|u-u'|\le D\text{ everywhere, then }u=u'. \qquad\text{(17)}
```

Indeed $`2aK+\sigma u'_K`$ is the first element of a run for $`u`$, and its distance from $`2aK+\sigma u_K`$ is at most $`D\le a`$.

### 8.3 Rows (A) and (B)

Let $`q=a+c`$ in the case (A) and $`q=b+c`$ in the case (B). By 8.1 it is a late period. Suppose that the least period is $`p'=q/n`$ with $`n\ge2`$. In the late part, in each period of the length $`q`$ there is a stretch where $`x=A`$ is equal to a state, and its length is $`q-O(1)`$, where $`O(1)`$ does not depend on $`M`$: in the case (A) by the fixed interval $`[k_0,k_2)`$, and in the case (B) as described at the end of 8.1. On this stretch $`z`$ has the period $`h`$. For large $`M`$ it is longer than $`p'+h`$. By the theorem of Fine and Wilf $`\gcd(p',h)`$ is a period of $`z`$ on the stretch. The stretch contains a full period of the late part of $`z`$, so $`\gcd(p',h)`$, and hence $`h`$, is a late period of $`z`$. Consider two successive stretches, with the states $`w`$ and $`v`$, where $`v=\alpha w`$ or $`v=\beta w`$. On the first one $`z=z_w`$, on the second one $`z=z_v`$, and both $`z_w`$, $`z_v`$ and the late part of $`z`$ have the period $`h`$. So $`z_w=z_v`$. In the case (A) $`w\le\alpha w`$ and $`(\alpha w)_K\le w_K+y`$; in the case (B) $`\beta w\le w`$ and $`(\beta w)_K\ge w_K-D+y`$. So $`v=w`$ by (17). Then $`\alpha^Nw=w`$ or $`\beta^Nw=w`$, and by (12) $`Ny=(I+1)D`$ or $`Ny=ID`$, a contradiction. So $`p=q`$.

### 8.4 The case (H)

By 8.1, $`h`$ is a late period of $`g`$. So $`p=h/n`$ with an integer $`n\ge1`$. The translation by $`p`$ maps the late runs of zeros to runs of zeros and keeps their order. So there are integers $`j,s`$ with $`2aK+\sigma u_K+p=2a(K+j)+\sigma u_{K+j}`$ for all $`K`$, hence $`u_{K+j}=u_K+s`$. Doing this $`n`$ times gives the translation by $`h`$, which maps the $`K`$-th run to the run $`K+N`$. So $`nj=N`$, $`ns=D`$:

```math
p=h/n,\qquad n\text{ divides }N\text{ and }D,\qquad u_{K+N/n}=u_K+D/n\ \text{ for all }K. \qquad\text{(18)}
```

Moreover, $`p`$ divides $`b+c`$ if $`Ny=ID`$ and $`a+c`$ if $`Ny=(I+1)D`$. The value of $`n`$ is found in Section 9. There we use only (18), these divisibilities, and that $`u=u^T`$ is the fixed point that the orbit of $`e`$ reaches.

### 8.5 The increment of $`\ell`$

Let $`M`$ be large. By 8.1 there is a turn $`t^\ast`$ that does not depend on $`M`$ such that $`g(n+p)=g(n)`$ for all $`n`$ in the turns from $`t^\ast`$ on, that is for $`n\ge t^\ast Mh+O(1)`$. We compare $`g(n)`$ and $`g(n+p)`$ for smaller $`n`$. In the cases (A) and (B), $`p=Mh+r'`$ with $`r'=a+r`$ or $`b+r`$, so $`n=tMh+\nu`$ is compared with $`(t+1)Mh+\nu+r'`$. In the case (H), $`p`$ divides $`h`$ and does not depend on $`M`$.

By Lemma 8 (b) there is a number $`B'`$ that does not depend on $`M`$ such that $`g`$ is repeated with the period $`h`$ near $`n`$ and near $`n+p`$ if $`tMh+B'\le n\lt(t+1)Mh-B'`$. So if $`g(n)\ne g(n+p)`$ for such an $`n`$, then the same holds for $`n+h`$. Hence the last $`n`$ with $`g(n)\ne g(n+p)`$, if there is one, is $`n=tMh+\nu`$ with $`0\le t\le t^\ast`$ and $`|\nu|\le B'+h`$. By Lemma 8 (b) the set of the pairs $`(t,\nu)`$ in this range with $`g(n)\ne g(n+p)`$ does not depend on $`M`$. So the last pair $`(i,\nu)`$ does not depend on $`M`$, and $`\ell=iMh+\nu+1`$. If there is no such pair, then $`\ell=0`$. This proves $`\ell(c+h)=\ell(c)+ih`$.

## 9 The least period in the case (H)

Let $`ID\le Ny\le(I+1)D`$. We determine $`n`$ in (18). In this section only the map $`G`$ matters.

### 9.1 Packets

For a state $`u`$ let $`\varphi(v)=\min\lbrace K:u_K\ge v\rbrace`$ for $`v\in\mathbb Z`$. Then $`\varphi(v+D)=\varphi(v)+N`$. The set of the $`K`$ with $`\mathop{\mathrm{med}}\nolimits(u,\alpha u,\beta u)_K\ge v`$ is the median of the three up-sets for $`u,\alpha u,\beta u`$. So for the orbit $`u^t`$, with the functions $`\varphi^t`$,

```math
\varphi^{t+1}(v)=\mathop{\mathrm{med}}\nolimits\bigl(\varphi^t(v),\,\varphi^t(v-y)+I,\,\varphi^t(v-y)+I+1\bigr),\qquad\varphi^0(v)=N\lceil v/D\rceil .
```

Put $`d^t(v)=\varphi^t(v)-\varphi^t(v-y)-I`$, $`\ b^t(v)=\min(\max(d^t(v),0),1)`$, $`\ c^t(v)=d^t(v)-b^t(v)`$. These depend only on the *cell* $`v`$ modulo $`D`$. Then

```math
\varphi^{t+1}(v)=\varphi^t(v)-c^t(v)=\varphi^t(v-y)+I+b^t(v),\qquad d^{t+1}(v)=b^t(v)+c^t(v-y). \qquad\text{(19)}
```

So the numbers $`c^t`$ are packets that move by $`+y`$ in each step, and $`b^t`$ are bits on the cells, with the rule described before Theorem 2. For $`t=0`$ we have $`d^0(v)=N-I`$ for $`1\le v\le y`$ and $`d^0(v)=-I`$ for $`y\lt v\le D`$. This gives the initial values: the packets that start in $`1,\dots,y`$ have $`b=1`$, $`c=N-I-1`$, and we call them *J-packets*; the others have $`b=0`$, $`c=-I`$, and we call them *O-packets*. A packet never changes its sign, and a packet $`0`$ stays $`0`$. **After a nonzero packet has come to a cell, the cell has the bit $`1`$ if the packet was positive and $`0`$ if it was negative**; this includes the case that the packet becomes $`0`$ there. By Lemma 6 the orbit becomes constant, and it is constant from the time on when all $`c^t`$ are $`0`$. So the number $`T`$ of Lemma 6 is the one defined before Theorem 2. Let $`\varphi,b`$ be the final values of $`\varphi^t,b^t`$.

**Lemma 9.** *Let $`s`$ be the last time when a packet that was nonzero before its arrival comes to the cell $`v`$, and $`s=0`$ if there is no such time. Then $`\varphi(v)\equiv(s+1)(I+b(v))`$ modulo $`N`$.*

*Proof.* Let the packet start in $`w=v-sy`$. (For $`s=0`$ take the packet that starts in $`v`$.) It was nonzero at the times $`0,\dots,s-1`$. So $`b^i(w+iy)=b'`$ for $`0\le i\le s`$ with the same bit $`b'`$, which is given by its type. By (19) $`\varphi^{i+1}(w+iy)=\varphi^i(w+(i-1)y)+I+b'`$, and $`\varphi^0\equiv0`$ modulo $`N`$. So $`\varphi^{s+1}(v)\equiv(s+1)(I+b')`$. After this no nonzero packet comes to $`v`$. So $`c^i(v)=0`$ for $`i\gt s`$, and $`\varphi^i(v)`$ and $`b^i(v)`$ do not change any more. $`\square`$

### 9.2 The two boundaries

Let $`Ny=ID`$. On each cycle of $`v\mapsto v+y`$ in $`\mathbb Z/D`$, which has the length $`m=D/\gcd(y,D)`$, the sum of the numbers $`b(v)=\varphi(v)-\varphi(v-y)-I`$ is $`Nym/D-Im=0`$. So $`b=0`$ everywhere, and by Lemma 9 all $`\varphi(v)`$ are divisible by $`g_0=\gcd(N,I)`$. So $`u_K\gt u_{K-1}`$ only if $`g_0`$ divides $`K`$. There is such a $`K`$, and by (18) the translation by $`N/n`$ maps the set of these $`K`$ to itself. So $`g_0`$ divides $`N/n`$, and $`p=h/n\ge hg_0/N`$. On the other hand, $`p`$ divides $`h`$ and $`b+c`$, and modulo $`h`$

```math
b+c\equiv c-a\equiv2aI+\sigma y=hI/N .
```

The number $`h'=hg_0/N`$ is an integer, since $`N/g_0`$ divides $`D`$ by $`Ny=ID`$. As $`h=(N/g_0)h'`$ and $`hI/N=(I/g_0)h'`$ with coprime factors, $`\gcd(h,b+c)=h'`$. So $`p=h'`$.

Let $`Ny=(I+1)D`$. Then in the same way the sum of the $`b(v)`$ over a cycle is its length, $`b=1`$ everywhere, all $`\varphi(v)`$ are divisible by $`g_1=\gcd(N,I+1)`$, $`p\ge hg_1/N`$, and $`a+c\equiv2a(I+1)+\sigma y=h(I+1)/N`$ gives $`\gcd(h,a+c)=hg_1/N=p`$.

### 9.3 The middle row

Let $`ID\lt Ny\lt(I+1)D`$. Then $`0\lt y\lt D`$. On each cycle of $`v\mapsto v+y`$ the sum of the $`b(v)`$ is neither $`0`$ nor the length. So there are cells $`v`$ with $`b(v)=1`$, $`b(v+y)=0`$, which we call *10-cells*, and cells with $`b(v)=0`$, $`b(v+y)=1`$, the *01-cells*.

**Lemma 10.** *All 10-cells have the same $`\varphi(v)`$ modulo $`N`$, or all 01-cells have the same $`\varphi(v)`$ modulo $`N`$.*

This proves $`p=h`$: by (18) $`\varphi(v+D/n)=\varphi(v)+N/n`$. So $`b`$ is invariant under $`v\mapsto v+D/n`$, and if $`v`$ is a 10-cell (01-cell), then so is $`v+D/n`$. By Lemma 10 $`N`$ divides $`N/n`$, so $`n=1`$.

*Proof of Lemma 10.* All packets move in the same way, so their order along $`v\mapsto v+y`$ does not change. "Ahead" means in the direction of $`+y`$. In the course of the proof some packets are declared *removed*; the others are *present*. We consider the following property of a time $`\tau`$, for integers $`P,Q\ge0`$, $`j,o\ge1`$, $`0\lt y'\lt D'`$.

**State $`S(P,Q,j,o;y',D')`$.**

1. All present J-packets have $`c=P`$, all present O-packets have $`c=-Q`$, and all removed packets have $`c=0`$.
2. The distance, counted in steps $`y`$, from a present packet to the next present packet ahead is $`j`$ if that one is a J-packet and $`o`$ if it is an O-packet.
3. If $`Z`$ is the next present packet ahead of $`X`$, then all cells after the place of $`X`$ up to the place of $`Z`$ have the bit $`1`$ if $`Z`$ is a J-packet, and $`0`$ if $`Z`$ is an O-packet.
4. The present packets can be numbered by $`\mathbb Z/D'`$ such that the next one ahead of $`v'`$ is $`v'+y'`$, and the J-packets are the numbers $`1,\dots,y'`$.

(If $`y`$ and $`D`$ are not coprime, there are several cycles. The properties are meant for all cycles with the same numbers.) For $`\tau=0`$ the state is $`S(N-I-1,I,1,1;y,D)`$, and all packets are present. By property 4, if $`y'\le D'/2`$, then the next present packets ahead of and behind a J-packet are O-packets; if $`y'\ge D'/2`$, the same holds with J and O exchanged.

**Stop.** If $`P=0`$, we stop, with the type J and $`t_1=\tau`$. If $`P\gt0`$ and $`Q=0`$, we stop with the type O and $`t_1=\tau`$.

**Round for $`P,Q\ge1`$ and $`y'\le D'/2`$.** As long as all present packets are nonzero, property 3 remains true from step to step: $`X`$ comes to a cell with the bit of $`Z`$ and leaves its own bit behind, and so does $`Z`$. So in each step all J-packets, and exactly those O-packets that have a J-packet next ahead, lose $`1`$ in absolute value. This holds for $`\min(P,Q)`$ steps.

- *(a) $`P\le Q`$.* At $`t_1=\tau+P`$ all J-packets become $`0`$. Stop, type J.
- *(b) $`P\gt Q`$.* At the time $`\tau+Q`$ the O-packets with a J-packet next ahead become $`0`$, and we remove them. Let $`O_1`$ be one of them, $`Z`$ the J-packet ahead of it, $`X`$ the present packet behind it. The cells after $`X`$ up to $`Z`$ now have the bits $`0^o1^j`$. After $`k`$ more steps, $`0\le k\le o`$, they have the bits $`0^{o-k}1^{j+k}`$, as long as the J-packets are nonzero. So in these steps $`X`$ comes to cells with the bit $`0`$; it loses $`1`$ in each step if it is a J-packet, and nothing if it is an O-packet. For all other pairs nothing changes. So all J-packets lose $`1`$ in each of these steps, and no O-packet loses anything.
  - *(b1) $`P\lt Q+o`$.* At $`t_1=\tau+P`$ all J-packets become $`0`$. Stop, type J.
  - *(b2) $`P\ge Q+o`$, $`y'=D'/2`$.* Then J- and O-packets alternate, and at $`t_1=\tau+Q`$ all O-packets have become $`0`$. Stop, type O.
  - *(b3) $`P\ge Q+o`$, $`y'\lt D'/2`$.* At the time $`\tau+Q+o`$ we have the state $`S(P-Q-o,\,Q,\,j+o,\,o;\,y',\,D'-y')`$. Properties 1 to 3 have been shown; the cells between $`X`$ and $`Z`$ all have the bit $`1`$, and there are $`o+j`$ of them. For property 4: the removed packets are the $`v'`$ with $`v'+y'\in\lbrace1,\dots,y'\rbrace`$ modulo $`D'`$, that is $`D'-y'+1,\dots,D'`$. For $`1\le v'\le D'-y'`$ the next present packet ahead is $`v'+y'`$ if this is at most $`D'-y'`$, and otherwise $`v'+2y'-D'=v'+y'-(D'-y')`$. So it is $`v'+y'`$ modulo $`D'-y'`$, and the J-packets are still $`1,\dots,y'`$.

**Round for $`P,Q\ge1`$ and $`y'\gt D'/2`$.** The same with J and O exchanged: stop with the type O at $`t_1=\tau+Q`$ if $`Q\lt P+j`$; otherwise remove the J-packets that have an O-packet next ahead, and at the time $`\tau+P+j`$ we have the state $`S(P,\,Q-P-j,\,j,\,o+j;\,2y'-D',\,y')`$. For property 4: the O-packets are $`y'+1,\dots,D'`$, the removed ones are $`1,\dots,D'-y'`$; subtract $`D'-y'`$ from the numbers of the others.

As $`D'`$ decreases, the procedure stops.

*End of the proof.* Let it stop with the type J at $`t_1`$. (For the type O exchange $`0`$ and $`1`$, and the signs.)

(i) *At the time $`t_1`$ no packet is positive, and each present J-packet was nonzero at all times before $`t_1`$.* The first part is clear, since the removed packets are $`0`$. For the second part: at the beginning of a round $`P\gt0`$, and if $`P`$ becomes $`0`$, then in the last step before $`t_1`$; in the case (b3) with $`P=Q+o`$ this is so because each J-packet loses $`1`$ in each step of the round. In the rounds of the other kind $`P`$ does not change.

(ii) *If $`b^{t_1}(v)=1`$ and $`b^{t_1}(v+y)=0`$, then $`v`$ is the place of a present J-packet at the time $`t_1`$.* If the stop is at the beginning of a round or in the case (a), this follows from property 3. In the case (b1) the cells between two present packets have the bits $`0\cdots01\cdots1`$ if the one ahead is a J-packet, and only $`0`$ if it is an O-packet. So the bit changes from $`1`$ to $`0`$ only after the place of a J-packet.

(iii) *If $`v`$ is a final 10-cell, then $`b^{t_1}(v)=1`$, $`b^{t_1}(v+y)=0`$, and no nonzero packet comes to $`v`$ after $`t_1`$.* After $`t_1`$ all nonzero packets are negative and leave the bit $`0`$. Since $`b(v)=1`$ at the end, none comes to $`v`$ after $`t_1`$, and $`b^i(v)=1`$ for $`i\ge t_1`$. Suppose $`b^{t_1}(v+y)=1`$. Then a nonzero negative packet comes to $`v+y`$ at some time $`i+1\gt t_1`$. At the time $`i\ge t_1`$ it was in $`v`$ and nonzero, so $`b^i(v)=0`$, a contradiction.

So the last arrival of a nonzero packet in a final 10-cell $`v`$ is that of a present J-packet at the time $`t_1`$ (for $`t_1=0`$ it starts there). By Lemma 9, $`\varphi(v)\equiv(t_1+1)(I+1)`$ modulo $`N`$ for all 10-cells. For the type O we get $`\varphi(v)\equiv(t_1+1)I`$ for all 01-cells. $`\square`$

This completes the proof of Theorem 1.

## 10 The preperiod in the case (H)

We prove Theorem 2. Let $`ID\le Ny\le(I+1)D`$ and $`M\ge\max(N,T)+2`$, where $`T`$ is as in Theorem 2.

### 10.1 Two inverse functions

For $`v\ge1`$ let $`\Phi(v)=\min\lbrace K:x_K\ge v\rbrace`$ and $`\Psi(v)=\min\lbrace K:A_K\ge v\rbrace`$; for $`v\le0`$ let $`\Phi(v)=\Psi(v)=0`$. From (3) we get for $`v\ge1`$

```math
\begin{gathered}
\Psi(v)=\min\bigl(\Phi(v-D)+N,\ \Phi(v-Y)+J+1\bigr),\\
\Phi(v)=\max\bigl(\Psi(v),\ \Psi(v-D)+N-1,\ \Psi(v-Y)+J\bigr),\quad\text{the last term only for }v\gt Y .
\end{gathered}\qquad\text{(20)}
```

Indeed $`A_K\ge v`$ means that $`x_{K-1}\ge v`$, or $`K\ge N`$ and $`x_{K-N}\ge v-D`$, or $`K\ge J+1`$ and $`x_{K-J-1}\ge v-Y`$. The first possibility would give the term $`\Phi(v)+1`$, which can be left out because $`\Phi(v)\ge\Psi(v)`$. And $`x_K\ge v`$ means that $`A_K\ge v`$, that $`A_{K-N+1}\ge v-D`$ if $`K\ge N-1`$, and that $`A_{K-J}\ge v-Y`$ if $`K\ge J`$. The conditions "if" do no harm, since $`x_K=0`$ for $`K\lt N-1`$ and $`x_K\le MD\le Y`$ for $`K\lt J`$.

By (4), $`\Phi(v)=\Psi(v)=\varphi^0(v)`$ for $`1\le v\le MD`$, with $`\varphi^0(v)=N\lceil v/D\rceil`$. By (20) the values at $`v`$ depend only on those at $`v-D`$ and $`v-Y`$.

For the packet that starts in the cell $`w`$, $`1\le w\le D`$, for $`t\ge0`$ and integers $`i`$ we consider the number

```math
v(w,t,i)=w+MD+tY+iD,\qquad v(w,t,i)-D=v(w,t,i-1),\qquad v(w,t,i)-Y=v(w,t-1,i)\ (t\ge1). \qquad\text{(21)}
```

Its cell is $`w+ty`$, the place of the packet at the time $`t`$. For $`i\ge0`$ we call these numbers the *level* $`t`$; every $`v\gt MD`$ is $`v(w,t,i)`$ for exactly one triple with $`0\le i\lt M`$, or $`i=M`$ and $`w\le y`$, since these $`w+iD`$ are the numbers $`1,\dots,Y`$. We say that $`(w,t,i)`$ is *in the range* if

```math
\max(N,T)-M\le i\lt M,\qquad\text{or}\quad i=M\ \text{and}\ w\le y .
```

**Lemma 11.** *Let $`(w,t,i)`$ be in the range, $`v=v(w,t,i)`$, and let $`c=c^t(v)`$ be the value of the packet from $`w`$ at the time $`t`$. Put $`\mathrm{old}=\varphi^t(v)`$ and $`\mathrm{new}=\varphi^{t+1}(v)=\mathrm{old}-c`$.*

- *If $`c=0`$, then $`\Phi(v)=\Psi(v)=\mathrm{old}`$.*
- *If $`c\lt0`$, then $`\Phi(v)=\mathrm{old}`$ for $`i\lt t`$ and $`\mathrm{new}`$ for $`i\ge t`$; $`\ \Psi(v)=\mathrm{old}`$ for $`i\le t`$ and $`\mathrm{new}`$ for $`i\gt t`$.*
- *If $`c\gt0`$, put $`\Lambda=N-I-1-c`$. There are integers $`a_1,\dots,a_c`$, which depend on $`w,t`$, with $`\Lambda\le a_k\le\Lambda+k-1`$, such that for $`1\le k\le c`$: $`\ \mathrm{old}-\Psi(v)\ge k`$ if and only if $`i\ge a_k`$, and $`\mathrm{old}-\Phi(v)\ge k`$ if and only if $`i\ge a'_k`$, where $`a'_1=a_1`$ and $`a'_k=\max(a_k,a_{k-1}+1)`$ for $`k\ge2`$. Both differences are between $`0`$ and $`c`$.*

*In particular $`\Phi(v)=\Psi(v)=\mathrm{new}`$ if $`i\ge\max(N-I-2,\,t+1)`$, and $`\Phi(v)=\Psi(v)=\varphi^T(v)`$ if $`t\ge T`$.*

*Proof.* The last statement follows from the others: for $`c\gt0`$ we have $`a_c,a'_c\le\Lambda+c-1=N-I-2`$, and for $`t\ge T`$ all $`c`$ are $`0`$. We use induction on $`t`$, and for fixed $`t`$ on $`i`$.

*$`i\lt0`$.* If $`t=0`$, then $`v\le MD`$ and $`\Phi=\Psi=\varphi^0=\mathrm{old}`$. If $`t\ge1`$, then $`v=v(w',t-1,i')`$, where $`w'=w+y`$ and $`i'=i+M`$, or $`w'=w+y-D\le y`$ and $`i'=i+M+1`$. This triple is in the range, and $`i'\ge\max(N,T)`$. For $`t\le T`$ we have $`i'\ge\max(N-I-2,t)`$, so $`\Phi(v)=\Psi(v)=\varphi^t(v)=\mathrm{old}`$ by the "in particular" for $`t-1`$; for $`t\gt T`$ it is the last part of it. This agrees with the lemma, because $`a_k\ge\Lambda\ge0`$; a positive $`c`$ is at most $`N-I-1`$.

*$`i\ge0`$, preparation.* Let $`t\ge1`$. The number $`v-Y=v(w,t-1,i)`$ is in the range. Let $`\beta=b^{t-1}(v)`$, $`\mathrm{in}=\varphi^{t-1}(v-y)`$, $`\mathrm{in}'=\varphi^t(v-y)`$. Then by (19)

```math
\mathrm{old}=\mathrm{in}+I+\beta,\qquad\mathrm{new}=\mathrm{in}'+I+b^t(v).
```

As $`\varphi(v-Y)+J=\varphi(v-y)+I`$, the lemma for $`t-1`$ says how the last terms in (20) are, namely $`F+I+1`$ and $`S+I`$, where $`F`$ and $`S`$ are $`\mathrm{in}`$, $`\mathrm{in}'`$ or numbers between them, as given there for $`\Phi`$ and $`\Psi`$. The value of the input packet is $`c_{\mathrm{in}}=\mathrm{in}-\mathrm{in}'=c+b^t(v)-\beta`$. The terms with $`v-D`$ are $`\Phi(v-D)+N`$ and $`\Psi(v-D)+N-1`$; by $`\varphi(v-D)+N=\varphi(v)`$ they are the values for $`i-1`$, which we write as $`\Phi_{i-1}`$ and $`\Psi_{i-1}-1`$.

*$`t=0`$, $`w\le y`$.* Here $`c=N-I-1`$, $`\Lambda=0`$, and $`v-Y=w-y+iD`$ with $`\varphi^0(v-Y)=iN`$. If $`i=M`$, then $`v-Y\le MD`$, too. The last term of $`\Psi`$ is $`iN+J+1=\mathrm{old}-c=\mathrm{new}`$, and $`\Phi_{i-1}\ge\mathrm{new}`$. So $`\Psi(v)=\mathrm{new}`$. The terms of $`\Phi`$ are $`\mathrm{new}`$, $`\Psi_{i-1}-1`$ and, for $`i\ge1`$, $`\mathrm{new}-1`$. For $`i=0`$ we have $`\Psi_{-1}=\mathrm{old}`$, so $`\Phi(v)=\max(\mathrm{new},\mathrm{old}-1)`$. For $`i\ge1`$, $`\Phi(v)=\mathrm{new}`$. So the lemma holds with $`a_k=0`$ for all $`k`$; for $`c=0`$ it holds, too.

*$`t=0`$, $`w\gt y`$.* Here $`c=-I`$, $`i\lt M`$, $`\varphi^0(v-Y)=(i+1)N`$, and $`v\gt Y`$. The last terms are $`\mathrm{new}+1`$ for $`\Psi`$ and $`\mathrm{new}`$ for $`\Phi`$. For $`i=0`$: $`\Psi=\min(\mathrm{old},\mathrm{new}+1)=\mathrm{old}`$, $`\Phi=\max(\mathrm{old},\mathrm{old}-1,\mathrm{new})=\mathrm{new}`$. For $`i\ge1`$: $`\Psi=\min(\mathrm{new},\mathrm{new}+1)=\mathrm{new}`$, and $`\Phi=\mathrm{new}`$, since $`\Psi_{i-1}\le\mathrm{new}`$.

*$`t\ge1`$, $`c\lt0`$.* Then $`b^t(v)=0`$ and $`c_{\mathrm{in}}=c-\beta\lt0`$. By induction $`F=\mathrm{in}`$ for $`i\lt t-1`$, $`F=\mathrm{in}'`$ for $`i\ge t-1`$, $`S=\mathrm{in}`$ for $`i\le t-1`$, $`S=\mathrm{in}'`$ for $`i\ge t`$. And $`\mathrm{new}=\mathrm{in}'+I`$.

- $`i\lt t`$: $`\Phi_{i-1}=\Psi_{i-1}=\mathrm{old}`$, and $`F+I+1\ge\mathrm{in}+I+1\ge\mathrm{old}`$. So $`\Psi=\mathrm{old}`$. $`\Phi=\max(\mathrm{old},\mathrm{old}-1,\mathrm{in}+I)=\mathrm{old}`$.
- $`i=t`$: $`\Psi=\min(\mathrm{old},\mathrm{new}+1)=\mathrm{old}`$, $`\ \Phi=\max(\mathrm{old},\mathrm{old}-1,\mathrm{new})=\mathrm{new}`$.
- $`i\gt t`$: $`\Psi=\min(\mathrm{new},\mathrm{new}+1)=\mathrm{new}`$, $`\ \Phi=\max(\mathrm{new},\Psi_{i-1}-1,\mathrm{new})=\mathrm{new}`$.

*$`t\ge1`$, $`c\gt0`$.* Then $`b^t(v)=1`$, $`c_{\mathrm{in}}=c+1-\beta\gt0`$, $`\mathrm{new}=\mathrm{in}'+I+1`$. Let $`\bar a_k`$, $`\bar a'_k`$ be the numbers of the lemma for the input, $`1\le k\le c_{\mathrm{in}}`$. We call $`\mathrm{old}-\Psi(v)`$ the drop of $`\Psi(v)`$, and so on; for the input it is $`\mathrm{in}-S`$, $`\mathrm{in}-F`$. By (20),

```math
\mathop{\mathrm{drop}}\nolimits\Psi(v)=\max\bigl(\mathop{\mathrm{drop}}\nolimits\Phi_{i-1},\ \mathop{\mathrm{drop}}\nolimits{}F-(1-\beta)\bigr).
```

We claim that this is $`\max(0,\mathop{\mathrm{drop}}\nolimits{}F-(1-\beta))`$. For $`i=0`$ we have $`\Phi_{-1}=\mathrm{old}`$. For $`i\ge1`$, $`\Phi_{i-1}\ge\Psi_{i-1}`$, so the drop of $`\Phi_{i-1}`$ is at most that of $`\Psi_{i-1}`$, and by induction this is the claimed number for $`i-1`$, which is not larger than that for $`i`$, because the drop of $`F`$ does not decrease with $`i`$. So the lemma holds for $`\Psi`$ with $`a_k=\bar a'_{k+1-\beta}`$. For $`\Phi`$, (20) gives

```math
\mathop{\mathrm{drop}}\nolimits\Phi(v)=\min\bigl(\mathop{\mathrm{drop}}\nolimits\Psi(v),\ \mathop{\mathrm{drop}}\nolimits\Psi_{i-1}+1,\ \mathop{\mathrm{drop}}\nolimits{}S+\beta\bigr).
```

The third number can be left out: as $`S\le F`$, $`\mathop{\mathrm{drop}}\nolimits{}S+\beta\ge\max(0,\mathop{\mathrm{drop}}\nolimits{}F-(1-\beta))`$. So $`\mathop{\mathrm{drop}}\nolimits\Phi(v)\ge k`$ means $`i\ge a_k`$ and, for $`k\ge2`$, $`i-1\ge a_{k-1}`$. This is the statement on $`\Phi`$.

*Bounds.* Let $`\bar\Lambda=N-I-1-c_{\mathrm{in}}`$. From $`\bar\Lambda\le\bar a_k\le\bar\Lambda+k-1`$ we get $`\bar a'_1=\bar\Lambda`$ and $`\bar\Lambda+1\le\bar a'_k\le\bar\Lambda+k-1`$ for $`k\ge2`$. If $`\beta=1`$, then $`\Lambda=\bar\Lambda`$ and $`a_k=\bar a'_k`$. If $`\beta=0`$, then $`\Lambda=\bar\Lambda+1`$ and $`a_k=\bar a'_{k+1}`$ is between $`\bar\Lambda+1`$ and $`\bar\Lambda+k`$. In both cases $`\Lambda\le a_k\le\Lambda+k-1`$.

*$`t\ge1`$, $`c=0`$.* By (19) $`d^t(v)=\beta+c_{\mathrm{in}}`$ is $`0`$ or $`1`$. So $`c_{\mathrm{in}}=0`$, or $`c_{\mathrm{in}}=1`$ and $`\beta=0`$, or $`c_{\mathrm{in}}=-1`$ and $`\beta=1`$. By induction on $`i`$, $`\Phi_{i-1}=\Psi_{i-1}=\mathrm{old}`$. So we have to show $`F+I+1\ge\mathrm{old}\ge S+I`$. In the first case $`F=S=\mathrm{in}`$ and $`\mathrm{old}=\mathrm{in}+I+\beta`$. In the second case $`F\ge\mathrm{in}-1`$, $`S\le\mathrm{in}`$, $`\mathrm{old}=\mathrm{in}+I`$. In the third case $`F\ge\mathrm{in}`$, $`S\le\mathrm{in}+1`$, $`\mathrm{old}=\mathrm{in}+I+1`$. $`\square`$

*Values.* If a packet is positive at the time $`t`$, then all cells got the bit $`1`$ from it up to this time, and by (19) $`\varphi^{t+1}(v)=\varphi^0(v-(t+1)y)+(t+1)(I+1)`$ for $`v=v(w,t,i)`$. If it is negative, then the last term is $`(t+1)I`$. Inserting $`v-(t+1)y=w-y+((t+1)M+i)D`$ we get

```math
\varphi^{t+1}(v(w,t,i))=\begin{cases}(t+1)(J+1)+iN,&\text{if the packet is positive at the time }t,\\(t+1)(J+N)+(i-t)N,&\text{if it is negative at the time }t.\end{cases}\qquad\text{(22)}
```

For every packet the first number is an upper bound if $`w\le y`$, and the second one is a lower bound if $`w\gt y`$, because the bits are $`0`$ or $`1`$.

### 10.2 The last places where $`x,A`$ are not final

Let $`T\ge1`$ and $`u=u^T`$. Then $`1\le y\lt D`$: for $`y=0`$ the case (H) means $`I=0`$, and for $`y=D`$ it means $`I=N-1`$, and in both cases all packets are $`0`$ at the beginning. By Lemma 11, $`\Phi(v)=\Psi(v)=\varphi^T(v)`$ in the levels $`t\ge T`$. By the condition on $`M`$ the triples $`(w,T-1,i)`$ with $`-2\le i\lt M`$ are in the range. For them the packets in $`W^\pm`$ have the values $`\pm1`$, and the other ones $`0`$. We use:

- *$`w\in W^-`$.* $`\Psi(v)=\varphi^T(v)-1`$ for $`i\le T-1`$ and $`\Psi(v)=\varphi^T(v)`$ for $`i\ge T`$; $`\Phi(v)=\varphi^T(v)`$ for $`i\ge T-1`$, and it is smaller by $`1`$ for $`i\le T-2`$.
- *$`w\in W^+`$.* $`\Phi(v)=\Psi(v)=\varphi^T(v)+1`$ for $`i\le i^\ast:=N-I-3`$, and both are $`\varphi^T(v)`$ for $`i\gt i^\ast`$; here $`\Lambda=N-I-2=a_1`$. As a packet in $`W^+`$ was positive at the beginning, $`I\le N-2`$ and $`i^\ast\ge-1`$; so the places with $`i=i^\ast`$ and $`i=i^\ast-1`$ are in the range.

Let

```math
K^-=T(J+N)-1,\qquad K^+=T(J+1)+i^\ast N .
```

By (22), $`\varphi^T(v)=K^-+1`$ for $`v=v(w,T-1,T-1)`$, $`w\in W^-`$, and $`\varphi^T(v)=K^+`$ for $`v=v(w,T-1,i^\ast)`$, $`w\in W^+`$.

*All is final after $`\max(K^-,K^+)`$&#8203;*, where $`K^-`$ or $`K^+`$ is left out if $`W^-`$ or $`W^+`$ is empty. We have $`x_K=u_K`$ if and only if for all $`v`$ the inequalities $`\Phi(v)\le K`$ and $`\varphi^T(v)\le K`$ are equivalent, and the same for $`A_K`$ and $`\Psi`$. Let $`v_0`$ be the largest $`v`$ with $`\Phi(v)\ne\varphi^T(v)`$. It is a place $`v(w,T-1,i)`$ with $`w\in W^\pm`$ and $`i\ge-1`$, by the list. For $`v\gt v_0`$ there is nothing to show, and for $`v\le v_0`$ both inequalities are true if $`K\ge\max(\Phi(v_0),\varphi^T(v_0))`$. If $`v_0`$ belongs to $`W^+`$, this maximum is $`K^++1`$; if it belongs to $`W^-`$, then $`i=T-2`$, and by (22) it is $`K^-+1-N\le K^-`$. In the same way for $`\Psi`$ the maximum is $`K^++1`$ or $`K^-+1`$. So for $`K\gt\max(K^-,K^+)`$ all is final, and also: *if $`K^-\gt K^+`$ or $`W^+=\emptyset`$, then $`x_{K^-}=u_{K^-}`$.*

*Values.* If $`W^-\ne\emptyset`$:

```math
\text{(a)}\ A_{K^-}=T(Y+D)-y-(D-\max W^-),\qquad\text{(b)}\ u_{K^-}=TY+(T-1)D .
```

If $`W^+\ne\emptyset`$:

```math
\text{(c)}\ u_{K^+}=TY+i^\ast D,\qquad\text{(d)}\ x_{K^+}=TY+i^\ast D-y-1+\min W^+ .
```

*Proof.* (a) Let $`v=v(\max W^-,T-1,T-1)`$, which is the number on the right. $`\Psi(v)=K^-`$, so $`A_{K^-}\ge v`$. At $`v+1`$ we have $`\varphi^T\ge\varphi^T(v)=K^-+1`$. The number $`v+1`$ is $`v(w,T-1,T-1)`$ with $`w=\max W^-+1\notin W^-`$, or $`v(1,T-1,T)`$; so it does not have $`\Psi\lt\varphi^T`$. Hence $`\Psi(v+1)\ge K^-+1`$, and $`A_{K^-}=v`$.

(b) Let $`v=v(y,T-1,T-1)=TY+(T-1)D`$. The next number is $`v(y+1,T-1,T-1)`$, and there $`\varphi^T\ge K^-+1`$ by the lower bound after (22). At $`v`$ we have $`\varphi^{T-1}(v)\le\varphi^{T-1}(v(w,T-1,T-1))=K^-`$ for $`w\in W^-`$, since $`w\gt y`$. The packet from $`y`$ is not negative, so $`\varphi^T(v)\le\varphi^{T-1}(v)\le K^-`$.

(c) Let $`v=v(y,T-1,i^\ast)=TY+i^\ast D`$. By the upper bound after (22), $`\varphi^T(v)\le K^+`$. At the next number, $`v(y+1,T-1,i^\ast)`$, we have $`\varphi^{T-1}\ge\varphi^{T-1}(v(w,T-1,i^\ast))=K^++1`$ for $`w\in W^+`$, and the packet from $`y+1`$ is not positive, so $`\varphi^T\ge\varphi^{T-1}\ge K^++1`$.

(d) Let $`v=v(\min W^+,T-1,i^\ast)`$. Then $`\Phi(v)=K^++1`$. At $`v-1`$ we have $`\varphi^T\le\varphi^T(v)=K^+`$. The number $`v-1`$ is $`v(w,T-1,i^\ast)`$ with $`w=\min W^+-1`$, or $`v(D,T-1,i^\ast-1)`$, and does not belong to $`W^+`$, so $`\Phi\le\varphi^T`$ there. Hence $`x_{K^+}=v-1`$. $`\square`$

### 10.3 Proof of Theorem 2

The pair $`(x,A)`$ is final in the levels $`t\ge T`$, so the condition $`M\ge\max(N,T)+2`$ is enough for what was used on the late part in the case (H) in 8.1, 8.2 and 8.4. So $`p`$ is as in Theorem 1 for these $`M`$. This also holds for $`\sigma=-1`$ and $`D\lt a\lt2D`$.

Let $`g_0`$ be the word given by $`x=A=u`$ and the Lemmas 3 and 4. It has the period $`p`$ and is defined for all $`n\ge0`$. If $`T=0`$, then $`u=e`$ and $`x=A=e`$ for all $`K`$: by Lemma 11 for the $`v\gt MD`$, by (4) for the others. So $`g=g_0`$ and $`\ell=0`$.

Let $`T\ge1`$, and let $`n_0`$ be the last $`n`$ with $`g(n)\ne g_0(n)`$. Then $`g(n_0+p)=g_0(n_0+p)=g_0(n_0)\ne g(n_0)`$, and $`g`$ has the period $`p`$ from $`n_0+1`$ on. So $`\ell=n_0+1`$. We determine $`n_0`$. We use $`b+c=2a(J+N)+\sigma(Y+D)`$, $`a+c=2a(J+1)+\sigma Y`$, $`h=2aN+\sigma D`$.

*First case: $`W^-\ne\emptyset`$, and $`K^-\gt K^+`$ or $`W^+=\emptyset`$.* Let $`K=K^-`$. Then $`x_K=u_K`$, $`A_K\gt u_K`$ by (a), (b) and $`\max W^-\gt y`$, and after the place $`K`$ all is final.

- $`\sigma=+1`$. The last element of $`B^\ast_K`$ has $`m=a+A_K-1\ge a+u_K`$. So $`g=3`$, $`g_0=1`$ there. The next block $`O_K`$ begins at $`a+A_K`$ and has the right values, and all units after it, too. So $`\ell=2aK+a+A_K=T(b+c)-a-y-(D-\max W^-)`$.
- $`\sigma=-1`$. The place $`m=-u_K-1`$ is in $`B_K`$, so $`g=3`$. For $`g_0`$ it is in $`O_{K-1}`$, so $`g_0=1`$. From $`m=-u_K`$ on, all is final. So $`\ell=2aK-u_K=T(b+c)-2a+D`$.

*Second case: $`W^+\ne\emptyset`$, and $`K^-\le K^+`$ or $`W^-=\emptyset`$.* Let $`K=K^+`$. Then $`x_K\lt u_K`$ by (c), (d) and $`\min W^+\le y`$, and after the place $`K`$ all is final.

- $`\sigma=+1`$. In the unit $`K+1`$ the place $`m=u_K-1`$ is in $`B_{K+1}`$, which goes from $`x_K`$ to $`A_{K+1}=u_{K+1}\ge u_K`$. So $`g=2`$. For $`g_0`$ it is in $`O_K`$, so $`g_0=1`$. After it all is final. So $`\ell=2a(K+1)+u_K=T(a+c)+i^\ast h+2a`$.
- $`\sigma=-1`$. The last element of $`B^\ast_K`$ has $`m=a-x_K-1\ge a-u_K`$. So $`g=2`$, $`g_0=1`$ there. The next block $`O_K`$ begins at $`a-x_K`$ and has the right values, and after it all is final. So $`\ell=2aK+a-x_K=T(a+c)+i^\ast h+a+y+1-\min W^+`$.

*The maximum.* If only one of $`W^\pm`$ is nonempty, we are done. Let both be nonempty. In the first case we have $`K^+\lt K^-`$. The number in the table for $`W^+`$ minus $`1`$ is the place that was considered in the second case, which is in the unit $`K^+`$ or, for $`\sigma=+1`$, at the coordinate $`u_{K^+}-1\lt a+A_{K^-}-1`$ of the unit $`K^++1\le K^-`$. For $`\sigma=+1`$ this is smaller than $`n_0`$. For $`\sigma=-1`$ the two places are $`2aK^++a-x_{K^+}-1`$ and $`n_0=2aK^--u_{K^-}-1`$. If $`K^-=K^++1`$, then $`u_{K^-}\lt A_{K^-}\le x_{K^+}+D\lt x_{K^+}+a`$ by (6), so the first one is smaller; if $`K^-\ge K^++2`$, note that $`2aK-u_K`$ increases with $`K`$ and $`u_{K^++1}\le u_{K^+}+D\le x_{K^+}+2D\le x_{K^+}+a`$. In the second case, $`K^-\le K^+`$, the number for $`W^-`$ minus $`1`$ is in the unit $`K^-`$ at the coordinate $`a+A_{K^-}-1`$ or $`-u_{K^-}-1`$; this is before the place $`n_0`$, which is in the unit $`K^++1`$ or in the unit $`K^+`$ at the coordinate $`a-x_{K^+}-1\gt-u_{K^+}-1`$. Here the values (a) to (d) are used, which hold in both cases. So $`\ell`$ is the larger one of the two numbers. $`\square`$

The increment in Theorem 1 is $`i=T`$ in the case (H), if $`\sigma=+1`$ or $`a\ge2D`$.

## 11 A bound for $`T`$

We prove Theorem 3. Let $`ID\le Ny\le(I+1)D`$ and $`N\ge2`$. If $`y=0`$ or $`y=D`$, then $`T=0`$, as shown at the beginning of 10.2. So let $`0\lt y\lt D`$. We use the states $`S(P,Q,j,o;y',D')`$ and the rounds of 9.3. They were introduced there for the middle row, but this was not used for the rounds, so they are available on the two boundaries, too.

**Lemma 12.** *For each state $`S(P,Q,j,o;y',D')`$ that occurs at a time $`\tau`$,*

```math
N=jQ+oP+jo,\qquad\tau=N-1-P-Q. \qquad\text{(23)}
```

*Proof.* For $`\tau=0`$ we have $`P=N-I-1`$, $`Q=I`$, $`j=o=1`$. The round (b3) replaces $`(P,Q,j,o)`$ by $`(P-Q-o,Q,j+o,o)`$, and $`(j+o)Q+o(P-Q-o)+(j+o)o=jQ+oP+jo`$; $`\tau`$ grows by $`Q+o`$, and $`P`$ decreases by this number. In the other kind of rounds J and O are exchanged. $`\square`$

Let the procedure stop with the type J at $`t_1`$. The type O is treated at the end. Let $`S(P,Q,j,o;y',D')`$ be the last state before the stop, at the time $`\tau`$. Then $`t_1=\tau+P`$ in all three cases, namely $`P=0`$, (a) and (b1). So by (23)

```math
t_1=N-1-Q. \qquad\text{(24)}
```

At $`t_1`$ no packet is positive. If there is no negative one, either, then $`T=t_1\le N-1\le2N-3`$. This is so if $`Q=0`$. So let $`Q\ge1`$, and let negative packets be left at $`t_1`$.

### 11.1 When a negative packet becomes $`0`$

Consider a time from which on no packet is positive, with bits $`b`$ and packets $`c`$, and a packet $`X`$ in the cell $`z`$ with $`c\lt0`$. Then $`X`$ becomes $`0`$ when it comes to the cell $`z+sy`$, where $`s`$ is the least positive number with

```math
\sum_{i=1}^{s}b(z+iy)=\sum_{i=0}^{s-1}|c(z+iy)|. \qquad\text{(25)}
```

*Proof.* We continue the bits and the packets periodically from the cycle of $`z`$ to all integers $`i`$. No bit changes from $`0`$ to $`1`$. A cell with the bit $`1`$ gets the bit $`0`$ from the first packet that is still nonzero when it arrives, and this packet loses $`1`$. The packets come to a cell in the order of their distance behind it. Write for each $`i`$ first a closing bracket if $`b(z+iy)=1`$, then $`|c(z+iy)|`$ opening brackets. Then a cell with the bit $`1`$ is taken by the packet to which its closing bracket is matched. $`X`$ becomes $`0`$ when the first one of its brackets is matched, and this is where the number of closing brackets after $`X`$ is for the first time equal to the number of opening brackets, those of $`X`$ included. $`\square`$

### 11.2 The count along the present packets

Write the present packets as letters J and O, in the numbering of property 4: the letter after $`v'`$ is $`v'+y'`$ modulo $`D'`$, and the letters J are $`1,\dots,y'`$. Let $`\lambda_J=j+P`$. Let $`X`$ be a letter O. We read the letters from $`X`$ on, and after $`m`$ letters J and $`n`$ letters O, $`X`$ included, we put $`S(m,n)=m\lambda_J-nQ`$.

**Lemma 13.** *Let $`X`$ be a packet that is negative at $`t_1`$. It becomes $`0`$ at the time*

```math
t_1+(n-1)o+mj-S(m,n), \qquad\text{(26)}
```

*where the last letter that was read is the first letter J after which $`S(m,n)\ge0`$.*

*Proof.* We call the difference of the left and the right side of (25), taken up to some cell, the *balance*. It increases only at cells with the bit $`1`$, by $`1`$ each time. We have to find where it becomes $`0`$ for the first time. The distance from the place of $`X`$ to the place of the last letter is $`(n-1)o+mj`$ by property 2.

*$`P=0`$.* Then $`t_1=\tau`$. By property 3 there are $`j`$ ones before and at the place of each letter J, and $`o`$ zeros before and at the place of each letter O, and each O has $`|c|=Q`$. So after complete letters the balance is $`S(m,n)`$. It is negative after $`X`$, it decreases at letters O, and it increases at letters J. So it becomes $`0`$ in the ones of the first J with $`S(m,n)\ge0`$, $`S(m,n)`$ cells before the last one.

*$`1\le P\le Q`$ and $`y'\le D'/2`$, case (a).* Between $`\tau`$ and $`t_1`$ all present packets have moved $`P`$ steps, and properties 2 and 3 still hold. At $`t_1`$ each J is $`0`$. The O next behind each J has $`|c|=Q-P`$, the other O have $`|c|=Q`$. After complete letters, the last one of which is a J, the balance is $`mj-(nQ-mP)=S(m,n)`$. Before the ones of a J the balance is negative as long as $`S\lt0`$ after the letters J before it: the letter before this J is an O; if it is $`X`$, then the balance is $`-|c|\lt0`$; otherwise the balance was negative after $`X`$ or after the last J, and did not increase. So the first zero is as before.

*$`Q\lt P\lt Q+o`$ and $`y'\le D'/2`$, case (b1).* We start at the time $`\tau+Q`$. Then the O next behind each J is $`0`$, and the other O have $`|c|=Q`$. Let $`e=P-Q`$, so $`1\le e\lt o`$. In the next $`e`$ steps each J-packet comes to the first $`e`$ of the $`o`$ cells with the bit $`0`$ in front of it and gives them the bit $`1`$. Then it is $`0`$. The packets behind it come to these cells later than the J-packet, and the next packet ahead has started in front of them. So for the negative packets it is the same as if at the time $`\tau+Q`$ these bits were $`1`$ and all J-packets were $`0`$. Now to each letter J there belong $`j+e`$ successive ones, the last $`e`$ of them after its place. The balance after them is $`m(j+e)-(n-m)Q=m(j+P)-nQ=S(m,n)`$. As before, the first zero is $`S(m,n)`$ cells before the last of the ones of the first J with $`S(m,n)\ge0`$. The distance from $`X`$ is $`(n-1)o+mj+e-S(m,n)`$, and $`\tau+Q+e=t_1`$. $`\square`$

### 11.3 Proof of Theorem 3

*The total balance.* By (19) the sum of the final bits $`b(v)=\varphi(v)-\varphi(v-y)-I`$ over all cells is $`Ny-ID\ge0`$. After $`t_1`$ each step that changes a bit from $`1`$ to $`0`$ decreases some $`|c|`$ by $`1`$. So at $`t_1`$ the number of ones minus the sum of all $`|c|`$ is $`Ny-ID`$, too. By the proof of Lemma 13 each letter J contributes $`\lambda_J`$ to this number and each letter O contributes $`-Q`$. Hence $`y'\lambda_J\ge(D'-y')Q`$, that is

```math
y'(\lambda_J+Q)\ge D'Q .
```

*A letter J with $`S\ge0`$ comes soon.* Let $`X`$ be the letter $`v'`$, so $`y'\lt v'\le D'`$. Among the first $`k`$ letters $`v',v'+y',v'+2y',\dots`$ modulo $`D'`$ there are at least $`\lfloor ky'/D'\rfloor`$ letters J, because each time the sum passes a multiple of $`D'`$ the new number is in $`1,\dots,y'`$, and $`v'+(k-1)y'\gt ky'`$. For $`k=\lambda_J+Q`$ these are at least $`Q`$ letters. So after the first $`\lambda_J+Q`$ letters from $`X`$ on, with $`Q'\ge Q`$ letters J among them, $`S=Q'\lambda_J-(\lambda_J+Q-Q')Q\ge Q\lambda_J-\lambda_JQ=0`$. As $`S`$ increases only at letters J, the letter in Lemma 13 exists, and $`m+n\le\lambda_J+Q`$ there.

*$`m\le Q`$ and $`n\le\lambda_J`$.* Before the last letter $`S`$ was negative, so $`(m-1)\lambda_J\lt nQ`$. If $`m\ge Q+1`$, then $`n\le\lambda_J-1`$ and $`Q\lambda_J\le(m-1)\lambda_J\lt nQ\le(\lambda_J-1)Q`$, a contradiction. So $`m\le Q`$, and $`nQ\le m\lambda_J\le Q\lambda_J`$ gives $`n\le\lambda_J`$.

*End.* By Lemma 13 and (23) each negative packet becomes $`0`$ at the latest at the time

```math
t_1+(\lambda_J-1)o+Qj=t_1+(j+P-1)o+Qj=t_1+N-o .
```

With (24), $`T\le2N-1-Q-o\le2N-3`$, since $`Q,o\ge1`$.

*Type O.* We exchange J and O, that is $`(P,j,y')`$ and $`(Q,o,D'-y')`$, the bits $`0`$ and $`1`$, and the signs. The letters O are an interval of the length $`D'-y'`$, and adding $`y'`$ is the same as subtracting $`D'-y'`$; so the count of letters is the same. The sum of the numbers $`1-b(v)`$ over all cells is $`(I+1)D-Ny\ge0`$. The type O occurs for $`Q=0`$, for $`y'\gt D'/2`$ with $`Q\lt P+j`$, and in the case (b2), where $`y'=D'/2`$ and $`Q\le P`$. After the exchange these are the case $`P=0`$, the cases (a) and (b1), and the case (a) with $`y'=D'/2`$. So $`T\le2N-1-P-j\le2N-3`$, or $`T=t_1\le N-1`$. $`\square`$

## 12 Checks

These computations are not used in the proofs. The programs are in `programs/`, the outputs in `data/logs/`. "Control" is a statement that was made wrong on purpose.

- **Sections 2, 3** (`check_recurrence.py`, `check_words.py`). (4), (5) and Lemma 1 for $`N,D\le7`$, $`M\le4`$, all $`I,y`$: 3,920 parameter sets, no failure. Lemma 2 for $`N\ge2`$, $`M\ge2`$: 2,835 sets, no failure. Controls: the vector that is missing in Lemma 1 fails in 96 sets; (8) and (9) with the bound lowered by $`1`$ fail in all sets, (10) in 567 sets; for $`M=1`$ (10) itself fails in 144 of 945 sets. Lemmas 3 and 4 against $`g`$ computed from the mex rule, $`a\le9`$, $`N\le5`$, $`M=2,3,4`$, five turns: 9,450 games for $`\sigma=+1`$, 5,952 for $`\sigma=-1`$, no failure. Control: if (2) is violated, the words of Lemma 4 are wrong in all 1,140 games. For $`D\lt a\lt2D`$ the values $`2,3`$ are not constant on the blocks in 600 of 3,432 games, so a condition for the last column of Lemma 4 is needed.
- **Sections 4 to 8** (`check_turns.py`, `check_late.py`). The three cases of Lemma 6 for $`N\le16`$, $`D\le60`$, all $`I,y`$: 257,040 sets. Lemma 5, the parts of the proof of Lemma 7 and Lemma 8 (a) for $`N\le7`$, $`D\le8`$: 1,232 sets. The options of the late places with $`g\ge2`$ for $`\sigma=-1`$ as described in 8.1: 104,545 places, 69,483 of them with $`a\lt2D`$. Lemma 8 (b) for $`M`$ and $`M+1`$: 156 sets, 93 of them with $`a\lt2D`$. No failure. Controls: the state of the turn before is wrong on $`C_t`$ for some $`t`$ in all sets with $`T\gt0`$; the shift $`p+1`$ instead of $`p`$ is wrong at 53,531 of the 104,545 places.
- **Section 9** (`check_packets.py`). $`N\le16`$, $`D\le28`$, all $`I,y`$ in the case (H); the packets are followed by (19), and the rounds are run beside them. In the middle row 5,536 sets and 12,862 states $`S(\dots)`$; (i) to (iii) and the common value in Lemma 10 hold in all of them; Lemma 9 holds for 138,096 cells. Controls: the factor $`t_1+2`$ instead of $`t_1+1`$ is wrong in 3,692 sets. The cells of the other type do not have a common value in 694 sets, so "or" in Lemma 10 cannot be replaced by "and".
- **Theorem 1** (`check_period.py`) against $`\ell,p`$ from a direct computation of $`g`$, with $`M=4N+10`$: all games with $`N\le7`$, $`a\le18`$ ($`a\le12`$ for $`N\ge5`$), 21,066 for $`\sigma=+1`$ and 14,727 for $`\sigma=-1`$; $`p`$ agrees in all. Among them are 1,895 games of the middle row with $`\gcd(N,D)\gt1`$. Moreover 4,000 random parameter sets with $`a\le45`$, $`N\le7`$, with three values of $`M`$ each: $`p`$ and the statement on $`\ell(c+h)-\ell(c)`$ agree in all. Control: the table for $`y+1`$ is wrong in 8,683 of 30,114 games. If (2) is violated, the table is wrong in 1,180 of 1,707 games.
- **Section 10** (`check_preperiod.py`). (20), Lemma 11 at all triples in the range, and the bounds for $`a_k`$, for $`N\le8`$, $`D\le11`$, $`M=\max(N,T)+2`$: 676 sets, no failure; (a) to (d) and the last place that is not final in the 445 sets with $`T\ge1`$. Control: $`\Psi`$ changed one step later is wrong in all 445. Theorem 2 against the direct computation for $`N\le10`$, $`D\le13`$, up to seven values of $`a`$, and $`M=\max(N,T)+2,+3,+7`$: 23,538 games with $`\sigma=+1`$ and 9,378 with $`\sigma=-1`$, $`a\ge2D`$; $`\ell`$ and $`p`$ agree in all. The same with $`M=2N`$ for $`N\le7`$, $`D\le8`$, up to four values of $`a`$: 1,988 games, all agree. For $`\sigma=-1`$ and $`D\lt a\lt2D`$ the formula for $`\ell`$ agrees in 8,631 games; in the other 90 games, those with $`N=2`$, $`I=0`$, $`T\ge1`$, $`a\lt D+y`$, $`\ell`$ is larger by $`a`$. Control: $`T+1`$ instead of $`T`$ is wrong in all games.
- **Section 11** (`check_bound.py`). $`2\le N\le18`$, $`D\le30`$, all $`I,y`$ in the case (H) with $`0\lt y\lt D`$: 8,038 sets. The number $`T`$ found from the packets agrees with (24) and the largest of the numbers (26) in all of them; (23) holds in all 20,474 states; $`m\le Q`$ and $`n\le\lambda_J`$ hold for all 28,224 letters; the time after $`t_1`$ is at most $`N-o`$ in all. Theorem 3 holds in all, and $`T=2N-3`$ occurs for each $`N`$. For $`N\ge3`$ the first example is $`D=N`$, $`I=y=1`$. Controls: $`T\le2N-4`$ is wrong in 846 sets, and (26) with $`1`$ added is wrong in all.
- **The number $`T`$ of Lemma 6 in the cases (A) and (B)** was at most $`2N-3`$, too, for $`2\le N\le16`$, $`D\le60`$ (`check_turns.py`). We do not prove this.
- **Small $`c`$** (`check_threshold.py`). The two families in Section 1 for $`a\le100`$, with the whole word for $`a\le60`$. Other examples: $`\lbrace3,16,23\rbrace`$ has $`\ell=29`$, $`p=13`$, where the table would give $`26`$ ($`M=1`$; this is the first family with $`a=3`$); $`\lbrace3,28,97\rbrace`$ has $`\ell=365`$, $`p=25`$, where the table would give $`100`$ ($`M=3`$).

The reviewer wrote separate programs for the earlier notes. According to the reports they compared $`\ell`$ and $`p`$ for 5,040 games with $`\sigma=+1`$ (ANS-564) and 5,277 games with $`\sigma=-1`$ (ANS-567), and the exact period in the case (H) for 4,590 games (ANS-570), without a difference. For this text (ANS-576) the reviewer wrote separate programs again. According to the report they checked (20) and Lemma 11 for 151 parameter sets with $`N\le5`$, $`D\le6`$; Lemmas 3 and 4 for 1,052 games; Theorem 2 with $`M=2N`$ for 234 games; Section 11 for 700 parameter sets with $`N\le10`$, $`D\le12`$; Theorem 1 with the increment of $`\ell`$ for 279 groups of three games; and the two families for $`a\le100`$; without a difference. Our full set of programs was not run again in this review.

## 13 Literature

On 2026-12-24 we searched DataCite (last time at 20:35 JST, four queries), the arXiv listing and the web. We did not find the table of Theorem 1 or the results of Theorems 2 and 3 for general $`N`$ and $`D`$. This was a limited search, and we do not claim novelty. Records on Zenodo were read by title or abstract only.

- **Ward's conjecture.** Ward [Wa] conjectured that for $`c\ne a+b`$ the period is the gcd of those of the sums $`a+b`$, $`a+c`$, $`b+c`$ that it divides. The table of Theorem 1 agrees with this and says which sums they are.
- **The notes of Ward's group** [AIM] have rules for $`D\le3`$ that say which sum is the period, without a proof, and maps of regions drawn by hand. So parts of Theorem 1 may have been known to this group as observations. Part I, Section 11, says what was read there.
- **Pure periodicity.** Manabe [M] decides for $`\gcd(a,b,c)=1`$ whether $`\ell=0`$. For the residues with $`0\lt y\lt D`$ this paper gives $`\ell\gt0`$ and leaves the period open.
- **Outcomes.** Low [L] proves that the sequence of winning and losing positions of a three-move game has the same least period as the Grundy sequence. So $`p`$ in Theorem 1 is also the least period of the winning and losing positions. With this result the discussion of the values $`2,3`$ in 8.1 is not needed for $`p`$.
- **Part I** [I], AMR-2026-046, treats the residues with $`y\ge D`$ (there $`\delta`$, $`e`$ for $`D`$, $`y`$). For $`y=D`$, $`I\le N-2`$ both papers apply and give $`p=a+c`$. $`D=a`$ is $`b=2Na`$; for this family see also AMR-2026-035.
- **Other families** (title and abstract only). A. Brink, 10.5281/zenodo.24485895, treats $`\lbrace a,3a-1,c\rbrace`$, which is $`N=2`$, $`\sigma=-1`$, $`D=1`$. L. Eriksson, 10.5281/zenodo.24641739, treats games with $`a=1`$; there $`D=1`$. R. Zhao, Q. Zhang and Z. Shi, arXiv:2611.28065, treat four moves.

## 14 Open points

- The residues listed at the end of Section 1: the even band, and $`r\gt h-D`$ for $`\sigma=-1`$.
- The preperiod in the rows (A) and (B), and an explicit bound for $`c`$ there.
- The preperiod in the case (H) for $`\sigma=-1`$ and $`D\lt a\lt2D`$: a proof of the formula and of the exception.
- A closed formula for $`T`$. By Section 11 it is a question on the largest of the numbers (26), a maximum over first passages along a rotation.
- A bound for the number $`T`$ of Lemma 6 in the cases (A) and (B).

The sequel [III] treats the second, the third and the last of these points, for $`c\ge2Nh`$. For the fourth it gives a procedure that finds $`T`$, not a closed formula.

## 15 Provenance, programs and data

The statements, proofs and programs are by Claude. The reviewer (Codex) contributed the following in the reports on the earlier notes, which is used here: that the proof gives only a bound $`C`$ that may depend on $`a`$, and the two families in Section 1; the handover from finitely many turns to all $`K`$ in Section 6 (the exact recurrence in the case (H), the induction for Claims 1 and 2 together in the case (B), the lower bound for all earlier places, the fixed window in the case (A)); the comparison of zero runs in 8.2 for $`\sigma=+1`$; the argument with profiles in Section 7 and 8.5; and the description of the bits after an O-packet has been removed in Section 9. The programs are written for this paper, except that `direct.c` is the one of Part I, and `check_packets.py` and parts of the others are taken over from the notes. `README.md` lists the evidence for each claim, the review status and the commands.

## References

- [I] AMR-2026-046, Subtraction games {a, b, c} with b near an odd multiple of a: explicit preperiods for large c (2026).
- [III] AMR-2026-056, Subtraction games {a, b, c} with b near an odd multiple of a, III: preperiods in the odd band (2026).
- [AIM] Notes of the group of M. D. Ward, repository `ZacharyHenderson111/AIM2024` on GitHub, commit `0083e70bc0145e1aaef2cd77fa72fef20557fa6f`.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358 (2026).
- [Wa] M. D. Ward, A conjecture about periods in subtraction games, arXiv:1606.04029 (2016).

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-793](../../reviews/ANS-793-codex-audit-048.md)): the abstract states the condition (2) for the lower sign. Without it the rule in the abstract can fail. Theorem 1 always had this condition; no theorem or proof changed.
