# Referee report on report 152 — Seeing the robber on Hamming graphs

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-152](../papers/seeing-the-robber-hamming-graphs/paper.md); the line numbers refer to it. The exact value in dimension three and the existence of the limits, which it proves, are now Theorems 1 and 3 of the paper. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `364b983b25822eaf605ad10cf6f923d81623d2982f68d10483d140883a1622c3`.

**Verdict.** Both main theorems, the refutation of Conjecture 4.7, and the three-dimensional corollary are **CORRECT — PROVED**. I found no gap in the evasion argument. The report understates what can be proved about the coefficient. In dimension three, looking one cop move ahead gives the exact answer
\[
\boxed{c'_2(H(3,n))=\left\lceil\frac{n+1}{3}\right\rceil.}
\]
For every fixed dimension, the leading coefficient exists. I give both proofs below. For \(d\ge4\), I did not determine its value.

Theorem 2 is an immediate application of a known proximity-game lower bound after a two-position simulation and an elementary estimate of the vertex boundary. The harmonic-counter argument also has a classical antecedent. The application to the robber requires the interval argument in lines 53–61.

I verified the four frozen-file digests and reproduced the entire recorded check output byte for byte. All line numbers below refer to the frozen `paper.md` unless another file is named.

## 1. Source, rules and quantifiers

I checked the [version 1 PDF](https://arxiv.org/pdf/2509.05196v1) and [version 1 HTML](https://arxiv.org/html/2509.05196v1) of John Jones and William B. Kinnersley, *Limited-visibility Cops and Robbers on Hamming graphs*. The [submission history](https://arxiv.org/abs/2509.05196) showed only v1. The quotations below retain the source wording, with mathematical typography normalized.

### The two questions and the conjecture

**Section 5, first closing bullet, pp. 26–27**

> Is it true that \(c'_\ell(H(d,n))=\Theta(n^{d-\ell})\)? Corollary 4.3 yields the needed asymptotic upper bound. It seems likely to the authors that the lower bound could be established using a standard isoperimetric argument – that is, arguing that with \(o(n^{d-\ell})\) cops, when half (or so) of the vertices of \(H(d,n)\) are dirty, vertices become recontaminated faster than the cops can clean them. However, the details seem potentially messy.

**Section 5, second closing bullet, p. 27**

> Is it true that \(c'_{d-1}(H(d,n))=n/(d+1)+O(1)\)? Observation 3.1 and Theorem 3.2 show that this is the case when \(d=1\) and \(d=2\), and Theorem 4.6 provides the lower bound for general \(d\), but a general upper bound eludes us.

**Conjecture 4.7, p. 21**

> For any fixed positive integer \(d\), we have \(c'_{d-1}(H(d,n))=(1+o(1))\frac{n}{d+1}\).

Lines 25, 29 and 31 reproduce the statements correctly. Line 29 marks its omission of the explanatory ending. The conjecture requires a ratio tending to one for each fixed \(d\). The second question asks for the stronger bounded additive error. [Conjecture 4.7](https://arxiv.org/html/2509.05196v1#S4.Thmthm7) · [Closing questions](https://arxiv.org/html/2509.05196v1#S5.I3.i1)

### Definitions and timing

The following are verbatim excerpts from §§2.1–2.2, pp. 2–4.

> At the beginning of the game, the cops choose their initial positions, after which the robber views the cops’ positions and chooses his position in response. Henceforth, the game proceeds in rounds, each of which consists of a cop turn followed by a robber turn.

> On the cop turn, each cop either remains on their current vertex or moves to an adjacent vertex. Likewise, on the robber’s turn, the robber may either remain in place or move to an adjacent vertex.

> the robber’s location is not revealed to the cops unless some cop occupies a vertex within distance \(\ell\) of the robber.

> Equivalently, we may suppose that the robber is “omniscient”, meaning that he is able to anticipate the cops’ movements and respond optimally.

> The minimum number of cops needed to ensure capture of a robber on \(G\) is the \(\ell\)-visibility cop number of \(G\), denoted \(c_\ell(G)\), while the minimum number of cops needed to see – but not necessarily capture – the robber is denoted by \(c'_\ell(G)\).

> We say that a cop strategy is (strictly) monotonic if no recontamination ever occurs; that is, once a vertex is clean, it remains so for the remainder of the game.

> Thus motivated, Dyer et al. defined a cop strategy to be weakly monotonic if any vertices that become recontaminated are subsequently cleaned on the following cop turn.

> Thus motivated, let \(mc'_\ell(G)\) (respectively, \(mc_\ell(G)\)) denote the minimum number of cops needed to see (resp. capture) a robber on \(G\) using a weakly monotonic strategy.

> For positive integers \(d\) and \(n\), the Hamming graph \(H(d,n)\) is the Cartesian product of \(d\) copies of \(K_n\).

Thus the prime specifies **seeing**. The prefix \(m\) imposes weak monotonicity. The questions concern unrestricted strategies, allowing recontamination. Visibility starts at placement and applies after either side moves. At \(\ell=0\), seeing and capture coincide. At \(\ell=d-1\), a single coordinate agreement suffices for sight. Multiple cops may occupy a vertex. The source requires a finite guarantee and permits the robber to anticipate the strategy. [Rules and parameters](https://arxiv.org/html/2509.05196v1#S2.SS1) · [Hamming graphs](https://arxiv.org/html/2509.05196v1#S2.SS2)

There is a minor source-text issue on p. 4. The displayed formal inclusions for *dirty* sets run in the increasing direction, opposite to the preceding prose about cleaning. Neither monotonicity condition enters the reviewed proofs.

### Asymptotic comparison and upper bound

**CORRECT — PROVED, lines 9–15 and 33–37.** Write \(H_0=0\). For every fixed \(d\ge3\),
\[
d-1-H_{d-1}=\sum_{i=2}^{d-1}\left(1-\frac1i\right)>0.
\]
Consequently, with \(f_d(n)=c'_{d-1}(H(d,n))\),
\[
f_d(n)-\frac n{d+1}
\ge \frac{d-1-H_{d-1}}{(d+1)(2+H_{d-1})}\,n,
\qquad
\liminf_{n\to\infty}\frac{f_d(n)}{n/(d+1)}
\ge\frac{d+1}{2+H_{d-1}}>1.
\]
The first inequality rules out the bounded error. The second separately refutes the conjecture. The finite example at line 71 alone would do neither.

The source's lower bound is Theorem 4.6. Its upper bound follows from Theorem 3.2 and Proposition 4.1. One can project the robber onto two coordinates and run the two-dimensional strategy there. A projected stay is legal, and any sighting in the projection gives distance at most \(1+(d-2)\) in the full graph. For \(d\ge2\), \(2+H_{d-1}\ge3\), so the harmonic lower bound is consistent with that upper bound. [Source, §4](https://arxiv.org/html/2509.05196v1#S4)

**Editorial qualification, line 35.** “For \(d=1,2\) the bound agrees with the known values” is accurate for the leading coefficients. As an assertion of exact equality it is **WRONG** for \(d=2\). At \(n=3\), the harmonic bound gives 1 and the exact value is 2. Write “has the correct leading coefficient for \(d=1,2\).” The exact values are \(\lceil n/2\rceil\) and \(\lceil(n+1)/3\rceil\). [Observation 3.1 and Theorem 3.2](https://arxiv.org/html/2509.05196v1#S3)

## 2. Line-by-line mathematical review

### Theorem 1 and the three-dimensional corollary

| Lines | Verdict | Independent check |
|---|---|---|
| 19–21 | **CORRECT** | Follow the cop strategy on its all-negative observation history. Its choices there are fixed, including initial placement. If necessary extend a stopped history by stays. An unseen walk realizes that history, so this also covers adaptive strategies. |
| 41 | **CORRECT** | Distance is the number of differing coordinates. Avoiding every cop at distance \(d-1\) is equivalent to avoiding every occupied symbol in its own coordinate. |
| 43 | **CORRECT** | Each moving cop changes one coordinate. Stays contribute zero, giving \(\sum_i a_i(t)\le k\). Counting changes with multiplicity is safe even when symbols coincide. |
| 45 | **CORRECT**, minor wording | A reset authorizes a new choice in one coordinate. The old and new choice may coincide. Replace “will change” by “may change” to cover a stay. |
| 47–49, base case | **CORRECT** | Take \(k\ge1\). Then \(B_d-k=(d-1)(k-1)\ge0\), every other \(B_j\ge k\), and the first additions total at most \(k\). Zero cops trivially fail. |
| 49, \(j<d\) | **CORRECT** | Before reset write \(x_1\ge\cdots\ge x_d\). The remaining top \(j\) sum to \(P_{j+1}-x_1\le jP_{j+1}/(j+1)\). The next top \(j\) may have different indices, but any such set gains at most \(k\) in total. Integrality gives the floor. Ties do not matter. |
| 49, \(j=d\) | **CORRECT** | The residual total is at most \((d-1)P_d/d\). Since \(B_d=d(k-1)+1\), the floor of \((d-1)B_d/d\) is \((d-1)(k-1)\). Adding \(k\) gives \(B_d\), including \(d=1\). |
| 51 | **CORRECT** | Divide each recurrence by \(j\), drop its floor, and telescope. This gives \(B_1\le kH_{d-1}+B_d/d=k(1+H_{d-1})-(d-1)/d\). The extra \(k\) in the final denominator comes from initial occupied symbols. |
| 53–57 | **CORRECT** | At reset time \(s\), at most \(k\) symbols are occupied. Only changes in coordinate \(i\) can introduce new ones. The old robber symbol must survive through the cop move at \(t\), inclusive. The new interval also starts at \(t\). The overlap is necessary. |
| 59 | **CORRECT** | The sum from \(s+1\) to \(t\) is precisely the pre-reset counter. On a final infinite interval every finite-prefix sum is bounded by \(B_1\), even if that counter is never maximal. The nested unions have size at most \(k+B_1<n\). This includes a coordinate that is never reset. |
| 61–63 | **CORRECT** | Choose a permitted symbol on each interval in advance. At round \(t\) the old word is safe after the cops move, the replacement is safe at the same cop positions, and all unselected coordinates remain safe. The two words differ in at most one coordinate. The construction also avoids the initial placement. |
| 65 | **CORRECT** | All integers \(k<n/(2+H_{d-1})\) fail. The least possible winning integer is therefore at least the stated ceiling. |
| 67–69 | **CORRECT** | \(B_3=B_2=3k-2\) and \(B_1=k+\lfloor3k/2\rfloor-1\). Thus \(n>k+B_1\) iff \(n\ge\lfloor7k/2\rfloor\) iff \(7k<2(n+1)\). The upper bound is the projection bound above. |
| 71 | **CORRECT** | Both corollary bounds give 3 at \(n=7\). The old lower bound is 2. |

**PROVED.** The robber's choices depend on the cop strategy through its all-negative history. This is valid even for symbols chosen before placement. The source explicitly permits anticipation, and the construction never produces information that could invalidate its own forecast.

### Theorem 2

| Lines | Verdict | Independent check |
|---|---|---|
| 75–77 | **CORRECT** | A radius-\(\ell\) ball has \(B\) vertices by choosing the differing coordinates and their replacement symbols. For fixed \(d,\ell\), \(B=\Theta(n^\ell)\). The endpoint cases are included. |
| 79 | **CORRECT** | Match the first \(d-\ell\) coordinates of any robber position. The remaining coordinates give at most \(\ell\) mismatches. Initial placement suffices. |
| 81 | **CORRECT** | The coordinate-replacement path has uniform marginals, although successive vertices are dependent. On the event of probability \(p(1-p)\) that the endpoints lie respectively inside and outside \(A\), some step enters the external boundary. The union bound needs only the marginals. |
| 83 | **CORRECT** | Immediately after cop move \(t\), the robber can stay or move to any point of \(N[D_t]\) avoiding \(S_t\). The next cop move removes \(S_{t+1}\). Every surviving point has a witnessing predecessor. Both removals are essential to the timing. |
| 85–87 | **CORRECT** | The boundary adds at least \(Np_t(1-p_t)/d\) vertices. The two visibility sets together remove at most \(2kB\). |
| 89 | **CORRECT** | \(F'(p)=1+(1-2p)/d\ge0\). Thus \(p_t\ge1/2\) implies \(p_{t+1}\ge1/2+1/(4d)-2b>1/2\). The rooted tree of surviving finite walks is finitely branching, with a dummy root for initial choices. König's lemma applies. |
| 91, 113 | **CORRECT** | The constant suffices. There is also a short deduction from a prior theorem, given in §5 below. |

The first question has answer **yes** for fixed \(d\) and \(0\le\ell\le d\). For \(\ell>d\) the diameter gives sight with one cop, so the range in line 75 matters. The order statement uses constants allowed to depend on \(d,\ell\).

## 3. The coefficient

### An exact result in dimension three

**PROVED in this review.** For \(n\ge2\),
\[
c'_2(H(3,n))=\left\lfloor\frac n3\right\rfloor+1
=\left\lceil\frac{n+1}{3}\right\rceil .
\]

The upper bound follows from the source's two-dimensional strategy and projection. For \(n=2\), one cop sees every initial position except its unique antipode and can see that vertex on its first move.

For the lower bound, fix \(k\ge1\) and \(n\ge3k\). Use the counters of lines 43–45, with a different reset rule. Let \(x=(x_1,x_2,x_3)\) be the counters just **before** a reset, and let \(a=(a_1,a_2,a_3)\) be the additions in the **next** round. Maintain
\[
\max_i x_i\le 2k-1,\qquad \sum_i x_i\le 3k-2. \tag{1}
\]
Both hold in round one since its total is at most \(k\).

If some \(i\) satisfies \(x_i+a_i\ge2k\), reset it now. There is at most one such index since
\[
\sum_i(x_i+a_i)\le4k-2<4k.
\]
This reset removes at least \(k\), because \(a_i\le k\). At the next pre-reset instant the selected coordinate equals \(a_i\le k\), each other coordinate is at most \(2k-1\), and the total is at most \(3k-2-k+k=3k-2\).

If no such index exists, reset a largest \(x_i\). The next maximum is already safe. The two surviving counters sum to at most
\[
\left\lfloor\frac{2(3k-2)}3\right\rfloor=2k-2.
\]
The next additions bring the sum to at most \(3k-2\). This proves (1) by induction.

The interval proof at lines 53–61 works for **any** reset schedule with a uniform pre-reset bound. Here the forbidden union has size at most \(k+2k-1=3k-1<n\). Consequently \(k\) cops fail whenever \(n\ge3k\). Taking \(k=\lfloor n/3\rfloor\) proves the result, with zero cops trivial.

This argument uses just one future load vector to choose the reset index. As in the frozen proof, the symbol assigned to an interval may require knowledge of the whole interval. The distinction matters because a greedy reset can attain the larger \(B_1\) even though a different reset schedule suffices.

**Lines 37 and 107 — CORRECT as bounds, superseded as statements of what remains.** The coefficient in dimension three is \(1/3\). For example, at \(n=6\) the frozen corollary leaves 2 or 3, and (1) gives 3. At \(n=9\) it gives 4, and at \(n=12\) it gives 5.

### Existence in every fixed dimension

**PROVED in this review.** Put \(f_d(n)=c'_{d-1}(H(d,n))\). Then
\[
\alpha_d=\lim_{n\to\infty}\frac{f_d(n)}n
       =\inf_{m\ge2}\frac{f_d(m)}m .
\]

First, \(f_d(n)\le f_d(q)\) when \(n\le q\). Map the larger alphabet onto the smaller one, fixing the smaller alphabet, and apply the map coordinatewise to a winning cop schedule. Cop moves stay legal. An unseen smaller-alphabet robber walk would lift by inclusion to an unseen walk against the original cops, since every original coordinate agreement survives the map.

Second, \(f_d(rm)\le r f_d(m)\). Write each letter as a pair in \([m]\times[r]\). Replace a cop at \((v_1,\ldots,v_d)\) by the \(r\) cops
\[
((v_1,h),\ldots,(v_d,h)),\qquad h\in[r].
\]
Keep each label \(h\) fixed throughout the schedule. Project the robber to the first component of each letter. Whenever the original strategy forces agreement in a coordinate, the copy whose label matches the second component there sees the actual robber. This works at placement and after either turn.

Hence \(f_d(n)\le\lceil n/m\rceil f_d(m)\) for every fixed \(m\ge2\). Taking the upper limit after division by \(n\), then the infimum over \(m\), proves the claim since every ratio is at least that infimum.

The resulting information is
\[
\alpha_1=\frac12,\qquad \alpha_2=\alpha_3=\frac13,\qquad
\frac1{2+H_{d-1}}\le\alpha_d\le\frac13\quad(d\ge4).
\]
Projection also gives \(\alpha_{d+1}\le\alpha_d\). The existence proof yields \(f_d(n)=\alpha_dn+o(n)\). It supplies no uniform bounded-error estimate at the limiting coefficient for \(d\ge4\).

## 4. Independent computation and controls

**COMPUTED.** I wrote a separate exact search using unions of Cartesian boxes. I also used a vertex-bitset implementation with explicit cop positions and an independent replay of winning schedules. The following counts refer to my search, including initial states. A winning row counts states discovered by the first successful transition. A losing row counts the entire exhausted search.

| \(n\) | \(c'_2(H(3,n))\) | Last losing \(k\) | Exhausted states | Winning \(k\) | Earliest winning cop turn | States discovered on winning search |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 0 | trivial | 1 | 1 | 1 |
| 3 | 2 | 1 | 1 | 2 | 1 | 4 |
| 4 | 2 | 1 | 1 | 2 | 1 | 4 |
| 5 | 2 | 1 | 1 | 2 | 4 | 63 |
| 6 | 3 | 2 | 28 | 3 | 1 | 35 |
| 7 | 3 | 2 | 28 | 3 | 3 | 3,036 |

A separate explicit three-coordinate replay gives a win with three cops for \(n=8\) in ten cop turns. The two-cop search exhausted 28 states at \(n=8\). Thus the exact values for \(n=2,\ldots,8\) are **\(1,2,2,2,3,3,3\)**.

**Search method.** A state is taken immediately after the robber's turn, or after placement. Each coordinate records the partition of the labeled cops by equality of their symbols. The free symbols are ordered independently in each coordinate. Initially the possible robber positions are the product of all free lists. Store a union of boxes, each specified by a tuple of prefix lengths of these lists.

For each legal cop turn, enumerate the coordinate chosen by each cop and all destination symbols in it, allowing the old symbol. Delete newly occupied free symbols from the lists. A box side of length \(w\) loses exactly the deleted ranks less than \(w\), using zero-based ranks. Append newly released symbols after the surviving free symbols. Such released symbols were unavailable to the robber before the cop turn. Discard empty boxes. If all boxes vanish, the cops win. Otherwise the robber's move replaces any one side of a surviving box by the entire current free list. Take the union over boxes and coordinates and discard contained boxes. These operations preserve the exact possible set by induction. Coordinate permutations and renaming symbols preserve all legal moves; the search keeps the cop labels and uses the coordinate permutations to merge states.

**Controls.**

- For \(d=3\), \(n=2,3,4\), each tested \(k\) in the table gave the same win/loss and minimum time with an explicit vertex search, both with and without translation symmetry. For \(H(2,5)\) and \(H(2,6)\) with two cops at visibility one, the unreduced bitset search respectively won in four turns and exhausted 23,796 states without a win. The box search respectively won in four turns and exhausted six states.
- For \(d=2,\ell=1\), the box search gave wins with three cops at \(n=7,8\) in three and eight turns, and exhaustion at \(n=9\). These agree with Theorem 3.2. The bitset controls also returned \(c'_0(H(1,5))=c'_0(H(1,6))=3\) and \(c'_0(H(2,3))=3\).
- I checked the projected cop moves and all possible unseen robber positions directly in \(H(3,n)\) for \(2\le n\le12\), using \(\lceil(n+1)/3\rceil\) cops. All these schedules won. A separate unrestricted three-cop run through \(n=8\) hit its 150-second cutoff during the last case. The explicit schedule supplies the upper certificate there, with no claim of minimum time for that case.
- I enumerated all 7,483,008 pairs of nonnegative integer triples \(x,a\) satisfying (1) and \(\sum a_i\le k\) for \(1\le k\le12\). The look-ahead rule preserved both inequalities in every transition. The general proof above is independent of this check.

### Frozen computer checks

| Lines | Verdict | Scope |
|---|---|---|
| 95–97 | **CORRECT — COMPUTED** | All eleven listed values reproduced. In `programs/check.py`, lines 16–51, pruning a larger possible set at identical cop positions is valid because every future update preserves inclusion. Reordering cops preserves legal simultaneous moves. |
| 98 | **CORRECT — COMPUTED** | All subsets for \((d,n)=(1,8),(2,2),(2,3),(2,4),(3,2),(4,2)\), including empty and full subsets. |
| 99 | **CORRECT — COMPUTED** | For \(d=1,\ldots,6\) the maximum tested \(k\) was respectively \(9,12,12,7,5,4\). The search uses full additions totaling \(k\). Padding smaller additions and sorting preserves componentwise domination after dropping a largest entry. The test certifies attainment for this reset rule. |
| 100 | **CORRECT — COMPUTED** | Reproduced 600 walks of 60 rounds per listed pair, with failure of the cyclic-reset control at round 6. The checker tests both the old and the new robber positions. |
| 101–103 | **CORRECT — COMPUTED** | Reproduced the five unseen-set experiments. The finite samples illustrate the invariant. The proof for arbitrary plays is at lines 81–89. |

## 5. Prior work and dependence on known results

### The order bound follows quickly from a published argument

**PROVED implication, lines 75–89 and 113.** Bonato, Marbach, Marcoux and Nir, *The \(k\)-Visibility Localization Game*, Theorem 5, give
\[
\mathrm{prox}_\ell(G)>\frac{\Phi_V(G)}{\Delta_\ell(G)}
\]
for the proximity game, with \(\Phi_V\) the maximum over set sizes of the minimum external vertex boundary and \(\Delta_\ell\) the largest closed \(\ell\)-ball size. Probes may be placed freely. The theorem's proof uses the same expansion obstruction. [Definitions and Theorem 5, pp. 2–6](https://arxiv.org/pdf/2311.01582v1)

To transfer the result, let \(C_0,C_1,\ldots\) be the \(k\)-cop schedule along the no-sighting branch. In probe round \(t\), use at most \(2k\) probes on \(C_t\cup C_{t+1}\). A robber avoiding them is safe at the original robber position both after its choice at time \(t\) and after the next cop move. Successive probe positions of the robber are legal consecutive positions in the original game. Thus
\[
2c'_\ell(G)\ge\mathrm{prox}_\ell(G).
\]
For \(H(d,n)\), \(\Delta_\ell=B\). Line 81 at \(|A|=\lfloor N/2\rfloor\) gives
\[
\Phi_V\ge\frac{\lfloor N^2/4\rfloor}{dN}.
\]
For even \(N\) this already gives \(c'_\ell>N/(8dB)\). For odd \(N\) one can recover the precise stated constant without any rounding assumption. If \(kB<N/(8d)\), then \(8dkB\le N-1\), whence
\[
2kB\le\frac{N-1}{4d}<\frac{N^2-1}{4dN}\le\Phi_V.
\]
This excludes \(k\) by the same theorem. Alternatively, the report's own recurrence avoids parity entirely.

Thus **Theorem 2 is a routine consequence of known general machinery** with an elementary Hamming-graph estimate. The source explicitly suggests isoperimetry. The direct covering upper bound is immediate. I would add the proximity-game reference at lines 111–117.

### The harmonic argument

The counter lemma belongs to the classical process in which an adversary distributes a bounded amount of water among cups and a player empties a fullest cup. Bender et al., *The Minimum Backlog Problem*, Lemmas 3.1 and 4.1, credit Dietz and Sleator and give the same argument with sums of the largest loads. Their proof explains the harmonic averaging. The integral floors in the report give more information at finite \(k\). [Bender et al., §§3–4](https://arxiv.org/pdf/0804.4819)

The harmonic estimate by itself is standard. Applying it here requires recognizing the coordinate load budget, then converting the reset schedule to a legal walk using overlapping forbidden-symbol intervals. I found no implication of Theorem 1 from the source's Theorem 4.6 alone. The three-dimensional exact result above uses anticipation beyond the largest-counter rule.

### Literature and repository search

Search date **26 December 2026 JST**. I made no novelty determination.

- **Source and citations.** I searched the exact title, identifier, authors, “limited visibility,” “seeing cop number,” “Hamming graphs,” “robber,” “Conjecture 4.7,” “isoperimetric,” and harmonic/coefficient terms in web and scholarly search. The OpenAlex source record returned one citation in 2026. Its citing-work list was rate-limited, Semantic Scholar returned HTTP 429, and the OpenAIRE record and OpenCitations DOI lookup gave zero indexed citations. I could not independently identify the one OpenAlex citer. The frozen report's characterization of its Semantic Scholar result at line 111 therefore remains **unverified**. The related paper by Bašić et al. credits a Hamming construction by personal communication in reference [30], concerning the capture-versus-seeing gap. [OpenAlex record](https://openalex.org/W4414762950) · [Bašić et al., discussion after Corollary 7 and reference 30](https://arxiv.org/pdf/2507.00941)
- **Later author papers.** I checked the two authors' DataCite records and later joint work on directional localization, plus Kinnersley's work on damage and burning. The directional game uses directional probes. The damage paper studies other objectives on Hamming graphs. The burning paper concerns graph products. I found no coefficient for the seeing game in these papers. [Directional localization](https://arxiv.org/abs/2609.01745) · [Damage number](https://arxiv.org/abs/2608.15226) · [Burning game](https://arxiv.org/abs/2609.38255)
- **DataCite.** I queried `limited visibility` with `robbers`, `limited-visibility` with `cops`, `Hamming graphs` with `robber` and with `visibility`, `Hamming` with `cop number` and with `seeing` plus `robber`, and `zero-visibility` with `cop number`. I also queried `He, Zixuan` with `cops`, `robber`, `visibility`, `Hamming`, `Hamming graphs`, `Jones`, `Kinnersley`, and both surnames together. Each of those name conjunctions returned zero. The author queries included `Kinnersley, William*` and `Jones, John` with the graph/game terms. I found no matching resolution in the returned records. [DataCite source record](https://commons.datacite.org/doi.org/10.48550/arxiv.2509.05196)
- **GitHub.** I attempted the requested `gh api` code search for `2509.05196` with explicit GET. The CLI could not connect, and the connected code search and REST search were rate-limited. Global issue and PR searches by number, title, visibility, Hamming and author terms found a related preregistration about directional localization on the hypercube. The issue cites the visibility paper as background. I found no solution there. The requested unsolved-science issue searches and open-math-agents PR searches yielded no matching settlement. [Related issue 24515](https://github.com/the-omega-institute/trureturing/issues/24515)
- **Repository coverage.** I searched available contents of trureturing, open-math-agents including the local `upstream/main`, kiwi-math-slopdrop, open-math-swarm, unsolved-science and formal-papers-2025. The open-math-swarm hit in `cloud/batches/e031.json` is title and abstract metadata. I also checked the visible project listings and READMEs for `blakestone-x/math` and `aomussi/ai-math-open-problems`, and the available formal-papers-2026 and formalization repository path lists. The 2026 recursive tree was truncated during September. The live code-search failure limits conclusions about all of these repositories.

**Lines 111–117 — GAP in literature coverage, repairable.** The report already disclaims novelty. Add the proximity theorem and the cup-emptying antecedent, and keep the limits of the citation and code searches explicit. I found no verified earlier determination of the coefficient for \(d\ge3\) in the material I could inspect.

## 6. Recommended disposition

**Accept the mathematical claims in lines 33, 63, 67 and 75.** Revise lines 35, 37 and 107 to distinguish exact values from leading terms, include the existence argument, and replace the three-dimensional interval of possible coefficients by the exact formula proved above. At line 45 allow the robber to retain the old symbol. At lines 111–117 credit the general isoperimetric and counter arguments.

The frozen proofs settle the first question affirmatively in the stated range and the second negatively for every fixed \(d\ge3\). They also refute the weaker relative-error assertion in Conjecture 4.7 for each such dimension. The coefficient question left by this review concerns **\(d\ge4\)**.
