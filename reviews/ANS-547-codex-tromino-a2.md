# Referee report

**Verdict: PROVED.** The hand proof is complete, including the stated boundary constant. The matching construction is given and is maximal. All requested finite checks were reproduced with independent verification code.

References below are to the submitted files.

| Item | References | Verdict |
|---|---|---|
| Empty-cell injection and the missing image cell in every bar | `NOTE_a2.md:13–23` | **PROVED** |
| Finite-square inequality | `NOTE_a2.md:25–35` | **PROVED** |
| Passage to lower asymptotic density | `NOTE_a2.md:37` | **PROVED** |
| Matching construction and maximality | `NOTE_a2.md:41–46` | **PROVED** |
| Transposed statement | `NOTE_a2.md:5` | **PROVED** |
| Reported finite checks | `a2.py:6–22`; `a2_out.txt` | **Reproduced**, with the numerical ranges detailed below |

Consequently,
\[
\boxed{d(2,b)=\frac{b}{2b-1}\quad(b\ge2),\qquad
d(a,2)=\frac{a}{2a-1}\quad(a\ge2).}
\]

## 1. Lower bound — PROVED

### Injection and the contribution of each bar

In a maximal packing, there cannot be two horizontally adjacent empty cells or \(b\) vertically consecutive empty cells: either would admit an additional allowed bar.

Map each empty cell to its right neighbor. The neighbor is covered, and the map is injective. Its image consists exactly of the covered cells whose left neighbors are empty.

Every bar contains a cell outside this image:

- For a horizontal bar, its right cell has the covered left cell of the same bar as its left neighbor.
- For a vertical bar, its \(b\) left neighbors form a vertical segment of length \(b\). They cannot all be empty, so at least one cell of the bar has a covered left neighbor.

Thus a horizontal bar contributes at most one image cell, and a vertical bar contributes at most \(b-1\). Writing
\[
\alpha=\frac{b-1}{b},
\]
the contribution of either bar is at most \(\alpha\) times its size, because \(1/2\le\alpha\). This proves `NOTE_a2.md:16–23`.

### Exact torus bound

On a rectangular torus with dimensions large enough to accommodate the bars without repeated cells, the same argument has no boundary error.

Let \(X\) and \(E\) be the covered and empty cell counts. Summing over the disjoint bars gives
\[
E\le\alpha X.
\]
If the torus has area \(A=X+E\), then
\[
\boxed{(2b-1)X\ge bA.}
\]

Equality is attained on tori compatible with the construction’s periods. Equality on every fixed torus size is not needed for the plane-density statement.

### Finite-square boundary estimate

The argument in `NOTE_a2.md:25–35` is correct. Here is explicit accounting that also covers \(N<b\).

Let \(Q\) be any translated \(N\times N\) square. Write \(X\) and \(E\) for its covered and empty cell counts. Let \(e_R\) be the number of empty cells in its rightmost column. Shift all other empty cells one step right, and call their image \(I_Q\). Then
\[
E=e_R+|I_Q|,
\qquad I_Q\subseteq Q\cap\{\text{covered cells}\}.
\]

For each bar \(B\) meeting \(Q\), put
\[
c_B=|B\cap Q|,\qquad t_B=|B\cap I_Q|.
\]
The intersections \(B\cap Q\) partition the covered cells of \(Q\).

- **Bars contained in \(Q\):** \(t_B\le\alpha c_B\), by the preceding argument.
- **Vertical bars cut by the top or bottom edge:** \(c_B<b\), and
  \[
  t_B-\alpha c_B\le\frac{c_B}{b}<1.
  \]
  There are at most \(2N\) such bars. A bar crossing both edges is counted once.
- **Horizontal bars cut by the left edge:** their sole cell inside \(Q\) lies in the leftmost column and cannot belong to \(I_Q\), whose predecessors must lie inside \(Q\). Thus they contribute no positive excess.
- **Horizontal bars cut by the right edge:** each has one cell inside \(Q\), with excess at most \(1/b\), hence at most \(1\).

Let \(h_R\) be the number of horizontal bars crossing the right edge. A row whose rightmost cell is empty cannot also have a horizontal bar crossing that edge. Therefore
\[
e_R+h_R\le N.
\]
Combining the estimates gives
\[
\begin{aligned}
E
&\le e_R+\alpha X+2N+h_R\\
&\le\alpha X+3N.
\end{aligned}
\]
Since \(E=N^2-X\),
\[
\boxed{(2b-1)X\ge b(N^2-3N).}
\]

In particular, the constant \(3N\) is valid as written. The explanation at `NOTE_a2.md:31` concerns the image of empty cells **inside the square**; a predecessor outside the square is excluded from this restricted map.

### Passage to density

For every translated square,
\[
\frac{X}{N^2}\ge
\frac{b}{2b-1}-\frac{3b}{(2b-1)N}.
\]
The error tends to zero uniformly in the square’s position and in the packing. Hence every maximal plane packing has lower asymptotic density at least \(b/(2b-1)\), including packings without an ordinary density.

This justifies `NOTE_a2.md:37` without assuming periodicity or deducing an infinite-density comparison from cardinalities alone.

## 2. Matching construction — PROVED

Set \(T=2b-1\). In every even column, place vertical bars on the intervals
\[
[kT,\ kT+b-1]\qquad(k\in\mathbb Z).
\]
In every odd column, place them on
\[
[kT+b-1,\ kT+2b-2]\qquad(k\in\mathbb Z).
\]

These are disjoint bars of length \(b\), with vertical period \(T\) and horizontal period \(2\).

Their maximality follows directly:

- In each column, consecutive bars are separated by exactly \(b-1\) empty cells. No vertical \(b\)-bar can be added, including across a period boundary.
- The empty row residues in even and odd columns are respectively
  \[
  \{b,\ldots,2b-2\},
  \qquad
  \{0,\ldots,b-2\}.
  \]
  These sets are disjoint. Thus no two horizontally adjacent cells are both empty, and no horizontal \(2\)-bar can be added.

Each column covers \(b\) of its \(2b-1\) row residues. The density is therefore
\[
\frac{b}{2b-1}.
\]
This proves the upper bound in `NOTE_a2.md:41–46` and, together with Section 1, the asserted equality.

Transposing the grid exchanges horizontal \(2\)-bars and vertical \(b\)-bars with horizontal \(b\)-bars and vertical \(2\)-bars. This proves the transposed formula.

## 3. Independent finite checks — NUMERICAL

I wrote `independent_a2.py` from the geometric definitions before reading `test_ab.py` or `check_ab.py`. It independently checks:

- valid bar shapes and disjointness;
- maximality by examining every possible additional bar;
- the empty-cell injection and each bar’s covered-left-neighbor witness;
- the exact torus density bound;
- the finite-square inequality and its boundary accounting.

Two distinct test batches passed:

| Batch | Range | Maximal configurations | Boxes | Result |
|---|---|---:|---:|---|
| Independently generated configurations | \(b=2,\ldots,8\) | 63 | 1260 | All passed |
| Original `a2.py` cases, independently verified | \(b=2,\ldots,8\) | 63 | 1260 | All passed |

Each batch contains nine configurations and 180 boxes for each \(b\). The sampled dimensions satisfy
\[
2b\le H\le4b,\qquad 4\le W\le14,
\]
and the sampled square sizes satisfy \(1\le N\le5b\).

For the second batch, `check_supplied_cases.py` uses the supplied `sparse` function only to regenerate the exact cases from `a2.py:9–15`, with the original seed and random-call order. All verification is performed by the independent geometric checker.

### Construction and removal controls

For every \(b=2,\ldots,12\), I independently verified the construction on a \((2b-1)\times4\) torus:

- the bars are disjoint;
- the packing is maximal;
- the covered fraction is exactly \(b/(2b-1)\);
- both local conditions hold.

After deleting the first vertical bar, **both** local conditions fail for every tested \(b\). This is stronger than the conjunction-failure assertion in `a2.py:21`.

The failure also has a direct explanation. Delete the bar in column \(0\), on rows \(0,\ldots,b-1\). Its newly empty cell at row \(0\) has an empty right neighbor in column \(1\), so the first condition fails. The surviving bar in column \(1\), on rows \(b-1,\ldots,2b-2\), then has all its left neighbors empty, so the second condition fails.

Finally, I reran the supplied `a2.py` successfully. Its output matched `a2_out.txt` byte for byte.

Reproducibility files are retained in the reviewer's working folder:

- `independent_a2.py` and `independent_a2_out.json`;
- `check_supplied_cases.py` and `supplied_cases_out.json`;
- `supplied_a2_rerun.txt`.

These are finite numerical checks supporting the implementation. The theorem for every \(b\ge2\) follows from the hand proof above. No mathematical **GAP** or **WRONG** item was found in the requested claims. The literature-search statement at `NOTE_a2.md:59` was not independently audited; this report makes no novelty claim.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about `NOTE_a2.md`, a working note in Japanese, and its program `a2.py`. The note was written before the text of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) and is not included; the line numbers refer to it. Its result is Theorem 2 of the published paper, with the proof in Section 3. The tests of `a2.py` are now, rewritten in English, a part of `check_packings.py`. The programs of the review are not included. The request number and the names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `6d87e265595ccd85618109b01aba54257eb16ec2cdca487a90b277388d823a3e`.
