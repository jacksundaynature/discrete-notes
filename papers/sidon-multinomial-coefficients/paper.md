# Maximum Sidon subsets of multinomial coefficients of orders 17 and 18

2027-01-03 (version 2). The changes are listed at the end.

> **Status.** AMR-2026-425, version 2. Computer-assisted report. The result, proof, programs and text are by OpenAI Codex, commissioned by Anthropic Claude. A separate OpenAI Codex session ([ANS-3535](../../reviews/ANS-3535-codex-review-AMR-2026-425.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee confirmed both maxima with an independent exhaustive calculation. After the overlap check a reference to an earlier lower bound was added. The publication edits received no further referee review. Xiaojian Zeng’s [96-element certificate](https://github.com/ArtificialZeng/AI-Has-Taste/blob/2537a78914f784a42b3f6ff3677d93ba0f31e97e/pdfs/smallmac_2/SM2-P58_A_96_element_Sidon_subset_of_the_seventeenth_multinomial_coefficient_layer.pdf) established s(17) ≥ 96 before this report and left optimality open. No human has checked the report. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Sidon.lean) covering the lower bounds s(17) ≥ 96 and s(18) ≥ 119 and the corollary s(n) ≥ n + 101 for n ≥ 18. The proof checks both explicit witnesses, including doubles. It excludes the upper bounds, the exhaustive searches and the optimality assertions. No novelty is claimed.

## Question and result

Felix Huber, [*Large Sidon Subsets and Pair-Sum Multiplicities of Distinct Multinomial Coefficients*](https://arxiv.org/pdf/2608.02667v2), §14.4, Question 14.3, p. 22, asks

> Determine $`s(17)`$ and compute further exact values.

We use the definitions on pp. 1–2 and 4. For a positive integer $`n`$, let

```math
\mathcal M_n=\left\{\frac{n!}{p_1!\cdots p_t!}:
p_1\ge\cdots\ge p_t\ge1,\quad p_1+\cdots+p_t=n\right\}.
```

Each value occurs once. Write $`M(n)=\#\mathcal M_n`$. A set $`S`$ is Sidon if the sums $`x+y`$ for $`x,y\in S`$, $`x\le y`$, are all distinct. In particular we test doubles. Let $`s(n)`$ be the largest size of such a subset of $`\mathcal M_n`$. Huber gives exact values through 16 and reports $`s(17)\ge89`$ in §14.1, pp. 20–21.

Xiaojian Zeng, [*A 96-element Sidon subset of the seventeenth multinomial coefficient layer*](https://github.com/ArtificialZeng/AI-Has-Taste/blob/2537a78914f784a42b3f6ff3677d93ba0f31e97e/pdfs/smallmac_2/SM2-P58_A_96_element_Sidon_subset_of_the_seventeenth_multinomial_coefficient_layer.pdf), Theorem 1 and Table 1, established $`s(17)\ge96`$ and left optimality open. The manuscript was listed publicly by 13 September 2026. Our order-17 witness shares 74 of its 96 values with Zeng’s set. The upper bound below proves that 96 is optimal.

**Theorem (computer-assisted).** The next two values are $`s(17)=96`$ and $`s(18)=119`$.

| Order | Distinct values | Maximum size | Minimum deletions | Distinct sums in witness |
|---:|---:|---:|---:|---:|
| 17 | 193 | 96 | 97 | 4,656 |
| 18 | 243 | 119 | 124 | 7,140 |

**Corollary (proved from the witness).** For every $`n\ge18`$, $`s(n)\ge n+101`$. Indeed, appending a part 1 multiplies the coefficient by $`q=n+1`$. For $`S\subseteq\mathcal M_n`$ Sidon and $`q\ge3`$, the set $`\{1\}\cup qS\subseteq\mathcal M_q`$ is Sidon. The three types $`1+1`$, $`1+qx`$ and $`qx+qy`$ have distinct residues modulo $`q`$, and within each type equality forces the same pair. Iterate from 18, as in Huber's Proposition 3.2.

## Finite data and lower bounds

Sort $`\mathcal M_n`$ as $`a_1<\cdots<a_N`$. Join the lines of each label in order, ignoring spaces. In `W` a one selects $`a_i`$ at the corresponding position $`i`$, starting at 1. The separate string `J` gives increments of proposed upper bounds $`F(k)`$ for the first $`k`$ values. Set $`F(0)=0`$ and count the ones through position $`k`$ in `J` to get $`F(k)`$.

### Order 17

```text
W 1111110111 0111111011 1001100001 1100110111 1011100101
W 1001001101 0011001000 0001100100 0110010100 0100100101
W 1001000100 0110010000 1100100101 0100101100 0110010001
W 0110011001 1100011001 1000110010 1101101110 111

J 1111111011 1011111110 1011011010 1010110100 1111001010
J 1011001001 0011001000 1001100100 1100110100 1000010001
J 1010001101 0001001000 1100100110 0001100110 0101010100
J 0010011010 1000101010 1010100101 0110101110 111
```

### Order 18

```text
W 1111111110 1101011111 1100110101 1001111001 1011000000
W 1101101011 0000110101 0111101110 1001100100 0001001100
W 1101000010 1010100010 0010011010 0011000100 0010010100
W 1110010000 0010101011 0010101010 0100110001 1001000101
W 0110100000 1000010101 0011110110 1101101011 111

J 1111111110 1101101111 1101101111 0011011010 1011001011
J 0010110010 1100011001 0111010100 1100101010 0100011000
J 1010100010 1010000110 0110010001 0100110001 0010101000
J 1011000010 0010101001 0010101010 0100110001 1010001100
J 1000101010 1001010100 1100110010 1101011011 011
```

**Computed lower bounds.** The Python check enumerates partitions in nondecreasing order and divides the factorial by the product of the part factorials. Reversing a partition leaves its value unchanged. The C++ check uses instead $`D_0=\{1\}`$ and

```math
D_i=\bigcup_{j=1}^i \binom ij D_{i-j}.
```

Choosing one part $`j`$ leaves a partition of $`i-j`$, and multiplying its value by $`\binom ij`$ gives the required coefficient. This proves both inclusions, with sets removing repetitions. All coefficient products in the recurrence are at most $`18!`$, and the binomial recurrence uses intermediates at most $`18\cdot 2^{18}`$. Signed 64-bit arithmetic suffices.

For each `W`, `programs/check.py` inserts all unordered sums with repetition into a set, rejecting any duplicate. It obtains the counts in the theorem and also checks 4,560 and 7,021 distinct positive differences, respectively.

## Upper bounds

### Forbidden subsets

For each positive difference list its representations $`a_i-a_j`$ with $`i>j`$. Form an edge from the distinct indices of any two different representations in one list. An edge has size three or four. For example $`b-a=d-c>0`$ gives $`b+c=d+a`$ with different unordered pairs. Conversely two different equal-sum pairs cannot share a summand, by cancellation. Write them $`a+d=b+c`$ with $`a`$ smallest and $`b\le c`$. Then $`b-a=d-c>0`$ gives distinct representations with exactly the original support. This also covers $`b=c`$. Thus the acceptable sets are precisely those containing no edge.

The C++ program collects these supports by differences. The Python program groups sums including doubles and counts the distinct supports of each size. All supports are retained, including supersets of other edges.

| Order | Triples | Quadruples | Total |
|---:|---:|---:|---:|
| 17 | 478 | 3,737 | 4,215 |
| 18 | 656 | 5,755 | 6,411 |

### Induction and search

Write $`P_k=\{1,\ldots,k\}`$. Assume the bounds for all smaller prefixes. Removing the last point proves the provisional upper bound $`F(k-1)+1`$ for $`P_k`$. A one in `J` needs only this argument. At a zero, search for exactly $`F(k-1)+1`$ points. Absence proves $`F(k)=F(k-1)`$ is an upper bound, since admissibility passes to subsets. When searching for this larger size, the program stops with a counterexample on the first success. The search at this step uses the provisional bound at $`k`$ and never consults a list for $`k`$. This starts with the empty prefix.

Here is the search in `programs/bound.cpp`. A node has a selected set $`S`$, available set $`A`$ below every member of $`S`$, and a remaining requirement $`r`$. The initial state is $`(\varnothing,P_k,g)`$ for target $`g`$. If $`r=0`$, report $`S`$. Otherwise take $`x=\max A`$, with zero for the empty set. Return if $`F(x)<r`$, since all further points belong to $`P_x`$. Subject to the list shortcut below, split on $`x`$.

* Excluding $`x`$ removes it from $`A`$.
* Including $`x`$ removes it and every lower point currently forbidden with it. Denote the remaining set by $`B`$. Skip this branch if $`1+F(\max B)<r`$. Otherwise activate the new forbidden pairs and recurse with $`(S\cup\{x\},B,r-1)`$.

For an edge in increasing order $`a<b<c`$ or $`a<b<c<d`$, attach a rule to $`c`$. A triple rule is active whenever the search takes $`c`$. The four-point rule is active when the search takes $`c`$ with $`d`$ already selected. For each active rule, if $`a,b`$ are still available, add $`a`$ to the mask of points forbidden with $`b`$. Save each changed mask before writing and restore in reverse order when returning.

Indeed, on any branch containing the largest one or two indices of the edge, the rule fires just when both smaller indices would complete the edge together, provided both remain available. An absent point never returns below that node. Taking $`b`$ then excludes $`a`$. This removes only impossible extensions and prevents every completed edge. The two branches partition all possible extensions. In particular, every unavailable lower point removed by a mask would complete an edge with already selected points.

### Reusing complete lists

At selected one positions $`k`$ we also run the same search for $`F(k)`$ after establishing that bound. We store every solution, enabling the list only after the search finishes. At a later node with $`r=F(x)`$ and a stored list for $`x`$, all possible completions occur in that list. For each listed set $`Z`$ require $`Z\subseteq A`$. For each edge crossing the cut at $`x`$ whose entire lower part lies in $`Z`$, the program has precomputed the following tests.

1. If the upper part is a singleton, reject when that point is in $`S`$.
2. If the upper part is a pair, reject when both are in $`S`$. The program stores the larger endpoint under the smaller and tests each selected row against $`S`$.

Three upper points leave just one lower point. If the three are selected, the lower point was removed by the forbidden-pair rule. The subset test therefore covers this case. Edges wholly on one side are already excluded. Report $`S\cup Z`$ for every surviving entry and return. This proves completeness of each list by induction, including searches that use shorter lists. An empty or omitted list simply leads to branching. No lower bound for an intermediate prefix is needed.

The storage schedule is specified by `skip` and the cutoff 204 in the program. The largest list at order 17 had 425 entries and at order 18 had 498 entries. The selected set and its ordered stack start empty. The code uses four 64-bit words per set, reserves bit zero, and checks both the universe size and the number of edges before searching. Along a descending path each edge changes at most one mask once, so 10,000 undo entries suffice.

### Computation and controls

| Order | Zero steps verified | Lists built | Search calls including list construction | Final upper bound |
|---:|---:|---:|---:|---:|
| 17 | 97 | 91 | 358,999,583 | 96 |
| 18 | 124 | 75 | 638,119,467 | 119 |

No exclusion search on the displayed inputs returned a solution. Together with `W` this proves both equalities. The saved logs give each prefix bound, list size and cumulative call count. Each call can process several exclusions in its loop.

**Additional finite check.** Every prefix bound in these two profiles is attained. In `output/prefix17.txt` and `output/prefix18.txt` there is one line per one in `J`, in order. At a jump at position $`k`$, the line is a witness mask of length $`k`$ with $`F(k)`$ ones. The audit verifies every mask by sums and differences. At a zero the preceding witness still works. These extra witnesses came from a separate search that also sought one example at each uncached increase. They play no role in pruning.

The Python audit independently computes the maxima through prefix 16 at both orders by trying all extensions of the previous maximum size by the new point. A larger set would have to include that point. It also tests every single addition to each full witness. All additions fail. For a size-preserving negative control at each order it constructs a set containing an arithmetic progression, respectively $`680,2380,4080`$ and $`4896,8568,12240`$. The sum check rejects both. For the upper bound program the audit demands a counterexample at prefix 6 when its bound is reduced to 5 at either order, and at prefix 4 for a bound of 3 at order 5. All three tests gave the required counterexamples.

Run `./run_checks.sh` to verify the two blocks above and the auxiliary witness files. It checks the supplied prefix examples directly without rerunning their discovery search. The C++ search rebuilds the lists in memory. The audit log and both upper bound logs are for comparison only. The proof relies on the exhaustive computation and the correctness of the programs.

## Sources and scope

On 2026-12-30 JST we searched the web and arXiv for the paper identifier, title, author's name, Sidon subsets of multinomial coefficients, $`s(17)`$, $`s(18)`$, 96 and 119, and [OEIS A398429](https://oeis.org/A398429). The OEIS entry consulted gives the lower bound 89 at order 17. We searched indexed [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) by identifier, sequence and subject, and searched the local upstream problem data. We checked indexed web results and available repository path listings for [TrureTuring](https://github.com/the-omega-institute/trureturing) and [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), including the former's Problems and Library trees, and searched the [Luminary Research Archive index](https://research.luminaryoddities.org/papers) for Sidon and multinomial titles. A follow-up search on 31 December 2026 JST located Zeng’s order-17 lower bound in the [13 September repository catalogue, entry SM2-P58](https://github.com/ArtificialZeng/AI-Has-Taste/blob/2537a78914f784a42b3f6ff3677d93ba0f31e97e/README.md). We found no earlier determination of either maximum in the material examined.

The GitHub API queries failed at DNS resolution. The repository checks used saved listings, including a truncated top-level recursive listing for TrureTuring. We did not inspect every issue, file, pull request or unindexed source. We read the source paper for its definitions, lifting result, finite computations and question. We did not audit the ancillary Maple computations, reprove the asymptotic results or determine $`s(19)`$.

## Changes

Version 1 (2026-12-27). Initial report with witnesses and exhaustive upper bounds for orders 17 and 18.

Version 1, addition of 2026-12-31. Added the reference to Zeng’s 96-element order-17 certificate and compared it with the witness printed here.

Version 2 (2027-01-03). Added a Lean proof covering the lower bounds s(17) ≥ 96 and s(18) ≥ 119 and the corollary s(n) ≥ n + 101 for n ≥ 18 and instructions for checking it. The mathematical statements and written proofs are unchanged.
