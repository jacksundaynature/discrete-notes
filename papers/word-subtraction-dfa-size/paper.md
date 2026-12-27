# Worst-case DFA size for finite word subtraction games

2026-12-27 (version 1)

> **Status.** AMR-2026-261, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written. Sparse minimization, dense prefix tests and controls, supplementary. A separate session of OpenAI Codex ([ANS-1476](../../reviews/ANS-1476-codex-review-AMR-2026-261.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found an omitted failure event and a reversed bit in the two proofs. A further separate OpenAI Codex session verified both repairs. Another separate OpenAI Codex session checked the added period argument and the two budget bounds assuming the cited period theorem. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The period construction in Subtraction Games Can Count and Compute and the sparse example in public issue 30286 already rule out polynomial bounds. Section 1 cites both and the independent solution.

## Abstract

For each fixed alphabet of size $`q`$ at least two, the worst-case number of states needed to recognize winning positions is $`\Theta((2q)^n)`$, where $`n`$ is the maximum length of a subtraction word. Even sets consisting entirely of length-$`n`$ words attain this order. Thus the general construction in Theorem 2.9 of *Word Subtraction Games* is optimal up to a constant factor for fixed $`q`$. We also calculate the exact minimum $`(n+1)2^{n-1}`$ for a binary example with $`n+1`$ moves. A public construction for this same sparse set already gives negative answers to both polynomial questions. Our focus is the quantitative question of how far the upper bound can be improved.

## 1. Question and results

In [*Word Subtraction Games*, v2](https://arxiv.org/pdf/2611.09157v2#page=21), Section 2.4, Problem 2.1, pp. 21–22, Yusuke Inoue and Hiroki Inazu ask “How much can this bound be improved?” They ask in particular for polynomial bounds uniform in the subtraction set, in terms of maximum length and, separately, total length.

We follow Section 1.2, Proposition 1.2, Definition 1.5 and Definition 2.1. Fix a finite nonempty alphabet $`\Sigma`$ of size $`q`$. Take a nonempty finite set $`S\subseteq\Sigma^+`$ of nonempty words, and put $`n=\max_{s\in S}|s|`$ and $`M=\sum_{s\in S}|s|`$. For a word $`u`$ and nonempty $`s`$, a move from $`us`$ to $`u`$ is legal exactly when $`s\in S`$. In normal play, a terminal word loses. Write $`B(v)=1`$ for a winning position ($`N`$) and $`B(v)=0`$ for a losing one ($`P`$). Thus $`B(v)=1`$ exactly when some move leaves a losing word. A DFA has a total transition function and accepts by its final state after reading left to right, including the empty input.

Let $`d(S)`$ be the minimum number of states of a DFA for $`L_N(S)=\{v:B(v)=1\}`$ and $`D_q(n)`$ the maximum of $`d(S)`$ at maximum length exactly $`n`$.

**Theorem 1 (proved).** For $`q\ge2`$ and $`n\ge4`$,
```math
(2q)^{n-3}\le D_q(n)\le 2\sum_{i=0}^{n-1}(2q)^i
=\frac{2((2q)^n-1)}{2q-1}.
```
In particular $`4^n/64\le D_2(n)\le 2(4^n-1)/3`$.

**Theorem 2 (proved).** For $`n\ge2`$, let $`S_n`$ consist of the binary words of length $`n`$ with at most one occurrence of $`1`$. Then $`d(S_n)=(n+1)2^{n-1}`$.

**Prior work.** The two polynomial bounds already fail over a unary alphabet. Theorem 1 of [*Subtraction Games Can Count and Compute*](https://github.com/karthiksrikumar/Exponential-Periods-in-Finite-Subtraction-Games/blob/24821cfb5154172740e28345bb59d6902ac5c338/paper/paper.tex) (September 2026) gives 26 positive moves with maximum $`260k-16`$ and least eventual win/loss period $`260k\,2^k`$ for $`k\ge2`$. Replace each move $`s`$ by $`0^s`$. The outcome at $`0^h`$ is the heap outcome at $`h`$, by induction on $`h`$. A $`d`$-state DFA repeats a state among the first $`d+1`$ prefixes of $`0^\infty`$, so its outcomes have an eventual period at most $`d`$. Since the total length is at most $`26(260k-16)`$, this also gives an exponential lower bound in total length. Restricting inputs to $`0^*`$ gives the same lower bound over every larger alphabet. See also [Liang, Theorem 1](https://zenodo.org/records/24786705/files/exponential-periods.pdf#page=6), [He’s archived description of a binary construction](https://api.datacite.org/dois/10.5281/zenodo.25026943), and the [December 2026 independent solution and prior-work review](https://github.com/12fn/open-math-progress/tree/main/research/word-subtraction-dfa-size).

[Public issue 30286](https://github.com/the-omega-institute/trureturing/issues/30286), opened 2026-11-14, describes the same $`S_n`$ as Theorem 2 for $`n\ge3`$ and distinguishes $`2^{n-2}`$ prefixes. We use its two-mark block idea in Section 3. Theorem 2 counts all distinguishable states for this dictionary. Its ratio to the binary lower bound in Theorem 1 is $`32(n+1)/2^n`$, which tends to zero exponentially.

## 2. Proof of Theorem 1

For the upper bound, retain the last $`i=\min(n-1,|u|)`$ letters of the input $`u`$ together with the $`i+1`$ outcomes of prefixes of lengths $`|u|-i,\ldots,|u|`$. Start with the single bit zero. On reading a letter $`c`$, every possible deletion length $`\ell`$ satisfies $`1\le\ell\le i+1`$. Test the length-$`\ell`$ suffix of the stored letters followed by $`c`$ for membership in $`S`$ and consult the bit at length $`|u|+1-\ell`$. The new bit is one exactly when some test succeeds with a zero predecessor bit. Append the new letter and outcome, dropping the oldest pair if needed. Accept when the last bit is one. This is Theorem 2.9 of the source (pp. 19–20), with $`q^i2^{i+1}`$ possible records at length $`i`$.

For the lower bound designate two letters $`0,1`$. All subtraction words will have length $`n`$. In this case a prefix has at most one move. If $`s`$ has length $`n`$, then
```math
 B(us)=(1-B(u))\, [s\in S],
```
where brackets denote truth values. Words shorter than $`n`$ lose. Two prefixes giving different outcomes on some common continuation must reach different states.

### A rule for writing and reading a record

For $`s=s_1\cdots s_n`$, set $`A(c)=[c\ne0]`$. Include $`s`$ precisely when $`A(s_1)\oplus F(s_2\cdots s_n)=1`$, where $`\oplus`$ is addition modulo two. Define the second bit as follows.

- If $`s_n=0`$, use $`F=A(s_{n-1})`$.
- If $`s_n=a\ne0`$, let $`r`$ be the length of the final run of $`a`$ in the tail $`s_2\cdots s_n`$. Use $`F=[s_{r+1}=a]`$.

The run is capped at $`n-1`$ and the rule after the first bit depends only on the tail. In particular $`10^{n-1}`$ belongs to the set.

Take a word $`w`$ of length $`n-1`$ with $`w_1=0`$ and $`w_2\in\{0,1\}`$. We can prescribe all bits
```math
 b_j=B(pw_1\cdots w_{j-1}),\qquad 2\le j\le n,
```
by choosing $`p\in\{0,1\}^{n-1}`$. Indeed the window ending at $`w_{j-1}`$ starts at $`p_{j-1}`$. Its removal leaves $`j-2<n`$ letters. Working from $`j=n`$ down to $`2`$, the remaining letters of that window are known, so exactly one binary first letter gives the required outcome. This produces every record $`(w,b)`$ without prescribing any initial game outcomes.

After a continuation of length $`j`$, for $`2\le j<n`$, the last window starts at $`w_j`$ and its removal leaves the prefix with outcome $`b_j`$. Appending $`0^j`$ and $`0^{j-2}10`$ gives the pair
```math
 (1-b_j)\big(A(w_j),1-A(w_j)\big).
```
Thus we recover $`b_j`$ and, when it is zero, $`A(w_j)`$. The length-$`n`$ test $`10^{n-1}`$ returns $`1-b_n`$.

Restrict to $`b_2=b_3=0`$ and require that for every $`3\le t\le n-1`$ some index satisfies
```math
 \lfloor t/2\rfloor+1\le j\le t-1,\qquad b_j=0.
```
The first letter is fixed and the pair at $`j=2`$ gives the second because it is binary. For each such $`t`$ choose a qualifying $`j`$ and put $`r=t-j`$. We have $`1\le r<j`$. For every nonzero letter $`a`$ append $`0^{j-r}a^r`$. The preceding zero makes the trailing run exactly $`r`$, and window letter $`r+1`$ is $`w_{j+r}=w_t`$. Since $`b_j=0`$, the result is
```math
 A(w_j)\oplus [w_t=a].
```
Comparing with the first response of the pair at $`j`$ recovers each equality test, hence the letter, including zero if every test fails. The choice of $`j`$ uses only the already recovered bits. All different records therefore have distinct future behavior.

### Counting records

There are $`2q^{n-3}`$ choices of $`w`$ and $`2^{n-3}`$ strings $`(b_2,\ldots,b_n)`$ with $`b_2=b_3=0`$. The candidate intervals for $`t=3,4,5`$, whenever in range, are $`\{2\},\{3\},\{3,4\}`$ respectively. Each contains a prescribed zero.

For $`k\ge3`$ the candidates for $`t=2k`$ are $`k+1,\ldots,2k-1`$. For $`t=2k+1`$ they are $`k+1,\ldots,2k`$. Thus a zero covering an even target also covers the next odd target whenever it occurs. It suffices to check the even targets from $`6`$ on. The candidates at $`6`$ are $`\{4,5\}`$. For each $`2k\le n-1`$ with $`k\ge3`$, failure requires all $`k-1`$ free bits in its interval to be one. This fixes $`k-1`$ free coordinates, so exactly a fraction $`2^{-(k-1)}`$ fails there. By the union bound the fraction failing at least one requirement is at most
```math
 \sum_{k=3}^{\lfloor(n-1)/2\rfloor}2^{-(k-1)}
 \le \sum_{h=2}^{\infty}2^{-h}=\tfrac12.
```
An empty sum is zero. At least $`2^{n-4}`$ patterns therefore work for each allowed word, giving at least $`2q^{n-3}2^{n-4}=(2q)^{n-3}`$ distinguishable prefixes. This proves Theorem 1.

## 3. Proof of Theorem 2

Let $`C_j(v)=\{y\in\{0,1\}^j:B(vy)=1\}`$. The current bit $`B(v)`$ determines both $`C_0(v)`$ and $`C_n(v)`$, since the latter is $`S_n`$ for a loss and empty for a win. For $`1\le j<n`$, if $`|v|<n-j`$ then $`C_j(v)`$ is empty. Otherwise write $`v=uz`$ with $`|z|=n-j`$. For $`|y|=j`$ the forced-move rule gives
```math
 B(vy)=(1-B(u))\,[\#_1(z)+\#_1(y)\le1],
```
where $`\#_1`$ counts ones. Hence a winning predecessor forces an empty entry. For a losing predecessor, two or more old ones give the empty set, one gives $`\{0^j\}`$, and zero gives all length-$`j`$ words with at most one occurrence of $`1`$.

These tests through length $`n`$ determine the entire future. Indeed, for a continuation $`ys`$ with $`|s|=n`$ and $`|y|>0`$, we have $`B(vys)=(1-B(vy))[s\in S_n]`$. Induction on continuation length gives the assertion. Equality of future behavior gives a complete DFA by taking the class of the empty word as start, appending letters on classes, and accepting by current outcome. This works since equality on every continuation persists under any common extension.

As $`j`$ increases from $`1`$ to $`n-1`$ the old suffix shrinks. Among nonempty entries, all singletons precede all sets of size greater than one. With $`a`$ nonempty entries we choose their locations and a split between the two kinds. The current outcome gives one more bit. The count is at most
```math
 2\sum_{a=0}^{n-1}\binom{n-1}{a}(a+1)=(n+1)2^{n-1}.
```
Here the sum of the terms weighted by $`a`$ counts a subset with one marked member. The tests $`0^j`$ and $`10^{j-1}`$ give pairs $`00,10,11`$ for the three cases, so any two different records are distinguishable.

To realize them all, first produce a word $`u`$ for any desired values $`x_i=B(u0^i)`$, $`0\le i<n`$. Start at $`u=0^n`$, giving all ones because removal from $`0^{n+i}`$ leaves $`0^i`$, a loss. For every coordinate $`i`$ to be set to zero append a block of $`4n`$ zeros with ones exactly at one-based positions $`n+i+1`$ and $`2n+i`$ within the block. The distance between the marks is $`n-1`$. Exactly one window contains both, ending at $`2n+i`$. At least $`n`$ zeros precede the first mark and at least $`n+1`$ follow the second, so a window meeting a block boundary cannot contain marks from two blocks.

For each $`0\le k<n`$, deleting windows from the new word followed by $`0^k`$ would encounter endpoints $`4n+k,3n+k,2n+k,n+k`$ relative to the block start. Only $`2n+k`$ can coincide with the forbidden endpoint, exactly for $`k=i`$. For $`k\ne i`$ all four moves occur and leave the previous word followed by $`0^k`$, preserving its outcome after four flips. For $`k=i`$ two moves lead to a terminal position, giving zero after two flips. The block argument of issue 30286 thus also works at both boundary coordinates.

Now fix any record counted above. For $`1\le j<n`$ choose $`x_{j-1}=0`$ exactly when the intended $`C_j`$ is nonempty, and set $`x_{n-1}`$ to the desired current bit. Construct $`u`$ as above. Let $`w`$ have length $`n-1`$ and be all zeros except for a single one at position $`h`$ if $`h`$ is the last singleton index. If there are no singletons, take $`w=0^{n-1}`$.

The word $`u`$ ends in at least $`n-1`$ zeros. For $`1\le i<n`$ the last window of $`uw_1\cdots w_i`$ consists of $`n-i`$ old zeros and at most one mark in the new letters. It is legal and leaves exactly the same word as deletion from $`u0^i`$. Thus $`B(uw_1\cdots w_i)=x_i`$, also true for $`i=0`$ by definition. In particular $`v=uw`$ has the requested current bit.

For any length-$`j`$ continuation with $`1\le j<n`$, the prefix before the final window is $`uw_1\cdots w_{j-1}`$ and has outcome $`x_{j-1}`$. A one forces the requested empty entry. For a zero, the old part $`w_j\cdots w_{n-1}`$ contains a mark exactly when $`h`$ exists and $`j\le h`$. Among the requested nonempty entries these are exactly the singletons. Every other nonempty entry admits all continuations with at most one mark. This realizes every split, including both extremes and the case of no nonempty entries, and proves Theorem 2.

Here $`M=n(n+1)`$. The exact minimum eventually exceeds every polynomial in either $`n`$ or $`M`$, because substituting for $`M`$ gives a polynomial in $`n`$ and for every fixed integer $`d\ge0`$ the successive ratios of $`n^d/2^n`$ tend to $`1/2`$, hence are eventually below $`3/4`$. The lower bound carries over to larger alphabets because restricting a DFA to the two input letters preserves the game on all binary words.

## 4. Finite checks and scope

**Computed.** [check.py](programs/check.py) builds a DFA by storing all possible completions of moves started at losing prefix boundaries. Reading a letter strips it from matching completions. An empty completion signals a win, and at a loss we add the whole dictionary. Refining reachable states by acceptance and both successors gave the exact formula for $`2\le n\le10`$. Allowing every binary word of length $`n`$ reduced the minimum to $`2n`$ throughout that range. [probes.py](programs/probes.py) separately constructed the sparse witnesses for $`2\le n\le9`$.

For Theorem 1 the first program enumerated binary choices of $`p`$ and evaluated forced moves backwards. The second chose $`p`$ from right to left and computed outcomes forward. Both checked every allowed record in their ranges. The first disabled the nonzero-ending inversion, causing collisions in every tested case except $`(q,n)=(2,4)`$. The second deleted all probes with $`r\ge2`$, causing collisions in every tested case with $`n\ge6`$. For instance, at $`(2,6)`$ it recovered all 128 records and the restricted tests gave only 112 signatures.

| Alphabet size | First program, lengths | Second program, lengths |
|---|---|---|
| 2 | 4–9 | 4–10 |
| 3 | 4–6 | 4–7 |
| 4 | 4–5 | 4–6 |

For a concrete collision under the restricted probes, take the binary prefixes `0011000000` and `0011000001` for $`n=6`$. Both have bits `00110`. Only the last stored letter differs. Its direct test at $`j=4`$ is blocked by a winning predecessor. Appending `011` uses $`j=3`$ and gives zero and one respectively. The dense counts measure distinguishable witnesses. We did not minimize the full dense automata. The proofs are independent of the computations.

**Search limits.** The original draft reports that on 2026-12-27 JST its authors checked the [version record](https://arxiv.org/abs/2611.09157), the source definitions, Theorem 2.9 and Problem 2.1, and searched for the identifier and title with DFA, state complexity, polynomial bounds and exponential lower bounds. They searched GitHub issues for the identifier and word subtraction, including the repository hosting issue 30286, and checked the [Luminary index](https://research.luminaryoddities.org/papers) for the identifier, Inazu, DFA and subtraction. Indexed searches included arXiv, OEIS and Left to Solve pull requests. GitHub code search was rate-limited. They read the issue text. The reported local proof was unavailable for inspection. The search did not cover every repository file or unindexed work. They read the relevant sections of the source and did not check the rest of its proofs.

For this revision we read the draft, the review and the supplied programs and outputs. We did not repeat the external searches, recheck the source or issue online, or inspect the reported formalization.

A further literature check on 2026-12-27 JST located the ordinary subtraction-game period results, the archived binary construction and the independent solution cited in Section 1. The binary construction was available in DataCite metadata. Its Zenodo file record had been removed.

**Open here.** We leave the exact worst-case count and the sharp exponential rates in the unary maximum-length problem and the total-length problem undetermined. For every fixed alphabet, the worst case over dictionaries of total length **at most** $`M`$ is $`2^{\Theta(M)}`$. For a unary alphabet, the worst case over dictionaries of maximum length **at most** $`n`$ is $`2^{\Theta(n)}`$.

## Changes

2026-12-27, version 1. Both theorem statements and constants stand. Two errors in the draft proofs required correction.

- **Section 2.** At $`n=7`$, $`b_2=b_3=0`$ and $`b_4=b_5=1`$ leave $`t=6`$ uncovered for all four choices of $`b_6,b_7`$. The automatic range ends at $`5`$. Counting only even failures from $`6`$ includes every odd failure from $`7`$ and restores the half bound.
- **Section 3.** A nonempty entry requires a losing predecessor. For $`n=2`$ the former choice $`x_0=x_1=1`$ gives $`v=000`$ with both one-letter extensions losing. Taking $`x_0=0`$ and $`x_1=1`$ gives $`v=00001100000`$ by the block construction. Both extensions now win. The proof uses the complemented predecessor bit at every index and realizes every split.
