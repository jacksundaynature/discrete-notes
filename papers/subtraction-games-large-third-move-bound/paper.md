# Subtraction games {a, b, c}: an explicit bound for c in the stable range

2026-12-25 (version 1)

> **Status.** AMR-2026-076. Written by an AI system (Anthropic Claude). This text was reviewed by another AI system (OpenAI Codex) in two rounds. The main review (ANS-687) found Theorems 1 to 3, Proposition 4, the conditional Theorem 5 and Theorem 6 proved, and asked for corrections to one definition, one program and the wording. The confirmation review (ANS-688) found the corrected text adequate and asked for no further change; it looked at the corrections, not again at every unchanged proof and citation. After it only the statements about the reviews were changed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

For the subtraction game with the moves $`a\lt b\lt c`$ put $`h=a+b`$ and $`w=b-a`$. In an earlier report we proved that for large $`c`$ in a fixed residue class modulo $`h`$ the least period of the sequence of wins and losses is always $`a+c`$, or always $`b+c`$, or a constant divisor of $`h`$, without saying how large $`c`$ must be. Here we show that $`c\ge2hw+a`$ is enough for all $`a\lt b`$, and that $`c\ge\max(w(h+1)/2+h,\;w(h-1))`$ is enough if $`a`$ and $`b`$ are coprime. For coprime $`a,b`$ and $`c\ge w(h+1)/2+h`$ the whole sequence is given by a schedule that depends only on $`a`$, $`b`$ and the residue. A family of games in a paper of Zhang shows that a bound of the form $`Chw+O(h)`$ that is valid for all $`a\lt b`$ must have $`C\ge1/2`$. For coprime $`a,b`$ we reduce the bound $`w(h+1)/2+h`$ to an inequality about the motion of the defects of the rows. We prove this inequality if no defects vanish and the number of overlaps of defects is constant. In general the inequality is open, so in general the bound $`w(h+1)/2+h`$ is only conditional; a computation found no exception for $`a+b\le120`$.

## 1 Results

Let $`1\le a\lt b\lt c`$ be integers, and let $`z(n)=1`$ if the player to move loses the heap of $`n`$ counters in the game with the moves $`a,b,c`$, and $`z(n)=0`$ otherwise. So

```math
z(n)=1\iff z(n-a)=z(n-b)=z(n-c)=0\qquad(n\ge0),\qquad z(n)=0\quad(n\lt0). \qquad\text{(R)}
```

The sequence is eventually periodic. Let $`p=p(c)`$ be its least period. By a theorem of Low [L] it is also the least period of the Grundy values. Throughout, $`h=a+b`$ and $`w=b-a`$. The report AMR-2026-061, quoted as [I], proves that for each pair $`a\lt b`$ there is a number $`N`$ with the following property.

> **(T)** For all $`c\ge N`$ one of the following holds, and which one depends only on $`c`$ modulo $`h`$: (A) $`p=a+c`$; (B) $`p=b+c`$; (H) $`p`$ divides $`h`$, and $`p`$ depends only on $`c`$ modulo $`h`$.

If $`c\ge N`$, then $`p`$ divides $`a+b`$, $`a+c`$ or $`b+c`$, as Ward [W] conjectured for all $`c\ne a+b`$. The proof in [I] gives no value of $`N`$.

**Theorem 1.** *For all $`a\lt b`$, (T) holds with $`N=2hw+a=2(b^2-a^2)+a`$.*

**Theorem 2.** *Let $`\gcd(a,b)=1`$ and $`N_1=w(h+1)/2+h`$.*

1. *For $`c\ge N_1`$ the sequence $`z`$ is given by the schedule of the residue class of $`c`$ (Section 2). In particular it has eventually the period $`a+c`$, or $`b+c`$, or $`h`$, and which one depends only on $`c`$ modulo $`h`$.*
2. *(T) holds with $`N=\max(N_1,\;w(h-1))`$.*

**Theorem 3.** *Let $`\gcd(a,b,c)=1`$ and $`c\ge h(w+2)`$. Then $`z`$ is given by the schedule of the residue class of $`c`$.*

**Proposition 4** (from Zhang [Z]). *Let $`a=1`$, $`b=2k\ge6`$ and $`c=h(w-1)/2`$. Then $`p(c)=b-1`$, but $`p(c')=c'+1`$ for all large $`c'\equiv c\pmod h`$. So no $`N\le h(w-1)/2`$ has the property (T) for these pairs.*

So if $`N=Chw+O(h)`$ has the property (T) for all $`a\lt b`$, then $`C\ge1/2`$. Theorem 1 has $`C=2`$ and Theorem 2(2) has $`C=1`$. The difference between $`N_1`$ and $`h(w-1)/2`$ is $`(w+3h)/2\lt2h`$.

**Down to $`N_1`$.** For coprime $`a,b`$ we ask if (T) holds with $`N=N_1`$. Section 5 defines, for a residue class that is not in the case (H), three numbers that depend only on $`a`$, $`b`$ and the residue: $`\kappa`$, the number of defects ("kinks") that a row has in the end; $`\Delta`$, the largest difference of the displacements of two of these kinks; and $`\Lambda`$, a number of losses. The number $`\Delta`$ is defined only for $`\kappa\gt0`$.

**Theorem 5.** *Let $`\gcd(a,b)=1`$ and $`c\ge N_1`$, and let the class of $`c`$ be not in the case (H). If $`\kappa=0`$, or if*

```math
\Delta\le\Lambda+\frac\kappa2+1, \qquad\text{(D)}
```

*then $`p=a+c`$ or $`p=b+c`$, as for all large $`c`$ in the class.*

**Theorem 6.** *Let $`\gcd(a,b)=1`$, and let the class be not in the case (H). If the number of kinks is positive and the same in all rows, and the number of overlaps is the same in all rows, then $`\Delta\le\Lambda`$. So for all $`c\ge N_1`$ in the class the conclusion of Theorem 5 holds.*

We had proved Theorem 6 only for the case that the map $`\hat\tau`$ of Section 5 has one orbit or is the identity. The proof for any number of orbits is due to the reviewer, OpenAI Codex (report ANS-684).

**Conjecture.** *$`\Delta\le\Lambda`$ holds for all coprime $`a,b`$ and all classes that are not in the case (H) and have $`\kappa\gt0`$.*

This would give (T) with $`N=N_1`$ for all coprime $`a,b`$. For a single class the three numbers are found by a finite computation. For $`a+b\le120`$ we computed them for all classes and found no exception (Section 6). So for coprime $`a,b`$ with $`a+b\le120`$, (T) holds with $`N=N_1`$; this statement depends on the computation.

**What the computations suggest.** For the 870 pairs with $`a+b\le60`$ we computed $`p`$ for all $`c`$ up to a value beyond the bound of Theorem 1. Call $`c`$ an *exception* if $`p(c)`$ is not of the type that the large members of its class have. For $`c\ne a+b`$ all exceptions satisfy $`c\le h(w-1)/2`$, and for 124 pairs the last one is equal to this number. So (T) may hold, apart from $`c=a+b`$, for all $`c\gt\max(b,h(w-1)/2)`$, also if $`a`$ and $`b`$ are not coprime. For a single pair the last exception can be much smaller: for $`(a,b)=(19,40)`$ it is $`107`$, and $`h(w-1)/2=590`$.

**What is not proved.** We do not prove the conjecture, and we do not know if (T) holds with $`N=\tfrac12hw+O(h)`$ for all $`a\lt b`$. We give no bound for the $`c`$ from which on the least preperiod is affine in $`c`$ ([I], Corollary B).

**The idea.** We cut the integers into laps $`[tc,(t+1)c)`$. For large $`c`$ the changes of $`z`$ in the lap $`t`$ happen at places $`tc+\alpha`$, where $`\alpha`$ is from a list that does not depend on $`c`$. This list for all laps is the schedule. If $`c`$ becomes smaller, the changes of different laps come closer to each other, but as long as their order remains correct the schedule still describes $`z`$. So one needs a bound for the differences of the times in one lap. For coprime $`a,b`$ it comes from an inequality that is proved by induction on the laps (Lemma 2.3). In the general case it comes from a comparison of the times with the motion of the kinks.

## 2 The schedule

**Notation and facts from [I].** Let $`c\equiv r\pmod h`$ with $`0\le r\lt h`$. We write $`x\oplus j=x+ja`$ and $`x\ominus j=x-ja`$ in $`\mathbb Z/h`$. As $`b\equiv-a`$, a move $`a`$ from $`x`$ leads to $`x\ominus1`$ and a move $`b`$ to $`x\oplus1`$. The points $`x\ominus1,x\oplus1`$ are the *neighbours* of $`x`$. With $`d=\gcd(a,b)`$ and $`L=h/d\ge3`$ there are $`d`$ *classes* (cosets of $`\langle a\rangle`$), each a circle with $`L`$ points; $`w`$ is a multiple of $`d`$.

$`Y_t\subset\mathbb Z/h`$ is the set of the residues $`x`$ with $`z=1`$ on the last place $`\equiv x`$ of the lap $`t`$, $`F_t=Y_t+r`$ and $`Y_{-1}=F_{-1}=\emptyset`$. A point of $`A_t=Y_t\setminus Y_{t-1}`$ is *switched on* in the lap $`t`$, and $`\alpha_t(x)`$ is the first $`n\equiv x`$ in the lap with $`z(n)=1`$, minus $`tc`$. A point of $`Y_{t-1}\setminus Y_t`$ is *switched off*, and $`\omega_t(x)`$ is the first $`n\equiv x`$ in the lap with $`z(n)=0`$, minus $`tc`$. By [I, Lemma 2.4], $`Y_t,\alpha_t,\omega_t`$ do not depend on $`c`$ as long as $`c\equiv r`$ and $`c\ge(t+4)h`$. So there are infinite sequences $`Y_t,\alpha_t,\omega_t`$, $`t\ge0`$, that depend only on $`a,b,r`$. We call them the *schedule*. Each finite part of it is realized by all large $`C\equiv r`$; one $`C`$ need not realize all of it. We say that $`z`$ *is given by the schedule* for a certain $`c`$ if on each residue $`x`$ the sequence is $`1`$ exactly from each place $`tc+\alpha_t(x)`$, $`x\in A_t`$, up to but without the next place $`t'c+\omega_{t'}(x)`$, if there is one, and is $`0`$ elsewhere.

A *kink* of $`Y`$ is an $`x`$ with $`x,x\oplus1\notin Y`$. $`K_t`$ is the set of the kinks of $`Y_t`$. We use the following facts about the schedule.

- **(F1)** $`Y_t`$ contains no two neighbours; $`x\in Y_t`$ if and only if $`x\notin F_{t-1}`$ and $`x\oplus1,x\ominus1\notin Y_t`$; each residue changes at most once in a lap [I, 2.2].
- **(F2)** $`x\in Y_t`$ is switched off in the lap $`t+1`$ if and only if $`x\in F_t`$. Then $`x-r\in A_t`$ and $`\omega_{t+1}(x)=\alpha_t(x-r)`$ [I, 2.2(4) and (2)].
- **(F3)** For $`x\in A_t`$: $`\alpha_t(x)\ge\omega_t(x\ominus1)+a`$ and $`\alpha_t(x)\ge\omega_t(x\oplus1)+b`$, whenever the right side is defined [I, (3)].
- **(F4)** If $`x,x\oplus1\in K_t`$, then $`x+r\oplus1\notin Y_{t+1}`$. (By [I, 3.4(a)], $`Y_{t+1}`$ contains $`x+r`$ and $`x+r\oplus2`$.)
- **(F5)** Let $`\gcd(a,b,r)=1`$. For all large $`t`$ one of the following holds: (+) $`Y_{t+1}=Y_t+r+a`$, and $`\alpha_{t+1}(x+r+a)=\alpha_t(x)+a`$; (−) or (0) $`Y_{t+1}=Y_t+r-a`$, and $`\alpha_{t+1}(x+r-a)=\alpha_t(x)+b`$; (H) $`Y_{t+1}=Y_t`$. In (0) there are no kinks; in (+) and (−) each class has a kink, and all kinks have the sign $`+1`$ or all have the sign $`-1`$ (see below) [I, 4.4 and the proof of 5.1]. If (H) does not hold, then $`Y_{t+1}\ne Y_t`$ for all $`t`$ [I, Section 5]. If (H) holds, we do not use the other names.

**Lemma 2.1.** *Let $`x\in A_{t+1}`$.*
*(i) If a neighbour of $`x`$ is in $`Y_t`$, then*

```math
\alpha_{t+1}(x)=\max\bigl\lbrace\alpha_t(x\oplus1-r)+b\ \text{ if }x\oplus1\in Y_t;\quad\alpha_t(x\ominus1-r)+a\ \text{ if }x\ominus1\in Y_t\bigr\rbrace. \qquad\text{(1)}
```

*(ii) If not, then $`t\ge1`$, $`x-2r\in A_{t-1}`$ and*

```math
\alpha_{t+1}(x)=\alpha_{t-1}(x-2r). \qquad\text{(2)}
```

*In this case we call $`x`$ a c-point (of the lap $`t+1`$).*

*Proof.* $`x`$ is switched on at the first time at which $`x\ominus1`$ and $`x\oplus1`$ are off and the move $`c`$, which leads to $`u=x-r`$ in the lap $`t`$, does not prevent it. A neighbour in $`Y_t`$ is switched off, as $`x\in Y_{t+1}`$, at the time given by (F2). A neighbour that is not in $`Y_t`$ is not switched on, because it would remain on. This gives the terms in (1). As $`x\notin F_t`$, $`u\notin Y_t`$. If $`u\notin Y_{t-1}`$, then $`u`$ is off in the whole lap $`t`$. If $`u\in Y_{t-1}`$, it is switched off at $`\omega_t(u)`$. Suppose that $`u\in Y_{t-1}`$ and $`x\oplus1\in Y_t`$. Then $`u\oplus1\in A_t`$ by (F2), and $`\alpha_t(u\oplus1)\ge\omega_t(u)+a`$ by (F3), so the move $`c`$ is no obstacle at the time $`\alpha_t(u\oplus1)+b`$. The same holds for $`x\ominus1`$. This proves (i). In (ii), $`x`$ and its neighbours are not in $`Y_t`$, so $`x\in F_{t-1}`$ by (F1). So $`t\ge1`$ and $`u\in Y_{t-1}`$, and the only condition that remains is that $`u`$ is switched off. By (F2) this is at the time $`\omega_t(u)=\alpha_{t-1}(u-r)`$. $`\square`$

**Lemma 2.2.** *If $`x\in A_{t+1}`$ is a c-point, then $`x+r\notin Y_{t+1}`$, so $`x`$ causes no switching off by (F2). The points on the right sides of (1) and (2) are not c-points, and neither are the points $`x-r`$ in (F2).*

*Proof.* $`x\ominus1,x,x\oplus1\notin Y_t`$, so $`x\ominus1`$ and $`x`$ are kinks of $`Y_t`$, and (F4) for $`x\ominus1`$ gives $`x+r\notin Y_{t+1}`$. The other points mentioned all cause a switching off by (F2). $`\square`$

For $`j\ge0`$ let $`f(j)=\tfrac12\bigl(wj-[j\text{ odd}]\,h\bigr)`$.

**Lemma 2.3.** *Let $`j\ge0`$, and let $`u`$ and $`v=u\oplus j`$ be points of $`A_t`$ that are not c-points. Then $`\alpha_t(u)-\alpha_t(v)\le f(j)`$.*

*Proof.* By induction on $`t`$. Let $`t=0`$. The points of $`Y_0`$ have representatives in $`[0,b)`$, and $`\alpha_0(y)=y`$ for these [I, 3.1]. Let $`v=u+ja-mh`$. Then $`mh=u-v+ja\lt b+ja`$. If $`j=2i`$, then $`b+2ia\lt(i+1)h`$. If $`j=2i+1`$, then $`b+(2i+1)a\le(i+1)h`$. So $`m\le\lfloor j/2\rfloor`$ and $`\alpha_0(u)-\alpha_0(v)=mh-ja\le\lfloor j/2\rfloor h-ja=f(j)`$.

Now assume the lemma for $`t`$, and let $`u,v\in A_{t+1}`$. If $`u=v`$, then $`j=mL`$, and we need $`f(j)\ge0`$. This is clear for even $`j`$. For odd $`j`$ we have $`m\ge1`$ and $`2f(j)=wmL-dL\ge mL(w-d)\ge0`$. If $`u\ne v`$, then $`j\ge2`$ by (F1). As $`b=(h+w)/2`$ and $`a=(h-w)/2`$, the terms in (1) are $`\alpha_t(x\oplus e-r)+(h+ew)/2`$ with $`e=+1`$ or $`e=-1`$. Take a term $`e`$ for $`u`$ that gives the maximum, and any term $`e'`$ for $`v`$. Let $`u'=u\oplus e-r`$ and $`v'=v\oplus e'-r`$. By 2.2 these are not c-points, and $`v'=u'\oplus j'`$ with $`j'=j+e'-e\ge0`$, which has the parity of $`j`$. So

```math
\alpha_{t+1}(u)-\alpha_{t+1}(v)\le\alpha_t(u')-\alpha_t(v')+\frac{(e-e')w}2\le f(j')+\frac{(e-e')w}2=f(j).\qquad\square
```

**Lineages.** Let $`q\in A_{t+1}`$ be not a c-point. We choose a term of (1) that gives the maximum, the one with $`b`$ if both do. Let $`e=+1`$ for the term with $`b`$ and $`e=-1`$ for the one with $`a`$. The *parent* of $`q`$ is $`q\oplus e-r\in A_t`$. It is not a c-point. We go on to the lap $`0`$, and let $`E(q)`$ be the sum of the numbers $`e`$ and $`\theta(q)`$ the time of the ancestor in the lap $`0`$. Then for $`q\in A_t`$

```math
\alpha_t(q)=\theta(q)+\frac{th+E(q)\,w}2,\qquad0\le\theta(q)\le b-1. \qquad\text{(3)}
```

**The order of the changes.** Fix $`c\equiv r`$ and a residue $`x`$. By (R), $`z(n)`$ for $`n\equiv x`$ depends on $`x-a`$, $`x-b`$ and $`x-c`$. We consider four *channels*: $`x`$ itself (the *own* channel); $`x\ominus1`$, delayed by $`a`$, and $`x\oplus1`$, delayed by $`b`$ (the *neighbour* channels); and $`x-r`$, delayed by one lap (the *c-channel*). The last three are called *blockers*. An *event* $`(s,q)`$ is a switching on or off in one of the channels; $`s`$ is a lap and $`q`$ a time, both after the delay, and its place is $`sc+q`$. For example, $`x\ominus1\in A_s`$ gives the event $`(s,\alpha_s(x\ominus1)+a)`$, and $`x-r\in A_{s-1}`$ gives $`(s,\alpha_{s-1}(x-r))`$. All $`q`$ are $`\ge0`$. All places are $`\equiv x\pmod h`$. The lexicographic order of finitely many events is the order of their places for all large $`C\equiv r`$ in place of $`c`$.

**Lemma 2.4.** *Suppose that for all $`x`$ and all events $`(s,q)`$, $`(s',q')`$ with $`s\lt s'`$ we have $`sc+q\le s'c+q'`$ in the following cases:*

- *(i) the first event is a switching on and the second a switching off, in any channels;*
- *(ii) the first is a switching off in the own channel and the second a switching on in any channel;*
- *(iii) the first is a switching off of a blocker and the second a switching on in the own channel.*

*Then $`z`$ is given by the schedule.*

*Proof.* In each channel the events are alternately on and off, beginning with on. An *on-interval* goes from a switching on up to, but without, the next switching off. By (i) and (ii) for $`x`$ and for the residues of the other channels, the on-intervals of a channel have a length $`\ge0`$ also for $`c`$, and follow each other. For large $`C`$ the rule (R) says that at each place $`\ge0`$ the own channel is on if and only if no blocker is on. (Two blockers can be on at the same place.) So for an on-interval of the own channel and one of a blocker, one of them ends, in the lexicographic order, before the other begins or at the same time. By (ii), (iii), and since the order in one lap does not change, this holds for $`c`$, too. So the own channel and a blocker are never on at the same place.

We show that at each place $`n\equiv x`$, $`n\ge0`$, some channel is on. Only finitely many events have a place $`\le n`$. First suppose that there is a switching off among them, and let $`\varepsilon`$ be the last one in the lexicographic order. Choose a large $`C`$ that realizes the schedule up to a lap after $`\varepsilon`$. For $`C`$ some channel is on at the place of $`\varepsilon`$. Its switching on is not later than $`\varepsilon`$ in the lexicographic order, so by (i) its place for $`c`$ is at most that of $`\varepsilon`$, and so at most $`n`$. Its next switching off, if there is one, is later than $`\varepsilon`$ in the lexicographic order, so by the choice of $`\varepsilon`$ its place for $`c`$ is greater than $`n`$. So this channel is on at $`n`$. If there is no switching off up to $`n`$, we take the channel that is on for $`C`$ at the first place $`x\in[0,h)`$. It is switched on in the lap $`0`$, so this has the same place for $`c`$, and it is still on at $`n`$.

So the sequence that is defined by $`c`$ and the own channels satisfies (R). (R) determines the sequence, so it is $`z`$. $`\square`$

**Lemma 2.5.** *Each event of the lap $`s`$ in a channel of $`x`$ can be written with a point $`y\in A_\sigma`$ that is not a c-point as*

```math
q=\alpha_\sigma(y)+\frac{|\delta|h+\delta w}2,\qquad y=x+(\sigma-s)r\oplus\delta,\qquad\delta\in\lbrace0,1,-1\rbrace,
```

*where $`\sigma-s`$ and $`|\delta|`$ are given in the table.*

| Event | $`\sigma-s`$ | $`\lvert\delta\rvert`$ | $`\sigma-s`$ if a c-point is switched on |
|---|---|---|---|
| own channel, on | $`0`$ | $`0`$ | $`-2`$ |
| neighbour, on | $`0`$ | $`1`$ | $`-2`$ |
| c-channel, on | $`-1`$ | $`0`$ | $`-3`$ |
| own channel, off | $`-1`$ | $`0`$ | |
| neighbour, off | $`-1`$ | $`1`$ | |
| c-channel, off | $`-2`$ | $`0`$ | |

*Let two events as in 2.4(i), (ii) or (iii) belong to $`(\sigma,\delta)`$ and $`(\sigma',\delta')`$, and put $`g=s'-s\ge1`$, $`n=\sigma'-\sigma`$, $`k=|\delta|-|\delta'|-n`$ and $`\tau=|\delta|+|\delta'|+|n|`$. For $`g=1`$ we have $`k=\tau=2`$ if the first event is that a neighbour that is not a c-point is switched on and the second that the c-channel is switched off, and $`k+\tau\le2`$ in all other cases. If $`g`$ increases by $`1`$, then $`k`$ decreases by $`1`$ and $`\tau`$ increases by at most $`1`$.*

*Proof.* The delay of the channel $`x\oplus\delta`$ is $`b`$ for $`\delta=1`$ and $`a`$ for $`\delta=-1`$, which is $`(|\delta|h+\delta w)/2`$. For the events "on" the first two columns are the definitions. For the events "off" we use (F2), and then the point is not a c-point by 2.2. If a c-point is switched on, we use (2), and 2.2 again. In the cases (i), (ii), (iii) there are $`18`$, $`6`$ and $`4`$ kinds of pairs. For each one $`n=g+(\sigma'-s')-(\sigma-s)`$. The values of $`(k,\tau)`$ for $`g=1`$ are:

| (i) first event | own off | neighbour off | c-channel off |
|---|---|---|---|
| own on | $`(0,0)`$ | $`(-1,1)`$ | $`(1,1)`$ |
| own on, c-point | $`(-2,2)`$ | $`(-3,3)`$ | $`(-1,1)`$ |
| neighbour on | $`(1,1)`$ | $`(0,2)`$ | $`(2,2)`$ |
| neighbour on, c-point | $`(-1,3)`$ | $`(-2,4)`$ | $`(0,2)`$ |
| c-channel on | $`(-1,1)`$ | $`(-2,2)`$ | $`(0,0)`$ |
| c-channel on, c-point | $`(-3,3)`$ | $`(-4,4)`$ | $`(-2,2)`$ |

(ii) own off, then on in the six kinds of the first column, in the same order: $`(-2,2),(0,0),(-3,3),(-1,1),(-1,1),(1,1)`$. (iii) neighbour off, then own on: $`(-1,3)`$, for a c-point $`(1,1)`$; c-channel off, then own on: $`(-3,3)`$, for a c-point $`(-1,1)`$. The last sentence is clear from the definitions. $`\square`$

**Lemma 2.6** (from the schedule to the least period). *Let $`\gcd(a,b,r)=1`$, and let $`z`$ be given by the schedule for $`c`$.*

1. *In the case (H), $`p`$ is the least $`q\ge1`$ with $`Y+q=Y`$, where $`Y=Y_t`$ for large $`t`$. It divides $`h`$ and depends only on $`a,b,r`$.*
2. *Otherwise let $`P_0=a`$ in the case (+) and $`P_0=b`$ in the cases (−) and (0). Then $`P=c+P_0`$ is a period of $`z`$ from some place on. The difference $`S`$ of the largest and the smallest value of $`\alpha_t`$ does not depend on $`t`$, for large $`t`$. If $`c\gt S`$ and $`c\gt2S-P_0`$, and if the inequalities of 2.4 are strict for two events of the own channel, then $`p=P`$.*

*Proof.* (1) From some place on $`z`$ has the period $`h`$, and the row is $`Y`$. (2) The first two statements follow from (F5) and (F2). If the inequalities are strict for the own channel, then no on-interval and no gap between two of them is empty. So $`z(n)=1`$, $`z(n-h)=0`$ holds exactly at the places $`tc+\alpha_t(x)`$. Let $`p=P/k`$ with $`k\ge2`$. Let $`t`$ be large, let $`m`$ be the smallest value of $`\alpha_t`$, and $`n_0=tc+m`$. As $`Y_{t+1}\ne Y_t`$ and both have the same size, $`A_t\ne\emptyset`$. The places at which a point is switched on are in $`[n_0,n_0+S]`$ for the lap $`t`$ and in $`[n_0+P,n_0+P+S]`$ for the next one. These intervals are disjoint, as $`c\gt S`$. The place $`n_0`$ is of this kind, so $`n_0+ip`$ is, too, for $`0\le i\lt k`$, and it is less than $`n_0+P`$. So it belongs to the lap $`t`$, and $`(k-1)p\le S`$. This is $`(k-1)(c+P_0)\le kS`$, so $`c\le\frac k{k-1}S-P_0\le2S-P_0`$, a contradiction. $`\square`$

**Common factors.** If $`g=\gcd(a,b,c)`$, then $`z`$ is the sequence of $`\lbrace a/g,b/g,c/g\rbrace`$ with each term repeated $`g`$ times, and the least period is multiplied by $`g`$.

## 3 Coprime a and b

Let $`\gcd(a,b)=1`$. Then $`\mathbb Z/h`$ is one circle, and any two points $`u,v`$ satisfy $`v=u\oplus j`$ for some $`0\le j\le h-1`$. By 2.3,

```math
\max\alpha_t-\min\alpha_t\le\frac{w(h-1)}2\qquad\text{over the points of }A_t\text{ that are not c-points.} \qquad\text{(4)}
```

**Proof of Theorem 2(1).** We show that $`c\ge N_1`$ implies the conditions of 2.4. Let two events be as in 2.5, the first with $`(\sigma,y,\delta)`$ and the second with $`(\sigma',y',\delta')`$. We go back from the point in the later one of the laps $`\sigma,\sigma'`$ to its ancestor in the earlier one. Let $`e`$ be the sum of the $`|n|`$ signs on this way. If $`n\ge0`$, then the ancestor of $`y'`$ is $`v=y'-nr\oplus e`$, and $`\alpha_{\sigma'}(y')=\alpha_\sigma(v)+(nh+ew)/2`$; we put $`u=y`$. If $`n\lt0`$, then the ancestor of $`y`$ is $`u=y-|n|r\oplus e`$, and $`\alpha_\sigma(y)=\alpha_{\sigma'}(u)+(|n|h+ew)/2`$; we put $`v=y'`$. Let $`r\equiv\rho a\pmod h`$. In both cases $`v=u\oplus j`$ with

```math
j\equiv-g\rho+B\pmod h,\qquad B=\delta'-\delta+e\ (n\ge0),\quad B=\delta'-\delta-e\ (n\lt0),\qquad|B|\le\tau.
```

We take $`0\le j\le h-1`$. Then 2.3 gives

```math
q-q'\le f(j)+\frac{kh-Bw}2\le\frac{w(j-B)+kh}2\le\frac{w(h-1+\tau)+kh}2 .
```

We need $`q-q'\le gc`$. As $`2c\ge w(h+1)+2h`$, it is enough that

```math
w\bigl((g-1)h+g+1-\tau\bigr)+(2g-k)h\ge0.
```

For $`g=1`$ and $`k=\tau=2`$ the left side is $`0`$. For $`g=1`$ and $`k+\tau\le2`$ it is at least $`w(2-\tau)+\tau h=2w+\tau(h-w)\gt0`$. If $`g`$ increases by $`1`$, then by 2.5 the left side increases by at least $`wh+3h`$. So the conditions hold, and the inequality is strict unless $`g=1`$ and $`k=\tau=2`$; in particular it is strict for two events of the own channel. By 2.4, $`z`$ is given by the schedule, and 2.6 gives the periods. $`\square`$

**Proof of Theorem 2(2).** Let $`c\ge\max(N_1,w(h-1))`$. In the case (H) we use 2.6(1). Otherwise, for large $`t`$ all kinks are isolated [I, Section 4], so there are no c-points (a c-point needs two neighbouring kinks, see the proof of 2.2), and $`S\le w(h-1)/2`$ by (4). So $`c\gt2S-P_0`$, and $`c\ge N_1\gt S`$. By 2.6(2), $`p=P`$. $`\square`$

*Remark.* The proof of 2.6 shows more: if $`p=P/k`$ with $`k\ge3`$, then $`c\le\frac32S-P_0`$. So for $`c\ge\max(N_1,\frac34w(h-1))`$, outside of the case (H), $`p`$ is $`P`$ or $`P/2`$.

**Proof of Proposition 4.** Here $`h=2k+1`$, $`w=2k-1`$ and $`c=(k-1)(b+1)`$. In Proposition 2.5 of [Z] one writes $`c=t(b+1)+r`$; here $`r=0`$ and $`t=k-1`$. Part (6) says $`p=b-1`$ for $`t+r/2=k-1`$, and part (5) says $`p=c+1`$ for $`t+r/2\ge k`$ (both for $`c\gt b+1`$ and even $`r\le b-4`$). We have $`b-1\ne c+1`$, and $`b-1`$ does not divide $`h=b+1`$, since $`b\ge6`$. $`\square`$

## 4 Common divisors of a and b

In this section $`d=\gcd(a,b)\ge2`$ and $`\gcd(a,b,r)=1`$, so $`\gcd(d,r)=1`$. As $`w`$ is a multiple of $`d`$, $`w\ge2`$. Lemma 2.3 compares only points of the same class. To compare different classes we use the kinks.

**Facts on kinks from [I].** Let $`x\in K_t`$ and $`v=x+r`$. Exactly one of $`v,v\oplus1`$ is in $`Y_{t+1}`$. The *sign* $`s_t(x)`$ is $`+1`$ if it is $`v`$ and $`-1`$ if it is $`v\oplus1`$. If $`x,x\oplus1\in K_t`$, then neither of them *survives*. All other kinks survive: they have an *image* $`x+r\oplus s_t(x)\in K_{t+1}`$. Different kinks have different images, all kinks of $`K_{t+1}`$ are images, and the images have the same cyclic order [I, 3.2, 3.4(a), 3.5]. We speak of the same kink in later laps. An *overlap* is an $`x\in K_t`$ with $`x+r\in K_t`$.

- **(K1)** If $`x`$ is not an overlap, then exactly one of $`v,v\oplus1`$ is in $`Y_t`$, and it is the one that is in $`Y_{t+1}`$ [I, 3.2(b)].
- **(K2)** If the images of $`x`$ and $`y`$ are $`x'`$ and $`y'=x'+r`$, then $`y=x+r`$ [I, 3.3]. If both kinks of an overlap $`x`$ survive, then $`s_t(x)=+1`$ [I, 3.4].
- **(K3)** The distance from a kink to the next one in its class is odd (it is $`L`$ if there is only one), and the points of $`Y_t`$ between $`x`$ and the next kink are $`x\oplus2,x\oplus4,\dots`$ [I, 4.1; the proof is valid for all $`t`$].
- **(K4)** $`K_0`$ is a set of $`|(b\bmod2a)-a|`$ consecutive integers in $`[b-a,b)`$ [I, 3.1(a)]. This number is a multiple of $`d`$, so each class contains the same number of kinks of $`Y_0`$.

For a kink that survives up to the lap $`t`$ let $`V(x)`$ be the sum of its signs in the laps $`0,\dots,t-1`$, its *displacement*.

**Lines.** For $`k\in\mathbb Z/d`$ the *line* $`k`$ consists of the classes $`k+tr\bmod d`$ in the laps $`t=0,1,2,\dots`$ The image of a kink and the children in a lineage are on the same line. The class of the line $`k`$ in the lap $`t+1`$ is the class of the line $`k+r`$ in the lap $`t`$. So for this class $`F_t`$ comes from the line $`k`$, and $`Y_t`$ from the line $`k+r`$. We say that the line $`k+r`$ is *in front of* the line $`k`$. As $`\gcd(d,r)=1`$, $`k,k+r,k+2r,\dots`$ are all lines.

**Lemma 4.1.** *Let $`q\in A_t`$ be not a c-point, and let $`x\in K_t`$ be a kink on the same line. Then $`|E(q)+V(x)|\le L-3`$.*

*Proof.* We follow the ancestor of $`q`$ and the kink through the laps and write the ancestor as $`x\oplus\pi`$. It is in the row, and $`x,x\oplus1`$ are not, so we can take $`2\le\pi\le L-1`$. In one lap the lineage moves by $`r\ominus e`$ and the kink by $`r\oplus s`$, so $`\pi`$ changes to $`\pi-e-s`$, which is between $`0`$ and $`L+1`$. It is not congruent to $`0`$ or $`1`$ modulo $`L`$, for the same reason as before. So it is again between $`2`$ and $`L-1`$. The sum of all changes is $`-E(q)-V(x)`$. $`\square`$

**Lemma 4.2.** *Let $`x`$ and $`y`$ be kinks of $`Y_t`$ on the lines $`k`$ and $`k+r`$. Then $`|V(y)-V(x)|\le L+1`$.*

*Proof.* In each lap $`x+r`$ and $`y`$ are in the same class. We write $`y=x+r\oplus Q`$ and follow the integer $`Q`$, which changes in one lap to $`Q'=Q+s(y)-s(x)`$. We consider laps in which both survive.

- If $`Q\equiv0\pmod L`$, then $`x`$ is an overlap whose two kinks survive, so $`s(x)=+1`$ by (K2), and $`Q'=Q`$ or $`Q'=Q-2`$.
- If $`Q\not\equiv0`$, then $`Q'\not\equiv0`$ by (K2).
- If $`Q\equiv1`$, then $`x+r=y\ominus1`$ is not a kink, since $`y`$ survives. So $`x`$ is not an overlap. As $`x+r\oplus1=y\notin Y_t`$, (K1) gives $`x+r\in Y_t`$ and $`s(x)=+1`$, so $`Q'=Q`$ or $`Q'=Q-2`$.
- If $`Q\equiv-1`$, then $`x+r=y\oplus1`$ is not a kink and not in $`Y_t`$, so $`s(x)=-1`$, and $`Q'=Q`$ or $`Q'=Q+2`$.

In each step $`Q`$ changes by $`0`$ or $`\pm2`$. So if $`mL\lt Q_0\lt(m+1)L`$ at the beginning, then $`Q`$ remains in $`[mL-1,(m+1)L+1]`$: it can go from $`mL+1`$ to $`mL-1`$, but from there it can only remain or return, and it never is a multiple of $`L`$; the same holds at the other end. Let $`m=0`$, without loss of generality. For $`Q_0=1`$ the last two points give $`Q\in\lbrace1,-1\rbrace`$ in all laps, and for $`Q_0=L-1`$ they give $`Q\in\lbrace L-1,L+1\rbrace`$. For $`2\le Q_0\le L-2`$ we have $`-1\le Q\le L+1`$. In all these cases $`|Q-Q_0|\le L-1`$. If $`Q_0\equiv0`$, say $`Q_0=0`$, then $`Q`$ remains $`0`$ or becomes $`-2`$ in some lap, and after that it is in $`[-L-1,1]`$. So $`|Q-Q_0|\le L+1`$. Finally $`Q-Q_0=V(y)-V(x)`$. $`\square`$

**Lemma 4.3.** *Suppose that the line $`k+r`$ has no kink in the lap $`T`$.*

*(a) Then it has none in all later laps. For $`t\ge T`$ each $`q\in A_{t+1}`$ on the line $`k`$ is not a c-point, and $`e=+1`$ in the step to its parent.*

*(b) The line $`k`$ has no kink in the lap $`T+L/2`$ and later.*

*Proof.* Kinks come only from kinks of the same line, so the first statement is clear. In a class without kinks the row is alternating, so $`L`$ is even.

(a) The class of $`q`$ in the row $`Y_t`$ belongs to the line $`k+r`$, so it is alternating, and $`q\notin Y_t`$. So $`q\ominus1,q\oplus1\in Y_t`$, and (1) has both terms. Let $`u=q\ominus1-r`$, so that $`u\oplus2=q\oplus1-r`$. By 2.3 for $`j=2`$, $`\alpha_t(u)+a\le\alpha_t(u\oplus2)+w+a=\alpha_t(u\oplus2)+b`$. So the term with $`b`$ gives the maximum.

(b) Let $`x`$ be a kink on the line $`k`$ in a lap $`t\ge T`$. It is not an overlap, so by (K1) $`s_t(x)=+1`$ if and only if $`x+r\in Y_t`$. The class of $`x+r`$ is alternating in $`Y_t`$, and the distances of successive kinks are odd by (K3). So the signs of the kinks of the class alternate, and their number is even, because the sum of the distances is $`L`$. The sign of a kink that survives does not change: in the class of the line $`k+r`$ the row $`F_t`$ is alternating, so $`Y_{t+1}=F_t\oplus1`$ there. Let $`x'=x+r\oplus s`$ be the image. Then $`s_{t+1}(x')=+1`$ if and only if $`x'+r\in F_t\oplus1`$, that is, $`x+r\oplus(s-1)\in Y_t`$. For $`s=+1`$ this is true. For $`s=-1`$ it says $`x+r\ominus2\in Y_t`$, which is equivalent to $`x+r\in Y_t`$ and false. So we can form pairs of a kink with the sign $`+1`$ and the next one, which has the sign $`-1`$, and each kink is in one pair. By [I, 3.4(a)] two neighbouring kinks $`x,x\oplus1`$ have the signs $`+1`$ and $`-1`$, in this order. So a kink can vanish only together with its partner. The distance $`m`$ of the two is odd and $`\le L-1`$, and it decreases by $`2`$ in each lap. If it is $`1`$, both vanish in the next lap. So both have vanished after at most $`(m-1)/2+1\le L/2`$ laps. $`\square`$

**Lemma 4.4.** *Let $`q,q'\in A_t`$ be not c-points, in any classes. Then $`|E(q)-E(q')|\le2h-3`$.*

*Proof.* Let $`T_k`$ be the first lap in which the line $`k`$ has no kink ($`\infty`$ if there is none), and $`t^*=\min T_k`$.

*Let $`t\lt t^*`$.* Then each line has a kink in the lap $`t`$. From the line of $`q`$ we reach the line of $`q'`$ in at most $`\lfloor d/2\rfloor`$ steps $`k\to k+r`$, or in as many steps $`k\to k-r`$. We choose a kink on each of these lines, and use 4.1 at both ends and 4.2 for each step. This gives

```math
|E(q)-E(q')|\le B_0:=2(L-3)+\lfloor d/2\rfloor(L+1).
```

*Let $`t^*=0`$.* By (K4) no line has a kink in the lap $`0`$. By 4.3(a) all steps are $`e=+1`$, and $`E(q)=E(q')`$.

*Let $`t\ge t^*\ge1`$ and $`T_{k_0}=t^*`$.* By 4.3(b), $`T_{k_0-ir}\le t^*+iL/2`$ for $`i\ge0`$. By 4.3(a) the steps on the line $`k_0-(i+1)r`$ are all $`e=+1`$ from the lap $`t^*+iL/2`$ on. For $`i=0,\dots,d-1`$ these are all lines. So from the lap $`t^*+(d-1)L/2`$ on the differences do not change. In the lap $`t^*-1`$ they are at most $`B_0`$ by the first case. In each of the at most $`1+(d-1)L/2`$ steps in between, a difference increases by at most $`2`$. So

```math
|E(q)-E(q')|\le B_0+2+(d-1)L=h+L-4+\lfloor d/2\rfloor(L+1).
```

This bound holds in all three cases. For $`d=2`$ we have $`L=h/2`$, and it is $`2h-3`$. For $`d\ge3`$ we have $`L\le h/3`$ and $`d\le h/3`$, and it is at most $`h+h/3-4+h/2+h/6=2h-4`$. $`\square`$

**Proof of Theorem 3.** For $`\gcd(a,b)=1`$ it follows from Theorem 2(1), as $`N_1\le h(w+2)`$. Let $`d\ge2`$. As in the proof of Theorem 2(1) we take two events and go back from the point in the later one of the laps $`\sigma,\sigma'`$ by $`|n|`$ laps. In each lap $`E`$ changes by $`1`$, so by 4.4 $`|E(y)-E(y')|\le2h-3+|n|`$. By (3),

```math
q-q'\le b-1+\frac{(2h-3+|n|)w-nh}2+\frac{(|\delta|-|\delta'|)h+(\delta-\delta')w}2\le b-1+\frac{(2h-3+\tau)w+kh}2 .
```

Let $`g=1`$. For $`k=\tau=2`$ the right side is $`b-1+h+(2h-1)w/2`$. This is less than $`h(w+2)`$, because $`h(w+2)-h-hw+w/2-b+1=h+w/2-b+1=h/2+1`$. For $`k+\tau\le2`$ we have $`\tau w+kh\le(\tau+k)h\le2h`$, and the right side is smaller than in the first case. If $`g`$ increases by $`1`$, then $`k`$ decreases by $`1`$ and $`\tau`$ increases by at most $`1`$, so the right side does not increase, while $`gc`$ increases. So $`q-q'\lt gc`$ in all cases, and 2.4 applies. $`\square`$

**Proof of Theorem 1.** *Let $`\gcd(a,b,c)=1`$ and $`d\ge2`$.* Let $`c\ge2hw+a`$. As $`w\ge2`$, we have $`2hw\ge h(w+2)`$, so Theorem 3 applies, and its proof gives strict inequalities in 2.4. In the case (H) we use 2.6(1). Otherwise, for large $`t`$ there are no c-points, as in the proof of Theorem 2(2), and by (3) and 4.4

```math
S\le S_0:=b-1+\frac{(2h-3)w}2 .
```

As $`P_0\ge a`$ and $`2b-3w=3a-b`$,

```math
2S-P_0\le2(b-1)+(2h-3)w-a=2hw+2a-b-2\lt2hw+a\le c .
```

Also $`S_0\lt hw+b\lt c`$. So $`p=P`$ by 2.6(2).

*Let $`\gcd(a,b)=1`$.* If $`w=1`$, then $`N_1=(3h+1)/2\lt2h+a`$ and $`w(h-1)\lt2h`$. If $`w\ge2`$, then $`N_1\le hw+w\lt2hw`$, because $`h\le hw/2`$, and $`w(h-1)\lt2hw`$. So Theorem 2(2) applies.

*Let $`g=\gcd(a,b,c)\gt1`$.* Then $`g=\gcd(a,b,r)`$ depends only on the residue. We apply the first two cases to $`\lbrace a/g,b/g,c/g\rbrace`$. This is possible, because $`c/g\ge2hw/g+a/g\ge2(h/g)(w/g)+a/g`$. The residue of $`c/g`$ modulo $`h/g`$ depends only on $`r`$, and all periods are multiplied by $`g`$. $`\square`$

## 5 Down to $`N_1`$ for coprime a and b

In this section $`\gcd(a,b)=1`$, and the residue class of $`r`$ is not in the case (H).

**Losses.** Let $`\lambda_t`$ be the number of the $`x\in A_t`$ with $`x+r\notin Y_t`$. These are the points that are switched on in the lap $`t`$ and cause no switching off in the next lap.

**Lemma 5.1.** *$`\lambda_0+\dots+\lambda_t=|F_t\setminus Y_t|`$ for all $`t\ge0`$. For large $`t`$, $`\lambda_t=0`$. Let $`\Lambda=\sum_t\lambda_t`$, and let $`\kappa`$ be the number of kinks of $`Y_t`$ and $`\nu`$ the number of points of $`A_t`$, for large $`t`$. Then*

```math
\nu+\Lambda=\frac{h-\kappa}2. \qquad\text{(5)}
```

*Proof.* We have $`A_t+r=F_t\setminus F_{t-1}`$ and $`F_{t-1}\cap Y_t=\emptyset`$ by (F1). So $`|F_t\setminus Y_t|=\lambda_t+|F_t\cap F_{t-1}|`$. By (F2), $`|F_t\cap F_{t-1}|=|Y_t\cap Y_{t-1}|=|Y_{t-1}\setminus F_{t-1}|`$, and this is $`|F_{t-1}\setminus Y_{t-1}|`$, as $`|F_{t-1}|=|Y_{t-1}|`$. The first statement follows by induction. For large $`t`$ the rows are translates of each other by (F5), so $`|F_t\setminus Y_t|`$ is constant and $`\lambda_t=0`$. Then $`\nu=|(A_t+r)|=|F_t\cap Y_t|`$ by (F2), and $`|F_t|=(h-\kappa)/2`$ by (K3). $`\square`$

For large $`t`$ all kinks survive in all later laps. Let $`\kappa\gt0`$; the case $`\kappa=0`$ is treated separately and does not use $`\Delta`$. For two of these kinks $`y,y'`$ the difference $`V(y)-V(y')`$ does not depend on $`t`$, because the signs are equal from some lap on (F5). Let

```math
\Delta=\max_{y,y'}\bigl(V(y)-V(y')\bigr)\ge0 .
```

**The final intervals.** Let $`t`$ be large, and let (+) or (−) hold, so that $`\kappa\ge1`$. Let $`\sigma=+1`$ in (+) and $`\sigma=-1`$ in (−). For $`x\in K_t`$ let $`v=x+r`$, and let $`\hat\tau(x)`$ be the first kink of $`Y_t`$ strictly after $`v`$ in the direction $`\sigma`$ (that is, among $`v\oplus\sigma,v\oplus2\sigma,\dots`$). For $`\kappa=1`$ this may be a full turn. Let $`d(x)`$ be the distance from $`v`$ to $`\hat\tau(x)`$. If $`x`$ is not an overlap, then by (K1) and (K3) $`d(x)`$ is odd, and $`\hat\tau(x)`$ is the target of $`x`$ in [I]. If $`x`$ is an overlap, then $`\sigma=+1`$ by (K2), and $`d(x)`$ is the distance of two successive kinks, so it is odd, too. (The target in [I] is then $`v`$ itself. With this choice the next lemma would be false; an example is $`(a,b,r)=(3,5,0)`$.) Let $`d(x)=2n_x+1`$.

**Lemma 5.2.** *(a) $`\hat\tau`$ is a bijection of $`K_t`$ that preserves the cyclic order.*
*(b) In the case (+), $`A_t`$ is the disjoint union of the sets $`\lbrace x\oplus2,x\oplus4,\dots,x\oplus2n_x\rbrace`$, $`x\in K_t`$. In the case (−), $`A_t`$ is the disjoint union of the sets $`\lbrace x\ominus1,x\ominus3,\dots,x\ominus(2n_x-1)\rbrace`$. We call these sets the* intervals. *So $`\sum_xn_x=\nu`$.*

*Proof.* Let $`\sigma=+1`$. The points $`v=x+r`$ are the kinks of $`F_t`$. Let $`v''`$ be the next one after $`v`$. We claim that exactly one kink of $`Y_t`$ is among the points after $`v`$ up to and including $`v''`$. For $`\kappa=1`$ this is clear. Let $`\kappa\ge2`$. If there were none, then $`v`$ and $`v''`$ would have the same first kink of $`Y_t`$ after them. Both distances to it are odd, so the distance from $`v`$ to $`v''`$ would be even, against (K3) for $`F_t`$. So there is at least one for each $`v`$, and there are as many kinks as arcs. This proves (a), because the kink in the arc after $`v`$ is $`\hat\tau(x)`$. In the arc the points of $`F_t`$ are $`v\oplus2,v\oplus4,\dots`$ up to $`v''\ominus1`$. The points of $`Y_t`$ before $`\hat\tau(x)`$ are $`v\oplus2,\dots,v\oplus2n_x`$ (and $`v`$, if $`x`$ is not an overlap). After $`\hat\tau(x)`$ they are at even distances from it, so at odd distances from $`v`$. So the points of $`Y_t\cap F_t`$ in the arc are $`v\oplus2,\dots,v\oplus2n_x`$. As $`\lambda_t=0`$, $`A_t+r=Y_t\cap F_t`$. For $`\sigma=-1`$ there are no overlaps, and the proof is the same with the arc from $`v''`$, the kink of $`F_t`$ before $`v`$, to $`v`$: with $`z=\hat\tau(x)`$ the points of $`Y_t\cap F_t`$ in it are $`z\oplus2,\dots,z\oplus2n_x=v\ominus1`$. $`\square`$

**Lemma 5.3.** *Let $`q\in A_t`$ be in the interval of $`x`$, and let $`z=\hat\tau(x)`$. In (+) write $`q=x\oplus\rho`$ and $`q+r=z\ominus\eta`$; in (−) write $`q+r=z\oplus\rho`$ and $`q=x\ominus\eta`$. Then $`\rho+\eta=2n_x+1`$, $`\rho\ge2`$, $`\eta\ge1`$ and*

```math
2-\rho-V(x)\le E(q)\le\eta-1-V(z)\ \text{ in }(+),\qquad2-\rho-V(z)\le E(q)\le\eta-1-V(x)\ \text{ in }(-). \qquad\text{(6)}
```

*Proof.* The first statements are clear from 5.2. Let (+) hold. Let $`q_s,x_s,z_s`$ be the ancestor of $`q`$ and the places of the two kinks in the lap $`s`$. Then $`q_s\in Y_s`$ and $`q_s+r\in Y_s`$: for $`s\lt t`$ because $`q_s`$ is a parent, so that $`q_s+r`$ is one of the neighbours in (1); for $`s=t`$ because $`\lambda_t=0`$. We write $`q_s=x_s\oplus\rho_s`$ and $`q_s+r=z_s\ominus\eta_s`$. As the two points of a kink are not in the row, we can take $`2\le\rho_s\le h-1`$ and $`1\le\eta_s\le h-2`$. In one lap $`\rho_s`$ changes to $`\rho_s-e-s(x_s)`$ and $`\eta_s`$ to $`\eta_s+e+s(z_s)`$ (up to multiples of $`h`$). The changes are $`0`$ or $`\pm2`$, and the forbidden values $`0,1`$ and $`h,h+1`$ for $`\rho`$, $`-1,0`$ and $`h-1,h`$ for $`\eta`$, cannot be jumped over. So there are no multiples of $`h`$, and $`\rho=\rho_0-E(q)-V(x)`$, $`\eta=\eta_0+E(q)+V(z)`$. With $`\rho_0\ge2`$ and $`\eta_0\ge1`$ this is (6). In (−) the point $`q_s+r`$ is compared with $`z_s`$ from the other side and $`q_s`$ with $`x_s`$, which exchanges $`x`$ and $`z`$. $`\square`$

**Lemma 5.4.** *Let $`t`$ be large, let $`P_0`$ and $`S`$ be as in 2.6, and let $`m=\min\alpha_t`$. Let $`G`$ be the largest distance of successive places in $`[tc+m-P_0,tc+m+S]`$ at which $`z`$ changes on a residue in the lap $`t`$. If $`\kappa\ge1`$, then*

```math
S+G\le\max\Bigl(w(\nu-1)+b,\;2b-1+w(\nu+\Delta-2)\Bigr). \qquad\text{(7)}
```

*If $`\kappa=0`$, then $`S+G\le\frac12w(h-1)+b`$.*

*Proof.* The changes in the lap $`t`$ are at the times $`\alpha_t(q)`$ and, by (F2) and (F5), $`\alpha_t(q)-P_0`$, for $`q\in A_t`$.

Let $`q_1,\dots,q_\nu`$ be the points of $`A_t`$ in the direction $`\oplus`$ of the circle. A *drop* is a number $`\alpha_t(q_i)-\alpha_t(q_{i+1})`$, with $`q_{\nu+1}=q_1`$. Let $`D`$ be the largest drop. Suppose that no point of $`A_t`$ has a time strictly between two times $`g_1\lt g_2`$ in $`[m,m+S]`$. On the way from a point with the largest time to a point with the smallest one there is a drop from a time $`\ge g_2`$ to a time $`\le g_1`$. So $`g_2-g_1\le D`$. The distance of $`m-P_0`$ and $`m`$, which are both times of changes, is $`P_0\le b`$. So $`G\le\max(b,D)`$.

*Let $`\kappa=0`$.* Then $`h`$ is even, the rows are alternating, and as $`Y_{t+1}\ne Y_t`$, $`A_t=Y_t`$. So $`q_{i+1}=q_i\oplus2`$, and all drops are at most $`f(2)=w\lt b`$ by 2.3. So $`G\le b`$, and $`S\le w(h-1)/2`$ by (4).

*Let $`\kappa\ge1`$.* If $`\nu=1`$, then $`S=0`$, $`D=0`$, $`G\le b`$, and (7) holds. Let $`\nu\ge2`$. Let $`q,q'`$ be different points of $`A_t`$, in the intervals of $`x`$ and $`x'`$, with $`\rho,\eta`$ and $`\rho',\eta'`$. By (6),

```math
E(q)-E(q')\le\eta+\rho'-3+\Delta. \qquad\text{(8)}
```

- If the intervals are different, then $`\eta\le2n_x-1`$ and $`\rho'\le2n_{x'}`$, so $`E(q)-E(q')\le2(n_x+n_{x'})-4+\Delta\le2\nu-4+\Delta`$.
- If they are equal and $`q'`$ comes before $`q`$, then $`\rho'\le\rho-2`$ and $`E(q)-E(q')\le2n_x-4+\Delta\le2\nu-4+\Delta`$.
- If they are equal and $`q`$ comes before $`q'`$, then $`q'`$ is reached from $`q`$ in at most $`n_x-1`$ steps $`\oplus2`$, and $`\alpha_t(q)-\alpha_t(q')\le w(n_x-1)`$ by 2.3.
- If $`q=q_i`$ is the last point of an interval and $`q'=q_{i+1}`$ the first point of the next one that is not empty, then $`\eta=1`$ and $`\rho'=2`$, so $`E(q)-E(q')\le\Delta`$, and by (3) the drop is at most $`b-1+w\Delta/2`$. The drops inside of an interval are at most $`w\lt b`$. So $`G\le b+w\Delta/2`$.

Now let $`q`$ have the largest and $`q'`$ the smallest time. In the third case all drops from $`q`$ to $`q'`$ are inside of the interval, so $`G\le\max(b,w)=b`$ by the argument above, and $`S+G\le w(\nu-1)+b`$. In the first two cases $`S\le b-1+w(\nu-2+\Delta/2)`$ by (3), and $`S+G\le2b-1+w(\nu-2+\Delta)`$. $`\square`$

**Proof of Theorem 5.** Let $`c\ge N_1`$. By Theorem 2(1) and its proof $`z`$ is given by the schedule, with strict inequalities for the own channel, and it has eventually the period $`P=c+P_0`$. First we show $`S+G\lt N_1`$. For $`\kappa=0`$ this follows from 5.4, as $`N_1=w(h-1)/2+w+h`$. Let $`\kappa\ge1`$. By (5), $`\nu\le(h-1)/2`$, so $`w(\nu-1)+b\lt wh/2+h\lt N_1`$. For the second term in (7) we use (5) and $`2b=h+w`$:

```math
N_1-\bigl(2b-1+w(\nu+\Delta-2)\bigr)=1+w\Bigl(\frac\kappa2+\frac32+\Lambda-\Delta\Bigr)\ge1+\frac w2\gt0 .
```

Now let $`p=P/k`$ with $`k\ge2`$. For large $`n`$ the set of the places $`n`$ with $`z(n)\ne z(n-h)`$ is invariant under the translations by $`P`$ and by $`p`$. As $`c\gt S`$, it consists of clusters: the changes of the lap $`t`$ are in $`[tc+m-P_0,tc+m+S]`$, both ends are changes, and the next cluster is this one plus $`P`$. So the distance from the last change of a cluster to the first one of the next cluster is $`P-(S+P_0)=c-S`$, and the distances of successive changes in a cluster are at most $`G\lt c-S`$. So the distance $`c-S`$ occurs exactly once in each period $`P`$. But the translation by $`p`$ maps it to another place with the same distance. This is a contradiction. So $`p=P`$. This holds for all $`c\ge N_1`$ in the class. $`\square`$

**When the numbers of kinks and overlaps are constant.** Now suppose:

> **(K)** $`|K_t|`$ and the number of the overlaps in $`K_t`$ do not depend on $`t\ge0`$.

This means that $`t_1=0`$ in [I, Section 4]. So all kinks survive in all laps, no two kinks are neighbours, the image of an overlap is an overlap, the image of a kink that is not an overlap is not an overlap, and overlaps have the sign $`+1`$. Let $`\kappa\ge1`$. We define $`\hat\tau(x)`$ and $`d_t(x)`$ now for all $`t\ge0`$: if $`x\in K_t`$ is not an overlap, $`\hat\tau(x)`$ is the first kink of $`Y_t`$ after $`v=x+r`$ in the direction $`s_t(x)`$; if it is one, the first kink strictly after $`v`$ in the direction $`+1`$. In the first case it is the target of [I]. All $`d_t(x)`$ are odd, and $`d_t(x)\ge3`$ for overlaps, since no two kinks are neighbours. For large $`t`$ this is the definition used above.

**Lemma 5.5.** *Let (K) hold.*

*(a) $`\hat\tau`$ is, as a map of the kinks, the same in all laps. If the kinks are numbered in cyclic order by $`\mathbb Z/\kappa`$, it is $`i\mapsto i+j`$ for some $`j`$.*

*(b) Let $`z=\hat\tau(x)`$. If $`s_t(z)=s_t(x)`$, then $`d_{t+1}(x)=d_t(x)`$ and $`s_{t+1}(x)=s_t(x)`$. If $`s_t(z)=-s_t(x)`$ and $`d_t(x)\ge3`$, then $`d_{t+1}(x)=d_t(x)-2`$ and $`s_{t+1}(x)=s_t(x)`$. If $`s_t(z)=-s_t(x)`$ and $`d_t(x)=1`$, then $`d_{t+1}(x)=1`$ and $`s_{t+1}(x)=-s_t(x)`$.*

*(c) $`V(z)-V(x)=s_f(x)d_f(x)-s_0(x)d_0(x)`$ for all large $`f`$, where $`V`$ is taken at the lap $`f`$.*

*Proof.* For kinks that are not overlaps, (b) and the first statement of (a) are [I, Lemma 4.3]. Let $`x`$ be an overlap and $`x'`$ its image. By (K2) $`x'+r`$ is the image of the kink $`v`$. The images have the same cyclic order, so the next kink after $`x'+r`$ is the image of $`z`$. The kink $`v`$ has the sign $`+1`$ [I, 3.3], so the distance changes by $`s_t(z)-1`$. This proves (b) for overlaps. By 5.2(a), for large $`t`$ the map $`\hat\tau`$ is a bijection that preserves the cyclic order, so it is $`i\mapsto i+j`$.

(c) By (b) the number $`s_t(x)d_t(x)`$ changes in one lap by $`s_t(z)-s_t(x)`$ in all three cases. The sum over $`t=0,\dots,f-1`$ is the statement. $`\square`$

**Lemma 5.6.** *Let (K) hold and $`j\ne0`$ in 5.5(a). Let $`\mu`$ be the number of kinks in $`K_0`$ that are not overlaps. Then $`h-\sum_xd_0(x)\ge2\mu`$.*

*Proof.* As $`j\ne0`$, $`\kappa\ge2`$. We consider the lap $`0`$. The kinks $`k_i`$, $`i\in\mathbb Z/\kappa`$, cut the circle into $`\kappa`$ arcs $`[k_i,k_{i+1})`$. Their lengths are odd, and at least $`3`$. Each point $`v=x+r`$ lies in one arc, at its beginning if and only if $`x`$ is an overlap. The two ends of the arc of $`v`$ are the only candidates for $`\hat\tau(x)`$, and for an overlap it is the end $`k_{i+1}`$.

*An arc contains at most two points $`v`$. If there are two, $`v_x`$ before $`v_y`$, then neither $`x`$ nor $`y`$ is an overlap, $`\hat\tau(x)=k_i`$ and $`\hat\tau(y)=k_{i+1}`$.* Let $`v_x`$ before $`v_y`$ be successive points $`v`$ in the arc $`[k_i,k_{i+1})`$. Then $`y`$ is the next kink after $`x`$, and by 5.5(a) $`\hat\tau(y)`$ is the next kink after $`\hat\tau(x)`$. If $`\hat\tau(x)=k_i`$ and $`\hat\tau(y)=k_{i+1}`$, then $`x`$ is not an overlap, and neither is $`y`$, as $`v_y\ne k_i`$. Otherwise $`\hat\tau(x)=k_{i+1}`$ and $`\hat\tau(y)=k_i`$, so $`\kappa=2`$. The distance from $`x`$ to $`y`$ is the one from $`v_x`$ to $`v_y`$, which is less than the length of the arc $`[k_i,k_{i+1})`$. So $`x\ne k_i`$, and $`x=k_{i+1}=\hat\tau(x)`$, against $`j\ne0`$. If there were three points $`v`$ in an arc, then the middle one would have both ends of the arc as $`\hat\tau`$.

*Counting.* For each arc we take its length minus the sum of $`d_0(x)`$ for the $`v_x`$ in it. For an arc with an overlap this is $`0`$. For an arc with one $`v_x`$, not of an overlap, it is the distance of $`v_x`$ to the end that is not $`\hat\tau(x)`$. This is even and not $`0`$, so at least $`2`$. For an arc with two it is the distance of $`v_x`$ and $`v_y`$, at least $`1`$. For an arc without a point $`v`$ it is at least $`3`$. As there are $`\kappa`$ arcs and $`\kappa`$ points $`v`$, there are as many arcs without a point as arcs with two. Such a pair of arcs gives at least $`4`$, for two kinks that are not overlaps. The sum over all arcs is at least $`2\mu`$. $`\square`$

**Proof of Theorem 6.** For $`\kappa=0`$ there is nothing to prove. Let $`\kappa\ge1`$, and let $`\sigma`$ be the final sign. We call the sets of kinks $`\lbrace i,i+j,i+2j,\dots\rbrace`$ *orbits*.

*If $`j=0`$&#8203;*, then $`\hat\tau(x)=x`$, and by 5.5(b) no sign changes. In the end all signs are $`\sigma`$, so all signs are $`\sigma`$ in all laps, and $`\Delta=0`$.

*Let $`j\ne0`$.*

*Steps 1 and 2 are from report ANS-684.*

*Step 1. In each orbit there is a kink whose sign is $`\sigma`$ in all laps.* By 5.5(b) the distances do not increase, a sign changes only if the distance is $`1`$, and a distance that is $`1`$ remains $`1`$. If the orbit contains a kink with $`d_f(x)\gt1`$ for large $`f`$, then its sign never changes. Otherwise let $`t^*`$ be the first lap in which all distances in the orbit are $`1`$. From then on $`s_{t+1}(x)=s_t(\hat\tau(x))`$ in the orbit, by 5.5(b). So the signs of the orbit are only permuted, and as they are all $`\sigma`$ in the end, they are all $`\sigma`$ from the lap $`t^*`$ on. If $`t^*=0`$, we are done. Otherwise there is an $`x`$ in the orbit with $`d_{t^*-1}(x)\gt1`$. Its sign did not change up to the lap $`t^*`$, so it always was $`\sigma`$.

*Step 2.* Let $`f`$ be large. A kink as in Step 1 has $`V=\sigma f`$. For $`\sigma=+1`$ this is the largest possible value of $`V`$, for $`\sigma=-1`$ the smallest. It is attained in each orbit. So $`\Delta`$ is the largest difference $`V(y)-V(y')`$ of two kinks *in the same orbit*.

*Step 3.* Let $`\gamma(x)=V(\hat\tau(x))-V(x)`$. The sum of $`\gamma`$ over an orbit is $`0`$. By 5.5(b), if $`s_0(x)\ne\sigma`$, then the sign changes at some time, so $`d_f(x)=1`$; and always $`d_f(x)\le d_0(x)`$. So by 5.5(c)

```math
\sigma\gamma(x)=d_0(x)+1\ \text{ if }s_0(x)\ne\sigma,\qquad\sigma\gamma(x)=d_f(x)-d_0(x)\le0\ \text{ if }s_0(x)=\sigma .
```

For $`y,y'`$ in the same orbit, $`V(y)-V(y')`$ is the sum of $`\gamma`$ over some successive elements of the orbit. So it is at most the sum of the positive values of $`\gamma`$ in the orbit, which is equal to minus the sum of the negative ones. So

```math
\Delta\le\Pi:=\sum_{s_0(x)\ne\sigma}(d_0(x)+1)=\sum_{s_0(x)=\sigma}(d_0(x)-d_f(x)),
```

where the sums are over all kinks. Let $`M`$ be the number of the kinks with $`s_0(x)\ne\sigma`$. We add the two expressions and use $`d_f(x)=1`$ for these kinks:

```math
2\Pi=\sum_xd_0(x)-\sum_xd_f(x)+2M .
```

By 5.2(b), $`\sum_xd_f(x)=2\nu+\kappa`$, and this is $`h-2\Lambda`$ by (5). So $`2(\Lambda-\Pi)=h-\sum_xd_0(x)-2M\ge2(\mu-M)`$ by 5.6. The $`M`$ kinks are not overlaps: overlaps always have the sign $`+1`$, and if there is one, then $`\sigma=+1`$. So $`M\le\mu`$ and $`\Delta\le\Pi\le\Lambda-(\mu-M)\le\Lambda`$. $`\square`$

**What remains.** If kinks vanish or overlaps dissolve during the laps, Lemma 5.5 holds only from the lap on in which this has ended. We have no bound for the differences of $`V`$ that arise before. For $`(a,b,r)=(4,9,2)`$ no kink vanishes, but the number of overlaps decreases from $`1`$ to $`0`$ in the first step (this example is from ANS-684).

## 6 Checks

The proofs do not use these computations. The only statements that depend on them are (T) with $`N=N_1`$ for coprime $`a,b`$ with $`a+b\le120`$, and the remarks on exceptions in Section 1. The programs are in `programs/`, the outputs in `data/logs/`. "Control" is a statement that was made wrong on purpose.

- **Least periods** (`types.c`): all 870 pairs with $`3\le a+b\le60`$ and all $`c`$ with $`b\lt c\le2hw+a+2h`$, and two larger $`c`$ in each class as a reference; 1,725,645 games, from the rule (R). The program first looks for a period among the divisors of $`a+b`$, $`a+c`$ and $`b+c`$. A period is accepted only with $`c`$ consecutive agreements, which prove it by (R), and the smallest accepted divisor is the least period. If no divisor is accepted, which alone would prove nothing, the least period is computed without a list of candidates and is certified in the same way. This was necessary in 489 games, and no game remained unresolved. The two reference values have the same type in all classes. By Theorem 1 the types for larger $`c`$ are the same, so the list of exceptions is complete for these pairs. For $`c\ne a+b`$ there is no exception with $`c\ge2hw+a`$, none for coprime $`a,b`$ with $`c\ge\max(N_1,w(h-1))`$, and none with $`c\gt h(w-1)/2`$. The last exception is equal to $`h(w-1)/2`$ for 41, 40 and 43 pairs with $`a+b\le30`$, $`31\le a+b\le45`$ and $`46\le a+b\le60`$. In the 489 games $`p`$ divides none of $`a+b`$, $`a+c`$, $`b+c`$, and all of them have $`c=a+b`$; an example is $`(2,5,7)`$ with $`p=22`$. This agrees with the conjecture of Ward.
- **Sections 2 to 4** (`check_schedule.py`): all 6,372 triples $`(a,b,r)`$ with $`\gcd(a,b,r)=1`$ and $`a+b\le36`$, laps $`0,\dots,\lfloor h/2\rfloor+6`$, rows and times from (R). No exception in: 2.1 and 2.2 (596,189 times, 687 c-points), 2.3 (11,455,074 pairs), (3), 4.1 (151,569 pairs), 4.2 (188,938 pairs), 4.3(a) (50,378 points), 4.3(b) (26,654 cases), 4.4 (27,707 laps). In 4.4 the largest difference is less than $`0.45h`$, so the bound $`2h-3`$ is far from the truth here. In the same laps the bound $`S_0`$ in the proof of Theorem 1 holds for the times of the points that are not c-points; the largest quotient is less than $`0.23`$. Controls: the bound in 2.3 less $`h/2`$ fails for 2,131,334 pairs (pairs with $`u=v`$ included), 4.1 with $`L-5`$ for 13,158 pairs, 4.2 with $`L`$ for 729 pairs.
- **Theorems 2(1) and 3** (the same program): for $`a+b\le20`$ and each $`c`$ up to $`3h`$ above the bound the conditions of 2.4 were tested for the laps up to $`T=\lfloor h/2\rfloor+6`$, and $`z`$ was compared with the schedule for $`n\lt(T-1)c`$. They agree in all 8,617 games in which the conditions hold; 3,339 of them have $`c`$ at or above the bound. Control: in 245 games below the bound $`z`$ is not given by the schedule.
- **The table in 2.5** (`table.py`): the 28 values, and the two inequalities that use them, for $`h\le300`$, $`g\le8`$ and for each $`h`$ the smallest and the largest $`w`$. Control: with $`N_1-\frac12`$ the first inequality fails.
- **Proposition 4** (`zhang.py`): $`k=3,\dots,30`$, for $`c`$, $`c+h`$ and $`c+2h`$, from (R). Control: for $`b=4`$, $`c=5`$ the least period is $`8`$, not $`b-1`$.
- **Section 5** (`kinks.cpp`): all 175,587 triples with coprime $`a,b`$ and $`a+b\le120`$. Rows and times come from Lemma 2.1 and the description of the rows in [I, Section 3], up to the lap $`h+8`$. For $`a+b\le40`$ (6,554 triples) they were compared with (R) in all these laps, without a difference. In all cases the rows and the times of the laps $`h+6`$ and $`h+7`$ were translates of each other as in (F5). Then this remains so: as the number of kinks is the same, no kink vanishes, so the kinks are isolated, overlaps have the sign $`+1`$, and by (K1) the row is moved by the same translation again; as there are no c-points, (1) gives the translated times. 32,207 triples are in the case (H), 1,829 have $`\kappa=0`$, and 141,551 have $`\kappa\ge1`$. For the last ones there is no exception in: 5.1 (17,044,796 laps, all cases), (5), 5.2, (6) (4,879,506 inequalities), the bounds in the proof of 5.4 and (7), $`S+G\lt N_1`$, and $`\Delta\le\Lambda`$. Controls: 5.2 with the target of [I] for overlaps fails for all 21,090 triples that have an overlap in the end; (6) with both bounds one step better fails 2,207,914 times; (7) with the second term less $`w+1`$ fails for 510 triples, and without $`w\Delta`$ for 167.
- **Theorem 6** (the same program): (K) holds for 115,140 of the 141,551 triples. For all of them Lemmas 5.5(a), 5.5(b) and 5.6, Step 1, and $`\Delta\le\Pi\le\Lambda`$ hold; 9,184 have $`\Delta\gt0`$, and 1,528 of these have more than one orbit. Controls: $`\Delta\le\Pi-1`$ fails for 3,974 triples with $`\Pi\gt0`$, and 5.6 with $`2\mu+2`$ for 13,622.
- **Not covered by a proof:** 12,837 triples (9.1% of the 141,551) have $`\Delta\gt0`$ and do not satisfy (K). For these $`\Delta\le\Lambda`$ is known from the computation only.

The reviewer wrote separate programs that start from (R). According to report ANS-687 they compared the schedule with (R) for the 8,771 triples with $`\gcd(a,b,r)=1`$ and $`a+b\le40`$, tested lemmas of Sections 2, 4 and 5 in this range, computed the least periods of 350,930 games with $`a+b\le40`$, and confirmed the 489 games above. According to report ANS-677 they computed the least periods of 23,560 games with coprime $`a,b`$, $`a+b\le25`$, and compared 11,241 games with $`c\ge N_1`$ with the schedule. According to report ANS-680 they checked Lemmas 4.1 to 4.4 for the 2,217 triples with $`\gcd(a,b)\ge2`$ and $`a+b\le40`$. According to report ANS-683 they checked the inequalities (6) for $`a+b\le75`$, and according to report ANS-684 Lemmas 5.5 and 5.6 and the steps of the proof of Theorem 6 for $`a+b\le46`$. No exception was found. The numbers of triples with (K) for $`a+b\le46`$ agree with ours (6,471, and 20 of them with more than one orbit and $`\Delta\gt0`$).

## 7 Literature

- [I] contains the qualitative theorem, and references for the conjectures of Flammenkamp [F] and Ward [W], and for the work on families of three-move games.
- **Zhang** [Z] proves for $`\lbrace1,b\rbrace`$, $`\lbrace a,2a\rbrace`$, for consecutive moves, and for sets of odd moves that contain $`1`$, that the preperiod and the period are affine in the further move $`c`$ in residue classes, with explicit formulas in some cases. For $`a=1`$ and even $`b\ge6`$ his Proposition 2.5 shows that the type is stable for $`c\ge b(b+1)/2`$, which is better than our bounds for these pairs. We read Proposition 2.5 in the version of the paper on the author's web page, which is dated July 30, 2025.
- **Manabe** [M] determines the least period of all three-move games that are purely periodic, for all $`c`$. He states that the least period of games with a positive preperiod is not determined by this. **Low** [L] proves that the two sequences have the same least period.
- According to its record in DataCite, an archived note [ZEN], written with OpenAI Codex, determines the exact preperiod and the least period of the Grundy values for the moves $`a,3a-1,c`$ with $`a\ge3`$ and $`c\gt(a-1)(4a-1)`$, with a proof in Lean. We read the record only. For these pairs $`(a-1)(4a-1)=h(w-1)/2`$, the number in Section 1.
- **Searches.** On 2026-12-25 at 20:57 JST we looked at the newest entries of four searches in DataCite (15 titles each) and at the 20 newest entries on subtraction games in arXiv, read six abstracts (one is cut off in the record), and made one web search. We did not find a bound for $`c`$ as in Theorem 1 for all $`a\lt b`$. This was a limited search, and we do not claim novelty.

## 8 Provenance

The statements, proofs and programs are by Claude, with the exception named below. The first four reports by Codex are about earlier notes in Japanese; these notes and reports are not published here. The last two reports are about this text. None of them is a blind review: the reviewer had the proofs.

| Report | Subject of the note | Verdict | Here |
|---|---|---|---|
| ANS-677 | coprime $`a,b`$: the schedule for $`c\ge N_1`$, (T) for $`c\ge h(w+1)`$ | theorems proved, with details supplied in the report; the wording of the proof of Lemma 2.4 and one argument on the least period to be repaired; a remark on the quality of the bound for single pairs false | Section 2, Theorem 2(1) |
| ANS-680 | $`\gcd(a,b)\ge2`$: the schedule for $`c\ge h(w+2)`$, (T) for $`c\ge2h(w+1)`$ | proved | Section 4, Theorem 3 |
| ANS-683 | (T) for $`c\ge\max(N_1,w(h-1))`$; reduction of $`N_1`$ to an inequality; the family of Zhang | the first and the last proved; the reduction proved after a repair (the end of an interval was wrong for overlaps) | Lemma 2.6, Theorem 2(2), 5.1 to 5.4, Proposition 4 |
| ANS-684 | the condition (D); Theorem 6 if there is only one orbit | proved; the report also proves the case of several orbits | Theorems 5 and 6 |
| ANS-687 | this text, before the corrections below | Theorems 1 to 3, Proposition 4, the conditional Theorem 5 and Theorem 6 proved; to be corrected: the definition of $`\Delta`$ for $`\kappa=0`$, and `types.c`, which took an unsuccessful search for a period as a proof | everything |
| ANS-688 | this text with the corrections below | adequate; no further correction asked for | the corrections after ANS-687 |

**Contributed by the reviewer.** The proof that in Theorem 6 several orbits are allowed (Steps 1 and 2) is from ANS-684. The proof of the second part of Lemma 2.4, that some channel is always on, and the formula for $`B`$ in the proof of Theorem 2(1) follow ANS-677. The remark that the bound for a single pair can be far from the truth, with the example $`(19,40)`$, is from ANS-677, and the reference to Proposition 2.5 of Zhang, too.

**New in this text against the notes,** and reviewed for the first time in ANS-687: the bound $`2hw+a`$ in Theorem 1 (the note had $`2h(w+1)`$), which follows from using the argument of ANS-683 in Lemma 2.6 also for $`\gcd(a,b)\ge2`$; the proof of Lemma 5.2, and its use for 5.5(a); Section 5 with $`\Delta`$ from the beginning (the notes used first the number of the laps with mixed signs); and the programs. The proof of Theorem 6 for several orbits was written by the reviewer in ANS-684, checked by the author, and checked again by the reviewer in ANS-687.

**Corrections after ANS-687.** They come from this report and from an internal check of the text by another instance of Claude. ANS-688 confirmed them.

- $`\Delta`$ is defined only for $`\kappa\gt0`$.
- `types.c` computes and certifies the least period also if it divides none of the three sums. The numbers in Section 6 did not change. All programs return an error if a tested statement of the paper fails; before, some of the counters were only printed. The observation on $`h(w-1)/2`$, which is not a theorem, is only counted.
- In the proof of 4.3(b) the reason was added why a kink can vanish only together with its partner.
- In Section 6 the reason was added why one comparison of two laps shows the final state, and `check_schedule.py` tests the bound $`S_0`$.
- The last sentence of Theorem 6 names the condition $`c\ge N_1`$, and the abstract says that the statement for $`a+b\le120`$ is a computation. The contribution of the reviewer is named at Theorem 6 and in its proof.
- The restriction $`a\ge3`$ was added in the description of [ZEN]. In ANS-687 the reviewer could not open the records of [ZEN]; the reviewer had read the note for ANS-607, a report on an earlier note, and asked there for the same restriction.

**Errors that were found on the way.** An earlier program for (7) tested a weaker formula, and the first version of Lemma 5.2 used the target of [I]. Both are corrected. For one attempt to prove Theorem 6 we tested the inequality $`G'\le2\Lambda-2\kappa+u`$, where $`G'`$ is the sum of the positive growths, from the lap $`0`$ to the end, of the distances of successive kinks, and $`u`$ is the number of overlaps. It fails for 813 of the 6,470 triples with (K) and $`5\le a+b\le46`$, and is not used.

## References

- [I] AMR-2026-061, Subtraction games {a, b, c} with large c: the least period is a+c, b+c or a divisor of a+b (2026), in the folder `papers/subtraction-games-large-third-move` of this repository.
- [F] A. Flammenkamp, Lange Perioden in Subtraktions-Spielen, Dissertation, Universität Bielefeld (1997), https://wwwhomes.uni-bielefeld.de/achim/diss.ps.gz.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358v3 (2026).
- [W] M. D. Ward, A conjecture about periods in subtraction games, arXiv:1606.04029 (2016).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, Theoret. Comput. Sci. 985 (2024), 114350, doi:10.1016/j.tcs.2023.114350; version of July 30, 2025 on the author's web page.
- [ZEN] Exact preperiods and periods for subtraction games with moves {a, 3a − 1, c}, Zenodo (2026), doi:10.5281/zenodo.24485894.
