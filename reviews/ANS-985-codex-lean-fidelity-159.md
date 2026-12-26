# ANS-985 — Lean fidelity review of Report 159

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `SwapNotSP.lean` of [AMR-2026-159](../papers/roommate-swapping-not-strategy-proof/lean/README.md), which is published unchanged; line numbers of the paper refer to a draft. Texts changed afterwards were not reviewed. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `8ed6b380413117698328e328dffc64cdbc4fcb609e9e975fa2a6bc7cb3cee601`.

**Overall verdict — ADEQUATE.** For six agents and three rooms, `not_strategy_proof` establishes a single profitable unilateral misreport that works under every legal selection rule. Both runs reach assignments with no allowed swap. I found no vacuous or trivialising definition.

I verified the SHA-256 of `SwapNotSP.lean` as `24e3bf6a87372616ef25c7e069bc17463f8ed86021158b8115521662a697ca08`. This was a source-level review. Compilation was assigned separately. Line numbers below refer to `SwapNotSP.lean` unless otherwise indicated. I compared the file with `paper.md` and the supplied copy of [Leng and Roy, arXiv:2508.14194v1](https://arxiv.org/abs/2508.14194v1), §2 and Appendix D.1.

## Item-by-item findings

| Item | Verdict | Lines and justification |
|---|---|---|
| Instance and reports | **ADEQUATE** | Lines 7–16, 67–83 match `paper.md` lines 35–41. The five unordered liked pairs are \(ac,af,bd,cd,ef\). The liked rooms for \(a,\ldots,f\) are respectively \(\{2\},\{3\},\varnothing,\{3\},\{1,2,3\},\{1\}\). Only \(e\)'s value for room 3 changes, from 1 to 0. Both reports use the same symmetric binary roommate values and initial assignment. |
| Assignments and utilities | **ADEQUATE** | Lines 9–10, 18–23, 67. `init` contains each agent exactly once. Every swap preserves this invariant because it applies a transposition to the entries. Thus `idxOf` finds the unique seat, division by two identifies the room, and the adjacent seat of opposite parity gives the roommate. The room test contributes exactly the reported value of that room. The fallback in `getD` is unreachable on these runs. |
| Swap | **ADEQUATE** | Lines 25–27 exchange the two agents and keep both other occupants in place, as in the source model (`arxiv.tex` lines 231–235). Algorithm 7 prints \(\mu_R(i)\) for the second deleted triple at source line 1730, where \(\mu_R(j)\) is required. Lean follows the model’s swap definition, as disclosed in `paper.md` line 56. |
| Allowed swap | **ADEQUATE** | Lines 29–33 enumerate each unordered pair once, require different rooms, and test a strict utility increase for **each** mover under the current report. This matches the source’s 2PS definition and Algorithm 7 (`arxiv.tex` lines 251, 1726–1728). Neither stationary roommate has a veto. |
| Selection rules and mandatory choice | **ADEQUATE** | Lines 35–45, 48–54, 60–65. `pick` receives the full room report, the current assignment followed by all earlier assignments, and the allowed list. `mem` requires membership whenever the list is nonempty. `run` invokes the rule only in that case and performs its chosen swap. `firstRule` exhibits an inhabitant. |
| Termination | **ADEQUATE** | Lines 47–58, 85–95, 106–107. Zero fuel returns `none`. A `some` result requires an empty allowed list. The truthful run stops after one swap with fuel 8 at the stop test, and the misreport run stops after three with fuel 6. Both outputs therefore coincide with Algorithm 7’s actual stopping points. This establishes termination for the two required runs. |
| `not_strategy_proof` | **ADEQUATE** | Lines 67–83, 85–104. The same `F`, `init`, and empty history are used for both reports. The conclusion requires two successful outputs and compares both using `util truth` for agent 4. Lines 103–104 give the strict gain \(1<2\). The fixed definitions and `lie_only_e` establish a legal unilateral deviation, sufficient to violate the source’s strategy-proofness inequality (`arxiv.tex` line 293). |
| “For every rule” | **ADEQUATE** | Lines 36–38, 61–65, 85–101. The theorem universally quantifies over `F : Rule`. Every nonterminal allowed list in either run is a singleton. `run_step` derives the forced choice from `F.mem` alone. The same witness thus works for all rules, including those that respond differently to the two reports or depend on history. |

## Scope of the universal quantifier

**Proved by inspection of the definitions.** A deterministic selector from the source can be restricted to this fixed roommate matrix and six-agent instance. It can recover earlier swaps from consecutive assignments, and the history includes the initial assignment. Requiring `mem` even on artificial inputs imposes no restriction on reachable choices. Extend a selector to any unused nonempty list by taking its first member, as in lines 40–45. Listing pairs in increasing order preserves every possible exchange.

`Rule` directly represents deterministic functions. The report’s randomized-rule claim (`paper.md` line 33) follows pointwise because every legal realization must choose the sole available pair at each step. Lean does not separately formalize probability distributions. The extension to larger even populations in `paper.md` line 54 also lies outside the six-agent theorem.

## Independent finite check

**Numerical — six agents, two reports, six report–assignment states, all 15 unordered pairs per state.** I independently represented each room by a set of two occupants, exchanged the occupants between sets, and recomputed both movers’ utilities. All six utility vectors and allowed-pair lists agreed with `paper.md` lines 43–50 and the Lean runs at lines 85–95.

| Report | Rooms 1, 2, 3 | All allowed swaps | \(e\)’s true utility |
|---|---|---|---:|
| Truth | \(ab\mid cd\mid ef\) | \(bf\) | 2 |
| Truth | \(af\mid cd\mid be\) | None | 1 |
| Misreport | \(ab\mid cd\mid ef\) | \(bf\) | 2 |
| Misreport | \(af\mid cd\mid be\) | \(de\) | 1 |
| Misreport | \(af\mid ce\mid bd\) | \(ae\) | 1 |
| Misreport | \(ef\mid ac\mid bd\) | None | 2 |

The decisive state is \(af\mid cd\mid be\). Under truth, \(e\) would receive 1 both before and after exchanging with \(d\), so strict improvement fails. Under the misreport, \(e\)’s reported utility rises from 0 to 1 and \(d\)’s from 1 to 2. The forced continuation returns \(e\) to roommate \(f\) in room 1, yielding true utility 2. This confirms the control at lines 106–107 and the incentive comparison at lines 98–104.
