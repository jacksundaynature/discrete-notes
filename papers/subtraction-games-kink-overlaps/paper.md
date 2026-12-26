# Subtraction games {a, b, c}: overlapping defects and the stable range of c

2026-12-26 (version 1)

> **Status.** AMR-2026-078. Written by an AI system (Anthropic Claude). Another AI system (OpenAI Codex) first reviewed two earlier notes, on which this text is based ([ANS-691](../../reviews/ANS-691-codex-subtr-nooverlap.md) and [ANS-693](../../reviews/ANS-693-codex-subtr-overlap.md)). After these reviews we found an error in the proof of one lemma, which ANS-693 had accepted; it is corrected here, and one bound became weaker (Section 7). Then Codex reviewed this text ([ANS-702](../../reviews/ANS-702-codex-subtr-overlaps.md)). It found all lemmas, theorems and corollaries proved, among them the corrected lemma, relative to the results quoted from the two earlier reports of this series, and asked for one correction, in the description of the tests in Section 5. After it only this sentence and the statements about the reviews were changed, and these changes were not reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

For the subtraction game with the moves $`a\lt b\lt c`$ put $`h=a+b`$ and $`w=b-a`$. For coprime $`a,b`$ and $`c\ge N_1=w(h+1)/2+h`$ the report AMR-2026-076 reduced the question if the type of the least period ($`a+c`$, $`b+c`$ or a divisor of $`h`$) is already the one of all large $`c`$ in the residue class modulo $`h`$ to an inequality $`\Delta\le\Lambda+\kappa/2+1`$ about the motion of the defects ("kinks") of the rows. It proved $`\Delta\le\Lambda`$ if no kinks vanish and the number of overlaps of kinks is constant. Here kinks may vanish. We prove $`\Delta\le\Lambda`$ if the first row has no overlap, which is the case if $`\delta\le c\bmod h\le h-\delta`$ with $`\delta=|(b\bmod2a)-a|`$, and so if $`a\le c\bmod h\le b`$. With overlaps we prove upper bounds for $`\Delta`$ that can be read off from the first row and the final direction of the motion. The general inequality $`\Delta\le\Lambda`$ remains open. A computation found no exception for $`a+b\le160`$; there 58,982 residue classes have $`\Delta\gt0`$, and the criteria proved here and in AMR-2026-076 cover all but 116 of them.

## 1 Results

**The setting.** Let $`1\le a\lt b\lt c`$ with $`\gcd(a,b)=1`$. Let $`z(n)=1`$ if the player to move loses the heap of $`n`$ counters in the game with the moves $`a,b,c`$, and $`z(n)=0`$ otherwise, and let $`p=p(c)`$ be the least period of $`z`$. By a theorem of Low [L] it is also the least period of the Grundy values. Let $`h=a+b`$, $`w=b-a`$, $`c\equiv r\pmod h`$ with $`0\le r\lt h`$. We quote AMR-2026-061 as [I] and AMR-2026-076 as [II]. By [I] one of the following holds for all large $`c`$ in a residue class modulo $`h`$: (A) $`p=a+c`$; (B) $`p=b+c`$; (H) $`p`$ divides $`h`$ and depends only on the class. We call this the *type* of the class. By [II, Theorem 2], $`p(c)`$ is as the type says for all $`c\ge\max(N_1,w(h-1))`$, where $`N_1=w(h+1)/2+h`$. The question is if $`c\ge N_1`$ is enough.

**Three numbers.** A class that is not of type (H) has three numbers, which are defined in [II, Section 5] and recalled in Section 2: $`\kappa`$, the number of kinks that never vanish (*survivors*); $`\Lambda`$, the number of losses; and, if $`\kappa\gt0`$, $`\Delta`$, the largest difference of the displacements of two survivors. By [II, Theorem 5], $`c\ge N_1`$ is enough for the class if $`\kappa=0`$ or

```math
\Delta\le\Lambda+\frac\kappa2+1. \tag{D}
```

[II] conjectures that always $`\Delta\le\Lambda`$, and proves it (Theorem 6 there) under the condition

> **(K)** the number of kinks and the number of overlaps are the same in all rows.

From now on the class is not of type (H), and $`\kappa\gt0`$. Let $`\delta=|(b\bmod2a)-a|`$. This is the number of kinks of the first row, and $`\delta\le a`$.

**Theorem 1.** *If the first row has no overlap, then $`\Delta\le\Lambda`$. The first row has no overlap if and only if $`\delta\le r\le h-\delta`$. This holds if $`a\le r\le b`$.*

**Corollary.** *Let $`\gcd(a,b)=1`$, $`c\ge N_1`$ and $`\delta\le(c\bmod h)\le h-\delta`$. Then $`p(c)`$ is as the type of the class says.*

The first complete proof of Theorem 1 is due to the reviewer, OpenAI Codex (report ANS-691), who found a gap in ours. Here we deduce it from Corollary 5, by a different argument.

**Criteria for the first row.** For the other results we need some words that are defined in Sections 2 and 3. In each row the kinks are arranged in *cycles*. In a cycle with survivors each kink is *forward* (F) or *backward* (B), and each has a *value* $`0`$ or $`1`$. The survivors are forward, and the value of a forward kink is $`1`$ if its sign is not the final sign $`\sigma=\pm1`$; for a backward kink it is $`1`$ if its sign is $`\sigma`$. Between a backward and the next forward kink there is a segment P, *direct* (value $`0`$) or *reversed* (value $`1`$). So a cycle gives a circular word in F, B and P. All this is determined by the first row, $`\sigma`$ and the set of the survivors.

For a cycle $`C`$ with survivors let $`F_1(C)`$ be the number of its forward kinks with value $`1`$ in the first row, and $`B_1(C)`$ the number of the backward ones. For a survivor $`x`$ let $`U(x)`$ be the number of rows in which its sign is not $`\sigma`$. Let $`L_0`$ be the number of losses in the first row (Section 2). Then $`L_0\ge\delta-(\text{number of overlaps in the first row})`$.

**Theorem 2.** *Let $`C`$ be a cycle with survivors that has no reversed P in the first row. Then for each survivor $`x`$ of $`C`$&#8203;*

```math
2U(x)\le\Lambda-L_0+F_1(C).
```

**Corollary 3.** *If $`\sigma=+1`$ and no cycle with survivors has a reversed P in the first row, then $`\Delta\le\Lambda`$. In particular this holds if $`\sigma=+1`$ and no kink vanishes.*

**Theorem 4.** *For each cycle $`C`$ with survivors and each survivor $`x`$ of $`C`$&#8203;*

```math
2U(x)\le\Lambda-L_0+F_1(C)+E(C).
```

*Here $`E(C)=0`$ if $`C`$ has no reversed P in the first row. Otherwise $`E(C)`$ is the following sum over all P in the word of the first row. Let $`\beta`$ be the number of B with value $`1`$ in the block of B's directly before P.*

- *A direct P contributes $`\beta`$.*
- *A reversed P contributes $`\max(0,\beta-\omega)`$. Let $`m`$ be the number of F's with value $`0`$ that follow directly after P. If $`m=0`$, then $`\omega=0`$. If $`m\gt0`$ and the next letter is an F, which then has value $`1`$, then $`\omega=\min(2m,m+4)`$. If $`m\gt0`$ and the next letter is a B, then $`\omega=m+1`$.*

**Corollary 5.** *Let $`Q_0`$ be the maximum of $`F_1(C)+B_1(C)`$ over all cycles $`C`$ with survivors. Then $`\Delta\le\Lambda-L_0+Q_0`$.*

**Corollary 6.** *(i) If $`F_1(C)+E(C)\le L_0`$ for all cycles with survivors, then $`\Delta\le\Lambda`$. (ii) If $`F_1(C)+E(C)\le L_0+\kappa/2+1`$ for all cycles with survivors, then (D) holds.*

In all cases in which $`\Delta\le\Lambda`$ or (D) is proved, $`p(c)`$ is as the type of the class says for all $`c\ge N_1`$ in the class, by [II, Theorem 5].

**How much is covered.** For $`3\le a+b\le160`$ there are 340,824 classes with $`\kappa\gt0`$ that are not of type (H). In 58,982 of them $`\Delta\gt0`$, and 34,824 of these do not satisfy (K), so that nothing was proved about them in [II]. They split as follows (Section 5).

| Classes with $`\Delta\gt0`$ and without (K), $`a+b\le160`$ | Number |
|---|---|
| Theorem 1 | 12,642 |
| Corollary 3, not Theorem 1 | 13,597 |
| only Corollary 6(i) | 8,187 |
| only Corollary 6(ii) | 282 |
| none of these | 116 |

**What is not proved.** We do not prove $`\Delta\le\Lambda`$ or (D) for all classes. The conditions of Corollary 6 can fail. The first one fails for 398 classes with $`a+b\le160`$ (232 with $`\sigma=+1`$, 166 with $`\sigma=-1`$), and 41 of these have $`a+b\le94`$. The smallest value of $`a+b`$ is $`53`$, for $`(a,b,r)=(19,34,2)`$, where $`F_1+E=3`$ and $`L_0=2`$. For these classes $`\Delta\le\Lambda`$ is known from the computation only; we have no general proof. The same computation found $`\Delta\le\Lambda`$ for all 340,824 classes. So for coprime $`a,b`$ with $`a+b\le160`$ and $`c\ge N_1`$, $`p(c)`$ is as the type of the class says. This statement depends on the computation. In [II] it was given for $`a+b\le120`$.

**The idea.** From one row to the next a kink moves by one step to the right or to the left. We draw each kink together with its translate by $`r`$. The two pictures cut the circle into segments, and the segments join the kinks to cycles. Along a cycle the values $`0`$ and $`1`$ are copied from kink to kink, forward by the ones and backward by the others, and each time a copy is not made, a loss is paid. In the end all values are $`0`$. We cut the cycle at a kink with value $`0`$, give weights to the kinks with value $`1`$, and compare the sum of the weights with the losses in each step.

## 2 Marks, segments and cycles

**Notation from [I] and [II].** We write $`x\oplus j=x+ja`$ and $`x\ominus j=x-ja`$ in $`\mathbb Z/h`$. The circle $`\mathbb Z/h`$ is drawn with the neighbours $`x\ominus1`$ and $`x\oplus1`$ to the left and right of $`x`$. *Lap* $`t`$ is the interval $`[tc,(t+1)c)`$. $`Y_t`$ is the set of the residues $`x`$ with $`z=1`$ on the last place $`\equiv x`$ of the lap $`t`$, for large $`c`$ in the class. This is the *row* $`t`$; the first row is $`Y_0`$. Let $`F_t=Y_t+r`$. No two neighbours are in $`Y_t`$. A *kink* of $`Y_t`$ is an $`x`$ with $`x,x\oplus1\notin Y_t`$, and $`K_t`$ is the set of the kinks. The kinks of $`F_t`$ are the points $`v=x+r`$, $`x\in K_t`$. An *overlap* is an $`x\in K_t`$ with $`x+r\in K_t`$. For $`x\in K_t`$ exactly one of $`v,v\oplus1`$ is in $`Y_{t+1}`$; the *sign* $`s_t(x)`$ is $`+1`$ if it is $`v`$, and $`-1`$ if it is $`v\oplus1`$. We use the following facts.

- **(K0)** $`K_0`$ consists of $`\delta`$ consecutive integers in $`[b-a,b)`$ and contains no two neighbours. If $`x`$ and $`x\oplus1`$ are both in $`K_t`$, then their signs are $`+1`$ and $`-1`$, and they vanish. A third neighbour $`x\oplus2`$ or $`x\ominus1`$ is not in $`K_t`$, and $`x\ominus1,x\oplus3\in Y_t`$. All other kinks *survive the lap*: they have an image $`x+r\oplus s_t(x)\in K_{t+1}`$. All kinks of $`K_{t+1}`$ are images, different kinks have different images, and the cyclic order is preserved [I, 3.1, 3.2, 3.4(a), 3.5].
- **(K1)** If $`x`$ is not an overlap, then exactly one of $`v,v\oplus1`$ is in $`Y_t`$, and it is the one that is in $`Y_{t+1}`$ [I, 3.2(b)].
- **(K2)** If the images of $`x`$ and $`y`$ are $`x'`$ and $`y'=x'+r`$, then $`y=x+r`$. If both kinks of an overlap $`x`$ survive the lap, then $`s_t(x)=+1`$ [I, 3.3, 3.4].
- **(K3)** The distance from a kink to the next one is odd, and the points of $`Y_t`$ between $`x`$ and the next kink are $`x\oplus2,x\oplus4,\dots`$ [I, 4.1].

A kink and its images are called the same kink. A kink that never vanishes is a *survivor*, and $`\kappa`$ is the number of survivors. By [II, (F5)] there is a lap $`T`$ from which on no kink vanishes and all signs are equal to one $`\sigma`$, and then the rows are translates of each other. Let $`L_t=|F_t\setminus Y_t|`$, the number of losses up to the lap $`t`$. For $`t\ge T`$ it is constant, and $`\Lambda=L_T`$ [II, 5.1]. The displacement $`V(x)`$ of a survivor is the sum of its signs, and $`\Delta`$ is the largest difference of two displacements. In the laps $`0,\dots,T-1`$ the sum is $`\sigma(T-2U(x))`$, so

```math
\Delta=2\bigl(\max U-\min U\bigr)\le2\max U. \tag{3}
```

**Marks.** For $`x\in K_t`$ we put a *p mark* $`p_x`$ on the edge between $`x`$ and $`x\oplus1`$, and a *v mark* $`v_x`$ on the edge between $`v`$ and $`v\oplus1`$, $`v=x+r`$. An edge has at most one p mark and at most one v mark. It has both if and only if some $`x`$ is an overlap; the marks are then $`v_x`$ and $`p_y`$ with $`y=x+r`$. If we subtract $`r`$ in each lap, both marks of a kink $`x`$ that survives the lap move by $`s_t(x)`$ steps.

**Lemma 2.1.** *Let $`i,j=i\oplus1`$ be two neighbours in $`K_t`$.*
*(a) No v mark is on the edge of $`p_j`$.*
*(b) If $`v_x`$ is on the edge of $`p_i`$, then $`x`$ has no neighbour in $`K_t`$. In the lap $`t-1`$ the marks $`v_x`$ and $`p_i`$ were on a common edge, too, and $`s_{t-1}(x)=+1`$.*
*(c) If $`v_x`$ and $`p_y`$ are on a common edge in any lap $`t`$ and $`s_t(x)=-1`$, then $`y`$ is the left one of two neighbours, as $`i`$ above.*

*Proof.* By (K0), $`t\ge1`$. We subtract $`r`$ in each lap. The distance of $`i`$ and $`j`$ in the lap $`t-1`$ was odd by (K3) and not $`1`$, and it changed by $`-2`$, $`0`$ or $`2`$ to $`1`$. So it was $`3`$, and the signs were $`+1`$ and $`-1`$. If $`i`$ is at $`q`$ in the lap $`t`$, then in the lap $`t-1`$ the kinks $`i`$ and $`j`$ were at $`q\ominus1`$ and $`q\oplus2`$. They survived this lap, so $`q\ominus2,q,q\oplus1,q\oplus3\notin K_{t-1}`$.

(a) Suppose that $`v_x`$ is on the edge of $`p_j`$, that is, at $`q\oplus1`$. It came from $`q\oplus2`$ with the sign $`-1`$ or from $`q`$ with the sign $`+1`$. In the first case it was on the edge of $`p_j`$, so $`x`$ was an overlap whose two kinks survived the lap, and its sign was $`+1`$ by (K2), a contradiction. In the second case $`x`$ was not an overlap, as $`q\notin K_{t-1}`$, and by (K1) $`q\in Y_{t-1}`$. So $`q\oplus1\notin Y_{t-1}`$. As $`q\oplus2`$ was a kink, $`q\oplus2\notin Y_{t-1}`$. So $`q\oplus1\in K_{t-1}`$, a contradiction.

(b) $`v_x`$ is at $`q`$. If it came from $`q\oplus1`$ with the sign $`-1`$, then $`x`$ was not an overlap, and by (K1) $`q\oplus2\in Y_{t-1}`$, but $`q\oplus2`$ was a kink. So it came from $`q\ominus1`$, the place of $`i`$, with the sign $`+1`$. If $`x`$ had a right neighbour in $`K_t`$, its v mark would be on the edge of $`p_j`$, against (a). If $`x`$ had a left neighbour, then $`x`$ would be the right one of the two, and $`s_{t-1}(x)=-1`$ by the first part of the proof.

(c) $`x`$ is an overlap and $`y=x+r`$. If $`x`$ and $`y`$ both survive the lap, then $`s_t(x)=+1`$ by (K2). Let $`x`$ be one of two neighbours. Then $`t\ge1`$, and by (K2) $`x`$ and $`y`$ came from an overlap whose two kinks survived the lap $`t-1`$, so $`s_{t-1}(x)=+1`$. So $`x`$ is the left one of the two, and $`s_t(x)=+1`$ by (K0). So if $`s_t(x)=-1`$, then $`x`$ survives the lap and $`y`$ does not, and by (a) $`y`$ is the left one of two neighbours. $`\square`$

**Early removal.** If there are $`x`$ and $`i`$ as in 2.1(c) with $`y=i`$, $`j=i\oplus1`$ and $`s_t(x)=-1`$, we remove $`i`$ and $`j`$ from $`K_t`$ already *at the beginning of the lap* $`t`$, with their marks, and add the point $`j`$ to $`Y_t`$. By (K0) no neighbour of $`j`$ is in $`Y_t`$, and $`j\ominus2,j\oplus2\in Y_t`$, so the kinks of the new set are the remaining ones, and (K3) remains true. (K1) and the signs remain true, too: the only v mark on the edges at the point $`j`$ is $`v_x`$, by (a), and $`x`$ is now not an overlap, and $`v\oplus1=j`$ is in the new set, in accordance with $`s_t(x)=-1`$. From now on $`K_t,Y_t,F_t,L_t`$ denote the sets after all these removals. In the laps $`0`$ and $`T`$ nothing is removed, so $`L_0`$ and $`\Lambda`$ are not changed. By 2.1(c) we now have:

> **(E)** If $`v_x`$ is on the edge of a p mark, then $`s_t(x)=+1`$.

**Segments.** On a common edge we put the p mark to the left of the v mark, with a segment of length $`0`$ between them. In general the *length* of the segment between two successive marks is the number of points between them. By (K3) both $`Y_t`$ and $`F_t`$ contain every second point between two successive marks. So they agree on all points of the segment (*In*) or differ on all points (*Out*), and this changes at each mark. A segment of length $`0`$ counts as Out. The number of points in Out segments is $`2L_t`$, because $`|F_t|=|Y_t|`$. We write $`[v,p]`$ for a segment that has a v mark and a p mark at its ends, in any order, and $`[p,p]`$, $`[v,v]`$ for the others.

**Lemma 2.2.** *(a) The segment to the right of $`v_x`$ is In if $`s_t(x)=+1`$, and the segment to the left is In if $`s_t(x)=-1`$.*
*(b) In segments have odd length. Out segments $`[p,p]`$ and $`[v,v]`$ have odd length, and Out segments $`[v,p]`$ have even length.*
*(c) If $`K_t`$ contains no neighbours, then $`L_t\ge|K_t|-(\text{number of overlaps})`$.*

*Proof.* (a) If no p mark is on the edge of $`v_x`$, then by (K1) exactly one of $`v,v\oplus1`$ is in $`Y_t`$, and none is in $`F_t`$. For $`s_t(x)=+1`$ it is $`v`$, so the rows agree at $`v\oplus1`$. For $`s_t(x)=-1`$ they agree at $`v`$. If a p mark is on the edge, then $`s_t(x)=+1`$ by (E), and the segment to the left is the one of length $`0`$, so the one to the right is In. (b) For $`[p,p]`$ and $`[v,v]`$ this is (K3). For $`[v,p]`$ start at the v mark: $`F_t`$ contains the second, fourth, … point after it, and counted from the p mark $`Y_t`$ contains the second, fourth, … point. So the rows agree if and only if the length is odd. (c) Let there be $`n`$ Out segments $`[v,p]`$ and $`m`$ Out segments $`[v,v]`$. As there are as many p marks as v marks, there are $`m`$ Out segments $`[p,p]`$, and $`|K_t|=n+2m`$. The segments $`[v,p]`$ have length at least $`2`$, except one for each overlap; the others have length at least $`3`$. So $`2L_t\ge2(n-\text{overlaps})+6m`$. $`\square`$

**Lemma 2.3.** *Consider an In segment of the lap $`t`$ whose two kinks are both in $`K_{t+1}`$. In the lap $`t+1`$ the same two marks are the ends of an In segment.*

- *$`[v_x,p_y]`$ with $`s_t(x)=s_t(y)`$: the length does not change, and $`s_{t+1}(x)=s_t(x)`$.*
- *$`[v_x,p_y]`$ with $`s_t(x)\ne s_t(y)`$ and length at least $`3`$: the length decreases by $`2`$, and $`s_{t+1}(x)=s_t(x)`$.*
- *$`[v_x,p_y]`$ with $`s_t(x)\ne s_t(y)`$ and length $`1`$: the marks change places, the length is $`1`$ again, and $`s_{t+1}(x)=s_t(y)`$.*
- *$`[v,v]`$: the left sign is $`+1`$ and the right one $`-1`$, and the length decreases by $`2`$. $`[p_x,p_y]`$, $`x`$ on the left: the length changes by $`s_t(y)-s_t(x)`$.*

*Proof.* First suppose that no kink vanishes in the step from $`t`$ to $`t+1`$. Each mark moves by one step, and by 2.2(a) *each v mark moves into its In segment*. So the length of an Out segment $`[v,p]`$ does not decrease, and an Out segment $`[v,v]`$ becomes longer. Segments $`[p,p]`$ and $`[v,v]`$ of length $`1`$ do not occur, since their kinks would be neighbours. So the order of two successive marks changes only if they are the ends of an In segment $`[v_x,p_y]`$ of length $`1`$ and move towards each other; then they change places. The marks next to them do not interfere: the next Out segment on the side of $`v_x`$ is not of length $`0`$, because its p mark would belong to a neighbour of $`y`$; the one on the side of $`p_y`$ is not of length $`0`$, because its v mark would belong to a neighbour of $`x`$. All changes of length are even, and an In segment $`[v,p]`$ has odd length and an Out segment $`[v,p]`$ even length. There is a segment $`[v,p]`$, since both kinds of marks exist. So In segments remain In. The new signs follow from 2.2(a). (On a common edge the order p, v remains, by (E).)

If kinks vanish, their marks are not between the ends of the given segment, and the marks of the other kinks move as before. What happens to the segments next to the vanishing marks is described in 2.4, and the rest of the argument is the same. $`\square`$

**Losses.** The *loss* of an In segment in the lap $`t`$ is $`1`$ for $`[v_x,p_y]`$ with different signs and length at least $`3`$; it is $`[s_t(x)=+1]+[s_t(y)=-1]`$ for $`[p_x,p_y]`$ with $`x`$ on the left; and it is $`0`$ in all other cases.

**How kinks vanish.** Let $`i`$ and $`j`$ be two kinks of $`K_t`$ that are not in $`K_{t+1}`$, either because they are neighbours in the lap $`t`$, $`j=i\oplus1`$, or because they are removed at the beginning of the lap $`t+1`$. We call them a *pair*, and we say that they vanish in the step $`t`$. Their signs are $`s_t(i)=+1`$, $`s_t(j)=-1`$, by (K0) or by the proof of 2.1. In the cases (b), (c1) and (c2) of the next lemma the segment to the left of $`p_i`$ is In, and $`\alpha`$ is the mark at its left end.

**Lemma 2.4.** *One of the following holds.*

- *(a) $`i`$ and $`j`$ are neighbours in the lap $`t`$, no v mark is on their edges, and $`[p_i,p_j]`$ is In. Then $`[v_i,v_j]`$ is In, too.*
- *(b) The same, but $`[p_i,p_j]`$ is Out. Let $`\beta`$ be the other end of the In segment that begins at $`p_j`$. In the next lap the In segments $`[\alpha,p_i]`$ and $`[p_j,\beta]`$ are replaced by one In segment $`[\alpha,\beta]`$, and $`[v_i,v_j]`$, which is In and has length $`1`$, disappears.*
- *(c1) $`i`$ and $`j`$ are neighbours in the lap $`t`$, and a mark $`v_x`$ is on the edge of $`p_i`$, with $`s_t(x)=+1`$. Then the statements of (b) hold with $`\beta=v_x`$; the segment $`[v_x,p_j]`$ has length $`1`$.*
- *(c2) $`i`$ and $`j`$ are removed at the beginning of the lap $`t+1`$. In the lap $`t`$ a mark $`v_x`$ is on the edge of $`p_i`$, $`s_t(x)=+1`$, and $`[v_x,p_j]`$ is an In segment of length $`3`$ and has the loss $`1`$. In the next lap $`[\alpha,p_i]`$ and $`[v_x,p_j]`$ are replaced by one In segment $`[\alpha,v_x]`$. Between $`v_i`$ and $`v_j`$ there is either one In segment of length $`3`$, or there are a segment $`[v_i,p_k]`$, an Out segment and a segment $`[p_l,v_j]`$, each of length $`1`$, where $`k,l`$ is a pair that vanishes in the same step as in (b). In the second case we say that $`k,l`$ is* nested *in $`i,j`$.*

*Proof.* Let $`i,j`$ be neighbours in the lap $`t`$. By 2.1(a) and (E) the only mark that can be between $`p_i`$ and $`p_j`$ is a $`v_x`$ on the edge of $`p_i`$ with $`s_t(x)=+1`$. The marks $`v_i`$ and $`v_j`$ are at distance $`1`$, and $`v_i`$ has the In side on the right, so $`[v_i,v_j]`$ is an In segment. This gives (a) and (b), and in (b) the point $`j`$ between the marks belongs to the new segment. In (c1) the segment to the right of $`v_x`$ is In and ends at $`p_j`$. In the next lap $`v_x`$ is at the right end of $`[\alpha,v_x]`$.

In (c2) the statements on $`v_x`$ and on the distance $`3`$ are from 2.1(b) and its proof, applied to the lap $`t+1`$. Between $`p_i`$ and $`p_j`$ there is no other p mark, because its kink would be a neighbour of $`i`$ or $`j`$. There is no v mark: one step to the right of $`v_x`$ it would belong to a neighbour of $`x`$, and two steps are excluded by (K3). So $`[v_x,p_j]`$ is a segment, and it is In by 2.2(a). Between $`v_i`$ and $`v_j`$ there is no v mark for the same reasons. Suppose that there is a p mark. The In segment to the right of $`v_i`$ ends at the first one, $`p_k`$, and has odd length. The length is not $`3`$, since on the edge of $`v_j`$ there is no p mark by (E). So it is $`1`$. In the same way the In segment to the left of $`v_j`$ is $`[p_l,v_j]`$ with length $`1`$. So $`k`$ and $`l`$ are neighbours, there is no v mark on their edges, and $`[p_k,p_l]`$ is Out. $`\square`$

In (c2) the pair $`k,l`$ is of the form (b), so nothing is nested in it.

**Cycles.** Each kink joins its two marks, and each In segment joins its two ends. So the marks of a lap form *cycles*. We say that a kink belongs to a cycle if its marks do.

**Lemma 2.5.** *(a) In the step from $`t`$ to $`t+1`$ a cycle loses the pairs that vanish, and the rest remains one cycle with the same order; or it vanishes completely.*
*(b) If a cycle $`C`$ does not vanish completely, then half of the decrease of the total length of its In segments is $`q_t(C)=\ell_t(C)+e_t(C)`$, where $`\ell_t(C)`$ is the sum of the losses of its In segments in the lap $`t`$, and $`e_t(C)`$ is the number of its pairs that vanish by (c2). For each cycle $`C`$ with survivors, $`\sum_{t\lt T}q_t(C)\le\Lambda-L_0`$.*

*Proof.* (a) By 2.3 the segments whose kinks remain keep their ends. In (a) of 2.4 the two kinks form a cycle of their own. In (b), (c1) and (c2) the path from $`\alpha`$ through $`p_i,v_i`$ and $`v_j,p_j`$ to $`\beta`$ or $`v_x`$ is replaced by one segment. If $`k,l`$ is nested in $`i,j`$, then its marks are on this path.

(b) A cycle contains as many segments $`[v,v]`$ as $`[p,p]`$. Suppose that all lengths change as in 2.3. A $`[v,v]`$ contributes $`1`$ to half of the decrease, and a $`[p_x,p_y]`$ contributes $`(s_t(x)-s_t(y))/2`$. If we add the $`1`$ of a $`[v,v]`$ to each $`[p,p]`$, we get the loss of $`[p_x,p_y]`$. So the sum is $`\ell_t(C)`$. For the vanishing pairs we compare the true change with the change by these formulas. Let $`s_\alpha`$ and $`s_\beta`$ be the signs of the kinks of $`\alpha`$ and $`\beta`$. In (b) the formulas give $`(1-s_\alpha)+(s_\beta+1)-2=s_\beta-s_\alpha`$. The true change is the same: one point is added between the two segments, $`[v_i,v_j]`$ disappears with length $`1`$, and the ends $`\alpha`$ and $`\beta`$ move. (If $`\alpha`$ is a v mark, then $`s_\alpha=+1`$, and if $`\beta`$ is one, then $`s_\beta=-1`$, by 2.2(a). So no segment of length $`1`$ with different signs is involved.) If several pairs follow each other, with segments $`[p_j,p_{i'}]`$ between them, the same computation applies to each of them. In (c1) the formulas give $`(1-s_\alpha)+0-2`$. The new segment is longer than $`[\alpha,p_i]`$ by $`1-s_\alpha`$, and two segments of length $`1`$ disappear, so the true change is the same. In (c2) the formulas give $`(1-s_\alpha)-2-2`$, and the true change is $`(1-s_\alpha)-3-3`$, which is $`2`$ less. With a nested pair the formulas give the same number, as the additional $`-2`$ of $`[v_k,v_l]`$ and $`0`$ for $`[v_i,p_k]`$, $`[p_l,v_j]`$ replace the $`-2`$ of $`[v_i,v_j]`$; and the true change is $`(1-s_\alpha)-3-1-1-1`$, again. So each pair that vanishes by (c2) gives an additional $`1`$, once, also if another pair is nested in it.

The total length of all In segments is $`h-2L_t`$. So $`L_{t+1}-L_t`$ is the sum of half of the decreases over all cycles. For a cycle that vanishes completely the decrease is positive, and for the others it is at least $`0`$. So $`q_t(C)\le L_{t+1}-L_t`$ for each cycle with survivors. $`\square`$

## 3 Values

In the lap $`T`$ all signs are $`\sigma`$. By 2.2(a) there is no In segment $`[v,v]`$, so there is none of the form $`[p,p]`$, either. So if we run through a cycle, we pass all its survivors in the same way, from the p mark to the v mark or conversely. By 2.5(a) this is true in all laps. We run through a cycle $`C`$ with survivors in the direction $`D`$ in which the survivors are passed from the p mark to the v mark. A kink that is passed in this way is *forward* (F), the others are *backward* (B). This does not change in time. The next letter after F is F, or, after a segment $`[v,v]`$, B. After B comes B, or, after a segment $`[p,p]`$, F. We write P for these segments $`[p,p]`$. So $`C`$ is a circular word in F, B and P.

The *value* $`f_t(x)\in\lbrace0,1\rbrace`$ of a kink $`x`$ of $`C`$ is $`1`$ if and only if $`x`$ is forward and $`s_t(x)\ne\sigma`$, or $`x`$ is backward and $`s_t(x)=\sigma`$. An In segment is passed in the *direct* way if $`D`$ passes it from left to right and $`\sigma=+1`$, or from right to left and $`\sigma=-1`$; otherwise in the *reversed* way. The value of a P is $`0`$ if it is passed in the direct way, and $`1`$ otherwise. For $`t=T`$ all values are $`0`$, there is no P, and $`U(x)=\sum_{t\lt T}f_t(x)`$ for a survivor $`x`$.

For the kinks of $`C`$ that vanish in the same step $`t`$, a *group* is a maximal set of them that follow each other in $`C`$, with only P's between them.

**Lemma 3.1.** *Let $`C`$ be a cycle with survivors.*

*(a) An In segment with a v mark $`v_x`$ at an end is passed in the direct way if and only if $`f_t(x)=0`$. So the two kinks of a $`[v,v]`$ have the same value.*

*(b) The loss of a P between B and F is $`|f_t(B)-g|+|g-f_t(F)|`$, where $`g`$ is the value of P.*

*(c) All kinks of a group, and all P's between them or next to them, have the same value $`\varphi`$, the value of the group. A P keeps its value from lap to lap. If a P arises from several P's when the pairs between them vanish, then these have the same value, and it has this value. No P arises in another way.*

*(d) Let $`x`$ be a kink in $`K_t`$ and $`K_{t+1}`$, and let $`n`$ be the next kink if $`x`$ is forward, the previous one if $`x`$ is backward. There is no P between $`x`$ and $`n`$, and $`f_{t+1}(x)`$ is $`f_t(x)`$ or $`f_t(n)`$. If $`f_t(n)\ne f_t(x)=f_{t+1}(x)`$, then the segment between $`x`$ and $`n`$ has the loss $`1`$. If $`n`$ vanishes in the step $`t`$, then $`f_{t+1}(x)=f_t(n)`$.*

*Proof.* Let $`\sigma=+1`$; the case $`\sigma=-1`$ is the mirror image.

(a) If $`x`$ is forward, then $`D`$ enters the segment at $`v_x`$. It is passed from left to right if and only if it is to the right of $`v_x`$, that is, $`s_t(x)=+1`$, $`f_t(x)=0`$. If $`x`$ is backward, then $`D`$ leaves the segment at $`v_x`$. It is passed from left to right if and only if it is to the left of $`v_x`$, that is, $`s_t(x)=-1`$, $`f_t(x)=0`$.

(b) For $`g=0`$, B is on the left and F on the right, and the loss is $`[s(B)=+1]+[s(F)=-1]=f(B)+f(F)`$. For $`g=1`$ it is $`[s(F)=+1]+[s(B)=-1]=(1-f(F))+(1-f(B))`$.

(c) In the notation of 2.4 suppose that $`D`$ comes to $`p_i`$ from $`\alpha`$; the other case is similar. Then it passes $`[\alpha,p_i]`$ from left to right, goes from $`p_i`$ to $`v_i`$, passes the segments between $`v_i`$ and $`v_j`$ from left to right, and leaves the pair at $`p_j`$. If the next segment is a $`[p,p]`$, then we are not in the cases (c1), (c2), and it is to the right of $`p_j`$ and passed from left to right. So all P's in the group and next to it and all segments between the marks $`v_i`$ and $`v_j`$ are passed in the same way, and by (a) the kinks at the latter have the same value as the P's. The new segment $`[\alpha,\beta]`$ or $`[\alpha,v_x]`$ is passed in the same way as $`[\alpha,p_i]`$, from left to right. By 2.3 a P whose kinks remain keeps the left and the right end. A new P is a segment $`[\alpha,\beta]`$ with two p marks, so $`[\alpha,p_i]`$ and $`[p_j,\beta]`$ were P's.

(d) The segment between $`x`$ and $`n`$ has $`v_x`$ at its end, so it is not a P. Let $`n`$ remain. If the segment is a $`[v,v]`$, then by 2.3 its left and right end remain, so by (a) the values do not change. If it is $`[v_x,p_n]`$, then $`x`$ and $`n`$ are both forward or both backward, so their values are equal if and only if their signs are, and 2.3 gives the statements. Let $`n`$ vanish. Then $`v_x`$ is one of the ends of the new segment of the group, which is passed in the same way as the segments of the group by the proof of (c). By (a), applied in the lap $`t+1`$, $`f_{t+1}(x)=\varphi=f_t(n)`$. $`\square`$

If $`f_{t+1}(x)\ne f_t(x)`$, we say that $`x`$ *copies* the value of $`n`$.

We also use: *if a kink $`y`$ vanishes in the step $`t`$, then the kink at the other end of the In segment with the end $`v_y`$ vanishes in the same step.* This is clear from 2.4, as this segment lies between $`v_i`$ and $`v_j`$.

**Lemma 3.2** (path of zeros). *Let $`C`$ be a cycle with survivors. There are kinks $`\zeta_0,\dots,\zeta_T`$ of $`C`$ with $`\zeta_t\in K_t`$ and $`f_t(\zeta_t)=0`$ such that $`\zeta_{t+1}=\zeta_t`$ if $`\zeta_t\in K_{t+1}`$, and otherwise $`\zeta_{t+1}`$ is one of the two kinks next to the group of $`\zeta_t`$.*

*Proof.* We construct the path backwards. In the lap $`T`$ all values are $`0`$. Suppose that there is such a path from the lap $`t+1`$ on, and let $`y=\zeta_{t+1}`$. If $`f_t(y)=0`$, we put $`\zeta_t=y`$. Let $`f_t(y)=1`$. As $`f_{t+1}(y)=0`$, $`y`$ copies the value $`0`$ of a kink $`n`$ next to it.

*If $`n`$ vanishes in the step $`t`$&#8203;*, then $`y`$ is next to its group, and we put $`\zeta_t=n`$.

*If $`n`$ remains*, then $`[v_y,p_n]`$ has length $`1`$, by 2.3. As long as both kinks remain, this segment has length $`1`$, and $`f_{s+1}(y)=f_s(n)`$, by 2.3 (this is true for equal signs, too). The kink $`y`$ does not vanish before $`n`$, by the remark above. The given path stays at $`y`$ as long as $`y`$ is there, so $`f_s(y)=0`$ for these $`s\ge t+1`$, and $`f_s(n)=0`$ if $`s\ge t`$ and both remain in the step $`s`$. We replace the path by one that begins at $`n`$.

- If $`n`$ is a survivor, then so is $`y`$, and we can stay at $`n`$.
- If $`n`$ vanishes in the step $`s`$ and $`y`$ does not, then $`y`$ is next to the group, and $`f_s(n)=f_{s+1}(y)=0`$ by 3.1(d). We stay at $`n`$ up to the lap $`s`$ and then go to $`y`$.
- If both vanish in the step $`s`$, then they are in the same group, so $`f_s(n)=f_s(y)=0`$ by 3.1(c). We stay at $`n`$ up to the lap $`s`$ and then go to the same kink as the path of $`y`$. $`\square`$

## 4 Proofs of the results

**Cutting the word.** Let $`C`$ be a cycle with survivors, $`x`$ a survivor of $`C`$, and $`\zeta`$ a path as in 3.2. If $`\zeta_0=x`$, then the path stays at $`x`$, so $`U(x)=0`$, and all statements hold, since $`\Lambda\ge L_0`$. Let $`\zeta_0\ne x`$. In each lap we cut the word at $`\zeta_t`$ and read it from there in the direction $`D`$. The letters before $`x`$ are *to the left* of $`x`$, the letters after $`x`$ *to the right*. (These words have nothing to do with left and right on the circle $`\mathbb Z/h`$.) When the path goes from a kink to another one, only vanishing kinks are between them. So a kink other than $`\zeta_t`$ and $`\zeta_{t+1}`$ does not change its side. When the path arrives at $`x`$, one of the two sides has just become empty, and it remains empty; all other letters are on the other side.

*A reversed P does not change its side, either:* if the path goes from one kink to another, it passes a group of value $`0`$, and the P's in it and next to it have the value $`0`$ by 3.1(c).

**Weights.** Let $`\theta\in\lbrace0,1\rbrace`$. Each kink with value $`1`$ gets a weight, and $`\Pi_t`$ is the sum of the weights in the lap $`t`$.

| | F | B |
|---|---|---|
| $`x`$, and to the right of $`x`$ | $`+1`$ | $`-1`$ |
| to the left of $`x`$ | $`-1`$ | $`\theta`$ |

Let $`n_t`$ be the number of the maximal blocks of successive letters with value $`1`$ (*runs*) to the left of $`x`$, not containing $`x`$, that end at a P: the last letter is a P, or the next letter is a P.

**Lemma 4.1.** *Let $`0\le t\lt T`$.*
*(i) If $`C`$ has no reversed P in the first row, then with $`\theta=0`$&#8203;*

```math
q_t(C)+\Pi_t-\Pi_{t+1}\ge2f_t(x). \tag{1}
```

*(ii) For each $`C`$, with $`\theta=1`$,*

```math
q_t(C)+\Pi_t-\Pi_{t+1}\ge2f_t(x)+2n_t. \tag{2}
```

*Proof.* As $`\zeta_t`$ has the value $`0`$, no run is cut. The left side is a sum of contributions of the following places.

*Ends of runs.* Consider two successive letters with different values. If one of them is a P, then the pair contributes the loss $`1`$, by 3.1(b). If both are kinks, then they are FF or BB by 3.1(a). In FF the first one can copy the value of the second one, in BB the second one can copy the value of the first one. If it does not, the segment has the loss $`1`$. The kink that can copy remains in the step $`t`$: otherwise the other one would vanish, too, in the same group, by the remark after 3.1, and the values would be equal. By 3.1(d) values change only by copying. A kink that has the value $`0`$ and is on the path in the laps $`t`$ and $`t+1`$ does not copy the value $`1`$. So each end of a run contributes at least the following, where the sides are those of the kink that can copy.

| | $`x`$ or to the right | to the left |
|---|---|---|
| right end FF: a forward kink with value 1 can be lost | $`+1`$ | $`-1`$ |
| right end BB: a backward kink with value 1 can be gained | $`+1`$ | $`-\theta`$ |
| right end at a P | $`+1`$ | $`+1`$ |
| left end FF: a forward kink with value 1 can be gained | $`-1`$ | $`+1`$ |
| left end BB: a backward kink with value 1 can be lost | $`-1`$ | $`\theta`$ |
| left end at a P | $`+1`$ | $`+1`$ |

*Vanishing pairs.* A pair consists of a forward and a backward kink: this is clear if $`[v_i,v_j]`$ is a segment, and otherwise $`i`$ and $`k`$ are of one kind, $`l`$ and $`j`$ of the other. A pair with value $`0`$ contributes nothing. A pair with value $`1`$ contributes the sum of its weights: $`0`$ on the right and $`\theta-1`$ on the left. The survivor $`x`$ is not between the two kinks of a pair, because it would belong to the group. In addition each pair that vanishes by (c2) contributes $`1`$ to $`e_t(C)`$.

*(ii)* Let $`\theta=1`$. The pairs contribute at least $`0`$. A run to the right of $`x`$ contributes at least $`1-1=0`$. A run to the left of $`x`$ contributes at least $`1-1=0`$, and at least $`2`$ if it ends at a P. If $`f_t(x)=1`$, consider the run that contains $`x`$. The kink that can copy at its right end is $`x`$ or to the right of $`x`$, so the right end contributes at least $`1`$. At its left end it is to the left of $`x`$: in FF it is the first letter before the run, and in BB it is the first letter of the run, which is not $`x`$. So the left end contributes at least $`1`$, too.

*(i)* Let $`\theta=0`$. By 3.1(c) no P has the value $`1`$ in any lap. So a run contains no P, and it is of the form F…F, B…B or F…FB…B. A run to the right of $`x`$ contributes at least $`0`$, as before. In the run that contains $`x`$ there are only F's from the left end to $`x`$, since a P must come between a B and a later F. So its left end is FF or at a P and contributes at least $`1`$. No pair to the left of $`x`$ is in this run. So it contributes at least $`2`$. A run B…B to the left of $`x`$ contains no pair, and its ends contribute at least $`0`$. A run F…F to the left contains no pair and contributes at least $`1-1=0`$. A run F…FB…B to the left contributes at least $`1`$ at the left end and at least $`0`$ at the right end. The pairs in it that vanish form one group, because there is only one $`[v,v]`$ in the run, and it contains no P. So this is one pair, or a pair and one nested in it. One pair contributes $`-1`$, and the sum is at least $`0`$. Two nested pairs contribute $`-2`$, but the outer one vanishes by (c2), which contributes $`1`$ to $`e_t(C)`$, and the sum is again at least $`0`$. $`\square`$

**Proof of Theorem 2.** We add (1) for $`t=0,\dots,T-1`$. As $`\Pi_T=0`$, 2.5(b) gives $`2U(x)\le\Lambda-L_0+\Pi_0`$. With $`\theta=0`$ the only positive weights are those of forward kinks, so $`\Pi_0\le F_1(C)`$. $`\square`$

**Proof of Corollary 3.** Let $`\sigma=+1`$. The kinks counted in $`F_1(C)`$ have the sign $`-1`$ in the first row. By (K0) and (K2) overlaps in the first row have the sign $`+1`$. So $`F_1(C)\le|K_0|-(\text{number of overlaps})\le L_0`$ by 2.2(c), and $`2U(x)\le\Lambda`$ for all survivors by Theorem 2. By (3), $`\Delta\le\Lambda`$. If no kink vanishes, then there is no In segment $`[v,v]`$, since its length would decrease by $`2`$ in each step until its kinks vanish. So there is no $`[p,p]`$. $`\square`$

**Proof of Corollary 5.** We add (2) and omit the numbers $`n_t`$. This gives $`2U(x)\le\Lambda-L_0+\Pi_0`$, and $`\Pi_0\le F_1(C)+B_1(C)\le Q_0`$. The statement follows from (3). $`\square`$

**Proof of Theorem 1.** If the first row has no overlap, then $`Q_0\le|K_0|\le L_0`$ by 2.2(c), and Corollary 5 gives $`\Delta\le\Lambda`$. By (K0), $`K_0`$ consists of $`\delta`$ consecutive integers, $`0\lt\delta\le a`$. So $`K_0`$ and $`K_0+r`$ are disjoint if and only if $`\delta\le r\le h-\delta`$. As $`h-\delta\ge b`$, $`a\le r\le b`$ is sufficient. $`\square`$

**Proof of the Corollary of Theorem 1.** If the class is not of type (H), this is [II, Theorem 5], with Theorem 1 if $`\kappa\gt0`$. If it is of type (H), then by [II, Theorem 2(1)] $`z`$ is given by the schedule for $`c\ge N_1`$, and by [II, Lemma 2.6] $`p`$ divides $`h`$ and depends only on the class. $`\square`$

**Lemma 4.2.** *Let $`P`$ be a reversed P in the first row of $`C`$, $`\beta`$ and $`\omega`$ as in Theorem 4, B the letter before $`P`$ and F the letter after it. Consider the laps in which neither B nor F has vanished. In at least $`\min(\beta,\omega)/2`$ of them the value of F is $`0`$.*

*Proof.* In these laps B, $`P`$, F remain successive letters, and $`P`$ has the value $`1`$. Let the *block* be the F's from F up to the next letter that is not an F. As a P comes only after a B, this next letter is a B.

*Waiting.* Suppose that in a lap $`t`$ the first $`m\ge1`$ letters of the block have the value $`0`$. If the block continues with an F with value $`1`$, we say that the state is I($`m`$). If these are all letters of the block, the state is V($`m`$). We claim: *for $`k\ge1`$, if the state is V($`m`$) with $`m\ge\max(1,2k-2)`$, or I($`m`$) with $`m\ge\max(k,2k-5)`$, then F has the value $`0`$ in the laps $`t,\dots,t+k-1`$, as long as neither B nor F has vanished.*

We use induction on $`k`$. For $`k=1`$ it is clear. Let $`k\ge2`$, and let B and F remain in the step $`t`$. If letters of the block vanish, then these are its last letters, because their group contains the $`[v,v]`$ after the block. At most two of them vanish: between two P's, or between a P and the end of the group, there is only one $`[v,v]`$, and there is one pair at it, or a pair and one nested in it.

*State I($`m`$).* None of the first $`m`$ letters vanishes, since their group would contain the F with value $`1`$, against 3.1(c). The first $`m-1`$ letters keep the value $`0`$, since each is followed by a letter with value $`0`$ that remains. If the state in the lap $`t+1`$ is I($`m'`$), then $`m'\ge m-1\ge\max(k-1,2k-6)`$. If it is V($`m'`$), then the F with value $`1`$ has not vanished, since otherwise letter number $`m`$, which is next to its group, would have the value $`1`$ by 3.1(d). So this F and letter number $`m`$ both have the value $`0`$ now, and $`m'\ge m+1\ge2(k-1)-2`$. In both cases the claim for $`k-1`$ applies in the lap $`t+1`$.

*State V($`m`$).* No letter of the block changes its value, because it can copy only from a letter of the block or, if letters of the block vanish, from their group, which has the value $`0`$. So F has the value $`0`$, and the state in the lap $`t+1`$ is V($`m'`$) or I($`m'`$) with $`m'\ge\max(1,m-2)\ge\max(1,2k-4)`$. (It can be I($`m'`$) if all letters between the block and the next P have vanished, because then the block becomes longer.) As $`\max(1,2k-4)\ge\max(k-1,2(k-1)-5)`$, the claim for $`k-1`$ applies in both cases. This proves the claim.

*Conclusion.* If $`\omega=0`$, there is nothing to prove. Otherwise the state in the first row is I($`m`$) with $`\omega=\min(2m,m+4)`$ or V($`m`$) with $`\omega=m+1`$, and in both cases the claim applies with $`k=\lceil\omega/2\rceil`$. In the lap $`T`$ there is no P, so B or F vanishes. Let this happen first in the step $`d`$. If $`d\ge k-1`$, then the value of F is $`0`$ in the $`k\ge\omega/2`$ laps $`0,\dots,k-1`$. If $`d\lt k-1`$, then it is $`0`$ in the laps $`0,\dots,d`$. So F does not vanish in the step $`d`$, because by 3.1(c) its group would have the value $`1`$ of $`P`$. So B vanishes. Then all backward kinks that were in the block of B's directly before $`P`$ in the first row have vanished up to this step, since vanishing letters of such a block are its first letters. At most two of them vanish in one step, as above. So $`\beta\le2(d+1)`$. $`\square`$

**Proof of Theorem 4.** If $`C`$ has no reversed P in the first row, this is Theorem 2. Otherwise we add (2) for all $`t\lt T`$ and get

```math
2U(x)+2\sum_{t\lt T}n_t\le\Lambda-L_0+\Pi_0 .
```

Here $`\Pi_0`$ is at most $`F_1(C)`$ plus the number of the B's with value $`1`$ to the left of $`x`$. As $`x`$ is an F, each of these B's is in the block directly before some P that is also to the left of $`x`$. So their number is at most the sum of $`\beta`$ over all P to the left of $`x`$.

Let $`P`$ be a reversed P of the first row to the left of $`x`$, with the neighbours B and F. In each lap in which neither of them has vanished and F has the value $`0`$, there is a run that ends with $`P`$. It is to the left of $`x`$, since $`P`$ does not change its side, and it is counted in $`n_t`$. In the same lap different P's of this kind are the ends of different runs. So by 4.2, $`2\sum_tn_t`$ is at least the sum of $`\min(\beta,\omega)`$ over all reversed P to the left of $`x`$. As $`\beta-\min(\beta,\omega)=\max(0,\beta-\omega)`$,

```math
2U(x)\le\Lambda-L_0+F_1(C)+\sum_{P\text{ direct}}\beta+\sum_{P\text{ reversed}}\max(0,\beta-\omega),
```

where the sums are first over the P to the left of $`x`$, and then, as all terms are at least $`0`$, over all P. $`\square`$

**Proof of Corollary 6.** By Theorem 4 and (3), $`\Delta\le2\max U\le\Lambda-L_0+\max_C(F_1(C)+E(C))`$. $`\square`$

## 5 Checks

The proofs do not use these computations. The statements that depend on them are the numbers in Section 1 and the statement for $`a+b\le160`$. The program is `programs/words.cpp`, the outputs are in `data/logs/`. It was written for this text, starts from the rule for $`z`$, and shares no code with the programs of [II] and of the earlier notes.

**Range.** All 416,966 triples $`(a,b,r)`$ with coprime $`a\lt b`$, $`3\le a+b\le160`$ and $`0\le r\lt h`$. Of these, 72,903 are of type (H), 3,239 have $`\kappa=0`$, and 340,824 remain. For each of them the rows are computed with one large $`c\equiv r`$ up to a lap in which no kink vanishes and all signs are equal. Then the next row is the translate of this row by $`r+\sigma a`$, and by (K1), (K2) this remains so. In total there are 975,871 laps.

**What is tested.** In each lap: 2.1(a), the first statement of 2.1(b), and (E); Lemma 2.2(a), (b); 2.3 (6,574,334 segments); 2.5, with the exact equation in 2.5(b) for each cycle; 3.1; the path of 3.2; (1) and (2) for each survivor with $`U(x)\gt0`$ (285,383 survivors); the waiting times and the number of laps in 4.2 (12,421 reversed P). In the first row: Lemma 2.2(c). For each triple: Theorems 1, 2 and 4, Corollaries 3, 5 and 6, and the description of the first rows without overlaps. There was no exception. The cases that are rare in small games occur in this range: 82,025 pairs vanish by (c2), 3,210 pairs are nested, 33 times several P's become one, and for 246 of the reversed P in the first row a state I($`m`$) in the proof of 4.2 later becomes a state V($`m'`$).

**Controls.** These are statements made wrong on purpose, and they fail: 2.2(c) without the number of overlaps (61,065 times), 2.5(b) without $`e_t`$ (46,999), (1) with the weight $`0`$ on the left (59,576), Theorem 4 with the right side less $`2`$ for survivors with $`U(x)\gt0`$ (14,657), and 4.2 with $`\beta`$ instead of $`\min(\beta,\omega)`$ (323). The program returns an error if a statement of the paper fails or a control does not fail. We also changed the program in five places, one at a time, and ran it for $`a+b\le80`$: four changed versions reported failures, and one crashed.

**Comparison.** For $`a+b\le120`$ the numbers of classes with $`\kappa\gt0`$ (141,551) and of those with $`\Delta\gt0`$ and without (K) (12,837) agree with [II].

**Checks by the reviewer.** For ANS-702 the reviewer wrote separate programs that start from the rule for $`z`$, and tested the statements of Sections 2 to 4 that are listed in the report for all triples with $`a+b\le160`$. No exception was found, and the numbers of classes in Section 1 were confirmed. The reviewer also ran `words.cpp` for the four ranges and got the stored outputs. The five changed versions of the program were not run again.

**Observations without proof.** In the whole range $`\Delta\le\Lambda`$ holds, and the inequality of Theorem 2 holds also for the 9,329 cycles that have a reversed P. If this were true in general, then $`\Delta\le\Lambda`$ would follow for all classes with $`\sigma=+1`$, as in the proof of Corollary 3. If the state in the first row is I($`m`$), then the value of F in 4.2 was never $`1`$ in one of the first $`m`$ laps in which B and F had not vanished. So perhaps $`\omega=2m`$ is possible in Theorem 4.

## 6 Literature

The sources for the problem, and the related work of Flammenkamp, Low, Manabe, Ward and Zhang, are listed in [I] and [II]. In addition, two earlier reports of this series, AMR-2026-046 and AMR-2026-048, determine the least period for large $`c`$ in some families of classes. They are not about the size of $`c`$ in terms of $`\Delta`$ and $`\Lambda`$.

On 2026-12-25 at 23:24 JST we looked at the titles of the 15 newest of 119 records in DataCite whose title contains "subtraction" and "game", and earlier on this day at some abstracts and at further searches in DataCite. The reviewer searched arXiv, OEIS and two public repositories for ANS-691 and ANS-693. We did not find a result like Theorem 1 or 4. These were limited searches, and we do not claim novelty.

## 7 Provenance

The statements, proofs and programs are by Claude, with the exceptions named below. The first two reports by Codex are about earlier notes in Japanese, which are not published. The third one is about this text. The reviewer had the proofs, so the reviews were not blind.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| ANS-691 | a note: Theorem 1; the inequality of Corollary 5 with a first proof | the description of the cycles and of the vanishing pairs, and Theorem 1, proved, Theorem 1 with a proof supplied in the report; the proof of the inequality of Corollary 5 has a gap | Section 2; Theorem 1 |
| ANS-693 | a note: Theorems 2 and 4, Corollaries 3, 5 and 6, with new proofs | proved, with details supplied in the report; two corrections asked for (an exit code of some programs, the scope of Lemma 3.2) | Sections 3 and 4 |
| ANS-702 | this text, before the correction in Section 5 | all lemmas, theorems and corollaries proved, relative to the results quoted from [I], [II] and [L]; to be corrected: Section 5 said that 2.2(c) is tested in each lap, but the program tests it in the first row only | everything |

**An error that ANS-693 did not find.** The note for ANS-693 had $`\omega=2m`$ instead of $`\min(2m,m+4)`$ in Theorem 4. Its proof said that in the state I($`m`$) the number of the first letters with value $`0`$ decreases by at most $`1`$ in each lap. This was derived from the presence of the F with value $`1`$ after them. But this F can change its value to $`0`$, and then the state is V($`m'`$), in which two letters can vanish in one step. ANS-693 used the same argument. We found this when we wrote the present text. We know no example in which the old bound is false, but we have no proof of it. The numbers $`2m`$ and $`\min(2m,m+4)`$ are equal for $`m\le4`$. Theorems 1 and 2 and Corollaries 3 and 5 do not use this argument.

**Contributed by the reviewer.** The first complete proof of Theorem 1 (ANS-691). It uses a function on the kinks that is constructed backwards in time; the present proof does not. The remark that the laps for 4.2 are to be counted only up to the first time at which a neighbour of $`P`$ vanishes, so that P's that become one are not counted twice, is from ANS-693.

**New in this text against the notes,** and reviewed for the first time in ANS-702: Lemma 2.1 and property (E), with shorter proofs than in the note; the proof of 3.1(d); Lemma 4.2 with the new $`\omega`$; the deduction of Theorem 1 from Corollary 5; the program; the range $`a+b\le160`$.

**After ANS-702** we corrected the sentence on 2.2(c) in Section 5, added the paragraph on the checks by the reviewer there, and updated the statements about the reviews. The statements, the proofs and the program were not changed. No search of the literature was made for ANS-702.

## References

- [I] AMR-2026-061, Subtraction games {a, b, c} with large c: the least period is a+c, b+c or a divisor of a+b (2026), in the folder `papers/subtraction-games-large-third-move` of this repository.
- [II] AMR-2026-076, Subtraction games {a, b, c}: an explicit bound for c in the stable range (2026), in the folder `papers/subtraction-games-large-third-move-bound` of this repository.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
