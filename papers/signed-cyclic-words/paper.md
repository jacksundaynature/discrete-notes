# Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words

2026-12-25 (version 3). Version 3 extends the Lean proof by Lemma 2.1 (b) (`lean/`, Section 11); the statements and proofs are unchanged. Version 2 added the number of all start words of every final word (Sections 9 and 10) and a Lean proof of Theorem 3.1 (`lean/`, Section 11). The statements in Sections 2 to 8 and their proofs are those of version 1.
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/signed-cyclic-words/).
> **Status.** AMR-2026-067. Written by an AI system (Anthropic Claude). Another AI system (OpenAI Codex) reviewed two notes from which this text is made (report ANS-643 for Sections 2 to 6, report ANS-644 for Section 7) and then, in this text, Section 8, Corollary 6.2 and the agreement of Sections 3 to 7 with the notes (report ANS-645). Sections 9 and 10 are made from two more notes (reports ANS-647 and ANS-650). The reports found all proofs correct, for two theorems of Section 9 after a clarification that is made here. See Section 14 for what has not been reviewed. Theorem 3.1 and Lemma 2.1 are also proved in Lean (part (b) of the lemma since version 3), see Section 11; nothing else is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed. The factors in Proposition 4.1 coincide with numbers known from another model, see Section 13.

## Abstract

Let $`u`$ be a cyclic word of $`\ell`$ odd integers. In one step all entries change at once by $`u_n\to u_n+\mathop{\mathrm{sgn}}\nolimits{}u_{n+1}-\mathop{\mathrm{sgn}}\nolimits{}u_n`$. The sum is constant. If its absolute value is less than $`\ell`$, then after finitely many steps all entries are $`\pm1`$ and both signs occur. We ask how long this takes and how many start words lead to a given final word. Let $`J_+`$ and $`J_-`$ be the sums of $`(|u_n|-1)/2`$ over the positive and over the negative entries. We prove the sharp bound $`\ell-2+\min(J_+,J_-)`$ for the time. We determine the number of start words if $`J_-=0`$ or $`J_+=0`$, and if the final word has only one minus sign or only one plus sign. In general the word is a cyclic sequence of runs of equal signs, and runs can vanish. We give the generating functions of the number of the start words in which no run vanishes and of those in which exactly one pair of runs is lost. Together they count all start words of a final word with $`\rho`$ runs of each sign if $`\ell\le2\rho+3`$. We also show that the final word is determined, for any number of vanishing runs, by the positions of the runs and the total of $`(|u_n|-1)/2`$ in each run. Finally, we give the generating function of the number of the start words that lose $`m`$ pairs of runs, as an explicit sum for every $`m`$, and for all $`m`$ together as the trace of a product of simple operators. This gives the number of all start words of every final word.

## 1 Results

Let $`\ell\ge2`$, and let $`u=(u_n)_{n\in\mathbb Z/\ell}`$ be a word of odd integers. In one step all entries change at once:

```math
u_n\ \to\ u_n+\mathop{\mathrm{sgn}}\nolimits{}u_{n+1}-\mathop{\mathrm{sgn}}\nolimits{}u_n .\qquad\text{(1)}
```

The entries remain odd, and $`\sigma=\sum u_n`$ does not change. **We always assume $`|\sigma|\lt\ell`$.** Then $`u`$ has both signs, because otherwise $`|\sigma|\ge\ell`$. We write $`u_n=s_n(1+2e_n)`$ with the *sign* $`s_n=\pm1`$ and the *excess* $`e_n\ge0`$. Let $`J_+`$ and $`J_-`$ be the sums of the $`e_n`$ over the places with $`s_n=+1`$ and with $`s_n=-1`$. After finitely many steps all excess is $`0`$ (Lemma 2.1). The *final word* $`w`$ is then a word of signs, taken in a moving frame, see Section 2. We ask for the number of start words with a given $`w`$, $`J_+`$ and $`J_-`$.

- *Time (Theorem 3.1).* The last change of excess is at a time $`\le\ell-2+\min(J_+,J_-)`$ if $`(J_+,J_-)\ne(0,0)`$. This is attained for each pair $`(J_+,J_-)\ne(0,0)`$ that occurs for the length $`\ell`$.
- *Excess of one sign (Proposition 4.1).* For $`J_-=0`$ the number is a coefficient of a product of Narayana polynomials over the gaps between the minus signs of $`w`$.
- *One minus sign (Proposition 4.2).* If $`w`$ has exactly one minus sign, the number for $`J_-=j`$, $`J_+=j+D`$ is $`\frac1{\ell-1}\binom{\ell-1}D\binom{\ell-1}{D+1}\binom{j+\ell-2}{\ell-2}`$.

Now let $`w`$ have $`P`$ plus and $`M`$ minus signs and $`\rho`$ cyclic runs of each sign, and let $`t=pq`$. A start word has at least $`\rho`$ runs of each sign.

- *No run vanishes (Theorem 6.1).* The generating function of the number of these start words is

```math
\frac{(1+p)^{P-\rho}(1+q)^{M-\rho}}{(1-t)^{\ell-2\rho}\,(1-t^{\rho})} .
```

- *Exactly one pair of runs is lost (Theorems 7.1 and 7.3).* We describe these start words and give the generating function. It is a polynomial with nonnegative coefficients divided by $`(1-t)^{\ell-2\rho-2}(1-t^\rho)^2(1-t^{\rho+1})`$.
- *Short words (Corollary 7.5).* For $`\ell\le2\rho+3`$ these two cases are all. For example, for $`w=--++`$ the number of all start words with $`J_+=J_-=j`$ is the coefficient of $`x^j`$ in $`(1+4x+x^2)/\big((1-x)^2(1-x^2)\big)`$: $`1,6,13,24,37,54,73,\dots`$
- *Any number of pairs (Theorem 8.1).* Let $`x_i`$ be the last place of the run $`i`$ of the start word plus the total excess of this run. The numbers $`x_i`$ and the signs of the runs determine the final word, by a simple reduction whose steps can be taken in any order.
- *All start words (Theorem 10.1, from Theorem 9.5).* Let the runs of $`w`$ have the lengths $`\kappa_1,\dots,\kappa_{2\rho}`$, and let $`\theta_k=p`$ for a run of plus signs and $`\theta_k=q`$ for a run of minus signs. On a module with the basis $`e_0,e_1,\dots`$ let $`Ae_n=e_{n+1}`$, $`Be_n=(1-t^n)e_{n-1}`$ and $`T_ke_n=\theta_k^ne_n`$. Then the generating function of the number of all start words of $`w`$ is

```math
\frac1{(1-t)^{\ell-2\rho}}\ \mathop{\mathrm{tr}}\nolimits\Big(T_{2\rho}\,(1+\theta_{2\rho}+A+\theta_{2\rho}B)^{\kappa_{2\rho}-1}\cdots T_1\,(1+\theta_1+A+\theta_1B)^{\kappa_1-1}\Big).
```

  With a factor $`u`$ at each $`B`$ the coefficient of $`u^m`$ counts the start words that lose $`m`$ pairs of runs. For each $`m`$ this is a rational function with a simple denominator (Corollary 10.2). Section 9 gives an explicit sum (Theorem 9.5), from which this follows. For example, for $`w=---+++`$ and $`J_+=J_-=0,1,2,\dots`$ it is $`1,22,104,307,710,\dots`$

Sections 6 and 7 are the cases $`m=0`$ and $`m=1`$ of Section 9. We keep them, because their proofs are shorter and Theorem 7.1 is more explicit.

## 2 Tokens

We number *tokens* by $`m\in\mathbb Z/\ell`$. At the time $`t`$ the token $`m`$ is at the place $`m-t`$ and carries the sign of the entry $`u_{m-t}`$ at the time $`t`$.

**Lemma 2.1.** *(a) When a token comes to a place $`n`$, its sign changes if and only if the place still has excess and has the opposite sign. Then the token takes the sign of the place, and the excess of the place falls by $`1`$. We call this a conversion. (b) There are finitely many conversions, exactly $`J_++J_-`$, and after the last one all entries are $`\pm1`$. The final word has both signs.*

*Proof.* (a) Let $`s=\mathop{\mathrm{sgn}}\nolimits{}u_n`$ and $`s'=\mathop{\mathrm{sgn}}\nolimits{}u_{n+1}`$. If $`|u_n|=1`$, the new entry is $`s'`$. If $`|u_n|\ge3`$ and $`s'=s`$, the entry does not change. If $`|u_n|\ge3`$ and $`s'=-s`$, it becomes $`u_n-2s`$, which has the sign $`s`$ and one unit of excess less.

(b) Each conversion uses one unit of excess, and excess never arises. Suppose that excess remains but no conversion takes place any more, and that a place $`n`$ of sign $`+1`$, say, has excess. All tokens pass $`n`$ without a conversion, so all are $`+`$. Then no place of sign $`-1`$ has excess, since it would convert the next token. So $`\sigma=\ell+2J`$ with the remaining excess $`J\gt0`$, against $`|\sigma|\lt\ell`$. So all excess is used. In the end $`|\sigma|\lt\ell`$ gives both signs. $`\square`$

Both parts of Lemma 2.1 are also proved in Lean, part (b) since version 3 (Section 11). The Lean proof has not been reviewed.

By the *final word* $`w`$ we mean the word of the final signs of the tokens $`0,\dots,\ell-1`$. It is a rotation of the entries at the end.

## 3 Time

**Theorem 3.1.** *Let $`T`$ be the time of the last conversion, and $`(J_+,J_-)\ne(0,0)`$. Then $`T\le\ell-2+\min(J_+,J_-)`$. For each pair $`(J_+,J_-)\ne(0,0)`$ that occurs for the length $`\ell`$ there is a word with equality.*

*Proof.* We may assume $`T\ge\ell-1`$, and that the last conversion is by a place $`n`$ of sign $`+1`$. So $`n`$ has excess before the time $`T`$, and each token that is at $`n`$ at a time $`\le T`$ leaves it as $`+`$. By Lemma 2.1 there is a token $`x`$ whose final sign is $`-`$. Exactly one time $`s`$ with $`T-\ell+1\le s\le T`$ has $`x`$ at the place $`n`$, and $`s\ge0`$. After the time $`T`$ no sign changes, and the token at $`n`$ at the time $`T`$ is $`+`$ then. So $`s\lt T`$. As $`x`$ leaves $`n`$ as $`+`$ and is $`-`$ at the time $`T`$, it is converted at a time $`s+\delta\le T`$ by a place $`k=n-\delta`$ of sign $`-1`$, with $`1\le\delta\le\ell-1`$.

*$`J_-\ge T-\ell+2`$.* Let $`0\le s'\le s`$. The token that is at $`n`$ at the time $`s'`$ leaves it as $`+`$. At the time $`s'+\delta\le s+\delta`$ it comes to $`k`$, which has excess before this moment. So then it is $`-`$, and it was converted to $`-`$ at a time $`s'+i`$ with $`1\le i\le\delta`$, at the place $`n-i`$. As $`i\lt\ell`$, this place and this time determine $`s'`$. So these are $`s+1`$ different conversions to $`-`$, and $`J_-\ge s+1\ge T-\ell+2`$.

*$`J_+\ge T-\ell+2`$.* Let $`0\le r\le T-\ell+\delta`$. As $`r\lt s+\delta`$, the place $`k`$ has excess at the time $`r`$, and the token there leaves it as $`-`$. At the time $`r+\ell-\delta\le T`$ it comes to $`n`$, which has excess before. So it is converted to $`+`$ at a time $`r+i`$ with $`1\le i\le\ell-\delta`$ at the place $`k-i`$. These are $`T-\ell+\delta+1\ge T-\ell+2`$ different conversions to $`+`$.

*Equality.* By symmetry let $`j=J_-\le J_+`$. If the pair occurs with $`m`$ minus signs in the start word, then $`\sigma=\ell-2m+2(J_+-J_-)\lt\ell`$ gives $`c:=J_+-J_-\lt m\le\ell-1`$. Let $`u`$ have the entry $`1+2(j+c)`$ at the place $`1`$ and $`-1-2j`$ at the place $`0`$, and let $`c`$ of the places $`2,\dots,\ell-1`$ have the entry $`-1`$ and the others $`+1`$; for $`j=0`$ we have $`c\ge1`$, and let $`\ell-1`$ be one of these places. Then $`\sigma=\ell-2`$. As long as the place $`1`$ has excess, all tokens leave it as $`+`$. So the place $`0`$ converts at the times $`1,\dots,j`$, and the tokens that are there at the times $`0,\dots,j`$ leave it as $`-`$. The place $`1`$ meets the $`c`$ minus signs of the places $`2,\dots,\ell-1`$ at times $`\le\ell-2`$, and at the times $`\ell-1,\dots,\ell-2+j`$ the tokens that were at $`0`$ at the times $`0,\dots,j-1`$. These are $`c+j`$ minus signs, as many as its excess. So the last conversion is at the time $`\ell-2+j`$. $`\square`$

## 4 Excess of one sign, and one minus sign

For $`g\ge1`$ let $`N_g(p)=\sum_{J=0}^{g-1}\frac1g\binom gJ\binom g{J+1}p^J`$ (Narayana polynomial), and $`N_0=1`$.

**Proposition 4.1.** *Let $`g_1,\dots,g_\mu`$ be the numbers of places between the cyclically successive minus signs of $`w`$. The number of start words with $`J_-=0`$, $`J_+=J`$ and the final word $`w`$ is the coefficient of $`p^J`$ in $`\prod_iN_{g_i}(p)`$. The same holds with the signs exchanged.*

*Proof.* There are only conversions to $`+`$. We encode a start word by the letters $`a_n=e_n`$ at the $`+`$ places and $`a_n=-1`$ at the $`-`$ places. We claim: *the final word is $`w`$ if and only if $`a_n=-1`$ at each minus sign of $`w`$, and in each gap the partial sums of the letters, from the left to the right, are $`\ge0`$, with the total $`0`$.*

Let the final word be $`w`$. The tokens of the minus signs of $`w`$ are $`-`$ from the start and are never converted. Let $`n`$ be a $`+`$ place in the gap between two successive ones, $`a\lt n\lt b`$. The token $`b`$ passes $`n`$ and is not converted. So $`n`$ has used all its excess before, on tokens that started between $`n`$ and $`b`$. So all conversions take place inside of the gaps, each unit of excess is used on a token that started on its right in the same gap, and all letters $`-1`$ in the gaps are converted. So in each gap the letters $`-1`$ are matched with the units of excess, each with a unit on its left. This is the condition.

Let the condition hold. For a place $`n`$ with $`e_n\gt0`$ in a gap let $`q`$ be the first place such that the letters from $`n`$ to $`q`$ have the sum $`0`$. It exists and lies in the gap, because the sum of the letters before $`n`$ is $`\ge0`$, the total is $`0`$, and partial sums fall in steps of $`1`$. By induction on $`q-n`$ we show that $`n`$ uses all its excess on tokens that started in $`(n,q]`$. For $`n'\in(n,q]`$ with excess the corresponding $`q'`$ satisfies $`q'\le q`$, since the sum from $`n`$ to $`n'-1`$ is positive. So these places convert as many tokens of $`(n,q]`$ as the sum of their excess, before these tokens come to $`n`$. There remain $`e_n`$ minus signs from $`(n,q]`$, which come to $`n`$ before all other tokens. So all excess is used inside its gap, all letters $`-1`$ in the gaps are converted, and the minus signs of $`w`$ are not.

*Counting.* Consider the words of length $`g\ge1`$ with $`J`$ letters $`-1`$ and $`g-J`$ letters $`\ge0`$, with partial sums $`\ge0`$ and total $`0`$. If we add a letter $`-1`$ at the end, we get exactly those words of length $`g+1`$ with total $`-1`$, whose proper partial sums are $`\ge0`$. By the cycle lemma exactly one of the $`g+1`$ rotations of a word with letters $`\ge-1`$ and total $`-1`$ has this property, and the rotations are different. So the number is

```math
\frac1{g+1}\binom{g+1}{J+1}\binom{g-1}{J}=\frac1g\binom gJ\binom g{J+1}.\qquad\square
```

**Proposition 4.2.** *Let $`w`$ have exactly one minus sign. For $`0\le D\le\ell-2`$ and $`j\ge0`$ the number of start words with $`J_-=j`$, $`J_+=j+D`$ and the final word $`w`$ is*

```math
\frac1{\ell-1}\binom{\ell-1}{D}\binom{\ell-1}{D+1}\binom{j+\ell-2}{\ell-2},
```

*and for other pairs $`(J_+,J_-)`$ it is $`0`$.*

*Proof.* We have $`\sigma=\ell-2`$. A start word with $`m`$ minus signs has $`\ell-2=\ell-2m+2(J_+-J_-)`$, so $`m=D+1`$, and $`1\le m\le\ell-1`$. Each word with this $`m`$, $`J_-=j`$ and $`J_+=j+D`$ has a final word with exactly one minus sign. The rule commutes with rotations, so each of the $`\ell`$ possible final words has the same number of start words. So the number is

```math
\frac1\ell\binom\ell{D+1}\binom{j+D+\ell-D-2}{\ell-D-2}\binom{j+D}{D},
```

where the binomials after the first one count the distributions of $`J_+`$ on $`\ell-D-1`$ places and of $`J_-`$ on $`D+1`$ places. The product of the last two is $`\binom{\ell-2}D\binom{j+\ell-2}{\ell-2}`$, and $`\frac1\ell\binom\ell{D+1}\binom{\ell-2}D=\frac1{\ell-1}\binom{\ell-1}D\binom{\ell-1}{D+1}`$. $`\square`$

## 5 Runs of signs

The signs of the places form cyclic *runs*, alternately of $`+`$ and $`-`$. We number the runs from the left to the right by $`i\in\mathbb Z/K`$, $`K`$ even. Let the last place of the run $`i`$ be $`n_i`$ at the time $`t`$, and let $`\beta_i=n_i+t`$ be the token on it. Let $`E_i`$ be the total excess of the places of the run $`i`$, and

```math
x_i=\beta_i+E_i .
```

We lift all this to $`i\in\mathbb Z`$, such that the $`\beta_i`$ are integers that increase strictly, with $`\beta_{i+K}=\beta_i+\ell`$ and $`x_{i+K}=x_i+\ell`$.

**Theorem 5.1.** *(a) The number of runs never grows. As long as no run vanishes, all $`x_i`$ are constant. (b) No run ever vanishes if and only if at the start $`x_i\lt x_{i+1}`$ for all $`i`$. In this case the runs of the final word end at the tokens $`x_i`$: the end of each run is moved to the right by the excess of the run.*

*Proof.* Consider one step and the boundary between $`n=n_i`$ and $`n+1`$. If the place $`n`$ has excess, it keeps its sign and loses one unit. So the boundary stays between $`n`$ and $`n+1`$, $`\beta_i`$ grows by $`1`$ and $`E_i`$ falls by $`1`$. If the place $`n`$ has no excess, it takes the sign of $`n+1`$. So the boundary moves one place to the left, and $`\beta_i`$ does not change. All other places keep sign and excess. So a place changes its sign only if it has no excess, and $`E_i`$ changes only as described. In both cases $`x_i`$ is constant. The boundaries do not overtake each other, because each run has at least one place and each boundary moves by at most one place. Two successive boundaries $`i,i+1`$ can coincide after the step. Then the run $`i+1`$ has no place and $`E_{i+1}=0`$; it has *vanished*, and its two neighbours are one run. New runs do not arise. This proves (a).

(b) Suppose $`x_i\lt x_{i+1}`$ for all $`i`$ at the start, and consider the first step after which a run $`i+1`$ has vanished. Until then the $`x`$ are constant, and after the step $`\beta_i=\beta_{i+1}`$, $`E_{i+1}=0`$, so $`x_i\ge\beta_i=\beta_{i+1}=x_{i+1}`$, a contradiction. Conversely, if no run ever vanishes, the $`x_i`$ are constant, and in the end all $`E_i`$ are $`0`$. So $`x_i`$ is the final $`\beta_i`$, and these increase strictly. $`\square`$

## 6 Start words in which no run vanishes

**Theorem 6.1.** *Let $`w`$ have $`P`$ plus signs and $`M`$ minus signs, and $`\rho\ge1`$ runs of each sign. Let $`f(J_+,J_-)`$ be the number of the start words with the final word $`w`$, the excess $`J_+,J_-`$, and also $`\rho`$ runs of each sign. Then, with $`t=pq`$,*

```math
\sum_{J_+,J_-\ge0}f(J_+,J_-)\,p^{J_+}q^{J_-}=\frac{(1+p)^{P-\rho}(1+q)^{M-\rho}}{(1-t)^{\ell-2\rho}\,(1-t^{\rho})}.
```

*Proof.* Let the runs of $`w`$ have the lengths $`\kappa_i`$ and end at the tokens $`\xi_i`$, $`i\in\mathbb Z/2\rho`$. By Theorem 5.1 the start words in question correspond to the following data: numbers $`E_i\ge0`$ such that the runs that end at $`\xi_i-E_i`$ have lengths

```math
L_i=\kappa_i-E_i+E_{i-1}\ge1,
```

and for each $`i`$ a distribution of $`E_i`$ on the $`L_i`$ places of the run $`i`$. Indeed, the start word determines the $`E_i`$, and conversely such data give a word with $`x_i=\xi_i`$; its sum is that of $`w`$, so $`|\sigma|\lt\ell`$. The number of the distributions is $`\binom{E_i+L_i-1}{E_i}=\binom{\kappa_i-1+E_{i-1}}{E_i}`$, and this binomial is $`0`$ if $`L_i\lt1`$. Let $`\theta_i=p`$ for a run of $`+`$ and $`\theta_i=q`$ for a run of $`-`$. So the generating function is

```math
\sum_{(E_i)}\ \prod_{i\in\mathbb Z/2\rho}\binom{\kappa_i-1+E_{i-1}}{E_i}\theta_i^{E_i}=\mathop{\mathrm{tr}}\nolimits(A_{2\rho}\cdots A_1),\qquad A_i:\ z^e\mapsto(1+\theta_iz)^{\kappa_i-1+e},
```

where the $`A_i`$ are linear operators on the polynomials in $`z`$ over $`\mathbb Z[[p,q]]`$. That is, $`(A_ih)(z)=(1+\theta_iz)^{\kappa_i-1}h(1+\theta_iz)`$.

The product $`A`$ has the form $`(Ah)(z)=G(z)\,h(\psi(z))`$, with a polynomial $`G`$ and $`\psi(z)=\alpha+\omega z`$, $`\omega=t^\rho`$. Let $`z_0=\alpha/(1-\omega)`$ be the fixed point of $`\psi`$. The trace makes sense: modulo $`(p,q)^R`$ the image of $`A`$ is contained in the polynomials of degree less than $`R`$, because the last operator gives $`z^{e}`$ with the factor $`\theta_{2\rho}^{e}`$. This module is free of finite rank over $`\mathbb Z[[p,q]]/(p,q)^R`$, and it is preserved by the translation $`z\mapsto z+z_0`$. So we can compute the trace after this translation. Then $`A`$ becomes $`h\mapsto G(z+z_0)h(\omega z)`$. This is triangular with the diagonal entries $`G(z_0)\omega^e`$. So

```math
\mathop{\mathrm{tr}}\nolimits{}A=\frac{G(z_0)}{1-t^\rho}.
```

To find $`G(z_0)`$, we follow the fixed point through the factors. Let $`z_{2\rho}=z_0`$ and $`z_{i-1}=1+\theta_iz_i`$. Then $`G(z_0)=\prod_iz_{i-1}^{\kappa_i-1}`$. The numbers $`z_i`$ are the unique solution of the cyclic system, so $`z_{i+2}=z_i`$, and $`z_{i-1}=1+\theta_i(1+\theta_{i+1}z_{i-1})`$ gives $`z_{i-1}=(1+\theta_i)/(1-t)`$. The exponents $`\kappa_i-1`$ have the sum $`P-\rho`$ over the runs of $`+`$ and $`M-\rho`$ over the runs of $`-`$. $`\square`$

**Corollary 6.2.** *A start word of $`w`$ has at least $`\rho`$ plus signs and at least $`\rho`$ minus signs. If it has exactly $`\rho`$ plus signs, then no run vanishes, and $`J_+-J_-=P-\rho`$. The number of these start words with $`J_-=j`$ is the coefficient of $`x^j`$ in $`1/\big((1-x)^{\ell-2\rho}(1-x^\rho)\big)`$.*

*Proof.* By Theorem 5.1(a) the start word has at least $`\rho`$ runs of each sign. With exactly $`\rho`$ plus signs it has exactly $`\rho`$ runs of each sign. From $`\sigma=P-M=\rho-(\ell-\rho)+2(J_+-J_-)`$ we get $`J_+-J_-=P-\rho`$. Conversely, a start word counted in Theorem 6.1 with $`J_+-J_-=P-\rho`$ has $`\rho`$ plus signs, for the same reason. So we need the terms $`p^{j+P-\rho}q^j`$ in Theorem 6.1. The power of $`p`$ exceeds that of $`q`$ by the greatest possible number, so only $`p^{P-\rho}`$ from the first factor and $`1`$ from the second one contribute. $`\square`$

## 7 Start words that lose exactly one pair of runs

The start word *loses exactly one pair* if it has $`K=2\rho+2`$ runs and the final word has $`2\rho`$ runs. Then $`\rho\ge1`$ and $`K\ge4`$. For $`i\in\mathbb Z`$ let (R $`i`$) be the condition

```math
x_i\ge x_{i+1},\qquad x_{i+1}\lt x_{i+2},\qquad y\lt x_{i+3}\lt x_{i+4}\lt\dots\lt x_{i+K-1}\lt y+\ell,\qquad\text{where } y:=x_i-x_{i+1}+x_{i+2}.
```

**Theorem 7.1.** *Let $`K\ge4`$. The start word loses exactly one pair if and only if (R $`i`$) holds for some $`i`$. This $`i`$ is unique modulo $`K`$. The runs of the final word end at the tokens $`y,x_{i+3},\dots,x_{i+K-1}`$, and the run that ends at $`y`$ has the sign of the runs $`i`$ and $`i+2`$.*

*Proof.* (1) *Two neighbouring runs never vanish in the same step.* Before the step $`\beta_{j+2}-\beta_j\ge2`$, and in the step each $`\beta`$ is constant or grows by $`1`$. So after the step not all of $`\beta_j,\beta_{j+1},\beta_{j+2}`$ are equal.

(2) *The merged run.* Consider the first step in which runs vanish, and let the run $`j+1`$ be one of them. Until then the $`x`$ are constant. After the step $`\beta_j=\beta_{j+1}`$ and $`E_{j+1}=0`$. So

```math
x_{j+1}=\beta_{j+1}=\beta_j\le x_j,\qquad x_{j+1}=\beta_{j+1}\lt\beta_{j+2}\le x_{j+2},
```

where the strict inequality holds by (1). The runs $`j`$ and $`j+2`$ are now one run. If no other run has vanished, it ends at $`\beta_{j+2}`$ and has the excess $`E_j+E_{j+2}`$. So its new value is $`\beta_{j+2}+E_{j+2}+E_j=x_{j+2}+x_j-\beta_j=x_j-x_{j+1}+x_{j+2}`$.

(3) *Necessity.* If exactly one pair is lost, then in the first step with a loss exactly one run $`i+1`$ vanishes. By (2) we have $`x_i\ge x_{i+1}\lt x_{i+2}`$, and the new values are $`y,x_{i+3},\dots,x_{i+K-1}`$. After this no run vanishes, so by Theorem 5.1(b) the new values increase strictly in the cyclic sense. This is (R $`i`$), and Theorem 5.1(b) gives the final word.

(4) *Sufficiency and uniqueness.* Let (R $`i`$) hold. Then $`x_{i+2}\le y\lt x_{i+3}`$. So modulo $`K`$ the inequality $`x_j\ge x_{j+1}`$ holds for $`j=i`$, possibly for $`j=i-1`$, and for no other $`j`$. By Theorem 5.1(b) some run vanishes. By (2) the runs that vanish in the first step with a loss are among $`i+1`$ and $`i`$. If the run $`i`$ vanishes, then (2) with $`j=i-1`$ gives $`x_i\lt x_{i+1}`$, against (R $`i`$). So exactly the run $`i+1`$ vanishes. By (2) and (R $`i`$) the new values increase strictly, and by Theorem 5.1(b) no further run vanishes. So exactly one pair is lost. The index $`i`$ is determined, because $`i+1`$ is the run that vanishes first. $`\square`$

Let $`w`$ have $`2\rho`$ runs with the ends $`\xi_k`$ and the lengths $`\kappa_k=\xi_k-\xi_{k-1}`$, $`k\in\mathbb Z/2\rho`$. Let $`\theta_k=p`$ if the run $`k`$ is positive and $`\theta_k=q`$ if it is negative, $`t=pq`$ and $`\bar\theta_k=t/\theta_k`$.

**Lemma 7.2.** *The start words that lose exactly one pair and have the final word $`w`$ correspond one-to-one to the following data: an index $`k\in\mathbb Z/2\rho`$; integers $`a\ge0`$, $`c\ge1`$; numbers $`E_A,E_B,E_C\ge0`$ and $`E_j\ge0`$ for $`j\ne k`$, such that*

```math
L_A=\kappa_k-c-E_A+E_{k-1},\quad L_B=E_A-a-E_B,\quad L_C=c-E_C+E_B,\quad L_j=\kappa_j-E_j+E_{j-1}\ (j\ne k)
```

*are all $`\ge1`$, where in $`L_{k+1}`$ the number $`E_k`$ stands for $`E_C+a`$; and a distribution of each $`E`$ on the $`L`$ places of its run.*

*Proof.* Given a start word, let $`i`$ be as in Theorem 7.1, let $`k`$ be the run of $`w`$ with $`\xi_k=y`$, and let $`A,B,C`$ be the runs $`i,i+1,i+2`$. Put $`a=x_A-x_B\ge0`$ and $`c=x_C-x_B\ge1`$. Then

```math
x_A=\xi_k-c,\qquad x_B=\xi_k-a-c,\qquad x_C=\xi_k-a,
```

and the other $`x`$ are the $`\xi_j`$, $`j\ne k`$, in their order. The run ends are $`\beta=x-E`$, and the differences of successive ends are the lengths above. Conversely, such data give a word with these $`x`$, and the signs are determined by $`w`$. By the formulas for the lengths its sum is the sum of the entries of $`w`$, so $`|\sigma|\lt\ell`$. It satisfies (R $`i`$) because $`a\ge0`$, $`c\ge1`$ and the $`\xi_j`$ increase strictly. By Theorem 7.1 it loses exactly one pair, has the final word $`w`$, and gives back the data. $`\square`$

Let $`z_{j-1}^*=(1+\theta_j)/(1-t)`$ for $`j\in\mathbb Z/2\rho`$. Then $`z^*_{j-1}=1+\theta_jz^*_j`$, as in Section 6. For $`k\in\mathbb Z/2\rho`$ let

```math
H_k(\eta)=\prod_{m=0}^{2\rho-1}\big(z^*_{k-1-m}+\delta_{k,m}\,\eta\big)^{\kappa_{k-m}-1},\qquad \delta_{k,m}=\theta_{k-1}\theta_{k-2}\cdots\theta_{k-m},\quad\delta_{k,0}=1,
```

and let $`[\eta^2]H_k(\eta)`$ be the coefficient of $`\eta^2`$.

**Theorem 7.3.** *Let $`g(J_+,J_-)`$ be the number of the start words that lose exactly one pair and have the final word $`w`$ and the excess $`J_+,J_-`$. Then*

```math
\sum_{J_+,J_-\ge0}g(J_+,J_-)\,p^{J_+}q^{J_-}=\frac{1}{(1-t^{\rho})^2(1-t^{\rho+1})}\sum_{k\in\mathbb Z/2\rho}\theta_k\,[\eta^2]H_k(\eta).
```

*Since $`\sum_k(\kappa_k-1)=\ell-2\rho`$, this is a polynomial in $`p,q`$ with nonnegative coefficients divided by $`(1-t)^{\ell-2\rho-2}(1-t^\rho)^2(1-t^{\rho+1})`$; it is $`0`$ if $`\ell\lt2\rho+2`$.*

*Proof.* We count the data of Lemma 7.2 for a fixed $`k`$ and write $`\omega=t^\rho`$, $`\theta=\theta_k`$, $`\bar\theta=\bar\theta_k`$, $`\kappa=\kappa_k`$.

*Operators.* A number $`E`$ can be distributed on $`L\ge1`$ places in $`\binom{E+L-1}{E}`$ ways, and this binomial is $`0`$ if $`L\lt1`$ and $`E+L-1\ge0`$. As in Section 6, the runs $`j\ne k`$ give the operators $`(A_jh)(z)=(1+\theta_jz)^{\kappa_j-1}h(1+\theta_jz)`$, where $`z^e`$ stands for $`e=E_{j-1}`$. The runs $`A,B,C`$ together give the operator $`B_k`$ with, for $`n=\kappa-1+e`$,

```math
B_kz^e=\sum_{c=1}^{n}\sum_{E_A}\binom{n-c}{E_A}\theta^{E_A}\sum_{a=0}^{E_A-1}\sum_{E_B}\binom{E_A-a-1}{E_B}\bar\theta^{E_B}\sum_{E_C}\binom{c-1+E_B}{E_C}\theta^{E_C}z^{E_C+a}.
```

(The bounds $`c\le n`$ and $`a\lt E_A`$ follow from $`L_A\ge1`$ and $`L_B\ge1`$.) The generating function for $`k`$ is the trace of $`A_{k-1}\cdots A_{k+1}B_k`$. As in Section 6 the trace makes sense modulo $`(p,q)^R`$ for each $`R`$: the last operator $`A_{k-1}`$ gives $`z^{e}`$ with the factor $`\theta_{k-1}^{e}`$, so the image lies in the polynomials of degree $`\lt R`$.

*The operator $`B_k`$.* Let $`v=1+\theta z`$, $`X=1+\bar\theta v`$, $`U=1+\theta X`$. The sum over $`E_C`$ is $`v^{c-1+E_B}`$, then the sum over $`E_B`$ gives $`v^{c-1}X^{E_A-a-1}`$, the sum over $`a`$ gives $`v^{c-1}(X^{E_A}-z^{E_A})/(X-z)`$, and the sum over $`E_A`$ gives $`v^{c-1}(U^{n-c}-v^{n-c})/(X-z)`$. Since $`U-v=\theta(X-z)`$, the sum over $`c`$ is

```math
B_kz^e=\frac{\theta}{U-v}\Big(\frac{U^n-v^n}{U-v}-nv^{n-1}\Big)=\theta\,F[U,v,v],\qquad F(y)=y^{\kappa-1}\,y^e,
```

with the divided difference $`F[U,v,v]=\big(F(U)-F(v)-(U-v)F'(v)\big)/(U-v)^2`$, which is a polynomial in $`U`$ and $`v`$. By linearity $`B_kh=\theta F[U,v,v]`$ with $`F(y)=y^{\kappa-1}h(y)`$ for each polynomial $`h`$.

*Centred coordinates.* The product $`A_{k-1}\cdots A_{k+1}`$ multiplies by $`\prod_{j\ne k}z_{j-1}^{\kappa_j-1}`$ and evaluates at $`z_k`$, where $`z_{k-1}=z`$ is the variable and $`z_{j-1}=1+\theta_jz_j`$ for $`j=k-1,k-2,\dots,k+1`$. Let $`z=z_{k-1}^*+\eta`$. Then $`z_{k-1-m}=z^*_{k-1-m}+\delta_{k,m}\eta`$ for $`0\le m\le2\rho-1`$. For $`m=2\rho-1`$ this is $`z_k=z_k^*+(\omega/\theta)\eta`$. At this value of the argument

```math
v=1+\theta z_k=z_{k-1}^*+\omega\eta,\qquad U=1+\theta(1+\bar\theta v)=z_{k-1}^*+t\omega\eta,
```

because $`z^*_{k-1}=1+\theta(1+\bar\theta z^*_{k-1})`$.

*The trace.* The translation by $`z^*_{k-1}`$ preserves the polynomials of degree $`\lt R`$. So we compute the trace in the basis $`h=\eta^r`$, where $`h`$ is written as a polynomial in the deviation $`\eta`$ from $`z_{k-1}^*`$. Write

```math
(z_{k-1}^*+\eta)^{\kappa-1}=\sum_jc_j\eta^j,\qquad \prod_{j\ne k}z_{j-1}^{\kappa_j-1}=\sum_ig_i\eta^i .
```

The divided difference of $`\eta^s`$ at the points $`t\omega\eta,\omega\eta,\omega\eta`$ is $`(\omega\eta)^{s-2}h_{s-2}(t,1,1)`$, where $`h_m`$ is the complete homogeneous symmetric polynomial, and $`h_m=0`$ for $`m\lt0`$. So $`\eta^r`$ is mapped to

```math
\theta\sum_{i,j}g_ic_j\,\eta^i(\omega\eta)^{r+j-2}h_{r+j-2}(t,1,1),
```

and the coefficient of $`\eta^r`$ is the part with $`i+j=2`$. The trace is

```math
\theta\sum_{i+j=2}g_ic_j\sum_{r\ge0}\omega^{r+j-2}h_{r+j-2}(t,1,1)=\theta\sum_{i+j=2}g_ic_j\cdot\frac1{(1-t\omega)(1-\omega)^2},
```

since $`j\le2`$, so that $`r+j-2`$ takes each value $`\ge0`$ once. Finally $`\sum_{i+j=2}g_ic_j=[\eta^2]H_k(\eta)`$. The sum over $`k`$ gives the theorem. $`\square`$

**Corollary 7.4.** *Let $`w`$ have one run of $`P`$ plus signs and one run of $`M`$ minus signs, $`\ell=P+M`$. Then the generating function in Theorem 7.3 is $`S/\big((1-t)^{\ell-2}(1-t^2)\big)`$ with*

```math
\begin{aligned}S={}&\tbinom{P-1}2\,p(1+t)(1+p)^{P-3}(1+q)^{M-1}+2(P-1)(M-1)\,t\,(1+p)^{P-2}(1+q)^{M-2}\\&+\tbinom{M-1}2\,q(1+t)(1+p)^{P-1}(1+q)^{M-3},\end{aligned}
```

*where terms with the coefficient $`0`$ are omitted.*

*Proof.* For the run of plus signs $`H=\big(\frac{1+p}{1-t}+\eta\big)^{P-1}\big(\frac{1+q}{1-t}+q\eta\big)^{M-1}`$, and for the run of minus signs the same with the roles exchanged. In $`p[\eta^2]H`$ the three terms have the factors $`p`$, $`pq`$, $`pq^2`$, in the other one $`qp^2`$, $`qp`$, $`q`$. Each term has $`\ell-4`$ factors $`1/(1-t)`$, and with $`\rho=1`$ the denominator of Theorem 7.3 is $`(1-t)^2(1-t^2)`$. $`\square`$

**Corollary 7.5.** *Let the final word $`w`$ have $`\rho`$ runs of each sign, and $`\ell\le2\rho+3`$. Then the generating function of the number of all start words of $`w`$ is the sum of those in Theorems 6.1 and 7.3. In particular, for $`w=--++`$ it is*

```math
\frac{(1+p)(1+q)(1+t)+2t}{(1-t)^2(1-t^2)},
```

*and the number of the start words with $`J_+=J_-=j`$ is the coefficient of $`x^j`$ in $`(1+4x+x^2)/\big((1-x)^2(1-x^2)\big)`$.*

*Proof.* A start word that loses two or more pairs has at least $`\rho+2`$ runs of each sign, so $`\ell\ge2\rho+4`$. For $`w=--++`$ we have $`P=M=2`$, $`\rho=1`$. Theorem 6.1 gives $`(1+p)(1+q)/(1-t)^3`$, and Corollary 7.4 gives $`2t/((1-t)^2(1-t^2))`$. The terms with equal powers of $`p`$ and $`q`$ in the numerator are $`(1+t)(1+t)+2t=1+4t+t^2`$. $`\square`$

## 8 Any number of vanishing runs

We consider integers $`x_i`$, $`i\in\mathbb Z`$, with $`x_{i+K}=x_i+\ell`$, where $`K\ge2`$ is even. We call the sequence *admissible* if

```math
0\lt S\lt\ell,\qquad S:=\sum_{i\text{ even},\ 0\le i\lt K}(x_i-x_{i-1}).\qquad\text{(2)}
```

For $`K\ge4`$ a *reduction at $`i`$&#8203;* is possible if $`x_i\ge x_{i+1}\lt x_{i+2}`$. It deletes the places $`i,i+1`$ (modulo $`K`$) and replaces $`x_{i+2}`$ by $`x_i-x_{i+1}+x_{i+2}`$, which keeps the place $`i+2`$. So $`K`$ falls by $`2`$.

**Theorem 8.1.** *Take the $`x_i`$ of a start word as in Section 5, with the runs of $`+`$ at the even $`i`$. The sequence is admissible. If we apply reductions, in any order, until none is possible, we always get the same strictly increasing sequence with the same places. Its values are the ends of the runs of the final word, and the places give their signs. In particular, the final word is determined by the $`x_i`$.*

*Proof.* *(1) Admissible.* Let the run $`i`$ have the length $`L_i=\beta_i-\beta_{i-1}`$. Then $`x_i-x_{i-1}=L_i+E_i-E_{i-1}`$. So $`S`$ is the number of plus signs plus $`J_+-J_-`$, and $`\sigma=2S-\ell`$. So (2) is the same as $`|\sigma|\lt\ell`$.

*(2) A reduction preserves $`S`$.* Consider $`K`$ successive places $`i,\dots,i+K-1`$, where $`i`$ is the place of the reduction, and let $`a=x_i-x_{i+1}+x_{i+2}-\dots-x_{i+K-1}`$. Then $`S=\ell+a`$ if $`i`$ is even, since $`x_{i-1}=x_{i+K-1}-\ell`$, and $`S=-a`$ if $`i`$ is odd. The reduction does not change $`a`$, and the new sequence of places begins with $`i+2`$, which has the same parity.

*(3) The end.* If $`x_j\ge x_{j+1}`$ for some $`j`$, then not for all $`j`$, since $`x_{j+K}\gt x_j`$. So there is an $`i`$ with $`x_i\ge x_{i+1}\lt x_{i+2}`$. So for $`K\ge4`$ no reduction is possible if and only if the sequence increases strictly. For $`K=2`$ we have $`S=x_0-x_{-1}`$, and (2) says $`x_{-1}\lt x_0\lt x_1`$, so an admissible sequence with $`K=2`$ increases strictly.

*(4) The order does not matter.* We use induction on $`K`$. For $`K=2`$ there is nothing to show. Let reductions at $`i`$ and at $`j\not\equiv i`$ be possible. We show that after each of them one more reduction leads to the same sequence, with the same places. Then, by induction, both lead to the same end. We have $`j\not\equiv i\pm1`$, because $`x_{i+1}\lt x_{i+2}`$ and $`x_{j+1}\lt x_{j+2}`$. If $`K=4`$, then $`j\equiv i+2`$, and $`(x_{i+1}-x_i)+(x_{i+3}-x_{i+2})\le0`$. This sum is $`S`$ if $`i`$ is odd and $`\ell-S`$ if $`i`$ is even, against (2). So $`K\ge6`$.

Let $`j\equiv i+2`$, and lift $`j`$ to $`i+2`$. The five places $`i,\dots,i+4`$ are different modulo $`K`$. After the reduction at $`i`$ the place $`i+2`$ has the value $`x_i-x_{i+1}+x_{i+2}\ge x_{i+2}\ge x_{i+3}\lt x_{i+4}`$, so the reduction at $`i+2`$ is possible. After the reduction at $`i+2`$ the place $`i+4`$ has the value $`x_{i+2}-x_{i+3}+x_{i+4}\gt x_{i+2}\gt x_{i+1}`$, and $`x_i\ge x_{i+1}`$, so the reduction at $`i`$ is possible. In both cases there remains the place $`i+4`$ with the value $`x_i-x_{i+1}+x_{i+2}-x_{i+3}+x_{i+4}`$. The case $`i\equiv j+2`$ is the same. In all other cases $`\lbrace i,i+1,i+2\rbrace`$ and $`\lbrace j,j+1,j+2\rbrace`$ are disjoint modulo $`K`$, and the two reductions do not influence each other.

*(5) The rule (1) performs reductions.* Consider a step of the rule in which runs vanish. By (1) in the proof of Theorem 7.1 no two neighbouring runs vanish. Not every second run vanishes, because both signs remain. So the vanishing runs form chains $`i+1,i+3,\dots,i+2m-1`$ with $`m\ge1`$, such that the runs $`i-1`$ and $`i+2m+1`$ do not vanish. The runs $`i,i+2,\dots,i+2m`$ become one run. For $`0\le s\lt m`$ we have after the step $`\beta_{i+2s}=\beta_{i+2s+1}`$ and $`E_{i+2s+1}=0`$, and as in (2) in the proof of Theorem 7.1

```math
x_{i+2s}\ge x_{i+2s+1}\lt x_{i+2s+2} .
```

The new run ends at $`\beta_{i+2m}`$, and its value is

```math
\beta_{i+2m}+\sum_{s=0}^mE_{i+2s}=x_{i+2m}+\sum_{s=0}^{m-1}(x_{i+2s}-x_{i+2s+1}).
```

This is the result of the reductions at $`i,i+2,\dots,i+2m-2`$ in this order. They are possible, because each of them increases the value at the next place or keeps it, as in (4). Different chains concern different places, since the run $`i+2m+1`$ does not vanish. By Theorem 5.1 the $`x`$ do not change in the steps without a loss, and after the last loss they increase strictly and are the ends of the runs of the final word. So the final word is the result of a sequence of reductions after which none is possible. By (4) each other such sequence has the same result. $`\square`$

*Remarks.* (a) The condition $`x_{i+1}\lt x_{i+2}`$ is needed. For the start word $`7,-1,19,1,-1,-1,-19`$ the $`x_i`$ are $`3,1,12,15`$ with the signs $`+,-,+,-`$. The only possible reduction gives $`14,15`$, and the final word has the only minus sign at the token $`15\equiv1`$. Here also $`x_3=15\ge x_4=3+7`$, but $`x_4=10\ge x_5=1+7`$. If we delete the places $`3`$ and $`4`$ all the same, there remain the place $`1`$ with the value $`15-10+8-7=6`$ and the place $`2`$ with the value $`12`$, and this gives a wrong word, whose only minus sign is at the token $`6`$. (b) Theorem 7.1 is the case in which one reduction is enough. (c) Theorem 8.1 does not give the number of start words. This is the subject of Sections 9 and 10.

## 9 The number of all start words: an explicit sum

This section gives the number as an explicit sum. Section 10 brings it into a shorter form.

### 9.1 Blocks

We use the same reductions for finite sequences $`(x_0,\dots,x_{2m})`$, without a cyclic condition. We call such a sequence *reducible to $`\xi`$&#8203;* if some sequence of reductions leads to the single value $`\xi`$. Then $`\xi=x_0-x_1+x_2-\dots+x_{2m}`$, since a reduction does not change this alternating sum.

**Lemma 9.1.** *Put $`a_j=\sum_{i=1}^j(x_{2i-2}-x_{2i-1})`$ and $`c_j=\sum_{i=j}^m(x_{2i}-x_{2i-1})`$. The sequence is reducible to one value if and only if $`a_j\ge0`$ and $`c_j\ge1`$ for all $`1\le j\le m`$.*

*Proof.* Put $`a_0=c_{m+1}=0`$. For $`m=0`$ there is nothing to show. We show: (i) a reduction does not change whether the conditions hold; (ii) if they hold and $`m\ge1`$, a reduction is possible. Then the lemma follows by induction on $`m`$.

(i) After a reduction the new numbers $`a`$ are the old ones without one of them, and the same is true for the $`c`$. We show that the omitted numbers satisfy the condition if the others do. A reduction at the place $`2j`$, $`0\le j\le m-1`$, omits $`a_{j+1}`$ and $`c_{j+1}`$. Since $`x_{2j}\ge x_{2j+1}\lt x_{2j+2}`$, we have $`a_{j+1}\ge a_j\ge0`$ and $`c_{j+1}\gt c_{j+2}\ge0`$. A reduction at the place $`2j-1`$, $`1\le j\le m-1`$, replaces $`x_{2j+1}`$ by $`x_{2j-1}-x_{2j}+x_{2j+1}`$. It omits $`a_j`$ and $`c_{j+1}`$. Since $`x_{2j-1}\ge x_{2j}\lt x_{2j+1}`$, we have $`a_j\gt a_{j+1}\ge0`$ and $`c_{j+1}\ge c_j\ge1`$.

(ii) $`a_1\ge0`$ says $`x_0\ge x_1`$, and $`c_m\ge1`$ says $`x_{2m-1}\lt x_{2m}`$. So there is an $`i`$ with $`x_i\ge x_{i+1}\lt x_{i+2}`$. $`\square`$

**Theorem 9.2.** *The $`x`$-sequences of start words of $`w`$ that lose $`m`$ pairs, $`0\le m\le(\ell-2\rho)/2`$, are given uniquely by the following data: numbers $`m_k\ge0`$, $`k\in\mathbb Z/2\rho`$, with $`\sum m_k=m`$, and for each $`k`$ arbitrary integers $`a_1,\dots,a_{m_k}\ge0`$ and $`c_1,\dots,c_{m_k}\ge1`$. The run $`k`$ of $`w`$ comes from a block of $`2m_k+1`$ successive runs of the start word, with*

```math
x_{2j}=\xi_k-a_j-c_{j+1}\ (0\le j\le m_k),\qquad x_{2j-1}=\xi_k-a_j-c_j\ (1\le j\le m_k),\qquad a_0=c_{m_k+1}=0.
```

*Proof.* In a sequence of reductions each remaining place stands for an interval of places of the start word, which ends at this place: a reduction joins three neighbouring intervals. Their sizes remain odd, and the value is the alternating sum over the interval. By Theorem 8.1 the remaining places at the end do not depend on the order, so the $`x`$-sequence is divided uniquely into blocks, and each block is reducible to $`\xi_k`$. (A start word with $`2\rho+2m`$ runs has $`2\rho+2m\le\ell`$.) Conversely, let blocks be given that are reducible to $`\xi_1\lt\xi_2\lt\dots`$, where the first places of the blocks have the signs of the runs of $`w`$. The reductions inside of the blocks lead to the sequence of the $`\xi_k`$. For it (2) holds, since $`S`$ is then the number of plus signs of $`w`$. So by part (2) of the proof of Theorem 8.1 the sequence of the $`x`$ is admissible, and by Theorem 8.1 each start word with these $`x`$ has the final word $`w`$. Finally, by Lemma 9.1 the reducible sequences with the value $`\xi_k`$ correspond to the $`a_j\ge0`$, $`c_j\ge1`$: the $`a`$ and $`c`$ determine all differences of successive $`x`$, and the formulas follow from $`\xi_k=a_j+x_{2j}+c_{j+1}`$ and $`c_j-c_{j+1}=x_{2j}-x_{2j-1}`$. $`\square`$

Here "$`x`$-sequence" means the sequence without the excesses. A start word consists of the $`x`$, the $`E`$ and a distribution of each $`E_i`$ on the places of the run $`i`$, such that all lengths $`L_i=(x_i-E_i)-(x_{i-1}-E_{i-1})`$ are $`\ge1`$.

### 9.2 The numbers $`c_m(d)`$

On polynomials in $`\eta,\zeta`$ over $`\mathbb Z[t]`$ we define two linear operators by

```math
D_1g=\frac{g(\zeta,\zeta)-g(\eta,\zeta)}{\zeta-\eta},\qquad D_2f=\frac{f(\eta,t\eta)-f(\eta,\zeta)}{t\eta-\zeta}.
```

So $`D_1\eta^i\zeta^j=\zeta^jh_{i-1}(\zeta,\eta)`$ and $`D_2\eta^i\zeta^j=\eta^ih_{j-1}(t\eta,\zeta)`$, with the complete homogeneous symmetric polynomials $`h`$. Both have degree $`-1`$ and nonnegative coefficients. So for $`m,d\ge0`$ there is a polynomial $`c_m(d)\in\mathbb Z_{\ge0}[t]`$ with

```math
\big((D_2D_1)^m\eta^d\big)\big|_{\eta=\zeta}=c_m(d)\,\zeta^{d-2m},
```

and $`c_m(d)=0`$ for $`d\lt2m`$. We have $`c_0(d)=1`$ and $`c_1(d)=\sum_{r=0}^{d-2}(d-1-r)t^r`$.

**Theorem 9.3.** *For $`d\ge2m`$&#8203;*

```math
(1-t)^{2m}c_m(d)=\sum_{L=0}^{m}(-t)^L\,\tau_L(d-2m+2L)\ \sigma_{m-L}(d),\qquad\tau_0=1,\quad\tau_L(j)=\frac j{j-L}\binom{j-L}L\ (L\ge1),
```

```math
\sigma_M(d)=\binom dM-\sum_{i=0}^{M-1}t^{\,i(d-2M+i+1)}\big(1-t^{\,d-2M+2i+2}\big)\binom d{M-1-i}.
```

*Proof.* Let $`g=\sum_mu^m(D_2D_1)^m\eta^d`$, a finite sum, and $`f=D_1g`$, $`S(\zeta)=g(\zeta,\zeta)=\sum_mu^mc_m(d)\zeta^{d-2m}`$, $`R(\eta)=f(\eta,t\eta)`$. Then

```math
(\zeta-\eta)f=S-g,\qquad(t\eta-\zeta)(g-\eta^d)=u(R-f).
```

We multiply the second equation by $`\zeta-\eta`$ and insert the first one:

```math
g\,\big[(\zeta-\eta)(t\eta-\zeta)-u\big]=(\zeta-\eta)(t\eta-\zeta)\eta^d+u(\zeta-\eta)R-uS.
```

Now put $`u=(1-t)^2`$, $`\eta=s+s^{-1}`$, $`\zeta=s+ts^{-1}`$. Then $`\zeta-\eta=-(1-t)s^{-1}`$ and $`t\eta-\zeta=-(1-t)s`$, so the bracket is $`0`$. We get an identity of Laurent polynomials in $`s`$ over $`\mathbb Q(t)`$:

```math
(s+s^{-1})^d=S(s+ts^{-1})+s^{-1}W,\qquad W=(1-t)R(s+s^{-1}).
```

Write $`S_j,W_j,Y_j`$ for the coefficients of $`s^j`$ in $`S(s+ts^{-1})`$, $`W`$ and $`(s+s^{-1})^d`$. Then $`S_{-j}=t^jS_j`$ for $`j\ge0`$, $`W_{-j}=W_j`$, $`Y_{-j}=Y_j`$. The coefficients of $`s^j`$ and $`s^{-j}`$ give

```math
Y_j=S_j+W_{j+1}\ (j\ge0),\qquad Y_j=t^jS_j+W_{j-1}\ (j\ge1).
```

So $`W_{j-1}=(1-t^j)Y_j+t^jW_{j+1}`$ for $`j\ge1`$, and $`W_j=0`$ for large $`j`$. Hence

```math
W_{j+1}=\sum_{i\ge0}t^{(j+2)+(j+4)+\dots+(j+2i)}(1-t^{j+2i+2})\,Y_{j+2i+2},
```

where the exponent is $`i(j+i+1)`$. As $`Y_{d-2M}=\binom dM`$, we get $`S_{d-2M}=\sigma_M(d)`$ for $`d-2M\ge0`$. Finally $`S(\zeta)=S_0+\sum_{j\ge1}S_j\,(s^j+t^js^{-j})`$, and $`s^j+t^js^{-j}=\sum_L(-t)^L\tau_L(j)\,\zeta^{j-2L}`$ for $`j\ge1`$, which is the formula of Waring for two variables with the sum $`\zeta`$ and the product $`t`$. The coefficient of $`\zeta^{d-2m}`$ of $`S`$ is $`(1-t)^{2m}c_m(d)`$. The terms are those with $`j=d-2M`$, $`M+L=m`$. (For $`j=0`$ only $`L=0`$ occurs.) $`\square`$

### 9.3 The generating function

We use $`\kappa_k,\xi_k,\theta_k`$ and $`t`$ as in Section 7. A start word *loses $`m`$ pairs* if it has $`2\rho+2m`$ runs.

Let $`\gamma_k=(1+\theta_k)/(1-t)`$. Then $`\gamma_k=1+\theta_k\gamma_{k+1}`$, since $`\theta_k\theta_{k+1}=t`$.

**Theorem 9.4.** *Let $`C_k^{(m)}`$ be the linear operator with*

```math
C_k^{(m)}(z-\gamma_k)^r=\sum_{j=0}^{\kappa_k-1}\binom{\kappa_k-1}j\gamma_k^{\kappa_k-1-j}\ \theta_k^{\,d-m}c_m(d)\,(z-\gamma_{k+1})^{d-2m},\qquad d=r+j ,
```

*where a term with $`d\lt2m`$ is $`0`$, that is, it is left out. The generating function of the number of the start words of $`w`$ that lose $`m`$ pairs, with $`p^{J_+}q^{J_-}`$, is*

```math
\Gamma_m=\sum_{m_1+\dots+m_{2\rho}=m}\mathop{\mathrm{tr}}\nolimits\big(C^{(m_{2\rho})}_{2\rho}\cdots C^{(m_1)}_1\big).
```

*Proof.* *The data.* We use Theorem 9.2 and fix the $`m_k`$. For the block $`k`$ let $`E_0,\dots,E_{2m}`$ be the excesses of its runs, $`m=m_k`$. The last run of the block $`k-1`$ ends at $`\xi_{k-1}-e`$, where $`e`$ is the sum of its excess and of the last $`a`$ of that block ($`0`$ if it has none). In the same way let $`e'=E_{2m}+a_m`$. The lengths of the runs of the block $`k`$ are

```math
L_0=\kappa_k+e-c_1-E_0,\quad L_{2j}=c_j-c_{j+1}+E_{2j-1}-E_{2j},\quad L_{2j-1}=a_{j-1}-a_j+E_{2j-2}-E_{2j-1}.
```

Put $`H_0=\kappa_k+e`$, $`H_j=E_{2j-1}+c_j`$, $`F_j=E_{2j}+a_j`$. Then $`L_{2j}+E_{2j}=H_j-c_{j+1}`$ and $`L_{2j+1}+E_{2j+1}=F_j-a_{j+1}`$. So the distributions of the excess have the numbers

```math
\binom{H_j-c_{j+1}-1}{E_{2j}}\quad\text{and}\quad\binom{F_j-a_{j+1}-1}{E_{2j+1}},
```

where the upper numbers must be $`\ge0`$; then the binomials are $`0`$ exactly if the length is $`\lt1`$. The runs $`0,2,\dots`$ of the block have the weight $`\theta=\theta_k`$, the runs $`1,3,\dots`$ the weight $`\bar\theta=t/\theta`$.

*The operators.* We go through the runs of the block. Before the run $`2j`$ we encode the state by $`y^{H_j-1}z^{a_j}`$, before the run $`2j+1`$ by $`y^{c_{j+1}-1}z^{F_j}`$. Let $`v=1+\theta z`$ and $`V=1+\bar\theta y`$. For $`j\lt m`$ the run $`2j`$ maps $`y^{H-1}z^a`$ to

```math
\sum_{c=1}^{H-1}\sum_E\binom{H-c-1}E\theta^Ey^{c-1}z^{E+a}=z^a\,\frac{v^{H-1}-y^{H-1}}{v-y},
```

and the run $`2j+1`$ maps $`y^{c-1}z^F`$ to

```math
\sum_{a=0}^{F-1}\sum_E\binom{F-a-1}E\bar\theta^Ey^{E+c-1}z^a=y^{c-1}\,\frac{V^F-z^F}{V-z}.
```

The last run $`2m`$ has $`c_{m+1}=0`$ and maps $`y^{H-1}z^a`$ to $`z^av^{H-1}`$, where $`z^{e'}`$ stands for $`e'`$. So the block maps $`z^e`$ to

```math
(\hat D_2\hat D_1)^m\,y^{\kappa_k-1+e}\,\big|_{y=v},\qquad\hat D_1g=\frac{g(v,z)-g(y,z)}{v-y},\quad\hat D_2f=\frac{f(y,V)-f(y,z)}{V-z}.
```

*Centred coordinates.* Put $`y=\gamma_k+\eta`$, $`z=\gamma_{k+1}+\zeta`$. As $`\gamma_k=1+\theta\gamma_{k+1}`$ and $`\gamma_{k+1}=1+\bar\theta\gamma_k`$, we have $`v=\gamma_k+\theta\zeta`$, $`V=\gamma_{k+1}+\bar\theta\eta`$. So $`\hat D_1`$ and $`\hat D_2`$ map $`\eta^i\zeta^j`$ to $`\zeta^jh_{i-1}(\theta\zeta,\eta)`$ and to $`\eta^ih_{j-1}(\bar\theta\eta,\zeta)`$. For $`\theta=1`$, $`\bar\theta=t`$ these are $`D_1,D_2`$. In general, $`(\hat D_2\hat D_1)^m\eta^d|_{\eta=\theta\zeta}`$ is $`\zeta^{d-2m}`$ times a polynomial in $`\theta,\bar\theta`$. For each monomial that occurs, consider the exponent of $`\theta`$ minus that of $`\bar\theta`$ minus that of $`\zeta`$. It is $`0`$ for $`\eta^d`$; $`\hat D_1`$ does not change it, since each new factor $`\zeta`$ comes with a factor $`\theta`$; $`\hat D_2`$ increases it by $`1`$, since it lowers the exponent of $`\zeta`$ by $`1`$ and by one more for each new factor $`\bar\theta`$; and $`\eta=\theta\zeta`$ does not change it. So in the end the exponent of $`\theta`$ minus that of $`\bar\theta`$ is $`m+d-2m=d-m`$, and the polynomial is $`\theta^{d-m}c_m(d)`$ with $`c_m(d)`$ from Section 9.2 for $`t=\theta\bar\theta`$.

By linearity the block maps a polynomial $`h(z)`$ to $`(\hat D_2\hat D_1)^m\,y^{\kappa_k-1}h(y)|_{y=v}`$. For $`h=(z-\gamma_k)^r`$ we have $`y^{\kappa_k-1}h(y)=(\gamma_k+\eta)^{\kappa_k-1}\eta^r`$. This gives the operator $`C_k^{(m)}`$ of the theorem.

*The trace.* The cyclic sum over all $`e`$ is the trace. It makes sense modulo $`(p,q)^N`$ for each $`N`$, as in Sections 6 and 7: from $`L_{2j-1}\ge1`$ we get $`a_j\lt a_{j-1}+E_{2j-2}`$, so $`e'\le E_0+E_2+\dots+E_{2m}`$, and the coefficient of $`z^{e'}`$ is divisible by $`\theta^{e'}`$. So the image of the product lies in the polynomials of degree $`\lt N`$ modulo $`(p,q)^N`$. This free module is preserved by translations of $`z`$, so that the trace can be computed in the bases of the powers of $`z-\gamma_k`$. (Here $`k`$ is cyclic: the last operator ends in powers of $`z-\gamma_1`$.) $`\square`$

**Theorem 9.5.** *Explicitly,*

```math
\Gamma_m=\sum\ \prod_{k=1}^{2\rho}\binom{\kappa_k-1}{j_k}\gamma_k^{\,\kappa_k-1-j_k}\,\theta_k^{\,d_k-m_k}\,c_{m_k}(d_k),
```

*where the sum is over all $`r\ge0`$ and all $`m_k\ge0`$, $`0\le j_k\le\kappa_k-1`$ with $`\sum m_k=m`$ and $`\sum j_k=2m`$, where $`d_1=r+j_1`$, $`d_{k+1}=d_k-2m_k+j_{k+1}`$, and where only terms with $`d_k\ge2m_k`$ for all $`k`$ are taken. The generating function of the number of all start words of $`w`$ is $`\sum_m\Gamma_m`$ with $`0\le m\le(\ell-2\rho)/2`$.*

*Proof.* This is the trace in Theorem 9.4; the condition $`\sum j_k=2m`$ says that the last power is again $`r`$, and the terms with some $`d_k\lt2m_k`$ are $`0`$ in Theorem 9.4. As $`\sum(\kappa_k-1)=\ell-2\rho`$, we have $`2m\le\ell-2\rho`$. $`\square`$

**Corollary 9.6.** *The product*

```math
(1-t)^{\ell-2\rho}\prod_{\lambda=0}^m(1-t^{\rho+\lambda})^{m-\lambda+1}\ \Gamma_m
```

*is a polynomial in $`p,q`$ with integer coefficients. (This is a common denominator. We do not say that it is the smallest one.)*

*Proof.* Fix the $`m_k,j_k`$. All $`d_k-r`$ are constants, so the condition $`d_k\ge2m_k`$ for all $`k`$ says that $`r`$ is not below some bound. The product of the $`\gamma_k^{\kappa_k-1-j_k}`$ is a polynomial divided by $`(1-t)^{\ell-2\rho-2m}`$, and $`\prod_k\theta_k^{d_k-m_k}`$ is $`t^{\rho r}`$ times a fixed Laurent monomial. By Theorem 9.3, for $`d\ge2m_k`$, $`(1-t)^{2m_k}c_{m_k}(d)`$ is a sum of terms $`\pi_\lambda(d)\,t^{\lambda d}`$ with $`0\le\lambda\le m_k`$, where $`\pi_\lambda`$ is a polynomial in $`d`$ of degree $`\le m_k-\lambda`$ over $`\mathbb Q[t,t^{-1}]`$. Indeed, $`\tau_L`$ has the degree $`L`$, and in $`\sigma_M`$ the powers of $`t^d`$ are $`t^{id}`$ and $`t^{(i+1)d}`$ with a factor of degree $`M-1-i`$, besides $`\binom dM`$. So for all $`r`$ from some $`r_0`$ on the product of the $`(1-t)^{2m_k}c_{m_k}(d_k)`$ is a sum of terms $`\pi(r)t^{\lambda r}`$ with $`0\le\lambda\le m`$ and $`\deg\pi\le m-\lambda`$. The sum over $`r\ge r_0`$ of $`\pi(r)t^{(\rho+\lambda)r}`$ is a Laurent polynomial divided by $`(1-t^{\rho+\lambda})^{m-\lambda+1}`$. The terms with $`r\lt r_0`$ are polynomials divided by powers of $`1-t`$ as above. So the product in the corollary is a Laurent polynomial in $`p,q`$ over $`\mathbb Q`$. As $`\Gamma_m`$ is a power series with integer coefficients and the other factors are integer polynomials, it is a polynomial with integer coefficients. $`\square`$

**Special cases.** For $`m=0`$ only $`j_k=0`$ occurs, and $`\Gamma_0=\prod\gamma_k^{\kappa_k-1}\sum_rt^{\rho r}`$, which is Theorem 6.1. For $`m=1`$ the corollary gives the denominator of Theorem 7.3, and $`\sum_{r\ge0}t^{\rho r}c_1(r+j)`$ for $`j\le2`$ gives its formula.

*Example.* For $`w=---+++`$ and $`J_+=J_-=j`$ the numbers of start words that lose $`0,1,2`$ pairs are, for $`j=0,1,2,\dots`$,

```math
1,9,36,100,225,\dots;\qquad0,12,60,180,420,\dots;\qquad0,1,8,27,65,\dots,
```

together $`1,22,104,307,710,1414,2539,\dots`$

## 10 The number of all start words: a trace

### 10.1 Results

As before, $`w`$ is a final word of length $`\ell`$ with $`\rho`$ runs of each sign, the run $`k\in\mathbb Z/2\rho`$ has the length $`\kappa_k`$ and the weight $`\theta_k\in\lbrace p,q\rbrace`$, $`t=pq=\theta_k\theta_{k+1}`$, and $`\gamma_k=(1+\theta_k)/(1-t)`$. $`\Gamma_m\in\mathbb Z[[p,q]]`$ is the generating function, with $`p^{J_+}q^{J_-}`$, of the number of the start words of $`w`$ that lose $`m`$ pairs of runs. The polynomials $`c_m(d)\in\mathbb Z[t]`$, $`d\ge2m\ge0`$, are given by Theorem 9.3, and $`c_m(d)=0`$ for $`d\lt2m`$. We write $`(t)_n=\prod_{i=1}^n(1-t^i)`$.

**Theorem 10.1 (short form).** *Let $`V`$ be the free module over $`\mathbb Z[[p,q]][u]`$ with the basis $`e_0,e_1,\dots`$, and let*

```math
Ae_n=e_{n+1},\qquad Be_n=(1-t^n)e_{n-1}\ (Be_0=0),\qquad T_ke_n=\theta_k^ne_n .
```

*Then*

```math
\sum_{m\ge0}u^m\,\Gamma_m=\frac1{(1-t)^{\ell-2\rho}}\ \mathop{\mathrm{tr}}\nolimits\Big(T_{2\rho}\,(1+\theta_{2\rho}+A+u\theta_{2\rho}B)^{\kappa_{2\rho}-1}\cdots T_1\,(1+\theta_1+A+u\theta_1B)^{\kappa_1-1}\Big).
```

For $`u=1`$ this is the generating function of the number of all start words of $`w`$.

**Corollary 10.2.** *$`(1-t)^{\ell-2\rho}\prod_{\lambda=0}^m(1-t^{\rho+\lambda})\cdot\Gamma_m`$ is a polynomial in $`p,q`$ with integer coefficients.* This is stronger than Corollary 9.6, where the exponents $`m-\lambda+1`$ stand at the factors $`1-t^{\rho+\lambda}`$.

**Theorem 10.3.** *$`c_m(2m)`$ is the $`q`$-secant number $`E_{2m}(q)`$ at $`q=t`$.* Here, in Section 10.4 and in the names of polynomials, $`q`$ is the usual letter for the parameter and not the weight of $`J_-`$. 

### 10.2 The operator of a block for $`\theta=1`$

Let $`F=\mathbb Q(t)`$ and let $`\mathcal B:F[\eta]\to F[\zeta]`$ be the linear map with

```math
\mathcal B\,\eta^d=\sum_{m}(1-t)^{2m}c_m(d)\,\zeta^{d-2m}.
```

In the proof of Theorem 9.3 this polynomial is called $`S(\zeta)`$, for $`u=(1-t)^2`$. There it is shown: with $`\eta=s+s^{-1}`$ and $`\zeta=s+ts^{-1}`$,

```math
Y(\eta)=S(\zeta)+s^{-1}W,\qquad W\text{ a Laurent polynomial in }s\text{ with }W(s)=W(s^{-1}),\qquad\text{(3)}
```

for $`Y=\eta^d`$, $`S=\mathcal B\eta^d`$; and the recurrence for the coefficients there shows that for given $`Y`$ there is only one pair $`(S,W)`$ with (3). By linearity, for each polynomial $`Y`$: *if (3) holds with some polynomial $`S`$ and some symmetric $`W`$, then $`S=\mathcal BY`$.*

Let $`H_n(x)`$ be the polynomials (continuous $`q`$-Hermite polynomials, in one of the usual normalizations, with $`q=t`$)

```math
H_0=1,\quad H_1=x,\quad H_{n+1}=xH_n-(1-t^n)H_{n-1}\ (n\ge1),
```

and let $`h_0=1`$, $`h_1=x`$, $`h_{n+1}=xh_n-t(1-t^n)h_{n-1}`$.

**Lemma 10.4.** *$`\mathcal B\,H_n(\eta)=h_n(\zeta)`$ for all $`n\ge0`$.*

*Proof.* Let $`G(x)=\sum_{n\ge0}x^n/(t)_n\in F[[x]]`$. Comparing coefficients gives $`(1-x)G(x)=G(tx)`$. We consider the power series in $`c`$, with coefficients that are Laurent polynomials in $`s`$,

```math
Y(c)=G(cs)\,G(cs^{-1}),\qquad S(c)=G(cs)\,G(cts^{-1}).
```

From $`(1-cs)(1-cs^{-1})=1-c\eta+c^2`$ we get $`(1-c\eta+c^2)Y(c)=Y(tc)`$. If we write $`Y(c)=\sum_nY_nc^n/(t)_n`$, then the coefficient of $`c^n`$, multiplied by $`(t)_{n-1}`$, says $`Y_n=\eta Y_{n-1}-(1-t^{n-1})Y_{n-2}`$. Also $`Y_0=1`$, $`Y_1=\eta`$. So $`Y_n=H_n(\eta)`$. In the same way $`(1-cs)(1-cts^{-1})=1-c\zeta+tc^2`$ gives $`S(c)=\sum_nh_n(\zeta)c^n/(t)_n`$. Now $`G(cts^{-1})=(1-cs^{-1})G(cs^{-1})`$, so $`S(c)=(1-cs^{-1})Y(c)`$, that is,

```math
Y(c)=S(c)+s^{-1}\,cY(c).
```

The coefficients of $`cY(c)`$ are symmetric under $`s\leftrightarrow s^{-1}`$. So (3) holds for each coefficient of $`c^n`$. $`\square`$

### 10.3 The change of scale

Write $`H_n(x)=\sum_{i}\alpha_{n,i}x^{n-2i}`$ with $`\alpha_{n,i}\in\mathbb Z[t]`$, $`\alpha_{n,0}=1`$, and $`\alpha_{n,i}=0`$ for $`i\gt n/2`$. By induction on $`n`$, $`h_n(x)=\sum_i\alpha_{n,i}t^ix^{n-2i}`$: each application of the second term of the recurrence lowers the degree by $`2`$ and brings one factor $`t`$. So Lemma 10.4 says, for the coefficient of $`\zeta^{n-2j}`$,

```math
\sum_{i+m=j}\alpha_{n,i}\,(1-t)^{2m}\,c_m(n-2i)=t^j\alpha_{n,j}\qquad(0\le j\le n/2).\qquad\text{(4)}
```

Let $`R=\mathbb Z[[p,q]][u]`$; $`1-t`$ is invertible in it. For $`k\in\mathbb Z/2\rho`$ let $`P^{(k)}_n\in R[z]`$ be the monic polynomials with

```math
P^{(k)}_n=\sum_i\alpha_{n,i}\Big(\frac{u\theta_k}{(1-t)^2}\Big)^i(z-\gamma_k)^{n-2i}.
```

From the recurrence of the $`H_n`$ we get, with $`P^{(k)}_{-1}=0`$,

```math
(z-\gamma_k)\,P^{(k)}_n=P^{(k)}_{n+1}+\frac{u\theta_k(1-t^n)}{(1-t)^2}\,P^{(k)}_{n-1}.\qquad\text{(5)}
```

By Theorem 9.4 the block $`k`$ of the start word, with the factor $`u^m`$ if it contains $`2m+1`$ runs, gives the operator $`C_k=\sum_mu^mC_k^{(m)}`$ on polynomials in $`z`$, which is composed of two maps: first the multiplication of $`h(z)`$ by $`z^{\kappa_k-1}`$, then the linear map

```math
M_k:\ (z-\gamma_k)^d\mapsto\sum_{m\le d/2}u^m\theta_k^{d-m}c_m(d)\,(z-\gamma_{k+1})^{d-2m}.
```

**Lemma 10.5.** *$`M_kP^{(k)}_n=\theta_k^n\,P^{(k+1)}_n`$.*

*Proof.* The coefficient of $`(z-\gamma_{k+1})^{n-2j}`$ in $`M_kP^{(k)}_n`$ is

```math
\sum_{i+m=j}\alpha_{n,i}\Big(\frac{u\theta_k}{(1-t)^2}\Big)^iu^m\theta_k^{n-2i-m}c_m(n-2i)=\frac{u^j\theta_k^{n-j}}{(1-t)^{2j}}\sum_{i+m=j}\alpha_{n,i}(1-t)^{2m}c_m(n-2i)=\theta_k^{n-j}t^j\,\frac{u^j\alpha_{n,j}}{(1-t)^{2j}}
```

by (4). Since $`t=\theta_k\theta_{k+1}`$, this is $`\theta_k^n\,\alpha_{n,j}\big(u\theta_{k+1}/(1-t)^2\big)^j`$. $`\square`$

*Remark.* With $`x_k=(1-t)(z-\gamma_k)/\sqrt{u\theta_k}`$ we have $`P^{(k)}_n=\big(\sqrt{u\theta_k}/(1-t)\big)^nH_n(x_k)`$, and Lemma 10.5 says formally $`H_n(x_k)\mapsto t^{n/2}H_n(x_{k+1})`$. The form above avoids the square roots.

*Proof of Theorem 10.1.* By Theorem 9.4, $`\sum_mu^m\Gamma_m=\mathop{\mathrm{tr}}\nolimits(C_{2\rho}\cdots C_1)`$. (It is a finite sum. The sum over the $`m_k`$ and the trace can be exchanged: modulo $`(p,q)^N`$ everything takes place in polynomials of bounded degree, where only finitely many $`C_k^{(m)}`$ are not $`0`$.) The $`P^{(k)}_n`$, $`n\ge0`$, are monic of degree $`n`$, so for each $`k`$ they form a basis of $`R[z]`$, and for each $`N`$ those with $`n\lt N`$ form a basis of the polynomials of degree $`\lt N`$. We write $`C_k`$ as a matrix, with the basis $`P^{(k)}`$ on the source and $`P^{(k+1)}`$ on the target. As the index $`k`$ is cyclic, the product of these matrices has the same trace as the product of the operators. We identify all these bases with $`e_n=(1-t)^{-n}\varepsilon_n`$, that is, $`P^{(k)}_n`$ corresponds to $`e_n`$ and $`\varepsilon_n=(1-t)^ne_n`$. By (5) and $`z=\gamma_k+(z-\gamma_k)`$ the multiplication by $`z`$ becomes

```math
\varepsilon_n\mapsto\frac1{1-t}\big((1+\theta_k)\varepsilon_n+\varepsilon_{n+1}+u\theta_k(1-t^n)\varepsilon_{n-1}\big).
```

By Lemma 10.5 $`M_k`$ becomes $`\varepsilon_n\mapsto\theta_k^n\varepsilon_n`$. We rename $`\varepsilon_n`$ to $`e_n`$. As $`\sum_k(\kappa_k-1)=\ell-2\rho`$, the factors $`1/(1-t)`$ give the power in the theorem. The trace on the right side makes sense modulo $`(p,q)^N`$, because $`T_{2\rho}`$ multiplies $`e_n`$ by $`\theta_{2\rho}^n`$. $`\square`$

*Proof of Corollary 10.2.* We expand the product in Theorem 10.1. The part with $`u^m`$ is a finite sum over the choices of a summand $`1+\theta_k`$, $`A`$ or $`u\theta_kB`$ in each factor, with $`m`$ times $`B`$ and, for the trace, $`m`$ times $`A`$. For such a choice the diagonal entry at $`e_n`$ is, for all $`n\ge0`$,

```math
g\cdot\prod_{k}\theta_k^{\,n+a_k}\cdot\prod_{i=1}^m(1-t^{\,n+b_i})
```

with $`g\in\mathbb Z[p,q]`$ and integers $`a_k,b_i`$ that do not depend on $`n`$. This holds also if the index would become negative on the way: then $`B`$ is applied to $`e_0`$ before, and one factor is $`1-t^0=0`$. Since $`\prod_k\theta_k^n=t^{\rho n}`$, the sum over $`n`$ is a Laurent polynomial times a sum of terms $`\sum_nt^{(\rho+\lambda)n}=1/(1-t^{\rho+\lambda})`$ with $`0\le\lambda\le m`$. So the product in the corollary is a Laurent polynomial with integer coefficients. It is also a power series in $`p,q`$. $`\square`$

*Example.* Let $`w=--++`$, so $`\rho=1`$, $`\kappa_1=\kappa_2=2`$, $`\theta_1=p`$, $`\theta_2=q`$ (the order of the two does not matter for the trace). The part without $`u`$ has the diagonal entries $`(1+p)(1+q)t^n`$. The part with $`u`$ has the entries $`q\,p^{n+1}q^n(1-t^{n+1})=t^{n+1}(1-t^{n+1})`$ ($`A`$ first) and $`p\,p^{n-1}q^n(1-t^n)=t^n(1-t^n)`$ ($`B`$ first). So

```math
\Gamma_0=\frac{(1+p)(1+q)}{(1-t)^3},\qquad\Gamma_1=\frac2{(1-t)^2}\Big(\frac t{1-t}-\frac{t^2}{1-t^2}\Big)=\frac{2t}{(1-t)^2(1-t^2)},
```

in agreement with Corollary 7.5.

*Remark.* We have $`BA-tAB=1-t`$, the relation of the $`q`$-oscillator with $`q=t`$. Traces of products of such operators are a usual form of the stationary weights of exclusion processes on a ring. We do not know a direct connection of the rule with such a process.

### 10.4 The $`q`$-secant numbers

The $`q`$-secant numbers are defined by Josuat-Vergès (arXiv:0907.1004, Definition 1), after Han, Randrianarivony and Zeng, by the continued fraction

```math
\sum_{m\ge0}E_{2m}(q)\,x^m=\cfrac1{1-\cfrac{[1]_q^2\,x}{1-\cfrac{[2]_q^2\,x}{1-\cdots}}},\qquad[n]_q=\frac{1-q^n}{1-q}.
```

By Flajolet's theorem this says: $`E_{2m}(q)`$ is the sum over all Dyck paths with $`2m`$ steps, where each step from the height $`n`$ to $`n-1`$ has the weight $`[n]_q^2`$.

*Proof of Theorem 10.3.* Let $`L:F[\eta]\to F`$, $`L(Y)=(\mathcal BY)(0)`$, the value at $`\zeta=0`$. Then $`L(\eta^{2m})=(1-t)^{2m}c_m(2m)`$. Let $`K(c)=\sum_nh_n(0)c^n/(t)_n`$. The equation $`(1-c\zeta+tc^2)S(c)=S(tc)`$ from the proof of Lemma 10.4 gives $`(1+tc^2)K(c)=K(tc)`$ for $`\zeta=0`$. Lemma 10.4 gives $`L(Y(c))=K(c)`$, where $`L`$ is applied to each coefficient. We define polynomials $`Q_n(\eta)`$ by

```math
\sum_nQ_n(\eta)\frac{c^n}{(t)_n}=\frac{Y(c)}{K(c)} .
```

So $`L`$ of the right side is $`1`$, that is, $`L(Q_0)=1`$ and $`L(Q_n)=0`$ for $`n\ge1`$. The series $`Z(c)=Y(c)/K(c)`$ satisfies

```math
(1-c\eta+c^2)\,Z(c)=\frac{Y(tc)}{K(c)}=(1+tc^2)\,Z(tc).
```

The coefficient of $`c^n`$, multiplied by $`(t)_{n-1}`$, gives, after the term $`t^nQ_n/(t)_n`$ of the right side is moved to the left,

```math
Q_n-\eta Q_{n-1}+(1-t^{n-1})Q_{n-2}=t^{n-1}(1-t^{n-1})Q_{n-2},
```

so $`Q_0=1`$, $`Q_1=\eta`$ and $`\eta Q_n=Q_{n+1}+(1-t^n)^2Q_{n-1}`$. If we write $`\eta^{2m}\cdot Q_0`$ in the basis of the $`Q_n`$ by applying this $`2m`$ times, the coefficient of $`Q_0`$ is the sum over the Dyck paths with $`2m`$ steps, with the weight $`(1-t^n)^2`$ for a step from $`n`$ to $`n-1`$. This coefficient is $`L(\eta^{2m})`$. Each path has $`m`$ such steps, so we can divide by $`(1-t)^{2m}`$ and get the weights $`[n]_t^2`$. $`\square`$

*Remark.* The $`Q_n`$ are Al-Salam–Chihara polynomials with parameters $`a,b`$ such that $`a+b=0`$ and $`ab=t`$. This is not used.

## 11 The Lean proof of Lemma 2.1 and Theorem 3.1

The file `lean/SW31.lean` contains a proof of Theorem 3.1 in Lean 4 with Mathlib, both the upper bound and the equality, and since version 3 also of Lemma 2.1 (b), without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`). The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. `lean/README.md` has the correspondence of the definitions in more detail, the versions of Lean and Mathlib, and how to check the file.

*Definitions.* A word is a map $`u`$ from $`\mathbb Z/\ell`$ to the integers, with odd entries, and one step is the rule (1) at all places at once (`step`, `traj`). The excess of an entry $`x`$ is $`(|x|-1)/2`$, and $`J_+`$, $`J_-`$ are the sums of the excess of the start word over the places of sign $`+1`$ and $`-1`$ (`Jplus`, `Jminus`). The file does not define tokens. It defines a conversion at the place $`n`$ at the time $`t\ge1`$ as a fall of the excess of $`n`$ from the time $`t-1`$ to the time $`t`$ (`IsConv`). This is the conversion of Lemma 2.1 (a), by the three cases in its proof: an entry changes its excess only if $`|u_n|\ge3`$ and $`u_{n+1}`$ has the other sign, and then $`u_n`$ becomes $`u_n-2\mathop{\mathrm{sgn}}\nolimits{}u_n`$. The file proves Lemma 2.1 (a) in three parts.

- `conv_iff`: there is a conversion at $`n`$ at the time $`t+1`$ if and only if at the time $`t`$ the place $`n`$ has excess and the place $`n+1`$, from which the token comes, has the other sign.
- `conv_effect`: then the excess of $`n`$ falls by exactly $`1`$ and the place keeps its sign, so the token takes the sign of the place.
- `sign_of_not_conv`: otherwise the token keeps its sign.

*Times.* The token at the place $`m-t`$ at the time $`t`$ comes to the place $`m-t-1`$ at the time $`t+1`$. So the conversion caused by the step from the time $`t-1`$ to the time $`t`$ has the time $`t`$, as in Section 3; for example, in the word of the proof of equality the place $`0`$ converts at the times $`1,\dots,j`$. The time of the last conversion is the supremum of the times of the conversions, and $`0`$ if there is none (`lastConv`).

*Statements.* `Thm31Upper` says: for $`\ell\ge2`$, a word with odd entries, $`|\sigma|\lt\ell`$ and $`(J_+,J_-)\ne(0,0)`$, every conversion happens at a time $`\le\ell-2+\min(J_+,J_-)`$, and so does the last one. `Thm31Eq` is the equality. A pair *occurs for the length $`\ell`$&#8203;* if some word $`w`$ of length $`\ell`$ with odd entries and $`|\sigma|\lt\ell`$ has these values of $`J_+`$ and $`J_-`$. For every such $`w`$ with $`(J_+,J_-)\ne(0,0)`$ there is a word $`u`$ with odd entries, $`|\sigma|\lt\ell`$ and the same $`J_+`$, $`J_-`$ whose last conversion is at the time $`\ell-2+\min(J_+,J_-)`$. The two are proved in `thm31_upper` and `thm31_eq`, and together in `thm31`. The only subtraction of natural numbers in the statements is $`\ell-2`$, which is exact because $`\ell\ge2`$; inside the proofs the time $`\ell-3+j`$ is written $`\ell+j-3`$, so that nothing is cut off for $`\ell=2`$.

*Lemma 2.1 (b) (version 3).* `Lemma21b` says: for a word with odd entries and $`|\sigma|\lt\ell`$, the set of conversions $`(t,n)`$ is finite and has exactly $`J_++J_-`$ elements; at every time $`t`$ from the time of the last conversion on, all entries are $`\pm1`$; and at such a time some entry is $`1`$ and some entry is $`-1`$. It is proved in `lemma21b`. The hypothesis $`\ell\ge2`$ is not needed, since odd entries with $`|\sigma|\lt\ell`$ force $`\ell\ge2`$. The proof uses the upper bound of Theorem 3.1 for every conversion, which does not need Lemma 2.1 (b): after the time $`B=\ell-2+\min(J_+,J_-)`$ there is no conversion. If a place still had excess at the time $`B`$, then, as in the proof of (b), every token would pass it without conversion and keep its sign on the way, so after $`\ell`$ more steps all places would have its sign, against $`|\sigma|\lt\ell`$. So no excess is left at the time $`B`$. As the excess of a place falls by exactly $`1`$ at each of its conversions, each place converts exactly as often as its start excess, which gives $`J_++J_-`$ conversions.

*Differences from the proof in Section 3.* The upper bound is proved for every conversion, not only for the last one. The proof of Section 3 uses that $`T`$ is the last conversion to know the final sign of the token $`x`$. The Lean proof takes instead a place $`p`$ that has the other sign at the time of the conversion, which exists because $`|\sigma|\lt\ell`$ and $`\sigma`$ does not change. Lemma 2.1 (b), that all excess is used, is therefore not needed for the upper bound; in version 3 it is proved from the upper bound, see above. The two counts of Section 3 are written as injective maps into the conversions by places of start sign $`-1`$ and of start sign $`+1`$. A place converts at most as often as its start excess, so there are at most $`J_-`$ and $`J_+`$ of them. The hypothesis $`(J_+,J_-)\ne(0,0)`$ is part of the statement, as in Theorem 3.1, but the proof of the upper bound does not use it: without excess there is no conversion.

For the equality the file uses the word of Section 3, with the $`c`$ entries $`-1`$ at the last $`c`$ places $`\ell-c,\dots,\ell-1`$. This is one of the choices allowed there, and it contains $`\ell-1`$ if $`c\ge1`$. If $`J_-\gt J_+`$ it uses the negative of this word. That $`c\le\ell-2`$ follows from $`\sigma=P-M+2(J_+-J_-)`$ for the word $`w`$, where $`P`$ and $`M`$ are the numbers of plus and minus signs. The proof of Section 3 counts all $`c+j`$ conversions of the place $`1`$. The Lean proof does not need this count. By the upper bound it is enough to find one conversion at the time $`\ell-2+j`$, and the file shows that the place $`1`$ converts then. At the time $`\ell+j-3`$ the place $`2`$ is negative: the token that leaves the place $`0`$ at the time $`j-1`$, or for $`j=0`$ the entry $`-1`$ at the place $`\ell-1`$, passes only places without excess and keeps its sign. At that time the place $`1`$ also still has excess, because it converts only when a negative token comes from the place $`2`$, and before the time $`\ell-c-2`$ the place $`2`$ is positive.

*Not in Lean.* No result of Section 4 or of any later section is in the file: Propositions 4.1 and 4.2, Theorem 5.1, Theorem 6.1 and Corollary 6.2, Theorems 7.1 and 7.3 with Lemma 7.2 and Corollaries 7.4 and 7.5, Theorem 8.1, and all results stated after Section 8. The computations of Section 12 are not in Lean either.

## 12 Computations (not part of the proofs)

The programs are in `programs/`, their outputs in `data/logs/`. All words are enumerated with labelled places.

- `check_basic.py`: all start words of the lengths $`2,\dots,7`$ with $`J_+,J_-\le12,10,7,5,4,3`$, together 138,582. The tokens against (1), with signs and excess after each step; Theorem 3.1 with equality for each pair that occurs; Propositions 4.1 and 4.2: no exception. For $`T\ge\ell-1`$ also the two families of conversions in the proof of Theorem 3.1, for each last conversion, each token $`x`$ and each later conversion of $`x`$: all of them exist and are different, and there are at least $`T-\ell+2`$ in each family. Controls: the bound $`\ell-3+\min(J_+,J_-)`$ fails for each length, and so do the two families with one index more.
- `check_family.py`: 2,167 words as in the proof of equality in Theorem 3.1, $`\ell\le9`$, all with the time $`\ell-2+j`$.
- `check_runs.py`: Theorems 5.1 and 6.1 for the same words as in `check_basic.py`: no exception, for all 240 final words. Controls: moving a boundary by the excess of the run on its right fails from $`\ell=3`$ on; $`1-t`$ in place of $`1-t^\rho`$ fails from $`\ell=4`$ on; the formula of Theorem 6.1 is not the number of all start words from $`\ell=4`$ on.
- `check_one.py`: all start words of the lengths $`2,\dots,8`$ with $`J_+,J_-\le8,8,12,6,4,3,2`$. Theorem 7.1 for the words with at least four runs (137,620 words, 107,070 of them lose exactly one pair); the count by Lemma 7.2 and by Theorem 7.3 for all 494 final words, Corollary 7.4 for the 168 of them with $`\rho=1`$, and the first statement of Corollary 7.5 for the 226 with $`\ell\le2\rho+3`$: no exception. Controls: without $`x_{i+1}\lt x_{i+2}`$ the index is not unique; $`x_{i+2}`$ in place of $`y`$ gives wrong final words; $`1-t^\rho`$ in place of $`1-t^{\rho+1}`$ fails for some final words at each length from $`4`$ on; the sum in Corollary 7.5 is too small for final words with $`\ell\ge2\rho+4`$, at $`\ell=6,7`$ for all of them, and at $`\ell=8`$, where the range of $`J_\pm`$ is small, for 180 of 196.
- `check_algebra.py`: the formula for $`B_k`$ against its definition in 18 cases, with a control; the centred coordinates; the example in Corollary 7.5; and for $`w`$ with one minus sign and $`\ell=4,5`$ the sum in Corollary 7.5 agrees with Proposition 4.2, which is proved in another way.
- `check_order.py`: Theorem 8.1. All start words of the lengths $`3,\dots,8`$ with $`J_+,J_-\le8,8,5,4,3,2`$, together 188,760, with all orders of the reductions, and (2): no exception. Up to three pairs are lost here. Control: if $`x_{i+1}\lt x_{i+2}`$ is not demanded, 27,468 of the 112,394 words that lose runs have another result for some order.
- `check_order_random.py`: 105,502 random start words of the lengths $`6,\dots,30`$, one random order each, up to 11 pairs lost: no exception.
- `check_count.py`: Theorem 9.5 against the enumeration, for each final word of the lengths $`4,\dots,8`$, each $`m`$ and all $`J_+,J_-\le8,5,4,3,2`$: no exception; $`m=2`$ occurs for $`\ell\ge6`$, $`m=3`$ for $`\ell=8`$. Control: the exponent $`i(d-2M+i)`$ in $`\sigma_M`$ in Theorem 9.3 fails for each length $`\ge6`$, for all final words at $`\ell=6,7`$; at $`\ell=8`$ twelve comparisons for $`m=2`$ still agree in the small range. With this exponent the result can also fail to be divisible by $`(1-t)^{2m}`$, which counts as a failure. Lemma 9.1 for all sequences of the lengths $`3,5,7`$ with values below $`6,5,3`$ (5,528 sequences): no exception.
- `check_cm.py`: Theorem 9.3 against the definition of $`c_m(d)`$ by $`D_1,D_2`$ in 55 cases, $`m\le4`$. Corollary 9.6 for 8 final words with $`\ell\le8`$ and all $`m`$, 23 cases, with all powers of $`p`$ and $`q`$ up to $`40`$: the products vanish in the highest computed degrees in both variables. Control: without the last factor this fails in 20 of the 23 cases.
- `check_trace.py`: Theorem 10.1 for each final word of the lengths $`2,\dots,8`$ and each $`m`$, against a direct enumeration of all start words with $`J_+,J_-\le10,8,8,5,4,3,2`$: no exception for the 494 final words. The program does not use the formulas of Section 9. Controls: with $`Be_n=(1-t^{n+1})e_{n-1}`$ the part $`m=1`$ is wrong in every comparison for $`m=1`$ at the lengths $`\ell\le7`$ and in 228 of 252 at $`\ell=8`$; for $`m\ge2`$ many comparisons in the small range at $`\ell=8`$ still agree; with $`T_ke_n=\theta_k^{n+1}e_n`$ the sum over all $`m`$ is wrong for all 494. In a second part, Corollary 10.2 for one final word of each rotation class, $`\ell=4,\dots,8`$, with all powers of $`p`$ and $`q`$ up to $`30`$ to $`40`$: the products vanish in the highest computed degrees. Control: without the last factor $`1-t^{\rho+m}`$ this fails for all classes for $`m=0`$ and for 57 of 67 for $`m=1`$. For larger $`m`$ it often still holds in the tested range. (That the denominator is not always the smallest one follows from the example $`w=--++`$ in Section 10.3.)
- `check_basis.py`: Lemma 10.4 for $`n\le10`$, Lemma 10.5 for $`n\le9`$ with independent symbols for $`\theta_k,\theta_{k+1},u`$, and Theorem 10.3 for $`m\le7`$, with $`c_m(d)`$ from its definition. Controls: $`H_n`$ in place of $`h_n`$; $`\theta_k^{n+1}`$ in Lemma 10.5; the weight $`[n]_t`$ in place of $`[n]_t^2`$.

## 13 Relation to known results

Searched on 2026-12-25, 02:41–02:57, 03:10, 03:13 and 05:19 JST, by web search, arXiv and DataCite; the sources of the papers marked (r) were read in the relevant part. Of all other works that we name we read only titles and summaries.

- *Two-type TASEP.* O. Angel (r) describes the stationary measure of the TASEP with two types of particles on a cycle as the image of the uniform measure on pairs of sets under a collapsing procedure, in which each particle goes to the next free place. He shows that the number of the sets that collapse to a given state is a product over the segments between the empty places. For the TASEP with a single second-class particle on a ring, Woelki (r) quotes, from work of Derrida and others, that the weight for $`N`$ particles and $`L-N`$ holes is $`\frac1{L+1}\binom{L+1}N\binom{L+1}{N+1}`$. This is the number in Proposition 4.1 for a gap $`g=L+1`$, $`J=N`$. So the Narayana factors coincide with known TASEP weight sums at a fixed number of particles, and Angel proves a related factorization of collapse multiplicities over segments. We do not assert an equivalence of the dynamics or a bijection between these sets of preimages.
- *Parking functions.* Harris and Martínez (r) count weakly increasing parking functions with a fixed set of lucky cars by a product of Catalan numbers over the gaps. The model is different; the sum of the numbers in Proposition 4.1 over $`J`$ is such a product, too.
- *Rule 184 and ballistic annihilation.* Fukś and others count preimages of blocks under the rule 184 by lattice paths. These are automata with two states.
- *Kernel method.* The proof of Theorem 9.3 solves an equation with two unknown functions on a rational curve. This is a standard method.
- *$`q`$-oscillators and $`q`$-secant numbers.* The $`q`$-Hermite polynomials, the relation of the $`q`$-oscillator and the $`q`$-secant numbers in Section 10 are known; the facts that we use are proved in the text, except for the theorem of Flajolet on continued fractions. The definition and Theorem 1.4 of Josuat-Vergès (r) were read. There are matrix product formulas with $`q`$-oscillators for exclusion processes on a ring, for example by Kuniba, Maruyama and Okado for the multispecies TASEP. We do not know a connection with the rule (1).
- We found neither the rule (1) with excess of both signs nor the formulas of Theorems 3.1, 6.1, 7.3, 9.5 and 10.1. We did not search for the reduction in Section 8 separately. The searches were short, so this says little.

## 14 Provenance

The rule (1) came up in unpublished work on the subtraction games of AMR-2026-063; no result from there is used. The statements, proofs and programs are by Claude. The reports ANS-643 and ANS-644 by Codex are about two notes in English, ANS-645 is about version 1 of this text before its last changes, ANS-647 is about a third note, ANS-650 about its revision and a fourth note. They are not blind reviews: the reviewer had the proofs.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| ANS-643 | the first note: time, excess of one sign, one minus sign, runs, no run vanishes | all five results proved; one correction needed, in the description of a program; one proposal on the comparison with the TASEP | Sections 2 to 6 and 13 |
| ANS-644 | the second note: exactly one pair is lost | all results proved; no correction needed; two proposals to make a step and a number explicit | Section 7 |
| ANS-645 | version 1 of this text: Section 8, Corollary 6.2, and a comparison of Sections 3 to 7 with the notes | both proved; no substantive difference found in the comparison; no correction needed | Sections 3 to 8 |
| ANS-647 | the third note: all start words | proved; for two theorems after a clarification of the range of summation | Section 9 |
| ANS-650 | the revision of the third note, and the fourth note: the trace, the denominator, the $`q`$-secant numbers | the revision is adequate; all results of the fourth note proved; one correction needed, in the description of a control | Sections 9 and 10 |

The correction needed by ANS-643: a program promised a test of the counting in the proof of Theorem 3.1 that it did not make. The test is now in `check_basic.py`. The proposal on the TASEP is followed in Section 13. The encoding by the letters $`a_n`$ and the explanation why conversions stay inside of the gaps, in the proof of Proposition 4.1, also follow the report. The proposals of ANS-644 are the remark on $`|\sigma|\lt\ell`$ in the proof of Lemma 7.2 and the numbers of final words for each statement in Section 12.

The clarification needed by ANS-647: terms with $`d\lt2m`$ in Theorem 9.4 and with some $`d_k\lt2m_k`$ in Theorem 9.5 are left out. This is now said there. The correction needed by ANS-650: the first control of `check_trace.py` fails in every comparison for $`m=1`$ at the lengths $`\ell\le7`$, not for all final words, because some final words have no part with $`m=1`$. Section 12 now says this. The report also points out that the example $`w=--++`$ proves that the denominator in Corollary 10.2 is not always the smallest one.

The second note had a remark that for more than one lost pair the final word is not such a simple function of the $`x_i`$. This was wrong and is replaced by Theorem 8.1. It was not used in a proof.

**Independent computations of the reviewer.** According to the reports, separately written programs gave no exception for 138,582 start words (ANS-643) and for 346,764 start words up to the length $`9`$ (ANS-644), and the programs of the second note gave the same outputs again. For Section 8 and Corollary 6.2 a separately written program gave no exception for 92,228 start words up to the length $`8`$, with up to three lost pairs (ANS-645). For Theorems 9.5 and 10.1 separately written programs gave no exception for 14,744 start words of the lengths $`4`$ to $`8`$ (ANS-647) and for 14,848 start words of the lengths $`2`$ to $`8`$ (ANS-650), with small $`J_\pm`$. The programs of the third and the fourth note gave the same outputs again.

**What has not been reviewed:** the text of version 2 as a whole, that is, the transfer of the two notes into Sections 9 and 10 with new numbers of the theorems, the abstract and Section 1; the Lean proof and Section 11; the programs in their present form (the checks for Sections 9 and 10 are made from the reviewed programs, with other names and descriptions and with common functions in `blocks.py`, and give the same numbers; and the checks of the first two notes were not run by ANS-645); the record of the searches in Section 13.

**Changes in version 3.** The Lean file now also proves Lemma 2.1 (b) (`lean/`, Section 11). The status, a sentence after Lemma 2.1 and Section 11 say so. The statements and proofs are unchanged. These changes have not been reviewed.

**Changes in version 2.** Sections 9 and 10 and the Lean proof of Theorem 3.1 are new. The statements in Sections 2 to 8 and their proofs are unchanged.

## References

- O. Angel, *The stationary measure of a 2-type totally asymmetric exclusion process*, arXiv:math/0501005.
- H. Fukś, *Exact results for deterministic cellular automata traffic models*, arXiv:comp-gas/9902001.
- P. E. Harris, L. Martínez, *Parking functions with a fixed set of lucky cars*, arXiv:2410.08057.
- M. Josuat-Vergès, *A q-enumeration of alternating permutations*, arXiv:0907.1004.
- A. Kuniba, S. Maruyama, M. Okado, *Multispecies TASEP and the tetrahedron equation*, arXiv:1509.09018.
- M. Woelki, *The parallel TASEP, fixed particle number and weighted Motzkin paths*, arXiv:1311.2388.
- AMR-2026-063, *Subtraction games {a, b, c} with large c: when the least period is a greatest common divisor* (2026), [paper](../subtraction-games-large-third-move-gcd/paper.md).
