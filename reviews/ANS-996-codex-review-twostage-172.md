# ANS-996 (excerpt): referee report on AMR-2026-172

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from the review by OpenAI Codex of a draft of [AMR-2026-172](../papers/two-stage-stateful-traversals/paper.md): the verdict, the section on computations and the disposition. The line numbers refer to the draft. The two sentences and the range of one test were corrected afterwards; this was not reviewed again. `[...]` marks the parts left out. The programs of the reviewer are not included. The text of the excerpt is unchanged. SHA-256 of the complete report: `f8d92a56081bd5602ab876f199f07a6aa39b390f22ee681a056fc66428b52046`.

**Overall verdict — CORRECT.** I withdraw no claim from ANS-958. Both theorems hold as stated. The two-stage lower bound survives all initial states, and the cycle construction gives the claimed exact shortest length. I found two wording points worth clarifying in lines 33 and 93. Neither affects a proof or a reported count.

Line numbers below refer to `paper.md` unless a different file is named. I checked the source against the PDF and TeX of [Dong and Li, *When do stateful traversals fuse?*, arXiv:2612.02336v1](https://arxiv.org/abs/2612.02336v1). The PDF identifies itself as v1. The five files listed in `SHA256SUMS` matched their digests, including `paper.md` beginning `9700bed2` and `programs/verify.py` beginning `cf63f6c9`.

[...]

## 4. Verification and controls

**CORRECT — PROVED algorithm, `programs/verify.py` lines 15–61.** At depth \(n\), a search node records the guessed boundary, the two source registers under that guess, the fused register, and the accumulated output mismatch. Lines 39 and 44–48 enforce boundary consistency at acceptance and update the registers correctly. Each word and start have exactly one consistent boundary. Merging equal nodes preserves every possible continuation, and breadth-first order gives the minimum length. Exhaustion proves safety. The direct comparison in lines 23–31 includes the final state.

**CORRECT — COMPUTED, paper lines 85–93 and `output/verify.log` lines 1–9.** I ran the frozen program with bytecode writing disabled. It exited successfully, and its 662 output bytes matched the saved log exactly.

| Test | `verify.py` lines | Reproduced result |
|---|---:|---|
| Random binary pipelines on two or three states, direct search through length 9 | 218–229 | 3,000 cases, 0 discrepancies within the cutoff |
| Complete binary transition tables on 1–3 states, every ordered \(s,t\) | 64–116 | 6,626 cases, 0 failures |
| Loop-allowed digraphs on 1–3 vertices, every ordered \(s,t\), plus 100 random instances on 4–6 vertices | 119–163 | 4,774 cases, 0 failures |
| Exact cycle minima and explicit witnesses for \(1\le p,q\le10\) | 166–196 | 100 pairs, 0 failures |
| Full cycle characterization with one extra state, \(p+q\le8\), lengths 0–10 | 197–211 | 524,032 start/word pairs, 0 failures |

The direct random comparison accepts a search result exceeding nine when bounded enumeration finds no witness. The exhaustive instance totals are \(\sum_{n=1}^3 n^{2n}n^2=6,626\) and \(\sum_{n=1}^3 2^{n^2}n^2=4,674\) before adding the 100 random graphs.

**CORRECT — COMPUTED independently.** I wrote a direct schedule evaluator and a second exact search. The latter keeps, for every possible starting state of \(g\) simultaneously, its current state and whether its output has differed from the fused output. At termination it selects the entry indexed by the actual current \(f\)-state. This gives a finite deterministic search without a guessed boundary.

- Direct execution verified the full marker characterization on 1,020,816 start/word pairs across all 6,626 DFA instances, through length \(n+1\) for each \(n\). It verified the full cycle characterization on 573,160 pairs for all 28 positive \(p,q\) with \(p+q\le8\), one extra state and lengths 0–10. The latter range includes \((1,7)\) and \((7,1)\), omitted by the two `range(1,7)` loops at lines 198–199 despite the broader label at line 210. The submitted total of 524,032 is therefore correct for its actual loops.
- Exact vector search agreed with transitive closure on all 4,674 small graph instances and with the length formula on all 100 cycle pairs. For \(6\le m\le40\), I also tested every start and both first bits on \(x0^j1\) through the predicted minimum for the padded family. All results agreed.
- For 1,474 binary DFAs on two or three states with start \(0\) and one accepting state \(t\ne0\), I tested the unprefixed pair on every start and ordinary letter followed by a delimiter, and the prefixed triple on every start and ordinary prefix of length at most \(n-1\) followed by a delimiter. The pair failed while the triple passed in 253 cases. Both failed in 1,092 and both passed in 129.

**GAP — repairable range statement, lines 87 and 91, `verify.py` lines 198–211 and `output/verify.log` line 7.** Line 91 says “the full set of counterexamples for p+q ≤ 8 on all words of length at most 10.” The frozen program checks 26 of the 28 parameter pairs. The two omitted pairs account for \(2\cdot12\cdot2047=49,128\) additional start/word pairs. My independent run covered them with zero failures. To make the frozen reproduction cover the stated range, change both loops to `range(1, 8)` and update the log total to **573,160**. Alternatively, qualify the reported range by \(p,q\le6\). The proof of Theorem 2 covers both omitted pairs.

### Negative controls

**CORRECT — PROVED and COMPUTED, line 93, `verify.py` lines 66–79, 99–116, 179–184 and 212–215.** The marker controls compare the shortest length, with safety encoded as `None`. The distinction matters for the first control.

| Modification | Disagreements in minimum, including safety | Changes in safety alone |
|---|---:|---:|
| Identify \(b\) with \(s\) and retain the original DFA row at \(s\) | 3,516 / 6,626 | 252 / 6,626 |
| Pass the intermediate bit in every state | 5,484 / 6,626 | 5,484 / 6,626 |

I reproduced both columns independently. With \(b=s=t\) in the one-state looping DFA, both schedules pass the first marker from \(i\), so the modified pipeline is safe despite acceptance of \(\varepsilon\). With \(s\ne t\) reachable, merging \(b\) into \(s\) removes a delay and gives distance plus one. With unconditional pass-through, both schedules reproduce the marker from \(i\) and emit zeros elsewhere, so every instance is safe. Line 93 could specify “passes the bit in every state” to identify the exact mutation.

Replacing \(g(t,1)\) by the default \((d,0)\) makes every \(Q\)-state inaccessible to the source second traversal on nonempty inputs, since \(f\) never ends in \(Q\). The fused schedule also loses its sole transition into \(Q\). Both return \((d,0^{|w|})\) on every nonempty word. This proves the control for all positive \(p,q\). The frozen run found 25 of 25 safe, and my exact search found 100 of 100 safe for \(1\le p,q\le10\).

## 5. Disposition

**Theorems 1 and 2 — CORRECT, PROVED.** I withdraw no mathematical claim. **Section 4 — GAP in the stated coverage of the frozen program.** The independent computation fills the two missing cases. The submitted code and log need the range correction above to reproduce the full claim. Section 5, line 97, reports a limited historical search. I checked the cited v1 source and made no independent novelty assessment.
