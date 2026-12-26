# Subtraction games {a, b, c}: overlapping defects and the stable range of c

2026-12-26 (version 3). Version 3 adds Theorem 7 and Corollaries 8 and 9, with their proofs in Section 4: if $`b\ge a(a-4)`$, then the type of the period is stable from $`N_1`$ on for all classes. The results and proofs of version 2 are unchanged. Section 7 compares the versions.

> **Status.** AMR-2026-078. Written by AI systems (Anthropic Claude; Theorem 7 and Corollary 8 with their proofs, and the first form of Corollary 9, are by OpenAI Codex, [ANS-734](../../reviews/ANS-734-codex-open-kink.md)). Version 2 was reviewed by Codex ([ANS-728](../../reviews/ANS-728-codex-078v2-confirm.md), and before in parts in [ANS-726](../../reviews/ANS-726-codex-height.md), [ANS-720](../../reviews/ANS-720-codex-078v2.md) and, for Section 2, [ANS-702](../../reviews/ANS-702-codex-subtr-overlaps.md)): its mathematics proved, relative to the results quoted from earlier reports of this series. The proofs in ANS-734 were checked by Claude. Then Codex reviewed the new parts of version 3 ([ANS-751](../../reviews/ANS-751-codex-078v3-confirm.md)): the mathematics proved, the numbers confirmed, no correction asked for. So for most of these parts the author of the proofs and the reviewer are the same AI system. After ANS-751 only the statements about the reviews were changed, and these changes were not reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

For the subtraction game with the moves $`a\lt b\lt c`$ put $`h=a+b`$ and $`w=b-a`$. For coprime $`a,b`$ and $`c\ge N_1=w(h+1)/2+h`$ the report AMR-2026-076 reduced the question if the type of the least period ($`a+c`$, $`b+c`$ or a divisor of $`h`$) is already the one of all large $`c`$ in the residue class modulo $`h`$ to an inequality $`\Delta\le\Lambda+\kappa/2+1`$ about the motion of the defects ("kinks") of the rows. It proved $`\Delta\le\Lambda`$ if no kinks vanish and the number of overlaps of kinks is constant. Here kinks may vanish. We prove $`\Delta\le\Lambda`$ if the least period is $`a+c`$ for large $`c`$ in the class, and also if the first row has no overlap, which is the case if $`a\le c\bmod h\le b`$. The proof uses a height function on the cycles that the kinks form; its maximum never increases, and decreases by at least two whenever the base survivor has the wrong sign. What remains open are classes with the period $`b+c`$ for large $`c`$ in two families given by a formula, $`0\lt c\bmod h\lt\delta`$ if $`b\bmod2a\ge a`$, and $`0\lt h-(c\bmod h)\lt\delta`$ if $`b\bmod2a\lt a`$, where $`\delta=|(b\bmod2a)-a|`$. For these we prove a criterion on the first row; a computation found that it applies to all these classes with $`a+b\le160`$. We also prove $`\Delta\le\Lambda+\kappa/2+1`$, which is enough for the period, for a part of them. It follows that for $`b\ge a(a-4)`$ the type is the one of large $`c`$ for all $`c\ge N_1`$, in all residue classes.

## 1 Results

**The setting.** Let $`1\le a\lt b\lt c`$ with $`\gcd(a,b)=1`$. Let $`z(n)=1`$ if the player to move loses the heap of $`n`$ counters in the game with the moves $`a,b,c`$, and $`z(n)=0`$ otherwise, and let $`p=p(c)`$ be the least period of $`z`$. By a theorem of Low [L] it is also the least period of the Grundy values. Let $`h=a+b`$, $`w=b-a`$, $`c\equiv r\pmod h`$ with $`0\le r\lt h`$. We quote AMR-2026-061 as [I] and AMR-2026-076 as [II]. By [I] one of the following holds for all large $`c`$ in a residue class modulo $`h`$: (A) $`p=a+c`$; (B) $`p=b+c`$; (H) $`p`$ divides $`h`$ and depends only on the class. We call this the *type* of the class. By [II, Theorem 2], $`p(c)`$ is as the type says for all $`c\ge\max(N_1,w(h-1))`$, where $`N_1=w(h+1)/2+h`$. The question is if $`c\ge N_1`$ is enough.

**Three numbers.** A class that is not of type (H) has three numbers, which are defined in [II, Section 5] and recalled in Section 2: $`\kappa`$, the number of kinks that never vanish (*survivors*); $`\Lambda`$, the number of losses; and, if $`\kappa\gt0`$, $`\Delta`$, the largest difference of the displacements of two survivors. By [II, Theorem 5], $`c\ge N_1`$ is enough for the class if $`\kappa=0`$ or

```math
\Delta\le\Lambda+\frac\kappa2+1. \qquad\text{(D)}
```

[II] conjectures that always $`\Delta\le\Lambda`$, and proves it (Theorem 6 there) under the condition

> **(K)** the number of kinks and the number of overlaps are the same in all rows.

From now on the class is not of type (H), and $`\kappa\gt0`$. Let $`\delta=|(b\bmod2a)-a|`$. This is the number of kinks of the first row, and $`\delta\le a`$.

**Theorem 1.** *If the first row has no overlap, then $`\Delta\le\Lambda`$. The first row has no overlap if and only if $`\delta\le r\le h-\delta`$. This holds if $`a\le r\le b`$.*

**Corollary.** *Let $`\gcd(a,b)=1`$, $`c\ge N_1`$ and $`\delta\le(c\bmod h)\le h-\delta`$. Then $`p(c)`$ is as the type of the class says.*

The first complete proof of Theorem 1 is due to the reviewer, OpenAI Codex (report ANS-691), who found a gap in ours. The proof here is a different one.

**The main inequality.** We need some words that are defined in Sections 2 and 3. In each row the kinks are arranged in *cycles*. In a cycle with survivors each kink is *forward* (F) or *backward* (B), and each has a *value* $`0`$ or $`1`$. The survivors are forward, and the value of a forward kink is $`1`$ if its sign is not the final sign $`\sigma=\pm1`$; for a backward kink it is $`1`$ if its sign is $`\sigma`$. The kinks of a cycle are joined by segments, and each segment is passed in the *direct* or in the *reversed* way. All this is determined by the first row, $`\sigma`$ and the set of the survivors.

For a cycle $`C`$ with survivors let $`F_1(C)`$ be the number of its forward kinks with value $`1`$ in the first row, and $`I(C)`$ the total length of its segments that are reversed in the first row. For a survivor $`x`$ let $`U(x)`$ be the number of rows in which its sign is not $`\sigma`$, and let $`M(x)`$ be the maximum of the height function of $`x`$ in the first row, which is defined in Section 3. Let $`L_0`$ be the number of losses in the first row (Section 2). Then $`L_0\ge\delta-(\text{number of overlaps in the first row})`$.

**Theorem 2.** *For each cycle $`C`$ with survivors and each survivor $`x`$ of $`C`$&#8203;*

```math
2U(x)\le M(x)\le I(C)+F_1(C)\le\Lambda-L_0+F_1(C).
```

**Corollary 3.** *If $`\sigma=+1`$, then $`\Delta\le\Lambda`$. So if $`\gcd(a,b)=1`$ and $`p=a+c`$ for all large $`c`$ in a residue class modulo $`a+b`$, then $`p(c)=a+c`$ for all $`c\ge N_1`$ in the class.*

**Corollary 4.** *Let $`I`$ be the sum of $`I(C)`$ over all cycles with survivors. If $`\kappa=1`$, or if $`M(x)\le L_0+I`$ for all survivors $`x`$, then $`\Delta\le\Lambda`$.*

The numbers $`M(x)`$, $`L_0`$ and $`I`$ depend only on the first row, $`\sigma`$ and the set of the survivors.

**Classes given by a formula.** Write $`b=2aq+\beta`$ with $`0\le\beta\lt2a`$, so $`\delta=|\beta-a|`$.

**Theorem 5.** *Suppose that (i) $`\beta\ge a`$ and $`0\lt h-r\lt\beta-a`$, or (ii) $`\beta\lt a`$, $`0\lt r\lt a-\beta`$ and $`(q+1)r\lt qa+\beta`$. Then the class is not of type (H), no kink vanishes, $`\kappa=\delta`$, $`\sigma=+1`$ and $`\Delta\le\Lambda`$. So $`p(c)=a+c`$ for all $`c\ge N_1`$ in the class. In (i), and in (ii) if $`r\le\beta`$, $`\Delta=0`$.*

That $`p(c)=a+c`$ for *large* $`c`$ in (ii) is known from AMR-2026-048 [III] for $`r\gt\beta`$ and from AMR-2026-046 for $`r\le\beta`$, there with another explicit bound for $`c`$. In (ii) the classes with $`(q+1)r\ge qa+\beta`$ are of type (H) by [III, Theorem 1].

**Corollary 6.** *For all classes with $`\kappa\gt0`$ that are not of type (H), $`\Delta\le\Lambda`$, except possibly if $`\sigma=-1`$, $`\kappa\ge2`$ and (iii) $`\beta\ge a`$ and $`0\lt r\lt\beta-a`$, or (iv) $`\beta\lt a`$ and $`0\lt h-r\lt a-\beta`$.*

**Many kinks against few losses.** For the classes that Corollary 6 leaves open there is a bound that needs only the number of kinks, of survivors and of losses.

**Theorem 7** (Codex). *Let $`\sigma=-1`$, and let $`P`$ be the number of kinks of the first row with the sign $`+1`$. Then*

```math
\Delta\le\Lambda-L_0+\min\Bigl(P,\frac{\delta+\kappa}2\Bigr).
```

**Corollary 8** (Codex). *Suppose that the class is not of type (H), $`\kappa\gt0`$, and $`\beta`$ and $`r`$ are as in (iii) or (iv) of Corollary 6. In (iv) let $`s=h-r`$.*

*(a) If $`(q+2)r\ge\delta`$ in (iii), or $`qs+2\min(s,\beta)\ge\delta`$ in (iv), then $`\Delta\le\Lambda`$.*

*(b) If $`2L_0\ge\delta-2`$, then (D) holds. Here $`L_0=(q+1)r`$ in (iii) and $`L_0=qs+\min(s,\beta)`$ in (iv).*

**Corollary 9.** *Let $`\gcd(a,b)=1`$ and $`q\ge\lceil\delta/2\rceil-2`$. Then for all $`c\ge N_1`$, in all residue classes modulo $`a+b`$, $`p(c)`$ is as the type of the class says. The condition is true if $`b\ge a(a-4)`$, so in particular for all $`b\gt a`$ if $`a\le5`$. It is also true if $`\delta\le4`$.*

So for each $`a`$ only finitely many $`b`$ remain for which there may be a class that is not settled. The proof of Corollary 9 shows the inequality (D), which is enough for the period. It does not show the stronger inequality $`\Delta\le\Lambda`$ for all classes with these $`a,b`$. For $`\delta=1`$ the families (iii) and (iv) are empty, and Corollary 6 is enough.

In all cases in which $`\Delta\le\Lambda`$ or (D) is proved, $`p(c)`$ is as the type of the class says for all $`c\ge N_1`$ in the class, by [II, Theorem 5].

**How much is covered.** For $`3\le a+b\le160`$ there are 340,824 classes with $`\kappa\gt0`$ that are not of type (H). In 58,982 of them $`\Delta\gt0`$, and 34,824 of these do not satisfy (K), so that nothing was proved about them in [II]. In the following table each class is counted once, in the first line that applies (Section 5).

| Classes with $`\Delta\gt0`$ and without (K), $`a+b\le160`$ | Number |
|---|---|
| Theorem 1 | 12,642 |
| Corollary 3, not Theorem 1 | 18,292 |
| Corollary 4, not Theorem 1 or Corollary 3 | 3,890 |
| none of these | 0 |
| sum | 34,824 |

So for coprime $`a,b`$ with $`a+b\le160`$ and $`c\ge N_1`$, $`p(c)`$ is as the type of the class says. This statement depends on the computation, for the classes in the third line of the table. In [II] it was given for $`a+b\le120`$.

**What is not proved.** We do not prove $`\Delta\le\Lambda`$ or (D) for all classes that Corollary 6 leaves open. There are 8,562 of them with $`a+b\le160`$, and 3,890 of these have $`\Delta\gt0`$. Corollary 8(a) proves $`\Delta\le\Lambda`$ for 7,136 of the 8,562, and 8(b) proves (D) for 7,451, among them the 7,136. The other 1,111 satisfy neither condition; Theorem 7 itself proves $`\Delta\le\Lambda`$ or (D) for some more. The condition of Corollary 4 holds for all 8,562. We have no proof that it always holds for $`\sigma=-1`$ and $`\kappa\ge2`$; this would give $`\Delta\le\Lambda`$ for all classes. The inequality $`M(x)\le L_0+I`$ can fail for $`\kappa=1`$: for $`(a,b,r)=(8,15,1)`$, $`M(x)=12`$, $`L_0=1`$, $`I=9`$ and $`\Lambda=10`$. (Here $`\Delta=0`$.) And for $`\sigma=-1`$ the inequality $`F_1(C)\le L_0`$, which proves Corollary 3, can fail; it does so for some cycle in 540 classes with $`a+b\le160`$.

**The idea.** From one row to the next a kink moves by one step to the right or to the left. We draw each kink together with its translate by $`r`$. The two pictures cut the circle into segments, and the segments join the kinks to cycles. We follow a cycle once, beginning at a survivor $`x`$, and record how far we have moved along the circle, with a correction of one unit at each kink. This is the height. In each step the height of a kink changes only by its own sign and the sign of $`x`$, also if kinks between them vanish. The maximum of the height decreases by at least $`2`$ whenever $`x`$ has the wrong sign, and it is $`0`$ at the end.

## 2 Marks, segments and cycles

**Notation from [I] and [II].** We write $`x\oplus j=x+ja`$ and $`x\ominus j=x-ja`$ in $`\mathbb Z/h`$. The circle $`\mathbb Z/h`$ is drawn with the neighbours $`x\ominus1`$ and $`x\oplus1`$ to the left and right of $`x`$. *Lap* $`t`$ is the interval $`[tc,(t+1)c)`$. $`Y_t`$ is the set of the residues $`x`$ with $`z=1`$ on the last place $`\equiv x`$ of the lap $`t`$, for large $`c`$ in the class. This is the *row* $`t`$; the first row is $`Y_0`$. Let $`F_t=Y_t+r`$. No two neighbours are in $`Y_t`$. A *kink* of $`Y_t`$ is an $`x`$ with $`x,x\oplus1\notin Y_t`$, and $`K_t`$ is the set of the kinks. The kinks of $`F_t`$ are the points $`v=x+r`$, $`x\in K_t`$. An *overlap* is an $`x\in K_t`$ with $`x+r\in K_t`$. For $`x\in K_t`$ exactly one of $`v,v\oplus1`$ is in $`Y_{t+1}`$; the *sign* $`s_t(x)`$ is $`+1`$ if it is $`v`$, and $`-1`$ if it is $`v\oplus1`$. We use the following facts.

- **(K0)** $`K_0`$ consists of $`\delta`$ consecutive integers in $`[b-a,b)`$ and contains no two neighbours. If $`x`$ and $`x\oplus1`$ are both in $`K_t`$, then their signs are $`+1`$ and $`-1`$, and they vanish. A third neighbour $`x\oplus2`$ or $`x\ominus1`$ is not in $`K_t`$, and $`x\ominus1,x\oplus3\in Y_t`$. All other kinks *survive the lap*: they have an image $`x+r\oplus s_t(x)\in K_{t+1}`$. All kinks of $`K_{t+1}`$ are images, different kinks have different images, and the cyclic order is preserved [I, 3.1, 3.2, 3.4(a), 3.5].
- **(K1)** If $`x`$ is not an overlap, then exactly one of $`v,v\oplus1`$ is in $`Y_t`$, and it is the one that is in $`Y_{t+1}`$ [I, 3.2(b)].
- **(K2)** If the images of $`x`$ and $`y`$ are $`x'`$ and $`y'=x'+r`$, then $`y=x+r`$. If both kinks of an overlap $`x`$ survive the lap, then $`s_t(x)=+1`$ [I, 3.3, 3.4].
- **(K3)** The distance from a kink to the next one is odd, and the points of $`Y_t`$ between $`x`$ and the next kink are $`x\oplus2,x\oplus4,\dots`$ [I, 4.1].

A kink and its images are called the same kink. A kink that never vanishes is a *survivor*, and $`\kappa`$ is the number of survivors. By [II, (F5)] there is a lap $`T`$ from which on no kink vanishes and all signs are equal to one $`\sigma`$, and then the rows are translates of each other. Let $`L_t=|F_t\setminus Y_t|`$, the number of losses up to the lap $`t`$. For $`t\ge T`$ it is constant, and $`\Lambda=L_T`$ [II, 5.1]. The displacement $`V(x)`$ of a survivor is the sum of its signs, and $`\Delta`$ is the largest difference of two displacements. In the laps $`0,\dots,T-1`$ the sum is $`\sigma(T-2U(x))`$, so

```math
\Delta=2\bigl(\max U-\min U\bigr)\le2\max U. \qquad\text{(1)}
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

## 3 The height

**Forward and backward kinks.** In the lap $`T`$ all signs are $`\sigma`$. By 2.2(a) there is no In segment $`[v,v]`$, so there is none of the form $`[p,p]`$, either. So if we run through a cycle, we pass all its survivors in the same way, from the p mark to the v mark or conversely. By 2.5(a) this is true in all laps. We run through a cycle $`C`$ with survivors in the direction in which the survivors are passed from the p mark to the v mark. A kink that is passed in this way is *forward* (F), the others are *backward* (B). This does not change in time. So $`C`$ is a circular word in the letters F and B. The segment from F to F or from B to B is a $`[v,p]`$, the one from F to B is a $`[v,v]`$, and the one from B to F is a $`[p,p]`$. In the lap $`T`$ all letters are F.

**Values.** The *value* $`f_t(x)\in\lbrace0,1\rbrace`$ of a kink $`x`$ of $`C`$ is $`1`$ if and only if $`x`$ is forward and $`s_t(x)\ne\sigma`$, or $`x`$ is backward and $`s_t(x)=\sigma`$. An In segment is passed in the *direct* way if we pass it from left to right and $`\sigma=+1`$, or from right to left and $`\sigma=-1`$; otherwise in the *reversed* way. For $`t=T`$ all values are $`0`$, and $`U(x)=\sum_{t\lt T}f_t(x)`$ for a survivor $`x`$.

**Lemma 3.1.** *An In segment of $`C`$ with a v mark $`v_x`$ at an end is passed in the direct way if and only if $`f_t(x)=0`$.*

*Proof.* Let $`\sigma=+1`$; the case $`\sigma=-1`$ is the mirror image. If $`x`$ is forward, then we enter the segment at $`v_x`$. It is passed from left to right if and only if it is to the right of $`v_x`$, that is, by 2.2(a), $`s_t(x)=+1`$, $`f_t(x)=0`$. If $`x`$ is backward, then we leave the segment at $`v_x`$. It is passed from left to right if and only if it is to the left of $`v_x`$, that is, $`s_t(x)=-1`$, $`f_t(x)=0`$. $`\square`$

**The height.** Let $`x`$ be a survivor of $`C`$ and $`t\le T`$. We read the word of the lap $`t`$ once, beginning with $`x`$. Let $`\eta_t(x)=0`$, and if the letter $`n`$ follows the letter $`j`$ and the segment between them has length $`l`$, let

```math
\eta_t(n)-\eta_t(j)=\pm l+\varepsilon(j),
```

with $`+l`$ for a reversed and $`-l`$ for a direct segment, and $`\varepsilon(j)=+1`$ if $`j`$ is an F, $`-1`$ if $`j`$ is a B. This defines $`\eta_t(y)`$ for each letter $`y`$. After the last letter we come back to $`x`$, and the same rule gives a number there, which we call $`-\rho_t`$. Let $`M_t(x)`$ be the maximum of $`\eta_t(y)`$ over all letters $`y`$, $`x`$ included, and $`M(x)=M_0(x)`$.

For a letter $`y`$ let $`g_t(y)=f_t(y)`$ if $`y`$ is an F, and $`g_t(y)=1-f_t(y)`$ if $`y`$ is a B. In both cases $`\sigma s_t(y)=1-2g_t(y)`$.

**Lemma 3.2.** *Let $`t\lt T`$. For each letter $`y`$ of $`C`$ in the lap $`t`$ that is in $`K_{t+1}`$, $`\eta_{t+1}(y)=\eta_t(y)-2f_t(x)+2g_t(y)`$. Moreover $`\rho_{t+1}=\rho_t`$.*

*Proof.* We measure displacements on the universal cover of the circle, positive to the right if $`\sigma=+1`$ and to the left if $`\sigma=-1`$. A direct segment of length $`l`$ has the displacement $`l`$, a reversed one $`-l`$. Let $`n`$ follow $`j`$ in the word of the lap $`t+1`$. We claim that the displacement of the segment between them in the lap $`t+1`$ is

```math
(\text{sum of the displacements of the segments between }j\text{ and }n\text{ in the lap }t)+\sigma\bigl(s_t(n)-s_t(j)\bigr). \qquad\text{(2)}
```

If no kink vanishes between $`j`$ and $`n`$, then by 2.3 the segment keeps its two marks, and after subtracting $`r`$ they move by $`s_t(j)`$ and $`s_t(n)`$. This includes the case in which the marks change places: there the displacement changes from $`1`$ to $`-1`$ or conversely.

Let one pair $`i,i'`$ vanish between them, with a pair nested in it or not. We use 2.4, where $`i'`$ is called $`j`$. Let $`\alpha`$ and $`\beta`$ be the marks at the ends of the new segment; in (c1) and (c2) $`\beta`$ is a v mark on the edge of $`p_i`$. In the lap $`t`$ the way from $`\alpha`$ to $`\beta`$ is: from $`\alpha`$ to $`p_i`$, jump to $`v_i`$, from there to $`v_{i'}`$, jump to $`p_{i'}`$, from there to $`\beta`$; or it is the same way backwards. The part from $`v_i`$ to $`v_{i'}`$ has the same length and the same direction as the way from $`p_i`$ to $`p_{i'}`$: it is one step to the right in (b) and (c1), and three steps to the right in (c2). If in (c2) a pair $`k,l`$ is nested in $`i,i'`$, this part consists of the segments from $`v_i`$ to $`p_k`$, from $`v_k`$ to $`v_l`$ and from $`p_l`$ to $`v_{i'}`$, each one step to the right, and the jumps from $`p_k`$ to $`v_k`$ and from $`v_l`$ to $`p_l`$ cancel. So the jumps can be left out, and the sum of the displacements of the segments is the displacement from $`\alpha`$ to $`\beta`$ in the lap $`t`$. (In (c1) and (c2) the last segment, from $`p_{i'}`$ to $`\beta`$, leads back to the edge of $`p_i`$.) The marks $`\alpha`$ and $`\beta`$ move by the signs of their kinks, which are $`j`$ and $`n`$. This is (2). If several pairs follow each other, with segments $`[p,p]`$ between them, the argument applies to each of them. By 2.4 there are no other cases: in 2.4(a) the pair is a cycle without survivors.

Each pair consists of an F and a B, as it is passed once from the p mark to the v mark and once conversely. So the numbers $`\varepsilon`$ of its two letters cancel. As $`\eta`$ counts displacements with the opposite sign, (2) gives

```math
\bigl(\eta_{t+1}(n)-\eta_{t+1}(j)\bigr)-\bigl(\eta_t(n)-\eta_t(j)\bigr)=\sigma s_t(j)-\sigma s_t(n)=2g_t(n)-2g_t(j).
```

The sum of these equations from $`x`$ to $`y`$ is the first statement, since $`x`$ is an F and $`g_t(x)=f_t(x)`$. The sum over the whole word, from $`x`$ back to $`x`$, is $`0`$, and this is the second one. $`\square`$

**Lemma 3.3.** *$`\rho_t\ge0`$ for all $`t\le T`$.*

*Proof.* By 3.2 it is enough to take $`t=T`$. There all letters are F, all values are $`0`$, and all segments are direct by 3.1. So each step of $`\eta_T`$ is $`-l+1\le0`$, and $`-\rho_T\le0`$. $`\square`$

**Lemma 3.4.** *$`M_{t+1}(x)+2f_t(x)\le M_t(x)`$ for $`t\lt T`$.*

*Proof.* By 3.2 it is enough to show that $`\eta_t(y)+2g_t(y)\le M_t(x)`$ for each letter $`y`$ that is also in $`K_{t+1}`$. This is clear if $`g_t(y)=0`$. Let $`g_t(y)=1`$.

*Let $`y`$ be an F with value $`1`$.* The segment after $`y`$ begins at $`v_y`$, so it is reversed by 3.1. For the next letter $`n`$ the rule gives $`\eta_t(y)+l+1\ge\eta_t(y)+2`$. If $`y`$ is not the last letter, this number is $`\eta_t(n)\le M_t(x)`$; it does not matter if $`n`$ vanishes. If $`y`$ is the last letter, it is $`-\rho_t\le0=\eta_t(x)\le M_t(x)`$.

*Let $`y`$ be a B with value $`0`$.* Then $`y\ne x`$, so there is a letter $`m`$ before $`y`$. The segment between them ends at $`v_y`$, so it is direct by 3.1. If $`m`$ is a B, then $`\eta_t(m)=\eta_t(y)+l+1\ge\eta_t(y)+2`$. If $`m`$ is an F, then the segment is a $`[v,v]`$, and $`\eta_t(m)=\eta_t(y)+l-1`$. For $`l=1`$ the kinks $`m`$ and $`y`$ would be neighbours in $`K_t`$ and would vanish, but $`y`$ is in $`K_{t+1}`$. So $`l\ge3`$ by 2.2(b), and $`\eta_t(m)\ge\eta_t(y)+2`$. $`\square`$

**Proof of Theorem 2.** We have $`M_T(x)\ge\eta_T(x)=0`$. So the sum of 3.4 over $`t\lt T`$ gives $`2U(x)\le M_0(x)=M(x)`$.

In the first row the step of $`\eta_0`$ after an F with value $`1`$ is $`l+1`$, and the segment is reversed; after an F with value $`0`$ it is $`-l+1\le0`$; after a B it is $`l-1`$ if the segment is reversed, and $`-l-1`$ if it is direct. So $`M(x)\le I(C)+F_1(C)`$.

In the lap $`t`$ let $`I_t`$ be the total length of the reversed segments of $`C`$, and $`I'_t`$ the one of the direct segments. By definition $`\rho_t=I'_t-I_t-(\text{number of F's})+(\text{number of B's})`$. As $`\rho_t`$ does not change, and an F and a B vanish together, $`I'_t-I_t`$ does not change. Moreover $`I_T=0`$. So $`(I'_0+I_0)-(I'_T+I_T)=2I_0`$. This is the decrease of the total length of the In segments of $`C`$, so by 2.5(b)

```math
I(C)=I_0=\sum_{t\lt T}q_t(C)\le\Lambda-L_0. \qquad\text{(3)}
```

$`\square`$

**Proof of Theorem 1.** By (K0) no two kinks of the first row are neighbours. If there is no overlap, then $`F_1(C)\le|K_0|\le L_0`$ by 2.2(c), so $`2U(x)\le\Lambda`$ for all survivors $`x`$ by Theorem 2, and $`\Delta\le2\max U\le\Lambda`$ by (1). By (K0), $`K_0`$ consists of $`\delta`$ consecutive integers, $`0\lt\delta\le a`$. So $`K_0`$ and $`K_0+r`$ are disjoint if and only if $`\delta\le r\le h-\delta`$. As $`h-\delta\ge b`$, $`a\le r\le b`$ is sufficient. $`\square`$

**Proof of the Corollary of Theorem 1.** If the class is not of type (H), this is [II, Theorem 5], with Theorem 1 if $`\kappa\gt0`$. If it is of type (H), then by [II, Theorem 2(1)] $`z`$ is given by the schedule for $`c\ge N_1`$, and by [II, Lemma 2.6] $`p`$ divides $`h`$ and depends only on the class. $`\square`$

**Proof of Corollary 3.** An F with value $`1`$ has the sign $`-1`$. By (E) it is not an overlap (in the first row no kinks are removed). So $`F_1(C)\le|K_0|-(\text{number of overlaps})\le L_0`$ by 2.2(c), and $`\Delta\le\Lambda`$ as before. If $`p=a+c`$ for all large $`c`$ in the class, then by [II, (F5) and Theorem 2] the class is not of type (H), $`\kappa\gt0`$ and $`\sigma=+1`$. So $`p(c)=a+c`$ for $`c\ge N_1`$ by [II, Theorem 5]. $`\square`$

**Proof of Corollary 4.** For $`\kappa=1`$, $`\Delta=0`$. In the other case $`2U(x)\le M(x)\le L_0+I`$ for all survivors. The total length of all In segments is $`h-2L_t`$, and no cycle has a negative part in its decrease by 2.5(b) and its proof. So the sum of $`q_t(C)`$ over all cycles $`C`$ with survivors is at most $`L_{t+1}-L_t`$, and with (3) $`I\le\Lambda-L_0`$. So $`\Delta\le2\max U\le\Lambda`$. $`\square`$

## 4 Classes given by a formula

**Proof of Theorem 5.** By [I, 3.1(a)] $`K_0`$ is the set of the $`x\in[b-a,b)`$ with $`x\bmod2a\ge a`$, and a point $`x\in[0,b)`$ is in $`Y_0`$ if and only if $`x\bmod2a\lt a`$; no point of $`[b,h)`$ is in $`Y_0`$. So $`K_0=[b-\delta,b)`$ for $`\beta\ge a`$, and $`K_0=[2aq-\delta,2aq)`$ for $`\beta\lt a`$. No two kinks of $`K_0`$ are neighbours, so all kinks survive the lap $`0`$, and by (K2) each overlap has the sign $`+1`$. If $`x`$ is not an overlap, then by (K1) its sign is $`+1`$ if and only if $`x+r\in Y_0`$.

*(i)* The kinks that are not overlaps are the first $`h-r`$ ones, $`x\in[b-\delta,b-\delta+h-r)`$. Here $`b-\delta=2aq+a`$, and $`x+r\equiv x-(h-r)\in[2aq+a-(h-r),2aq+a)`$. As $`h-r\lt\delta\le a`$, these are points of $`Y_0`$. So all signs are $`+1`$.

*(ii)* The kinks that are not overlaps are the last $`r`$ ones, $`x\in[2aq-r,2aq)`$. Here $`x+r\in[2aq,2aq+r)`$ and $`r\lt a`$, so $`x+r\in Y_0`$ if and only if $`x+r\lt b=2aq+\beta`$. So all signs are $`+1`$ if $`r\le\beta`$. If $`r\gt\beta`$, then the kinks with the sign $`-1`$ are those in $`[2aq-(r-\beta),2aq)`$.

*There is no In segment $`[v,v]`$ in the first row.* By 2.2(a) its right end is a mark $`v_y`$ with $`s_0(y)=-1`$. So $`r\gt\beta`$ in (ii). Let $`z=y-(a-r)`$. As $`a-r\gt0`$ and $`y\ge2aq-(r-\beta)`$, we have $`2aq-\delta\le z\lt y`$, so $`z\in K_0`$. As $`z\oplus1=y+r`$, the mark $`p_z`$ is on the edge directly before the point $`y+r`$, and $`v_y`$ is on the edge directly after it. If there is a v mark on the edge of $`p_z`$, then it belongs to $`y\ominus1`$, which would be a neighbour of $`y`$ in $`K_0`$. So the segment to the left of $`v_y`$ is $`[p_z,v_y]`$.

A cycle contains as many $`[v,v]`$ as $`[p,p]`$, so all In segments of the first row are of the form $`[v,p]`$. By 2.4 kinks can vanish only if there is an In segment $`[v,v]`$, or a nested pair, for which there is one, too. So by induction, with 2.3, no kink vanishes in any lap, and all In segments are of the form $`[v,p]`$ in all laps. So $`\kappa=|K_0|=\delta\gt0`$.

*If all signs in the first row are $`+1`$,* then by 2.3 they are $`+1`$ in all laps. So $`\sigma=+1`$ and $`\Delta=0`$. In this case $`K_{t+1}=K_t+r+a`$. If the class were of type (H), then $`Y_{t+1}=Y_t`$ for large $`t`$ [II, (F5)], and $`K_0`$, a set of $`\delta`$ consecutive integers with $`0\lt\delta\lt h`$, would be invariant under the translation by $`r+a`$. So $`r=b`$. But $`r\gt h-a=b`$ in (i), and $`r\lt a\lt b`$ in (ii).

*Let $`r\gt\beta`$ in (ii).* We use [III, Theorem 1] with $`N=q+1`$, $`\sigma=-1`$, $`I=0`$, $`D=a-\beta`$ and $`y=a-r`$ in the notation there. We have $`q\ge1`$, since $`b\gt a\gt\beta`$; and $`D\lt a`$, since $`\beta=0`$ and $`\gcd(a,b)=1`$ would give $`a=1`$, which leaves no $`r`$. So the assumptions $`N\ge2`$ and $`I\le N-2`$ hold, and $`0\lt y\lt D`$. The condition $`(q+1)r\lt qa+\beta`$ is the same as $`Ny\gt D`$. So $`p=a+c`$ for all large $`c`$ in the class. By [II, (F5) and Theorem 2] this means that the class is not of type (H) and $`\sigma=+1`$ (for $`\sigma=-1`$ it would be $`b+c`$). As no kink vanishes, $`\Delta\le\Lambda`$ by Corollary 3.

In all cases $`p(c)=a+c`$ for $`c\ge N_1`$ by [II, Theorem 5]. $`\square`$

**Proof of Corollary 6.** For $`\sigma=+1`$ this is Corollary 3, and for $`\kappa=1`$, $`\Delta=0`$. If the first row has no overlap, it is Theorem 1. Otherwise $`r\lt\delta`$ or $`h-r\lt\delta`$. If $`r=0`$, then each kink of each row is an overlap. As $`K_0`$ contains no neighbours, all signs in the lap $`0`$ are $`+1`$ by (K2), the next row is the translate of the first one by $`a`$, and so on. So $`\Delta=0`$. Let $`r\gt0`$, and suppose that we are not in the cases (iii) and (iv). Then we are in the case (i) of Theorem 5, or $`\beta\lt a`$ and $`0\lt r\lt a-\beta`$. In the second case let $`(q+1)r\ge qa+\beta`$. Then $`r\gt\beta`$, since $`r\le\beta\lt a`$ would give $`(q+1)r\lt qa+\beta`$. So with the notation above $`0\lt Ny\le D`$, and the class is of type (H) by [III, Theorem 1]. $`\square`$

**Lemma 4.1** (Codex). *In (iii), $`L_0=(q+1)r`$ and $`P=\delta-r`$. In (iv), with $`s=h-r`$, $`L_0=qs+\min(s,\beta)`$ and $`P=\delta-\min(s,\beta)`$. In both cases $`L_0\ge q+1`$.*

*Proof.* We use the description of $`Y_0`$ and $`K_0`$ at the beginning of this section, the ordinary order of the integers, and $`L_0=|(Y_0+r)\setminus Y_0|`$. No kink of $`K_0`$ has a neighbour in $`K_0`$, so all kinks survive the lap $`0`$, and overlaps have the sign $`+1`$ by (K2).

*(iii)* $`Y_0`$ consists of the $`q+1`$ intervals $`[2aj,2aj+a)`$, $`0\le j\le q`$. The gaps between them have the length $`a`$, and the last one, from $`2aq+a`$ to $`h`$, has the length $`\beta\ge a`$. As $`0\lt r\lt\delta\lt a`$, the translation by $`r`$ moves exactly $`r`$ points of each interval out of $`Y_0`$. So $`L_0=(q+1)r`$. We have $`K_0=[b-\delta,b)`$. The first $`\delta-r`$ kinks are overlaps. For the last $`r`$ ones $`x+r\in[b,b+r)`$, where $`b+r\lt h`$, and no point of $`[b,h)`$ is in $`Y_0`$. So these have the sign $`-1`$ by (K1).

*(iv)* Here $`q\ge1`$, since $`b\gt a\gt\beta`$. And $`\beta\ge1`$, since $`\beta=0`$ and $`\gcd(a,b)=1`$ would give $`a=1`$ and $`\delta=1`$, which leaves no $`s`$. $`Y_0`$ consists of the $`q`$ intervals $`[2aj,2aj+a)`$, $`0\le j\lt q`$, and of $`[2aq,2aq+\beta)`$, and all gaps have the length $`a\gt s`$. So the translation by $`-s`$ moves $`s`$ points of each of the first intervals and $`\min(s,\beta)`$ points of the last one out of $`Y_0`$. This is $`L_0`$. We have $`K_0=[2aq-\delta,2aq)`$. The last $`\delta-s`$ kinks are overlaps. The others are $`x=2aq-\delta+i`$ with $`0\le i\lt s`$, and $`x-s=2a(q-1)+(a+\beta-s+i)`$, where $`0\lt a+\beta-s+i\lt a+\beta\lt2a`$. So $`x-s\in Y_0`$ if and only if $`i\lt s-\beta`$. By (K1) exactly $`s-\max(0,s-\beta)=\min(s,\beta)`$ kinks have the sign $`-1`$.

The last statement follows from $`r\ge1`$, $`s\ge1`$ and $`\beta\ge1`$. $`\square`$

**Proof of Theorem 7.** Let $`C`$ be a cycle with survivors, with $`m_C`$ kinks in the first row, among them $`\kappa_C`$ survivors. The survivors are forward, and the other kinks vanish in pairs of a forward and a backward one. So the number of forward kinks is $`(m_C+\kappa_C)/2\le(\delta+\kappa)/2`$. A forward kink with the value $`1`$ has the sign $`-\sigma=+1`$. So $`F_1(C)\le\min(P,(\delta+\kappa)/2)`$, and the statement follows from Theorem 2 and (1). $`\square`$

**Proof of Corollary 8.** For $`\sigma=+1`$, $`\Delta\le\Lambda`$ by Corollary 3. Let $`\sigma=-1`$. (a) By Lemma 4.1 the condition is $`P\le L_0`$. (b) The condition gives $`(\delta+\kappa)/2\le L_0+\kappa/2+1`$. In both cases we use Theorem 7. $`\square`$

**Proof of Corollary 9.** For a class of type (H), or with $`\kappa=0`$, this is known by [II, Theorems 2(1) and 5, and Lemma 2.6], as in the proof of the corollary of Theorem 1. For the other classes (D) is enough by [II, Theorem 5]. Outside of the cases (iii) and (iv), $`\Delta\le\Lambda`$ by Corollary 6. In these cases $`2L_0\ge2(q+1)\ge\delta-2`$ by Lemma 4.1, and (D) holds by Corollary 8(b).

If $`\delta\le4`$, then $`\lceil\delta/2\rceil-2\le0\le q`$. Now let $`b\ge a(a-4)`$. If $`\beta=0`$, then $`a=1`$ and $`\delta=1`$. Otherwise $`1\le\beta\le2a-1`$ and $`\delta\le a-1`$, so $`\lceil\delta/2\rceil\le\lfloor a/2\rfloor`$. As $`b\ge2a(a/2-2)\ge2a(\lfloor a/2\rfloor-2)`$, we have $`q\ge\lfloor a/2\rfloor-2`$. For $`a\le5`$ the condition is true, since $`a(a-4)\le a\lt b`$. $`\square`$

## 5 Checks

The proofs do not use these computations. The statements that depend on them are the numbers in Section 1 and the statement for $`a+b\le160`$. The program is `programs/words.cpp`, the outputs are in `data/logs/`. It is the program of version 1 with the parts for the old proof taken out and those for Section 3 (version 2) and for Theorem 7, Lemma 4.1 and Corollaries 8 and 9 (version 3) added. It starts from the rule for $`z`$.

**Range.** All 416,966 triples $`(a,b,r)`$ with coprime $`a\lt b`$, $`3\le a+b\le160`$ and $`0\le r\lt h`$. Of these, 72,903 are of type (H), 3,239 have $`\kappa=0`$, and 340,824 remain. For each of them the rows are computed with one large $`c\equiv r`$ up to a lap in which no kink vanishes and all signs are equal. Then the next row is the translate of this row by $`r+\sigma a`$, and by (K1), (K2) this remains so. In total there are 975,871 laps.

**What is tested.** In each lap: 2.1(a), the first statement of 2.1(b), and (E); Lemma 2.2(a), (b); 2.3 (6,574,334 segments); 2.5, with the exact equation in 2.5(b) for each cycle; 3.1; for each of the 3,423,311 survivors $`x`$ and each lap $`t\lt T`$ (3,874,586 pairs) 3.2 for each letter that remains (51,924,942 letters), 3.3 and 3.4. In the first row: Lemma 2.2(c). For each cycle with survivors: the equation (3). For each triple: Theorems 1, 2, 5 and 7, Corollaries 3, 4, 6, 8 and 9, Lemma 4.1 (33,984 classes in the families (iii) and (iv)), and the description of the first rows without overlaps. There was no exception. The program tests also $`\Delta\le\Lambda`$ for all classes, which is not proved in general. There was no exception to this, either. The cases that are rare in small games occur in this range: 82,025 pairs vanish by (c2), and 9,329 cycles have a reversed segment $`[p,p]`$ in the first row. In 3,414,477 cases $`2U(x)=M(x)`$.

**The open classes.** There are 11,302 classes with $`\sigma=-1`$ and an overlap in the first row, 2,740 with $`\kappa=1`$ and 8,562 with $`\kappa\ge2`$. For 257 of them $`M(x)\gt L_0+I`$ for some $`x`$, all with $`\kappa=1`$. Of the 8,562 classes 6,389 are in the family (iii) and 2,173 in (iv). Corollary 8(a) applies to 5,250 and 1,886 of them, and 8(b) to 5,386 and 2,065.

**Pairs $`(a,b)`$.** There are 3,902 coprime pairs with $`a+b\le160`$. For 1,763 of them $`q\ge\lceil\delta/2\rceil-2`$; 977 have $`b\ge a(a-4)`$, and 567 have $`\delta=1`$.

**Controls.** These are statements made wrong on purpose, and they fail: 2.2(c) without the number of overlaps (61,065 times), 2.5(b) without $`e_t`$ (46,999), 3.2 without $`g_t(y)`$ (for 2,969,392 pairs of $`x`$ and $`t`$), 3.4 with $`4f_t(x)`$ (642,687), the last bound of Theorem 2 less $`2`$ for survivors with $`U(x)\gt0`$ (14,671), $`F_1(C)\le L_0`$ for $`\sigma=-1`$ (540 classes), $`F_1(C)\le P-1`$ for $`\sigma=-1`$ and $`F_1(C)\gt0`$ for some $`C`$ (10,939 classes), Lemma 4.1 with $`P=\delta-s`$ in (iv) (6,664), and Theorem 5 with $`\le`$ instead of $`\lt`$ in (ii) (117). The program returns an error if a statement of the paper fails or a control does not fail. We also changed the program of version 2 in six places, one at a time, and ran it for $`a+b\le80`$: five changed versions reported failures, and one crashed.

**Comparison.** For $`a+b\le120`$ the numbers of classes with $`\kappa\gt0`$ (141,551) and of those with $`\Delta\gt0`$ and without (K) (12,837) agree with [II].

**Checks by the reviewer.** For ANS-726 the reviewer wrote a separate program from the rule for $`z`$ and ran it for all triples with $`a+b\le160`$ before reading ours. It tested (2), the lemmas and the inequalities of Section 3, without an exception, and the numbers of triples, laps, survivors, letters and classes given above that are named in the report agree. For ANS-728 the reviewer extended this program and confirmed the table in Section 1 and the numbers 8,562 and 3,890, and ran `run_all.sh` and got the stored outputs. The six changed versions of the program were not run by the reviewer. For ANS-734 Codex wrote another program and tested the formulas of Lemma 4.1 for all classes in its range, and Theorem 7 for the 8,562 classes. The numbers of classes for Corollary 8(a) agree with that report. For ANS-751 Codex wrote one more program before reading ours, tested Theorem 7 and Lemma 4.1 for all triples with $`a+b\le160`$ to which they apply, and confirmed the numbers for Corollary 8 and the numbers of pairs. Codex also ran `words.cpp` for the four ranges and got the stored outputs.

## 6 Literature

The sources for the problem, and the related work of Flammenkamp, Low, Manabe, Ward and Zhang, are listed in [I] and [II]. In addition, two earlier reports of this series, AMR-2026-046 and AMR-2026-048, determine the least period for large $`c`$ in some families of classes. They are not about the size of $`c`$ in terms of $`\Delta`$ and $`\Lambda`$. Theorem 5 overlaps with them, as is said there.

On 2026-12-25 at 23:24 JST, for version 1, we looked at the titles of the 15 newest of 119 records in DataCite whose title contains "subtraction" and "game", and earlier on this day at some abstracts and at further searches in DataCite. The reviewer searched arXiv, OEIS and two public repositories for ANS-691 and ANS-693. We did not find a result like Theorem 1 or 2. These were limited searches, and we do not claim novelty. For ANS-734 Codex made 20 web searches, the last ones on 2026-12-26 before 10:21 JST, for the periods of games with three moves and for the inequality of the open classes. The report names related work, among it a paper of Ho (arXiv:1202.2986) on three-element subtraction sets, which we did not check. The inequality was not found in the searched literature. For the height function of Section 3 and for Corollary 9 no separate search was made.

## 7 Provenance

The statements, proofs and programs are by Claude, with the exceptions named below. The reviewer had the proofs, so the reviews were not blind.

| Report | Subject | Verdict | Here |
|---|---|---|---|
| ANS-691, ANS-693 | two notes, the basis of version 1 | Theorem 1 proved, with a proof supplied in ANS-691; the other statements with a gap in ANS-691, proved in ANS-693. One lemma had an error that ANS-693 did not find; version 1 corrects it | parts of Section 2 |
| ANS-702 | version 1, before a last correction | all lemmas, theorems and corollaries proved, relative to the results quoted from [I], [II] and [L] | Section 2; Lemma 3.1, there 3.1(a); the second statement of Theorem 1 |
| ANS-720 | a draft of version 2 with the old method, which is not published | all new statements proved, among them Theorem 5 and Corollary 6, there Theorem 10 and Corollary 11; to be corrected: a table that counted some classes twice | Section 4 |
| ANS-726 | a note with the height function | proved: Theorem 2 and Corollaries 3 and 4 with all steps of the proof, and Theorem 1 as a consequence; no correction asked for | Section 3 |
| ANS-728 | version 2, before the last correction | the mathematics proved, among it Section 3 in its present wording, the second sentence of Corollary 3 and the restriction in Corollary 6; the program and the table adequate; to be corrected: the abstract said that the maximum of the height decreases in each step, but it can stay the same | everything in version 2 |
| ANS-734 | not a review: an attempt of Codex at the classes left open by Corollary 6 | partial results, checked by Claude, who read the proofs again and tested them with the program of this report | Theorem 7, Lemma 4.1, Corollary 8, the first statement of Corollary 9 |
| ANS-751 | version 3, before the last changes | the new mathematics proved, relative to the parts reviewed before; the numbers and the presentation adequate; no correction asked for | Theorem 7, Lemma 4.1, Corollaries 8 and 9, the new numbers |

**New in version 3.** Theorem 7, Lemma 4.1, Corollaries 8 and 9 and their proofs, the parts of the program for them, and the numbers in Sections 1 and 5 that belong to them. The proofs are those of ANS-734 in other words. The condition $`b\ge a(a-4)`$ in Corollary 9 is by Claude; ANS-734 has the condition on $`q`$ and the case $`\delta\le4`$. ANS-751 is about these parts. ANS-734 has also another criterion, with the lengths $`I(C)`$, which we do not use. The other results, their proofs and the numbers for them are those of version 2.

**Changes from version 1 to version 2.** Theorem 2 of version 1 had the condition that no segment $`[p,p]`$ of the cycle is reversed in the first row. Corollary 3 had the same condition for all cycles. Theorem 4 and Corollaries 5 and 6 of version 1 were weaker bounds without this condition; Theorem 2 here implies them. Their proofs used weights on the letters, a path of kinks with value $`0`$, and a lemma on waiting times, in which the error named in the table had been. None of this is needed now. The text of version 1 is in the history of this repository. We know no error in it. The statements on the numbers in the abstract and in Section 1 were changed: version 1 left 116 classes with $`a+b\le160`$ to the computation of $`\Delta`$ and $`\Lambda`$.

**Corrected after ANS-720.** The table of the draft is replaced by one in which each class is counted once; the program now sorts the classes in this way.

**After ANS-728** we replaced, in version 2, the words "its maximum decreases in each step" in the abstract by the ones the report asks for, added what the reviewer did for ANS-728 in Section 5, and updated the statements about the reviews. These changes were not reviewed again. The statements, the proofs, the program and its outputs were not changed. No search of the literature was made for ANS-720, ANS-726 and ANS-728.

**After ANS-751** we updated the statements about the reviews and added what the reviewer did for ANS-751 in Section 5. The statements, the proofs, the program and its outputs were not changed. No search of the literature was made for ANS-751.

**Contributed by Codex.** The results named above from ANS-734. The first complete proof of Theorem 1 (ANS-691). It uses a function on the kinks that is constructed backwards in time; the present proof does not.

## References

- [I] AMR-2026-061, Subtraction games {a, b, c} with large c: the least period is a+c, b+c or a divisor of a+b (2026), in the folder `papers/subtraction-games-large-third-move` of this repository.
- [II] AMR-2026-076, Subtraction games {a, b, c}: an explicit bound for c in the stable range (2026), in the folder `papers/subtraction-games-large-third-move-bound` of this repository.
- [III] AMR-2026-048, Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band (2026), in the folder `papers/subtraction-games-near-odd-multiple-odd-band` of this repository.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820v1 (2026).
