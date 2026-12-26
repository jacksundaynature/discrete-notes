# ANS-1024 — Lean fidelity review of report 183

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the published file `AffineTripleArray.lean` of [AMR-2026-183](../papers/triple-arrays-affine-planes/lean/README.md) and about an earlier README of the Lean folder; lines of `paper.md` refer to an earlier draft of the paper. Its remarks on empty dimensions and on Corollary 8.9 of the source were added to the README, and the review status and the origin of the table for q = 4 were updated there; this was not reviewed again. The construction for q ≥ 8 was found by Codex itself ([ANS-992](ANS-992-codex-attack-triplearray-evenq.md)). In this copy the request number in the title is replaced. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `a5d9521f4e55d337144c1e381b503f33c535efb0efa6dfb0c365f91b25aa5fe8`.

**Overall verdict — ADEQUATE.** All requested statements faithfully express the report’s results. The generic array predicate admits empty dimensions, but every array in the requested results has positive dimensions and uses every symbol. The order-two check proves the permutation obstruction used in the source’s Corollary 8.9. Its conclusion is narrower than the full corollary.

I verified the Lean file’s SHA-256 as `1562c0613a520bf94fa680552aa918152da144df8b49e3ce99db39499e36ec0e`. This was a static review. I used the separately reported compilation result and did not rerun Lean. Line references below use **L** for `AffineTripleArray.lean`, **R** for `README.md`, **P** for the report’s `paper.md`, and **S** for the supplied text of arXiv:2512.08681v2.

## Definitions

| Item | Verdict | Findings |
|---|---|---|
| Problem 8.7 — `IsSolution` | **ADEQUATE** | L16–27, 435–469. The points are \(F^2\), and `Option F` indexes the slopes and the vertical direction. For a fixed direction, equality of `lineOf` means equality of \(y-mx\) or of \(x\). For distinct points exactly one direction works, as `exists_class` proves. `Equiv.Perm` requires a bijection at each point. The two conjuncts impose fixed-point avoidance and different images of the common direction at distinct points on its line. This matches S1213–1217 and P15, 25 for the Galois planes in scope (S171–178, P130). |
| Problem 8.10 — `Vertex`, `edges`, `IsPartition` | **ADEQUATE** | L29–39. The two constructors distinguish \(v_{ip}\) from \(w_i\). The three alternatives give exactly the point edges, the line edges with the matching \(w_i\), and the edge of all \(w_i\). A total function assigns each vertex to one part. The unique-existence quantifier ranges over vertices for **every** edge and **every** part. The last edge forces all \(q+1\) parts to be nonempty. This matches S1254–1268 and P126. |
| Definition 2.5 — `IsTripleArray` | **ADEQUATE** | L43–58. The matrix fills each cell with one symbol. Both injectivity clauses enforce binarity. The replication count ranges over all cells for every symbol in `V`. The three separate constants are outside the corresponding universal quantifiers, with distinctness required exactly for RR and CC. The intersections count sets of symbols. This matches S179–195 and P13. Natural numbers suffice for the integer counts because they are cardinalities. |

## Theorems and scope

| Item | Verdict | Findings |
|---|---|---|
| `theorem_1` | **ADEQUATE** | L410–427, P21, S1311–1312. The statement quantifies over every field with a finite enumeration and cardinality greater than two. Its conclusion supplies the full permutation family. In characteristic two the proof handles order four separately and uses the field cardinality theorem to exclude order three. For larger orders it supplies the required parameter internally. The remaining branch covers every field with \(2\ne0\). See L182–190, 247–271, 310–372, 382–404. Every prime power has a field representative, as also used explicitly at L661–666. |
| `corollary_2_hypergraph` | **ADEQUATE** | L651–655, P23, 124–126, S1259–1266, 1311–1312. The field and size hypotheses agree with `theorem_1`. L492–516 assign \(v_{ip}\) to \(\sigma_p(i)\) and \(w_i\) to \(i\). For a line of direction \(i\), L472–489 prove that the \(q\) distinct values exhaust the directions other than \(i\). The extra vertex supplies \(i\). The proof also establishes uniqueness on the point edges and the final edge. |
| `corollary_2_array` | **ADEQUATE** | L657–668, P23, 128, S1311–1312. The quantifier is over natural \(q\) with `IsPrimePow q` and \(2<q\). The three `Fin` sizes are exactly \(q+1\) rows, \(q^2\) columns and \(q(q+1)\) symbols. L661–666 construct a field of the specified order. L628–649 transport all five array conditions by bijective relabeling. The conclusion is the existence assertion in Corollary 2. |
| `array_isTripleArray` | **ADEQUATE** | L535–565, 565–624, P124–128, S1220–1231. For **any** solution over a finite field, the entry in row \(s\), column \(p\) uses \(i=\sigma_p^{-1}(s)\) and symbol \((i,\mathrm{lineOf}(i,p))\). Thus the line of direction \(i\) through \(p\) occurs in row \(\sigma_p(i)\). L542–563 characterize row and column membership. L566–567 supply \(e=q,\ \lambda_{rc}=q,\ \lambda_{rr}=(q-1)q,\ \lambda_{cc}=1\). The replication bijection counts the points of each line, and the CC proof uses the unique common direction of distinct points. The conditional statement needs no \(q>2\) hypothesis. |
| `no_solution_two` | **ADEQUATE** | L520–531, R34, P19, S1238–1241. The theorem negates existence for the very same `IsSolution` over `ZMod 2`. By L453–469 every two distinct points share a direction on which their images must differ. This would inject four points into the two derangements of three letters. The source’s Corollary 8.9 states nonexistence of **all** \((3\times4,6)\)-triple arrays. Its proof also uses the reduction from an arbitrary such array to Problem 8.7. Lean proves the obstruction after that reduction. The parenthetical citation at L520 and R34 is sound as a reference to the argument. |

## Vacuity and scope of the README

**Vacuity and trivialization — ADEQUATE for the stated results.** L44–58 allow empty index types. For example, with no rows, one column and one symbol, the empty matrix satisfies the predicate with replication zero. Thus the standalone predicate needs a positive-dimension convention if used for arbitrary parameters. With a nonempty matrix, the symbol in any chosen cell has positive replication, so the common replication count forces every symbol to occur. In L539–540 and 658–668 the dimensions are positive, and for \(q>2\) they satisfy
\[
\max(q+1,q^2)<q(q+1)<(q+1)q^2.
\]
This also meets the source’s nontriviality convention at S190–195. The line conditions have actual \(q\)-point fibers (L435–450), and the hypergraph contains the edge of all \(w_i\) (L35–39). No vacuity weakens the requested existence results.

**README list of omissions — ADEQUATE.** R49 accurately describes the scope of the file.

- **Remark 3 — ADEQUATE.** P75 states a scaling identity. L68–71, 90–92 and 182–244 define and use the construction without proving that identity.
- **Second table of Section 3 — ADEQUATE.** P81–86 and L279–292 give the first table. L294–307 check the field operations and the permutation and line conditions. The individual ordered line strings at P88–96 are omitted.
- **Identification with the Bagchi–Bagchi array — ADEQUATE.** L381–404 implement and prove the formula at P104–118. The coordinate, row and symbol identification at P102 appears only as attribution in Lean.
- **Section 6 computations — ADEQUATE.** The tests and controls at P132–143 are outside the formalization. The finite checks at L300–307 and 529–531 concern the order-four construction and order-two obstruction.
- **Existence-only wording — ADEQUATE.** L658–659 state existence on the specified `Fin` types. The explicit construction and its general correctness appear separately at L539–540 and 565–624, as R33 and R49 indicate.

## Independent numerical checks

I independently enumerated all \(2^4=16\) assignments of derangements to the four points at \(q=2\). **Zero** satisfied the line condition. I also compared all 16 five-image entries of the Lean order-four table with P83–86. All matched.

For \(q=3,4,8\), I constructed the arrays from the report’s formulas or table and checked every point, line, symbol, row–column pair, distinct row pair and distinct column pair. At \(q=8\) I used all six admissible values of \(a\) in \(\mathbb F_2[t]/(t^3+t+1)\). All eight constructions passed. These finite checks supplement the statement review.
