# ANS-812 — Referee report on the Kravitz finite-window computation

> Editorial note (not part of the review): the review is about a working note, which is now Sections 1 to 4 of AMR-2026-106 in extended form; the line numbers belong to the note and to the first version of the programs. The Lean files were not part of it. In this copy only the number in the title is replaced. The missing input checks of `first.cpp` were added. The files of the reviewer are not in this repository.

**Overall verdict: CORRECT as a computer-assisted proof of \(f(462)=126\), and CORRECT for Corollary 2(a), (b), and (c).** Both supplied programs reproduced all 462 table entries from their respective initial conditions. I found no unsound pruning rule under the parameters used.

Two qualifications remain:

- **GAP in input validation:** `first.cpp` accepts zero workers and can then report a false negative. This does not affect the completed one-worker reproductions.
- **GAP in priority verification:** I identified the Proc. AMS publication, but could not retrieve its published text or abstract. Whether that version already proves 126 or \(3/11\) remains unverified.

**Final verification:** 2026-12-26, 11:28:00 JST.

Here, **PROVED** denotes an argument supplied below; **NUMERICAL** denotes a completed computation with its range stated. Incomplete solver attempts are identified separately.

## 1. Comparison with the source — CORRECT

`NOTE.md:7` correctly identifies
\[
f(n)=\Delta_{42,0}(\{0,\ldots,n-1\}).
\]
The integer definition in Section 3 of [Lev–Matolcsi–Pach–Varga, arXiv v1](https://arxiv.org/html/2510.16522v1#S3) maximizes \(|X|\) subject to \(X\subseteq Y\) and \(42\notin X+X-2X\). Repeated variables are allowed. The same section explicitly conjectures the value 126 for the 462-point window and states the conditional consequence \(3/11\).

The distinction between unrestricted and distinct variables is essential. **PROVED:** for \(d=2h>0\), an admissible set cannot contain a pair at distance \(h\) or \(2h\), since
\[
(a+h)+(a+h)-2a=2h,\qquad
(a+2h)+a-2a=2h.
\]
Thus the exclusions of differences 21 and 42 are required.

**PROVED lower bounds (`NOTE.md:19`).** Both constructions are correct:

1. Let
   \[
   B=\{x\in\mathbb Z:x\bmod11\in\{0,4,8\}\}.
   \]
   Writing \(\{0,4,8\}=4\{0,1,2\}\), its expression set modulo 11 is contained in \(4[-4,4]\). This misses \(42\equiv9\pmod{11}\), because \(4^{-1}42\equiv5\pmod{11}\). Its intersections with the windows of lengths 462 and 308 have respectively 126 and 84 elements.

2. The six blocks
   \[
   \bigcup_{j=0}^{5}\{83j,\ldots,83j+20\}
   \]
   have 126 elements and lie in \([0,435]\). Every expression \(x+y-2z\) belongs to \(83k+[-40,40]\) for some integer \(k\); none of these intervals contains 42.

The passage to every prime \(p\ge11\), including primes smaller than the window, requires the periodic lifting argument in item 4. Merely viewing the window as an injective subset of \(\mathbb F_p\) would not cover those primes.

## 2. Independent computations and reproduction — CORRECT, with stated limits

### Independent program written before inspecting the supplied programs

Before opening `first.cpp` or `second.cpp`, I wrote `independent.py` directly from the definition. It had already completed all cases \(1\le d\le6,\ 1\le n\le42\), and reached \(n=98\) for \(d=42\), before that inspection.

It generates every forbidden support
\[
E=\{x,y,z\},\qquad x+y-2z=d,
\]
deduplicating repeated vertices, and solves the binary integer program
\[
\max\sum_{v=0}^{n-1}b_v,\qquad
\sum_{v\in E}b_v\le |E|-1.
\]
Thus repeated-variable solutions produce two-vertex constraints. This model uses no supplied table, endpoint forcing, greedy bound, or marking formulas.

The implementation used Python 3.9.6 and SciPy 1.13.1, with one HiGHS thread.

**NUMERICAL results:**

| Range or instance | Result |
|---|---|
| Every \(d=1,\ldots,6\), every \(n=1,\ldots,42\) | All 252 optimizations completed |
| Every \(d=1,\ldots,6\), every \(n=1,\ldots,16\) | Also matched literal enumeration of all subsets |
| \(d=42,\ n=1,\ldots,113\) | All completed and matched the supplied table |
| \(d=42,\ n=116,\ldots,119\) | All completed and matched |
| \(d=42,\ n=187\) | Completed: \(f(187)=63\), approximately 62.3 seconds |
| \(d=42,\ n=114,115,120,\ldots,160\) | Two-second limits reached; no optimality conclusion |

The larger attempts each had a 90-second limit:

| \(n\) | Feasible size found | Solver upper bound, approximately | Outcome |
|---:|---:|---:|---|
| 229 | 60 | 80 | Time limit |
| 270 | 64 | 94 | Time limit |
| 308 | 79 | 105 | Time limit |
| 462 | 98 | 159 | Time limit |

These are incomplete solver results, **not** values of \(f(n)\). In particular, this method did not independently establish the upper bounds at 308 or 462. Total recorded MILP solver time was approximately 538.9 seconds.

### Additional independent exact enumeration for smaller \(d\)

I also wrote `exact_hypergraph.cpp`. It generates forbidden supports from the defining equation and performs integer include/exclude enumeration. It uses neither the table nor the greedy bound nor endpoint forcing.

**NUMERICAL:** all 252 cases
\[
1\le d\le6,\qquad1\le n\le42
\]
completed, matched the MILP results, and returned legal witnesses. The combined enumeration visited 2,029,874 nodes.

At \(n=42\), the maxima were:

| \(d\) | 1 | 2 | 3 | 4 | 5 | 6 |
|---:|---:|---:|---:|---:|---:|---:|
| Maximum | 21 | 14 | 21 | 14 | 21 | 12 |

This independently reproduces the source’s smaller case \(\Delta_{6,0}([0,41])=12\).

### Complete reproduction of the supplied computation

The SHA-256 of `SHA256SUMS` was
```text
a3065df3990b5478ba97d8385d23b406e4010e345fa6b249afd5a0679fa23b8e
```
and all seven listed file hashes matched.

Using Apple clang 17.0.0 with `-O3 -std=c++17 -pthread`, I ran:

- `first.cpp` sequentially through \(n=462\), constructing its bounds file from the initial entry \(f(1)=1\), with **one worker and split depth 4**;
- `second.cpp` through \(n=462\), constructing its own array from zero.

**NUMERICAL:**

| Program | Completed result | Recorded nodes |
|---|---|---:|
| First | All 462 entries matched exactly | 662,165,748 |
| Second | All 462 entries matched exactly | 441,532,725 |

The first reproduction, including compilation, took approximately 45.9 seconds; the second took approximately 144.0 additional seconds.

I directly checked all 462 frozen witnesses and all 462 newly generated witnesses against the equation. All 924 passed. In particular,
\[
\boxed{f(308)=84,\qquad f(462)=126.}
\]

The reproduced table has \(11f(n)=3n\) exactly at
\[
n=308,385,396,407,462,
\]
and no entry with \(11f(n)<3n\).

The main supporting artifacts are `independent.py`, `independent.jsonl`, `exact_hypergraph.cpp`, `exact_hypergraph.txt`, `reproduce.py`, `first_runs.log`, `reproduced_table.txt`, `reproduced_sets.txt`, and `verify_review.py`, all in the designated working folder.

## 3. Pruning proof and source-code audit

### 3.1 The pruning inequality — CORRECT, PROVED

The rule in `NOTE.md:23–27` is
\[
s+g(i,m)+f(n-m)<K.
\]

Let \(S\) be the selected prefix, \(|S|=s\), with all future selections at least \(i\). A completion splits into:

- selected elements already in \(S\);
- future elements in \([i,m)\);
- future elements in \([m,n)\).

The middle part consists of unmarked positions and avoids differences \(h,2h\), so it has at most \(g(i,m)\) elements. Translation invariance bounds the final part by \(f(n-m)\). Consequently the displayed sum is an upper bound on every completion.

Ignoring additional triple constraints in the middle part only enlarges this bound. A cut is therefore safe when the bound is **strictly** below \(K\). Equality must remain searchable.

### 3.2 Greedy computation of every \(g(i,m)\) — CORRECT, PROVED

Within one residue class modulo \(h\), write positions in increasing order. Selected chain indices must differ by at least three.

Among currently available positions, selecting the earliest one is optimal: replace the first selected position of any solution by the earliest available position. Every later selected position remains sufficiently far away. Repeating this exchange proves greedy optimality.

The argument applies to every initial segment. Hence one left-to-right greedy run computes the optimum for **all prefix endpoints simultaneously**, even with arbitrary marked positions.

**NUMERICAL component check:** I compared greedy selection with an independent dynamic program for all \(2^{22}=4,194,304\) availability masks on a 22-position chain, at all 22 prefixes: **92,274,688 comparisons, all passing**. Length 22 covers the longest residue chain in the actual 462-point window.

### 3.3 Forcing both endpoints — CORRECT, PROVED

For the target
\[
K=f(n-1)+1,
\]
a target set omitting 0 lies in \([1,n)\), and one omitting \(n-1\) lies in \([0,n-1)\). Either would contradict the established bound \(f(n-1)\).

This justifies both endpoint restrictions. It does **not** justify forcing endpoints for arbitrary maximum sets on plateau entries; neither driver makes that assumption.

### 3.4 Marking only larger positions — CORRECT, PROVED

For \(d>0\), the largest element of a forbidden triple cannot occur solely in the role of \(z\), since
\[
x+y=2z+d
\]
implies \(\max(x,y)>z\).

For two selected values \(w<v\), the possible future completions are therefore
\[
d-v+2w,\qquad d-w+2v.
\]
The alternative \(z=(w+v-d)/2\) is smaller than \(v\), so it supplies no future position. Repeated-variable cases additionally prohibit \(v+h\) and \(v+2h\).

At the first hypothetical invalid selection, the remaining vertices of its forbidden support were already selected, so that selection would already have been marked. Marking only future positions is sufficient.

### 3.5 `first.cpp`, line by line

| Lines | Verdict | Audit |
|---|---|---|
| 1–3 | **CORRECT with preconditions** | The decision problem and required prior bounds describe the actual invocation. Input validation is incomplete; see below. |
| 4–13 | **CORRECT** | Headers introduce no substantive issue. |
| 14–18 | **CORRECT for the run** | The 512-bit representation covers \(n=462\); shifts and masks are valid for \(h=21\). |
| 19–20 | **CORRECT** | State contains the selected prefix and forbidden-position mask. |
| 21–22 | **CORRECT** | Success, exhaustion, suffix bound, and skipping marked candidates are sound. |
| 23 | **CORRECT** | Each bit lane follows a residue class. Excluding the preceding two selected blocks implements greedy spacing. Testing only block endpoints supplies valid, possibly weaker, bounds. |
| 24–25 | **CORRECT** | Marks repeated-variable exclusions and all relevant completions. The average expression is harmless redundancy because its future-position guard rejects it. |
| 26 | **CORRECT** | Rejects branches that make the mandatory final endpoint unavailable. |
| 27–28 | **CORRECT** | Queued nodes preserve the state after selection. Positive-worker processing covers every queued branch needed for a negative decision. |
| 29–30 | **CORRECT** | Loop continuation supplies exclusion branches; only the root’s zero-exclusion branch is suppressed. |
| 31–33 | **CORRECT for actual inputs; input-validation GAP** | The actual bounds fit the arrays. Setting \(f[n]=K\) is safe: the unproved entry is used only in the root comparison \(K<K\). Every substantive suffix entry is earlier and established. |
| 34–35 | **CORRECT with positive workers** | Queue construction precedes worker execution; task allocation is atomic and shared updates are protected. |
| 36 | **CORRECT** | Exit status reports the decision under those preconditions. |

**NUMERICAL implementation checks:** 1,540,700 cross-word extraction comparisons passed under address/undefined-behavior sanitizers. Sanitized searches at \((h,n,K)=(21,142,43)\) and \((21,146,43)\) returned the expected negative and positive decisions with no sanitizer diagnostics.

**Input-contract GAP, with a WRONG output.** Lines 31 and 35 accept zero workers. With the correct prefix table \(f(1)=1,f(2)=2,f(3)=3\),
```text
./first 21 4 4 zero_thread_table.txt 0 4
```
returned `none`, exit 0, although \(\{0,1,2,3\}\) is admissible. It queued one branch and processed none. One worker returned that set.

Repair: reject nonpositive worker counts before searching. Argument count, file opening, and numeric ranges should likewise be checked before use. The frozen one-worker computations do not encounter this defect.

### 3.6 `second.cpp`, line by line

| Lines | Verdict | Audit |
|---|---|---|
| 1–6 | **CORRECT** | Problem description and headers match the intended task. |
| 7–8 | **CORRECT** | State is adequate; `legal` checks distinct set entries, range, and every triple, including repetitions. |
| 9 | **CORRECT** | Zero remaining need is a successful completion. |
| 10–12 | **CORRECT** | Greedy counts give the proved prefix bounds. Breaking when the count reaches `need` is safe: later prefix bounds cannot fall below `need`. |
| 13 | **CORRECT** | Enumerates all possible next values; the suffix bound justifies the early return. |
| 14–16 | **CORRECT** | Counters record repeated-variable and two-selected-value exclusions derived above. |
| 17 | **CORRECT** | Enforces endpoint availability; duplicate increments are matched by duplicate decrements during rollback. |
| 18–19 | **CORRECT** | Forces 0 only at the empty root. |
| 20–21 | **CORRECT for actual inputs** | Inductively determines the next value and retains a legal witness. The temporary `U[n]=K` has the same harmless root-only use described above. |

Generic command-line and output-file validation is absent here too, but I found no defect affecting the supplied invocation. The sanitized run \(h=3,\ N=42\) completed without diagnostics.

### 3.7 Mutation tests — completed

Nine variants were tested at \(h=1,2,3,\ n\le42\), or until the first discrepancy or rejected witness.

| Mutation | Observed result |
|---|---|
| Replace strict cuts by non-strict cuts, in either program | Wrong value already at \(n=1\) |
| Make greedy spacing require \(4h\) rather than \(3h\) | Wrong at \(h=1,n=4\): reports 1 instead of 2; \(\{0,3\}\) is a counterexample |
| Remove the completion \(d-v+2w\) from the first program | At \(h=3,n=11\), reports 5 instead of 4 and returns \(\{0,1,5,9,10\}\), containing \(1+5-2\cdot0=6\) |
| Remove the same completion from the second program | Its internal checker rejects a witness at \(h=3,n=10\) |
| Remove both endpoint restrictions, in either program | All tested values unchanged |
| Remove the greedy cuts from the second program | All tested values unchanged |

The first three tests detect underestimation or missing constraints. The last two confirm agreement with weaker searches over the stated small range.

### 3.8 Driver and witness checker — CORRECT in context

`run.sh:5–8` constructs the first table without assuming the supplied table and compares it afterward; the second program builds its own bounds. My reproduction used the same dependencies with one worker.

`check_sets.py:4–9` correctly checks witnesses from the definition. Its final “every extra position creates a solution” test establishes **maximality**, not maximum cardinality. The upper bound comes from exhaustive search.

The historical auxiliary runs and six-thread benchmark in `NOTE.md:29–31` were not all repeated. My independently completed ranges and measured reproductions are listed above.

## 4. Corollary 2 — CORRECT in all three parts

### (a) Every cyclic modulus — CORRECT, PROVED

Assume \(A\subseteq\mathbb Z_n\) and \(42\notin A+A-2A\). Define
\[
B=\{x\in\mathbb Z:x\bmod n\in A\}.
\]
An integer solution in \(B\) would reduce to a forbidden solution in \(A\). Therefore every integer interval of length 462 contains at most 126 elements of \(B\).

Sum these interval counts over starting points \(t=0,\ldots,n-1\):
\[
\sum_{t=0}^{n-1}\sum_{j=0}^{461}1_B(t+j)
=462|A|\le126n.
\]
Thus \(|A|\le3n/11\).

This proof works even when \(n<462\); repeated residues in a window are counted with multiplicity. If \(n\mid42\), the hypothesis itself forces \(A=\varnothing\).

**NUMERICAL:** complete subset enumeration for every modulus \(1\le n\le16\) also satisfied this bound.

### (b) Prime fields, including \(p=11\) — CORRECT, PROVED

The empty set is immediate. Otherwise \(0\in A+A-2A\), so a missing residue \(c\) is nonzero. For \(p\ge11\), \(42\ne0\) in \(\mathbb F_p\). Multiplying \(A\) by \(42c^{-1}\) gives an equally large set whose expression set misses 42. Part (a) applies.

At \(p=11\), \(\{0,1,2\}\) has expression set \([-4,4]\bmod11\), so equality holds:
\[
|A|=3=\frac{3p}{11}.
\]

At \(p=7\), \(\{0,1\}\) misses residues in its expression set \([-2,2]\bmod7\), but
\[
2>\frac{21}{11}.
\]
The claimed extension to \(p=7\) would therefore be **WRONG**; `NOTE.md:41` correctly identifies the exception.

**NUMERICAL:** enumeration of all subsets gave maximum Kravitz-set sizes 2 for \(p=7\) and 3 for \(p=11\).

### (c) Upper Banach density — CORRECT, PROVED

Partition an arbitrary interval of length \(L\) into \(\lfloor L/462\rfloor\) full windows and a remainder of fewer than 462 positions. Uniformly in its starting point,
\[
|A\cap[t,t+L)|
\le126\lfloor L/462\rfloor+461.
\]
Dividing by \(L\) and taking the upper Banach-density limit gives \(d^*(A)\le3/11\).

The periodic set with residues \(\{0,4,8\}\pmod{11}\) avoids 42 and has density \(3/11\), so the constant is attained.

## 5. Prior work and publication status — partially verified; priority GAP remains

Searches were performed on **2026-12-26 JST** using the requested expressions, including “Kravitz sets”, “A+A-2A”, “3/11”, “5p/18”, the arXiv identifier, and the DOI.

| Source or search | Verified finding |
|---|---|
| **arXiv:2510.16522v1** | Section 3 leaves the finite-window value conjectural, as described in item 1. |
| **Google DeepMind formalization** | [`Combinatorial.lean`, lines 953–989](https://github.com/google-deepmind/formal-papers-2025/blob/2b76adaaed316373e74e4d8467083fc1f8d8b6c7/arxiv/2510.16522/Papers/arxiv_2510_16522/Combinatorial.lean#L953-L989) defines `localMaxInt42Conjecture` as a proposition and assumes it in the conditional density theorem. That theorem requires \(p>461\). I read this text but did not compile Lean. |
| **Dániel Varga’s repository** | Its [README](https://github.com/danielvarga/kravitz_sets/blob/main/README.md) states the \(2/7\) theorem. It does not establish priority for the finite-window computation. |
| **Ju, arXiv:2612.13971** | [Theorem 1.1](https://arxiv.org/html/2612.13971v1) states the asymptotic limit \(M(p)/p\to1/4\). Its introduction attributes \(5p/18\), for \(p>7\), to Talia’s preprint. An asymptotic theorem alone does not provide the uniform finite-prime bound here. |
| **Talia’s preprint** | Located the [Project Diderot metadata](https://projectdiderot.com/papers/f1fd6e43-efe5-4b1f-a4d6-f125527d8dda), submitted 26 November 2026, identifying a stronger Kravitz-density result. The PDF was not retrieved; its proof was not checked. The numerical \(5p/18\) attribution above is from Ju. |
| **GitHub searches** | Queried `2510.16522`, `localMaxInt42Conjecture`, “Kravitz sets”, and combinations with 126 and \(3/11\). The relevant inspected formalization remains conditional. |
| **trureturing and Left to Solve** | Repository-restricted issue/code searches for the exact topic or identifier found no relevant finite-window proof among returned results. This is a bounded search, not a completeness claim. |
| **OEIS/web** | An indexed OEIS search for “Kravitz sets” did not identify a relevant entry. Broader web searches located the sources above. |
| **DataCite** | API and search-page retrieval attempts failed. A direct API attempt also failed at hostname resolution. **No completed DataCite result set was obtained**, so no negative search conclusion is justified. |
| **Native arXiv search** | Search-page retrieval failed; the two identified article pages were readable. I do not claim an exhaustive arXiv search. |

### Proc. AMS, DOI 10.1090/proc/17981

The paper and DOI are identified in the [Proc. AMS accepted-paper listing](https://www.mathjournals.org/cgi-bin/mstrack/accepted_papers/proc?active=press). However, publisher access was blocked or failed, and neither the published text nor an identifiable published abstract was retrieved. The accessible author-hosted PDF is an October 2025 preprint and cannot establish the contents of the journal version.

**GAP:** I cannot determine whether the published version already proves 126 or \(3/11\). Consequently, this review supports the mathematical correctness and reproducibility of the frozen computation, but **does not establish novelty or priority**.
