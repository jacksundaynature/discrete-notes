# ANS-665 — Referee report

**Verdict: the handwritten reduction and both SAT encodings are PROVED correct. The recorded computations support \(P_5(4)\le40\) as a computer-assisted result, with the stated unformalized checker trust assumptions. I did not independently replay the five LRAT verifications.**

The main qualification concerns the scope of the “\(5q\) barrier”: the proof establishes a barrier for the specific \(E_g\) relaxation, not a universal impossibility theorem for every method combining information from several overlapping selections of orders. Likewise, **37 is a barrier, not an established upper bound**.

References below are to the folder of the note unless another location is explicitly identified.

| Requested item | Verdict |
|---|---|
| Proposition 1(a–c) | **PROVED.** |
| Two-order \(5q\) barrier | **PROVED for the specified fixed-projection relaxation; GAP if intended universally.** |
| Three-order claim concerning 37 | **PROVED as a barrier; GAP if interpreted as establishing \(P_5(4)\le37\).** |
| Halving conditions and coverage by five triples | **PROVED.** |
| Lemma 3 and `tight2.py` | **PROVED**, with the vertex hypothesis understood from the preceding paragraph. |
| `halfsat.py` and LRAT checker logic | **PROVED** for the inputs and inference subset used. |
| Five recorded UNSAT verifications | **Computer-assisted evidence documented and internally consistent; no fresh independent replay in this review.** |
| Exploratory results toward 39 | **Correctly labelled numerical computations with unchecked certificates.** |

## 1. Proposition 1 and the limits of the method

### Proposition 1(a): PROVED

The argument at `note.md:25–27` uses the correct threshold.

Suppose the first \(g\) orders violate condition (*) with \(h=2^i\). There are then \(2^i+1\) leaves on either side of a tree edge, separated in those \(g\) orders. Applying the halving lemma to the remaining \(i\) orders leaves two leaves on either side, separated in every order. Their tree edge supplies a common quartet, a contradiction. Therefore
\[
S_{g+i}\le E_g(2^i).
\]

A useful generalization, also needed for part (c), is
\[
E_{g+i}(h)\le E_g(2^i h).
\]
Indeed, one order reduces two sets of size at least \(2t+1\) to separated subsets of size at least \(t+1\). Iterating \(i\) times reduces \(2^i h+1\) to \(h+1\), preserving all earlier separations.

### Proposition 1(b): PROVED

The blow-up argument at `note.md:29` is correct.

Replace each original leaf \(a\) by a cluster \([a]\) of exactly \(h\) leaves, contiguous in every order. An edge inside a cluster, including its attachment edge, has a side with at most \(h\) leaves and cannot violate (*).

Every other edge comes from the original tree and leaves each cluster intact. If it violates (*), the selected \(h+1\) leaves on either side meet at least two clusters. Choose two such clusters on each side. Since clusters are contiguous blocks, separation of their selected leaves in an order implies separation of the corresponding original labels. These four labels form a common quartet in the original configuration, a contradiction. Hence
\[
E_g(h)\ge hS_g.
\]

### Proposition 1(c): PROVED

The reference at `note.md:31` is valid for arbitrary positive integer \(h\), not only powers of two. Here is the full argument for the nontrivial upper bound.

Suppose a one-order configuration satisfying (*) has \(n>5h\) leaves. No edge has at least \(2h+1\) leaves on both sides: one halving step would produce \(h+1\) separated leaves on both sides.

Since \(n>4h\), every edge has exactly one side containing at most \(2h\) leaves. Orient it toward its larger side. A sink is an inner vertex whose three branch sets each contain at most \(2h\) leaves.

Scan the order until one branch \(Z\) first reaches \(h+1\) leaves. The prefix contains \(h+1\) leaves of \(Z\) and at most \(h\) from each other branch. The suffix contains at most \(h-1\) leaves of \(Z\), and (*) permits at most \(h\) leaves outside \(Z\). Thus
\[
n\le(h+1)+h+h+(h-1)+h=5h,
\]
a contradiction. Therefore \(E_1(h)\le5h\).

Combining this with the blow-up bound and the known configurations gives
\[
E_1(h)=5h,\qquad
E_2(h)=10h,\qquad
18h\le E_3(h)\le20h.
\]
For the upper bounds, use
\[
E_2(h)\le E_1(2h),\qquad E_3(h)\le E_1(4h).
\]

### Scope of the barrier: clarification required

The precise consequence of `note.md:33–41` is:

> Retain the tree and one fixed selection of \(g\) orders, and replace the remaining orders solely by condition (*) with threshold \(2^{s-g}\). The extremal size of that relaxation is \(E_g(2^{s-g})\).

For \(g=1,2\), this quantity is exactly \(5q\). For \(g=3\),
\[
E_3(2^{s-3})\ge18\cdot2^{s-3}.
\]
At \(s=4\), therefore,
\[
36\le E_3(2)\le40.
\]

Consequently this relaxation cannot establish \(P_5(4)\le36\). **It does not establish \(P_5(4)\le37\), or \(E_3(2)=36\).**

There is a **GAP** if “all information on at most two orders” is intended to cover arbitrary combinations of overlapping order selections. A witness for one \(E_g\) relaxation need not extend to a configuration satisfying the corresponding conditions for every overlapping selection simultaneously.

**Repair:** explicitly restrict the barrier statement to the fixed-projection relaxation above, and describe 37 as the smallest upper bound this argument could possibly produce, rather than an attained bound.

## 2. Halving conditions and the five count triples

### Condition (H): PROVED

The statement and proof at `note.md:48–52` are correct, including independently chosen directions.

If \(r\) selected orders separate at least \(2^{s-r}+1\) leaves of a color \(Z\) from that many leaves outside \(Z\), halving in the remaining \(s-r\) orders leaves two of each separated in every order. The edge attaching branch \(Z\) displays that quartet in the tree.

Thus (H) follows from the original quartet-avoidance condition. Adding any subset of these consequences preserves every legitimate configuration.

### The vertex reduction: PROVED

The application at `note.md:58` is valid even though the proof in 068 was originally presented under \(n\ge5q+1\).

For \(s=4\), no edge can have at least \(17\) leaves on both sides. At \(n=40>32\), orienting each edge toward its unique larger side gives an inner sink whose three branch sizes are at most \(16\). This uses only the edge obstruction and \(n>4q\).

### Lemma 3 and exhaustion: PROVED

As proved in the next section, one branch has size \(16\). Label it \(A\), and write the other sizes \(b\ge c\). Then
\[
b+c=24,\qquad b\le16,\qquad b\ge12.
\]
The five possibilities are exactly
\[
(16,16,8),\ (16,15,9),\ (16,14,10),\
(16,13,11),\ (16,12,12).
\]

Therefore the list at `note.md:71` is exhaustive. The last two triples satisfy all hypotheses needed for the structural conclusions used by `tight2.py`.

## 3. Lemma 3 and `tight2.py`

### Lemma 3: PROVED in context

The argument at `note.md:60–69` is correct. For a standalone statement, it should explicitly say that the three branches belong to an inner vertex whose branch sizes are all at most \(2q\). That hypothesis is already supplied by `note.md:58`.

In one order, let \(Z\) be the first branch to reach \(q+1\) leaves. The prefix and suffix bounds are
\[
q+1,\quad q,\quad q,\quad q-1,\quad q,
\]
where the last bound follows from (H) with \(r=1\). Their sum is \(5q=n\), so every bound is attained. In particular,
\[
|Z|=2q,
\]
and its \((q+1)\)-st leaf is at position \(3q+1\).

If the other branches have sizes below \(2q\), this first branch must be \(A\), in both the forward and reversed order. Thus the first \(3q\) and last \(3q\) positions each contain \(q\) leaves of every color.

Their intersection is \(M\). For a color of total size \(d\), inclusion-exclusion gives
\[
|Z\cap M|=2q-d,\qquad
|Z\cap L|=|Z\cap U|=d-q.
\]
These are exactly the counts at `note.md:62–63`.

For the quadrant assertion, choose \(L\) or \(U\) independently in two orders. Each chosen zone contains \(q\) leaves outside \(A\). Of the \(3q\) leaves outside \(A\), at least \(q\) therefore avoid both chosen zones.

If their intersection contained at least \(q/2+1\) leaves of \(A\), these and at least \(q\ge q/2+1\) outside leaves would violate (H) for \(r=2\). Hence each \(A\)-quadrant contains at most \(q/2\) leaves. The four quadrants partition \(A\), whose size is \(2q\), so all four counts equal \(q/2\).

### Structural encoding: PROVED

The clauses at `programs/tight2.py:44–51` correctly represent the blocks:

- `low` and `up` are disjoint.
- Their per-color counts each sum to \(2q\).
- Every low leaf precedes every non-low leaf.
- Every up leaf follows every non-up leaf.

Therefore they are precisely the first and last \(2q\) positions. The remaining \(q\) positions form \(M\), and the per-color counts agree with Lemma 3.

### Quadrant label fixing: PROVED complete

The normalization at `tight2.py:52–57` loses no legitimate configuration.

Label the \(A\)-leaves by their four quadrants in orders 0 and 1:
\[
(L,L),\ (L,U),\ (U,L),\ (U,U).
\]
Each quadrant has \(q/2\) leaves. Within each quadrant, assign labels increasingly in order 0. Independently label \(B\) and \(C\) increasingly in order 0.

These operations produce exactly the imposed units. **The program does not require all \(A\)-labels to be increasing globally in order 0**, so interleaving between different quadrants is allowed.

The loop at `tight2.py:58–63` correctly imposes all other pairwise quadrant counts. Skipping the pair \((0,1)\) is correct because its counts have already been fixed by the labeling.

### Boundary cuts and auxiliaries: PROVED

At `tight2.py:77–93`, the two cuts represent:

| Cut | Before | After |
|---|---|---|
| After \(L\), rank \(2q\) | `low` | `not low` |
| After \(M\), rank \(3q\) | `not up` | `up` |

Intersection membership is encoded by full conjunctions. The thresholds are correctly \(2^{s-r}+1\), and the opposite side is chosen independently in every selected order.

The cardinality construction at `tight2.py:35–43` correctly enforces exact counts through two upper bounds. The threshold outputs at lines 66–75 need only be forced true when their thresholds are reached. Assigning every auxiliary its actual prefix-count predicate supplies a satisfying extension for every admissible input.

Thus every legitimate configuration in either relevant count case extends to a satisfying assignment of the corresponding formula.

### Small numerical controls completed

The following checks were completed without SAT solving:

- All tournaments on **2–5 leaves**: the reduced transitivity clauses accept exactly linear orders.
- Every Boolean input assignment of lengths **1–6**, at thresholds **1 through \(n+1\)**: the threshold gadget behaves as required.
- An explicit **10-leaf, two-order color configuration** was checked directly for zero forbidden quartets, normalized, and extended to a full assignment satisfying all **6,041 clauses**, with **2,871 variables**, of the source `tight2.py` formula.

I also freshly validated the retained full assignment against all 6,041 clauses by a separate read-only check.

Artifacts are retained as `encoding/check_encoding.py`, `encoding/check_encoding.log`, `encoding/tight2_s2.cnf`, and `encoding/s2_model.txt` in the task workspace.

These controls supplement the general completeness argument. An \(s=4\) positive control is not required to establish that argument.

**Reporting defect:** `tight2.py:17–18` always exits successfully after printing the forbidden-quartet count. Interpreting exit status zero as acceptance would be **FALSE**. It should return failure when the count is positive. This does not affect the main UNSAT argument.

## 4. `halfsat.py`, the checker, and recorded verification

### `halfsat.py`: PROVED

The important encoding points are correct:

| Source | Finding |
|---|---|
| `halfsat.py:9–11,27–29` | Pair variables and the two clauses per triple correctly encode linear orders. |
| `halfsat.py:30–32` | Sorting labels within colors in order 0 and independently reversing other orders loses no configuration. |
| `halfsat.py:34–42` | Quartet-avoidance clauses cover all orientations; duplicate elimination removes only equivalent cases. |
| `halfsat.py:44–54` | One-way threshold outputs suffice, with canonical actual-count assignments establishing completeness. |
| `halfsat.py:55–65` | Membership sets contain exactly \(t\) leaves and are precisely the rank-\(t\) prefixes. |
| `halfsat.py:66–90` | Intersection membership, opposite sides, and halving thresholds are correct. |

The invocation at `programs/verify40.sh:6` matches `note.md:73`: all cuts for \(r=1\), ranks \(16,20,24\) for \(r=2,3\), and no additional \(r=4\) cuts. Omitting other cuts weakens the formula and cannot cause an invalid UNSAT exclusion.

### LRAT checker: PROVED sound for its supported subset

The checker is byte-identical to the checker reviewed in ANS-648.

The logic at `programs/lratcheck.cpp:19–26` is sound for the well-formed generated inputs and its supported positive-hint RUP subset:

1. It assumes the negation of the proposed clause.
2. Each accepted hint is either falsified, yielding a contradiction, or has one remaining literal, which it propagates.
3. An addition is accepted only after contradiction, unless the candidate itself is tautological.
4. Deleted clauses are unavailable for later hints.
5. `VERIFIED` is printed only after an accepted empty-clause addition.

Negative RAT hints are rejected at line 20. This is a restricted checker, not a complete LRAT implementation. Its soundness argument does not constitute formal verification of the C++ implementation, parser, compiler, or execution environment.

The wrapper at `verify40.sh:5–10` correctly connects each formula to its checker invocation and explicitly requires five `VERIFIED` outputs.

### Recorded computations: consistent, but not freshly replayed

I verified all **42 entries** of the frozen `SHA256SUMS` manifest.

I also located the five existing original CNFs under a separate working directory. Their full SHA-256 values all match `data/lrat40.txt`, and their individual checker-output files agree with the frozen records.

The following are **author-recorded measurements**, not fresh measurements from this review:

| Triple | Clauses | Checked additions | Solve + check | Checker sampled RSS |
|---|---:|---:|---:|---:|
| \((16,16,8)\) | 3,870,584 | 4,211,447 | 9 s | 281,504 KB |
| \((16,15,9)\) | 3,950,168 | 4,642,039 | 11 s | 268,992 KB |
| \((16,14,10)\) | 3,978,848 | 3,595,832 | 10 s | 245,968 KB |
| \((16,13,11)\) | 2,159,499 | 100,905 | 2 s | 130,416 KB |
| \((16,12,12)\) | 2,165,275 | 2,646,628 | 19 s | 164,560 KB |

`programs/run.sh` samples RSS every half-second, so these are sampled maxima rather than operating-system high-water measurements.

**No certificates were retained**, as `note.md:93` correctly discloses. I did not regenerate or independently check a certificate during this review; consequently I have no fresh certificate-checking time or memory measurement.

Given the proved reduction, complete encodings, sound restricted checker, and recorded successful executions, **Theorem 2 is supported as a computer-assisted result at the stated trust level**. This review supplies source-level verification and consistency checks, rather than an independent repetition of the five UNSAT computations.

## 5. Exploratory computations toward 39

### Status wording: correct

Both `note.md:54` and `note.md:95–101` distinguish exploratory solver responses from checked certificate results. In particular, line 97 explicitly says the certificates were not checked.

Accordingly, these results should remain **numerical solver observations**, not certified exclusions establishing \(P_5(4)\le39\).

The four 19-leaf UNSAT timings in Section 3—1, 9, 47, and 73 seconds—and the unresolved \((7,6,6)\) run at 150 seconds match `data/h19a.txt:1–3` and `data/h19b.txt:1–2`.

### The 39-leaf counts and cases

The twelve sorted positive triples summing to 39, with every entry at most 16, were independently enumerated. They agree with the stated coverage.

The nine reported UNSAT triples are supported by:

- `data/h39a.txt:3,5,7`;
- `data/h39b.txt:1–3,5–6`;
- `data/h39c.txt:1`.

The remaining three triples have explicit unresolved or memory-stop records.

The count-profile enumeration at `programs/cells.py:8–11` is correct. Its case units at lines 22–26 correctly express the profiles because each color is already internally sorted in order 0. Independent enumeration confirms the cell counts
\[
15,\quad37,\quad42.
\]

### Frozen evidence omission: GAP, repairable

The frozen archive contains six solved \((16,12,11)\) cells at `data/c39_16_12_11.txt:3–8`, but omits the records for the additional claims at `note.md:100`:

- the two approximately 400-second unresolved runs;
- the additional 16-second UNSAT cell for \((15,13,11)\).

I found corroborating records outside the frozen archive:

- `c39_16_12_11b.txt:2`: unresolved at 401 seconds;
- `c39_15_13_11.txt:2`: unresolved at 401 seconds;
- `c39_15_13_11.txt:3`: UNSAT at 16 seconds.

Thus the historical claims are supported, but the frozen package is incomplete. **Repair:** include those two log files. Then the stated arithmetic is supported:
\[
15+37+42-7=87
\]
remaining cells.

The 38-leaf statements agree with `data/h38a.txt` and `data/h38b.txt`: three UNSAT responses and five unresolved runs. The note correctly says eight triples were tried, without claiming they exhaust all possibilities.

## Required wording and documentation changes

1. Restrict the \(5q\) barrier to the explicitly defined fixed-projection \(E_g\) relaxation.
2. State that 37 is a barrier; do not present \(P_5(4)\le37\) as proved.
3. Add the branch-size hypothesis explicitly to the standalone statement of Lemma 3.
4. Include the two omitted 39-leaf logs.
5. Make `tight2.py --check` fail on a positive forbidden-quartet count. Likewise, `control_half.py:58–59` should enforce its expected outcomes rather than merely print them.
6. Preserve certificates, or clearly retain the present disclosure that reproduction requires regeneration.

With these qualifications, I find **no error in the central mathematical reduction or the two encodings**. The conclusion is \(P_5(4)\le40\) as a computer-assisted result; combining it with the inherited lower bound gives \(34\le P_5(4)\le40\).

**Execution limitation:** attempts to create root-session scratch files in the authorized workspace returned `aborted before dispatch`, without a stated reason. That line of work was stopped, so fresh certificate generation and independent replay were not performed. The attempted `nice` priority adjustment was also denied by the sandbox.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the first draft of a working note in Japanese, `note.md`, with the title "The range of P_5(4)", which was written after version 1 of [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md). The note is not included; the line numbers refer to it. Its Theorem 2, P_5(4) ≤ 40, is contained in Theorem 5 of version 4 of the paper, and its five formulas, `tight2.py`, Lemma 3 and Proposition 1 are not in the paper. Condition (H) is Lemma 6 there, and `halfsat.py` is in `programs/p5`, with additions that were made later and are the subject of [ANS-669](ANS-669-codex-p5-39.md). The changes that the report asks for were made in the second draft of the note. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report, the names of two internal folders were removed, and the paths of a working folder were removed in four places; nothing else was changed. SHA-256 of the original report: `8f78302317c7c4a32f8f9965f46aea6d8bfa0a047df4b762c508d4471bd64dfe`.
