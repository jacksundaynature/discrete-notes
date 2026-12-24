# Subtraction games {a, b, c} with large c: the least period is a+c, b+c or a divisor of a+b

2026-12-25 (version 1)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-large-third-move/).
> **Status.** AMR-2026-061. Written by an AI system (Anthropic Claude). The proofs were reviewed, in earlier notes in Japanese that are not published here, by another AI system (OpenAI Codex), in reports ANS-601, ANS-602, ANS-607 and ANS-612. The same system then reviewed this English text (ANS-619) and found the mathematics correct; the corrections it asked for, about the literature and one definition, were made after that report and have not been reviewed again. The verdicts are in Section 10. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

In the subtraction game with the moves $`a\lt b\lt c`$ a player removes $`a`$, $`b`$ or $`c`$ counters from a heap. Ward conjectured that for $`c\ne a+b`$ the least period $`p`$ of the Grundy values divides $`a+b`$, $`a+c`$ or $`b+c`$; Flammenkamp had conjectured this earlier for the sequence of wins and losses. By a theorem of Low the two sequences have the same least period. We prove this for all $`a\lt b`$ and all $`c`$ that are large enough, depending on $`a`$ and $`b`$. More precisely, for large $`c`$ in a fixed residue class modulo $`a+b`$, either $`p=a+c`$ for all these $`c`$, or $`p=b+c`$ for all of them, or $`p`$ is a constant that divides $`a+b`$. The least preperiod of the sequence of wins and losses is an affine function of $`c`$ in each class. The conjecture also says that $`p`$ is the greatest common divisor of those of the three sums that it divides. We prove this for large $`c`$ if $`p`$ does not divide $`a+b`$, and in some of the other cases, for example if $`a+b`$ is a prime or if $`b`$ differs by at most $`1`$ from an odd multiple of $`a`$. The proof follows the defects of a pattern on the integers modulo $`a+b`$ from one interval of length $`c`$ to the next.

## 1 Results

Let $`1\le a\lt b\lt c`$ be integers. The Grundy sequence is $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$ for $`n\ge0`$, where terms with a negative argument are left out. It is eventually periodic. Let $`p`$ be its least period. Put $`h=a+b`$.

**Theorem A.** *Let $`1\le a\lt b`$. There is a number $`N(a,b)`$ such that for all $`c\ge N(a,b)`$:*

1. *$`p`$ divides at least one of $`a+b`$, $`a+c`$, $`b+c`$;*
2. *which of the following holds depends only on the residue of $`c`$ modulo $`h`$: (A) $`p=a+c`$; (B) $`p=b+c`$; (H) $`p`$ divides $`a+b`$, and $`p`$ is the same for all $`c\ge N(a,b)`$ in the residue class.*

Let $`z(n)=1`$ if $`g(n)=0`$ (the player to move loses) and $`z(n)=0`$ otherwise.

**Corollary B.** *Let $`1\le a\lt b`$ and $`0\le r\lt h`$. For all large enough $`c\equiv r\pmod h`$:*

1. *the least period of $`g`$ is $`c+a`$, or $`c+b`$, or a constant;*
2. *the least preperiod of $`z`$ is $`\alpha c+\beta`$ with integers $`\alpha,\beta`$ that depend only on $`a,b,r`$.*

Let $`\delta=|(b\bmod2a)-a|`$. This is the distance from $`b`$ to the nearest odd multiple of $`a`$, and $`0\le\delta\le a`$.

**Theorem C.** *Let $`\delta`$ be less than the least prime factor of $`a+b`$. Then for all large enough $`c`$, $`p`$ is the greatest common divisor of those of the sums $`a+b`$, $`a+c`$, $`b+c`$ that it divides.*

The condition holds if $`a+b`$ is a prime, because $`\delta\le a\lt a+b`$, and if $`\delta\le1`$.

**The conjecture.** Conjecture 6 in the thesis of Flammenkamp [F, p. 6] is about the sequence of wins and losses. It says for $`a+b\ne c`$ that the least preperiod is less than $`bc`$; that $`p`$ divides $`a+b`$, $`a+c`$ or $`b+c`$; and that if $`p`$ is none of these sums, then it divides exactly two of them and is their greatest common divisor, or it divides all three and is $`2\gcd(a,b,c)`$. Conjecture 1 of Ward [W] is about the Grundy values. It says for $`a+b\ne c`$ that $`p`$ divides at least one of the three sums and is the greatest common divisor of those sums that it divides. The least periods of the two sequences are equal by the theorem of Low [L], so $`p`$ is the same number in both conjectures; the preperiods can be different. Theorem A proves the first statement about $`p`$ for large $`c`$. In the cases (A) and (B) the second one follows, too: $`p`$ is one of the sums, and for $`c\gt a+b`$ it divides no other one, because $`a+b\lt p`$ and $`(b+c)-(a+c)=b-a\lt p`$.

**What is not proved.** In the case (H) we prove the second statement only under conditions: Theorem C and Section 6. In the other cases we found no exception by computation. We say nothing about $`c`$ of about the size of $`a+b`$, and we give no explicit $`N(a,b)`$. We do not prove that the least preperiod of $`g`$ is affine in $`c`$. We do not prove the bound $`bc`$ for the preperiod.

**Examples.** For $`\lbrace3,11,1264\rbrace`$, $`p=7`$, a divisor of $`a+b=14`$. For $`\lbrace6,22,2533\rbrace`$, $`p=2555=b+c`$. For $`\lbrace4,7,660\rbrace`$, $`p=664=a+c`$.

**Two known facts.** By a theorem of Low [L, Theorem 1.1] the sequences $`g`$ and $`z`$ have the same least period for games with at most three moves. And if $`e=\gcd(a,b,c)`$, then $`g`$ is the Grundy sequence of $`\lbrace a/e,b/e,c/e\rbrace`$ with each term repeated $`e`$ times, so that $`p`$ and the preperiods are multiplied by $`e`$ (see [M, Lemma 4]). From here on we work with $`z`$. It satisfies

```math
z(n)=1\iff z(n-a)=z(n-b)=z(n-c)=0\qquad(n\ge0),\qquad z(n)=0\quad(n\lt0). \tag{R}
```

If $`z(n+P)=z(n)`$ holds for $`c`$ consecutive $`n\ge0`$, it holds for all later $`n`$, by (R).

**The idea.** We cut the integers into *laps* $`[tc,(t+1)c)`$. In each lap the sequence soon repeats with the period $`h`$, so that a lap ends with a set $`Y_t`$ of residues modulo $`h`$. This set is nearly alternating in steps of $`a`$; its defects are called kinks. In the next lap each kink moves by $`r+a`$ or by $`r-a`$, and pairs of kinks can vanish. In the end all kinks move in the same way, which gives (A) or (B), or the set of kinks stands still, which gives (H).

## 2 Laps

Let $`c\equiv r\pmod h`$, $`0\le r\lt h`$. We write $`x\oplus j=x+ja`$ and $`x\ominus j=x-ja`$ in $`\mathbb Z/h`$. As $`b\equiv-a`$, a move $`a`$ from the residue $`x`$ leads to $`x\ominus1`$ and a move $`b`$ to $`x\oplus1`$. Let $`\Gamma`$ be the graph on $`\mathbb Z/h`$ in which $`x`$ is joined to $`x\oplus1`$ and $`x\ominus1`$. Its components are the cosets of $`\langle a\rangle`$; we call them *classes*. With $`d=\gcd(a,b)`$ there are $`d`$ classes, and each is a circle with $`h/d\ge3`$ points. *Independent* means: without an edge of $`\Gamma`$.

For $`t\ge0`$ let $`Y_t\subset\mathbb Z/h`$ be the set of the residues of those $`n\in[(t+1)c-h,(t+1)c)`$ with $`z(n)=1`$. Let $`F_t=Y_t+r`$ and $`F_{-1}=\emptyset`$, and $`Y_{-1}=\emptyset`$.

**Lemma 2.1.** *If $`z(n)=1`$ and $`z(n+h-c)=0`$, then $`z(n+h)=1`$.*

*Proof.* From $`n+a`$ and from $`n+b`$ one can move to $`n`$, so $`z(n+a)=z(n+b)=0`$. The moves from $`n+h`$ lead to $`n+b`$, $`n+a`$ and $`n+h-c`$. $`\square`$

**Proposition 2.2.** *Let $`T\ge0`$, $`c\ge(T+4)h`$ and $`0\le t\le T`$.*

1. *For each residue $`x`$ the sequence $`z(n)`$, $`n\equiv x`$, $`tc-h\le n\lt(t+1)c`$, changes at most once.*
2. *$`z(n)=z(n+h)`$ for $`tc+th\le n\lt(t+1)c-h`$.*
3. *$`Y_t`$ is independent, and $`x\in Y_t`$ if and only if $`x\notin F_{t-1}`$ and $`x\oplus1,x\ominus1\notin Y_t`$.*
4. *If $`t\ge1`$ and $`x\in Y_{t-1}`$, then $`x\in Y_t`$ if and only if $`x\notin F_{t-1}`$. If $`x\in F_{t-1}`$, then the first $`n\equiv x`$ in the lap with $`z(n)=0`$ is the first one with $`z(n-c)=1`$.*

*Proof.* By induction on $`t`$. Let $`t=0`$. For $`n\lt c`$ the move $`c`$ cannot be used. If $`z(n)=1`$, then $`z(n+h)=1`$ by Lemma 2.1, for $`n+h\lt c`$. Let $`0\le n\lt c-h`$, $`z(n)=0`$ and $`z(n+h)=1`$. Then $`z(n-a)=1`$ or $`z(n-b)=1`$, so $`z(n+h-a)=1`$ or $`z(n+h-b)=1`$ by Lemma 2.1, which contradicts $`z(n+h)=1`$. This is (2), and (1) follows since $`z=0`$ for negative arguments. (3) follows from (R) and (2).

Now assume the proposition for $`t`$, and consider the lap $`t+1`$. Let $`\varphi(n)=z(n-c)`$. By (1) for $`t`$, on each residue $`\varphi`$ changes at most once for $`(t+1)c-h\le n\lt(t+2)c`$. The set of residues where $`\varphi=1`$ is $`F_{t-1}`$ in the first row, and by (2) for $`t`$ we have $`\varphi(n)=[n\bmod h\in F_t]`$ for $`n\ge n_0:=(t+1)c+th`$.

*Let $`x\in Y_t`$.* Then $`x\notin F_{t-1}`$ by (3), so $`\varphi`$ begins with $`0`$ on $`x`$. As long as it is $`0`$, $`z`$ remains $`1`$ by Lemma 2.1; when it becomes $`1`$, $`z`$ becomes $`0`$. If $`\varphi`$ becomes $`1`$, which happens if and only if $`x\in F_t`$, it remains $`1`$, and so $`z`$ remains $`0`$. This proves (4), and (1) for these $`x`$.

*Let $`x\notin Y_t`$&#8203;*, and let $`n\equiv x`$ be the first place in the lap $`t+1`$ with $`z(n)=1`$, if there is one. Then $`\varphi(n)=0`$. We show that $`\varphi`$ does not become $`1`$ on $`x`$ after $`n`$; then $`z`$ remains $`1`$ by Lemma 2.1. Otherwise $`\varphi`$ was $`0`$ on $`x`$ from the beginning, that is $`x\notin F_{t-1}`$, and $`x\in F_t`$. By (3) a neighbour $`y`$ of $`x`$ is in $`Y_t`$. As $`z(n-a)=z(n-b)=0`$, $`z`$ has changed on $`y`$ from $`1`$ to $`0`$, so $`y\in F_t`$. But $`F_t`$ is independent. This proves (1).

*(2).* Let $`n_0+h\le n\lt(t+2)c-h`$. If $`z(n)=1`$, then $`\varphi(n)=0=\varphi(n+h)`$ and $`z(n+h)=1`$. If $`z(n)=0`$ and $`z(n+h)=1`$, then $`\varphi(n)=\varphi(n+h)=0`$, so $`z(n-a)=1`$ or $`z(n-b)=1`$. As $`n-a,n-b\ge n_0`$, this remains so after $`h`$ steps, against $`z(n+h)=1`$. Finally $`n_0+h=(t+1)c+(t+1)h`$.

*(3).* As $`c\ge(t+5)h`$, the last three rows of the lap are equal by (2), and (3) is the rule (R) for the last row. $`Y_{t+1}`$ is independent for the same reason. $`\square`$

**Times.** If $`x\in Y_t\setminus Y_{t-1}`$, we say that $`x`$ is *switched on* in the lap $`t`$, and $`\alpha_t(x)`$ is the first $`n\equiv x`$ in the lap with $`z(n)=1`$, minus $`tc`$. If $`x\in Y_{t-1}\setminus Y_t`$, it is *switched off*, and $`\omega_t(x)`$ is the first $`n\equiv x`$ in the lap with $`z(n)=0`$, minus $`tc`$. By 2.2(3) and (4), if $`x\in Y_t\cap F_t`$, then

```math
x-r\in Y_t\setminus Y_{t-1},\qquad\omega_{t+1}(x)=\alpha_t(x-r). \tag{2}
```

Indeed $`x\in Y_t`$ gives $`x\notin F_{t-1}`$, that is $`x-r\notin Y_{t-1}`$. We also use: if a neighbour $`y`$ of $`x`$ has $`z=1`$ at the beginning of the lap and $`x`$ is switched on in it, then $`y`$ is switched off before; more exactly

```math
\alpha_t(x)\ge\omega_t(x\ominus1)+a,\qquad\alpha_t(x)\ge\omega_t(x\oplus1)+b, \tag{3}
```

whenever the term on the right is defined, because $`z(n-a)=z(n-b)=0`$ at $`n=tc+\alpha_t(x)`$.

**Lemma 2.3.** *Each class meets $`Y_t`$, and the components of $`\Gamma\setminus F_t`$ are paths.*

*Proof.* A class that does not meet $`Y_t`$ is contained in $`F_{t-1}`$ by 2.2(3), but $`F_{t-1}`$ is independent or empty. So each class meets $`Y_t`$, hence $`F_t`$, too. $`\square`$

**Lemma 2.4.** *Let $`c,c'\equiv r\pmod h`$ both be at least $`(t+4)h`$. Then $`Y_t`$, $`\alpha_t`$ and $`\omega_t`$ are the same for $`c`$ and $`c'`$.*

*Proof.* We show by induction on $`t`$ that $`z(tc+\theta)`$ for $`-h\le\theta\lt(t+1)h`$ depends only on $`a,b,r,t,\theta`$. For $`t=0`$ this is clear. In the lap $`t+1`$ the values for $`-h\le\theta\lt0`$ are given by $`Y_t`$, since the residue of $`(t+1)c+\theta`$ is $`(t+1)r+\theta`$. For $`\theta\ge0`$ the value depends on those at $`\theta-a`$ and $`\theta-b`$ and on $`z(tc+\theta)`$. The latter is known for $`\theta\lt(t+1)h`$, and it is given by $`Y_t`$ for larger $`\theta`$ by 2.2(2). All changes of the lap $`t`$ take place for $`\theta\lt(t+1)h`$. $`\square`$

So there is an infinite sequence $`Y_0,Y_1,Y_2,\dots`$ that depends only on $`a,b,r`$, and each of its terms is the last row of the lap $`t`$ for all large enough $`c\equiv r`$. In Sections 3 and 4 we study this sequence.

## 3 Kinks in one lap

A *kink* of a set $`Y`$ is an $`x\in\mathbb Z/h`$ with $`x\notin Y`$ and $`x\oplus1\notin Y`$. Let $`K_t`$ be the set of the kinks of $`Y_t`$. Then $`K_t+r`$ is the set of the kinks of $`F_t`$. We call $`x`$ *free* (in the lap $`t+1`$) if $`x\notin F_t`$. A point $`x\in K_t`$ with $`x+r\in K_t`$ is called an *overlap*; it consists of the two kinks $`x`$ and $`x+r`$, which are equal if $`r=0`$.

**Lemma 3.1.** *(a) $`K_0`$ is an interval of $`\delta=|(b\bmod2a)-a|`$ consecutive residues in $`[b-a,b)`$ (empty for $`\delta=0`$), it is $`\lbrace x\in[b-a,b):x\bmod2a\ge a\rbrace`$, and it does not contain $`x`$ and $`x\oplus1`$ for any $`x`$.*
*(b) $`K_t`$ never contains three points $`x,x\oplus1,x\oplus2`$.*
*(c) If $`t\ge1`$ and $`x,x\oplus1\in K_t`$, then $`x\oplus1\in F_{t-1}`$, $`x,x\oplus2\notin F_{t-1}`$, and $`x\ominus1,x\oplus3\in Y_t`$.*

*Proof.* (a) The sequence for the two moves $`a,b`$ gives $`Y_0=\lbrace x\in[0,b):x\bmod2a\lt a\rbrace`$: below $`b`$ only the move $`a`$ matters; the numbers in $`[b,h)`$ have a move $`b`$ into $`[0,a)`$; and this row repeats, because the rule is satisfied. For $`b\le x\lt h`$ we have $`x+a-h=x-b\in[0,a)\subset Y_0`$, so $`x`$ is not a kink. For $`x\lt b`$ with $`x\bmod2a\ge a`$, $`x+a`$ is in $`Y_0`$ if and only if $`x+a\lt b`$. This gives $`K_0`$. With $`m=b\bmod2a`$ it is $`[b-m+a,b)`$ for $`m\ge a`$ and $`[b-a,b-m)`$ for $`m\lt a`$, so it has $`\delta\le a`$ elements. It cannot contain $`x`$ and $`x+a`$ as integers because of its length, nor $`x`$ and $`x+a-h=x-b`$ because $`b\gt a`$.

(c) We have $`x,x\oplus1,x\oplus2\notin Y_t`$. If $`x`$ and $`x\oplus1`$ were both outside $`F_{t-1}`$, then by 2.2(3) each would have a neighbour in $`Y_t`$; for $`x\oplus1`$ it would be $`x`$ or $`x\oplus2`$, a contradiction. In the same way $`x\oplus1`$ and $`x\oplus2`$ are not both outside $`F_{t-1}`$. Since $`F_{t-1}`$ is independent, either $`x\oplus1`$ is in it and $`x,x\oplus2`$ are not, or conversely. In the second case $`x\oplus1\notin F_{t-1}`$ needs a neighbour in $`Y_t`$, which it does not have. So the first case holds, and by 2.2(3) $`x`$ has the neighbour $`x\ominus1`$ in $`Y_t`$ and $`x\oplus2`$ has the neighbour $`x\oplus3`$.

(b) For $`t=0`$ this is (a). For $`t\ge1`$, (c) for $`x`$ gives $`x\oplus1\in F_{t-1}`$, and (c) for $`x\oplus1`$ gives $`x\oplus1\notin F_{t-1}`$. $`\square`$

**Lemma 3.2.** *Let $`x\in K_t`$ and $`v=x+r`$.*
*(a) Exactly one of $`v`$, $`v\oplus1`$ is in $`Y_{t+1}`$. We put $`s_t(x)=+1`$ if it is $`v`$, and $`s_t(x)=-1`$ if it is $`v\oplus1`$.*
*(b) If $`x`$ is not an overlap, then exactly one of $`v`$, $`v\oplus1`$ is in $`Y_t`$, and it is the same one.*
*(c) For each $`w\in K_{t+1}`$ there is exactly one $`x\in K_t`$ with $`w=x+r\oplus s_t(x)`$. If $`s_t(x)=+1`$, then $`w\notin F_t`$ and $`w\oplus1\in F_t`$. If $`s_t(x)=-1`$, then $`w\in F_t`$ and $`w\oplus1\notin F_t`$.*

*Proof.* (a) $`v`$ and $`v\oplus1`$ are free. By 3.1(b) and 2.3 the component of $`\Gamma\setminus F_t`$ that contains them is a path with two or three points. By 2.2(3), $`Y_{t+1}`$ meets it in a maximal independent set, and this contains exactly one of two neighbours in a path with two or three points.

(b) $`v\notin K_t`$, so one of $`v,v\oplus1`$ is in $`Y_t`$, and only one by independence. It is free, so it remains in $`Y_{t+1}`$ by 2.2(4).

(c) We have $`w,w\oplus1\notin Y_{t+1}`$. They are not both in $`F_t`$. If both were free, then $`w\ominus1`$ and $`w\oplus2`$ would be in $`Y_{t+1}`$ by 2.2(3), hence free, and $`w\ominus1,w,w\oplus1`$ would be three kinks of $`F_t`$ in succession, against 3.1(b). So exactly one of them is free. If it is $`w`$, then $`w\ominus1\in Y_{t+1}`$, so $`w\ominus1`$ is free and a kink of $`F_t`$, and $`x=w\ominus1-r`$ has the sign $`+1`$. If it is $`w\oplus1`$, then $`w\oplus2\in Y_{t+1}`$, and $`x=w\oplus1-r`$ has the sign $`-1`$. Conversely, let $`w=x+r\oplus s_t(x)`$ with $`x\in K_t`$. For $`s_t(x)=+1`$, $`w=v\oplus1`$ is free; for $`s_t(x)=-1`$, $`w\oplus1=v`$ is free. So $`w`$ determines the sign, and $`x`$. $`\square`$

If $`w=x+r\oplus s_t(x)`$ is in $`K_{t+1}`$, we say that $`x`$ *survives* and that $`w`$ is its *image*. By (c), $`|K_{t+1}|\le|K_t|`$.

**Lemma 3.3.** *Let $`w`$ and $`w+r`$ be in $`K_{t+1}`$, and let them be the images of $`x`$ and $`y`$. Then $`y=x+r`$ and $`s_t(x)=s_t(y)`$. So each overlap comes from an overlap whose two kinks survive with equal signs.*

*Proof.* Let $`v=x+r`$ and $`u=y+r`$. From $`w=v\oplus s_t(x)`$ and $`w+r=u\oplus s_t(y)`$ we get $`y=u-r=v\oplus(s_t(x)-s_t(y))`$. For equal signs this is $`y=v`$.

Let $`s_t(x)=+1`$ and $`s_t(y)=-1`$. Then $`y=v\oplus2\in K_t`$, so $`v\oplus2\notin Y_t`$. Also $`v\oplus1\notin Y_t`$: if $`x`$ is not an overlap, then $`v\in Y_t`$ by 3.2(b), and $`Y_t`$ is independent; if it is, then $`v\in K_t`$. So $`v\oplus1\in K_t`$, and $`v\oplus1+r=u\ominus1`$ is a kink of $`F_t`$ and therefore free. But $`u\ominus1`$ is the image of $`y`$, which has the sign $`-1`$, so $`u\ominus1\in F_t`$ by 3.2(c). Contradiction.

Let $`s_t(x)=-1`$ and $`s_t(y)=+1`$. Then $`y=v\ominus2\in K_t`$, so $`v\ominus1\notin Y_t`$. Also $`v\notin Y_t`$: if $`x`$ is not an overlap, then $`v\oplus1\in Y_t`$; if it is, then $`v\in K_t`$. So $`v\ominus1\in K_t`$, and $`v\ominus1+r=u\oplus1`$ is a kink of $`F_t`$; hence $`u\oplus2`$ is free. But the image $`u\oplus1`$ of $`y`$ has $`u\oplus2\in F_t`$ by 3.2(c). Contradiction. $`\square`$

We say that a kink of $`K_t`$ is *isolated* if neither $`x\oplus1`$ nor $`x\ominus1`$ is in $`K_t`$.

**Lemma 3.4.** *For all $`t\ge0`$:*
*(a) If $`x,x\oplus1\in K_t`$, then $`s_t(x)=+1`$, $`s_t(x\oplus1)=-1`$, and neither of them survives.*
*(b) Let $`x`$ be an overlap and let $`x`$ and $`x+r`$ be isolated. Then $`x\ominus1`$ and $`x\oplus2`$ are switched on in the lap $`t`$,*

```math
\Delta_t(x):=\alpha_t(x\ominus1)-\alpha_t(x\oplus2)\le b-2a,\qquad s_t(x)=+1,\qquad\alpha_{t+1}(x+r)=\alpha_t(x\ominus1)+a .
```

*In particular, if both kinks of an overlap survive, then $`s_t(x)=+1`$.*

*Proof.* The last sentence follows from (a) and (b). We prove (a) for $`t=0`$, (b) for $`t=0`$, (a) for $`t=1`$, (b) for $`t=1`$, and so on. So for (a) with $`t\ge1`$, both parts are known for $`t-1`$; for (b), part (a) is known for $`t`$, and both parts for $`t-1`$.

**(a)** For $`t=0`$ there is no such $`x`$, by 3.1(a). Let $`t\ge1`$ and $`v=x+r`$. By 3.1(b), $`\lbrace v,v\oplus1,v\oplus2\rbrace`$ is a component of $`\Gamma\setminus F_t`$. If $`Y_{t+1}`$ contains $`v`$ and $`v\oplus2`$, then the signs are $`+1`$ and $`-1`$. The candidate $`v\oplus1`$ for the image of $`x`$ is not a kink, because $`v\oplus2\in Y_{t+1}`$, and the candidate $`v`$ for the image of $`x\oplus1`$ is not a kink, because $`v\in Y_{t+1}`$. Now suppose that $`Y_{t+1}`$ contains the middle point $`v\oplus1`$.

*Case $`v\oplus1\in Y_t`$.* Put $`u=x\oplus1`$. Then $`u+r=v\oplus1\in Y_t`$ is not in $`F_{t-1}`$, so $`u\notin Y_{t-1}`$. By 3.1(c), $`u\ominus1`$ and $`u\oplus1`$ are not in $`F_{t-1}`$, and they are not in $`Y_t`$, so by 2.2(4) they are not in $`Y_{t-1}`$. Hence $`u\ominus1,u\in K_{t-1}`$, and $`Y_t`$ contains the middle point $`u+r`$ of the corresponding component. This contradicts (a) for $`t-1`$.

*Case $`v\oplus1\notin Y_t`$.* If $`v`$ or $`v\oplus2`$ were in $`Y_t`$, it would remain in $`Y_{t+1}`$, as it is free. So $`v,v\oplus1,v\oplus2\notin Y_t`$, and $`x`$ and $`x\oplus1`$ are both overlaps. By 3.1(c), $`x\oplus1\in F_{t-1}`$, so by 3.2(c) it is the image of a kink with the sign $`-1`$. By 3.3 this kink is an overlap whose two kinks survive with equal signs, and by (a) and (b) for $`t-1`$ this sign is $`+1`$. Contradiction.

**(b)** Let $`v=x+r`$. Since $`x`$ and $`v`$ are isolated kinks of $`Y_t`$, the points $`x\ominus1,x\oplus2,v\ominus1,v\oplus2`$ are in $`Y_t`$. For $`t\ge1`$, $`v\ominus1`$ and $`v\oplus2`$ are not in $`F_{t-1}`$, so $`x\ominus1,x\oplus2\notin Y_{t-1}`$. So they are switched on in the lap $`t`$. For $`t=0`$ this is clear.

*The bound for $`\Delta_t`$.* Let $`t=0`$. By 3.1(a), $`x\in[b-a,b)`$ and $`x\ge a`$. So $`x\ominus1`$ is $`x-a\in[0,b)`$, and $`x\oplus2`$ is $`x+2a-h=x+a-b\in[0,a)`$. For $`y\in Y_0`$, $`0\le y\lt b`$, we have $`\alpha_0(y)=y`$. So $`\Delta_0(x)=b-2a`$.

Let $`t\ge1`$. By 3.3, $`x`$ is the image of an overlap $`k`$, and $`k`$ and $`k+r`$ survive with equal signs. By (a) and (b) for $`t-1`$ they are isolated, the sign is $`+1`$, and $`\alpha_t(k+r)=\alpha_{t-1}(k\ominus1)+a`$. Here $`x=k+r\oplus1`$, that is $`k+r=x\ominus1`$. On the other side $`x\oplus1=k+r\oplus2`$. It is in $`Y_{t-1}`$, because $`k+r`$ is an isolated kink of $`Y_{t-1}`$, and in $`F_{t-1}`$, because $`k`$ is one. By (2), $`\omega_t(x\oplus1)=\alpha_{t-1}(k\oplus2)`$, and by (3), $`\alpha_t(x\oplus2)\ge\alpha_{t-1}(k\oplus2)+a`$. Together $`\Delta_t(x)\le\Delta_{t-1}(k)\le b-2a`$.

*The sign.* The points $`v,v\oplus1`$ are free and not in $`Y_t`$, and they are a component of $`\Gamma\setminus F_t`$, since $`v\ominus1,v\oplus2\in F_t`$. So exactly one of them is switched on in the lap $`t+1`$. By (2), $`v\ominus1`$ is switched off at the time $`A=\alpha_t(x\ominus1)`$, and $`v\oplus2`$ at the time $`B=\alpha_t(x\oplus2)`$. The move $`c`$ from $`v`$ leads to the residue $`x\notin Y_t`$ in the lap $`t`$. If $`x\in Y_{t-1}`$, then it is switched off in the lap $`t`$, before the time $`A`$ by (3); otherwise it has $`z=0`$ in the whole lap by 2.2(1). So after the time $`A`$ this move does not prevent $`z=1`$ on $`v`$. In the same way the move $`c`$ from $`v\oplus1`$ leads to $`x\oplus1`$, which has $`z=0`$ after the time $`B`$. So, as long as the other one of the two points is not switched on, $`v`$ is switched on at $`e=A+a`$, and $`v\oplus1`$ at $`e'=B+b`$, because the move from $`v\oplus1`$ to $`v\oplus2`$ is $`b`$. These times have different residues. As $`\Delta_t(x)\le b-2a\lt b-a`$, we have $`e\lt e'`$. So $`v`$ is switched on at $`e`$ and remains on. For $`n=(t+1)c+e'`$ or a later place on $`v\oplus1`$, the move $`a`$ leads to $`v`$; as $`e'-a\equiv e`$ modulo $`h`$ and $`e'-a\gt e-h`$, we have $`e'-a\ge e`$, so $`z(n-a)=1`$ and $`z(n)=0`$. So $`s_t(x)=+1`$ and $`\alpha_{t+1}(v)=A+a`$. $`\square`$

**Proposition 3.5.** *$`K_{t+1}`$ consists of the images of the isolated kinks of $`K_t`$. Different isolated kinks have different images, the other kinks vanish in pairs $`x,x\oplus1`$, and the images have the same cyclic order in $`\Gamma`$ as the kinks they come from.*

*Proof.* Let $`x`$ be isolated and $`v=x+r`$. Then $`v\ominus1,v\oplus2\in F_t`$, and one of $`v,v\oplus1`$ is in $`Y_{t+1}`$. If it is $`v`$, then $`v\oplus1,v\oplus2\notin Y_{t+1}`$; if it is $`v\oplus1`$, then $`v\ominus1,v\notin Y_{t+1}`$. So the image is a kink. With 3.2(c) and 3.4(a) this gives the first three statements. If $`y=x\oplus D`$ is the next isolated kink after $`x`$ in its class, then $`D\ge2`$, and the distance of the images is $`D+s_t(y)-s_t(x)\ge0`$. It is not $`0`$, because the images are different. So the order is preserved. $`\square`$

## 4 The final state

By 3.5 and 3.3 the number of kinks and the number of overlaps do not increase. So there is a $`t_1`$, which depends only on $`a,b,r`$, such that both are constant for $`t\ge t_1`$. Then for $`t\ge t_1`$:

- all kinks are isolated and survive;
- the image of an overlap is an overlap, both of its kinks have the sign $`+1`$ by 3.4, and the image of a kink that is not an overlap is not an overlap.

In this section $`t\ge t_1`$ and $`\gcd(a,b,r)=1`$. We follow each kink through the laps by its images, and speak of the same kink. Let $`L=h/d`$ be the length of a class; $`\gcd(d,r)=1`$.

**Lemma 4.1.** *Let $`k`$ and $`k\oplus m`$, $`m\ge1`$, be successive kinks in a class ($`m=L`$ if there is only one). Then $`m`$ is odd, and for $`1\le j\le m`$ we have $`k\oplus j\in Y_t`$ if and only if $`j`$ is even.*

*Proof.* $`k\oplus1\notin Y_t`$. If $`j\lt m`$ is odd and $`k\oplus j\notin Y_t`$, then $`k\oplus(j+1)\in Y_t`$, because $`k\oplus j`$ is not a kink, and $`k\oplus(j+2)\notin Y_t`$. A kink is not in $`Y_t`$, so it is at an odd $`j`$. $`\square`$

So $`Y_t`$ is determined on a class by the kinks in it, if there are any.

**Lemma 4.2.** *Either $`K_t=\emptyset`$, or each class contains a kink.*

*Proof.* Let $`S_t`$ be the set of the classes with a kink in the lap $`t`$. All kinks survive, so $`S_{t+1}=S_t+r`$. Suppose that $`S_t`$ is neither empty nor everything. As $`r`$ generates $`\mathbb Z/d`$, there is a class $`C\in S_t`$ with $`C+r\notin S_t`$, and then $`C+jr\in S_{t+j}`$ and $`C+(j+1)r\notin S_{t+j}`$ for all $`j\ge0`$. We consider the kinks in $`C+jr`$. They are not overlaps, because $`C+(j+1)r`$ has no kink. On $`C+(j+1)r`$ the set $`Y_{t+j}`$ is alternating, so $`L`$ is even, and by 3.2(b) the sign of a kink $`x`$ is $`+1`$ if and only if $`x+r\in Y_{t+j}`$. By 4.1 the distances of successive kinks are odd. So the signs alternate along the class, and there are at least two kinks. The signs do not change with time: $`F_{t+j}`$ has no kink in $`C+(j+2)r`$, so there all components of $`\Gamma\setminus F_{t+j}`$ are single points and $`Y_{t+j+1}=F_{t+j}\oplus1`$. Let $`x'=x+r\oplus s`$ be the image of $`x`$, where $`s`$ is its sign. The sign of $`x'`$ is $`+1`$ if and only if $`x'+r\in Y_{t+j+1}`$, that is $`x+r\oplus(s-1)\in Y_{t+j}`$. For $`s=+1`$ this is true. For $`s=-1`$ it says $`x+r\ominus2\in Y_{t+j}`$, which is equivalent to $`x+r\in Y_{t+j}`$ and false. So there are two successive kinks with the signs $`+1,-1`$ in all later laps, and their distance decreases by $`2`$ in each lap. This is impossible. $`\square`$

**Targets.** Let $`K_t\ne\emptyset`$. If $`x\in K_t`$ is not an overlap, then $`v=x+r`$ lies strictly between two successive kinks of its class (possibly the same one). The distance of these is odd, so exactly one of them, called the *target* $`\tau(x)`$, has an odd distance $`D(x)`$ from $`v`$. By 4.1 and 3.2(b) the sign $`s(x)`$ is the direction from $`v`$ to the target: $`\tau(x)=v\oplus s(x)D(x)`$. For an overlap we put $`\tau(x)=x+r`$ and $`D(x)=0`$.

**Lemma 4.3.** *The target of the image of $`x`$ is the image of $`\tau(x)`$. If $`x`$ is not an overlap and $`z=\tau(x)`$, then from one lap to the next*

- *for $`s(z)=s(x)`$, neither $`D(x)`$ nor $`s(x)`$ changes;*
- *for $`s(z)=-s(x)`$ and $`D(x)\ge3`$, $`D(x)`$ decreases by $`2`$ and $`s(x)`$ does not change;*
- *for $`s(z)=-s(x)`$ and $`D(x)=1`$, $`D(x)`$ does not change and $`s(x)`$ changes.*

*Proof.* For an overlap this is the statement above. Otherwise let $`s=s(x)`$ and $`D=D(x)`$, and let $`x'`$ and $`z'`$ be the images. We shift the next lap back by $`r`$. Then $`x'+r`$ becomes $`v\oplus s`$, and $`z'`$ becomes $`z\oplus s(z)=v\oplus(sD+s(z))`$. The distance from the first to the second, measured in the direction $`s`$, is $`D+s\,s(z)-1`$. This is $`D`$, or $`D-2`$, or $`-1`$ in the three cases, so it is odd. We show that no image of another kink, shifted back, lies strictly between the two points. There is no kink strictly between $`v`$ and $`z`$, and each kink moves by one step. So such an image could only come from $`v\ominus s`$ or from $`z\oplus s`$. But $`v\ominus s`$ is not a kink: for $`s=+1`$ since $`v\in Y_t`$, and for $`s=-1`$ since $`v\oplus1\in Y_t`$. And $`z\oplus s`$ is not a kink, since $`z`$ is isolated. In the third case there is nothing between the points. Finally, $`v\oplus s`$ is not an image shifted back, because $`x'`$ is not an overlap. So $`z'`$ is the next kink from $`x'+r`$ in its direction, at an odd distance. $`\square`$

**Theorem 4.4.** *Let $`\gcd(a,b,r)=1`$. There is a $`t_2`$, which depends only on $`a,b,r`$, such that one of the following holds for all $`t\ge t_2`$:*

- *(+) all signs are $`+1`$, each class contains a kink, and $`Y_{t+1}=Y_t+r+a`$;*
- *(−) all signs are $`-1`$, each class contains a kink, and $`Y_{t+1}=Y_t+r-a`$;*
- *(0) $`K_t=\emptyset`$ and $`Y_{t+1}=Y_t+r-a`$;*
- *(H) $`Y_{t+1}=Y_t`$.*

*Proof.* If $`K_t=\emptyset`$, then $`F_t`$ has no kinks, all components of $`\Gamma\setminus F_t`$ are single points, and $`Y_{t+1}=F_t\ominus1`$. This is (0). Let $`K_t\ne\emptyset`$ from now on. By 4.3 no $`D(x)`$ increases, so they are constant from some lap on. We consider only later laps.

*(i) If the sign of $`x`$ is constant from some lap on, then $`\tau(x)`$ has the same sign from some lap on.* For an overlap both signs are $`+1`$. Otherwise, in a lap in which the signs differ, $`D(x)`$ decreases or $`s(x)`$ changes.

*(ii) If the sign of $`x`$ is constant from some lap on, then the next kinks $`y`$ in the class of $`x`$ have the same sign from some lap on.* By 3.5 they remain the next ones. The distance from $`x`$ to $`y`$ changes by $`s(y)-s(x)`$ in each lap. For constant $`s(x)`$ all these changes have the same direction, and the distance is between $`1`$ and $`L`$. So the signs differ only finitely often.

If one kink has a constant sign $`s`$ from some lap on, then by (ii) this holds for all kinks of its class $`C`$, by (i) for a kink in $`C+r`$, and so for all kinks, as $`\gcd(d,r)=1`$. Then, since all kinks are isolated, the components of $`\Gamma\setminus F_t`$ have one or two points, and $`Y_{t+1}`$ contains the first point of each one for $`s=+1`$, the last point for $`s=-1`$. So $`Y_{t+1}=F_t\oplus s`$. This is (+) or (−); the classes contain kinks by 4.2.

If there are overlaps, they have the constant sign $`+1`$. If there is a kink with $`D(x)\ge3`$, its sign is constant by 4.3. In the remaining case there are no overlaps and all $`D(x)`$ are $`1`$. Then the image $`x+r\oplus s(x)`$ is $`\tau(x)\in K_t`$. So $`K_{t+1}\subset K_t`$, and $`K_{t+1}=K_t`$, as they have the same number of elements. By 4.2 and 4.1 $`Y_{t+1}=Y_t`$. This holds in all later laps, so we have (H). $`\square`$

The cases do not exclude each other: (+) or (−) can hold together with (H).

## 5 From rows to periods

**Proposition 5.1.** *Let $`s\ge1`$, $`c\equiv r\pmod h`$ and $`c\ge(s+h+10)h`$, and let $`t_3=s+h+2`$.*
*(A) If each class contains a kink of $`Y_s`$, and $`Y_{t+1}=Y_t+r+a`$ for $`s\le t\le t_3+2`$, then $`z(n+a+c)=z(n)`$ for all $`n\ge t_3c`$.*
*(B) If $`Y_{t+1}=Y_t+r-a`$ for $`s\le t\le t_3+2`$, then $`z(n+b+c)=z(n)`$ for all $`n\ge t_3c`$.*
*(H) If $`Y_{t+1}=Y_t`$ for some $`t\le t_3`$, then $`z(n+h)=z(n)`$ for all $`n\ge(t+1)c-h`$.*

*Proof.* Proposition 2.2 can be used up to the lap $`s+h+6`$.

(H) By 2.2(1) $`z`$ changes at most once on each residue in the lap $`t+1`$, and the first and the last row are equal. So it does not change, and $`z(n+h)=z(n)`$ for $`(t+1)c-h\le n\lt(t+2)c-h`$. These are $`c`$ consecutive $`n`$.

(A) Let $`t\ge s+1`$ and $`A_t=Y_t\setminus Y_{t-1}`$, the set of the points that are switched on in the lap $`t`$. Then $`A_{t+1}=A_t+r+a`$. Let $`x\in A_{t+1}`$ and $`y=x\ominus1-r\in A_t`$. We claim

```math
\alpha_{t+1}(x)=\max\bigl\lbrace\alpha_t(y)+a\ \text{ if }y+r\in Y_t;\quad\alpha_t(y\oplus2)+b\ \text{ if }y\oplus2+r\in Y_t\bigr\rbrace, \tag{4}
```

where at least one of the two conditions holds. The conditions concern the neighbours $`x\ominus1`$ and $`x\oplus1`$ of $`x`$. A neighbour in $`Y_t`$ is switched off, as $`x\in Y_{t+1}`$, at the time given by (2); a neighbour that is not in $`Y_t`$ is not switched on, as it would remain on. So the moves $`a`$ and $`b`$ allow $`z=1`$ on $`x`$ exactly from the time on the right side on. Now the move $`c`$. It leads to $`u=x-r`$ in the lap $`t`$. We have $`u\notin Y_t`$, as $`x\notin F_t`$. If $`u\in Y_{t-1}`$, then $`x\oplus1=u+r\oplus1\in Y_{t-1}+r+a=Y_t`$, so the second condition holds, with $`y\oplus2=u\oplus1`$. This point is switched on in the lap $`t`$ after $`u`$ is switched off, by (3). So the move $`c`$ is no obstacle at the time $`\alpha_t(u\oplus1)+b`$ and later. If $`u\notin Y_{t-1}`$, then $`u`$ has $`z=0`$ in the whole lap $`t`$. Moreover $`x\notin F_{t-1}`$ and $`x\notin Y_t`$, so by 2.2(3) a neighbour of $`x`$ is in $`Y_t`$, and one of the conditions holds. This proves (4).

The conditions in (4) move with the rows: they are the same for $`y`$ in the lap $`t`$ and for $`y+r+a`$ in the lap $`t+1`$. We put $`\psi_t(y)=\alpha_t(y+(t-s-1)(r+a))-ta`$ for $`y\in A_{s+1}`$. Let $`P`$ be the set of $`y\in\mathbb Z/h`$ with $`y+r\in Y_{s+1}`$. Then (4) says

```math
\psi_{t+1}(y)=\max\bigl\lbrace\psi_t(y)\ \text{ if }y\in P;\quad\psi_t(y\oplus2)+(b-a)\ \text{ if }y\oplus2\in P\bigr\rbrace .
```

Let $`m(y)\ge0`$ be the largest $`m`$ with $`y\oplus2,y\oplus4,\dots,y\oplus2m\in P`$. It is finite and less than $`h`$: otherwise a class would contain with some point $`q`$ all points $`q\oplus2j`$ of $`Y_{s+1}`$; then $`L`$ is even by independence, $`Y_{s+1}`$ alternates on the class, and there is no kink in it; but $`Y_{s+1}`$ is a translate of $`Y_s`$. By induction $`\psi_{s+1+k}(y)`$ is the maximum of $`\psi_{s+1}(y\oplus2i)+i(b-a)`$ over $`0\le i\le\min(k,m(y))`$, where $`i=0`$ is left out for $`k\ge1`$ if $`y\notin P`$. (One stays at a point of $`P`$ or goes on to the next one.) So $`\psi_t`$ is constant for $`t\ge s+1+h`$.

Therefore $`\alpha_{t+1}(x+r+a)=\alpha_t(x)+a`$ for $`t\ge s+h+1`$ and $`x\in A_t`$, and by (2) $`\omega_{t+1}(x+r+a)=\omega_t(x)+a`$ for $`t\ge s+h+2=t_3`$ and $`x\in Y_{t-1}\setminus Y_t`$. Let $`n=t_3c+\theta`$ with $`0\le\theta\lt c`$. The residue of $`n+a+c`$ is that of $`n`$ plus $`r+a`$. For $`\theta\lt c-a`$ the place $`n+a+c`$ is in the lap $`t_3+1`$, at the offset $`\theta+a`$. The rows at the beginning and at the end of this lap are those of the lap $`t_3`$ moved by $`r+a`$, and all changes come later by $`a`$. So $`z(n+a+c)=z(n)`$. For $`\theta\ge c-a`$, $`z(n)`$ is given by the row $`Y_{t_3}`$ by 2.2(2), and $`n+a+c`$ is in the lap $`t_3+2`$ at an offset less than $`a`$. All changes in this lap have a time of at least $`a`$, so there the row is still $`Y_{t_3+1}=Y_{t_3}+r+a`$. So $`z(n+a+c)=z(n)`$ for $`c`$ consecutive $`n`$, hence for all later ones.

(B) Now $`A_{t+1}=A_t+r-a`$. For $`x\in A_{t+1}`$ and $`y=x\oplus1-r\in A_t`$ we have in the same way

```math
\alpha_{t+1}(x)=\max\bigl\lbrace\alpha_t(y)+b\ \text{ if }y+r\in Y_t;\quad\alpha_t(y\ominus2)+a\ \text{ if }y\ominus2+r\in Y_t\bigr\rbrace .
```

The conditions concern the neighbours $`x\oplus1`$ and $`x\ominus1`$. If $`u=x-r\in Y_{t-1}`$, then $`x\ominus1=u+r\ominus1\in Y_t`$, so the second condition holds with $`y\ominus2=u\ominus1`$, which is switched on after $`u`$ is switched off. We subtract $`tb`$ instead of $`ta`$. Then $`\psi_{s+1+k}(y)`$ is the maximum of $`\psi_{s+1}(y\ominus2i)-i(b-a)`$ over the same kind of $`i`$. If all points $`y\ominus2i`$ are in $`P`$, then all $`i\le k`$ are allowed, but those with $`i\ge h`$ give nothing new, since $`y\ominus2i`$ repeats and the second term decreases. So $`\psi_t`$ is constant for $`t\ge s+1+h`$ in this case, too, and we do not need kinks. The end of the proof is the same with $`b`$ and $`r-a`$ in place of $`a`$ and $`r+a`$, since $`r-a\equiv r+b`$; for the last $`b`$ places of the lap $`t_3`$ we use that all times in the lap $`t_3+2`$ are at least $`b`$, as they are those of the lap before plus $`b`$. $`\square`$

**Proof of Theorem A.** There are only finitely many residues $`r`$, so we fix $`r`$. If $`e=\gcd(a,b,r)\gt1`$, then $`e=\gcd(a,b,c)`$, and we pass to $`\lbrace a/e,b/e,c/e\rbrace`$: the claims are multiplied by $`e`$. So let $`\gcd(a,b,r)=1`$. By 2.4 and 4.4 there is an $`s\ge1`$, which depends only on $`a,b,r`$, such that one of the four cases holds in all laps $`t\ge s`$ for which $`c`$ is large enough. For large $`c`$, Proposition 5.1 gives a period $`P`$ of $`z`$: $`P=a+c`$ in the case (+), $`P=b+c`$ in the cases (−) and (0), $`P=h`$ in the case (H). This proves (1), by the theorem of Low.

*(H).* From some place on $`z`$ has the period $`h`$, with the row $`Y=Y_t`$. So $`p`$ is the least $`q\ge1`$ with $`Y+q=Y`$. It divides $`h`$, and it does not depend on $`c`$ by 2.4.

*Not (H).* Now $`Y_{t+1}\ne Y_t`$ for all $`t`$: if $`Y_{t+1}=Y_t`$ for one $`t`$, then by 5.1(H) all later rows are equal. Let $`P`$ and $`t_3`$ be as in 5.1. So $`z(n+P)=z(n)`$ for $`n\ge t_3c`$, and the least period $`p`$ of $`z`$ divides $`P`$ and is a period from $`t_3c`$ on. Suppose $`p\lt P`$, so $`p\le P/2\le(b+c)/2`$. By 2.2(2), on the interval $`I=[t_3c+t_3h,(t_3+1)c)`$ the sequence $`z`$ has the period $`h`$, besides $`p`$. The length of $`I`$ is $`c-t_3h`$, which is at least $`p+h`$ if $`c\ge2(t_3+1)h+b`$. By the theorem of Fine and Wilf $`z`$ has the period $`f=\gcd(p,h)`$ on $`I`$. As $`I`$ is longer than $`p`$ and $`f`$ divides $`p`$, $`z`$ has the period $`f`$ from $`t_3c`$ on. So it has the period $`h`$ there, and $`Y_{t_3+1}=Y_{t_3}`$, a contradiction. So $`p=P`$. $`\square`$

**Proof of Corollary B.** (1) is contained in Theorem A. For (2), let first $`\gcd(a,b,r)=1`$. By the proof above there are $`\varepsilon\in\lbrace0,1\rbrace`$, $`\kappa`$ and $`J`$, which depend only on $`a,b,r`$, such that for large $`c\equiv r`$ we have $`p=\varepsilon c+\kappa`$, and $`z(n)=z(n+p)`$ for $`n\ge Jc`$. If $`z(n)=z(n+p)`$ for all $`n\ge0`$, then the preperiod is $`0`$. Otherwise it is $`n_{\max}+1`$, where $`n_{\max}`$ is the last $`n\ge0`$ with $`z(n)\ne z(n+p)`$. We write $`n=tc+\theta`$ with $`0\le t\lt J`$, $`0\le\theta\lt c`$. Let $`M`$ be a large constant that depends only on $`a,b,r`$.

- For $`\theta\lt M`$ the values $`z(n)`$ and $`z(n+p)`$ do not depend on $`c`$, by 2.4 and 2.2(2). The places of this kind with $`z(n)\ne z(n+p)`$ are $`tc+\theta`$ with certain fixed pairs $`(t,\theta)`$.
- For $`\theta\ge c-M`$ they depend only on $`t`$ and $`c-\theta`$, for the same reason, applied to the end of a lap and the beginning of the next one. The places are $`(t+1)c-j`$ with fixed pairs $`(t,j)`$.
- For $`M\le\theta\lt c-M`$ both values are given by last rows and depend only on $`t`$ and on the residue of $`\theta`$ modulo $`h`$. So if they are different at one such place, they are different at the last place of this kind with the same $`t`$ and the same residue. As $`c\equiv r`$, this is again $`(t+1)c-j`$ with a fixed $`j`$.

Whether there is such a place does not depend on $`c`$, for large $`c\equiv r`$. If there is one, then $`n_{\max}`$ is the maximum of finitely many affine functions of $`c`$ with integer coefficients, which do not depend on $`c`$. For large $`c`$ this is one of them. If $`e=\gcd(a,b,r)\gt1`$, then the preperiod is $`e(\alpha\,c/e+\beta)=\alpha c+e\beta`$. $`\square`$

## 6 The second part of the conjecture: partial results

In this section $`\gcd(a,b,r)=1`$, and the case (H) holds: $`Y_t=Y`$ for all $`t\ge t_2`$. Let $`q`$ be the least $`q\ge1`$ with $`Y+q=Y`$. By Section 5, $`q`$ divides $`h`$ and $`p=q`$ for all large $`c\equiv r`$. By the *gcd statement* we mean that $`p`$ is the greatest common divisor of those of the sums $`a+b,a+c,b+c`$ that it divides. In the cases (A) and (B) it holds, as we have seen in Section 1.

Let $`K`$ be the set of the kinks of $`Y`$, $`N=|K|`$, and let $`s(x)=+1`$ if $`x+r\in Y`$, $`s(x)=-1`$ if $`x+r\oplus1\in Y`$. For $`x\in K`$ exactly one of the two holds, by 3.2(a). Let $`N_+`$ and $`N_-`$ be the numbers of the kinks with the signs $`+1`$ and $`-1`$. We call $`Y`$ *uniform of sign $`s`$&#8203;* if $`K\ne\emptyset`$ and all signs are $`s`$, and *mixed* if both signs occur. Let $`e_s=\gcd(h,r+sa)`$.

**The row must come from the game.** We use that $`Y`$ is reached from $`Y_0`$. By 3.1(a) and 3.5, $`|K_0|=\delta`$, kinks vanish only in pairs, and in the final state all kinks are isolated and the map

```math
\pi(x)=x+r+s(x)a
```

is a permutation of $`K`$. For an arbitrary independent set $`Y`$ that is mapped to itself, the statements below on $`q`$ can be false. For $`(a,b,r)=(1,5,1)`$ the set $`\lbrace0,3\rbrace`$ satisfies the rule 2.2(3) with $`F=Y+r`$, it is uniform of sign $`-1`$, and $`q=3`$, but $`e_-=6`$. This row is not reached: here $`\delta=0`$, so $`Y_0`$ has no kinks.

**Lemma 6.1.** *A translation of $`\mathbb Z/h`$ preserves $`Y`$ if and only if it preserves $`K`$, provided that $`K\ne\emptyset`$. If it does, it preserves the signs. If $`Y`$ is uniform of sign $`s`$, then $`q`$ divides $`e_s`$.*

*Proof.* By 4.2 and 4.1, $`K`$ determines $`Y`$. The signs are defined by $`Y`$ and $`r`$. If all signs are $`s`$, then $`\pi`$ is the translation by $`r+sa`$, so it preserves $`K`$ and $`Y`$. $`\square`$

**Lemma 6.2.** *Let $`K\ne\emptyset`$. If $`Y`$ is mixed, the gcd statement is equivalent to $`q=h`$. If $`Y`$ is uniform of sign $`s`$, it is equivalent to $`q=e_s`$.*

*Proof.* Suppose that $`q`$ divides $`a+c`$. Then $`r+a\equiv0\pmod q`$. For $`x\in K`$ this gives $`x+r\oplus1\notin Y`$, because $`x\notin Y`$ and $`Y`$ is invariant under $`q`$. So all signs are $`+1`$. Suppose that $`q`$ divides $`b+c`$. Then $`r-a\equiv0\pmod q`$, and $`x+r\notin Y`$, because $`x\oplus1\notin Y`$. So all signs are $`-1`$.

If $`Y`$ is mixed, then $`a+b`$ is the only sum that $`q`$ divides, and the gcd statement says $`q=h`$. If $`Y`$ is uniform of sign $`+1`$, then $`q`$ divides $`a+b`$ and, by 6.1, $`a+c`$, but not $`b+c`$; so it says $`q=\gcd(a+b,a+c)=e_+`$. For the sign $`-1`$ it says $`q=\gcd(a+b,b+c)=e_-`$. $`\square`$

**Theorem 6.3.** *If $`K=\emptyset`$, then $`p=2`$, the numbers $`a,b,c`$ are odd, and the gcd statement holds.*

*Proof.* Let $`d=\gcd(a,b)`$. On each class $`Y`$ alternates, so $`L=h/d`$ is even. As $`\gcd(a/d,L)=1`$, $`a/d`$ is odd, and so is $`b/d`$. $`Y`$ is invariant under $`2a`$ and hence under $`\gcd(2a,h)=2d`$. As $`a\equiv d\pmod{2d}`$, exactly one of $`x`$, $`x+d`$ is in $`Y`$ for each $`x`$. By 4.4(0), $`Y=Y+r-a`$, so $`Y`$ is invariant under $`r+d`$, too, and hence under $`D=\gcd(2d,d+r)`$. As $`\gcd(d,r)=1`$, $`D`$ divides $`2`$, and $`D\ne1`$, because $`Y`$ is neither empty nor everything. So $`D=2`$ and $`q=2`$. If $`d`$ were even, $`r`$ would be odd and $`D=1`$. So $`d`$ is odd and $`r`$ is odd. Then $`a,b`$ are odd, $`h`$ is even, and $`c`$ is odd. All three sums are even. Their greatest common divisor divides $`2a,2b,2c`$, so it is $`2`$. $`\square`$

**Proof of Theorem C.** Let first $`\gcd(a,b,r)=1`$. We only have to consider the case (H) with $`K\ne\emptyset`$. The translation by $`q`$ preserves $`K`$, and its orbits on $`\mathbb Z/h`$ have $`h/q`$ elements. So $`h/q`$ divides $`N`$, and $`1\le N\le\delta`$. As $`h/q`$ is a divisor of $`h`$ and less than the least prime factor of $`h`$, it is $`1`$. So $`p=q=h=a+b`$, and the gcd statement holds. Now let $`e=\gcd(a,b,c)\gt1`$. For $`a/e,b/e`$ the number $`\delta`$ is divided by $`e`$, and the least prime factor of $`(a+b)/e\ge3`$ is not less than that of $`a+b`$. So the condition holds for $`\lbrace a/e,b/e,c/e\rbrace`$, and all periods and sums are multiplied by $`e`$. $`\square`$

In these games $`p=a+b`$ or $`p=2\gcd(a,b,c)`$ in the case (H).

**Lemma 6.4.** *Let $`K\ne\emptyset`$, $`d=\gcd(a,b)`$, and let $`q'`$ be a divisor of $`h`$ with $`Y+q'=Y`$. Then:*

- *(a) $`1\le N\le\delta`$ and $`N\equiv\delta\pmod2`$;*
- *(b) $`d`$ divides $`N`$;*
- *(c) $`Nr+(N_+-N_-)a\equiv0\pmod h`$;*
- *(d) $`h/q'`$ divides $`N_+`$ and $`N_-`$;*
- *(e) with $`\ell=\mathop{\mathrm{lcm}}\nolimits(q',d)`$, $`m=(N/d)(\ell/h)`$ is an integer, $`m\ge1`$, and $`m\equiv\ell/d\pmod2`$.*

*Proof.* (a) is stated above. (b) $`\pi`$ maps the kinks in a class $`C`$ to those in $`C+r`$. As $`\gcd(d,r)=1`$, all $`d`$ classes contain the same number $`N/d`$ of kinks. (c) $`\pi`$ is a permutation, so the sum of $`\pi(x)-x`$ over $`K`$ is $`0`$. (d) By 6.1 the translation by $`q'`$ preserves the two sets of kinks, and its orbits have $`h/q'`$ elements.

(e) Let $`D=\ell/d`$ and $`M=h/\ell`$, so $`L=DM`$. The translation by $`\ell`$ preserves $`Y`$ and each class. On a class we use the coordinate $`j\mapsto x\oplus j`$. A shift by $`D`$ in this coordinate is the translation by $`Da=(a/d)\ell`$. As $`\gcd(a/d,L)=1`$, $`a/d`$ is prime to $`M`$, so the translations by $`(a/d)\ell`$ and by $`\ell`$ generate the same group, of order $`M`$. So the set of kinks in the class is invariant under the shift by exactly $`D`$ positions. The circle with $`L`$ positions consists of $`M`$ arcs of $`D`$ positions, so each half-open arc of $`D`$ positions contains $`m=(N/d)/M`$ kinks. This is an integer, and it is positive, because $`N\gt0`$. We let the arc begin at a kink. Then there is a kink $`D`$ positions later, too, and the $`m`$ distances of successive kinks between them have the sum $`D`$. They are odd by 4.1. So $`m\equiv D\pmod2`$. $`\square`$

**Theorem 6.5.** *Let $`\delta\ge1`$ and $`K\ne\emptyset`$. Suppose that there are no integers $`N,N_+,N_-=N-N_+,q'`$ that satisfy (a) to (e) and*

- *if $`Y`$ is uniform of sign $`+1`$: $`N_-=0`$, $`q'\mid e_+`$, $`q'\lt e_+`$;*
- *if $`Y`$ is uniform of sign $`-1`$: $`N_+=0`$, $`q'\mid e_-`$, $`q'\lt e_-`$;*
- *if $`Y`$ is mixed: $`N_+,N_-\ge1`$, $`q'\mid h`$, $`q'\lt h`$.*

*Then the gcd statement holds for all large $`c\equiv r\pmod h`$.*

*Proof.* If it does not hold, then by 6.2 and 6.1 $`q`$ is a proper divisor of $`e_+`$, $`e_-`$ or $`h`$, respectively, and the true numbers $`N,N_+,N_-`$ with $`q'=q`$ satisfy all conditions by 6.4. $`\square`$

The three conditions are about the type of the true row $`Y`$, which is found by a finite computation. If none of the three searches finds anything, one need not know the type. The conditions (a) to (e) are necessary, not sufficient, for a row that is reached: for $`(a,b,r)=(3,7,3)`$ the set $`\lbrace0,1,5,6\rbrace`$ satisfies all of them with $`q'=5\lt e_-=10`$, but by the next proposition the row that is reached is $`Y_0=\lbrace0,1,2,6\rbrace`$, with $`q=10`$. (This example is from report ANS-612.)

**Proposition 6.6.** *Let $`\delta\ge1`$ and $`Y_1=Y_0`$. Then $`p=q=a+b`$, and the gcd statement holds. This is the case if $`r\equiv a`$ or $`r\equiv b\pmod h`$.*

*Proof.* By 5.1(H) and 2.4, $`Y=Y_0`$. By 3.1(a), $`K_0`$ is an interval of $`\delta`$ consecutive residues with $`1\le\delta\le a\lt h`$. Only the translation by $`0`$ preserves it. So $`q=h`$ by 6.1.

Let $`r\equiv a`$ or $`r\equiv b\equiv-a`$. Then $`F_0=Y_0\oplus1`$ or $`F_0=Y_0\ominus1`$, and $`F_0`$ does not meet $`Y_0`$, because $`Y_0`$ is independent. By 2.2(4), $`Y_0\subset Y_1`$. By 2.2(3) for $`t=0`$, $`Y_0`$ is a maximal independent set, and $`Y_1`$ is independent. So $`Y_1=Y_0`$. $`\square`$

**What remains.** For $`a+b\le34`$ there are 1,280 triples $`(a,b,r)`$ with $`\gcd(a,b,r)=1`$ and the case (H). In 277 of them $`K=\emptyset`$ (6.3). Of the other 1,003, Theorem C proves the gcd statement for 341, Theorem 6.5 for 471 more, and Proposition 6.6 for 117 more. For the remaining 74 (69 mixed, 5 uniform) it is not proved here. The computation shows that it is true for them.

## 7 Remarks

- *Multiples of $`a+b`$.* For $`r=0`$ every kink is an overlap. $`K_0`$ has no two neighbours, so by 3.4 and 3.5 all signs are $`+1`$ from the beginning. So if $`\gcd(a,b)=1`$ and $`a\ge2`$, then $`p=a+c`$ for all large multiples $`c`$ of $`a+b`$. (For $`\gcd(a,b)=1`$, $`K_0=\emptyset`$ means that $`a`$ divides $`b`$, so $`a=1`$.)
- *No overlaps.* For $`\delta\le r\le h-\delta`$ the intervals $`K_0`$ and $`K_0+r`$ are disjoint, so there are no overlaps at all. Then $`Y_{t+1}`$ is a function of $`Y_t`$, and the case in Theorem 4.4 can be found by iterating a map on subsets of $`\mathbb Z/h`$. For the other $`r`$ one also needs the times.
- *How large must $`c`$ be?* We only know that the number of laps in 4.4 is finite. An explicit bound for it would give an explicit $`N(a,b)`$.

## 8 Checks

These computations are not used in the proofs. The programs are in `programs/`, the outputs in `data/logs/`. All programs read rows and times from the rule (R). "Control" is a statement that was made wrong on purpose.

- **Section 2 and (4)** (`check_times.py`): 700 random triples $`(a,b,r)`$ with $`a\le16`$, $`b\le60`$, laps $`0,\dots,14`$. Proposition 2.2(2) holds in all 10,500 laps, and (1), (3), (4) in all 9,800 laps with $`t\ge1`$. Formula (4) holds in 4,582 laps and the one in (B) in 3,254 laps. Controls: (2) with one row less fails in 2,023 laps; the times with $`a`$ and $`b`$ exchanged fail in all 3,913 and 2,675 laps in which there is a change.
- **Sections 2.4, 3 and 4** (`check_steps.py`): all 10,450 triples with $`a+b\le40`$, up to $`\min(h+8,40)`$ laps, 378,440 laps. No exception in: Lemma 2.4 (two values of $`c`$), 3.1, 3.2 (1,262,696 signs), 3.3 (168,406 overlaps), 3.4(a) (2,380 pairs), 3.4(b) (170,423 overlaps), 3.5, 4.2 and 4.3 (1,056,158 targets). For the 8,771 triples with $`\gcd(a,b,r)=1`$ the last lap was in one of the cases of 4.4, and the least period for $`c=60h+r`$, from the mex rule, divides the sum that belongs to it. Controls: $`\Delta_t\lt b-2a`$ fails for 132,777 overlaps; "every overlap has the sign $`+1`$" fails for 402; "$`p`$ always divides $`a+c`$" fails for 4,343 games.
- **Theorem A(2) and Corollary B** (`check_periods.py`): all triples with $`a+b\le34`$, $`c=(60+i)h+r`$ for $`i=0,1,2`$, 19,176 games. The least period is the predicted one in all of them: 7,704 of type (A), 6,657 of type (B), 4,815 of type (H). In 1,641 games of type (H) it is less than $`a+b`$. The least preperiod of $`z`$ is affine at three values of $`c`$ for all 924 triples with $`a+b\le18`$. Control: it is not constant for 249 of them.
- **Section 6** (`check_symmetry.py`): all triples with $`\gcd(a,b,r)=1`$ and $`a+b\le34`$; rows from the rule (R), $`p`$ from the mex rule for $`c=60h+r`$. No exception in: Theorem C (2,796 triples), 6.2 and 6.4 with the true $`N,N_+,q`$ (1,003 rows), 6.3 (277), 6.6 (600 triples with $`Y_1=Y_0`$ and $`\delta\ge1`$, among them all 326 with $`r=a`$ or $`r=b`$). Control: $`p=a+b`$ without the condition of Theorem C fails for 155 of 662 rows.
- **Not proved, but without an exception:** in all 19,176 games $`p`$ is the greatest common divisor of those sums that it divides, and the least preperiod of $`g`$ is affine at the three values of $`c`$ (6,392 triples).
- **Larger $`a+b`$** (`check_random.py`): 4,000 random games with $`60\le a+b\le160`$, $`c=200h+r`$. The least period is $`a+c`$ in 1,845, $`b+c`$ in 1,428 and a divisor of $`a+b`$ in 727 of them. The second part of the conjecture holds in all.

According to report ANS-607 the reviewer checked the steps and the periods with a separately written program for 14,894 games with $`a+b\le40`$, without a difference. According to report ANS-612 the reviewer checked Section 6 for all $`a+b\le34`$ with another separately written program and found the same numbers of rows, 1,280, 277, 1,003, 341 and 812 (341 and 471 together). According to report ANS-619 a third separately written program, for $`a+b\le34`$, confirmed the periods of 6,392 games, Proposition 5.1 with the formulas for $`\psi_t`$, and the count of the 74 remaining triples; and the outputs in `data/logs/` were reproduced byte for byte.

## 9 Literature

- **Flammenkamp** [F]: Conjecture 6 on page 6, tested there for all $`c\lt256`$ and many larger $`c`$. The text says that in the last case of the conjecture all three moves are odd; this is true only after division by $`\gcd(a,b,c)`$, as $`\lbrace2,6,10\rbrace`$ with $`p=4`$ shows (this remark is from report ANS-607).
- **Ward** [W]: Conjecture 1, tested for all $`c\le4096`$.
- **Zhang** [Z] conjectures (Conjecture 1.3) that for a fixed set $`S`$ of moves and a further move $`c`$ the least preperiod and the least period of $`g`$ are affine in $`c`$, for large $`c`$ in a residue class, and asks (Remark 2) the same for wins and losses. He proves this if all moves in $`S`$ are odd and $`1\in S`$, and for $`\lbrace1,b\rbrace`$, $`\lbrace a,2a\rbrace`$ and $`\lbrace a,a+1,\dots,b\rbrace`$. Corollary B gives, for $`S=\lbrace a,b\rbrace`$, the statement on the period and the one on the preperiod of wins and losses. For $`|S|=3`$ the conjecture is false: Zhao, Zhang and Shi [ZZS], Pan [P].
- **Manabe** [M] decides which three-move games are purely periodic, and gives their least period. He leaves the period open for games with a positive preperiod.
- **Moves $`a,3a-1,c`$**: an archived note with a proof in Lean [ZEN] gives the exact preperiod and period of $`g`$ for $`a\ge3`$ and $`c\gt(a-1)(4a-1)`$. For these $`a,b`$ it contains Corollary B and more.
- **Other archived notes on three moves.** [ZE2] gives the exact preperiods and periods for the moves $`a,\ a+p,\ 2p-a`$ with $`p\gt2a`$. [ZE3] is about quadratic preperiods on a line of three-move games. In both families $`c`$ is not large compared with $`a+b`$. We read only the abstracts, as they are recorded in DataCite; the reviewer of ANS-619 could not open the record of [ZE3], and has not seen [ZE2].
- **Odd multiples.** If $`b`$ is an odd multiple of $`a`$, then $`K_0=\emptyset`$. The period in this case is stated in the notes of Ward's group [AIM].
- **Parts I and II** (AMR-2026-046, 048 and their supplements) give explicit preperiods and periods for some residues, if $`b`$ is near an odd multiple of $`a`$.
- On 2026-12-24, at 22:35 JST, we looked at the titles of the 25 newest entries of arXiv on subtraction games and at four searches in DataCite, and read about ten abstracts; we also made two web searches. At 23:28 JST we searched DataCite (three searches) and the 12 newest entries of arXiv again, and read five more abstracts. On 2026-12-25 at 00:03 JST we repeated the searches in DataCite and arXiv, and read one more abstract. We did not find Theorem A or Corollary B for all $`a\lt b`$. This was a limited search, and we do not claim novelty.

## 10 Provenance

The statements, proofs and programs are by Claude. The first four reports by Codex are about earlier notes in Japanese, the last one is about this text. None of them is a blind review: the reviewer had the notes with their proofs, and for the numerical checks wrote separate programs.

| Report | Subject of the note | Verdict | Here |
|---|---|---|---|
| ANS-601 | one lap, and from rows to periods | principal claims proved, with the finite number of laps to be stated; one gap in a corollary that is not used here | Section 2, Proposition 5.1 |
| ANS-602 | Theorem A(1) for $`\delta\le r\le h-\delta`$ | proved after the report supplied a step on one lap that was missing in the note | contained in Sections 3 and 4 |
| ANS-607 | all residues | proved, no gap in the main argument; two limits on statements about the literature | Sections 3 and 4, Theorem A, Corollary B |
| ANS-612 | the second part of the conjecture | proved; it asked to make three points explicit | Section 6 |
| ANS-619 | this text | mathematics correct in all sections; to be corrected: the sequence that the conjecture of Flammenkamp is about; two entries of the literature could not be checked | whole text |

The three points of ANS-612 are the coordinates in 6.4(e), the connection of $`q`$ with the gcd statement (6.2), and the use of the fact that the row comes from the game (beginning of Section 6). The arguments given here for them follow the report. The more detailed proof of Corollary B(2) and the bound for $`c`$ in the proof of Theorem A follow ANS-607.

**What has not been reviewed:** the changes made after ANS-619. These are the distinction between the two conjectures (abstract, Section 1), the wording of the definition of the preperiod in the proof of Corollary B, the entry [ZE2] in Section 9, which replaces an entry whose record has been deleted, and the statements about ANS-619 itself. ANS-619 checked the statement of the theorem of Low and that it applies here, but not its proof.

## References

- [AIM] AIM2024, repository with notes of Ward's group, https://github.com/ZacharyHenderson111/AIM2024, commit 0083e70b.
- [F] A. Flammenkamp, Lange Perioden in Subtraktions-Spielen, Dissertation, Universität Bielefeld (1997), https://wwwhomes.uni-bielefeld.de/achim/diss.ps.gz.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358v3 (2026).
- [P] Y. Pan, Quadratic periods after adjoining one move to a fixed subtraction game, arXiv:2611.31336v2 (2026).
- [W] M. D. Ward, A conjecture about periods in subtraction games, arXiv:1606.04029 (2016).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, Theoret. Comput. Sci. (2024), doi:10.1016/j.tcs.2023.114350.
- [ZEN] Exact preperiods and periods for subtraction games with moves {a, 3a − 1, c}, Zenodo (2026), doi:10.5281/zenodo.24485894.
- [ZE2] Exact periods and preperiods for the subtraction games {a, a+p, 2p−a}, Zenodo (2026), doi:10.5281/zenodo.25294952.
- [ZE3] Quadratic transients on a line of three-move subtraction games, Zenodo (2026), doi:10.5281/zenodo.25126564.
- [ZZS] Zhao, Zhang and Shi, Quadratic periods and preperiods in subtraction games with one varying move, arXiv:2611.28065 (2026).
