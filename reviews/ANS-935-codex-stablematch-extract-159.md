# ANS-935 (excerpt for AMR-2026-159): swapping in roommate matching

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review. Only its Section 3 is included, without changes; it is the source of [AMR-2026-159](../papers/roommate-swapping-not-strategy-proof/paper.md). Other sections are in [the excerpt for AMR-2026-158](ANS-935-codex-stablematch-extract-158.md). SHA-256 of the complete report: `865b24b6242beb2165507f3b0cab14a2e08cbdfee8b586af3654fd7496ec20de`.

## 3. PROVED — A forced manipulation of Algorithm 7

[Leng and Roy, Appendix D.1, Conjecture 1, p. 25](https://arxiv.org/pdf/2508.14194v1#page=25) say “Algorithm 7 is not strategy-proof for any Selection Rule F.”

The input includes the initial assignment. Each room has two occupants. Agent \(i\)’s utility is its binary value for its room plus its binary value for its roommate. The latter values are symmetric. A swap is allowed exactly when both exchanging agents strictly improve under their reports. The rule chooses among allowed swaps and the algorithm stops when none remain.

Use rooms \(1,2,3\) and initial assignment \(ab\mid cd\mid ef\), with room order fixed throughout. Give value one to precisely the following undirected roommate pairs:
\[
ac,\quad af,\quad bd,\quad cd,\quad ef.
\]
The sets of rooms worth one are as follows.

| Agent | Rooms |
|---|---|
| \(a\) | \(2\) |
| \(b\) | \(3\) |
| \(c\) | none |
| \(d\) | \(3\) |
| \(e\) | \(1,2,3\) |
| \(f\) | \(1\) |

Only \(e\) changes its report, declaring room 3 worth zero. The roommate matrix stays symmetric.

The table gives the complete sets of blocking swaps. Utility vectors are in alphabetical order and use the reports for that run.

| Report | Assignment | Utilities | All blocking swaps |
|---|---|---|---|
| Truth | \(ab\mid cd\mid ef\) | \(0,0,1,1,2,1\) | \(bf\) |
| Truth | \(af\mid cd\mid be\) | \(1,1,1,1,1,2\) | none |
| Lie | \(ab\mid cd\mid ef\) | \(0,0,1,1,1,1\) | \(bf\) |
| Lie | \(af\mid cd\mid be\) | \(1,1,1,1,0,2\) | \(de\) |
| Lie | \(af\mid ce\mid bd\) | \(1,2,0,2,1,2\) | \(ae\) |
| Lie | \(ef\mid ac\mid bd\) | \(2,2,1,2,2,2\) | none |

For a hand check, if \(xy\) and \(zw\) occupy rooms \(r,s\), the gain to \(x\) from exchanging with \(z\) is
\[
v_x(s)-v_x(r)+h_x(w)-h_x(y).
\]
Check the analogous expression for \(z\). At the initial assignment the only mutual improvement is \(bf\), with gains \(1,1\). At \(af\mid cd\mid be\), the swap \(de\) gives \(d\) a gain of one. It gives \(e\) zero truthfully and one under the lie. At \(af\mid ce\mid bd\), \(a,e\) each gain one by swapping. At the final assignment under the lie, only \(c\) has reported utility below two, ruling out a mutually improving swap.

Truth gives \(e\) room 3 with \(b\), worth \(1+0=1\). The lie gives \(e\) room 1 with \(f\), worth \(1+1=2\) under its true values. Every nonterminal row has exactly one allowed swap, so even a rule that examines the full report or the history has no discretion. Relabelling transports the example to any prescribed six-agent starting assignment. This proves the conjecture for the algorithm with the initial assignment supplied as in its input specification. [Definitions, pp. 4–5, and Algorithm 7, p. 25](https://arxiv.org/pdf/2508.14194v1#page=25)
