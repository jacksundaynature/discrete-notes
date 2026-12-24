# Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words

2026-12-25 (version 1)

> **Status.** AMR-2026-067. Written by an AI system (Anthropic Claude). Another AI system (OpenAI Codex) reviewed two notes from which this text is made (report ANS-643 for Sections 2 to 6, report ANS-644 for Section 7) and then, in this text, Section 8, Corollary 6.2 and the agreement of Sections 3 to 7 with the notes (report ANS-645). The reports found all proofs correct. See Section 11 for what has not been reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed. The factors in Proposition 4.1 coincide with numbers known from another model, see Section 10.

## Abstract

Let $u$ be a cyclic word of $\ell$ odd integers. In one step all entries change at once by $u_n\to u_n+\operatorname{sgn}u_{n+1}-\operatorname{sgn}u_n$. The sum is constant. If its absolute value is less than $\ell$, then after finitely many steps all entries are $\pm1$ and both signs occur. We ask how long this takes and how many start words lead to a given final word. Let $J_+$ and $J_-$ be the sums of $(|u_n|-1)/2$ over the positive and over the negative entries. We prove the sharp bound $\ell-2+\min(J_+,J_-)$ for the time. We determine the number of start words if $J_-=0$ or $J_+=0$, and if the final word has only one minus sign or only one plus sign. In general the word is a cyclic sequence of runs of equal signs, and runs can vanish. We give the generating functions of the number of the start words in which no run vanishes and of those in which exactly one pair of runs is lost. Together they count all start words of a final word with $\rho$ runs of each sign if $\ell\le2\rho+3$. We also show that the final word is determined, for any number of vanishing runs, by the positions of the runs and the total of $(|u_n|-1)/2$ in each run. The number of all start words in general is not treated here.

## 1 Results

Let $\ell\ge2$, and let $u=(u_n)_{n\in\mathbb Z/\ell}$ be a word of odd integers. In one step all entries change at once:

```math
u_n\ \to\ u_n+\operatorname{sgn}u_{n+1}-\operatorname{sgn}u_n .\tag{1}
```

The entries remain odd, and $\sigma=\sum u_n$ does not change. **We always assume $|\sigma|\lt\ell$.** Then $u$ has both signs, because otherwise $|\sigma|\ge\ell$. We write $u_n=s_n(1+2e_n)$ with the *sign* $s_n=\pm1$ and the *excess* $e_n\ge0$. Let $J_+$ and $J_-$ be the sums of the $e_n$ over the places with $s_n=+1$ and with $s_n=-1$. After finitely many steps all excess is $0$ (Lemma 2.1). The *final word* $w$ is then a word of signs, taken in a moving frame, see Section 2. We ask for the number of start words with a given $w$, $J_+$ and $J_-$.

- *Time (Theorem 3.1).* The last change of excess is at a time $\le\ell-2+\min(J_+,J_-)$ if $(J_+,J_-)\ne(0,0)$. This is attained for each pair $(J_+,J_-)\ne(0,0)$ that occurs for the length $\ell$.
- *Excess of one sign (Proposition 4.1).* For $J_-=0$ the number is a coefficient of a product of Narayana polynomials over the gaps between the minus signs of $w$.
- *One minus sign (Proposition 4.2).* If $w$ has exactly one minus sign, the number for $J_-=j$, $J_+=j+D$ is $\frac1{\ell-1}\binom{\ell-1}D\binom{\ell-1}{D+1}\binom{j+\ell-2}{\ell-2}$.

Now let $w$ have $P$ plus and $M$ minus signs and $\rho$ cyclic runs of each sign, and let $t=pq$. A start word has at least $\rho$ runs of each sign.

- *No run vanishes (Theorem 6.1).* The generating function of the number of these start words is

```math
\frac{(1+p)^{P-\rho}(1+q)^{M-\rho}}{(1-t)^{\ell-2\rho}\,(1-t^{\rho})} .
```

- *Exactly one pair of runs is lost (Theorems 7.1 and 7.3).* We describe these start words and give the generating function. It is a polynomial with nonnegative coefficients divided by $(1-t)^{\ell-2\rho-2}(1-t^\rho)^2(1-t^{\rho+1})$.
- *Short words (Corollary 7.5).* For $\ell\le2\rho+3$ these two cases are all. For example, for $w=--++$ the number of all start words with $J_+=J_-=j$ is the coefficient of $x^j$ in $(1+4x+x^2)/\big((1-x)^2(1-x^2)\big)$: $1,6,13,24,37,54,73,\dots$
- *Any number of pairs (Theorem 8.1).* Let $x_i$ be the last place of the run $i$ of the start word plus the total excess of this run. The numbers $x_i$ and the signs of the runs determine the final word, by a simple reduction whose steps can be taken in any order.

*Not in this text:* a formula for the number of all start words if $\ell\ge2\rho+4$, both signs have excess, and $w$ has at least two signs of each kind. We have a separate note on this case. It has not been reviewed, and nothing here depends on it.

## 2 Tokens

We number *tokens* by $m\in\mathbb Z/\ell$. At the time $t$ the token $m$ is at the place $m-t$ and carries the sign of the entry $u_{m-t}$ at the time $t$.

**Lemma 2.1.** *(a) When a token comes to a place $n$, its sign changes if and only if the place still has excess and has the opposite sign. Then the token takes the sign of the place, and the excess of the place falls by $1$. We call this a conversion. (b) There are finitely many conversions, exactly $J_++J_-$, and after the last one all entries are $\pm1$. The final word has both signs.*

*Proof.* (a) Let $s=\operatorname{sgn}u_n$ and $s'=\operatorname{sgn}u_{n+1}$. If $|u_n|=1$, the new entry is $s'$. If $|u_n|\ge3$ and $s'=s$, the entry does not change. If $|u_n|\ge3$ and $s'=-s$, it becomes $u_n-2s$, which has the sign $s$ and one unit of excess less.

(b) Each conversion uses one unit of excess, and excess never arises. Suppose that excess remains but no conversion takes place any more, and that a place $n$ of sign $+1$, say, has excess. All tokens pass $n$ without a conversion, so all are $+$. Then no place of sign $-1$ has excess, since it would convert the next token. So $\sigma=\ell+2J$ with the remaining excess $J\gt0$, against $|\sigma|\lt\ell$. So all excess is used. In the end $|\sigma|\lt\ell$ gives both signs. $\square$

By the *final word* $w$ we mean the word of the final signs of the tokens $0,\dots,\ell-1$. It is a rotation of the entries at the end.

## 3 Time

**Theorem 3.1.** *Let $T$ be the time of the last conversion, and $(J_+,J_-)\ne(0,0)$. Then $T\le\ell-2+\min(J_+,J_-)$. For each pair $(J_+,J_-)\ne(0,0)$ that occurs for the length $\ell$ there is a word with equality.*

*Proof.* We may assume $T\ge\ell-1$, and that the last conversion is by a place $n$ of sign $+1$. So $n$ has excess before the time $T$, and each token that is at $n$ at a time $\le T$ leaves it as $+$. By Lemma 2.1 there is a token $x$ whose final sign is $-$. Exactly one time $s$ with $T-\ell+1\le s\le T$ has $x$ at the place $n$, and $s\ge0$. After the time $T$ no sign changes, and the token at $n$ at the time $T$ is $+$ then. So $s\lt T$. As $x$ leaves $n$ as $+$ and is $-$ at the time $T$, it is converted at a time $s+\delta\le T$ by a place $k=n-\delta$ of sign $-1$, with $1\le\delta\le\ell-1$.

*$J_-\ge T-\ell+2$.* Let $0\le s'\le s$. The token that is at $n$ at the time $s'$ leaves it as $+$. At the time $s'+\delta\le s+\delta$ it comes to $k$, which has excess before this moment. So then it is $-$, and it was converted to $-$ at a time $s'+i$ with $1\le i\le\delta$, at the place $n-i$. As $i\lt\ell$, this place and this time determine $s'$. So these are $s+1$ different conversions to $-$, and $J_-\ge s+1\ge T-\ell+2$.

*$J_+\ge T-\ell+2$.* Let $0\le r\le T-\ell+\delta$. As $r\lt s+\delta$, the place $k$ has excess at the time $r$, and the token there leaves it as $-$. At the time $r+\ell-\delta\le T$ it comes to $n$, which has excess before. So it is converted to $+$ at a time $r+i$ with $1\le i\le\ell-\delta$ at the place $k-i$. These are $T-\ell+\delta+1\ge T-\ell+2$ different conversions to $+$.

*Equality.* By symmetry let $j=J_-\le J_+$. If the pair occurs with $m$ minus signs in the start word, then $\sigma=\ell-2m+2(J_+-J_-)\lt\ell$ gives $c:=J_+-J_-\lt m\le\ell-1$. Let $u$ have the entry $1+2(j+c)$ at the place $1$ and $-1-2j$ at the place $0$, and let $c$ of the places $2,\dots,\ell-1$ have the entry $-1$ and the others $+1$; for $j=0$ we have $c\ge1$, and let $\ell-1$ be one of these places. Then $\sigma=\ell-2$. As long as the place $1$ has excess, all tokens leave it as $+$. So the place $0$ converts at the times $1,\dots,j$, and the tokens that are there at the times $0,\dots,j$ leave it as $-$. The place $1$ meets the $c$ minus signs of the places $2,\dots,\ell-1$ at times $\le\ell-2$, and at the times $\ell-1,\dots,\ell-2+j$ the tokens that were at $0$ at the times $0,\dots,j-1$. These are $c+j$ minus signs, as many as its excess. So the last conversion is at the time $\ell-2+j$. $\square$

## 4 Excess of one sign, and one minus sign

For $g\ge1$ let $N_g(p)=\sum_{J=0}^{g-1}\frac1g\binom gJ\binom g{J+1}p^J$ (Narayana polynomial), and $N_0=1$.

**Proposition 4.1.** *Let $g_1,\dots,g_\mu$ be the numbers of places between the cyclically successive minus signs of $w$. The number of start words with $J_-=0$, $J_+=J$ and the final word $w$ is the coefficient of $p^J$ in $\prod_iN_{g_i}(p)$. The same holds with the signs exchanged.*

*Proof.* There are only conversions to $+$. We encode a start word by the letters $a_n=e_n$ at the $+$ places and $a_n=-1$ at the $-$ places. We claim: *the final word is $w$ if and only if $a_n=-1$ at each minus sign of $w$, and in each gap the partial sums of the letters, from the left to the right, are $\ge0$, with the total $0$.*

Let the final word be $w$. The tokens of the minus signs of $w$ are $-$ from the start and are never converted. Let $n$ be a $+$ place in the gap between two successive ones, $a\lt n\lt b$. The token $b$ passes $n$ and is not converted. So $n$ has used all its excess before, on tokens that started between $n$ and $b$. So all conversions take place inside of the gaps, each unit of excess is used on a token that started on its right in the same gap, and all letters $-1$ in the gaps are converted. So in each gap the letters $-1$ are matched with the units of excess, each with a unit on its left. This is the condition.

Let the condition hold. For a place $n$ with $e_n\gt0$ in a gap let $q$ be the first place such that the letters from $n$ to $q$ have the sum $0$. It exists and lies in the gap, because the sum of the letters before $n$ is $\ge0$, the total is $0$, and partial sums fall in steps of $1$. By induction on $q-n$ we show that $n$ uses all its excess on tokens that started in $(n,q]$. For $n'\in(n,q]$ with excess the corresponding $q'$ satisfies $q'\le q$, since the sum from $n$ to $n'-1$ is positive. So these places convert as many tokens of $(n,q]$ as the sum of their excess, before these tokens come to $n$. There remain $e_n$ minus signs from $(n,q]$, which come to $n$ before all other tokens. So all excess is used inside its gap, all letters $-1$ in the gaps are converted, and the minus signs of $w$ are not.

*Counting.* Consider the words of length $g\ge1$ with $J$ letters $-1$ and $g-J$ letters $\ge0$, with partial sums $\ge0$ and total $0$. If we add a letter $-1$ at the end, we get exactly those words of length $g+1$ with total $-1$, whose proper partial sums are $\ge0$. By the cycle lemma exactly one of the $g+1$ rotations of a word with letters $\ge-1$ and total $-1$ has this property, and the rotations are different. So the number is

```math
\frac1{g+1}\binom{g+1}{J+1}\binom{g-1}{J}=\frac1g\binom gJ\binom g{J+1}.\qquad\square
```

**Proposition 4.2.** *Let $w$ have exactly one minus sign. For $0\le D\le\ell-2$ and $j\ge0$ the number of start words with $J_-=j$, $J_+=j+D$ and the final word $w$ is*

```math
\frac1{\ell-1}\binom{\ell-1}{D}\binom{\ell-1}{D+1}\binom{j+\ell-2}{\ell-2},
```

*and for other pairs $(J_+,J_-)$ it is $0$.*

*Proof.* We have $\sigma=\ell-2$. A start word with $m$ minus signs has $\ell-2=\ell-2m+2(J_+-J_-)$, so $m=D+1$, and $1\le m\le\ell-1$. Each word with this $m$, $J_-=j$ and $J_+=j+D$ has a final word with exactly one minus sign. The rule commutes with rotations, so each of the $\ell$ possible final words has the same number of start words. So the number is

```math
\frac1\ell\binom\ell{D+1}\binom{j+D+\ell-D-2}{\ell-D-2}\binom{j+D}{D},
```

where the binomials after the first one count the distributions of $J_+$ on $\ell-D-1$ places and of $J_-$ on $D+1$ places. The product of the last two is $\binom{\ell-2}D\binom{j+\ell-2}{\ell-2}$, and $\frac1\ell\binom\ell{D+1}\binom{\ell-2}D=\frac1{\ell-1}\binom{\ell-1}D\binom{\ell-1}{D+1}$. $\square$

## 5 Runs of signs

The signs of the places form cyclic *runs*, alternately of $+$ and $-$. We number the runs from the left to the right by $i\in\mathbb Z/K$, $K$ even. Let the last place of the run $i$ be $n_i$ at the time $t$, and let $\beta_i=n_i+t$ be the token on it. Let $E_i$ be the total excess of the places of the run $i$, and

```math
x_i=\beta_i+E_i .
```

We lift all this to $i\in\mathbb Z$, such that the $\beta_i$ are integers that increase strictly, with $\beta_{i+K}=\beta_i+\ell$ and $x_{i+K}=x_i+\ell$.

**Theorem 5.1.** *(a) The number of runs never grows. As long as no run vanishes, all $x_i$ are constant. (b) No run ever vanishes if and only if at the start $x_i\lt x_{i+1}$ for all $i$. In this case the runs of the final word end at the tokens $x_i$: the end of each run is moved to the right by the excess of the run.*

*Proof.* Consider one step and the boundary between $n=n_i$ and $n+1$. If the place $n$ has excess, it keeps its sign and loses one unit. So the boundary stays between $n$ and $n+1$, $\beta_i$ grows by $1$ and $E_i$ falls by $1$. If the place $n$ has no excess, it takes the sign of $n+1$. So the boundary moves one place to the left, and $\beta_i$ does not change. All other places keep sign and excess. So a place changes its sign only if it has no excess, and $E_i$ changes only as described. In both cases $x_i$ is constant. The boundaries do not overtake each other, because each run has at least one place and each boundary moves by at most one place. Two successive boundaries $i,i+1$ can coincide after the step. Then the run $i+1$ has no place and $E_{i+1}=0$; it has *vanished*, and its two neighbours are one run. New runs do not arise. This proves (a).

(b) Suppose $x_i\lt x_{i+1}$ for all $i$ at the start, and consider the first step after which a run $i+1$ has vanished. Until then the $x$ are constant, and after the step $\beta_i=\beta_{i+1}$, $E_{i+1}=0$, so $x_i\ge\beta_i=\beta_{i+1}=x_{i+1}$, a contradiction. Conversely, if no run ever vanishes, the $x_i$ are constant, and in the end all $E_i$ are $0$. So $x_i$ is the final $\beta_i$, and these increase strictly. $\square$

## 6 Start words in which no run vanishes

**Theorem 6.1.** *Let $w$ have $P$ plus signs and $M$ minus signs, and $\rho\ge1$ runs of each sign. Let $f(J_+,J_-)$ be the number of the start words with the final word $w$, the excess $J_+,J_-$, and also $\rho$ runs of each sign. Then, with $t=pq$,*

```math
\sum_{J_+,J_-\ge0}f(J_+,J_-)\,p^{J_+}q^{J_-}=\frac{(1+p)^{P-\rho}(1+q)^{M-\rho}}{(1-t)^{\ell-2\rho}\,(1-t^{\rho})}.
```

*Proof.* Let the runs of $w$ have the lengths $\kappa_i$ and end at the tokens $\xi_i$, $i\in\mathbb Z/2\rho$. By Theorem 5.1 the start words in question correspond to the following data: numbers $E_i\ge0$ such that the runs that end at $\xi_i-E_i$ have lengths

```math
L_i=\kappa_i-E_i+E_{i-1}\ge1,
```

and for each $i$ a distribution of $E_i$ on the $L_i$ places of the run $i$. Indeed, the start word determines the $E_i$, and conversely such data give a word with $x_i=\xi_i$; its sum is that of $w$, so $|\sigma|\lt\ell$. The number of the distributions is $\binom{E_i+L_i-1}{E_i}=\binom{\kappa_i-1+E_{i-1}}{E_i}$, and this binomial is $0$ if $L_i\lt1$. Let $\theta_i=p$ for a run of $+$ and $\theta_i=q$ for a run of $-$. So the generating function is

```math
\sum_{(E_i)}\ \prod_{i\in\mathbb Z/2\rho}\binom{\kappa_i-1+E_{i-1}}{E_i}\theta_i^{E_i}=\operatorname{tr}(A_{2\rho}\cdots A_1),\qquad A_i:\ z^e\mapsto(1+\theta_iz)^{\kappa_i-1+e},
```

where the $A_i$ are linear operators on the polynomials in $z$ over $\mathbb Z[[p,q]]$. That is, $(A_ih)(z)=(1+\theta_iz)^{\kappa_i-1}h(1+\theta_iz)$.

The product $A$ has the form $(Ah)(z)=G(z)\,h(\psi(z))$, with a polynomial $G$ and $\psi(z)=\alpha+\omega z$, $\omega=t^\rho$. Let $z_0=\alpha/(1-\omega)$ be the fixed point of $\psi$. The trace makes sense: modulo $(p,q)^R$ the image of $A$ is contained in the polynomials of degree less than $R$, because the last operator gives $z^{e}$ with the factor $\theta_{2\rho}^{e}$. This module is free of finite rank over $\mathbb Z[[p,q]]/(p,q)^R$, and it is preserved by the translation $z\mapsto z+z_0$. So we can compute the trace after this translation. Then $A$ becomes $h\mapsto G(z+z_0)h(\omega z)$. This is triangular with the diagonal entries $G(z_0)\omega^e$. So

```math
\operatorname{tr}A=\frac{G(z_0)}{1-t^\rho}.
```

To find $G(z_0)$, we follow the fixed point through the factors. Let $z_{2\rho}=z_0$ and $z_{i-1}=1+\theta_iz_i$. Then $G(z_0)=\prod_iz_{i-1}^{\kappa_i-1}$. The numbers $z_i$ are the unique solution of the cyclic system, so $z_{i+2}=z_i$, and $z_{i-1}=1+\theta_i(1+\theta_{i+1}z_{i-1})$ gives $z_{i-1}=(1+\theta_i)/(1-t)$. The exponents $\kappa_i-1$ have the sum $P-\rho$ over the runs of $+$ and $M-\rho$ over the runs of $-$. $\square$

**Corollary 6.2.** *A start word of $w$ has at least $\rho$ plus signs and at least $\rho$ minus signs. If it has exactly $\rho$ plus signs, then no run vanishes, and $J_+-J_-=P-\rho$. The number of these start words with $J_-=j$ is the coefficient of $x^j$ in $1/\big((1-x)^{\ell-2\rho}(1-x^\rho)\big)$.*

*Proof.* By Theorem 5.1(a) the start word has at least $\rho$ runs of each sign. With exactly $\rho$ plus signs it has exactly $\rho$ runs of each sign. From $\sigma=P-M=\rho-(\ell-\rho)+2(J_+-J_-)$ we get $J_+-J_-=P-\rho$. Conversely, a start word counted in Theorem 6.1 with $J_+-J_-=P-\rho$ has $\rho$ plus signs, for the same reason. So we need the terms $p^{j+P-\rho}q^j$ in Theorem 6.1. The power of $p$ exceeds that of $q$ by the greatest possible number, so only $p^{P-\rho}$ from the first factor and $1$ from the second one contribute. $\square$

## 7 Start words that lose exactly one pair of runs

The start word *loses exactly one pair* if it has $K=2\rho+2$ runs and the final word has $2\rho$ runs. Then $\rho\ge1$ and $K\ge4$. For $i\in\mathbb Z$ let (R $i$) be the condition

```math
x_i\ge x_{i+1},\qquad x_{i+1}\lt x_{i+2},\qquad y\lt x_{i+3}\lt x_{i+4}\lt\dots\lt x_{i+K-1}\lt y+\ell,\qquad\text{where } y:=x_i-x_{i+1}+x_{i+2}.
```

**Theorem 7.1.** *Let $K\ge4$. The start word loses exactly one pair if and only if (R $i$) holds for some $i$. This $i$ is unique modulo $K$. The runs of the final word end at the tokens $y,x_{i+3},\dots,x_{i+K-1}$, and the run that ends at $y$ has the sign of the runs $i$ and $i+2$.*

*Proof.* (1) *Two neighbouring runs never vanish in the same step.* Before the step $\beta_{j+2}-\beta_j\ge2$, and in the step each $\beta$ is constant or grows by $1$. So after the step not all of $\beta_j,\beta_{j+1},\beta_{j+2}$ are equal.

(2) *The merged run.* Consider the first step in which runs vanish, and let the run $j+1$ be one of them. Until then the $x$ are constant. After the step $\beta_j=\beta_{j+1}$ and $E_{j+1}=0$. So

```math
x_{j+1}=\beta_{j+1}=\beta_j\le x_j,\qquad x_{j+1}=\beta_{j+1}\lt\beta_{j+2}\le x_{j+2},
```

where the strict inequality holds by (1). The runs $j$ and $j+2$ are now one run. If no other run has vanished, it ends at $\beta_{j+2}$ and has the excess $E_j+E_{j+2}$. So its new value is $\beta_{j+2}+E_{j+2}+E_j=x_{j+2}+x_j-\beta_j=x_j-x_{j+1}+x_{j+2}$.

(3) *Necessity.* If exactly one pair is lost, then in the first step with a loss exactly one run $i+1$ vanishes. By (2) we have $x_i\ge x_{i+1}\lt x_{i+2}$, and the new values are $y,x_{i+3},\dots,x_{i+K-1}$. After this no run vanishes, so by Theorem 5.1(b) the new values increase strictly in the cyclic sense. This is (R $i$), and Theorem 5.1(b) gives the final word.

(4) *Sufficiency and uniqueness.* Let (R $i$) hold. Then $x_{i+2}\le y\lt x_{i+3}$. So modulo $K$ the inequality $x_j\ge x_{j+1}$ holds for $j=i$, possibly for $j=i-1$, and for no other $j$. By Theorem 5.1(b) some run vanishes. By (2) the runs that vanish in the first step with a loss are among $i+1$ and $i$. If the run $i$ vanishes, then (2) with $j=i-1$ gives $x_i\lt x_{i+1}$, against (R $i$). So exactly the run $i+1$ vanishes. By (2) and (R $i$) the new values increase strictly, and by Theorem 5.1(b) no further run vanishes. So exactly one pair is lost. The index $i$ is determined, because $i+1$ is the run that vanishes first. $\square$

Let $w$ have $2\rho$ runs with the ends $\xi_k$ and the lengths $\kappa_k=\xi_k-\xi_{k-1}$, $k\in\mathbb Z/2\rho$. Let $\theta_k=p$ if the run $k$ is positive and $\theta_k=q$ if it is negative, $t=pq$ and $\bar\theta_k=t/\theta_k$.

**Lemma 7.2.** *The start words that lose exactly one pair and have the final word $w$ correspond one-to-one to the following data: an index $k\in\mathbb Z/2\rho$; integers $a\ge0$, $c\ge1$; numbers $E_A,E_B,E_C\ge0$ and $E_j\ge0$ for $j\ne k$, such that*

```math
L_A=\kappa_k-c-E_A+E_{k-1},\quad L_B=E_A-a-E_B,\quad L_C=c-E_C+E_B,\quad L_j=\kappa_j-E_j+E_{j-1}\ (j\ne k)
```

*are all $\ge1$, where in $L_{k+1}$ the number $E_k$ stands for $E_C+a$; and a distribution of each $E$ on the $L$ places of its run.*

*Proof.* Given a start word, let $i$ be as in Theorem 7.1, let $k$ be the run of $w$ with $\xi_k=y$, and let $A,B,C$ be the runs $i,i+1,i+2$. Put $a=x_A-x_B\ge0$ and $c=x_C-x_B\ge1$. Then

```math
x_A=\xi_k-c,\qquad x_B=\xi_k-a-c,\qquad x_C=\xi_k-a,
```

and the other $x$ are the $\xi_j$, $j\ne k$, in their order. The run ends are $\beta=x-E$, and the differences of successive ends are the lengths above. Conversely, such data give a word with these $x$, and the signs are determined by $w$. By the formulas for the lengths its sum is the sum of the entries of $w$, so $|\sigma|\lt\ell$. It satisfies (R $i$) because $a\ge0$, $c\ge1$ and the $\xi_j$ increase strictly. By Theorem 7.1 it loses exactly one pair, has the final word $w$, and gives back the data. $\square$

Let $z_{j-1}^*=(1+\theta_j)/(1-t)$ for $j\in\mathbb Z/2\rho$. Then $z^*_{j-1}=1+\theta_jz^*_j$, as in Section 6. For $k\in\mathbb Z/2\rho$ let

```math
H_k(\eta)=\prod_{m=0}^{2\rho-1}\big(z^*_{k-1-m}+\delta_{k,m}\,\eta\big)^{\kappa_{k-m}-1},\qquad \delta_{k,m}=\theta_{k-1}\theta_{k-2}\cdots\theta_{k-m},\quad\delta_{k,0}=1,
```

and let $[\eta^2]H_k(\eta)$ be the coefficient of $\eta^2$.

**Theorem 7.3.** *Let $g(J_+,J_-)$ be the number of the start words that lose exactly one pair and have the final word $w$ and the excess $J_+,J_-$. Then*

```math
\sum_{J_+,J_-\ge0}g(J_+,J_-)\,p^{J_+}q^{J_-}=\frac{1}{(1-t^{\rho})^2(1-t^{\rho+1})}\sum_{k\in\mathbb Z/2\rho}\theta_k\,[\eta^2]H_k(\eta).
```

*Since $\sum_k(\kappa_k-1)=\ell-2\rho$, this is a polynomial in $p,q$ with nonnegative coefficients divided by $(1-t)^{\ell-2\rho-2}(1-t^\rho)^2(1-t^{\rho+1})$; it is $0$ if $\ell\lt2\rho+2$.*

*Proof.* We count the data of Lemma 7.2 for a fixed $k$ and write $\omega=t^\rho$, $\theta=\theta_k$, $\bar\theta=\bar\theta_k$, $\kappa=\kappa_k$.

*Operators.* A number $E$ can be distributed on $L\ge1$ places in $\binom{E+L-1}{E}$ ways, and this binomial is $0$ if $L\lt1$ and $E+L-1\ge0$. As in Section 6, the runs $j\ne k$ give the operators $(A_jh)(z)=(1+\theta_jz)^{\kappa_j-1}h(1+\theta_jz)$, where $z^e$ stands for $e=E_{j-1}$. The runs $A,B,C$ together give the operator $B_k$ with, for $n=\kappa-1+e$,

```math
B_kz^e=\sum_{c=1}^{n}\sum_{E_A}\binom{n-c}{E_A}\theta^{E_A}\sum_{a=0}^{E_A-1}\sum_{E_B}\binom{E_A-a-1}{E_B}\bar\theta^{E_B}\sum_{E_C}\binom{c-1+E_B}{E_C}\theta^{E_C}z^{E_C+a}.
```

(The bounds $c\le n$ and $a\lt E_A$ follow from $L_A\ge1$ and $L_B\ge1$.) The generating function for $k$ is the trace of $A_{k-1}\cdots A_{k+1}B_k$. As in Section 6 the trace makes sense modulo $(p,q)^R$ for each $R$: the last operator $A_{k-1}$ gives $z^{e}$ with the factor $\theta_{k-1}^{e}$, so the image lies in the polynomials of degree $\lt R$.

*The operator $B_k$.* Let $v=1+\theta z$, $X=1+\bar\theta v$, $U=1+\theta X$. The sum over $E_C$ is $v^{c-1+E_B}$, then the sum over $E_B$ gives $v^{c-1}X^{E_A-a-1}$, the sum over $a$ gives $v^{c-1}(X^{E_A}-z^{E_A})/(X-z)$, and the sum over $E_A$ gives $v^{c-1}(U^{n-c}-v^{n-c})/(X-z)$. Since $U-v=\theta(X-z)$, the sum over $c$ is

```math
B_kz^e=\frac{\theta}{U-v}\Big(\frac{U^n-v^n}{U-v}-nv^{n-1}\Big)=\theta\,F[U,v,v],\qquad F(y)=y^{\kappa-1}\,y^e,
```

with the divided difference $F[U,v,v]=\big(F(U)-F(v)-(U-v)F'(v)\big)/(U-v)^2$, which is a polynomial in $U$ and $v$. By linearity $B_kh=\theta F[U,v,v]$ with $F(y)=y^{\kappa-1}h(y)$ for each polynomial $h$.

*Centred coordinates.* The product $A_{k-1}\cdots A_{k+1}$ multiplies by $\prod_{j\ne k}z_{j-1}^{\kappa_j-1}$ and evaluates at $z_k$, where $z_{k-1}=z$ is the variable and $z_{j-1}=1+\theta_jz_j$ for $j=k-1,k-2,\dots,k+1$. Let $z=z_{k-1}^*+\eta$. Then $z_{k-1-m}=z^*_{k-1-m}+\delta_{k,m}\eta$ for $0\le m\le2\rho-1$. For $m=2\rho-1$ this is $z_k=z_k^*+(\omega/\theta)\eta$. At this value of the argument

```math
v=1+\theta z_k=z_{k-1}^*+\omega\eta,\qquad U=1+\theta(1+\bar\theta v)=z_{k-1}^*+t\omega\eta,
```

because $z^*_{k-1}=1+\theta(1+\bar\theta z^*_{k-1})$.

*The trace.* The translation by $z^*_{k-1}$ preserves the polynomials of degree $\lt R$. So we compute the trace in the basis $h=\eta^r$, where $h$ is written as a polynomial in the deviation $\eta$ from $z_{k-1}^*$. Write

```math
(z_{k-1}^*+\eta)^{\kappa-1}=\sum_jc_j\eta^j,\qquad \prod_{j\ne k}z_{j-1}^{\kappa_j-1}=\sum_ig_i\eta^i .
```

The divided difference of $\eta^s$ at the points $t\omega\eta,\omega\eta,\omega\eta$ is $(\omega\eta)^{s-2}h_{s-2}(t,1,1)$, where $h_m$ is the complete homogeneous symmetric polynomial, and $h_m=0$ for $m\lt0$. So $\eta^r$ is mapped to

```math
\theta\sum_{i,j}g_ic_j\,\eta^i(\omega\eta)^{r+j-2}h_{r+j-2}(t,1,1),
```

and the coefficient of $\eta^r$ is the part with $i+j=2$. The trace is

```math
\theta\sum_{i+j=2}g_ic_j\sum_{r\ge0}\omega^{r+j-2}h_{r+j-2}(t,1,1)=\theta\sum_{i+j=2}g_ic_j\cdot\frac1{(1-t\omega)(1-\omega)^2},
```

since $j\le2$, so that $r+j-2$ takes each value $\ge0$ once. Finally $\sum_{i+j=2}g_ic_j=[\eta^2]H_k(\eta)$. The sum over $k$ gives the theorem. $\square$

**Corollary 7.4.** *Let $w$ have one run of $P$ plus signs and one run of $M$ minus signs, $\ell=P+M$. Then the generating function in Theorem 7.3 is $S/\big((1-t)^{\ell-2}(1-t^2)\big)$ with*

```math
\begin{aligned}S={}&\tbinom{P-1}2\,p(1+t)(1+p)^{P-3}(1+q)^{M-1}+2(P-1)(M-1)\,t\,(1+p)^{P-2}(1+q)^{M-2}\\&+\tbinom{M-1}2\,q(1+t)(1+p)^{P-1}(1+q)^{M-3},\end{aligned}
```

*where terms with the coefficient $0$ are omitted.*

*Proof.* For the run of plus signs $H=\big(\frac{1+p}{1-t}+\eta\big)^{P-1}\big(\frac{1+q}{1-t}+q\eta\big)^{M-1}$, and for the run of minus signs the same with the roles exchanged. In $p[\eta^2]H$ the three terms have the factors $p$, $pq$, $pq^2$, in the other one $qp^2$, $qp$, $q$. Each term has $\ell-4$ factors $1/(1-t)$, and with $\rho=1$ the denominator of Theorem 7.3 is $(1-t)^2(1-t^2)$. $\square$

**Corollary 7.5.** *Let the final word $w$ have $\rho$ runs of each sign, and $\ell\le2\rho+3$. Then the generating function of the number of all start words of $w$ is the sum of those in Theorems 6.1 and 7.3. In particular, for $w=--++$ it is*

```math
\frac{(1+p)(1+q)(1+t)+2t}{(1-t)^2(1-t^2)},
```

*and the number of the start words with $J_+=J_-=j$ is the coefficient of $x^j$ in $(1+4x+x^2)/\big((1-x)^2(1-x^2)\big)$.*

*Proof.* A start word that loses two or more pairs has at least $\rho+2$ runs of each sign, so $\ell\ge2\rho+4$. For $w=--++$ we have $P=M=2$, $\rho=1$. Theorem 6.1 gives $(1+p)(1+q)/(1-t)^3$, and Corollary 7.4 gives $2t/((1-t)^2(1-t^2))$. The terms with equal powers of $p$ and $q$ in the numerator are $(1+t)(1+t)+2t=1+4t+t^2$. $\square$

## 8 Any number of vanishing runs

We consider integers $x_i$, $i\in\mathbb Z$, with $x_{i+K}=x_i+\ell$, where $K\ge2$ is even. We call the sequence *admissible* if

```math
0\lt S\lt\ell,\qquad S:=\sum_{i\text{ even},\ 0\le i\lt K}(x_i-x_{i-1}).\tag{2}
```

For $K\ge4$ a *reduction at $i$* is possible if $x_i\ge x_{i+1}\lt x_{i+2}$. It deletes the places $i,i+1$ (modulo $K$) and replaces $x_{i+2}$ by $x_i-x_{i+1}+x_{i+2}$, which keeps the place $i+2$. So $K$ falls by $2$.

**Theorem 8.1.** *Take the $x_i$ of a start word as in Section 5, with the runs of $+$ at the even $i$. The sequence is admissible. If we apply reductions, in any order, until none is possible, we always get the same strictly increasing sequence with the same places. Its values are the ends of the runs of the final word, and the places give their signs. In particular, the final word is determined by the $x_i$.*

*Proof.* *(1) Admissible.* Let the run $i$ have the length $L_i=\beta_i-\beta_{i-1}$. Then $x_i-x_{i-1}=L_i+E_i-E_{i-1}$. So $S$ is the number of plus signs plus $J_+-J_-$, and $\sigma=2S-\ell$. So (2) is the same as $|\sigma|\lt\ell$.

*(2) A reduction preserves $S$.* Consider $K$ successive places $i,\dots,i+K-1$, where $i$ is the place of the reduction, and let $a=x_i-x_{i+1}+x_{i+2}-\dots-x_{i+K-1}$. Then $S=\ell+a$ if $i$ is even, since $x_{i-1}=x_{i+K-1}-\ell$, and $S=-a$ if $i$ is odd. The reduction does not change $a$, and the new sequence of places begins with $i+2$, which has the same parity.

*(3) The end.* If $x_j\ge x_{j+1}$ for some $j$, then not for all $j$, since $x_{j+K}\gt x_j$. So there is an $i$ with $x_i\ge x_{i+1}\lt x_{i+2}$. So for $K\ge4$ no reduction is possible if and only if the sequence increases strictly. For $K=2$ we have $S=x_0-x_{-1}$, and (2) says $x_{-1}\lt x_0\lt x_1$, so an admissible sequence with $K=2$ increases strictly.

*(4) The order does not matter.* We use induction on $K$. For $K=2$ there is nothing to show. Let reductions at $i$ and at $j\not\equiv i$ be possible. We show that after each of them one more reduction leads to the same sequence, with the same places. Then, by induction, both lead to the same end. We have $j\not\equiv i\pm1$, because $x_{i+1}\lt x_{i+2}$ and $x_{j+1}\lt x_{j+2}$. If $K=4$, then $j\equiv i+2$, and $(x_{i+1}-x_i)+(x_{i+3}-x_{i+2})\le0$. This sum is $S$ if $i$ is odd and $\ell-S$ if $i$ is even, against (2). So $K\ge6$.

Let $j\equiv i+2$, and lift $j$ to $i+2$. The five places $i,\dots,i+4$ are different modulo $K$. After the reduction at $i$ the place $i+2$ has the value $x_i-x_{i+1}+x_{i+2}\ge x_{i+2}\ge x_{i+3}\lt x_{i+4}$, so the reduction at $i+2$ is possible. After the reduction at $i+2$ the place $i+4$ has the value $x_{i+2}-x_{i+3}+x_{i+4}\gt x_{i+2}\gt x_{i+1}$, and $x_i\ge x_{i+1}$, so the reduction at $i$ is possible. In both cases there remains the place $i+4$ with the value $x_i-x_{i+1}+x_{i+2}-x_{i+3}+x_{i+4}$. The case $i\equiv j+2$ is the same. In all other cases $\lbrace i,i+1,i+2\rbrace$ and $\lbrace j,j+1,j+2\rbrace$ are disjoint modulo $K$, and the two reductions do not influence each other.

*(5) The rule (1) performs reductions.* Consider a step of the rule in which runs vanish. By (1) in the proof of Theorem 7.1 no two neighbouring runs vanish. Not every second run vanishes, because both signs remain. So the vanishing runs form chains $i+1,i+3,\dots,i+2m-1$ with $m\ge1$, such that the runs $i-1$ and $i+2m+1$ do not vanish. The runs $i,i+2,\dots,i+2m$ become one run. For $0\le s\lt m$ we have after the step $\beta_{i+2s}=\beta_{i+2s+1}$ and $E_{i+2s+1}=0$, and as in (2) in the proof of Theorem 7.1

```math
x_{i+2s}\ge x_{i+2s+1}\lt x_{i+2s+2} .
```

The new run ends at $\beta_{i+2m}$, and its value is

```math
\beta_{i+2m}+\sum_{s=0}^mE_{i+2s}=x_{i+2m}+\sum_{s=0}^{m-1}(x_{i+2s}-x_{i+2s+1}).
```

This is the result of the reductions at $i,i+2,\dots,i+2m-2$ in this order. They are possible, because each of them increases the value at the next place or keeps it, as in (4). Different chains concern different places, since the run $i+2m+1$ does not vanish. By Theorem 5.1 the $x$ do not change in the steps without a loss, and after the last loss they increase strictly and are the ends of the runs of the final word. So the final word is the result of a sequence of reductions after which none is possible. By (4) each other such sequence has the same result. $\square$

*Remarks.* (a) The condition $x_{i+1}\lt x_{i+2}$ is needed. For the start word $7,-1,19,1,-1,-1,-19$ the $x_i$ are $3,1,12,15$ with the signs $+,-,+,-$. The only possible reduction gives $14,15$, and the final word has the only minus sign at the token $15\equiv1$. Here also $x_3=15\ge x_4=3+7$, but $x_4=10\ge x_5=1+7$. If we delete the places $3$ and $4$ all the same, there remain the place $1$ with the value $15-10+8-7=6$ and the place $2$ with the value $12$, and this gives a wrong word, whose only minus sign is at the token $6$. (b) Theorem 7.1 is the case in which one reduction is enough. (c) Theorem 8.1 does not give the number of start words.

## 9 Computations (not part of the proofs)

The programs are in `programs/`, their outputs in `data/logs/`. All words are enumerated with labelled places.

- `check_basic.py`: all start words of the lengths $2,\dots,7$ with $J_+,J_-\le12,10,7,5,4,3$, together 138,582. The tokens against (1), with signs and excess after each step; Theorem 3.1 with equality for each pair that occurs; Propositions 4.1 and 4.2: no exception. For $T\ge\ell-1$ also the two families of conversions in the proof of Theorem 3.1, for each last conversion, each token $x$ and each later conversion of $x$: all of them exist and are different, and there are at least $T-\ell+2$ in each family. Controls: the bound $\ell-3+\min(J_+,J_-)$ fails for each length, and so do the two families with one index more.
- `check_family.py`: 2,167 words as in the proof of equality in Theorem 3.1, $\ell\le9$, all with the time $\ell-2+j$.
- `check_runs.py`: Theorems 5.1 and 6.1 for the same words as in `check_basic.py`: no exception, for all 240 final words. Controls: moving a boundary by the excess of the run on its right fails from $\ell=3$ on; $1-t$ in place of $1-t^\rho$ fails from $\ell=4$ on; the formula of Theorem 6.1 is not the number of all start words from $\ell=4$ on.
- `check_one.py`: all start words of the lengths $2,\dots,8$ with $J_+,J_-\le8,8,12,6,4,3,2$. Theorem 7.1 for the words with at least four runs (137,620 words, 107,070 of them lose exactly one pair); the count by Lemma 7.2 and by Theorem 7.3 for all 494 final words, Corollary 7.4 for the 168 of them with $\rho=1$, and the first statement of Corollary 7.5 for the 226 with $\ell\le2\rho+3$: no exception. Controls: without $x_{i+1}\lt x_{i+2}$ the index is not unique; $x_{i+2}$ in place of $y$ gives wrong final words; $1-t^\rho$ in place of $1-t^{\rho+1}$ fails for some final words at each length from $4$ on; the sum in Corollary 7.5 is too small for final words with $\ell\ge2\rho+4$, at $\ell=6,7$ for all of them, and at $\ell=8$, where the range of $J_\pm$ is small, for 180 of 196.
- `check_algebra.py`: the formula for $B_k$ against its definition in 18 cases, with a control; the centred coordinates; the example in Corollary 7.5; and for $w$ with one minus sign and $\ell=4,5$ the sum in Corollary 7.5 agrees with Proposition 4.2, which is proved in another way.
- `check_order.py`: Theorem 8.1. All start words of the lengths $3,\dots,8$ with $J_+,J_-\le8,8,5,4,3,2$, together 188,760, with all orders of the reductions, and (2): no exception. Up to three pairs are lost here. Control: if $x_{i+1}\lt x_{i+2}$ is not demanded, 27,468 of the 112,394 words that lose runs have another result for some order.
- `check_order_random.py`: 105,502 random start words of the lengths $6,\dots,30$, one random order each, up to 11 pairs lost: no exception.

## 10 Relation to known results

Searched on 2026-12-25, 02:41–02:57 JST, by web search, arXiv and DataCite; the sources of the papers marked (r) were read in the relevant part. Of all other works that we name we read only titles and summaries.

- *Two-type TASEP.* O. Angel (r) describes the stationary measure of the TASEP with two types of particles on a cycle as the image of the uniform measure on pairs of sets under a collapsing procedure, in which each particle goes to the next free place. He shows that the number of the sets that collapse to a given state is a product over the segments between the empty places. For the TASEP with a single second-class particle on a ring, Woelki (r) quotes, from work of Derrida and others, that the weight for $N$ particles and $L-N$ holes is $\frac1{L+1}\binom{L+1}N\binom{L+1}{N+1}$. This is the number in Proposition 4.1 for a gap $g=L+1$, $J=N$. So the Narayana factors coincide with known TASEP weight sums at a fixed number of particles, and Angel proves a related factorization of collapse multiplicities over segments. We do not assert an equivalence of the dynamics or a bijection between these sets of preimages.
- *Parking functions.* Harris and Martínez (r) count weakly increasing parking functions with a fixed set of lucky cars by a product of Catalan numbers over the gaps. The model is different; the sum of the numbers in Proposition 4.1 over $J$ is such a product, too.
- *Rule 184 and ballistic annihilation.* Fukś and others count preimages of blocks under the rule 184 by lattice paths. These are automata with two states.
- We found neither the rule (1) with excess of both signs nor the formulas of Theorems 3.1, 6.1 and 7.3. We did not search for the reduction in Section 8 separately. The search was short, so this says little.

## 11 Provenance

The rule (1) came up in unpublished work on the subtraction games of AMR-2026-063; no result from there is used. The statements, proofs and programs are by Claude. The reports ANS-643 and ANS-644 by Codex are about two notes in English, ANS-645 is about this text. They are not blind reviews: the reviewer had the proofs.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| ANS-643 | the first note: time, excess of one sign, one minus sign, runs, no run vanishes | all five results proved; one correction needed, in the description of a program; one proposal on the comparison with the TASEP | Sections 2 to 6 and 10 |
| ANS-644 | the second note: exactly one pair is lost | all results proved; no correction needed; two proposals to make a step and a number explicit | Section 7 |
| ANS-645 | this text: Section 8, Corollary 6.2, and a comparison of Sections 3 to 7 with the notes | both proved; no substantive difference found in the comparison; no correction needed | Sections 3 to 8 |

The correction needed by ANS-643: a program promised a test of the counting in the proof of Theorem 3.1 that it did not make. The test is now in `check_basic.py`. The proposal on the TASEP is followed in Section 10. The encoding by the letters $a_n$ and the explanation why conversions stay inside of the gaps, in the proof of Proposition 4.1, also follow the report. The proposals of ANS-644 are the remark on $|\sigma|\lt\ell$ in the proof of Lemma 7.2 and the numbers of final words for each statement in Section 9.

The second note had a remark that for more than one lost pair the final word is not such a simple function of the $x_i$. This was wrong and is replaced by Theorem 8.1. It was not used in a proof.

**Independent computations of the reviewer.** According to the reports, separately written programs gave no exception for 138,582 start words (ANS-643) and for 346,764 start words up to the length $9$ (ANS-644), and the programs of the second note gave the same outputs again. For Section 8 and Corollary 6.2 a separately written program gave no exception for 92,228 start words up to the length $8$, with up to three lost pairs (ANS-645).

**What has not been reviewed:** the whole set of programs in its present form, which ANS-645 did not run (it inspected the new checks in `check_basic.py`); the record of the searches in Section 10; the changes made after ANS-645, which are only in the status, in the remarks on the number of all start words in the abstract and in Section 1, and in this section.

## References

- O. Angel, *The stationary measure of a 2-type totally asymmetric exclusion process*, arXiv:math/0501005.
- H. Fukś, *Exact results for deterministic cellular automata traffic models*, arXiv:comp-gas/9902001.
- P. E. Harris, L. Martínez, *Parking functions with a fixed set of lucky cars*, arXiv:2410.08057.
- M. Woelki, *The parallel TASEP, fixed particle number and weighted Motzkin paths*, arXiv:1311.2388.
- AMR-2026-063, *Subtraction games {a, b, c} with large c: when the least period is a greatest common divisor* (2026), [paper](../subtraction-games-large-third-move-gcd/paper.md).
