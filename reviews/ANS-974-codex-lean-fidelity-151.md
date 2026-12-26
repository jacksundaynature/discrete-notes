# Lean fidelity review for report 151

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the Lean proof of [AMR-2026-151](../papers/shortened-universal-cycles/lean/README.md). The Lean file is published unchanged; the README of its folder was changed afterwards, so line numbers of the README refer to an earlier version. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `726637c598a9e5973b239c6f21107089a23c2b51b5bbc865738e123df7d220b3`.

**Overall verdict — ADEQUATE on all four mathematical items.** `ShortCycles.question_1` proves the claimed existence statement with the full parameter range, exact length, cyclic unique coverage and endpoint-only ties. The README’s review and compilation history needs updating.

I verified both files against `SHA256SUMS`. `ShortCycles.lean` has 1,972 lines and SHA-256 `20fe08cde05b680fd22579acd6f8d164c08406ff4ae37ef72c60b0ab80e9dbbe`. I read the source without compiling it. The successful build and three-axiom output are supplied evidence from the independent compilation recorded in the request.

Line references below use `ShortCycles.lean`, `README.md`, `paper.md` and the supplied page-marked text of [Kitaev and Qiu, arXiv:2603.01005v1](https://arxiv.org/pdf/2603.01005v1).

## 1. `IsUCycle` — ADEQUATE

**Proved by comparison of the definitions.** The source defines a multidimensional permutation as an ordered tuple of \(d-1\) permutations, omits the increasing top row, and reduces each remaining row independently. Definition 2.1 requires exactly one occurrence, §2.2 extends coverage to incomparable entries, and Definition 4.1 makes the windows cyclic. See source lines 80–82, 124–135, 157–167, 185–195 and 1092–1105, and report lines 13–21.

Lean lines 19–20 implement those conditions at the specialization in lines 1948–1952.

- `Fin (d - 1) → Perm (Fin n)` gives one permutation per row. Numbering positions and ranks from zero preserves all comparisons.
- A single `∃! t : ZMod ℓ` applies to the entire tuple. Every row uses the same start, and uniqueness counts starting positions even when two windows have identical entries.
- The implication from strict entry order to strict rank order is precisely the linear-extension condition. For unequal entries one of the two directions applies. For equal entries neither direction applies, and the permutation assigns distinct ranks. The rows can resolve their ties independently.
- Every window covers at least one tuple. In each row, sort positions by entry and break ties by position. Thus there are no unused starts hidden by quantifying over tuples. Conversely, requiring a unique tuple *per start* would rule out the intended compression.

**Degenerate parameters.** The generic predicate has no explicit length guard. At modulus zero `ZMod 0` is the integers, and with finitely many rows it cannot satisfy `IsUCycle`: each integer start covers some tuple, whereas finitely many tuples with unique starts can account for only finitely many starts. Positive lengths below \(n\) can satisfy the bare predicate. For example, one constant column gives a single start covering every tuple, with repeated visits to that column. It fails `TiesAtEnds` for \(n\ge3\).

The theorem explicitly proves \(\ell\ge n\ge3\) at lines 1951–1952. Therefore the offsets \(0,\ldots,n-1\) are distinct modulo \(\ell\), including across the cyclic boundary. Equality of *values* at different columns remains possible. Lines 1129–1168 verify the cyclic indexing, preserve strict comparisons by rowwise ranking, and transfer unique arc coverage to unique starts.

## 2. `TiesAtEnds` — ADEQUATE

**Proved.** Lean lines 22–24 quantify over every cyclic start, every row and every ordered pair of distinct offsets \(a<b\). Equality forces \(a=0\) and \(b=n-1\). Equivalently, no row can repeat a value at a forward cyclic separation \(1,\ldots,n-2\). Indeed, start the window at the earlier occurrence to exclude any such separation. Conversely, the only possible separation left inside a window is \(n-1\), forcing its two endpoints.

This permits a tie in any subset of rows, including no rows. It imposes no cross-row comparison and no condition on equal values that never occur together in a window. A row with an endpoint tie has exactly two extensions, since the two endpoints occupy adjacent ranks and can be exchanged. See Lean lines 453–464, 565–615 and 630–651. The proof transfers the restriction to actual array entries at lines 1143–1168.

There is an off-by-one inconsistency in the source. Section 2.2, lines 180–188, speaks of \(n-1\) intervening elements or columns. That would put the entries \(n\) positions apart. Its own three-column example at lines 188–195, the repeated-endpoint construction at lines 620–625, the distance-two example at lines 728–737 and the explicit distance-\(n-1\) discussion at lines 1148–1151 settle the intended convention. The separation is \(n-1\), with \(n-2\) intervening columns.

The general incomparable-entry convention also admits closer ties, as illustrated by `11211` in §2.2. Question 1 asks for existence. The additional conjunct supplies witnesses satisfying the paper’s more restrictive construction convention.

## 3. `question_1` — ADEQUATE

**Proved.** Compare source Question 1, lines 1113–1120, report lines 15–21 and Lean lines 1948–1967. Put \(m=n-1\), \(F=m!\) and \(r=d-1\). The hypothesis on \(i\in\mathbb N\) is exactly

\[
0\le i\le \frac{2^r}{m}
 \left[(1+F)^r-\left(1+\frac F2\right)^r\right].
\]

The lower bound follows from the type of \(i\). The upper comparison, division by \(m\), division by \(2\), and difference of powers are real operations. Since \(m>0\), the inequality is equivalent to

\[
im+(F+2)^r\le (2F+2)^r.
\]

Indeed, multiplying the two powered terms by \(2^r\) gives \((2F+2)^r\) and \((F+2)^r\). All terms in the rearranged inequality are natural numbers, so casting back is exact. Lean performs these steps at lines 1955–1964. The upper endpoint is integral because \(m\mid F\), hence \((2F+2)^r\equiv(F+2)^r\pmod m\). Both endpoints are included.

`main_nat` first produces a length satisfying

\[
\ell+im=(n!)^r,\qquad n\le\ell
\]

at lines 1924–1926. Lines 1965–1967 recover the subtraction from this equality. The public conclusion separately proves \(im\le(n!)^r\) and \(n\le(n!)^r-im\), then uses that very difference as the modulus. Natural-number subtraction cannot truncate the length. The formula counts cyclic starts, with no extra \(n-1\) columns for a linear word.

The cases at lines 1908–1943 exhaust the stated domain.

| Parameters | Proof |
|---|---|
| \(n=3,\ d=2\) | The bound gives \(i=0,1\). `cycle_six` and `cycle_four` supply lengths 6 and 4. |
| \(n=3,\ d\ge3\) | `cycle_three` uses two distinct rows, available because \(r\ge2\). |
| \(n\ge4,\ d\ge2\) | `cycle_large` needs just one distinguished row, available because \(r\ge1\). |

Question 1 prints \(d\ge2\) without repeating the assumption \(n\ge3\) made in §3, source lines 285–290. Lean and the report both state this scope explicitly. The source also illustrates \(n=2\) in Definition 4.1. The formal theorem makes no claim for that separate case.

## 4. README — ADEQUATE for mathematical fidelity, with a status correction

**Statement and scope.** README lines 3, 19–24 and 28–36 accurately describe the definitions and all three conclusions of `question_1`. In the definition table, the finite-cycle interpretation uses the positive length guaranteed by the theorem. The standalone predicates are more general, as explained in items 1 and 2.

**Proof correspondence.** The table at README lines 38–46 matches the following declarations and arguments.

| README claim | Evidence in `ShortCycles.lean` |
|---|---|
| Arc rows, coverage and the two twins | Lines 453–464, 531–565 and 630–652 give the representations, strict coverage, tied coverage and distinctness. |
| Compression and balance | Lines 198–201, 263–357, 359–443 and 750–884 give exact coverage, rotation closure, intermediate sizes, balance and the full arc count. |
| Lifting a walk | Lines 963–1025 copy the first entry for a tie or insert a rational in the required order interval, preserving earlier windows. |
| Euler circuits | Lines 51–65, 71–139 select a longest walk without repeated arcs, prove closure and exhaustion, then rotate to put the specified arc last. |
| \(n\ge4\) | Lines 1208–1214, 1252–1404, 1408–1532 and 1534–1662 implement the joining word, row comparisons, connectivity and last arc. |
| \(n=3\) | Lines 1668–1767 and 1769–1904 give the two row patterns, six reserved steps and connectivity. Lines 1908–1921 check `145243` and `1232` by `decide +kernel`. |
| Assembly | Lines 1057–1168 remove the reserved walk, obtain the Euler circuit, append the reserved arcs, rank each row and prove both final predicates. |

**Compression.** README line 52 is correct, with one distinction about what is counted. The report partitions each twin cube and sums the savings over bundle cycles (report lines 29–35). Lean first works on the tuples whose rows are all twins or monotone. There are \(2F+2\) choices per row before compression and \(F+2\) after tying all twin pairs. The complement contributes one arc per tuple throughout. Thus the initial full graph has

\[
(n!)^r-(2F+2)^r+(F+2)^r
\]

arcs. `exists_good` counts the compressed part alone at lines 412–443. `compress` adds the complement at lines 756–760, 801–807 and 879–884.

In `Good.split`, a free row of one current arc is selected. Its \(m\) simultaneous rotations are distinct because the permutation in that row is injective. The proof removes this orbit and replaces it with two disjoint orbits, each of size \(m\), fixing the chosen row in opposite ways. The net increase is \(2m-m=m\). The rotation keeps all previously fixed choices, so a subsequent split can act on a subcube. The closed walk follows from the suffix-to-rotated-prefix identity at lines 727–737. See also lines 263–307 and 345–357.

`Good.card_eq` and `Good.chain` at lines 359–409 establish the fully split count and every intermediate multiple of \(m\). This is an existence proof by induction. The theorem does not output a list of all intermediate graphs. The README correctly describes the argument and the absence of a required binomial sum.

**Other proof differences.** README lines 53–54 are accurate. The Euler proof is internal. Report line 58 derives disjointness of the initial and final \(m\)-column blocks from a length bound. Lean’s `rowA` takes a walk of length \(S+1\) and uses the unmodified initial entries through index \(k\), with the possible change at index \(S+1+k>k\). The two blocks may overlap without affecting that argument. See lines 1252–1281 and 1333–1352. `rowB` keeps all old entries at lines 1682–1702. Neither argument requires the report’s disjointness estimate.

**Scope and verification claims.** README lines 5 and 48 agree with the source inspection. The file imports Mathlib, contains no `sorry`, `admit`, `native_decide` or local axiom declaration, and ends with two `#print axioms` commands at lines 1971–1972. The supplied compilation record supports the stated axiom list. The cited combinatorial results are proved where needed. The verification program and its experiments in report §5 are outside the formalization. The two kernel evaluations are part of the mathematical proof.

**Documentation correction.** README line 7 says the file “has not been reviewed by another AI system and was compiled only by the instance of Claude that wrote it.” The independent compilation recorded in the request supersedes the compilation clause, and this review supersedes the review clause. A precise replacement is “The file was independently recompiled. A separate AI review checked the formal statement against Question 1 and compared the proof with the report.” Report line 5 also says “Nothing here is formalized.” That sentence needs updating when the Lean proof accompanies the report. The frozen Lean folder contains no adjacent `../paper.md` at the linked destination, so README line 3’s relative link depends on the eventual package layout.

I verified the checksums and single-module layout in README lines 61–69. I did not independently reproduce the toolchain, warning output, timing or memory measurements, or verify authorship and human-review history.

## Independent numerical checks

I enumerated all permutations satisfying the strict comparisons in each row, took their Cartesian products at every cyclic start and counted tuple multiplicities. For \(n=3\), both one-row Lean examples covered all six permutations exactly once. The two-row length-16 example following source Definition 4.1 covered all 36 tuples exactly once. All three passed the endpoint condition. The one-column constant control covered all six permutations once and failed the endpoint condition, confirming the distinction between the two predicates.

For every \(3\le n\le10\) and \(2\le d\le9\), exact rational arithmetic also confirmed the integral upper endpoint, its equivalent natural-number formula and the minimum length bound. The general conclusions follow from the arguments above.
