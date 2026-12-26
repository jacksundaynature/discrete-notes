# Subtraction games {a, b, c} with b near an odd multiple of a, III: preperiods in the odd band

2026-12-24 (version 1)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-near-odd-multiple-preperiods/).
> **Status.** AMR-2026-056. Written by an AI system (Anthropic Claude). Three earlier notes with the theorems, their proofs and programs (not published here) were reviewed by another AI system (OpenAI Codex) in the reports ANS-583 and ANS-586. The reports found the theorems proved; they found two gaps in the proofs, and repaired them. The repairs are used here, with credit. Report ANS-592, by the same system, is about this text. It found Theorems 1 to 3, Corollary 4 and the arguments that are not in the notes correct, and recommended a clarification in Section 8.1, which was made. **It has limits**: the reviews were not blind; ANS-592 is a confirmation, not a new complete review; it could not run our programs to the end; and of the literature it checked only what we say about the case $`a=1`$. The changes made after ANS-592, listed in Section 12, **have not been reviewed**. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 10 says what was read and searched, and names a known special case.

## Abstract

Let $`b=(2N-1)a\pm D`$ with $`1\le D\lt a`$ (or $`b=2Na`$), $`h=a+b`$, and let $`c`$ be large, at a distance $`y\le D`$ from an odd multiple of $`a`$ modulo $`h`$, on one side. Part II (AMR-2026-048) gives the least period of the Grundy values of the subtraction game with the moves $`a,b,c`$. It is $`b+c`$, a divisor of $`h`$, or $`a+c`$. Part II gives the preperiod only in the middle case, and for the lower sign only if $`a\ge2D`$. Here we give the preperiod in the two outer cases, and we remove the condition $`a\ge2D`$. There are exactly two exceptional families for the lower sign, with $`N=2`$ and $`N=3`$. All formulas hold for $`c\ge2Nh`$. They contain a number $`T`$ and a few numbers from a finite process on $`D`$ cells that involves only $`N,D,I,y`$. We show that $`T`$ is given by a procedure like the Euclidean algorithm and one first passage along an explicit word, and that $`T\le2N-3`$ for $`N\ge2`$, while $`T=0`$ for $`N=1`$.

## 1 Results

We use the notation of Part II [II]. "II (20)" is the formula (20) there, "II.10.3" is its Section 10.3, and "Lemma II.4" is its Lemma 4. The Grundy sequence of the moves $`a,b,c`$ is $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$ for $`n\ge0`$, where terms with a negative argument are left out. Let $`\ell`$ be its least preperiod and $`p`$ its least period. Throughout, $`\sigma=\pm1`$ and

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

As in Part II we speak of the *rows* (B): $`Ny\lt ID`$; (H): $`ID\le Ny\le(I+1)D`$; (A): $`Ny\gt(I+1)D`$. By Theorem 1 of Part II, for large $`c`$ the least period is $`b+c`$ in (B) and $`a+c`$ in (A); in (H) it is $`h`$, or $`h\gcd(N,I)/N`$ if $`Ny=ID`$, or $`h\gcd(N,I+1)/N`$ if $`Ny=(I+1)D`$. In (A) we have $`I\le N-2`$, and in (B) $`I\ge1`$. So $`N\ge2`$ in both.

**The process.** Put $`D`$ *packets* on the cells $`1,\dots,D`$ of $`\mathbb Z/D`$, one on each. The packet from the cell $`w`$ has at first the value $`N-I-1`$ if $`w\le y`$ and $`-I`$ if $`w\gt y`$, and the cell $`w`$ has the bit $`1`$ if $`w\le y`$ and $`0`$ if $`w\gt y`$. In each step all packets move by $`+y`$. A positive packet that comes to a cell with the bit $`0`$ changes the bit to $`1`$ and decreases by $`1`$; a negative packet that comes to a cell with the bit $`1`$ changes the bit to $`0`$ and increases by $`1`$; otherwise nothing changes. Let $`T`$ be the least number of steps after which

- in (A) all bits are $`1`$, in (B) all bits are $`0`$, in (H) all packets are $`0`$.

This number exists, and it is the number $`T`$ of Lemma II.6 (Section 3). If $`T\ge1`$, let $`c_w`$ be the value of the packet from $`w`$ after $`T-1`$ steps. In (A) and (B) let $`H`$ be the set of the $`w`$ whose packet changes a bit in the last step, from $`T-1`$ to $`T`$. It is not empty. Let $`m=\min_{w\in H}|c_w|`$ and $`H_m=\lbrace w\in H:|c_w|=m\rbrace`$.

**Theorem 1.** *Assume (1), (2), the row (A) or (B), $`a\ge2D`$ if $`\sigma=-1`$, and $`M\ge\max(N,T)+2`$. Then $`p=a+c`$ in (A), $`p=b+c`$ in (B), and $`\ell`$ is as follows.*

| | condition | $`\ell`$ for $`\sigma=+1`$ | $`\ell`$ for $`\sigma=-1`$ |
|---|---|---|---|
| (B) | $`T=0`$, that is $`y=0`$ | $`0`$ | $`0`$ |
| (B) | $`T\ge1`$ | $`T(b+c)-(2m-1)a-y-(D-\max\lbrace w:c_w\le-m\rbrace)`$ | $`T(b+c)-2ma+y+D+1-\min H_m`$ |
| (A) | $`T=0`$, $`I=N-2`$ | $`0`$ | $`0`$ |
| (A) | $`T\le N-I-2`$, $`I\le N-3`$ | $`(N-I-2)(a+c)+(N-I-3)h+a`$ | $`(N-I-2)(a+c)+(N-I-3)h+y`$ |
| (A) | $`T\ge N-I-1`$ | $`T(a+c)+(N-I-2-m)h+2ma-(y-\max H_m)`$ | $`T(a+c)+(N-I-2-m)h+(2m-1)a+y+1-\min\lbrace w:c_w\ge m\rbrace`$ |

In (A), $`T=0`$ means $`y=D`$. So the table has all cases. For the row (H), Theorem 2 of Part II is, with $`a\ge2D`$ if $`\sigma=-1`$ and $`M\ge\max(N,T)+2`$: $`\ell=0`$ if $`T=0`$; if $`T\ge1`$, then $`\ell`$ is the larger one of the following two numbers, or the only one that exists.

| (H), $`T\ge1`$ | if some $`c_w\lt0`$ | if some $`c_w\gt0`$ |
|---|---|---|
| $`\sigma=+1`$ | $`T(b+c)-a-y-(D-\max\lbrace w:c_w\lt0\rbrace)`$ | $`T(a+c)+(N-I-3)h+2a`$ |
| $`\sigma=-1`$ | $`T(b+c)-2a+D`$ | $`T(a+c)+(N-I-3)h+a+y+1-\min\lbrace w:c_w\gt0\rbrace`$ |

**Theorem 2.** *Assume (1), (2), $`\sigma=-1`$, and $`M\ge\max(N,T)+2`$. Then $`p`$ is as in Theorem 1 of Part II. Let $`f`$ be the number that the two tables give for $`\ell`$. Then $`\ell=f`$, except in the following two cases, both with $`I=0`$ and $`D\lt a\lt D+y`$:*

- *$`N=2`$, $`0\lt y\lt D`$: $`\ \ell=f+a`$. (Here $`T=1`$.)*
- *$`N=3`$, $`D\le2y`$: $`\ \ell=f+4a`$. (Here the row is (A), $`T\le1`$, and $`f=a+c+y`$.)*

*For $`I=0`$, $`N\ge3`$, $`D\lt a\lt D+y`$ we have in all cases*

```math
\ell=\max(f,\ c+h+D-a+y). \qquad\text{(3)}
```

So the condition $`a\ge2D`$ is not needed, up to these exceptions. The next theorem gives $`T`$ without the $`D`$ packets. Let $`0\lt y\lt D`$; for $`y=0`$ and $`y=D`$ we have $`T=0`$. Consider the following procedure with integers $`P,Q\ge0`$, $`j,o\ge1`$, $`0\lt y'\lt D'`$ and a time $`\tau`$. It begins with $`(P,Q,j,o;y',D')=(N-I-1,I,1,1;y,D)`$ and $`\tau=0`$.

1. If $`P=0`$, stop with the type J and $`t_1=\tau`$. If $`P\gt0`$ and $`Q=0`$, stop with the type O and $`t_1=\tau`$.
2. Let $`2y'\le D'`$. If $`P\lt Q+o`$, stop with the type J and $`t_1=\tau+P`$. If $`P\ge Q+o`$ and $`2y'=D'`$, stop with the type O and $`t_1=\tau+Q`$. Otherwise replace $`(P,Q,j,o;y',D')`$ by $`(P-Q-o,\,Q,\,j+o,\,o;\,y',\,D'-y')`$, add $`Q+o`$ to $`\tau`$, and go to 1.
3. Let $`2y'\gt D'`$. If $`Q\lt P+j`$, stop with the type O and $`t_1=\tau+Q`$. Otherwise replace $`(P,Q,j,o;y',D')`$ by $`(P,\,Q-P-j,\,j,\,o+j;\,2y'-D',\,y')`$, add $`P+j`$ to $`\tau`$, and go to 1.

If the type is O, then exchange $`(P,j,y')`$ and $`(Q,o,D'-y')`$ at the end. After this put $`\lambda=j+P`$.

**Theorem 3.** *Let $`N\ge2`$, $`0\lt y\lt D`$. If $`Q=0`$, or if the row is (H), $`P\ge Q`$ and $`2y'=D'`$, then $`T=t_1`$. Otherwise:*

- *Row (H). Let $`L`$ be the least number such that $`n_J=\lfloor Ly'/D'\rfloor\ge1`$ and $`S=n_J\lambda-n_OQ\ge0`$, where $`n_O=L-n_J`$. Then $`T=t_1+(n_O-1)o+n_Jj-S`$.*
- *Rows (A) and (B). Let $`L`$ be the least number such that $`n_O=\lfloor L(D'-y')/D'\rfloor\ge1`$ and $`n_J\lambda-n_OQ\le0`$, where $`n_J=L-n_O`$. Then $`T=t_1+(n_O-1)o+n_Jj`$.*

*Whenever $`L`$ is used, $`n_J\le Q`$ and $`n_O\le\lambda`$, so $`L\le\lambda+Q\le N`$.*

**Corollary 4.** *For $`N\ge2`$ we have $`T\le2N-3`$ in all rows. So all statements above hold for $`M\ge2N`$, that is for $`c\ge2Nh`$.*

For (H) this is Theorem 3 of Part II, with another end of the proof. In all cases that we computed, $`T=2N-3`$ occurs in each row for each $`N`$ (Section 9). For $`N=1`$ only the row (H) occurs, with $`T=0`$, $`\ell=0`$, and $`M\ge2`$ is enough (II.2). So the period table of Part II holds for all $`c\ge2Nh`$; there the bound in the rows (A) and (B) was not explicit.

*The slope.* By Theorem 1 of Part II there is an integer $`i`$ with $`\ell(c+h)=\ell(c)+ih`$ for large $`c`$. The numbers $`T`$, $`m`$, $`H`$ do not depend on $`M`$. So the tables and Theorem 2 give $`i=N-I-2`$ in (A) if $`T\le N-I-2`$, and $`i=T`$ in all other cases, and this for all $`c\ge2Nh`$.

**Example.** Let $`a=7`$, $`b=40`$, so $`N=3`$, $`\sigma=+1`$, $`D=5`$, $`h=47`$, and let $`c\ge2Nh=282`$. The table gives $`p`$ and $`\ell`$ for the residues $`r`$ of $`c`$ modulo $`47`$. The values for (H) are in Part II, the others are from Theorem 1.

| $`r`$ | 7 | 8 | 9 | 10–12 | 21 | 22 | 23 | 24 | 25 | 26 | 35 | 36 | 37 | 38 | 39 | 40 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $`(I,y)`$ | (0,0) | (0,1) | (0,2) | (0,3–5) | (1,0) | (1,1) | (1,2) | (1,3) | (1,4) | (1,5) | (2,0) | (2,1) | (2,2) | (2,3) | (2,4) | (2,5) |
| row | (H) | (H) | (A) | (A) | (B) | (B) | (H) | (H) | (A) | (A) | (B) | (B) | (B) | (B) | (H) | (H) |
| $`p`$ | 47 | 47 | $`c+7`$ | $`c+7`$ | $`c+40`$ | $`c+40`$ | 47 | 47 | $`c+7`$ | $`c+7`$ | $`c+40`$ | $`c+40`$ | $`c+40`$ | $`c+40`$ | 47 | 47 |
| $`T`$ | 0 | 2 | 2 | 1, 1, 0 | 0 | 3 | 3 | 3 | 3 | 0 | 0 | 1 | 1 | 2 | 2 | 0 |
| $`\ell`$ | 0 | $`2c+28`$ | $`2c+27`$ | $`c+14`$ | 0 | $`3c+111`$ | $`3c+109`$ | $`3c-12`$ | $`3c-14`$ | 0 | 0 | $`c+18`$ | $`c+17`$ | $`2c+70`$ | $`2c+69`$ | 0 |

For instance let $`r=22`$. The packets start with the values $`1,-1,-1,-1,-1`$ and the bits are $`1,0,0,0,0`$; all packets move by $`1`$. In the first step the packet from $`1`$ gives the bit $`1`$ to the cell $`2`$, and the packet from $`5`$ gives the bit $`0`$ to the cell $`1`$. Both become $`0`$. In the second step nothing changes, and in the third step the packet from $`4`$ comes to the cell $`2`$ and gives it the bit $`0`$. Now all bits are $`0`$. So $`T=3`$, the values after two steps are $`0,-1,-1,-1,0`$, $`H=\lbrace4\rbrace`$, $`m=1`$, and $`\ell=3(c+40)-7-1-(5-4)=3c+111`$.

The procedure of Theorem 3 begins here with $`(P,Q,j,o;y',D')=(1,1,1,1;1,5)`$ and stops at once in step 2 with the type J and $`t_1=1`$. So $`\lambda=2`$. For $`L=1`$ we have $`n_O=\lfloor4/5\rfloor=0`$, for $`L=2`$ we have $`n_O=1`$, $`n_J=1`$, $`n_J\lambda-n_OQ=1`$, and for $`L=3`$ we have $`n_O=2`$, $`n_J=1`$ and the value $`0`$. So $`T=1+(2-1)\cdot1+1\cdot1=3`$.

*Two examples for Theorem 2.* $`\lbrace4,9,54\rbrace`$ has $`N=2`$, $`D=3`$, $`I=0`$, $`y=2`$, $`M=4`$; here $`f=51`$ and $`\ell=55`$. $`\lbrace4,17,107\rbrace`$ has $`N=3`$, $`D=3`$, $`I=0`$, $`y=2`$, $`M=5`$; here $`f=113`$ and $`\ell=129`$.

**Structure of the proofs.** In Part II the game is replaced by a recurrence for two integer sequences $`x_K,A_K`$ that does not contain $`a`$. Section 3 describes the inverse functions of these sequences exactly, for all rows. In (A) and (B) the late part of $`(x,A)`$ is invariant under a translation. In Section 4 we find the last place where $`(x,A)`$ differs from its translate, and the values there. Sections 5 and 6 give the least period and Theorem 1. Section 7 treats $`\sigma=-1`$, $`D\lt a\lt2D`$, and Section 8 the number $`T`$.

**What remains open.** The residues of $`c`$ that Part II leaves open remain open: the even band, and for $`\sigma=-1`$ those with $`r\gt h-D`$, among them the residues that (2) excludes. See also Section 11.

## 2 What is used from Part II

*The recurrence.* Let $`J=MN+I`$, $`Y=MD+y`$. So $`c=(2J+1)a+\sigma Y`$. The integers $`x_K,A_K`$ ($`K\ge0`$) are given by $`x_{-1}=0`$, $`A_0=0`$ and

```math
\begin{gathered}
P_K=x_{K-N}+D,\quad P'_K=A_{K-N}+D,\qquad Q_K=x_{K-J-1}+Y,\quad Q'_K=A_{K-J-1}+Y,\\
A_K=\max(x_{K-1},P_K,Q_K),\qquad x_K=\min(A_K,P'_{K+1},Q'_{K+1}),
\end{gathered}\qquad\text{(4)}
```

where terms with a negative index are left out. We have $`x_K=A_K=D\lfloor K/N\rfloor`$ for $`K\lt J`$, $`x_J=A_J=MD`$, and $`x_{K-1}\le x_K\le A_K\le A_{K+1}`$ (II (4), (5)). Further, whenever the terms are defined,

```math
A_K\le x_{K-1}+D,\qquad A_{K+1}\le P_K+D,\qquad P'_{K+2}\le x_K+D+E,\qquad A_i\le x_{i+N-2}+E,\qquad A_i+Y\le x_{i+J-N}+2D, \qquad\text{(5)}
```

for $`N\ge2`$, where $`E=0`$ if $`I\le N-2`$ and $`E=D-y`$ if $`I=N-1`$ (II (6), (11), (8), (10)). By (2), $`D+E\le a`$ if $`\sigma=-1`$.

*The words.* By the Lemmas II.3 and II.4 the values of $`g`$ are as follows, with $`m=n-2aK`$ in the "unit $`K`$".

| | $`\sigma=+1`$: $`m`$ in | $`g(n)`$ | $`\sigma=-1`$: $`m`$ in | $`g(n)`$ |
|---|---|---|---|---|
| $`B_K`$ | $`[x_{K-1},\,A_K)`$ | $`2`$ | $`[-A_K,\,-x_K)`$ | $`2`$ or $`3`$; $`3`$ if $`a\ge2D`$ |
| $`Z_K`$ | $`[A_K,\,a+x_K)`$ | $`0`$ | $`[-x_K,\,a-A_{K+1})`$ | $`0`$ |
| $`B^\ast_K`$ | $`[a+x_K,\,a+A_K)`$ | $`3`$ | $`[a-A_{K+1},\,a-x_K)`$ | $`2`$ or $`3`$; $`2`$ if $`a\ge2D`$ |
| $`O_K`$ | $`[a+A_K,\,2a+x_K)`$ | $`1`$ | $`[a-x_K,\,2a-A_{K+1})`$ | $`1`$ |

For $`\sigma=-1`$ the blocks $`Z_K`$ and $`O_K`$ have at least $`a-D\ge1`$ elements. For $`\sigma=+1`$ they can be empty if $`D=a`$; for example this is so for infinitely many $`K`$ in the game $`\lbrace1,4,23\rbrace`$ (found by the reviewer, ANS-583).

*The packets.* Let $`\varphi^0(v)=N\lceil v/D\rceil`$ for $`v\in\mathbb Z`$ and, for $`t\ge0`$,

```math
\begin{gathered}
d^t(v)=\varphi^t(v)-\varphi^t(v-y)-I,\qquad b^t(v)=\min(\max(d^t(v),0),1),\qquad c^t(v)=d^t(v)-b^t(v),\\
\varphi^{t+1}(v)=\varphi^t(v)-c^t(v)=\varphi^t(v-y)+I+b^t(v).
\end{gathered}\qquad\text{(6)}
```

The functions $`\varphi^t`$ do not decrease, and $`\varphi^t(v+D)=\varphi^t(v)+N`$. The numbers $`b^t`$, $`c^t`$ depend only on the cell $`v`$ modulo $`D`$, and they are the bits and the packets of Section 1 after $`t`$ steps: $`c^t(v)`$ is the value of the packet that is in the cell $`v`$. After a nonzero packet has come to a cell, the bit of the cell is $`1`$ if the packet was positive, and $`0`$ if it was negative (II.9.1).

*The inverse functions.* For $`v\ge1`$ let $`\Phi(v)=\min\lbrace K:x_K\ge v\rbrace`$ and $`\Psi(v)=\min\lbrace K:A_K\ge v\rbrace`$; for $`v\le0`$ let both be $`0`$. Then $`\Psi\le\Phi`$, and for $`v\ge1`$ (II (20))

```math
\begin{gathered}
\Psi(v)=\min\bigl(\Phi(v-D)+N,\ \Phi(v-Y)+J+1\bigr),\\
\Phi(v)=\max\bigl(\Psi(v),\ \Psi(v-D)+N-1,\ \Psi(v-Y)+J\bigr),\quad\text{the last term only for }v\gt Y .
\end{gathered}\qquad\text{(7)}
```

For $`1\le v\le MD`$ we have $`\Phi(v)=\Psi(v)=\varphi^0(v)`$. For $`1\le w\le D`$, $`t\ge0`$ and integers $`i`$ let

```math
v(w,t,i)=w+MD+tY+iD . \qquad\text{(8)}
```

The packet from $`w`$ is in the cell of this number at the time $`t`$. We have $`v(w,t,i)-D=v(w,t,i-1)`$, and $`v(w,t,i)-Y=v(w,t-1,i)`$ for $`t\ge1`$. If the packet from $`w`$ is positive at the time $`t`$, or negative, then (II (22))

```math
\varphi^{t+1}(v(w,t,i))=(t+1)(J+1)+iN,\qquad\text{or}\qquad(t+1)(J+N)+(i-t)N . \qquad\text{(9)}
```

For every packet the first number is an upper bound if $`w\le y`$, and the second one is a lower bound if $`w\gt y`$.

*The windows.* For $`t\ge0`$ let $`\mathcal W_t`$ be the set of the $`v`$ with $`v(1,t,-1)\le v\lt v(1,t+1,-1)`$. It has $`Y`$ elements, and each of them is $`v(w,t,i)`$ for exactly one pair $`(w,i)`$ with

```math
-1\le i\le M-2,\qquad\text{or}\qquad i=M-1\ \text{and}\ w\le y. \qquad\text{(10)}
```

Every integer $`v\gt(M-1)D`$ is in exactly one $`\mathcal W_t`$. We say that such a $`v`$ is *in the level* $`t`$, and we use this representation.

## 3 The profiles

The next lemma contains Lemma II.11 for all rows, in a shorter form and with a shorter proof.

**Lemma 1.** *Let $`M\ge N+1`$, $`0\le t\le M-1`$, and let $`\max(t,N)-M\le i\le M-1`$, or $`i=M`$ and $`w\le y`$. Let $`v=v(w,t,i)`$, $`c=c^t(v)`$, $`\mathrm{old}=\varphi^t(v)`$, $`\mathrm{new}=\varphi^{t+1}(v)=\mathrm{old}-c`$, $`\mu(i)=\max(0,N-I-2-i)`$.*

- *If $`c\le0`$: $`\Phi(v)=\mathrm{old}`$ for $`i\lt t`$ and $`\mathrm{new}`$ for $`i\ge t`$; $`\ \Psi(v)=\mathrm{old}`$ for $`i\le t`$ and $`\mathrm{new}`$ for $`i\gt t`$.*
- *If $`c\gt0`$: $`\Phi(v)=\mathrm{new}+\min(c,\mu(i))`$ for $`i\le t`$ and $`\mathrm{new}`$ for $`i\gt t`$; $`\ \Psi(v)=\mathrm{new}+\min(c,\mu(i))`$ for $`i\lt t`$ and $`\mathrm{new}`$ for $`i\ge t`$.*

*Proof.* A positive packet starts with $`N-I-1`$ and loses at most $`1`$ in each step, so

```math
N-I-1-t\le c\le N-I-1\qquad(c\gt0). \qquad\text{(11)}
```

We use induction on $`t`$, and for fixed $`t`$ on $`i`$.

*$`i\lt0`$.* The lemma says $`\Phi(v)=\Psi(v)=\mathrm{old}`$, since $`\mu(i)\ge N-I-1\ge c`$. For $`t=0`$ we have $`1\le v\le MD`$, and this is known. For $`t\ge1`$, $`v=v(w',t-1,i')`$ with $`i'=i+M`$, or $`i'=i+M+1`$ and $`w'\le y`$. Then $`i'\ge\max(t,N)`$, this triple is allowed for $`t-1`$, $`\mu(i')=0`$ and $`i'\gt t-1`$. So $`\Phi(v)=\Psi(v)=\varphi^t(v)`$ by the lemma for $`t-1`$.

*$`i\ge0`$, preparation.* The triple $`(w,t,i-1)`$ is allowed, because $`\max(t,N)-M\le-1`$. We write $`\Phi_{i-1}`$, $`\Psi_{i-1}`$ for $`\Phi(v-D)+N`$, $`\Psi(v-D)+N`$; by $`\varphi^t(v-D)+N=\varphi^t(v)`$ these are the values that the lemma gives for $`i-1`$, with the same numbers $`\mathrm{old}`$, $`\mathrm{new}`$. For $`t\ge1`$ let $`\beta=b^{t-1}(v)`$, $`\mathrm{in}=\varphi^{t-1}(v-y)`$, $`\mathrm{in}'=\varphi^t(v-y)`$. By (6), $`\mathrm{old}=\mathrm{in}+I+\beta`$ and $`\mathrm{new}=\mathrm{in}'+I+b^t(v)`$. The packet had the value $`c_{\mathrm{in}}=\mathrm{in}-\mathrm{in}'=c+b^t(v)-\beta`$ one step before. As $`\varphi(v-Y)+J=\varphi(v-y)+I`$, the last terms in (7) are $`F+I+1`$ and $`S+I`$, where $`F`$ and $`S`$ are the values that the lemma for $`(w,t-1,i)`$ gives for $`\Phi`$ and $`\Psi`$, with $`\mathrm{in}`$, $`\mathrm{in}'`$ in place of $`\mathrm{old}`$, $`\mathrm{new}`$. So

```math
\Psi(v)=\min(\Phi_{i-1},\,F+I+1),\qquad\Phi(v)=\max(\Psi(v),\,\Psi_{i-1}-1,\,S+I).
```

*$`t=0`$, $`w\gt y`$.* Here $`c=-I\le0`$, so $`\mathrm{old}\le\mathrm{new}`$, and $`i\le M-1`$, $`v\gt Y`$, $`\varphi^0(v-Y)=(i+1)N`$. The last terms in (7) are $`\mathrm{new}+1`$ for $`\Psi`$ and $`\mathrm{new}`$ for $`\Phi`$. For $`i=0`$ we get $`\Psi(v)=\min(\mathrm{old},\mathrm{new}+1)=\mathrm{old}`$ and $`\Phi(v)=\max(\mathrm{old},\mathrm{old}-1,\mathrm{new})=\mathrm{new}`$. For $`i\ge1`$, $`\Psi(v)=\min(\mathrm{new},\mathrm{new}+1)=\mathrm{new}`$, and $`\Phi(v)=\mathrm{new}`$, since $`\Psi_{i-1}\le\mathrm{new}`$.

*$`t=0`$, $`w\le y`$.* Here $`c=N-I-1\ge0`$, and $`v-Y=w-y+iD`$. If $`i=0`$, this is at most $`0`$; if $`i\ge1`$, it is between $`1`$ and $`MD`$, and $`\varphi^0(v-Y)=iN`$. So the last term for $`\Psi`$ is $`iN+J+1=\mathrm{new}`$ by (9), and $`\Phi_{i-1}\ge\mathrm{new}`$. Hence $`\Psi(v)=\mathrm{new}`$. For $`i=0`$ we have $`\Psi_{-1}=\mathrm{old}`$, and $`\Phi(v)=\max(\mathrm{new},\mathrm{old}-1)=\mathrm{new}+\min(c,\mu(0))`$, since $`\mu(0)=\max(0,c-1)`$. For $`i\ge1`$ the terms for $`\Phi`$ are $`\mathrm{new}`$, $`\Psi_{i-1}-1=\mathrm{new}-1`$ and $`iN+J=\mathrm{new}-1`$, so $`\Phi(v)=\mathrm{new}`$.

*$`t\ge1`$, $`c\lt0`$.* Then $`b^t(v)=0`$, $`c_{\mathrm{in}}=c-\beta\lt0`$, $`\mathrm{new}=\mathrm{in}'+I`$.

- $`i\lt t`$: $`\Phi_{i-1}=\Psi_{i-1}=\mathrm{old}`$, $`F+I+1\ge\mathrm{in}+I+1\ge\mathrm{old}`$, and $`S=\mathrm{in}`$. So $`\Psi(v)=\mathrm{old}`$ and $`\Phi(v)=\max(\mathrm{old},\mathrm{old}-1,\mathrm{in}+I)=\mathrm{old}`$.
- $`i=t`$: $`F=S=\mathrm{in}'`$. So $`\Psi(v)=\min(\mathrm{old},\mathrm{new}+1)=\mathrm{old}`$ and $`\Phi(v)=\max(\mathrm{old},\mathrm{old}-1,\mathrm{new})=\mathrm{new}`$.
- $`i\gt t`$: $`\Psi(v)=\min(\mathrm{new},\mathrm{new}+1)=\mathrm{new}`$ and $`\Phi(v)=\max(\mathrm{new},\Psi_{i-1}-1,\mathrm{new})=\mathrm{new}`$.

*$`t\ge1`$, $`c=0`$.* Then $`\mathrm{old}=\mathrm{new}=\Phi_{i-1}=\Psi_{i-1}`$, and we have to show $`F+I+1\ge\mathrm{old}\ge S+I`$. The numbers $`F,S`$ are between $`\mathrm{in}`$ and $`\mathrm{in}'`$, or equal to one of them. As $`b^t(v)=\beta+c_{\mathrm{in}}`$ is $`0`$ or $`1`$, there are three cases. If $`c_{\mathrm{in}}=0`$, then $`F=S=\mathrm{in}`$ and $`\mathrm{old}=\mathrm{in}+I+\beta`$. If $`c_{\mathrm{in}}=1`$, $`\beta=0`$, then $`F\ge\mathrm{in}-1`$, $`S\le\mathrm{in}`$, $`\mathrm{old}=\mathrm{in}+I`$. If $`c_{\mathrm{in}}=-1`$, $`\beta=1`$, then $`F\ge\mathrm{in}`$, $`S\le\mathrm{in}+1`$, $`\mathrm{old}=\mathrm{in}+I+1`$.

*$`t\ge1`$, $`c\gt0`$.* Then $`b^t(v)=1`$, $`c_{\mathrm{in}}=c+1-\beta`$ is $`c`$ or $`c+1`$, and $`\mathrm{new}=\mathrm{in}'+I+1`$. With $`[\cdot]`$ equal to $`1`$ if the condition holds and to $`0`$ otherwise, induction gives

```math
\begin{gathered}
F+I+1=\mathrm{new}+[i\le t-1]\min(c_{\mathrm{in}},\mu(i)),\qquad S+I=\mathrm{new}-1+[i\lt t-1]\min(c_{\mathrm{in}},\mu(i)),\\
\Phi_{i-1}=\mathrm{new}+[i-1\le t]\min(c,\mu(i-1)),\qquad\Psi_{i-1}=\mathrm{new}+[i-1\lt t]\min(c,\mu(i-1)).
\end{gathered}
```

- $`\Psi(v)`$ for $`i\lt t`$: the least one of $`c,\mu(i-1),c_{\mathrm{in}},\mu(i)`$ is $`\min(c,\mu(i))`$. For $`i\ge t`$: $`F+I+1=\mathrm{new}\le\Phi_{i-1}`$.
- $`\Phi(v)`$ for $`i\le t`$: $`\mu(i-1)\le\mu(i)+1`$ gives $`\Psi_{i-1}-1\le\mathrm{new}+\min(c,\mu(i))`$, and $`c_{\mathrm{in}}\le c+1`$ gives the same bound for $`S+I`$. For $`i\lt t`$ the value $`\Psi(v)`$ is equal to this bound. Let $`i=t`$. Then $`\Psi(v)=\mathrm{new}`$. If $`\mu(t)=0`$, we are done. If $`\mu(t)\ge1`$, then $`\mu(t-1)=\mu(t)+1`$ and $`\Psi_{i-1}-1=\mathrm{new}+\min(c-1,\mu(t))`$, and $`\mu(t)=N-I-2-t\le c-1`$ by (11). So $`\Phi(v)=\mathrm{new}+\mu(t)=\mathrm{new}+\min(c,\mu(t))`$.
- $`\Phi(v)`$ for $`i\gt t`$: the three terms are $`\mathrm{new}`$, $`\mathrm{new}-1`$, $`\mathrm{new}-1`$. $`\square`$

**The number $`T`$.** For $`u=u^t`$ in Lemma II.6 the condition $`u\le\alpha u`$ means $`\varphi^t(v)\ge\varphi^t(v-y)+I+1`$ for all $`v`$, that is $`b^t=1`$ everywhere. In the same way $`u\ge\beta u`$ means $`b^t=0`$ everywhere, and $`G(u)=u`$ means $`c^t=0`$ everywhere. So by Lemma II.6 the number $`T`$ of Section 1 exists.

*Row (A).* If $`T\ge1`$, then no packet is negative at the time $`T-1`$ or later: a packet that is negative at the time $`t`$ gives the bit $`0`$ to the cell where it is at the time $`t+1`$, but all bits are $`1`$ at the time $`T`$, and positive packets do not produce negative ones. For $`t\ge T`$ no bit changes, because then all packets are nonnegative and all bits are $`1`$. If $`T=0`$, then $`y=D`$, and there is no negative packet either. The sum of all bits and all packets is the sum of the $`d^t(v)`$ over the cells, which is $`Ny-ID`$ at all times. So for $`t\ge T`$ the sum of the packets is $`Ny-(I+1)D\gt0`$, and there are positive packets for ever.

*Row (B).* In the same way there is no positive packet at the time $`T-1`$ or later, no bit changes after $`T`$, and there are negative packets for ever; $`T=0`$ means $`y=0`$.

If $`T\ge1`$, then by the minimality of $`T`$ there is a bit that changes in the last step, so $`H\ne\emptyset`$.

**The translate.** Let the row be (A) or (B). Let $`(k,s)=(J+1,Y)`$ in (A), $`(k,s)=(J+N,Y+D)`$ in (B), and

```math
x'_K=x_{K+k}-s,\quad A'_K=A_{K+k}-s,\quad\Phi'(v)=\Phi(v+s)-k,\quad\Psi'(v)=\Psi(v+s)-k .
```

By the definition of $`\Phi`$ we have for $`v\ge1`$: $`x_K\ge v`$ if and only if $`\Phi(v)\le K`$, and $`x'_K\ge v`$ if and only if $`\Phi'(v)\le K`$. The same holds for $`A`$, $`\Psi`$. So, *if $`x_K\ge1`$, then $`x_K=x'_K`$ if and only if $`\Phi(v)\le K`$ and $`\Phi'(v)\le K`$ are equivalent for all $`v\ge1`$; and the same for $`A_K`$, $`\Psi`$.* This can be used for all $`K\ge N`$, since there $`A_K\ge x_K\ge x_N\ge1`$. (For small $`K`$ the number $`x'_K`$ can be negative.) If $`\Phi(s)\le k`$, then $`x'_K\ge0`$ and $`A'_K\ge0`$ for all $`K\ge0`$, and the statement can be used for all $`K\ge0`$.

If $`v=v(w,t,i)`$, then $`v+s`$ is $`v(w,t+1,i)`$ in (A) and $`v(w,t+1,i+1)`$ in (B).

Let $`M\ge\max(N,T)+2`$, $`\max(T-1,0)\le t\le M-2`$, and let $`v=v(w,t,i)`$ be in the level $`t`$, with $`c=c^t(v)`$. By (10), Lemma 1 applies to $`v`$ and to $`v+s`$. Let $`h_w=1`$ if the packet from $`w`$ changes a bit in the step from $`t`$ to $`t+1`$, and $`h_w=0`$ otherwise. Its next value is $`c-h_w`$ in (A) and $`c+h_w`$ in (B). At the time $`t+1`$ all bits are $`1`$ in (A) and $`0`$ in (B), so by (6) the number $`\mathrm{new}'`$ of Lemma 1 for $`v+s`$ is $`\mathrm{new}+k`$. Lemma 1 for $`t`$ and $`t+1`$ gives:

- *(B).* $`\Phi'(v)-\Phi(v)=h_w`$ for $`i\lt t`$, and $`0`$ for $`i\ge t`$. $`\ \Psi'(v)-\Psi(v)=h_w`$ for $`i\le t`$, and $`0`$ for $`i\gt t`$.
- *(A), $`c\gt0`$.* If $`i\lt t`$, both differences are $`-h_w[\mu(i)\ge c]`$. If $`i=t`$, then $`\Phi'(v)-\Phi(v)=0`$ and $`\Psi'(v)-\Psi(v)=\mu(t)`$. If $`i=t+1`$, then $`\Phi'(v)-\Phi(v)=\mu(t+1)`$ and $`\Psi'(v)-\Psi(v)=0`$. If $`i\gt t+1`$, both are $`0`$. *(A), $`c=0`$:* both are $`0`$.

For $`i=t`$ and $`i=t+1`$ in (A) note that $`\mu(t)\lt c`$ and $`c-h_w\ge\mu(t)`$ by (11). For $`t\ge T`$ all $`h_w`$ are $`0`$.

**The scheme.** *Let $`K^\ast\ge N`$, or $`K^\ast=-1`$ and $`\Phi(s)\le k`$. Let $`v_\Phi`$, $`v_\Psi`$ and $`v_1`$ be places with $`v_\Phi,v_\Psi\lt v_1`$ such that*

1. *$`\Phi=\Phi'`$ at all $`v`$ with $`v_\Phi\lt v\le v_1`$, and $`\Phi,\Phi'\le K^\ast+1`$ at $`v_\Phi`$; $`\ \Psi=\Psi'`$ at all $`v`$ with $`v_\Psi\lt v\le v_1`$, and $`\Psi,\Psi'\le K^\ast+1`$ at $`v_\Psi`$;*
2. *$`\Phi,\Phi',\Psi,\Psi'`$ are at least $`K^\ast+J+2`$ at $`v_1`$.*

*Then $`x_K=x'_K`$ and $`A_K=A'_K`$ for all $`K\gt K^\ast`$. If moreover $`\Phi,\Phi'\le K^\ast`$ at $`v_\Phi`$ and $`K^\ast\ge N`$, then $`x_{K^\ast}=x'_{K^\ast}`$.*

*Proof.* Let $`K^\ast\lt K\le K^\ast+J+1`$. The functions do not decrease. So for $`v\le v_\Phi`$ both inequalities $`\Phi(v)\le K`$, $`\Phi'(v)\le K`$ are true, for $`v\ge v_1`$ both are false, and between these places the two functions are equal. Hence $`x_K=x'_K`$, and in the same way $`A_K=A'_K`$. For larger $`K`$ we use induction with (4). It determines $`A_K`$, $`x_K`$ from the $`J+1`$ places before $`K`$ and from $`A_K`$, and it does not change under the translation; all its terms are defined, since $`K\ge K^\ast+J+2\ge J+1`$. The last statement is the first argument for $`K=K^\ast`$. $`\square`$

**Late levels for $`I=0`$.** The next lemma is used in Section 7 only.

**Lemma 2.** *Let $`I=0`$, $`N\ge2`$, $`M\ge\max(N,T)+2`$. Then the formulas of Lemma 1 hold for all $`t\ge0`$ and all $`(w,i)`$ with $`-1\le i\le M-1`$, or $`i=M`$ and $`w\le y`$.*

*Proof.* For $`t\le M-1`$ this is Lemma 1. For $`I=0`$ the row is (H) or (A). In (H) all packets are $`0`$ for $`t\ge T`$, and $`\Phi=\Psi=\varphi^T`$ in these levels by Lemma II.11. This is the formula.

In (A) let $`t_0=\max(T,N-2)\le M-2`$. All $`h_w`$ and all $`\mu(t)`$ are $`0`$ for $`t\ge t_0`$. So $`\Phi(v+Y)=\Phi(v)+J+1`$ and $`\Psi(v+Y)=\Psi(v)+J+1`$ for all $`v`$ in $`\mathcal W_{t_0}`$. The same holds for all larger $`v`$ by induction with (7): if $`v`$ is in a later window, then $`v-Y`$ and $`v-D`$ are in $`\mathcal W_{t_0}`$ or in a later window, and all terms of (7) for $`v+Y`$ are the terms for $`v`$ plus $`J+1`$. For $`t\ge t_0`$ the formulas of Lemma 1 are $`\Phi=\Psi=\mathrm{new}+\min(c,\mu(i))`$, since $`\mu(i)=0`$ for $`i\ge N-2`$. From $`t`$ to $`t+1`$ the numbers $`c`$ do not change, and $`\mathrm{new}`$ grows by $`J+1`$. So the formulas for $`t_0`$ give those for all $`t\ge t_0`$. $`\square`$

## 4 The last place with a difference

Let the row be (A) or (B) and $`M\ge\max(N,T)+2`$. We determine the last $`K`$ with $`(x_K,A_K)\ne(x'_K,A'_K)`$; we call it $`K^\ast`$. All levels $`t`$ that we compare with the next one satisfy $`t\le T\le M-2`$ or $`t\le N-I-2\le M-2`$. In 4.1 to 4.3 the numbers $`K^\ast`$ are at least $`(M-1)N\ge N`$.

### 4.1 Row (B), $`T\ge1`$

Let $`K^\ast=T(J+N)-m`$. In the level $`T-1`$ no packet is positive, and by (9) and Lemma 1

```math
\Psi(v(w,T-1,T-1))=T(J+N)-|c_w|,\qquad\Psi'=\Psi+h_w\qquad(c_w\lt0).
```

There are no differences in the level $`T`$. In the level $`T-1`$ the differences of $`\Psi`$ are at the $`w\in H`$, $`i\le T-1`$, those of $`\Phi`$ at the $`w\in H`$, $`i\le T-2`$. So let $`v_\Psi=v(\max H,T-1,T-1)`$, where $`\Psi\le K^\ast`$ and $`\Psi'\le K^\ast+1`$, and $`v_\Phi=v(\max H,T-1,T-2)`$, where $`\Phi,\Phi'\le T(J+N)-N\lt K^\ast`$ because $`m\le I\le N-1`$. Let $`v_1=v(D,T,T)`$. Here $`D\gt y`$, so by the lower bound after (9) $`\Phi(v_1)\ge(T+1)(J+N)`$ and $`\Psi(v_1)\ge(T+1)(J+N)-I\ge K^\ast+J+2`$, and $`v_1`$ is not a place with a difference. By the scheme all is equal for $`K\gt K^\ast`$, and $`x_{K^\ast}=x'_{K^\ast}`$.

*Values.* Let $`K=K^\ast`$, $`u_w=v(w,T-1,T-1)`$. For $`w\gt y`$ the numbers $`\varphi^{T-1}(u_w)`$ do not decrease with $`w`$; they are $`T(J+N)-|c_w|`$ if $`c_w\lt0`$, and at least $`T(J+N)`$ if $`c_w=0`$. So $`|c_w|`$ does not increase with $`w`$ for $`w\gt y`$. All negative packets have $`w\gt y`$. Now $`\Psi(u_w)\le K`$ if and only if $`|c_w|\ge m`$, and $`\Psi'(u_w)\le K`$ if and only if $`|c_w|\gt m`$, or $`|c_w|=m`$ and $`w\notin H`$, for $`w\gt y`$. At the place $`v(1,T-1,T)`$, which follows $`u_D`$, $`\Psi=\Psi'\ge\varphi^T(u_D)\ge T(J+N)`$. So the last $`w`$ with $`\Psi(u_w)\le K`$ is $`\max\lbrace w:c_w\le-m\rbrace`$. As $`\Psi'`$ does not decrease, the places with $`\Psi'\le K`$ end just before $`w=\min H_m`$; if $`\min H_m=y+1`$, note that $`c_y=0`$ and $`\Psi'=\Psi=\varphi^{T-1}(u_y)\le\varphi^{T-1}(u_{y+1})=K`$ there. With $`u_w=T(Y+D)-y-D+w`$ we get

```math
A_K=T(Y+D)-y-D+\max\lbrace w:c_w\le-m\rbrace,\qquad A'_K=T(Y+D)-y-D+\min H_m-1\lt A_K,\qquad x_K=x'_K. \qquad\text{(12)}
```

### 4.2 Row (A), $`T\ge N-I-1`$

Here $`T\ge1`$ and $`y\lt D`$. Let $`i_m=N-I-2-m`$ and $`K^\ast=T(J+1)+i_mN+m-1`$. As $`m\le N-I-1`$, $`i_m\ge-1`$. For $`t\ge T-1`$ we have $`\mu(t)=0`$. So the only differences are at $`t=T-1`$, $`w\in H`$, $`i\le N-I-2-c_w`$, and there $`\Phi=\Psi=\mathrm{old}`$, $`\Phi'=\Psi'=\mathrm{old}-1`$, where $`\mathrm{old}=T(J+1)+iN+c_w`$ by (9). The last of these places is $`v(\max H_m,T-1,i_m)`$, with $`\mathrm{old}=K^\ast+1`$; this is $`v_\Phi=v_\Psi`$. Let $`v_1=v(w,T,N-I-2)`$ with a packet that is positive at the time $`T`$. All four functions are $`(T+1)(J+1)+(N-I-2)N\ge K^\ast+J+2`$ there. So all is equal for $`K\gt K^\ast`$. Moreover $`\Phi=\Psi`$ and $`\Phi'=\Psi'`$ at all places $`v(w,T-1,i)`$. The numbers $`x_K,A_K,x'_K,A'_K`$ for $`K=K^\ast`$ will be found at such places, so $`x_K=A_K`$ and $`x'_K=A'_K`$.

*Values.* Let $`K=K^\ast`$, $`i=i_m`$, $`u_w=v(w,T-1,i)=TY+iD-y+w`$. Then $`\mu(i)=m`$. For $`w\le y`$, $`\varphi^{T-1}(u_w)`$ is $`T(J+1)+iN+c_w`$ if $`c_w\gt0`$ and at most $`T(J+1)+iN`$ if $`c_w=0`$. So $`c_w`$ does not decrease with $`w`$ for $`w\le y`$. For $`c_w\gt0`$, $`\Phi(u_w)=T(J+1)+iN+\min(c_w,m)`$. So for $`w\le y`$, $`\Phi(u_w)\gt K`$ if and only if $`c_w\ge m`$, and $`\Phi'(u_w)\gt K`$ if and only if $`c_w\gt m`$, or $`c_w=m`$ and $`w\notin H`$. The place before $`u_1`$ is $`v(D,T-1,i-1)`$, and $`c_D=0`$; so if $`c_1\ge m`$, then $`\Phi=\varphi^T\le\varphi^T(u_1)=T(J+1)+iN\le K`$ there. As $`\Phi'`$ does not decrease, the $`w`$ with $`\Phi'(u_w)\le K`$ end with $`\max H_m`$; if $`\max H_m=y`$, note that $`c_{y+1}=0`$ and $`\Phi'=\Phi=\varphi^{T-1}(u_{y+1})\ge\varphi^{T-1}(u_y)\gt K`$. So

```math
x_K=A_K=TY+i_mD-y+\min\lbrace w:c_w\ge m\rbrace-1\ \lt\ x'_K=A'_K=TY+i_mD-y+\max H_m. \qquad\text{(13)}
```

### 4.3 Row (A), $`T\le N-I-2`$, $`I\le N-3`$

Let $`q=N-I-3\ge0`$, so $`q\ge T-1`$, and $`K^\ast=(q+1)(J+1)+qN`$. In the levels $`t\gt q`$ there are no differences, because $`h_w=0`$, $`\mu(t)=0`$ and $`\mu(t+1)=0`$. In the level $`q`$ we have $`\mu(q)=1`$ and $`\mu(q+1)=0`$. The packets with $`w\le y`$ have $`c\ge2`$ by (11), and the others are $`0`$. So for $`i=q`$, $`w\le y`$,

```math
\Psi=\mathrm{new}=K^\ast,\qquad\Psi'=\Phi=\Phi'=K^\ast+1 .
```

All other differences in this level have $`h_w=1`$, $`i\le N-I-2-c=q+1-c`$, and the values $`\mathrm{old}`$, $`\mathrm{old}-1`$ with $`\mathrm{old}=(q+1)(J+1)+iN+c`$. This is at most $`(q+1)(J+1)+(q-1)N+2\le K^\ast`$, as $`c\ge2`$. So let $`v_\Psi=v(y,q,q)`$, and let $`v_\Phi`$ be the last of the other places, or $`v(1,q,-1)`$ if there is none, where $`\Phi,\Phi'\le K^\ast`$, too. Let $`v_1=v(w,q+1,q+1)`$ with a positive packet; the four functions are $`(q+2)(J+1)+(q+1)N\ge K^\ast+J+2`$. So all is equal for $`K\gt K^\ast`$, and $`x_{K^\ast}=x'_{K^\ast}`$.

*Values.* Let $`K=K^\ast`$. We have $`\Psi(v(y,q,q))=K`$. The next place is $`v(y+1,q,q)`$ with $`\Psi=\varphi^q\ge\varphi^q(v(y,q,q))\gt K`$, or, if $`y=D`$, $`v(1,q,q+1)`$ with $`\Psi=K+N`$. We have $`\Psi'\gt K`$ at $`v(1,q,q)`$. At the place before it, $`v(D,q,q-1)`$, $`\Psi'\le K`$: for $`y\lt D`$, $`\Psi'=\varphi^{q+1}\le\varphi^{q+1}(v(1,q,q))=K`$; for $`y=D`$ we have $`T=0`$ and $`\Psi'=\Psi=K-N+2`$. So

```math
A_K=(q+1)Y+qD,\qquad A'_K=A_K-y,\qquad x_K=x'_K. \qquad\text{(14)}
```

### 4.4 $`T=0`$ in the row (B), or in the row (A) with $`I=N-2`$

In (B) $`y=0`$ and all packets are negative; in (A) $`y=D`$ and all packets are $`1`$. In both rows $`s=(M+1)D=v(D,0,0)`$, and $`\Phi(s)=k`$ by Lemma 1 and (9). We show that there is no difference at the places $`v`$ with $`1\le v\le v_1`$, where $`v_1=v(D,0,0)`$ in (B) and $`v_1=v(1,0,0)`$ in (A). At these $`v_1`$ the four functions are at least $`J+1`$. So the scheme with $`K^\ast=-1`$ and $`v_\Phi=v_\Psi=0`$ gives $`x_K=x'_K`$, $`A_K=A'_K`$ for all $`K\ge0`$.

In the level $`0`$, that is for $`i\ge-1`$, there is no difference, because $`h_w=0`$, and $`\mu(i)=0`$ for $`i\ge0`$ in (A). Let $`v=v(w,0,i)\ge1`$ with $`i\le-2`$. Then $`\Phi(v)=\Psi(v)=\varphi^0(v)=(M+i+1)N`$. The place $`v+s`$ is $`v(w,0,i')`$ with $`1\le i'=i+M+1\le M-1`$. By Lemma 1 and (9), $`\Phi(v+s)=\Psi(v+s)=\mathrm{new}=k+i'N`$. So $`\Phi'(v)=\Psi'(v)=(M+i+1)N`$, too.

## 5 The least period in the rows (A) and (B)

Let $`M\ge\max(N,T)+2`$ and $`q=2ak+\sigma s`$, that is $`q=a+c`$ in (A) and $`q=b+c`$ in (B). By Section 4 we have $`x_{K+k}=x_K+s`$, $`A_{K+k}=A_K+s`$ for all late $`K`$. "Late" means: from some place on.

**The translation of a period.** *Let $`p'`$ be a period of $`g(n)`$ for late $`n`$. Then there are integers $`j\ge1`$ and $`s'`$ with $`p'=2aj+\sigma s'`$ and $`x_{K+j}=x_K+s'`$, $`A_{K+j}=A_K+s'`$ for all late $`K`$.*

*Proof.* $`\sigma=-1`$: the runs of zeros are the blocks $`Z_K=[2aK-x_K,\,2aK+a-A_{K+1})`$. They are not empty, and between two of them there is a block $`O`$, which is not empty. The translation by $`p'`$ maps late runs of zeros to runs of zeros and keeps their order. So it maps $`Z_K`$ to $`Z_{K+j}`$ with a fixed $`j\ge1`$, and the two ends give the statement. $`\sigma=+1`$: here the blocks $`Z_K`$ can be empty. We use the maximal runs of odd values, $`B^\ast_K\cup O_K=[2aK+a+x_K,\,2a(K+1)+x_K)`$. They have the length $`a`$, and between two of them there are $`a+x_K-x_{K-1}\ge a`$ places with even values. So $`p'`$ maps the run of $`K`$ to the run of $`K+j`$ with a fixed $`j\ge1`$, and $`p'=2aj+x_{K+j}-x_K`$. In the run of $`K`$ the first $`A_K-x_K`$ values are $`3`$ and the others are $`1`$. So $`A_{K+j}-x_{K+j}=A_K-x_K`$. $`\square`$ (The argument for $`\sigma=+1`$ is from ANS-583.)

**Every late period is a multiple of $`q`$.** Let $`p'`$, $`j`$, $`s'`$ be as above. It is enough to show that $`k`$ divides $`j`$: if $`j=rk`$, then $`s'=rs`$ and $`p'=rq`$.

*(B).* The places from $`v(1,T,-1)`$ on, $`Y+D`$ of them, are the $`v(w,T,i)`$ with $`-1\le i\le M-1`$, or $`i=M`$ and $`w\le y`$. By Lemma 1, $`\Psi(v)\lt\Phi(v)`$ there only if $`i=T`$ and $`c^T(v)\lt0`$, and then $`\Phi(v)=(T+1)(J+N)`$ and $`\Psi(v)=\Phi(v)-|c^T(v)|`$ by (9). We have $`x_K\lt A_K`$ if and only if $`\Psi(v)\le K\lt\Phi(v)`$ for some $`v`$. So late the $`K`$ with $`x_K\lt A_K`$ form exactly one interval in each period of the length $`k=J+N`$. Its length is $`\max|c^T|`$, which is at least $`1`$ and at most $`I\le N-1`$. The translation by $`j`$ maps the first places of these intervals to first places of intervals. So $`k`$ divides $`j`$.

*(A).* Let $`j_0=\gcd(j,k)`$. Late, the translations of $`(K,\text{value})`$ by $`(j,s')`$ and by $`(k,s)`$ and their inverses leave $`x`$ and $`A`$ invariant. So there is an $`s_0`$ such that the translation by $`(j_0,s_0)`$ does this, too. Let $`n=k/j_0`$. Then $`ns_0=s=Y`$. Suppose that $`n\ge2`$. Let $`t=\max(T,N-I-2)\le M-2`$ and

```math
\delta(v)=\Phi(v)+N-\Phi(v+D),\qquad E=\lbrace v:\delta(v)=1,\ \delta(v+D)=0\rbrace .
```

In the level $`t`$ and in the later ones, $`\Phi(v)=\mathrm{new}+\min(c,\mu(i))`$, as $`\mu(i)=0`$ for $`i\ge t`$. So for $`v=v(w,t,i)`$ in $`\mathcal W_t`$ we have $`\delta(v)=\min(c,\mu(i))-\min(c,\mu(i+1))`$. This is $`1`$ if $`1\le\mu(i)\le c`$, and $`0`$ otherwise. Hence the elements of $`E`$ in $`\mathcal W_t`$ are the $`v(w,t,N-I-3)`$ with $`c\gt0`$. There is at least one, and they are in an interval of $`D`$ integers. By the invariance under $`(k,Y)`$ the elements of $`E`$ in the later windows are the translates of these by multiples of $`Y`$. Late, $`E`$ is invariant under the translation by $`s_0`$. Let $`e`$ be the last element of $`E`$ in a late window. Then $`e+s_0`$ is in $`E`$ and in a later window, so $`s_0\ge Y-(D-1)`$. But $`s_0\le Y/2`$, and $`Y\ge MD\ge4D`$, a contradiction. So $`n=1`$, and $`k`$ divides $`j`$. $`\square`$

If $`\sigma=+1`$ or $`a\ge2D`$, then by Section 2 the values of $`g`$ are constant on the blocks. So $`q`$ is a late period, and $`p=q`$. (This was proved in Part II for $`c\ge C`$ without an explicit $`C`$.) For $`\sigma=-1`$, $`a\lt2D`$ we have to show in Section 7 that $`q`$ is a late period.

## 6 The preperiod: proof of Theorem 1

Let $`\sigma=+1`$ or $`a\ge2D`$. Then $`p=q`$, and $`\ell-1`$ is the last $`n`$ with $`g(n)\ne g(n+q)`$, or $`\ell=0`$ if there is no such $`n`$. By Section 2, $`g(n+q)`$ is given at $`n=2aK+m`$ by the blocks that are formed with $`x'`$, $`A'`$ in place of $`x`$, $`A`$. We compare the two words. Let $`K=K^\ast`$; after this place $`x=x'`$ and $`A=A'`$. By (5), $`A_K\le x_{K-1}+D`$, and the same for $`x'`$, $`A'`$.

*(B) with $`T\ge1`$, and (A) with $`T\le N-I-2`$, $`I\le N-3`$.* By (12) and (14), $`x_K=x'_K\le A'_K\lt A_K`$.

- $`\sigma=+1`$. The place $`m=a+A_K-1`$ is in the block $`B^\ast_K`$, so $`g(n)=3`$. Since $`a+A'_K\le m\lt2a+x'_K`$, it is in the block $`O_K`$ of the second word, so $`g(n+q)=1`$. From $`m=a+A_K`$ on the words agree. So $`\ell=2aK+a+A_K`$.
- $`\sigma=-1`$. The place $`m=-A'_K-1`$ is in the block $`B_K`$, so $`g(n)=3`$. In the second word it is the last place of $`O_{K-1}`$, so $`g(n+q)=1`$. From $`m=-A'_K`$ on the words agree. So $`\ell=2aK-A'_K`$.

*(A) with $`T\ge N-I-1`$.* By (13), $`x_K=A_K\lt x'_K=A'_K`$. Further $`A_{K+1}=A'_{K+1}\ge x'_K`$.

- $`\sigma=+1`$. In the unit $`K+1`$ the place $`m=x'_K-1`$ is in $`B_{K+1}=[x_K,A_{K+1})`$, so $`g(n)=2`$. In the second word it is the last place of $`O_K`$, so $`g(n+q)=1`$. From $`m=x'_K`$ on the words agree. So $`\ell=2a(K+1)+x'_K`$.
- $`\sigma=-1`$. The place $`m=a-x_K-1`$ is the last one of $`B^\ast_K=[a-A_{K+1},a-x_K)`$, so $`g(n)=2`$. In the second word $`O_K`$ begins at $`a-x'_K\le m`$, so $`g(n+q)=1`$. From $`m=a-x_K`$ on the words agree. So $`\ell=2aK+a-x_K`$.

With $`a+c=2a(J+1)+\sigma Y`$, $`b+c=2a(J+N)+\sigma(Y+D)`$, $`h=2aN+\sigma D`$ and the values (12) to (14) these are the numbers in the table. In the case of 4.4 the words agree for all $`n\ge0`$, and $`\ell=0`$. $`\square`$

## 7 The lower sign with $`D\lt a\lt2D`$

We prove Theorem 2. Let $`\sigma=-1`$. For $`a\ge2D`$ there is nothing to show: then $`a\ge D+y`$, and the statement is Theorem 1 and Theorem 2 of Part II. We call the value on a block *standard* if it is $`3`$ on $`B_K`$ and $`2`$ on $`B^\ast_K`$.

### 7.1 Three inequalities

Let $`E`$ be as in (5), and $`e=E`$ if $`I\ge1`$, $`e=y`$ if $`I=0`$. (For $`I=0`$ we have $`E=0`$, since $`N\ge2`$.) Then

```math
A_i\le x_{i-J-2}+Y+D+E\qquad(i\ge J+2), \qquad\text{(15)}
```

```math
A_i\le x_{i-2}+D+e\qquad(i\ge2), \qquad\text{(16)}
```

```math
A_i+Y\le x_{i+J-1}+D+e\qquad(i\ge0). \qquad\text{(17)}
```

*Proof of (15).* $`A_i`$ is one of three numbers. $`x_{i-1}\le Q'_i=A_{i-J-1}+Y\le x_{i-J-2}+D+Y`$ by (4) and (5). $`Q_i=x_{i-J-1}+Y\le x_{i-J-2}+D+Y`$ by (5). Let $`A_i=P_i=x_{i-N}+D`$. If $`i-N\ge J`$, then $`x_{i-N}\le Q'_{i-N+1}=A_{i-N-J}+Y\le x_{i-J-2}+E+Y`$ by (5). If $`i-N\lt J`$, then $`P_i=D\lfloor i/N\rfloor\le(M+1)D\le Y+D`$, since $`i\le J+N-1`$.

*Proof of (16), (17).* We use induction on $`i`$, with (16) before (17) for the same $`i`$.

(16): $`x_{i-1}\le x_{i-2}+D`$ by (5), and $`P_i=x_{i-N}+D\le x_{i-2}+D`$. If $`A_i=Q_i`$, then $`A_i\le A_{i-J-1}+Y\le x_{i-2}+D+e`$ by (17) for $`i-J-1`$.

(17): For $`i\le1`$ we have $`A_i=0`$, and $`x_{i+J-1}\ge x_{J-1}`$ is $`MD`$ for $`I\ge1`$ and $`(M-1)D`$ for $`I=0`$. So the claim is $`y\le D+E`$ or $`y\le e`$. Let $`i\ge2`$. Then $`x_{i+J-1}`$ is the least of three numbers: $`Q'_{i+J}=A_{i-1}+Y\ge A_i+Y-D`$, since $`A_i\le x_{i-1}+D`$; $`A_{i+J-1}\ge Q_{i+J-1}=x_{i-2}+Y\ge A_i-D-e+Y`$ by (16); and $`P'_{i+J}=A_{i+J-N}+D\ge A_i+Y-D`$ by (5). $`\square`$

### 7.2 When all values are standard

**Lemma 3.** *Assume $`I\ge1`$, or $`a\ge D+y`$. Then all values on the blocks $`B_K`$ and $`B^\ast_K`$ are standard.*

*Proof.* The proof of Lemma II.4 shows without the condition $`a\ge2D`$ that each place in a block $`B_K`$ or $`B^\ast_K`$ has an option with the value $`0`$ and one with the value $`1`$. So the value is $`3`$ if the third option exists and is $`2`$, and $`2`$ otherwise. For a place in $`B_K`$ the third option is $`n-a`$, and it is in $`B^\ast_{K-1}`$. So by induction on $`n`$ it is enough that no option of a place in $`B^\ast_K`$, $`m\in[a-A_{K+1},a-x_K)`$, is in a block $`B^\ast`$. As in the proof of Lemma II.4 this follows from

- move $`b`$: $`A_{K+1}\le P_K+a`$ and $`P'_{K+2}\le x_K+a`$. Both are in (5), because $`D+E\le a`$ by (2). *This is true for all $`I`$ and $`a`$.*
- move $`a`$: $`A_{K+1}\le x_{K-1}+a`$. (The block $`B^\ast_K`$ moved by $`a`$ begins at $`2a-A_{K+1}\ge a-x_K`$ and does not matter.) This is (16).
- move $`c`$: $`A_{K+1}\le Q_K+a`$, which is (15) and *true for all $`I`$ and $`a`$&#8203;*, and $`Q'_{K+2}=A_{K+1-J}+Y\le x_K+a`$, which is (17).

By assumption $`D+e\le a`$. If a unit does not exist, then there is nothing to show for it. $`\square`$

*Theorem 2 under the assumption of Lemma 3.* In Sections 5 and 6 the condition $`a\ge2D`$ is used only for the values on the blocks. In the proof of Theorem 2 of Part II (II.10.3) it is used for them, and once more in the paragraph "The maximum": there for $`K^-\gt K^+`$ two places $`2aK^++a-x_{K^+}-1`$ and $`2aK^--u_{K^-}-1`$ are compared. The second one is in the block $`B`$ of the unit $`K^-`$, the first one in the unit $`K^+`$. As the units are successive intervals, the first one is smaller. In the case $`K^-\le K^+`$ the place in the block $`B`$ of the unit $`K^-`$ is before the one in $`B^\ast_{K^+}`$. So $`a\gt D`$ is enough, $`\ell=f`$, and $`p`$ is as in Theorem 1 of Part II.

*From now on let $`I=0`$ and $`D\lt a\lt D+y`$.* So $`y\ge1`$, $`E=0`$, $`J=MN`$. The row is (H) if $`Ny\le D`$, and (A) otherwise. The packets with $`w\gt y`$ are $`0`$ from the beginning, the others start with $`N-1`$; so all packets are nonnegative at all times. We have $`\mu(i)=\max(0,N-2-i)`$. Lemma 2 gives $`\Phi`$ and $`\Psi`$ at all places $`v(w,t,i)`$ with $`t\ge0`$ and (10), and also at $`v(w,t,i+1)`$. By the proof of Lemma 3 an option of a place in $`B^\ast_K`$ can be in a block $`B^\ast`$ only in two ways:

- (a) $`n-a\in B^\ast_{K-1}`$; this is so if and only if $`m\lt-x_{K-1}`$;
- (c) $`n-c\in B^\ast_{K-J}`$, $`K\ge J`$; this is so if and only if $`m\ge2a-Q'_{K+2}`$.

### 7.3 The case $`N\ge3`$

**Lemma 4.** *Let $`N\ge3`$. Then (a) occurs only for $`K=J`$, and (c) only for $`K=2J`$.*

*Proof.* (a) If there is such a place, then $`A_{K+1}\ge v+a`$ for $`v=x_{K-1}+1`$. So $`\Psi(v+D)\le\Psi(v+a)\le K+1`$ and $`\Phi(v)\ge K`$, hence $`\Psi(v+D)-\Phi(v)\le1`$. For $`v\le(M-1)D`$ this difference is $`N`$. Otherwise let $`v=v(w,t,i)`$ be the representation (10). If $`c=c^t(v)=0`$, the difference is $`N`$. Let $`c\gt0`$. By Lemma 2 it is

```math
N+[i+1\lt t]\min(c,\mu(i+1))-[i\le t]\min(c,\mu(i)) .
```

If $`i+1\lt t`$ or $`i\gt t`$, this is at least $`N-1\ge2`$, because $`\mu(i)\le\mu(i+1)+1`$. If $`i`$ is $`t-1`$ or $`t`$, it is at least $`N-\mu(i)`$. This is at least $`2`$ for $`i\ge0`$. There remains $`i=-1`$, $`t=0`$. In this case $`\Phi(v)=J`$ and $`\Psi(v+D)=J+1`$, so $`K=J`$.

(c) If there is such a place, then $`Q'_{K+2}=A_{K+1-J}+Y\ge v+a`$ for $`v=x_K+1`$. As $`K\ge J`$, $`v\gt MD`$, and $`v+a-Y\ge1`$ since $`a\ge y`$. So $`\Psi(v-Y+D)\le\Psi(v-Y+a)\le K+1-J`$ and $`\Phi(v)\ge K+1`$, that is

```math
\delta:=\Psi(v-Y+D)+J-\Phi(v)\le0 .
```

Let $`v=v(w,t,i)`$ be the representation (10). If $`t=0`$, then $`i\ge0`$, and $`v-Y+D=w-y+(i+1)D\le MD`$ by (10). For $`w\gt y`$ we get $`\delta=(i+2)N+J-(J+(i+1)N)=N`$. For $`w\le y`$, $`\delta=(i+1)N+J-(J+1+iN)-[i=0]\min(c,N-2)\ge1`$. Let $`t\ge1`$, $`c=c^t(v)`$, and let $`\bar c\ge c`$ be the value of the same packet at the time $`t-1`$. By Lemma 2 and $`\varphi^{t+1}(v)=\varphi^t(v-Y)+J+b^t(v)`$

```math
\delta=N-b^t(v)+[i+1\lt t-1]\min(\bar c,\mu(i+1))-[i\le t]\min(c,\mu(i)) .
```

For $`c=0`$ this is at least $`N-1`$. Let $`c\gt0`$, so $`b^t(v)=1`$. For $`i\ge0`$, $`\delta\ge N-1-(N-2)=1`$. For $`i=-1`$, $`\delta=N-1-c+[t\ge2]\min(\bar c,N-2)`$, and this is positive except if $`t=1`$ and $`c=N-1`$. Then $`\Phi(v)=2J+1`$ by (9), and $`\Psi(v-Y+D)=\Psi(v(w,0,0))=J+1`$. So $`K\le2J`$ and $`K+1-J\ge J+1`$. $`\square`$

From (4) we get for $`I=0`$, $`N\ge3`$

```math
\begin{gathered}
x_{J-1}=A_{J-1}=(M-1)D,\qquad x_J=A_J=MD,\qquad x_{J+e}=MD,\ A_{J+e}=Y\ (1\le e\le N-2),\\
x_{J+N-1}=A_{J+N-1}=Y,\qquad x_{J+N}=A_{J+N}=(M+1)D,\qquad x_{J+N+1}=A_{J+N+1}=Y+D .
\end{gathered}\qquad\text{(18)}
```

**Lemma 5.** *Let $`N\ge3`$. The places with a value that is not standard are exactly*

- *$`m\in[a-Y,\,-(M-1)D)`$ in $`B^\ast_{J+e}`$, $`0\le e\le N-2`$;*
- *$`m\in[-Y,\,-(M-1)D-a)`$ in $`B_{J+e}`$, $`1\le e\le N-2`$;*
- *$`m\in[a-Y-D,\,-MD)`$ in $`B^\ast_{J+N}`$.*

*Proof.* By (18) these intervals are in the given blocks, and each of them has $`D+y-a\ge1`$ elements. We use induction on $`n`$. The value on $`B_K`$ is not standard if and only if the value at $`n-a\in B^\ast_{K-1}`$ is not standard. The value on $`B^\ast_K`$ is not standard if and only if one option is $`2`$, that is, if an option is in a block $`B^\ast`$ with a standard value or in a block $`B`$ with a value that is not standard.

*Options in $`B^\ast`$.* By Lemma 4 there are two cases. For $`K=J`$, $`n-a\in B^\ast_{J-1}`$ has the standard value $`2`$. This gives the first interval for $`e=0`$. For $`K=2J`$, $`n-c`$ is in $`B^\ast_J`$ with the coordinate $`m_1=m-a+Y\lt Y-x_{2J}`$. Here $`x_{2J}\ge Y+(M-1)D`$, because $`Y+(M-1)D=v(y,0,M-1)`$, and $`\Phi`$ is $`2J+1-N`$ there. So $`m_1\lt-(M-1)D`$, and the value at $`n-c`$ is $`3`$. This does not make the value at $`n`$ nonstandard.

*Options in the second interval, in $`B_{J+e}`$, $`1\le e\le N-2`$.*

- Move $`a`$: $`n\in B^\ast_{J+e}`$, and we get the first interval for $`e`$.
- Move $`b`$: $`n`$ is in the unit $`K=J+N-1+e`$ with $`m\in[a-Y-D,-MD)`$. For $`e=1`$ this is in $`B^\ast_{J+N}=[a-Y-D,a-(M+1)D)`$, and we get the third interval. For $`e\ge2`$ it is not in $`B^\ast_K`$, since $`x_K\ge x_{J+N+1}=Y+D`$.
- Move $`c`$: $`n`$ is in the unit $`K=2J+e`$ with $`m\lt-(M-1)D-Y`$. If $`n\in B^\ast_K`$, then $`A_{K+1}\ge a-m\gt a+(M-1)D+Y\gt MD+Y`$. But $`MD+Y+1=v(1,1,0)`$, where $`\Psi=2(J+1)+\min(c,N-2)=2J+N`$, because $`c\ge N-2\ge1`$ by (11). So $`A_{K+1}\le MD+Y`$ for $`K+1\le2J+N-1`$, a contradiction.

*The blocks $`B`$.* For $`n`$ in the first interval for $`e`$, $`n+a`$ is in $`B_{J+e+1}`$ if $`e\le N-3`$, and this gives the second interval. The blocks $`B_{J+N-1}`$ and $`B_{J+N+1}`$ are empty by (18). $`\square`$

*Theorem 2 for $`N\ge3`$.* Late all values are standard. So in (A) $`q`$ is a late period, and $`p=q`$ by Section 5; in (H) $`p`$ is as in Part II. For $`n\ge f`$ the blocks at $`n`$ and $`n+p`$ are of the same kind, and at $`n=f-1`$ one of the two values is at least $`2`$ and the other one is $`1`$, also if values are not standard. (Here $`f\gt0`$, since $`y\ge1`$ and $`N\ge3`$.) The last place with a nonstandard value is $`n_1=2a(J+N)-MD-1`$, with the value $`3`$ in $`B^\ast_{J+N}`$. If $`n_1\ge f`$, then $`n_1+p`$ is in a block $`B^\ast`$, too, and has the standard value $`2`$; after $`n_1`$ all values are standard. So

```math
\ell=\max(f,n_1+1),\qquad n_1+1=2a(J+N)-MD=c+h+D-a+y .
```

This is (3). *When is $`f\lt n_1+1`$?* By (11) a packet with $`w\le y`$ needs at least $`N-1`$ steps to become $`0`$. So in (H) $`T\ge N-1\ge2`$, and $`f-1`$ is in the unit $`K^+=T(J+1)+(N-3)N\ge2J+2`$. In (A) with $`T\ge N-1`$, $`f-1`$ is in the unit $`K^\ast\ge T(J+1)-2\ge2J`$, as $`m\le N-1`$. In (A) with $`T\le N-2`$ and $`N\ge4`$, $`f-1`$ is in the unit $`K^\ast=(N-2)(J+1)+(N-3)N\ge2J+2`$. In all these cases $`f`$ is larger than $`n_1`$, which is in the unit $`J+N\lt2J`$. There remains $`N=3`$, $`T\le1`$, in the row (A). Then $`f=a+c+y`$ by Theorem 1, and $`c+h+D-a+y-f=h+D-2a=4a`$. So $`\ell=f+4a`$. After one step the bits are $`1`$ on the cells $`1,\dots,\min(2y,D)`$ and $`0`$ on the others. So $`T\le1`$ is equivalent to $`2y\ge D`$, and then $`3y\gt D`$, so the row is (A). $`\square`$

### 7.4 The case $`N=2`$

Here $`J=2M`$, all packets are $`1`$ or $`0`$, and $`\mu(i)=0`$ for $`i\ge0`$. So $`\Phi=\Psi`$ by Lemma 2, that is $`x=A`$, and there are no blocks $`B`$. All places with a value that is not standard come from options in $`B^\ast`$.

Let $`y\lt D`$. In the first step the packets with $`w\le y`$ come to the cells $`w+y`$. In (H), $`2y\le D`$, and all of them become $`0`$. In (A), $`2y\gt D`$, all bits are $`1`$ after this step, and $`H=\lbrace1,\dots,D-y\rbrace`$, $`m=1`$. So $`T=1`$ for $`0\lt y\lt D`$, and in both rows

```math
f=c-h+2a+y=2a(J-1)+a-x_{J-1},\qquad x_{J-1}=(M-1)D .
```

As $`A_{J+1}=Y\ge(M-1)D+a+1`$, the place $`n_1=f+a-1=2aJ-(M-1)D-1`$ is in $`B^\ast_J`$, and $`n_1-a`$ is the last place of $`B^\ast_{J-1}`$. The values on $`B^\ast_K`$ for $`K\lt J`$ are $`2`$: (a) does not occur there, as $`x_{K+1}-x_{K-1}=D\lt a`$, and (c) needs $`K\ge J`$. So $`g(n_1)=3`$.

**Row (H).** For $`t\ge1`$ all packets are $`0`$. The formulas for the differences in the proof of Lemma 4 are true for $`N=2`$, too. In (a) the difference is $`N`$ for $`c=0`$, and for $`t=0`$, $`c=1`$ it is $`1`$ only for $`i=-1`$; so $`K=J`$. In (c) we have $`\delta\ge1`$ for $`t=0`$, and $`\delta\ge N-1`$ for $`c=0`$; so (c) does not occur. Hence the only values that are not standard are those in $`B^\ast_J`$ with $`m\lt-x_{J-1}`$, and the last one is at $`n_1`$. As in 7.3, $`p`$ is as in Part II and $`\ell=n_1+1=f+a`$.

**Row (A), $`y\lt D`$.** Let $`q=a+c`$. By (13), $`K^\ast=J-1`$ and $`x'_{J-1}=x_{J-1}+D-y`$.

*For $`n\gt n_1`$ we have $`g(n)=g(n+q)`$.* The blocks at $`n`$ and $`n+q`$ are of the same kind, so only the blocks $`B^\ast`$ matter. Let $`n\in B^\ast_K`$, $`K\ge J`$. The option of $`n+q`$ by the move $`b`$ is not in a block $`B^\ast`$; the others are $`n+c`$ and $`n+a`$. *Suppose that one of these two is in a block $`B^\ast`$.* Its options are $`0`$, $`1`$ and, as the third one, $`g(n)`$. So its value is $`5-g(n)`$, and then $`g(n+q)=5-(5-g(n))=g(n)`$. *Suppose that none of them is in a block $`B^\ast`$.* Then $`g(n+q)=2`$, and we have to show that $`n-a`$ and $`n-c`$ are not in blocks $`B^\ast`$. For $`n-a`$ the condition is $`m\lt-x_{K-1}`$, and for $`n+q-a`$ it is $`m\lt-x'_{K-1}`$. For $`K\ge J+1`$ these are the same; for $`K=J`$ the first one is false after $`n_1`$. For $`n-c`$ the condition is $`m\ge2a-x_{K+1-J}-Y`$, and for $`n+q-c`$ it is the same with $`x'_{K+1-J}`$. For $`K\ge2J-1`$ both are the same. Let $`K=J+j`$, $`0\le j\le J-2`$. In the level $`0`$, for $`i\ge0`$, $`\Phi`$ is $`J+1+2i`$ for $`w\le y`$ and $`J+2+2i`$ for $`w\gt y`$. So $`x_{J+2i}=(M+i)D`$ and $`x_{J+2i+1}=(M+i)D+y`$ for $`0\le i\le M-1`$, and $`x_{j+1}+Y-x_{J+j}`$ is $`y`$ for even $`j`$ and $`D`$ for odd $`j`$. This is smaller than $`a`$. So there is no $`m\lt a-x_K`$ with $`m\ge2a-x_{K+1-J}-Y`$, and $`n-c`$ is not in a block $`B^\ast`$.

*At $`n_1`$.* We show $`g(n_1+q)=2`$. The option $`n_1+q-a`$ is in a block $`B^\ast`$ only if $`m\lt-x'_{J-1}`$. But $`m=-x_{J-1}-1\ge-x'_{J-1}`$. The option $`n_1+q-c`$ is in a block $`B^\ast`$ only if $`m\ge2a-x'_1-Y=2a-x_{J+2}=2a-(M+1)D`$, that is $`2a\le2D-1`$, which is false. So $`g(n_1)=3\ne g(n_1+q)`$. Hence $`q`$ is a late period, $`p=q`$ by Section 5, and $`\ell=n_1+1=f+a`$.

**Row (A), $`y=D`$.** Here $`T=0`$ and $`f=0`$, and $`x=x'`$ for all $`K\ge0`$ by 4.4. The argument for $`n\gt n_1`$ now applies to all $`n\ge0`$. For $`K=0`$ the block $`B^\ast_0`$ is empty, since $`A_1=0`$. For $`K\ge1`$ the two conditions on $`n-a`$ are the same, and those on $`n-c`$ are the same for $`K\ge J`$; for $`K\lt J`$, $`n-c`$ is not in a block $`B^\ast`$. So $`\ell=0=f`$ and $`p=q`$. $`\square`$

This completes the proof of Theorem 2.

## 8 The number $`T`$

We prove Theorem 3 and Corollary 4. Let $`N\ge2`$, $`0\lt y\lt D`$.

### 8.1 What is used from Part II

The procedure before Theorem 3 is that of II.9.3. The rounds there use only the rule for packets and bits, so they are available in all rows. We recall what they mean. The *present* packets are written as letters J (positive at the beginning) and O (negative), numbered by $`\mathbb Z/D'`$ such that the next one in the direction of the movement after $`v'`$ is $`v'+y'`$, and the letters J are $`1,\dots,y'`$. In the state with $`P,Q,j,o,y',D'`$ at the time $`\tau`$ all present J have the value $`P`$, all present O have the value $`-Q`$, and all other packets are $`0`$. The distance, counted in steps $`y`$, from a present packet to the next one is $`j`$ if the next one is a J, and the $`j`$ cells after the first packet up to the next one have the bit $`1`$; if the next one is an O, the distance is $`o`$ and the bits are $`0`$. If $`y`$ and $`D`$ are not coprime, then the movement has several cycles, and $`v'\mapsto v'+y'`$ has several cycles, too; all statements are meant for each of them.

At $`t_1`$ all present packets of one kind have become $`0`$: the J if the type is J, the O if the type is O. The type O becomes the type J if J and O, the bits and the signs are exchanged; this exchanges $`(P,j,y')`$ and $`(Q,o,D'-y')`$, and the rows (A) and (B). So from now on let the type be J, after this exchange if necessary. Then, with $`\lambda=j+P`$,

```math
N=jQ+oP+jo,\qquad t_1=\tau+P=N-1-Q \qquad\text{(19)}
```

by II (23), (24), and at $`t_1`$ no packet is positive. Moreover, *if $`P\gt0`$, then $`2y'\le D'`$ and $`P\lt Q+o`$.* For a stop with the type J this is step 2 of the procedure. For the type O it follows from the exchange: in step 3 we have $`2y'\gt D'`$ and $`Q\lt P+j`$ before it, and in step 2 $`2y'=D'`$ and $`Q\lt P`$.

If $`Q=0`$, then all packets are $`0`$ at $`t_1`$, and the J-packets were not $`0`$ before, or $`t_1=0`$.

We read the present packets as a cyclic word: after $`v'`$ comes $`v'+y'`$. For a part of it with $`n_J`$ letters J and $`n_O`$ letters O let $`S=n_J\lambda-n_OQ`$.

*Brackets* (II.11.1). Consider the time $`t_1`$. Write at each cell first a closing bracket if its bit is $`1`$, and then $`|c|`$ opening brackets if a packet with the value $`c\lt0`$ is there. After $`t_1`$ the bit $`1`$ of a cell becomes $`0`$ when the packet arrives to which its closing bracket is matched, and it stays $`1`$ if there is none.

*The count.* We count in the following word of brackets. If $`P\le Q`$, it is the word at $`t_1`$ just described. If $`Q\lt P\lt Q+o`$, it is the *effective word*: the word at the time $`\tau+Q`$, with those bits $`1`$ added which the J-packets still produce before $`t_1`$. Let $`X`$ be a letter O and $`Z`$ a letter J after it. *In this word, in the part from the brackets of $`X`$ to the ones of $`Z`$, both included, the number of closing brackets minus the number of opening brackets is $`S`$, taken over the letters from $`X`$ to $`Z`$.* In the second case this is not a statement about the brackets that are there at $`t_1`$. The count is in the proof of Lemma II.13: if $`P\le Q`$, then at $`t_1`$ each J has $`j`$ ones, the O next behind each J has the value $`-(Q-P)`$, and the other O have the value $`-Q`$. So the number is $`n_Jj-(n_OQ-n_JP)=S`$. If $`Q\lt P\lt Q+o`$, then in the effective word each J has $`j+P-Q`$ ones, the last $`P-Q`$ of them after its place, the O next behind each J is $`0`$, and the number is $`n_J(j+P-Q)-(n_O-n_J)Q=S`$. In both cases the opening brackets are at the place of their letter, and the last one of a letter J becomes $`0`$, if it is matched to a bracket of the letter $`X`$, exactly at the time

```math
t_1+(n_O-1)o+n_Jj, \qquad\text{(20)}
```

where the letters from $`X`$ to $`Z`$ are counted: in the first case $`(n_O-1)o+n_Jj`$ is the distance from $`X`$ to $`Z`$, and in the second case the distance is larger by $`P-Q`$, but $`\tau+Q+(P-Q)=t_1`$.

### 8.2 A counting lemma

**Lemma 6.** *Let $`0\lt y'\lt D'`$, and let $`\mathrm{cnt}(v',L)`$ be the number of the $`v',v'+y',\dots,v'+(L-1)y'`$ that are in $`\lbrace1,\dots,y'\rbrace`$ modulo $`D'`$. With $`u=v'-1-y'`$,*

```math
\mathrm{cnt}(v',L)=\lfloor(u+Ly')/D'\rfloor-\lfloor u/D'\rfloor\ge\lfloor Ly'/D'\rfloor ,
```

*with equality for all $`L`$ if $`v'=y'+1`$.*

*Proof.* An integer $`z`$ is in $`\lbrace1,\dots,y'\rbrace`$ modulo $`D'`$ if and only if there is a multiple of $`D'`$ in $`[z-y',z-1]`$, that is $`\lfloor(z-1)/D'\rfloor-\lfloor(z-1-y')/D'\rfloor=1`$; otherwise this difference is $`0`$. The sum over $`z=v'+ky'`$, $`0\le k\lt L`$, telescopes. The inequality is $`\lfloor\alpha+\beta\rfloor\ge\lfloor\alpha\rfloor+\lfloor\beta\rfloor`$. For $`u=0`$ it is an equality. $`\square`$

*Backwards.* Reading the word backwards means adding $`D'-y'`$ modulo $`D'`$. The letters O are $`y'+1,\dots,D'`$; the substitution $`v'=w+y'`$ turns them into $`\lbrace1,\dots,D'-y'\rbrace`$. So by the lemma for $`D'-y'`$ the number of letters O among $`L`$ letters read backwards from $`v'`$ on is at least $`\lfloor L(D'-y')/D'\rfloor`$, with equality for all $`L`$ if $`w=D'-y'+1`$, that is for the letter $`v'=1`$, which is a J.

### 8.3 Proof of Theorem 3

*Row (H).* The exchange of J and O maps the row (H) to itself. No J-packet of the last state was $`0`$ before $`t_1`$ (II.9.3 (i)), so $`T\ge t_1`$, and $`T=t_1`$ if no packet is negative at $`t_1`$. Otherwise, by Lemma II.13, $`T`$ is the largest of the numbers

```math
t_1+(n_O-1)o+n_Jj-S \qquad\text{(21)}
```

over the letters $`X`$ of the type O that are not $`0`$ at $`t_1`$, where the letters are read from $`X`$ on up to the first letter J after which $`S\ge0`$. If $`Q=0`$, there is no such $`X`$. Let $`Q\ge1`$. If $`P\lt Q`$, then no letter O is $`0`$ at $`t_1`$; if $`P\ge Q`$, exactly those are $`0`$ whose next letter is a J, by 8.1. If $`P\ge Q`$ and $`2y'=D'`$, then J and O alternate, no $`X`$ is left, and $`T=t_1`$. Otherwise $`P\lt Q`$ or $`2y'\lt D'`$.

For a letter $`X`$ of the type O let $`n_X(k)`$ be the number of letters O from $`X`$ up to the $`k`$-th letter J. As $`(n_O-1)o+n_Jj-S=n_O(Q+o)-n_JP-o`$, the number (21) is $`t_1-o+\gamma_X(k_X)`$ with

```math
\gamma_X(k)=n_X(k)(Q+o)-kP,\qquad k_X=\min\lbrace k\ge1:k\lambda\ge n_X(k)Q\rbrace .
```

Let $`X_0`$ be the letter $`y'+1`$. By Lemma 6, among the first $`L`$ letters from $`X_0`$ on there are at most as many letters J as from any other $`X`$ on. So $`n_X(k)\le n_{X_0}(k)`$ for all $`k`$, and hence $`k_X\le k_{X_0}`$. The numbers $`\gamma_{X_0}(k)`$ do not decrease with $`k`$: for $`P=0`$ this is clear. For $`P\gt0`$ we have $`2y'\le D'`$ and $`P\lt Q+o`$ by 8.1. So there is a letter O between two letters J, $`n_{X_0}(k+1)\ge n_{X_0}(k)+1`$, and $`\gamma_{X_0}(k+1)-\gamma_{X_0}(k)\ge Q+o-P\gt0`$. Therefore

```math
\gamma_X(k_X)\le\gamma_{X_0}(k_X)\le\gamma_{X_0}(k_{X_0}).
```

The letter $`X_0`$ is one of the letters in (21): this is clear for $`P\lt Q`$; otherwise $`2y'\lt D'`$, and its next letter $`2y'+1\le D'`$ is an O. So $`T`$ is the number (21) for $`X_0`$. By Lemma 6 there are exactly $`\lfloor Ly'/D'\rfloor`$ letters J among the first $`L`$ letters from $`X_0`$ on. As $`S`$ grows only at letters J, the least $`L`$ with $`S\ge0`$ belongs to a letter J. This is the formula. By II.11.3, $`n_J\le Q`$ and $`n_O\le\lambda`$ for it.

*Row (B).* At all times the sum of all bits and all packets is $`Ny-ID\lt0`$ (Section 3). So the negative packets are never all $`0`$. Hence the type is J without an exchange, and $`Q\ge1`$. At $`t_1`$ there are bits $`1`$, since $`j\ge1`$, and no packet is positive. So $`T\gt t_1`$, and $`T`$ is the time when the last bit $`1`$ becomes $`0`$. In the ones of a letter $`Z`$, the last one is matched to a bracket that is farther back than those of the other ones, and it is itself farther ahead; so it becomes $`0`$ last. We read the word backwards from $`Z`$. *Let $`X`$ be the first letter after which $`S\le0`$. Then $`X`$ is an O, and the last one of $`Z`$ is matched to a bracket of $`X`$.* Indeed $`S`$ decreases only at letters O. For each letter O before $`X`$ in this order, the number of closing minus opening brackets from its brackets on up to the last one of $`Z`$ is $`S\gt0`$, by the count in 8.1. After the ones of a letter J are added, this number is larger. So it is positive just before the brackets of $`X`$, and it is $`S\le0`$ after them. In between it is $`0`$ for the first time, and there the bracket is matched. So the last one of $`Z`$ becomes $`0`$ exactly at the time (20).

*The letter $`X`$ exists.* By the count in 8.1, taken over all present packets, the sum of all bits and all packets is $`y'\lambda-(D'-y')Q`$. It is negative, so $`(D'-y')(\lambda+Q)\gt D'\lambda`$. By Lemma 6, backwards, there are at least $`\lambda`$ letters O among the first $`\lambda+Q`$ letters. So $`S\le Q\lambda-\lambda Q=0`$ after them, and $`n_J+n_O\le\lambda+Q`$ for $`X`$. *Bounds:* before $`X`$ we had $`n_J\lambda-(n_O-1)Q\gt0`$. If $`n_O\ge\lambda+1`$, then $`n_J\le Q-1`$ and $`\lambda Q\le(n_O-1)Q\lt n_J\lambda\le(Q-1)\lambda`$, a contradiction. So $`n_O\le\lambda`$, and $`n_J\lambda\le n_OQ\le\lambda Q`$ gives $`n_J\le Q`$.

*The maximum.* For a letter $`Z`$ let $`m_Z(k)`$ be the number of letters J from $`Z`$ back to the $`k`$-th letter O. The time (20) is $`t_1+(k_Z-1)o+m_Z(k_Z)j`$ with $`k_Z=\min\lbrace k\ge1:m_Z(k)\lambda\le kQ\rbrace`$. Let $`Z_0`$ be the letter $`1`$. By Lemma 6, backwards, $`m_Z(k)\le m_{Z_0}(k)`$ for all $`k`$. So $`k_Z\le k_{Z_0}`$, and since $`m_{Z_0}`$ does not decrease,

```math
(k_Z-1)o+m_Z(k_Z)j\le(k_{Z_0}-1)o+m_{Z_0}(k_{Z_0})j .
```

So $`T`$ is the time (20) for $`Z_0`$, where there are exactly $`\lfloor L(D'-y')/D'\rfloor`$ letters O among the first $`L`$ letters. This is the formula.

*Row (A).* The exchange of J and O, of the bits and of the signs maps the row (A) to the row (B). (If moreover the cell $`w`$ is called $`D+1-w`$, then the process for $`(I,y)`$ becomes the process for $`(N-1-I,D-y)`$, and $`Ny\gt(I+1)D`$ means $`N(D-y)\lt(N-1-I)D`$.) So the type is O before the exchange, and the formula is the same after it.

Finally, by (19), $`N-(\lambda+Q)=Q(j-1)+(P+j)(o-1)\ge0`$, so $`L\le\lambda+Q\le N`$. $`\square`$

### 8.4 Proof of Corollary 4

For $`y=0`$ and $`y=D`$ we have $`T=0`$. Let $`0\lt y\lt D`$. If $`T=t_1`$, then $`T\le N-1\le2N-3`$ by (19). Otherwise Theorem 3, $`n_J\le Q`$, $`n_O\le\lambda`$, $`S\ge0`$ in (H), and (19) give

```math
T\le t_1+(\lambda-1)o+Qj=t_1+N-o=2N-1-Q-o\le2N-3, \qquad\text{(22)}
```

since $`Q,o\ge1`$. So $`\max(N,T)+2\le2N`$ for $`N\ge2`$, and $`M\ge2N`$ is enough in all theorems. $`\square`$

## 9 Checks

These computations are not used in the proofs. The programs are in `programs/`, the outputs in `data/logs/`. "Control" is a statement that was made wrong on purpose.

- **Theorems 1 and 2** (`check_preperiod.py`) against $`\ell`$ and $`p`$ from the mex rule (`direct.c`), with $`M=\max(N,T)+2`$, $`2N`$ and $`2N+3`$. The grid has $`N\le7`$, $`D\le8`$, up to four values of $`a`$ for $`\sigma=+1`$, all $`a`$ with $`D\lt a\le2D+1`$ and $`a=3D+2`$ for $`\sigma=-1`$, and all $`I,y`$ with (2): 38,230 games. Moreover 4,000 random parameter sets with $`N\le13`$, $`D\le30`$, $`a\le70`$: 11,645 games. $`\ell`$ and $`p`$ agree in all 49,875 games. Of these, 22,124 are in the row (A), 15,741 in (B) and 12,010 in (H), and 17,118 have $`\sigma=-1`$ and $`a\lt2D`$. (3) holds in all 2,058 games to which it applies. Controls: $`\ell+1`$ is wrong in all games. Without the exceptions of Theorem 2, $`f`$ is wrong in all 176 games of the first and all 288 games of the second exception, and right in the other 16,654 games with $`\sigma=-1`$, $`a\lt2D`$.
- **Sections 3 to 5** (`check_profiles.py`), $`2\le N\le8`$, $`D\le11`$, all $`I,y`$, $`M=\max(N,T)+2`$: 1,048 parameter sets in (A), 1,048 in (B), 599 in (H). Lemma 1 at all places of its range, in all sets. Lemma 2 for $`I=0`$ up to the level $`M+2`$: 539 sets. The last places and the values (12), (13), (14) in 740, 276 and 695 sets, and 4.4 in 385 sets. The intervals of the $`K`$ with $`x_K\lt A_K`$ and the set $`E`$ of Section 5: all sets. No failure. Controls: the period $`J+N-1`$ for the intervals, and $`E`$ moved by $`D`$, are wrong in all 1,048 sets.
- **Section 7** (`check_small_a.py`). (15), (16), (17) for $`2\le N\le7`$, $`D\le8`$, $`M=2,3,N+3`$: 3,564 sets each. The blocks and values of Lemma II.4 with $`D\lt a\lt2D`$, $`M=\max(N,T)+2`$: 4,788 games. Lemma 3 in 4,284 games. Lemma 4 and the exact set of Lemma 5 in 420 games. No failure. Controls: (16) for $`I=0`$ without the term $`y`$ is wrong in all 648 sets with $`y\ge1`$; Lemma 5 without its last interval is wrong in all 420 games.
- **Section 8** (`check_turns.py`), $`2\le N\le13`$, $`D\le45`$, all $`I`$, $`0\lt y\lt D`$: 38,306 sets in (A), 38,306 in (B), 12,488 in (H). Theorem 3 against $`T`$ from the packets; that $`T`$ is $`t_1`$ plus the largest of the times of the letters, and that it belongs to the letter $`y'+1`$ or $`1`$; $`n_J\le Q`$, $`n_O\le\lambda`$ for 694,612 letters; (22). No failure. $`T=2N-3`$ occurs in each row for each $`N`$, in 1,945, 1,945 and 1,866 sets. Lemma 6 for $`D'\le25`$: 200,200 cases. Controls: Theorem 3 with $`1`$ added is wrong in all 89,100 sets. If the counts $`\lfloor\cdot\rfloor`$ are rounded up, the result is wrong in all 88,687 sets that use them; the other 413 have $`T=t_1`$.
- **Examples** (`examples.txt`): the games of Section 1 with $`c=282+r`$, from the formulas and from the mex rule.

The reviewer wrote separate programs for the notes. According to the reports they compared $`\ell`$ and $`p`$ of Theorem 1 with the mex rule for 24,752 games (ANS-583) and those of Theorem 2 for 34,174 games (ANS-586), Theorem 3 with the packets for 105,623 sets in each of (A), (B) and 27,704 sets in (H) (ANS-586), and checked Lemma 1 at 1,332,014 places (ANS-583), without a difference.

## 10 Literature

On 2026-12-24 we searched DataCite (last time at 21:17 JST, four queries), the arXiv listing and the web. Apart from the case $`a=1`$ below we did not find formulas for the preperiod in the rows (A) and (B), or for $`\sigma=-1`$, $`D\lt a\lt2D`$, or a formula for $`T`$. This was a limited search, and we do not claim novelty. Records on Zenodo were read by title or abstract only.

- **The case $`a=1`$ was known.** Here $`D=1`$, $`\sigma=+1`$, $`b=2N`$, $`y\in\lbrace0,1\rbrace`$, and Theorem 1 gives $`\ell=0`$ except for $`y=1`$, $`I\le N-3`$, where $`\ell=(N-I-2)(b+c+2)-b`$. Miklós and Post [MP, Section on $`\lbrace1,b,c\rbrace`$] determine the sequence of winning and losing positions of $`\lbrace1,b,c\rbrace`$ for all $`b,c`$; in our notation their preperiod is $`(N-I-2)(b+c+2)-b-1`$ in this case, for $`M\gt N-I-2`$. So it is smaller by $`1`$ than that of the Grundy sequence; we confirmed both for 30 games. L. Eriksson, 10.5281/zenodo.24641739, states preperiods of both sequences for the games $`\lbrace1,2k,m(2k-1)-1\rbrace`$; the formula in the abstract for the Grundy sequence, rewritten in our notation, is the one above.
- **Other formulas for preperiods of three-move games** that we saw are for smaller $`c`$, below the range $`c\ge2Nh`$ of this paper: M. Jo, 10.5281/zenodo.25294952, for $`\lbrace a,a+p,2p-a\rbrace`$; the records 10.5281/zenodo.25126564 and 10.5281/zenodo.25131890 of the account QingCaiA, for $`c\lt3a`$ and for $`c-b\le(b-a)/2`$.
- **Pure periodicity.** Manabe [M] decides for $`\gcd(a,b,c)=1`$ whether $`\ell=0`$.
- **Outcomes.** By Low [L] the sequence of winning and losing positions has the same least period as the Grundy sequence. The case $`a=1`$ shows that the preperiods can be different.
- **Parts I and II** [I, II]. Part I treats the residues with $`y\ge D`$ there; for $`y=D`$, $`I\le N-2`$ both papers apply. For Ward's conjecture on the periods and the notes of Ward's group see Part II, Section 13.

## 11 Open points

- The even band, and for $`\sigma=-1`$ the residues with $`r\gt h-D`$, among them those that (2) excludes.
- The range $`M\lt2N`$. The formulas can fail for small $`M`$: for $`\lbrace3,28,97\rbrace`$, with $`N=5`$ and $`M=3`$, even the period table is wrong (Part II, Section 12). We have no exact bound.
- A closed form for the numbers $`m`$, $`\max H_m`$, $`\min H_m`$ and the other cells in the tables. The proof of Theorem 3 says which letter is the last one, but we did not work out the cells.
- *Observation (computation only).* For $`2\le N\le7`$, $`D\le60`$ and all $`I,y`$, the row, $`T`$ and $`m`$ (in (A), (B)) depend only on $`N`$, $`I`$ and the place of $`y/D`$ in the Farey sequence of order $`N`$: they are constant on each of the 288 open intervals between neighbours, and they have one value at each of the 315 points (counted over all $`N,I`$). We have no proof.

## 12 Provenance, programs and data

The statements, proofs and programs are by Claude. The reviewer (Codex) contributed the following, which is used here: the example $`\lbrace1,4,23\rbrace`$ and the argument with the runs of odd values in Section 5 (ANS-583); the windows (10), which repair the range in the proof of Lemma 4, with an example that shows that the range matters (ANS-586).

**What has been reviewed.** The notes had Theorem 1, Theorem 2, Theorem 3, the bound $`T\le2N-3`$ and the Lemmas 1 and 3 to 6, with their proofs. ANS-583 is about Theorem 1, Lemma 1, the least period and the bound; ANS-586 is about Theorem 2, the Lemmas 3 to 6 and Theorem 3. Both found the statements proved after the repairs just named.

ANS-592 is about this text. It confirms that the theorems and the two repairs are taken over correctly, and it found the following parts correct, which are not in the notes or differ from them:

- Lemma 2 and its proof. The notes had the statement without its range, and the report repaired it in a different form;
- in Section 3 the condition $`K^\ast\ge N`$ in the scheme and the separate places $`v_\Phi`$, $`v_\Psi`$. The notes used the comparison of $`x_K`$ and $`x'_K`$ for all $`K\ge0`$, but $`x'_K`$ can be negative for $`K\lt N`$. The use of the scheme in Section 4 is not affected;
- in Section 5 the common treatment of all late periods in the row (A), with $`(j_0,s_0)`$, and the use for $`a\lt2D`$;
- in the proof of (17) the term $`A_{i-1}+Y`$. The note and the report had $`A_i+Y`$ there by mistake; the conclusion is the same;
- the derivation of Corollary 4 from Theorem 3, and the paragraph on the slope in Section 1;
- the more detailed form of 8.1, read with the effective word;
- in Section 10 the paragraph on the case $`a=1`$.

**What has not been reviewed:**

- the changes made after ANS-592: in 8.1 the paragraph "The count", which now says at its beginning in which word the count is made, as the report recommends; the status note and this section; `README.md`. No theorem and no formula was changed;
- the examples in Section 1, except the two exceptional games $`\lbrace4,9,54\rbrace`$ and $`\lbrace4,17,107\rbrace`$, which the reviewer computed;
- the rest of Section 10, and the observation in Section 11, which is a computation only;
- the programs in `programs/`. The reviewer could not run them to the end and used programs of its own, so the numbers in Section 9 were not reproduced in the review. Our programs were written again for this paper, partly from those of the notes and of Part II; `direct.c` is the one of Part I.

`README.md` lists the evidence for each claim and the commands.

## References

- [I] AMR-2026-046, Subtraction games {a, b, c} with b near an odd multiple of a: explicit preperiods for large c (2026).
- [II] AMR-2026-048, Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band (2026).
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358 (2026).
- [MP] I. Miklós, L. Post, Superpolynomial period lengths of the winning positions in the subtraction game, arXiv:2312.02426 (2023).

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-794](../../reviews/ANS-794-codex-audit-055.md)): the abstract states the bound $`T\le2N-3`$ for $`N\ge2`$ only; for $`N=1`$ we have $`T=0`$. Corollary 4 had this restriction; no theorem or proof changed.
