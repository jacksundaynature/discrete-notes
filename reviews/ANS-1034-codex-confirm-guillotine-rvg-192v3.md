# Confirmation review of report 192, frozen version 3

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the changes from the second to the third draft (v2 to v3) of [AMR-2026-192](../papers/guillotine-rectangulations-vertex-guarding/paper.md); the line references are to v3. The two gaps in wording that it found were repaired afterwards; this was not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `c8bf546fcf999a84b35e36e419f0c74c93bab8a6ead46858a075834e3f8c639e`.

**Verdict — CORRECT, PROVED for the “at most \(k\)” problem.** Two wording gaps remain in the padding remark and the review history. Both have short repairs. I verified the requested manifest hash `ac45126c…` and all 19 entries. Line numbers refer to frozen-v3 `paper.md` unless a program or review is named.

## Proof and statement changes

| Lines | Verdict | Finding |
|---|---|---|
| 13, 80 | **CORRECT** | The decision problem and the reduction both use “at most \(k\)” with the stated budget increment. |
| 7, 19, 102 | **CORRECT** | The starting class now specifies 3-connected cubic planar graphs of girth greater than three, as required by [Uehara, Theorem 3, p. 2](https://www.jaist.ac.jp/~uehara/pdf/triangle.pdf#page=2). |
| 19 | **GAP** | “A smaller cover can be padded to size \(k\)” requires \(k\le |V(G_0)|\). The cube graph with \(k=9\) has a cover of size at most nine and no nine-vertex subset. Insert “For \(0\le k\le |V(G_0)|\), any smaller cover can be padded to size \(k\). Larger exact-size instances are immediate no-instances and can be mapped to a fixed no-instance, for example the cube with budget zero.” |
| 7, 23, 103 | **CORRECT** | The computed embedding gives a plane graph, 3-connectivity implies biconnectivity, and \(3\le4\). Write “maximum degree **at most** 4” in both places to make the bound explicit. Keeping only used grid edges gives the required subdivision. [Duncan and Goodrich, §7.3.1, Theorem 7.3](https://cs.brown.edu/people/rtamassi/gdhandbook/chapters/orthogonal.pdf#page=12) |
| 70–72 | **CORRECT** | For \(L=1\) the original edge forces a covered endpoint and contributes zero internal vertices. The remaining argument applies to odd \(L\ge3\). |
| 76–80 | **CORRECT** | The deterministic heights work for every drawing. The final count is \(|W|+11h\). |

**Lemma 6, lines 27, 48, 76–78 — PROVED.** Both filler endpoints belong to \(0.05\mathbb Z\), including at the domain boundary. Hence \(d\in0.01\mathbb Z\) and \(0<\varepsilon\le0.002<d\). Thus
\[
b<y_1<b+2d<b+3d<y_4<t.
\]
In thousandths, the side cuts have residues \(\{1,9\}\) modulo ten in even columns and \(\{2,8\}\) in odd columns. Old cuts have residue zero, and adjacent old cuts already differ by Lemma 1. These comparisons cover every shared vertical side, including adjacent fillers. The cuts at local heights 2 and 3 terminate against \(L,V,R\), and the top and bottom strips prevent new vertical cuts from reaching a horizontal filler boundary. All internal junctions are T-junctions. The four specified guards retain their incidences, and every new side vertex sees at most one target. The deletion and replacement argument therefore still gives \(\mathrm{opt}(R')=\mathrm{opt}_W+4h\). `check.py:43–55,64–72,165–169` implements the formula exactly in scaled integers and fills once. Its line 65 still says “random small offsets” and should say “deterministic offsets.”

## Computer checks — numerical

- **Lines 58–60, 88 — CORRECT.** `templates.py:36–42` now reaches every target from target zero. Connectivity and the degree tests force a single path in the two-port case. All twelve types passed, with the stated path and arm sizes.
- **Line 89 — CORRECT.** I independently enumerated edge subsets with degree pruning, traced the three chains from each branch vertex, rejected loops and repeated destinations, and required every used vertex to occur on those walks. The counts for \(3\times3,3\times4,4\times3,3\times5,4\times4\) were **4, 54, 54, 423, 1,782**. The independent filter agreed with `exhaustive.py:15–28,87–88` on every nonempty degree-qualified input. I ran `strict` on all **2,317** accepted graphs with zero failures. Each target gives one edge with two distinct ends. The branch walks traverse each branch-connected edge twice, so the length sum at `exhaustive.py:62` detects any omitted cycle.
- **Line 90 — CORRECT.** The seed-21 replay passed all 150 trials, with a maximum of 905 rectangles. `bigrandom.py:5–10` applies the revised component and simplicity filter.
- **Line 91 — CORRECT for the changed filler trials.** The seed-11 replay reproduced the full log exactly. All 60 numerical optima agreed, with 1,063–1,763 rectangles and the \(4h\) increment in every record.
- **Line 93 — CORRECT.** `ctrl.py:6–22` uses matched inputs containing LRU and disables parity variants in both runs. I reproduced 30/30 detections and 0/30 intact failures. Independently reconstructing maximal traces from rectangle corners gave one offending target in 23 broken trials and two in seven. The 30 draws contained 13 distinct edge sets.

## Status

**Lines 7–9 — CORRECT on the earlier findings, GAP in version identification.** The summaries agree with `ANS-1030:3,14–20` and `ANS-1032:3–7,76–78,94–96`. The gadget reference now correctly points to Lemma 6. “ANS-1032 reviewed the following text” can be read as covering frozen v3, including the new programs. Line 3 still says “version 1.” Identify the frozen texts explicitly and qualify the claim that all requested corrections were made until line 19 is repaired.

Suggested replacement for the last sentence of line 9 after that repair:

> ANS-1032 reviewed frozen version 2 and found the theorem correct for the at-most-\(k\) formulation, subject to the corrections given there. Frozen version 3 incorporates those corrections. The deterministic filler heights and revised programs first appear in version 3 and were outside the scope of both earlier reviews.
