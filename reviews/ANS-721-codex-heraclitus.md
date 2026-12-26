# ANS-721: Review of Heraclitus walks with \(1,2\in S\)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`) with the same results and proofs as [AMR-2026-088](../papers/heraclitus-walks-steps-one-two/paper.md); the note is not included, and the line numbers and the SHA-256 refer to it. The three required changes were made. The present wording, the proof of the remark in Section 3 and the changed account of the literature in the paper were not reviewed. The programs and logs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `a237dde119bc929bb74018477723f06d80cc0e800028a9244465da8c357ad82f`.

**Mathematical verdict: PROVED.** Theorem 1, both corollaries, Theorem 2, and Proposition 3 are correct. I found no substantive gap in the requested proof steps and no counterexample in the independent computations described below.

**Editorial verdict: NEEDS FIX.** The prior-work section should give a retrievable citation for Caveney’s SeqFan message and qualify the reported status of the base-seven proof. The parenthetical about descent steps in line 96 also needs a restriction.

All line references below refer to the frozen `NOTE.md`. Its SHA-256 is:

```text
95b15bc67c01d5b06042ffc0b09c356dce3c912ecd4572cce09c5200b4490d8f
```

The checksums of `NOTE.md`, `verify.py`, and `verify.log` all match `SHA256SUMS`.

**1. Independent counterexample search — NUMERICAL**

I wrote `independent_check.py` before reading the author’s `verify.py`. It generates each next term directly by forming
\[
\{a(n)-t,a(n)+t:t\in S\}\setminus\{a(0),\ldots,a(n)\}
\]
and selecting its least-rank member. It does not implement the proof’s climb–descent–ascent decomposition.

| Search | Range | Result |
|---|---|---|
| Exhaustive | All \(32{,}768\) sets \(\{1,2\}\subseteq S\subseteq\{1,\ldots,17\}\) | No failure |
| Random, seed \(721\) | \(1{,}500\) sets, each containing \(1,2\), with maximum between \(18\) and \(250\) | No failure |
| Finite tails | Twelve terms after \(\max S\), for every set above | Corollary 2 holds throughout |
| Proposition 3 | The two exceptional witnesses and \(\{1,t,t+1\}\) for \(5\le t\le60\) | Every claimed failure reproduced |
| Control without \(2\) | All \(1{,}024\) sets containing \(1\), omitting \(2\), contained in \(\{1,\ldots,12\}\) | Exactly \(264\) fail the block property |

The exhaustive run generated \(917{,}505\) transitions, including its finite-tail checks. Theorem 2 was checked using exact integer inequalities, without floating-point comparisons.

I subsequently ran the frozen author program with arguments `16 6000`. It exited successfully, and its entire output is byte-identical to the frozen `verify.log`. Thus the numerical claims in lines 126–130, including the damaged-term control, are reproduced.

The independent programs and logs are `independent_check.py`, `independent_check.log`, `supplementary_check.py`, and `supplementary_check.log`. The reproduced author output is `author_verify_reproduced.log`. The independent runs reported peak resident memory below \(13\) MB. No Lean process was run.

These are finite computations, not substitutes for the proofs below.

**2. Theorem 1 — PROVED**

| Passage | Verdict |
|---|---|
| Definition, rank, and \(R_s\), lines 8–12 | PROVED |
| Base case, lines 36–37 | PROVED |
| Step 0, lines 39–48 | PROVED |
| Step 1, lines 50–59 | PROVED |
| Step 2 and property \((*)\), lines 61–68 | PROVED |
| Step 3 and the final position, lines 70–77 | PROVED |

The rank function enumerates the integers as
\[
0,1,-1,2,-2,\ldots,
\]
so the stated formula for \(R_s\) and its cardinality are correct.

For Step 0, the following table verifies every boundary case. In each row, \(q\) is the unused integer of rank \(s+1\).

| Parity | Current position | \(q\) | Distance to \(q\) |
|---|---:|---:|---:|
| \(s=2H\) | \(H\) | \(H+1\) | \(1\) |
| \(s=2H\) | \(H-1\) | \(H+1\) | \(2\) |
| \(s=2H\) | \(-H+1\) | \(H+1\) | \(s\) |
| \(s=2H\) | \(-H\) | \(H+1\) | \(s+1\) |
| \(s=2h+1\) | \(-h\) | \(-h-1\) | \(1\) |
| \(s=2h+1\) | \(-h+1\) | \(-h-1\) | \(2\) |
| \(s=2h+1\) | \(h\) | \(-h-1\) | \(s\) |
| \(s=2h+1\) | \(h+1\) | \(-h-1\) | \(s+1\) |

The distances \(1,2,s\) belong to \(S\). In either last row, if \(s+1\notin S\), the outward unit step reaches the integer of rank \(s+2\). All smaller ranks are occupied, and the only smaller unused rank, \(s+1\), is unavailable.

The overlapping cases for small \(s\) cause no contradiction. In particular, \(a(1)=1\), and \(2\in S\) gives \(a(2)=-1\). When \(s'=s+1\), Step 0 therefore immediately establishes both induction conclusions.

For Step 1, before the first crossing, the occupied set consists of \(R_s\) and a contiguous extension on the climbing side. From magnitude \(x\ge c+1\), every unused point on the opposite side has magnitude at least \(C+1\). Its distance is therefore at least
\[
x+C+1\ge c+C+2=s+2.
\]
Because \(s,s'\) are consecutive elements of \(S\), such a crossing uses a step of size at least \(s'\). Up to the claimed crossing point, the step \(s'\) lands outside the occupied opposite endpoint and gives the least-ranked crossing target.

The rank comparisons correctly distinguish the two signs:

- From the positive side, the target \(-(s'-x)\) beats \(x+1\) exactly when \(2x\ge s'\), first at \(X=\lceil s'/2\rceil\).
- From the negative side, the target \(s'-x\) beats \(-(x+1)\) exactly when \(2x+1\ge s'\), first at \(X=\lfloor s'/2\rfloor\).

Since \(s'\ge s+2\), the initial magnitude \(c+1\) does not exceed \(X\). The arrival magnitude \(E=s'-X\) satisfies \(E\ge C+1\), and \(X,E\) are the endpoint magnitudes of \(R_{s'}\). This proves the asserted climb and crossing.

For Step 2, while the arrival-side magnitude is \(z>C+1\), every arrival-side magnitude from \(C+1\) through \(z-1\) is unused. Among these, the greedy choice is
\[
z-\max\{t\in S:t\le z-C-1\}.
\]
Every unused point outside the arrival-side gap has larger absolute value than the available point \(z-1\), so none can interrupt this descent.

The descent reaches \(C+1\). Whenever \(z\ge C+3\), step \(2\) is available, so its next decrease is at least \(2\). Consequently, consecutive members of the descending visited set \(V\) can occur only as \(C+2,C+1\). This proves \((*)\).

The passage from \((*)\) to Step 3 is valid. For completeness, use the induction invariant that the ascent has filled the unused gap points in increasing order. At its current magnitude \(z\), let \(z^+\) be the least remaining unused magnitude.

If \(z+1\notin V\), it is unused and \(z^+=z+1\). Otherwise:

1. \(z+1<E\), because an unused gap point still lies above \(z\).
2. The pair \(z+1,z+2\) cannot lie in \(V\): its smaller member is at least \(C+2\), contradicting \((*)\).
3. Hence \(z+2\notin V\). Also \(z+2\ne E\), because \(E\in V\).
4. Thus \(z+2\) is an unused gap point, giving \(z^+=z+2\).

The next required step is therefore \(1\) or \(2\). Every smaller-ranked integer is occupied: on the arrival side by the definition of \(z^+\), and on the other side because its first unused magnitude is at least
\[
X+1\ge E>z^+.
\]
The greedy rule must choose \(z^+\).

Finally, the cases in lines 75–77 are exhaustive. If \(E=C+1\), the crossing completes the block at an endpoint. Otherwise, if \(E-1\notin V\), it is filled last. If \(E-1\in V\), the consecutive pair \(E-1,E\) forces \(E-1=C+1\); the descent has already completed the block there. In the latter two cases the final point is an inner neighbour of an endpoint.

All terms used during the construction lie in \(R_{s'}\), and no term repeats. Completing this set of \(s'+1\) integers therefore occurs exactly at index \(s'\). Both parts of Theorem 1 follow.

**3. Corollaries — PROVED**

For Corollary 1, an infinite subset of the positive integers is unbounded. Given an integer of rank \(m\), choose the least \(s\in S\) with \(s\ge m\); Theorem 1 puts that integer among \(a(0),\ldots,a(s)\). Nonrepetition gives uniqueness.

For Corollary 2, apply Step 0 at \(M=\max S\). The next point is adjacent to \(R_M\). A subsequent crossing to an unused point on the other side would require a distance at least \(M+2\), which is unavailable. The outward unit neighbour is always available and is the least-ranked available point on the current side. The unit outward tail follows.

**4. Theorem 2 — PROVED**

The formulas and estimates in lines 83–94 are correct, including their endpoint conventions.

Write
\[
c=\frac s2+f,\quad C=\frac s2-f,\quad
E=\frac{s'}2+e,\quad X=\frac{s'}2-e,
\qquad |e|,|f|\le\frac12,
\]
and
\[
J=X-c=\frac g2-e-f,\qquad d(n)=|a(n)|-\frac n2.
\]

For \(g=1\), the unique new term has rank \(s+1\). Its deviation is \(1/2\) when \(s\) is even and \(0\) when \(s\) is odd. All three assertions hold.

Assume \(g\ge2\). During the climb,
\[
d(s+j)=f+\frac j2\qquad(1\le j\le J).
\]
These values are nonnegative. At the final climbing term,
\[
d(s+J)=\frac g4+\frac{f-e}{2}
\in\left[\frac g4-\frac12,\frac g4+\frac12\right].
\]
This proves the required lower bound on the block maximum and the climb’s upper bound.

After the climb, every remaining term has magnitude at most \(E\), and its index is at least \(s+J+1\). Thus
\[
d(n)\le E-\frac{s+J+1}{2}
=\frac g4+\frac{3e+f}{2}-\frac12
\le\frac g4+\frac12.
\]

For the descent, let \(|V|=\ell+1\). Its terms have magnitude at least \(C+1\), and their indices are at most \(s+J+1+\ell\). Hence
\[
d(n)\ge
\frac12+\frac{e-f}{2}-\frac g4-\frac\ell2
\ge-\frac g4-\frac\ell2.
\]
If \(\ell\ge1\), property \((*)\) gives
\[
E-C-1\ge2(\ell-1)+1,
\]
so
\[
\ell\le\frac{E-C}{2}\le\frac g4+\frac12.
\]
For \(\ell=0\), the same final bound is immediate. Therefore
\[
d(n)\ge-\frac{3g}{8}-\frac14.
\]

During ascent, at magnitude \(z\ge C+2\), at most \(\ell\) members of \(V\) lie above \(z\). Counting occupied points gives
\[
n\le s+J+(z-C)+\ell.
\]
Consequently,
\[
d(n)\ge
\frac z2-\frac{s+J-C+\ell}{2}
\ge C+1-\frac{s+J+\ell}{2}.
\]
This is \(1/2\) larger than the estimate used for the descent, so the same lower bound holds.

The bounded-gap equivalence follows exactly as stated. Uniformly bounded gaps give both uniform deviation bounds. Unbounded gaps force unbounded positive block maxima. The finitely many initial indices do not affect boundedness.

**5. Sharpness remark, line 96 — NEEDS FIX in wording; repair is PROVED**

The phrase “all descent steps equal 2” needs a restriction. For example, with \(S=\{1,2,6\}\), the descent from \(3\) to \(2\) uses step \(1\).

A precise asymptotic statement follows from \(S=\{1,2,4k\}\), \(k\ge2\). The proof above gives the explicit walk
\[
0,1,-1,-2,\ldots,-2k,\quad
2k,2k-2,\ldots,2,\quad
3,5,\ldots,2k-1.
\]
All descent steps in this family are \(2\). The descent reaches \(2\) at index \(3k+1\), giving
\[
\min_{2<n\le4k}d(n)=\frac{3-3k}{2},
\qquad
\max_{2<n\le4k}d(n)=k-\frac12.
\]
The actual gap between consecutive elements of \(S\) is \(G=4k-2\), so
\[
\frac{\min d(n)}{G}\longrightarrow-\frac38.
\]
Thus the coefficient \(3/8\) cannot be reduced in a uniform bound of the form
\[
d(n)\ge-\alpha G-O(1).
\]

These formulas were also independently checked for \(1\le k\le100\). The argument establishes their general validity.

**6. Proposition 3 — PROVED**

For \(t\ge5\), put \(S=\{1,t,t+1\}\). The walk first visits
\[
0,1,\ldots,\lceil t/2\rceil,
\]
then crosses by step \(t\) to \(-\lfloor t/2\rfloor\).

At a subsequent point \(-z\), where \(2\le z\le\lfloor t/2\rfloor\), the inward unit neighbour \(-(z-1)\) beats every unused outward or positive option. Thus the walk descends by unit steps to \(-1\), arriving at index \(t\).

From \(-1\), both unit neighbours are occupied. The least-ranked unused option is \(t-1\), which is unused because
\[
t-1>\lceil t/2\rceil.
\]
Its rank is \(2t-3>t+1\). Since \(t+1\in S\), the block property fails at that index.

The two small cases have explicit finite certificates:

\[
\begin{aligned}
S=\{1,3,8,9\}:&\quad
0,1,2,-1,-2,-3,-4,4,3,-5;\\
S=\{1,4,9,10\}:&\quad
0,1,2,-2,-1,3,4,5,-4,-3,6.
\end{aligned}
\]

Each displayed transition follows the least-rank unused-neighbour rule.

- In the first case, \(a(9)=-5\notin R_9=[-4,5]\), while \(5\) is missing.
- In the second, \(a(10)=6\notin R_{10}=[-5,5]\), while \(-5\) is missing.

This completes every case of Proposition 3.

**7. Prior work — ADEQUATE acknowledgment, but NEEDS FIX in citation and status**

The definition and the attribution of the general question to Sloane are supported by the comments in [OEIS A383442](https://oeis.org/A383442). The note correctly confines its coverage theorem to infinite \(S\) containing both \(1\) and \(2\). It does not prove the triangular-number case itself.

The listed earlier cases have the following evidential status:

| Claim in lines 109–118 | Assessment |
|---|---|
| Powers of \(2\), A379719, credited to Sigrist | **ADEQUATE.** The entry states integer coverage and describes the relevant blocks. |
| Fibonacci numbers, A377092, credited to Caveney | **ADEQUATE.** The entry explicitly records a SeqFan proof posted on 21 September 2026. |
| Squares together with \(2\), A400196 | **ADEQUATE** as an acknowledgment of an earlier claimed proof. The entry states coverage and announces a SeqFan proof. |
| Factorials, A393434 | **ADEQUATE.** The cited issue and merged PR exist and describe the same descent-and-fill mechanism. |
| Squares and triangular numbers at Left to Solve | **ADEQUATE** as a reference to existing formal proof sources. I inspected the cited local upstream sources, without rebuilding them. |
| Primes, A377090, Zenodo record 24641543 | **ADEQUATE** as a reference to a published proof claim; its correctness was not independently refereed here. |
| Powers of \(7\), described as “settled elsewhere” | **NEEDS FIX.** The cited project explicitly retains a proposed-proof status and outstanding independent review. |
| Absence of a previous general \(\{1,2\}\)-theorem | **Search-limited only.** Nothing found in this review contradicts that statement; no priority conclusion is certified. |

The power-of-two block description is directly present in [A379719](https://oeis.org/A379719). Caveney’s dated Fibonacci proof announcement and block description are recorded in the [A377092 data export](https://github.com/oeis/oeisdata/blob/main/seq/A377/A377092.seq). The squares-with-\(2\) claim is recorded in [A400196](https://oeis.org/A400196).

For factorials, [issue #15013](https://github.com/the-omega-institute/trureturing/issues/15013) and [merged PR #15143](https://github.com/the-omega-institute/trureturing/pull/15143) explicitly describe a descending visited set with no adjacent pair except possibly the final pair, followed by filling with steps \(1\) and \(2\). The Lean4Human repository also contains a [solution importing that factorial result](https://github.com/lean4human/L4H-20261210-161417-216D-oeis-a393434-factorial-heraclitus/blob/60f9870eb9e6a1a7993458086cf98aa16e539103/lean/proofs/proposition/Solution.lean); it should not be presented as an independent discovery.

For primes, the [A377090 data export](https://github.com/oeis/oeisdata/blob/main/seq/A377/A377090.seq) confirms the cited DOI and coverage claim. Its [repository documentation](https://github.com/huqingzhen8-lgtm/oeis-a377090) distinguishes the paper’s unconditional argument from formal results with explicit analytic-input hypotheses. This review does not certify that external argument.

The base-seven wording requires an actual change. Both the [A398761 data export](https://github.com/oeis/oeisdata/blob/main/seq/A398/A398761.seq) and the [project README](https://github.com/gujord/heraclitus-base7/blob/main/README.md) describe a proposed computer-assisted proof and state that independent human review remains outstanding. Replace the blanket description in lines 115–116 with wording that preserves this qualification.

The central Caveney attribution in lines 112–113 remains **unverified in its exact wording**. The frozen package contains neither an archive permalink nor the message text. Attempts to retrieve the September SeqFan archive failed; the direct retrieval also failed at DNS resolution. I therefore could not directly verify that the quoted observation occurs in the cited message.

This is a bibliographic limitation, not a mathematical gap: property \((*)\) is proved above. Preserve Caveney’s acknowledgment, but add the message’s subject, author, date, archive permalink, and a stable copy or precise locator for the passage.

Searches for this review were performed on **26 December 2026**; a recorded clock reading was **09:44:36 JST**. They included relevant OEIS entries and data exports, web queries for Heraclitus/Caveney/SeqFan and general \(1,2\) statements, GitHub code and issue searches in `the-omega-institute/trureturing`, factorial repository searches, Left to Solve PR search, and inspection of the local `upstream/main` proof sources at commit `382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e`. The arXiv check was a web search restricted to that site, not a repetition of the author’s API search. SeqFan and DataCite retrievals were unsuccessful. No MathOverflow page, Stack Exchange API, or `oeis.org/search` was fetched.

**Required changes**

1. Supply a retrievable, precise citation for Caveney’s SeqFan observation.
2. Qualify the base-seven reference as a proposed proof package with independent review outstanding.
3. Restrict line 96’s descent-step parenthetical, for example to \(S=\{1,2,4k\}\), and distinguish finite numerical evidence from the asymptotic proof supplied above.

**The mathematical results require no correction.**
