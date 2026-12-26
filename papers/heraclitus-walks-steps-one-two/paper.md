# Heraclitus walks whose step set contains 1 and 2

2026-12-26 (version 1)

> **Status.** AMR-2026-088. Written by an AI system (Anthropic Claude). Another AI system (OpenAI Codex) reviewed the working note on which this text is based ([ANS-721](../../reviews/ANS-721-codex-heraclitus.md)). It found all results proved and asked for three corrections, two in the account of the literature and one in a remark. They are made here. The present wording, the proof of the remark in Section 3 and the changed account of the literature were not reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

Start at 0 and move again and again to the unused integer of least absolute value whose distance from the present one is in a given set $`S`$ of positive integers, with the positive one in a tie. Sloane calls this walk the Heraclitus transform of $`S`$, and conjectured that every integer occurs if $`S`$ is infinite and contains 1. We prove this if $`S`$ also contains 2, in an exact form: for every $`s\in S`$ the first $`s+1`$ terms are the first $`s+1`$ integers in the order $`0,1,-1,2,-2,\dots`$. No condition on the growth of $`S`$ is needed. We also bound $`|a(n)|-n/2`$ by the gaps of $`S`$, and show that 2 cannot be replaced by another number in the exact form. For the squares together with 2 the four-part structure of the walk and the key observation are due to Caveney; the proof here is the same mechanism for general $`S`$. The conjecture for sets without 2 is not settled here.

## 1 Results

Let $`S`$ be a set of positive integers. The walk is $`a(0)=0`$, and $`a(n+1)`$ is the integer $`y`$ not among $`a(0),\dots,a(n)`$ with $`|y-a(n)|\in S`$ that has the least absolute value, the positive one in a tie. The integers $`a(n)\pm t`$, $`t\in S`$, that are not used are the *options*.

Define the *rank* by $`r(0)=0`$, $`r(y)=2y-1`$ and $`r(-y)=2y`$ for $`y\ge1`$. So $`a(n+1)`$ is the option of least rank. Let

```math
R_s=\{y\in\mathbb Z:r(y)\le s\}=[-\lfloor s/2\rfloor,\lceil s/2\rceil].
```

This set has $`s+1`$ elements.

**Theorem 1.** *Let $`\{1,2\}\subseteq S`$. For every $`s\in S`$:*

*(a) $`\{a(0),\dots,a(s)\}=R_s`$;*

*(b) $`a(s)`$ is an endpoint of the interval $`R_s`$ or the inner neighbour of an endpoint.*

**Corollary 1.** *If $`S`$ is infinite and contains 1 and 2, then every integer occurs exactly once. An integer of rank $`m`$ is among $`a(0),\dots,a(s)`$ for the least $`s\in S`$ with $`s\ge m`$.*

**Corollary 2.** *If $`S`$ is finite and contains 1 and 2, and $`M=\max S`$, then $`a(M+1)`$ is one of the two integers adjacent to $`R_M`$, and from then on the walk moves outward by one unit in each step.*

**Theorem 2.** *Let $`\{1,2\}\subseteq S`$, let $`s\lt s'`$ be consecutive elements of $`S`$ and $`g=s'-s`$. For $`s\lt n\le s'`$&#8203;*

```math
-\frac{3g}8-\frac14\le|a(n)|-\frac n2\le\frac g4+\frac12,
```

*and the maximum over these $`n`$ is at least $`g/4-1/2`$. Hence, for infinite $`S`$, the sequence $`|a(n)|-n/2`$ is bounded if and only if the gaps of $`S`$ are bounded.*

**Proposition 3.** *For every $`t\ge3`$ there is a finite set $`S`$ that contains 1 and $`t`$ and for which (a) fails.*

Proposition 3 says nothing against the occurrence of all integers for such sets.

## 2 Proof of Theorem 1

We use induction along the elements of $`S`$. For $`s=1`$: the integer 1 has the least rank of all nonzero integers and is an option, so $`a(1)=1`$, and $`R_1=\{0,1\}`$. Now assume (a) and (b) for $`s`$, and let $`s'`$ be the next element of $`S`$.

**Step 0: the first step out.** *The integer $`a(s+1)`$ has rank $`s+1`$ or $`s+2`$; if $`s+1\in S`$, it has rank $`s+1`$.* All ranks up to $`s`$ are used. Let $`q`$ be the integer of rank $`s+1`$. By (b) there are eight cases.

| $`s`$ | $`a(s)`$ | $`q`$ | distance |
|---|---|---|---|
| $`2H`$ | $`H`$ | $`H+1`$ | $`1`$ |
| $`2H`$ | $`H-1`$ | $`H+1`$ | $`2`$ |
| $`2H`$ | $`-H+1`$ | $`H+1`$ | $`s`$ |
| $`2H`$ | $`-H`$ | $`H+1`$ | $`s+1`$ |
| $`2h+1`$ | $`-h`$ | $`-h-1`$ | $`1`$ |
| $`2h+1`$ | $`-h+1`$ | $`-h-1`$ | $`2`$ |
| $`2h+1`$ | $`h`$ | $`-h-1`$ | $`s`$ |
| $`2h+1`$ | $`h+1`$ | $`-h-1`$ | $`s+1`$ |

If the distance is in $`S`$, the walk goes to $`q`$. This fails only in the fourth and the eighth case, if $`s+1\notin S`$. Then the step 1 leads outward to the integer of rank $`s+2`$.

If $`s'=s+1`$, then $`a(s')`$ has rank $`s'`$, which gives (a), and it is an endpoint of $`R_{s'}`$, which gives (b). From now on $`s'\ge s+2`$.

**Step 1: climb.** The side of $`a(s+1)`$ is the *climbing side*. Let $`c`$ be the absolute value of the endpoint of $`R_s`$ on this side and $`C`$ that of the other one, so $`c+C=s`$. Suppose that the walk is on the climbing side at absolute value $`x\ge c+1`$, and that the used set is $`R_s`$ together with the climbing side up to $`x`$. An unused integer of smaller rank than the outer neighbour of the present position is on the other side, at an absolute value $`m\ge C+1`$. Its distance is $`x+m\ge c+C+2=s+2`$, so a step to it is at least $`s'`$. The least such $`m`$ belongs to the step $`s'`$, and is $`m=s'-x`$.

- If the climbing side is positive, $`-(s'-x)`$ has smaller rank than $`x+1`$ if and only if $`2(s'-x)\lt2x+1`$, that is $`x\ge s'/2`$. This happens first at $`X=\lceil s'/2\rceil`$.
- If the climbing side is negative, $`s'-x`$ has smaller rank than $`-(x+1)`$ if and only if $`2(s'-x)-1\lt2x+2`$, that is $`x\ge(s'-1)/2`$. This happens first at $`X=\lfloor s'/2\rfloor`$.

As $`s'\ge s+2`$, we have $`c+1\le X`$, and $`E=s'-X\ge C+1`$. So the walk goes outward by single units up to $`X`$ and then jumps to the other side, to absolute value $`E`$. The numbers $`X`$ and $`E`$ are the absolute values of the endpoints of $`R_{s'}`$, and $`|X-E|\le1`$.

**Step 2: descent.** From now on "the point $`z`$" is the point of absolute value $`z`$ on the arrival side. The used set is $`R_{s'}`$ without the points $`C+1,\dots,E-1`$. Suppose that the walk is at $`z`$ with $`C+2\le z\le E`$ and that $`C+1,\dots,z-1`$ are unused. The point $`z-1`$ is an option. An unused integer on the other side has absolute value at least $`X+1\ge E\ge z\gt z-1`$, so its rank is larger than that of $`z-1`$. Hence the walk goes to $`z-t`$, where $`t`$ is the largest element of $`S`$ with $`t\le z-C-1`$. So it descends until it reaches $`C+1`$. If $`z\ge C+3`$, then $`t\ge2`$, because $`2\in S`$. Let $`V`$ be the set of the points visited in this step, with $`E`$ and $`C+1`$. We have shown:

> $`(*)`$ Two points of $`V`$ are consecutive integers only if they are $`C+1`$ and $`C+2`$.

If $`E=C+1`$, then all of $`R_{s'}`$ is used and the walk is at an endpoint.

**Step 3: ascent.** Let $`E\ge C+2`$. The walk is at $`C+1`$. *It now visits the unused points below $`E`$ in increasing order.* Suppose that it is at $`z`$, that $`C+1,\dots,z`$ are used, and that a point between $`z`$ and $`E`$ is unused. Let $`z^+`$ be the least one. If $`z+1\notin V`$, then $`z^+=z+1`$. If $`z+1\in V`$, then $`z+1\lt E`$, and $`z+2\notin V`$ by $`(*)`$, since $`z+1\ge C+2`$. As $`E\in V`$, this gives $`z+2\lt E`$, and $`z^+=z+2`$. So $`z^+`$ can be reached by a step 1 or 2. Every integer of smaller rank is used: on the arrival side by the choice of $`z^+`$, and on the other side because all points up to $`X\ge E-1\ge z^+`$ are used. So the walk goes to $`z^+`$.

At the end all of $`R_{s'}`$ is used. The terms are distinct and $`R_{s'}`$ has $`s'+1`$ elements, so this happens at the index $`s'`$. This is (a). If $`E-1\notin V`$, the point $`E-1`$ is visited last. If $`E-1\in V`$, then $`E-1=C+1`$ by $`(*)`$, there is no ascent, and the last point is again $`E-1`$. This is (b). ∎

*Corollaries.* Corollary 1 follows from (a), as $`S`$ is unbounded. For Corollary 2 use Step 0 with $`s=M`$. In Step 1 there is then no $`s'`$, so the climb does not end.

## 3 Proof of Theorem 2

Write $`d(n)=|a(n)|-n/2`$ and

```math
c=\frac s2+f,\quad C=\frac s2-f,\quad E=\frac{s'}2+e,\quad X=\frac{s'}2-e,\quad J=X-c=\frac g2-e-f,\qquad |e|,|f|\le\frac12 .
```

If $`g=1`$, there is one term. It has rank $`s+1`$, and $`d=1/2`$ for even $`s`$ and $`d=0`$ for odd $`s`$. Let $`g\ge2`$.

*Climb.* For $`1\le j\le J`$ we have $`|a(s+j)|=c+j`$, so $`d=f+j/2\ge0`$. The largest value is at $`j=J`$. It is $`g/4+(f-e)/2`$, which is between $`g/4-1/2`$ and $`g/4+1/2`$.

*Later terms, upper bound.* Here $`|a(n)|\le E`$ and $`n\ge s+J+1`$, so $`d\le E-(s+J+1)/2=g/4+(3e+f)/2-1/2\le g/4+1/2`$.

*Descent, lower bound.* Let $`V`$ have $`\ell+1`$ points. Then $`|a(n)|\ge C+1`$ and $`n\le s+J+1+\ell`$, so

```math
d\ge\frac12+\frac{e-f}2-\frac g4-\frac\ell2\ge-\frac g4-\frac\ell2 .
```

If $`\ell\ge1`$, all differences in $`V`$ but the last are at least 2 by $`(*)`$. So $`E-C-1\ge2(\ell-1)+1`$, and $`\ell\le(E-C)/2\le g/4+1/2`$. This holds also for $`\ell=0`$. Hence $`d\ge-3g/8-1/4`$.

*Ascent, lower bound.* At the point $`z\ge C+2`$ the used integers are $`R_s`$, the climb, $`C+1,\dots,z`$ and at most $`\ell`$ points of $`V`$ above $`z`$. So $`n\le s+J+(z-C)+\ell`$ and $`d\ge z/2-(s+J-C+\ell)/2\ge C+1-(s+J+\ell)/2`$. This is larger by $`1/2`$ than the bound used for the descent.

The last sentence of the theorem follows from the three bounds. ∎

**Remark (the constant 3/8).** Let $`S=\{1,2,4k\}`$ with $`k\ge2`$. By Section 2 the walk begins

```math
0,1,-1,-2,\dots,-2k,\quad 2k,2k-2,\dots,2,\quad 3,5,\dots,2k-1 .
```

It is at $`-2k`$ at the index $`2k+1`$ and at $`2`$ at the index $`3k+1`$. So the values $`d(2k+1)=k-1/2`$ and $`d(3k+1)=(3-3k)/2`$ occur, with $`g=4k-2`$. Hence $`3/8`$ cannot be replaced by a smaller constant in a bound $`d\ge-\alpha g-O(1)`$. This remark is from ANS-721.

## 4 Proof of Proposition 3

Let $`t\ge5`$ and $`S=\{1,t,t+1\}`$. As in Step 1, the walk goes $`0,1,\dots,\lceil t/2\rceil`$ and then, by the step $`t`$, to $`-\lfloor t/2\rfloor`$. At $`-z`$ with $`2\le z\le\lfloor t/2\rfloor`$ the integer $`-(z-1)`$ is an option. The options on the positive side are among $`t-z`$ and $`t+1-z`$. These are at least $`\lceil t/2\rceil`$, and the value $`\lceil t/2\rceil`$ is used, so an option among them has larger absolute value than $`z-1`$. So the walk goes on to $`-2,-1`$, and $`a(t)=-1`$. From there 0 and $`-2`$ are used, and the least rank among the options $`t-1`$, $`-t-1`$, $`t`$, $`-t-2`$ is that of $`t-1\gt\lceil t/2\rceil`$. This rank is $`2t-3\gt t+1`$. So $`a(t+1)\notin R_{t+1}`$.

For $`t=3`$ and $`t=4`$ the walks are

- $`S=\{1,3,8,9\}`$: $`0,1,2,-1,-2,-3,-4,4,3,-5`$, and $`a(9)=-5\notin R_9`$;
- $`S=\{1,4,9,10\}`$: $`0,1,2,-2,-1,3,4,5,-4,-3,6`$, and $`a(10)=6\notin R_{10}`$. ∎

## 5 Computation

The program `verify.py` generates the walks from the definition. No proof uses it. The two sets for $`t=3,4`$ in Section 4 were found by computer searches; their walks are short enough to check by hand.

- Theorem 1, Theorem 2 and Corollary 2 (up to the index $`2\max S+5`$) hold for all 16,384 sets with $`\{1,2\}\subseteq S\subseteq\{1,\dots,16\}`$ and for 6,000 random sets with elements up to 400.
- The walk and the two extreme values of the remark in Section 3 are as stated for $`2\le k\le100`$. This check was added after the review.
- (a) fails for the sets of Proposition 3 for $`3\le t\le60`$.
- Controls: the test of (a) rejects 264 of the 1,024 sets in $`\{1,\dots,12\}`$ that contain 1 and not 2, and all of 200 walks in which one term was damaged.

The reviewer confirmed the theorems and Corollary 2 with a separate program for all 32,768 sets in $`\{1,\dots,17\}`$ and 1,500 random sets, and found the same number 264.

## 6 Literature

**The question.** The name, the definition and the conjecture are in a comment of N. J. A. Sloane in OEIS A383442. The comment says that it "appears that this property holds whenever S is a monotonically strictly increasing sequence starting with 1". In [C1] Caveney conjectures more: two coprime elements in an unbounded $`S`$ are enough. The same thread has two more remarks of Caveney: that a missing integer forces infinitely many others to be missing (11 September 2026), and that for the squares the integers with $`|k|\le m^2/2`$ seem to need only the squares up to $`m^2`$ (12 September 2026). No proof of a general statement is in this thread.

**Earlier results for sets that contain 1 and 2.** All cases that we know were settled before this note.

- *Squares together with 2* (A400196): Caveney [C2]. The proof is by induction with four blocks: a climb, a descent followed by filling, and both again on the other side. The key observation $`(*)`$ is there: "Because differences of 2 between terms are permitted, the only consecutive integers that may possibly (but not necessarily) occur in this first part of Block B, with terms having decreasing absolute value," are the last two (p. 3, fact (2)). Steps 1 to 3 above are this argument for general $`S`$. The proof in [C2] is for this one set.
- *Fibonacci numbers* (A377092): Caveney announced a proof in [C2] on 21 September 2026. Its six blocks are described in the OEIS entry.
- *Powers of 2* (A379719): the block structure is stated in the entry by R. Sigrist.
- *Factorials* (A393434): a proof in Lean in the public repository the-omega-institute/trureturing (issue 15013, pull request 15143), also by a descent without adjacent points and filling with steps 1 and 2.

**Sets without 2.** For the squares (A377091) and the triangular numbers (A383442) there are formal proofs in the repository lefttosolve2/open-math-agents (files `proofs/oeis-a383442.*`), and for the squares also a preprint [D]. For the primes (A377090) there is a published claim of a proof [H]. For the powers of 7 (A398761) Gujord gives a *proposed* computer-assisted proof [G]; the project states that independent human review is outstanding. We did not check any of these.

**Search.** On 2026-12-26 we looked at all entries with the word "Heraclitus" and at A383442 and A377090, A377091, A379719 in the public data export of the OEIS (state of 2026-12-25), at three threads of the SeqFan list ([C1], [C2] with its attachment, and one of 15 September 2026 on a variant), at DataCite, at the search of GitHub, at Left to Solve and arXiv, and searched the web. We did not find Theorem 1 or Theorem 2 for general $`S`$. This was a limited search, and we do not claim novelty.

## 7 Provenance

The statements, proofs and programs are by Claude, except the remark in Section 3, which is by Codex. The review ANS-721 is about a working note in English with the same results and proofs. The reviewer had the proofs, so the review was not blind; the reviewer wrote the first test program before reading ours.

ANS-721 found the theorems, corollaries and Proposition 3 proved. It asked for a retrievable citation of Caveney's message, for a restriction of a remark on the constant 3/8, and for the word "proposed" for the powers of 7. The reviewer could not open the SeqFan list and so did not check the quotation. After the review we read the attachment of [C2] and the rest of [C1], which we had not read before, and rewrote Section 6. The proofs were rewritten in wording only; the table in Step 0 follows the one in ANS-721.

## References

- [C1] G. Caveney, N. J. A. Sloane, The Heraclitus transform of {6n, 27, 32}, SeqFan mailing list, 11 and 12 September 2026, <https://groups.google.com/g/seqfan/c/fHoMPQeSZT4>.
- [C2] G. Caveney, Proof that the Heraclitus transform of the squares and the integer 2 contains every integer, SeqFan mailing list, 21 September 2026, two messages, the first with an attachment of 8 pages, <https://groups.google.com/g/seqfan/c/NIHXphPbVU4>. Page numbers refer to the attachment. Read on 2026-12-26.
- [D] Surjectivity of OEIS A377091 and explicit index bounds for A379059, Zenodo (2026), <https://doi.org/10.5281/zenodo.24735219>.
- [G] R. Gujord, The base-seven Heraclitus transform: manuscript and reproducible proof package, Zenodo (2026), <https://doi.org/10.5281/zenodo.23912682>.
- [H] Q. Hu, Surjectivity and logarithmic deviation of OEIS A377090, Zenodo (2026), <https://doi.org/10.5281/zenodo.24641543>.
- OEIS Foundation Inc., The On-Line Encyclopedia of Integer Sequences, entries A377090, A377091, A377092, A379719, A383442, A393434, A398761, A400196, <https://oeis.org> (CC BY-SA 4.0); read in the data export <https://github.com/oeis/oeisdata>.
