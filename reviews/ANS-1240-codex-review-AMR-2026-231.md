# Independent review of *Three picking orders suffice for thirteen items on the five-cycle*

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-231](../papers/five-cycle-three-picking-orders/paper.md) in a separate session of the same kind of system as the author. The reviewer found a gap in the earlier turn bound. A further separate OpenAI Codex session checked the repaired argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and this note and a final newline are added. Nothing else was changed. SHA-256 of the original report: `2f3094bf554b61fa10c0187daa7b74b5bb85c6d4a479c87a0f39efc912717fa8`.

GAP

**PROVED — The theorem is correct after a local repair.** The three displayed words cover every profile, and every pair of tight words has a common defeating profile. Thus \(2\le \mu_{C_5}(13)\le 3\), and the minimum under the tightness restriction is three. The proof of the upper bound stands as written. The proof for tight pairs needs one correction in `paper.md`, line 84.

**COMPUTED — The finite results agree with an independent check.** I found exactly 300 tight words over the full space of length-13 words and verified a common defeating profile for each of the 45,150 unordered pairs including repetitions. Both supplied programs reproduced their saved outputs byte for byte.

**OPEN — The unrestricted two-word question remains unresolved by this argument.** The restriction to tight words matters. The paper states the scope correctly at lines 15 and 23.

## 1. GAP — The first five turns, line 84

**PROVED.** The sentence requiring repair is “The own total is at most \(8+6+3=17\) against 18.” If agent 2 starts at turn 6, her second turn can be 7. The preceding turn constraints give an upper bound of \(8+7+3=18\) for the stated promotion. Equality leaves the comparison nonpositive.

For a complete example, take `1534322511244`. The turn sets are

| Agent | Turns |
|---|---|
| 1 | 1, 9, 10 |
| 2 | 6, 7, 11 |
| 3 | 3, 5 |
| 4 | 4, 12, 13 |
| 5 | 2, 8 |

Here \(R=9\), agent 1 precedes agent 2, both pairs start before 4 and 2, agent 3 finishes before 2's second turn, and 4 starts by turn 5. Name the items by turn. Give all five agents the ranking \(1,2,\ldots,13\) from best to worst. The promotion of item 1 prescribed at line 84 already holds. Agent 2 scores \(8+7+3=18\), and deleting item 10 from agent 1 leaves \(13+5=18\).

This example illustrates the missing step in the proof by contradiction. It has a second failing arc, as the following repair shows.

**Replacement for the argument about agent 2 at line 84.** Let agent 2's turns be \(s,u,v\), where \(s\ge6\), \(u\le8\), and \(v\ge11\). For observer 2, promote agent 1's first item to the top and move the item of turn 9 immediately below the item of turn \(u\). Leave all other items in chronological order. The first promoted item was taken before \(s\). The second passes only third-party items, so both changes respect sincere picking. Agent 2's own scores stay chronological. After deleting agent 1's turn-10 item, the defect on \(2\to1\) is at least

\[
13+(13-u)-\bigl((14-s)+(14-u)+3\bigr)=s-5\ge1.
\]

This contradicts the uniqueness of \(1\to2\). Hence agent 2 starts by turn 5.

In the example, give agent 2 the ranking \(1,2,3,4,5,6,7,9,8,10,11,12,13\) and everyone else the chronological ranking. All items are still taken at their named turns. The comparison becomes \(13+6>8+7+3\). This repairs the only proof gap I found.

## 2. CORRECT — Source, model and scope, lines 9–23 and 132

**PROVED.** I checked the linked version 2 of Anholcer, Bartkowiak, Bosek and Grytczuk. The source uses additive bijective scores from 1 through 13, sincere choice, and both directions of each cycle edge. The observer values the deleted item. Deleting the least valuable target item maximizes the remaining value, so checking this deletion is equivalent to checking every deletion. The menu is fixed before the profile, and the successful word can depend on the profile. These quantifiers agree with the paper. [Source, §2.1](https://arxiv.org/pdf/2612.02800v2#page=5) · [Problem 6.4, p. 15](https://arxiv.org/pdf/2612.02800v2#page=15)

Proposition 4.15 excludes a universal word at length 13, and Theorem 4.17 uses `3541235211244` and its four cyclic relabelings. The source gives the bounds two and five. The question in line 9 is accurate. The title and theorem claim sufficiency of three, and line 23 correctly leaves open the possibility of two unrestricted words. [Source, p. 14](https://arxiv.org/pdf/2612.02800v2#page=14) · [Proof of Theorem 4.17](https://arxiv.org/pdf/2612.02800v2#page=31) · [Version and authors](https://arxiv.org/abs/2612.02800v2)

## 3. CORRECT — Maximum defect and forced scores, lines 27–56

**PROVED.** Fix one observer and name the items by turn. Her ranking is feasible exactly when each own item outranks every later item. Necessity follows from sincere choice. For sufficiency, give every other agent chronological preferences and induct on the turn. In particular an own pick at \(t\) outranks \(13-t\) items and scores at least \(14-t\).

Within the target's items, exchanging an inverted pair preserves feasibility. The item from the later turn has at least the preceding-own-turn requirements of the earlier one. Sorting therefore puts the deleted item last among target turns without changing the retained sum. Give own items weight \(-1\), retained target items \(+1\), and all others zero. Summing weight totals over the 13 ranking prefixes counts a rank-\(r\) weight \(14-r\) times.

The own and target subsequence can be made chronological. A target item ranked behind an own item that came later can move immediately ahead of the first such own item. It crosses only nonpositive weights, and all required earlier own items stay ahead of it. In the resulting subsequence a third-party item at \(t\) must follow every own turn before \(t\). Any feasible cut before \(t\) can advance to \(t\) without decreasing the prefix sum, since it passes only nonnegative weights. Every later cut is feasible. The third-party items have weight zero, so all can occupy their maximizing cuts simultaneously. This gives the formula in lines 31–34, including the zero-weight last target turn in the first sum. It agrees with [Theorem 2.1, §2.3](https://arxiv.org/pdf/2612.02800v2#page=6).

**COMPUTED.** My independent maxima are as follows. Each column \(ij\) denotes \(i\to j\).

| Word | 12 | 15 | 23 | 21 | 34 | 32 | 45 | 43 | 51 | 54 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A `1532432511424` | 1 | −10 | −6 | 0 | −2 | −2 | 0 | 0 | 0 | −2 |
| B `1243524511533` | −10 | 1 | −2 | 0 | 0 | 0 | −2 | −2 | 0 | −5 |
| C `1243514322535` | −2 | −2 | 1 | −8 | −5 | 0 | −2 | −2 | 0 | 0 |
| `3541235211244` | 1 | −6 | −5 | 0 | −2 | −2 | −1 | −1 | −2 | −2 |
| `1552433211424` | 1 | −10 | −9 | 0 | 4 | 4 | 0 | −5 | 0 | −4 |
| `1254332511424` | 1 | −10 | −10 | −2 | 3 | 3 | −1 | −5 | 1 | −2 |
| `1534322511244` | 1 | −10 | −5 | 1 | −2 | −4 | 0 | 0 | 0 | −2 |

The first three rows agree with lines 44–46. The fourth agrees with the source's table after interleaving the two directions. All five rotations are tight by symmetry.

**PROVED.** On each exceptional arc the first own pick precedes the target's first pick. If the own scores are \(p,q,r\), the two retained target items are worth at most \(2p-3\). Strict failure and integrality give \(p\ge q+r+4\). The turns 9 and 10 force \(q\ge5\) and \(r\ge4\), so equality holds throughout. The retained scores must be 12 and 11. Both items must have gone before turn 9, since otherwise the observer would take one then. This proves the failure condition including the boundary at equality.

## 4. CORRECT — Three-word coverage, lines 58–64

**PROVED.** Suppose all three words fail on one profile. Agent 1 takes her favorite first in each. Write \(T\) for her next two items. In A, agent 2 takes one of them at turn 4. In B, agent 5 takes both at turns 5 and 8.

B and C have the same first five pickers in the same order. Strict preferences give identical items on these turns. The member of \(T\) taken at turn 8 in B is therefore available at turn 6 in C, where agent 1 takes it. Failure of C forces agent 2's top three items to occupy turns 2, 4 and 8 in C. These are disjoint from agent 1's top three, which occupy turns 1, 5 and 6. In A only two items besides agent 1's favorite have gone before turn 4. At least one of agent 2's top three remains, so she cannot take a member of \(T\). This proves coverage for every profile.

## 5. CORRECT — Counts, latest turn and normalization, lines 68–83

**PROVED.** The following argument assumes all arc maxima are at most one, a condition satisfied by both universal and tight words.

- **Counts, line 70.** In the promoted block of \(2p+1\) items, subtract twice the best possible own sum from the block total. This yields
  \[
  (2p+1)(13-p)-p(27-p)=13-p(p+2).
  \]
  A further target item can be deleted, and additional retained items only help. For \(p=0,1,2\) the bounds are \(13,10,5\). A minimum of at most one therefore gives a total at most \(1+2+2+3+3=11\). With minimum at least two, a count of at least four requires at least \(4+3+3+2+2=14\). The only counts are three triples and two pairs.
- **Eligibility and latest second turn, lines 72–74.** In `22333` every vertex has a triple neighbor. In `23233` the isolated triple between pairs is the only ineligible vertex, and the adjacent triples serve each other and the two pairs. Thus at least four agents must have picked twice by \(R\). Against the specified triple, promotion of three items gives at least 10 before subtracting later own scores, or at least 12 if the target starts first. A pair has at most 6 left. A triple with \(R\ge10\) has at most \(4+3=7\) left. Both cases exceed the defect cap. Adjacent pairs would force \(R\ge10\), so the pairs are separated.
- **Single-word obstruction, line 76.** At \(R=8\) the excluded triple gets at most \(5+4+3=12\). Either neighboring pair can separately supply a promoted item worth 13, yielding two possible failing arcs. At \(R=9\) the latest owner has at most \(5+4=9\) left against 10. These cases exclude a universal word, and tightness forces \(R=9\).
- **Normalization, line 78.** To keep the defect at most one, the latest owner must take turn 10 and start before the adjacent triple. This fixes the arc \(1\to2\) under a cycle symmetry. If 4 starts after turn 8, her three picks are at 11–13 and total only 6 chronologically, giving another failure against a pair. Counting the first eight slots now gives `12233455` as a multiset and the suffix `11` followed by a permutation of `244`.
- **Start and finish constraints, lines 82–83.** If a pair starts after a neighboring triple and the triple's second turn precedes the pair's second turn \(u\), the defect is at least \(12-(14-u)\ge1\). Otherwise the promoted first target item and the second one just below the second own pick give \(13+(13-u)-(14-s)-(14-u)=s-2\). Thus a later start requires \(s=2\). If 4 preceded either pair, she would start at 1 and both pairs would need slot 2. Agent 3 cannot start after 2 because 1 already precedes 2. Agent 5 starting after 2 would also start after her neighbor 1 and could start no earlier than 3. Finally, if 3's second pick followed 2's second, it would be at turn 5 or later, giving defect at least \(10-9=1\) on \(3\to2\). All these extra failures contradict tightness.

**GAP — Line 84, repaired in §1 above.** The argument for agent 4 is correct because her last two scores total at most 5 and agent 3 starts earlier. The repaired comparison forces 2 to start by 5. The other three agents precede 2 or 4 as established above. Thus all five appear by turn 5, and the remaining three picks through turn 8 are one each of 3, 2 and 5 with 3 before 2. This proves line 86.

## 6. CORRECT — Common defeating profiles, lines 90–113

**PROVED.** A cycle symmetry is uniquely determined by the image of the directed edge \(12\). Normalize the first word to that edge and use the second word's exceptional edge to select the row. Complete each prefix below by appending unused items in the order `12345abcdefgh`. Each row supplies one fixed profile for both runs.

| Second arc | Agent 1 | Agent 2 | Agent 3 | Agent 4 | Agent 5 |
|---|---|---|---|---|---|
| 12 | `12a` | `2a` | `3bc` | `4bc` | `5bc` |
| 15 | `125` | `c2a5` | `3a` | `4b` | `c2b5` |
| 23 | `12a` | `23ba` | `3b` | `4ca` | `5ca` |
| 21 | `12a` | `21a` | `3bc` | `4bc` | `5bc` |
| 34 | `12ac` | `2ac` | `34bc` | `4bc` | `5c` |
| 32 | `12a` | `2ab` | `32b` | `4c` | `5c` |
| 45 | `12ac` | `2ac` | `3c` | `45bc` | `5bc` |
| 43 | `12ac` | `2ac` | `3bc` | `43bc` | `5c` |
| 51 | `12ab` | `2a` | `3cb` | `4cb` | `51b` |
| 54 | `12ac` | `2ac` | `3c` | `4bc` | `54bc` |

Outside row `15`, the first five choices are the pickers' own numerals. In turns 6–8 the target's other neighbor acts before the target by line 83. The following allocations of letters follow by crossing out the five numerals.

- In `12` and `21` the target takes `a` and the two others divide `b,c` in arrival order. In `32` the other observer precedes the target, taking `b` in the first run and `a` in the second. Agent 2 gets the remaining one, and the third picker gets `c`.
- In `23` the assignments by agent are \(3:b,2:a,5:c\) and \(3:b,1:a,4:c\). In `51` they are \(2:a,3:c,5:b\) and \(2:a,1:b,4:c\). The precedence required in these assignments is exactly the target's other neighbor acting before the target.
- In `34`, `45`, `43` and `54`, the two nontarget pickers in the first run have initial letter choices `bc` or `c` followed by the unused letters. At most two act, so neither needs `a`. In the second run the corresponding choices are `ac` or `c`, leaving `b` for the target. In particular, if the `c` picker acts first, the opposite letter is still available.
- In `15`, the earlier of 2 and 5 takes `c` and the later takes `2`. The later is 2 in the first run and 5 in the second by line 82 and its reflection. Agent 1 takes `1`, and 3 and 4 take their numerals. In the first run 3 takes `a` before 2 acts again, and 5 takes `b`. In the second, 4 takes `b` before 5 acts again, and 2 takes `a`. Each target takes `5` on her second turn.

Thus the first eight items are exactly `12345abc`. The observer takes her favorite and then `d,e` at 9 and 10. The target takes the observer's second and third favorites in the first eight turns. Deleting the target's final item gives \(12+11-(13+5+4)=1\) in both runs. Relabeling the agents back preserves the common profile property. This proves the restricted lower bound.

## 7. CORRECT — Enumeration, programs and examples, lines 115–126

**COMPUTED.** I wrote `independent.py` and `profiles.py` from the definitions. My full enumeration used disjoint turn sets for adjacent agents and did not assume the normalization in Section 4.

For each arc, I ranked items from best to worst using three counts of already ranked own, target and third-party items. Within each class one may use chronological order because earlier items have nested subsets of the later items' own-turn prerequisites, and swapping items within a class preserves the objective. If the next unranked own turn is \(t\), the next target or third-party turn is available precisely when it precedes \(t\), taking \(t=14\) after all own turns. The next own item is always available. With \(k\) items ranked, the next score is \(13-k\). Subtract it for an own item, add it for a target item except the last, and otherwise add zero. Maximizing over these transitions gives the exact defect, including the empty-target case under the source convention.

I screened disjoint masks in both directions. Chronological scores differing by more than 14 already force a defect above one because deletion costs at most 13. Of 363,382 unordered distinct disjoint mask pairs passing that screen, 43,928 passed both exact bounds. The empty-empty case has zero defect. I extended compatible masks around the cycle, taking the fifth mask as the complement and checking both closing edges. I fixed the first picker to 2 by rotation and discarded partial assignments with more than one positive directed maximum. This covers every universal or tight word up to rotation. There were zero universal words and 60 tight words with that first picker. Rotating gave 300 distinct tight words, 30 per directed edge.

The 30 words for \(12\) agreed exactly with `output/audit.txt`. I also checked all 5,040 candidates in the paper's smaller search independently. There are \(8!/(2!)^3\) prefixes, one third with 1 before both copies of 2, and three tails. The 30 survivors again agreed. The adverse controls at line 117 have the stated defects, as shown in the table above.

**COMPUTED.** I simulated the profiles directly for all 100 ordered exceptional-arc combinations and all \(300\cdot301/2=45{,}150\) unordered word pairs with repetition. I checked that each observer scored \(13,5,4\) and valued the target's first two items at 12 and 11 in either order. The three submenu examples in `output/replay.txt` reproduced the following complete pick histories.

| Submenu | First run | Second run |
|---|---|---|
| A, B | `1c324a5bdefgh` | `1c432ab5defgh` |
| A, C | `15324bacdefgh` | `12435acbdefgh` |
| B, C | `15342bcadefgh` | `15342acbdefgh` |

**CORRECT — PROVED and COMPUTED.** Lines 121–126 give valid defeating profiles for the rotation triples. Appending `ijklm` to each ranking in the two rows gives the following runs in the indicated shift order.

| Shifts | Pick histories |
|---|---|
| 0, 1, 2 | `abcdefghijklm`, `adbcefhgijklm`, `bcdaeghfijklm` |
| 0, 1, 3 | `abcdefghijklm`, `bdaecghfijklm`, `daebchfgijklm` |

Each exceptional comparison fails by one. The complementary pair of shifts has distance one or two, and translations act transitively on each of those two classes. I also replayed all ten translated triples. Every three-element subset of the five rotations fails on some profile.

**CORRECT — COMPUTED.** I inspected `programs/audit.py` lines 11–49 and 52–87 and `programs/replay.py` lines 5–67 and 70–94. The subset calculation maximizes over all feasible ranking extensions and all target deletions. The replay uses fresh availability for every draft and the same rankings for both words. Its pair-set equality tests the claimed coverage including repetitions. I verified all seven listed SHA-256 digests and ran both programs sequentially with bytecode writes disabled, capturing output in memory. The 38 audit lines and 20 replay lines matched the saved files exactly.

## What failed and what I did not check

**GAP — PROVED.** Line 84 loses one point when the second own turn is 7. Moving the turn-9 item immediately below the second own pick repairs the proof for every \(s\ge6\). The three-word menu and the restricted minimum both survive.

**OPEN.** I did not search all unrestricted pairs or decide whether \(\mu_{C_5}(13)=2\). I checked the [version-1 formalization page](https://the-omega-institute.github.io/trureturing-mdbook/Problems/anholcer-2026-problem-7-4-c5-universality.html) for the statement it addresses. I did not verify its Lean development, the separate preprint cited by the source, unrelated source results, or the historical search account at line 128. I ran the release checks in memory because `run_checks.sh` creates a temporary directory inside the read-only release. The system denied the requested priority adjustment for the independent enumeration, which ran at default priority and completed within the resource limits.
