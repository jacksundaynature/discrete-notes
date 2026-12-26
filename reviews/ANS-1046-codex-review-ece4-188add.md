# Referee review of the four-agent addition to report 188 — ANS-1046

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of Section 7 of [AMR-2026-188](../papers/envy-cycle-best-responses-ef1/paper.md), the file `four.md`, and about earlier copies of its programs `verify4.py` and `n4.cpp`; the line numbers refer to them. The counts and the controls were changed as recommended, the docstring was corrected, and `verify4.py` was extended; this was not reviewed again. The programs of the reviewer are not included. In this copy the number of the report is added to the title. Apart from this, this note and a newline at the end of the file, nothing was changed. SHA-256 of the original report: `788c9b0aee37d504300c128e7545b00b80274d8f76ed10ba4792ae06dfcb26f7`.

**CORRECT — PROVED.** I withdraw no claim. For both Priority and Preferred-Item, every fixed cycle order gives agent 4 best-response value \(3\), and every best response yields \((ac,d,e,b)\). The hand proof covers every admissible valuation report and preference list. The EF1 conclusion and the extension to every \(n\ge 4\) follow.

**CORRECT — COMPUTED, with a qualification on the count.** Both programs and my independent enumeration give eight terminal allocations **in the relaxed search** for each variant. Exactly six are realizable by fixed reports under Priority and seven under Preferred-Item. The distinction matters for interpreting the checks in `four.md:31`. The upper bound and the fixed report attaining it are valid.

## 1. Mechanism and instance

**CORRECT — PROVED.** `four.md:3–14, 27` agrees with the source, `p.tex:189–192, 198–202, 209, 215–218, 228–229, 254–263, 269`, and with `paper.md:19–26, 30`.

Envy is strict and uses reported values. Among sources, those with outgoing edges have priority, with ties broken by increasing agent number. If none has an outgoing edge, the first source wins. Priority uses the fixed item order. Preferred-Item uses the selected agent’s first available item on her list, which may be independent of her valuation. Cycles rotate toward the envied bundles until the graph is acyclic, including after the last addition.

The three fixed additive reports are \((0,1,1,0,0)\), \((0,1,0,0,0)\), and \((1,1,2,0,2)\). Their lists under Preferred-Item are \(abcde\). Agent 4, denoted \(X\), has additive true values \((H,3,H,1,1)\). For the theorem take \(0<\alpha\le 1\) as in the source and \(H>\max\{3,3/\alpha\}\). The proof uses only nonnegativity and normalization to exclude envy of empty bundles, so its upper bound covers the full monotone subadditive domain.

## 2. Hand proof

| Reference in `four.md` | Verdict | Finding |
|---|---|---|
| 14–16 | **CORRECT — PROVED** | The first two recipients are 1 and 3. The third depends on whether \(X\) envies \(a\). |
| 18 | **CORRECT — PROVED** | The swap of 2 and 3 is forced. Agent \(X\) cannot acquire \(a,b,c\) in this branch. |
| 20 | **CORRECT — PROVED** | Agent 2 receives \(d\). Only 2 and \(X\) can receive \(e\). |
| 22 | **CORRECT — PROVED** | The exchange of \(de\) and \(b\) leaves \(X\) empty. |
| 23 | **CORRECT — PROVED** | The two cycles listed exhaust the first rotations. The possible further swap is exactly as stated. |
| 25–27 | **CORRECT — PROVED** | The upper bound is 3, the allocation at value 3 is unique, and one additive report attains it for every cycle order. |

### First three additions

Initially every agent is a source without outgoing edges, so 1 takes \(a\). Agent 3 then envies 1 and precedes \(X\) among envious sources, so 3 takes \(b\). At \((a,\emptyset,b,\emptyset)\), agents 1 and 2 envy 3. Agent 3 values \(a\) and \(b\) equally. Thus 1 is the first envious source if \(X\) does not envy \(a\), and otherwise 2 is. This gives the split at line 16. An empty agent has no incoming edge, so \(X\) cannot enter a cycle while empty.

### Agent \(X\) envies \(a\)

At \((a,c,b,\emptyset)\), 2 envies 3 and 3 envies 2. Agent 1 has no incoming edge from 2 or 3, and \(X\) is empty. The unique cycle gives \((a,b,c,\emptyset)\).

For a fixed report one can sharpen line 18. Agent \(X\) still envies \(a\), since her own bundle and agent 1’s bundle are unchanged. Agent 1 envies 2 and 3, so **\(X\) must take the fourth item**. Call it \(t\), with \(u\) the remaining item. The fixed agents value \(t\) at \(0,0,\le 2\), respectively, and hold bundles worth \(0,1,2\) to themselves. None envies \(X\). Agent 1 still envies 2 and 3, so only 1 or \(X\) can take \(u\).

If \(X\) takes \(u\), she keeps \(de\). If 1 takes \(u\), the only possible exchange among the fixed agents is between 1 and 3 when \(u=e\), since \(3\) values \(ae\) at \(3>2\) and \(ad\) at \(1<2\). Agent \(X\) keeps \(t\) in either case. This also explains why line 18’s inclusion of \(\emptyset\) is a harmless upper bound.

### Agent \(X\) does not envy \(a\)

At \((ac,\emptyset,b,\emptyset)\), agent 1 has no outgoing edge, 2 envies 3, and 3 envies 1 because \(3>1\) in her report. Agent 2 is the first envious source and takes \(d\). At \((ac,d,b,\emptyset)\) the fixed edges are \(2\to3\to1\). No fixed agent envies \(X\), and only 2 and \(X\) can receive \(e\).

If 2 takes \(e\), the fixed cycle \(2\leftrightarrow3\) exchanges \(de\) and \(b\). Agent \(X\) stays empty.

If \(X\) takes \(e\), the fixed edges are \(2\to3,\ 3\to1,\ 3\to X\). Agent 1 has no outgoing edge. Every cycle must therefore be one of
\[
X\to3\to X,\qquad X\to2\to3\to X.
\]
With no cycle \(X\) keeps \(e\). The longer cycle gives \((ac,b,e,d)\), where the only fixed edge is \(3\to1\), so \(X\) has no incoming edge. The shorter cycle gives \((ac,d,e,b)\), where the fixed edges are \(2\to X\) and \(3\to1\). The only remaining possible cycle requires \(f_X(d)>f_X(b)\) and swaps \(X\) with 2, again giving \((ac,b,e,d)\). This covers every choice when cycles coexist.

### Attainment and best responses

The possible bundles of \(X\) lie in \(\{\emptyset,b,d,e,de\}\), with true values \(0,3,1,1,2\). Only \((ac,d,e,b)\) gives her \(b\).

With the additive report \((0,2,0,1,1)\) and list \(abcde\), \(X\) values \(a\) at zero. At \((ac,d,b,\emptyset)\) she envies both \(d\) and \(b\), blocking 2 and leaving herself the sole envious source. After taking \(e\) she envies only \(b\). The unique cycle swaps her with 3, and she then envies nobody. The same report works for every fixed order. This proves both assertions of `four.md:12` about best responses.

## 3. Fairness and additional agents

**CORRECT — PROVED.** `four.md:12, 29`, `paper.md:92–94`, `p.tex:198–202, 254–263`.

Removing either good from \(ac\) leaves \(X\) true value \(H\) in agent 1’s bundle. Her own value is \(3<\alpha H\), so neither removal satisfies the required inequality. For each prescribed \(\alpha>0\) in the source’s range, choose \(H\) as above.

Append agents numbered \(5,\ldots,n\) with identically zero reports and arbitrary lists. While empty they have no incident edges. After cycle elimination the original four agents induce an acyclic graph and thus have a source. Any original envious source precedes every added agent by the outgoing-edge rule. If no source is envious, an original source wins by index. Induction keeps the appended agents empty. The global cycle order restricts to a fixed order on the original four, for which the proof already applies. Agent 4 retains her number and the same best-response outcomes.

## 4. Programs and independent enumeration

**CORRECT — PROVED for search coverage.** `four.md:31`, `verify4.py:14–54`, `n4.cpp:13–39, 42, 45, 53–54`.

At each graph construction the search permits \(X\) to point to any subset of the other nonempty bundles. Every legal report induces one such subset. Preferred-Item permits every available choice for \(X\) in the relaxed search. Every legal list induces one such choice. Branching over all directed simple cycles includes the first cycle in every fixed order. Each rotation strictly increases the own reported value of at least one fixed agent and decreases that of no fixed agent. There are finitely many bundles and only five additions. The relaxed search therefore terminates, and the current allocation suffices for its future choices. With the fixed additive witness and fixed list, the same state also suffices for the exact search over cycle choices.

**CORRECT — COMPUTED.** `verify4.py:56–76`, `out_verify4.txt:1–16`, `n4.cpp:19–39, 54–71`. The four manifest entries verified. Running the supplied Python program reproduced the saved output byte for byte. I independently implemented the rules before reading the submitted proof and programs, using recursive allocation states, all 20 directed simple cycles on four vertices, and all Boolean choices of outgoing edges for \(X\) to nonempty opponents. I also called the C++ enumeration routine from a separate fixed-instance driver in both modes.

| Variant | Independent states | C++ states | Relaxed terminal allocations | Allocations with \(b\) for \(X\) |
|---|---:|---:|---:|---:|
| Priority | 20 | 20 | 8 | 1 |
| Preferred-Item | 21 | 21 | 8 | 1 |

Both enumerations returned the following common set. A dash denotes the empty bundle. The last column gives fixed additive witnesses found independently. The list is \(abcde\) unless specified.

| Allocation | Priority | Preferred-Item | Witness for \(X\) |
|---|---|---|---|
| \((a,b,c,de)\) | Yes | Yes | \((1,0,0,0,0)\) |
| \((ac,b,de,-)\) | Yes | Yes | \((0,0,0,0,0)\) |
| \((ac,b,e,d)\) | Yes | Yes | \((0,0,0,1,0)\) |
| \((ac,d,b,e)\) | Yes | Yes | \((0,0,0,1,1)\) |
| \((ac,d,e,b)\) | Yes | Yes | \((0,2,0,1,1)\) |
| \((ad,b,c,e)\) | No | Yes | \((1,0,0,0,1)\), list \(abced\) |
| \((c,b,ade,-)\) | No | No | — |
| \((c,b,ae,d)\) | Yes | Yes | \((1,0,0,1,0)\) |

**PROVED — exact interpretation of the count.** In the \(ac\) branch the goods \(a,c\) stay together forever. In the other branch \(X\) must take the fourth item and keeps it, as proved above. This excludes \((c,b,ade,\emptyset)\) in both variants and \((ad,b,c,e)\) under Priority, where the fourth item is \(d\). Under Preferred-Item the displayed report takes \(e\) first, ties \(a\) with \(e\), and lets 1 take \(d\). The other six witnesses follow by the case analysis above. Hence the exact counts are six and seven. I recommend writing “8 final allocations **in the relaxed search**” at `four.md:31`.

**CORRECT — program scope.** `verify4.py:4, 18–20, 45, 50–54` uses a LIFO stack, so the docstring’s “breadth-first search” is **WRONG** as a traversal description. Replacing it with “depth-first search with a visited set” repairs the wording. Coverage is unaffected. The fixed-report branch uses the common item order, exactly the witness list at `four.md:27`.

`n4.cpp:40–54, 56–73` randomly generates and modifies candidates, then exhaustively explores each candidate’s relaxed runs. Lines 57–67 intersect the pair information over allocations with the same strategic bundle and score possible failures for supersets. A search hit still requires a legal attainment witness. The file has no standalone replay of F or fixed-report check. My driver supplied F to `rec` directly. The empty conditional at line 21 is redundant and the following `continue` correctly skips the strategic row. The arrays and masks suffice for five goods. The historical search and subsequent entry reductions mentioned at `four.md:33` are **unverified** from the supplied files. The theorem is independently reproducible.

## 5. Controls

**CORRECT — PROVED.** `four.md:31`, `verify4.py:67–75`, `out_verify4.txt:10–13`. A positive result in the relaxed search alone leaves a **GAP** if used to infer a legal deviation. The following fixed witnesses close it. In both controls use \(X\)’s additive report \((1,0,0,0,0)\) and list \(abcde\).

- **Agent 2 reports zero for \(b\).** After 1 takes \(a\) and 3 takes \(b\), \(X\) blocks 1, and 2 has no outgoing edge. Agent \(X\) takes \(c\). The cycles \(1\to X\to1\) and \(1\to3\to X\to1\) both transfer \(a\) to \(X\). She then has no outgoing edge and keeps \(a\).
- **Agent 3 reports zero for \(a\).** After 1 takes \(a\), only \(X\) envies it. She takes \(b\), and the unique cycle exchanges \(a\) and \(b\) between 1 and \(X\). She keeps \(a\).

Thus either change gives at least \(H>3\) under both variants for every cycle order.

**CORRECT — COMPUTED.** `verify4.py:67–76`, `out_verify4.txt:7–16`. I reproduced all printed bundle sets in the relaxed search. The independent terminal counts were as follows.

| Entry changed to zero | Priority | Preferred-Item | \(a\) or \(c\) reachable in the relaxation |
|---|---:|---:|---|
| Agent 1, \(c\) | 6 | 6 | No |
| Agent 2, \(b\) | 18 | 31 | Yes |
| Agent 3, \(a\) | 9 | 26 | Yes |
| Agent 3, \(e\) | 6 | 6 | No |

For the first and fourth changes the relaxed bundle set is \(\{\emptyset,d,de,e\}\), so the value is at most 2. The same set occurs in the Standard control with four relaxed terminal allocations. The requested four-agent theorem stands for both stated variants.
