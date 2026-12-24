# Referee report

**Verdict: PROVED for all four requested items.** Both integer certificates pass independent exhaustive verification. All specified negative controls are rejected. No GAP or WRONG item was found.

References below are to files in the reviewed files.

| Requested item | References | Verdict |
|---|---|---|
| Residue construction and vertical-only construction | `NOTE_ab.md:14–22` | **PROVED** |
| Local rules, including complete vertical bars inside a strip | `NOTE_ab.md:25–31`; `check_ab.py:28–74` | **PROVED** |
| Telescoping and bounds for every finite square | `NOTE_ab.md:43–48` | **PROVED**, using the verified certificates |
| Independent integer checker, comparison, and controls | `NOTE_ab.md:33–40,51–54` | **PROVED by exhaustive integer verification** |

Consequently,
\[
\boxed{d(4,5)=\frac37,\qquad d(3,4)=\frac7{13}.}
\]

## 1. Upper bounds — PROVED

### Residue construction

For `NOTE_ab.md:14–18`, put \(q=ab+1\) and assign residue
\[
t(r,c)=c+ar\pmod q.
\]
Place a horizontal \(a\)-bar at every cell of residue \(0\), using that cell as its left endpoint. Place a vertical \(b\)-bar at every cell of residue \(a\), using that cell as its top endpoint.

The horizontal bars cover residues \(0,\ldots,a-1\). The vertical bars cover \(a,2a,\ldots,ba\). These \(a+b\) residues are distinct. Moreover, a covered cell’s residue determines its orientation and position within its bar, and hence its unique anchor. Thus the bars are disjoint.

Along a row, the occupied residues occur in cyclic order as
\[
0,1,\ldots,a,2a,\ldots,ba.
\]
Successive occupied residues have cyclic distance at most \(a\), so an empty horizontal run has length at most \(a-1\).

Along a column, residues advance by \(a\). Since
\[
a(-b)\equiv1\pmod q,
\]
multiplying by \(-b\) converts this into unit advancement. The occupied residues become
\[
\{0,1,\ldots,b\}
\;\cup\;
\{b+1,2b+1,\ldots,(a-1)b+1\}.
\]
Their cyclic gaps are at most \(b\), including the final gap to \(q\). Thus an empty vertical run has length at most \(b-1\).

No further allowed bar can be inserted, proving maximality. Each residue has density \(1/q\), giving density
\[
\frac{a+b}{ab+1}.
\]

### Vertical-only construction

The construction in `NOTE_ab.md:20` is also correct.

Modulo \(T=2b-1\), even columns contain a vertical bar on rows \(0,\ldots,b-1\), and odd columns contain one on rows \(b-1,\ldots,2b-2\). Repeating these bars with period \(T\) gives disjoint bars and vertical empty runs of exactly \(b-1\).

The empty row residues are respectively
\[
\{b,\ldots,2b-2\},
\qquad
\{0,\ldots,b-2\}.
\]
These sets are disjoint. Therefore adjacent columns cannot both be empty in the same row, and horizontal empty runs have length at most one. The packing is maximal for every \(a\ge2\), with density \(b/(2b-1)\). Transposition gives the bound \(a/(2a-1)\).

The strict comparison for \(a=2\), in `NOTE_ab.md:22`, follows from \(b>1\).

## 2. Local rules — PROVED

The maximality criterion in `NOTE_ab.md:5` is exact: an additional bar can be inserted precisely when there is an empty horizontal \(a\)-run or an empty vertical \(b\)-run.

For every actual packing, the horizontal part of a strip state therefore satisfies:

- An empty cell has a run counter between \(1\) and \(a-1\).
- Consecutive empty cells increment that counter.
- A horizontal bar proceeds through exactly its \(a\) positions.
- A new horizontal bar, vertical cell, or empty run can begin only after the preceding horizontal bar has ended.

These are precisely the relevant transitions in `check_ab.py:55–74`.

For the vertical constraint, I independently generated column words using an automaton that records either the number of cells remaining in a vertical bar or the current empty-run length. Starting with every possible boundary condition includes bars entering from above. Unfinished bars at the bottom can continue below the strip.

Every column of an actual packing belongs to this language. Consequently, every actual strip state and transition is included in the enumerated graph. Global realizability of every enumerated state is unnecessary: checking a larger local graph still gives a valid lower bound.

### Complete bars inside the strip

There is no assumption that a vertical bar crosses a strip boundary.

For \((a,b)=(3,4)\), the original height-four strip admits the complete vertical bar `^||v`. In the transposed packing, vertical bars have length three, and the height-four strip admits both `^|v.` and `.^|v`.

In particular, `check_ab.py:44–45` accepts a segment containing both endpoints exactly when its length equals the required vertical bar length. It then continues reading the remainder of the column. Thus the case specifically highlighted in the request is included.

**Finite validation:** I compared my automaton’s column language with `column_ok` for every word over the seven-symbol alphabet, for every vertical length \(2\le K\le6\) and strip height \(1\le h\le5\). The accepted sets agreed throughout.

The supplied checker’s removal of states without arbitrarily long left extensions (`check_ab.py:80–89`) is sound: an actual plane strip has predecessors of every length. For these certificates, no enumerated state is removed.

## 3. Telescoping and finite-square bounds — PROVED

Let \(X\) be the number of covered cells in any translated \(N\times N\) square \(B\). Write \(p=P/Q\) for the claimed density, and set
\[
R_j=\max F_j-\min F_j,\qquad
M=\max|\phi|,\qquad T=\max|S|.
\]
For the first certificate, \(S=0\).

The shift estimate in `NOTE_ab.md:43` follows from symmetric difference: for \(|g|\le G\),
\[
\left|\sum_{B+t}g-\sum_Bg\right|
\le 2(|t_1|+|t_2|)NG.
\]
It holds for arbitrary integer translations and requires no periodicity.

Sum all \(f_1\)-inequalities with strip origins in \(B\), and all \(f_2\)-inequalities with origins in its transposed square.

**Coverage term (`NOTE_ab.md:44`).** The \(h\) rows of the strip give coverage sums over \(B+(i,0)\), \(0\le i<h\). Their total differs from \(hX\) by at most
\[
\sum_{i=0}^{h-1}2iN=h(h-1)N.
\]
After multiplication by \(DQ\), the error is at most \(DQh(h-1)N\).

**Potential terms (`NOTE_ab.md:45`).** For each strip origin row, the \(F_j\)-differences telescope horizontally. Only two endpoints remain, giving total error at most \((R_1+R_2)N\).

**\(S\)-term (`NOTE_ab.md:46`).** Restricting an edge to its bottom \(h-1\) rows gives the same edge function as restricting the strip one row below to its top \(h-1\) rows. Thus these sums differ by a one-row translation, contributing at most \(2TN\).

**Pattern term (`NOTE_ab.md:47`).** For fixed \(i\), the original packing’s pattern has upper-left corner
\[
(r+i,c-1).
\]
After transposing the other strip back, its pattern has upper-left corner
\[
(r-1,c+i).
\]
The symbols are also transposed correctly: \(<,=,>\) exchange with \(\hat{\ },|,v\), respectively.

Hence the two pattern sums have opposite signs and domains translated by \((i,-1)\) and \((-1,i)\). Their relative displacement has \(\ell^1\)-length \(2(i+1)\), so their difference is at most \(4(i+1)NM\). Summing \(0\le i<h-2\) gives
\[
2(h-1)(h-2)NM.
\]

Since every local inequality is nonnegative,
\[
0\le Dh(QX-PN^2)
+\bigl[DQh(h-1)+R_1+R_2+2(h-1)(h-2)M+2T\bigr]N.
\]
Therefore
\[
X\ge \frac PQ N^2-CN,
\]
where
\[
C=h-1+
\frac{R_1+R_2+2(h-1)(h-2)M+2T}{DQh}.
\]

The certificate values give the following exact results:

| Quantity | \((4,5)\) | \((3,4)\) |
|---|---:|---:|
| \(h\) | 3 | 4 |
| \(D\) | 1,000 | 120,000 |
| \(P/Q\) | \(3/7\) | \(7/13\) |
| \(R_1\) | 124,241 | 14,728,182 |
| \(R_2\) | 146,855 | 10,644,186 |
| \(M\) | 117,980 | 6,233,964 |
| \(T\) | 0 | 9,197,232 |
| Exact \(C\) | \(32709/875\) | \(28603/1300\) |

These satisfy
\[
\frac{32709}{875}<37.39<38,\qquad
\frac{28603}{1300}<22.01<23.
\]
Thus every \(N\times N\) square in every maximal packing satisfies
\[
\boxed{X\ge \frac37N^2-38N\quad\text{for }(4,5),}
\]
and
\[
\boxed{X\ge \frac7{13}N^2-23N\quad\text{for }(3,4).}
\]

The estimates are uniform over square positions, and establish the corresponding lower asymptotic densities even when a packing has no ordinary density. Together with Section 1, they prove both claimed equalities.

## 4. Independent certificate verification — PROVED

I wrote and successfully ran `independent_check.py` before reading `check_ab.py`, `test_ab.py`, or `upper.py`.

The independent checker:

- Generates the vertical language using the automaton described above.
- Enumerates states and transitions from the local rules, independently of the certificate’s state lists.
- Rejects any missing state.
- Expands pattern values under both reflections, checking consistency.
- Evaluates every local inequality using integer arithmetic.

Afterward, `compare_checks.py` compared the complete state sets and edge sets with those generated by the supplied checker. They agree exactly.

### Exhaustive integer results

| Certificate | Side | States | Edges | Zero edges | Negative edges |
|---|---|---:|---:|---:|---:|
| \((4,5)\) | Original | 1,861 | 19,576 | 403 | 0 |
| \((4,5)\) | Transposed | 2,758 | 25,770 | 489 | 0 |
| \((3,4)\) | Original | 6,981 | 111,010 | 1,264 | 0 |
| \((3,4)\) | Transposed | 12,839 | 163,505 | 1,240 | 0 |

There are no missing states. Every minimum edge value is zero. This reproduces `NOTE_ab.md:37–40`.

### Negative controls

Both checkers give the same results for the controls in `test_ab.py:67–85`. Pairs below give negative-edge counts for the original and transposed sides.

| Modification | \((4,5)\) | \((3,4)\) |
|---|---:|---:|
| Decrease selected \(F_1\) value by 1 | \((1,0)\) | \((3,0)\) |
| Increase selected reflection orbit of \(\phi\) by 1 | \((4,0)\) | \((12,0)\) |
| Increase selected \(S\) value by 1 | Not applicable | \((2,0)\) |
| Delete selected \(F_2\) state | One missing state; rejected | One missing state; rejected |
| Raise density by \(1/(10^6Q)\) | \((403,0)\) | \((1264,0)\) |

All controls fail as claimed in `NOTE_ab.md:53`.

### Additional finite validation

I reran both supplied `check_ab.py` invocations, both `test_ab.py` invocations, and `upper.py`; all exited successfully.

The geometry tests confirmed the telescoping identity and nonnegative local values on the standard construction and 12 generated packings for each parameter pair. The standard constructions had all local values zero.

The upper-construction tests confirmed disjointness, maximality, the stated densities, and failure of maximality after removing one bar, for all 64 pairs \(2\le a,b\le9\). These finite tests support the implementation; the unrestricted upper bounds follow from Section 1.

The reproducibility programs are retained in the reviewer's working folder:

- `independent_check.py`
- `compare_checks.py`

The general parameter conjectures in `NOTE_ab.md:57` remain conjectural; the verified lower-bound certificates establish the two parameter pairs requested here.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about `NOTE_ab.md`, a working note in Japanese, and its programs. The note was written before the text of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) and is not included; the line numbers refer to it. Its results are Theorems 1 and 4 of the published paper. The two certificates are published without any change as `data/certificate_4_5.txt` and `data/certificate_3_4.txt`. `check_ab.py` and `test_ab.py` were rewritten in English as `check_pair.py` and `test_pair.py`, and `upper.py` as a part of `check_packings.py`; for the new versions see [ANS-577](ANS-577-codex-050-confirm.md). The programs of the review are not included. The request number and the names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `c06096eeede7c42a6b02375acec50b83f629db228909762e5da8986f443fd7ab`.
