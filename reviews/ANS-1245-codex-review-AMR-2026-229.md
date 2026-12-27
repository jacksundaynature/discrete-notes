# Independent referee report on *Pinned graceful labelings beyond full binary combs*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-229](../papers/pinned-graceful-full-binary-trees/paper.md) in a separate session of the same kind of system as the author. The referee checked the formulas and the finite certificates. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `77edf07114840be7e5d3a0880f5904b1d796ee95babf92cd7c61fa21b9c3cb89`.

CORRECT

**PROVED — CORRECT.** Theorem 1 holds for all four families and every integer \(t\ge 1\). The constructions allow either longest root-to-leaf path. Family A gives an extension of the comb theorem with arbitrarily many nontrivial side subtrees. The claim about Q2 is limited to examples of gapped label sets.

**COMPUTED — CORRECT.** Every rooted full binary tree of order at most 31 admits a graceful labeling for **each** prescribed longest root-to-leaf path. I independently generated the rooted shapes by expanding leaves and checked the supplied certificates against all deepest-leaf choices up to rooted isomorphism. The counts were 19,766 ordinary shapes and 22,648 marked shapes for orders 3 through 31. Every marked shape occurred exactly once. I also independently tested all four formulas for \(1\le t\le100\).

**OPEN.** The paper leaves the unrestricted pinned-spine conjecture and the general explanation of side-label allocation unresolved.

## PROVED — CORRECT. Source, quantifiers and scope

**`paper.md` lines 9–17, 26–28, 140–142.** I read the [original version 2 PDF by Bogdan Dumitru and Mihai Nacu](https://arxiv.org/pdf/2607.12597v2). Section 1 defines full binary trees as rooted, with two children at every non-leaf. Definition 2.1 and Conjecture 2.2 on p. 2 prescribe the alternating extremes on **some** longest root-to-leaf path. Lemma 2.3 on p. 3 gives the residual labels and differences. Theorem 2.4 on p. 4 treats combs. Section 2.5 on p. 5 reports exact search through order 23 and the one-leaf relaxation through order 25. The paper accurately describes these statements.

In §2.7 on p. 6, Q3 asks for an extension allowing some off-spine children to root larger full binary subtrees. A supplies such an extension with \(2t\) cherries. Q2 asks for an explanation of label allocation, particularly gaps. For example, already at \(k=0\) the even cherry in A has translated label set \(\{1,4t,4t+2\}\), missing \(4t+1\). The paper claims examples and gives the allocation for its families. Its finite result strengthens the path quantifier within the stated range and explicitly allows the labeling to depend on the path.

## PROVED — CORRECT. Geometry and coordinates

**`paper.md` lines 17–38.** A comb has \(h+1\) path vertices and \(h\) side leaves. Each cherry adds two vertices and each fork adds four. Substitution gives the four orders in lines 21–24. A cherry attached at parent depth \(i\) reaches depth \(i+2\), and a fork reaches \(i+3\). The maximum replacement depths in A–D are \(2t+3,2t+2,2t+3,2t+3\). Their margins below \(h\) are \(2t-1,2t-1,2t,2t-1\), all positive even at \(t=1\). Only the final siblings reach depth \(h\). Their transposition is a rooted automorphism, so transporting a labeling gives the other prescribed path.

Put \(c=\lfloor h/2\rfloor\) and \(M=n-1-h\). The even positions use \(0,\ldots,c\), and the odd positions use \(n-(h-c),\ldots,n-1\). Consecutive labels differ by \(n-i\) on entry into depth \(i\). Translation by \(-c\) therefore leaves side labels and required side differences both equal as sets to \([1,M]\). The even and odd parent coordinates are \(j-c\) and \(M+h-c-j\). Translation preserves every difference. This proves the reduction including the attaching edges.

## PROVED — CORRECT. Family A

**`paper.md` lines 40–65.** Here \(c=2t+1\) and \(M=8t+2\). For \(0\le k<t\), the parent coordinates for the two cherry rows are \(k-2t,10t+2-k\), and for the last two rows they are \(k-t,9t+2-k\). Subtraction gives the following complete list, with the attachment first in each row.

| Parent depth | Differences |
|---|---|
| \(0\) | \(6t+2\) |
| \(1\) | \(4t+1\) |
| \(2+2k\) | \(6t-2k,\ 4t-1-2k,\ 2+2k\) |
| \(3+2k\) | \(8t+1-2k,\ 1+2k,\ 6t+1-2k\) |
| \(2t+2+2k\) | \(8t+2-2k\) |
| \(2t+3+2k\) | \(4t-2k\) |

The two runs of first children partition \([1,2t]\). The odd and even cherry roots occupy \([2t+1,3t]\) and \([3t+1,4t]\). The remaining labels in increasing blocks are

\[
\{4t+1\},\ [4t+2,5t+1],\ [5t+2,6t+1],\
\{6t+2\},\ [6t+3,7t+2],\ [7t+3,8t+2].
\]

These come respectively from depth zero, the even cherries’ second children, the final odd row, depth one, the final even row and the odd cherries’ second children. Each nonsingleton run advances by unit steps in absolute value.

The differences \(1+2k,2+2k\) cover \([1,2t]\). Pairing the remaining progressions by adjacent starting values gives \([2t+1,4t]\), \([4t+2,6t+1]\) and \([6t+3,8t+2]\). The initial attachments fill the two missing values \(4t+1,6t+2\). Each pair has opposite parities and exactly \(t\) terms per progression, so there is no duplication.

**COMPUTED — CORRECT. Example at lines 67–71.** At \(t=2\) the spine is \(0,28,1,27,2,26,3,25,4,24,5\). The side trees in depth order are

\[
14,\ 19,\ (13;6,15),\ (10;9,23),\ (12;7,16),\
(11;8,22),\ 21,\ 17,\ 20,\ 18.
\]

Their differences, with each attachment first, are

\[
14,\ 9,\ (12,7,2),\ (17,1,13),\ (10,5,4),\
(15,3,11),\ 18,\ 8,\ 16,\ 6.
\]

These give \(1,\ldots,18\) once each. The spine gives \(28,\ldots,19\).

## PROVED — CORRECT. Families B, C and D

**`paper.md` lines 75–105.** Write \(m=\lceil M/2\rceil\). The first \(2t\) leaves use \([m-t+1,m+t]\). Subtracting the even parent from its leaf and the odd leaf from its parent gives \(c+m-2j\) and \(M+h-c-m-1-2j\). At the far end, the parent pair in decreasing depth order is \((-j,M+2+j)\) for odd \(h\) and \((M+1+j,-1-j)\) for even \(h\). The prescribed leaf order therefore gives \(1+2j,2+2j\) in both cases and uses exactly \([1,t]\) and \([M-t+1,M]\).

The first and last groups each have length \(2t\), leaving precisely depths \(2t,\ldots,2t+r-1\). Direct substitution gives the following partitions.

| Family | First two differences at \(j=0\) | Initial difference interval | Unused labels before the center |
|---|---|---|---|
| B | \(4t+2,4t+1\) | \([2t+3,4t+2]\) | \([t+1,t+2]\cup\{3t+3\}\) |
| C | \(4t+5,4t+4\) | \([2t+6,4t+5]\) | \([t+1,t+4]\cup[3t+5,3t+7]\) |
| D | \(4t+4,4t+3\) | \([2t+5,4t+4]\) | \([t+1,t+3]\cup[3t+4,3t+6]\) |

Both initial progressions decrease by two. The final differences fill \([1,2t]\). The center completes each row as follows.

- **B.** Parent \(-t\) attaches to \(3t+3\), giving \(4t+3\). Children \(t+1,t+2\) give \(2t+2,2t+1\).
- **C.** Parents \(-t-1,5t+9,-t\) attach to \(3t+5,3t+6,3t+7\), giving \(4t+6,2t+3,4t+7\). Children \(t+3,t+4\) of the first root give \(2t+2,2t+1\). Children \(t+1,t+2\) of the second give \(2t+5,2t+4\).
- **D.** Parents \(-t-1,5t+7\) attach to \(3t+4,t+1\), giving \(4t+5,4t+6\). From \(3t+4\) to \(t+2,t+3\) the differences are \(2t+2,2t+1\). From \(t+2\) to \(3t+5,3t+6\) they are \(2t+3,2t+4\).

Each list uses the unused labels exactly once and fills both residual difference intervals. All progressions have at least one term at \(t=1\). This proves the three constructions.

## PROVED — CORRECT. Enumeration and certificate logic

**`paper.md` lines 109–113, 134 and `programs/check.py` lines 11–84, 103–125.** Marking a deepest leaf fixes the unique path to it. At each split the child containing the mark is distinguished, including when the two child trees have equal height. The other child can have height at most \(h-i-1\). Conversely this bound prevents a deeper leaf. An isomorphism preserving the mark must identify the side trees depth by depth, and any such side isomorphisms extend along the path. Prepending a side tree to a path of length \(d\) thus allows height at most \(d\) and adds one internal vertex plus the internal count of the side tree. The loop at lines 72–84 uses exactly that bound and allows total internal count up to 15 inclusive. A full binary tree of height \(h\) has at least \(h\) internal vertices, so stopping at height 15 is sufficient.

The preorder code is uniquely parsed because a leaf consumes one symbol and an internal node requires exactly two complete child words. Sorting the child words accounts for unordered children. The first checker checks reachability, relabels the prescribed path first, then checks parent order, height, arity, both permutations and every pinned edge and label. Removing each signature from the census once rejects duplicates and missing shapes.

**`paper.md` line 134 and `programs/count.py` lines 6–70.** Every positive label has one parent and zero has none, so a directed cycle cannot be reached from zero. The reachability test excludes separate components. There are \(n-1\) differences, so equality of their set with \([1,n-1]\) implies multiplicity one. Alternating signed steps of magnitudes \(n-d\) from zero give the required labels by induction. The endpoint at maximum depth is a leaf.

For ordinary trees, distinct child types contribute the product once and an equal type of population \(u\) contributes \(\binom{u+1}{2}\). For marked trees the child containing the mark is intrinsic, so a marked child of height \(a\) can be paired with every ordinary child of height \(b\le a\), including equal underlying shapes. This proves the recurrence. The second checker counts distinct valid marked signatures in the permitted range against the entire target population. Equality suffices for coverage.

## COMPUTED — CORRECT. Independent census and controls

**`paper.md` lines 28, 113–136 and `output/parents.txt` lines 1–22,648.** My independent program `audit.py` began with the singleton and replaced one leaf at a time by a cherry, sorting unordered child pairs and deduplicating after each expansion. This generation is exhaustive because contracting a deepest sibling pair reverses a step in every nonsingleton full binary tree. For each ordinary tree I recursively marked every child attaining maximum height, retaining distinct marked forms. I checked the parent digits directly, enumerated root-to-leaf paths, required all vertices to be reachable, checked arities and the sorted differences, and required the alternating sequence among the maximum-length paths. Every expected marked form had multiplicity one and no certificate remained.

| Order | Ordinary | Marked |
|---:|---:|---:|
| 3 | 1 | 1 |
| 5 | 1 | 1 |
| 7 | 2 | 2 |
| 9 | 3 | 3 |
| 11 | 6 | 6 |
| 13 | 11 | 12 |
| 15 | 23 | 24 |
| 17 | 46 | 50 |
| 19 | 98 | 107 |
| 21 | 207 | 231 |
| 23 | 451 | 504 |
| 25 | 983 | 1,112 |
| 27 | 2,179 | 2,477 |
| 29 | 4,850 | 5,560 |
| 31 | 10,905 | 12,558 |
| **Total** | **19,766** | **22,648** |

The single-orbit column in `output/check.txt` also agreed at every order. For order one the sole vertex receives zero and the edge set is empty. Transport along a marked rooted isomorphism preserves the prescribed path and every edge difference. This justifies the quantifier **each** in line 28.

**`paper.md` line 136, `programs/families.py` lines 5–78 and `programs/check.py` lines 87–100.** My independent `formulas.py` constructed the actual labeled edges for all 400 cases. All passed. All 400 first-side-root swaps failed the difference test. In A the new first difference is \(8t+3=M+1\), duplicating a spine difference. In B–D the first two differences both increase by one, duplicating the central attachment \(4t+3,4t+6,4t+5\), respectively. All 400 complements preserved differences and changed the root to \(n-1\).

For the seven-vertex control the edges in vertex-index order are \(01,12,13,04,45,46\). The valid vector \((0,6,1,2,3,4,5)\) gives differences \((6,5,4,3,1,2)\). The vector \((0,6,1,4,3,2,5)\) repeats difference 2. The vector \((0,6,2,1,3,4,5)\) gives \((6,4,5,3,1,2)\) and violates the depth-two pin. The vector \((0,6,1,2,3,4,4)\) repeats label 4. The checker rejected all three for the stated reasons.

**`README.md` lines 7–18 and `run_checks.sh` lines 1–12.** All ten SHA-256 entries verified. I ran the three programs sequentially and compared their outputs byte for byte with the saved logs. All matched. The full script also passed in a copy inside the working folder.

## What failed and what I did not check

The attempted counterexamples from boundary parameters, tied deepest paths, label swaps, complements and malformed seven-vertex assignments exposed no error in the stated results. I found no missing proof step or uncovered marked shape.

I did not reproduce the original witness search, audit the source authors’ heuristic implementations, exhaust orders above 31, or verify the historical search account in `paper.md` line 144. I checked the formulas through \(t=100\) computationally and used the arguments above for arbitrary positive \(t\). I did not formalize the proofs or test the stated software requirements across multiple operating systems and Python versions.
