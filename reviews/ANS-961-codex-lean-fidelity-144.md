# Lean fidelity review — Report 144

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the Lean proof of [AMR-2026-144](../papers/iterated-round-robin/paper.md). The Lean file in this folder is the one that was reviewed; its README and the text of the paper were changed afterwards, so line numbers for these two refer to earlier versions. In this copy this note is added, and a newline at the end of the file; nothing else was changed. SHA-256 of the original report: `d812c9f47a033aea48fe772bb79d411f7e246edb7ea57a8d9601088e237a0d9d`.

**Overall verdict — ADEQUATE.** The Lean file proves both sentences of Theorem 1 and the full statement of Conjecture 3.15. I found no harmful difference. The main documentation correction concerns the README’s review status. Two smaller qualifications concern the sequence-length hypothesis and the domain of `fam`.

I reviewed the frozen `PickingSwaps.lean` with SHA-256 `21dc63c2a2d4f71f576096317bfe6f9350cc1648416e90fe637989854a68b0b1`. Both entries in `SHA256SUMS` matched. I read the file without compiling it. The build and axiom results below come from the supplied build information and existing logs.

Line numbers refer to `PickingSwaps.lean` unless prefixed by **README**, **Report** (`paper.md`), or **Source** (the locally available `p.tex` of [Lucet et al., arXiv:2610.23040v1](https://arxiv.org/abs/2610.23040v1)). Source quotations below retain the wording with mathematical notation typeset and line breaks normalized.

## 1. Source and model

The operative source passages are as follows.

- **Static preferences and bids.** Section 2 requires “a strict linear order (ranking)” and an “additive cardinal utility function” with codomain \(\mathbb R_{\ge 0}\). It specifies \(v_i(\{g\})>v_i(\{g'\})\Leftrightarrow g\succ_i g'\) and \(v_i(S)=\sum_{g\in S}v_i(\{g\})\). Announced rankings are “potentially untruthful”. **Source 120–126.**
- **Picking and Round Robin.** The sequence is “of length \(m\) specifying which agent picks at each step” and “agents pick their preferred items among those remaining.” The fixed order starts \((1,2,\ldots,n,1,2,\ldots)\). **Source 129–130.**
- **Profit, response and equilibrium.** Definition 2.1 requires \(v_i(A'(i))>v_i(A(i))\). Definition 2.2 compares the chosen bid with “any alternative bid” using \(v_i(A(i))\geq v_i(A'(i))\). Definition 2.3 requires every current bid to be a best response. Section 3 explicitly says “Under such restrictions, both best responses and PNE are understood with respect to the corresponding subsets of admissible bids.” **Source 134–142, 240.**
- **Start and choice of mover.** Section 2 says “we start from the truthful bid profile” and one agent “is chosen arbitrarily among those who have a strictly profitable manipulation” at the current profile. The new bid “is a best response” to the other current bids, which stay fixed. “The process is then repeated as long as some agent has a strictly profitable manipulation.” **Source 181–185.**
- **Convergence.** The objective is that “no execution” can enter a cycle. Definition 2.9 tests equality of bid vectors at two different iterations \(t<t'\). The endpoint is a PNE. **Source 187–193.**
- **Allowed change and target.** Definition 3.6 says “An adjacent swap is a swap involving two consecutive items in a ranking.” Conjecture 3.15 reads “When \(n=2\), and \(m\geq 5\), \(\mathrm{IRR}\) converges to a PNE under adjacent swaps.” **Source 255–259, 617–619.**

| Declaration | Lines | Verdict | Fidelity finding |
|---|---:|---|---|
| `Bid` | 27–28 | ADEQUATE | `Nodup` and membership of every item give exactly a complete strict ranking, best first. The bid can differ from the true ranking. |
| `rem` | 30–31 | ADEQUATE | Filtering out the selected item preserves the order of all remaining items. Each live bid contains the selected item exactly once. |
| `alloc` | 33–39 | ADEQUATE | The named agent takes her current head, receives it alone, and both lists lose it. The empty-list branch is unreachable during a valid length-\(m\) allocation, as shown below. |
| `util` | 41–42 | ADEQUATE | Sums the agent’s fixed real item values over her allocated bundle. Only the submitted bids determine the picks. |
| `AdjSwap` | 44–45 | ADEQUATE | Exactly \(Lgg'R\mapsto Lg'gR\) with \(g\ne g'\), including empty end segments. |
| `Move` | 47–48 | ADEQUATE | Changes the current bid of \(i\) by one adjacent swap and fixes `!i`, the only other agent. |
| `Step` | 50–51 | ADEQUATE | Exactly a unilateral strictly profitable adjacent swap, as in Report 17–19. It also captures eligibility to move in the source. The source’s chosen response is specified by `BestStep`. |
| `IsEquilibrium` | 53–54 | ADEQUATE | Every allowed deviation by either agent gives at most the current utility. This is the restricted PNE in Source 240 and Report 23. |
| `BestStep` | 56–59 | ADEQUATE | The same agent moves, gains strictly, and weakly dominates every adjacent alternative from the current profile. All maximizing ties and all eligible movers are permitted. |
| `Converges` | 61–65 | ADEQUATE | Excludes every infinite run from the specified start and requires every reachable terminal profile to be an adjacent-swap PNE. Reachability includes zero steps. The cycle formulation is equivalent here. |
| `roundRobin` | 69–70 | ADEQUATE | Zero-based even indices give `true`, odd indices `false`, for exactly \(m\) turns. Renaming `true` as agent 1 gives the source sequence. |
| `Conjecture315` | 72–75 | ADEQUATE | `Bool` gives two agents, `Fin m` gives \(m\) items, and `5 ≤ m` includes five. Nonnegativity, per-agent injectivity, truthful first bids, Round Robin and `BestStep` are all explicit. |

**Allocation invariant.** After \(t\) turns both residual lists are their original rankings restricted to the same \(m-t\) unallocated items. This holds initially by `Bid`. For \(t<m\) the named agent has a head, and deleting that head from both lists preserves the invariant. The recursive `insert` credits the head only to that agent. Thus all \(m\) turns allocate distinct items and exhaust the set. This also explains why the more general list inputs accepted by `alloc` cause no discrepancy.

**Truthfulness and ties.** For each agent every pair of distinct items occurs in exactly one order in her initial list. `Pairwise` at line 75 requires the earlier item to have strictly larger value. Completeness gives the converse implication too. Every source instance therefore supplies such a list, and sorting the finite set by the injective values gives one for each admissible valuation. Zero is allowed. Strictness concerns individual items, and ties in bundle utility are allowed. The strict test in `BestStep` excludes a utility-neutral change even if it maximizes utility among adjacent alternatives.

**Best response and stopping.** Fix an agent with a profitable neighbor. The finite nonempty set of her adjacent alternatives has a maximizer, and its utility is at least that of the profitable neighbor. Hence every maximizer improves strictly. Conversely, the chosen `BestStep` itself witnesses eligibility. Including the current bid as an additional option would give the same profitable maximizers and the same equilibrium test. No selection priority, fairness condition, or unique tie-break is imposed. The quantifiers compare alternatives from the **current** bid of the **same** agent.

**Cycles and convergence.** A repeated profile on a reachable path gives a nonempty closed segment. With fixed values and sequence, every transition on that segment remains available when it is replayed. Repetition produces an infinite execution from the same start. Conversely, an infinite run repeats a profile because there are finitely many pairs of bids. Thus line 64 excludes exactly the source’s reachable cycles in this application. Line 65 covers every maximal finite execution, including an initially stationary profile. A terminal `BestStep` profile is an equilibrium by the maximizer argument above. This last implication needs proof even though every `BestStep` is a `Step`.

## 2. Theorem 1 and the specialization

Report 15–21 allows any word of length \(m\) over the two agents, arbitrary starting bids and arbitrary real additive item values. Its first conclusion excludes a nonempty cycle. Its second covers finiteness and the endpoint of every unextendible path. Report 23 explains the restricted best-response specialization.

The shared variables at line 686 impose a finite item type with decidable equality, two agents, real item values and a Boolean list of turns. Every finite item set admits this representation. The only schedule condition in the main convergence results is `π.length = Fintype.card α`. There is no balance condition, requirement that both agents pick, sign condition, distinctness condition, or condition on the initial bids.

| Declaration | Lines | Verdict | Comparison with the report |
|---|---:|---|---|
| `Bid.length` | 688–691 | ADEQUATE | Completeness and absence of duplicates identify the bid length with the number of items. |
| `step_below` | 694–735 | DIFFERENT (harmless) | A stronger intermediate statement. Every profitable adjacent swap strictly increases one fixed relation on profiles. Report 89 instead chooses the largest level on a hypothetical cycle. |
| `below_of_transGen` | 737–741 | ADEQUATE | Propagates strict increase along every nonempty finite path by transitivity. |
| `no_cycle` | 743–745 | ADEQUATE | `Relation.TransGen` requires a positive number of steps. A return to any starting profile would contradict irreflexivity. This is Theorem 1’s first sentence. |
| `Finite (Bid α)` | 747–749 | ADEQUATE | Injects bids into duplicate-free lists over a finite type. Pairs of bids are consequently finite too. |
| `no_infinite` | 751–766 | ADEQUATE | Any infinite path repeats a profile at distinct indices. The intervening positive-length segment contradicts `no_cycle`. No prescribed starting profile is needed. |
| `equilibrium_of_stuck` | 768–771 | ADEQUATE | Negating a strictly improving unilateral move gives exactly the weak inequality for every adjacent deviation. This local implication holds even without the length hypothesis. |
| `converges_step` | 773–775 | ADEQUATE | Combines the preceding two conclusions from every pair of bids, as in Theorem 1’s second sentence. |
| `converges_bestStep` | 777–784 | ADEQUATE | Establishes the corollary in Report 23. Lines 780–781 project each best step to a profitable step. Lines 782–784 maximize over the mover’s finite set of alternatives to rule out premature termination. |
| `conjecture_3_15` | 788–789 | ADEQUATE | Proves the proposition at lines 74–75 directly. Mapping the parity test over `range m` supplies the length equality. The stronger theorem covers all the conjecture’s starts and values, so its extra hypotheses can go unused. |

Theorem 1 covers schedules of length zero or one as well. In those cases no adjacent exchange is available. For a positive number of items, even a constant picking sequence is permitted. The proofs need finiteness of the bid space, without any assumption that the real-valued words have a globally well-founded lexicographic order.

## 3. `Below` and the replacement of Lemma 4

**Verdict — ADEQUATE.** For fixed \(v,\pi\), `Below` is a strict partial order. The README correctly describes both the direction of reading within a word and the priority among words.

| Declaration | Lines | Verdict | Finding |
|---|---:|---|---|
| `fam` | 308–314 | ADEQUATE | For full bids and \(0\le N\le m\), the recursion enumerates the prefix unions in the direction needed for the reversed word. |
| `psi` | 578–579 | ADEQUATE | Adds the owner’s value of \(Y\) to her continuation value after removing \(Y\). Compare Report 35–37. |
| `owner` | 581–582 | ADEQUATE | Negates the zero-based turn at index \(N\), selecting the agent without turn \(N+1\). The default is unused for \(N<\pi.\mathrm{length}\). |
| `word` | 584–587 | ADEQUATE | Puts the owner’s bid first, drops exactly \(N\) turns and encodes the owner’s remaining turns as `true`. This gives the reverse of Report 53’s \(W_N\). |
| `Below` | 589–592 | ADEQUATE | Requires strict list comparison at one in-range index and equality at every larger in-range index. Lower indices are unrestricted. |
| `below_irrefl` | 594 | ADEQUATE | A witness would require a real list to be strictly less than itself. |
| `Below.trans` | 596–604 | ADEQUATE | Takes the larger of the two witness indices. At equal indices it composes the two strict comparisons. At unequal indices the other comparison supplies equality at the decisive index. |
| `word_swap` | 610–673 | ADEQUATE | Higher words agree. At the critical index the forward change inserts \(d\) before \(c\) in the reversed word, and the utility difference is \(d-c\). |
| `lt_insert` | 675–676 | ADEQUATE | After a common prefix, \(c<d\) gives \(PcQ<PdcQ\). |
| `lt_delete` | 678–679 | ADEQUATE | After a common prefix, \(d<c\) gives \(PdcQ<PcQ\). |

**Why the reversal is correct.** Take \(a\) to be the owner’s bid and \(b=y::b'\) the other bid. Among size-\(N\) prefix unions with \(N>0\), the only possible set omitting \(y\) is \(A_N\). It occurs exactly when \(y\notin A_N\). All sets containing \(y\) correspond bijectively, by removing \(y\), to size-\((N-1)\) prefix unions of `rem y a` and \(b'\). Indeed a prefix of \(a\) with \(y\) removed becomes a prefix of the filtered list, and each such filtered prefix lifts to a prefix of \(a\) after adjoining \(y\). The maximal included prefix length of \(b\) increases by one on lifting. The omitted-\(y\) case has that length zero. Induction from `[∅]` therefore gives increasing maximal prefix length of \(b\), the reverse of Report 53’s decreasing order for the owner’s first argument. This argument also covers identical prefixes and repeated numerical word entries.

**Why a strict increase follows.** Write \(n=|L\cup\beta|\) for the swap level, where \(\beta\) precedes the earlier of the swapped items in the other bid. Two distinct items lie outside the union, so \(n+2\le m\) and \(n+1\) is an admissible index. `word_swap` fixes every higher word and gives the local comparison at \(n+1\). In the forward direction positive gain means \(d>c\). In the reverse direction positive gain means \(d<c\) for the deleted entry. The first differing entry after \(P\) decides both comparisons, regardless of \(Q\). Lines 723–735 handle both orientations. This proves strict increase of the tuple of reversed words in descending index order, exactly as README 45 states. It also gives a direct proof of Report 77–85’s no-return assertion for words.

The order need not be total on profiles. For example, with two items and all values zero, take one profile where both bids are \(ab\) and another where both are \(ba\). At each valid index their words agree, although the profiles differ. Irreflexivity and transitivity suffice for the cycle argument.

## 4. README accuracy

| README lines | Verdict | Finding |
|---|---|---|
| 3, 9 | ADEQUATE | The theorem, conjecture and source identification agree with the documents. The relative link `../paper.md` has no target in the isolated frozen Lean folder. It requires the report to be placed one level above `lean/` in the assembled distribution. |
| 5, 60 | ADEQUATE | The file contains no `sorry` or `native_decide`. Lines 793–798 print six dependency lists. The existing output reports only `propext`, `Classical.choice`, `Quot.sound` for those six. The successful run’s recorded 23.14 seconds and 3,130,966,016 bytes agree with the rounded figures. `converges_bestStep` is used by the last printed theorem and has no separate print command. |
| 7 | DIFFERENT (harmless) | The review and compilation status is stale. The request records an independent rebuild, and this review now covers statement fidelity. The authorship and human-review history cannot be established from the Lean source. |
| 13, 17–18, 20–27 | ADEQUATE | The mathematical descriptions agree with the declarations, including the current-bid restriction on both eligibility and best response. The statement about reading TeX is a provenance claim. |
| 19 | DIFFERENT (harmless) | “the theorems assume `π.length = Fintype.card α`” is too broad. The main picking-sequence theorems do. `equilibrium_of_stuck` and the order laws work without it. The Round Robin specialization discharges it internally. |
| 33–36 | ADEQUATE | Correct division between Theorem 1, its best-response consequence, the conjecture and the extra monotonicity theorem. |
| 37, 47 | DIFFERENT (harmless) | `late` and `swap_val` use induction on the turn list. Lines 172–178 and 214–222 give an equal-value alternative or the turn and value-difference formula. The report’s Lemma 2 uses the changed-bundle hypothesis. Unequal utility suffices here. For the full bundle implication one can also assign a separating additive valuation, such as distinct powers of two, since the allocation is independent of values. |
| 38–39, 45 | ADEQUATE | The family and word lemmas implement the swap analysis. Lexicographic comparison replaces the induction in Lemma 4. The insertion and deletion inequalities have the correct signs. |
| 46 | DIFFERENT (harmless) | The description of `fam` is true for complete bids and the report’s range \(0\le N\le m\). It needs that qualification for the raw list function. For example, `fam 1 [] [y]` produces `[∅, {y}]`. The README correctly says that full enumeration is unnecessary for the formal proof. |
| 41, 51–58, 62 | ADEQUATE | The stated exclusions match the module, which imports Mathlib and contains no bundled Lake project. Both listed checksums matched. The exact toolchain and cache instructions were not independently exercised in this read-only review. |

The most useful README edits are to update line 7, qualify line 19 with “the main convergence theorems”, and begin line 46 with “For two complete bids on the same \(m\) items and \(0\le N\le m\)”. At line 37, “utility form of Lemma 2” would describe the formal statement more precisely.

## 5. Independent finite check

**Numerical.** I enumerated all ordered pairs of bids and all length-\(m\) two-agent picking sequences for \(0\le m\le4\), with items numbered from zero and values \(v_1(g)=2^g,\ v_2(g)=-2^g\). I allocated directly from the remaining set and constructed each word by enumerating distinct unions of prefixes and sorting by the owner’s maximal included prefix length in descending order. This avoids using the `fam` recursion in the check.

| Items | Schedule/profile pairs | Directed adjacent moves | Strict gains | Profitable best responses | Stuck profiles counted per schedule |
|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 0 | 0 | 1 |
| 1 | 2 | 0 | 0 | 0 | 2 |
| 2 | 16 | 32 | 4 | 4 | 12 |
| 3 | 288 | 1,152 | 120 | 120 | 182 |
| 4 | 9,216 | 55,296 | 4,992 | 4,848 | 5,212 |

Every tested allocation was complete and disjoint. Every strict gain increased the tuple of reversed words. At every tested profile, a profitable best response existed exactly when a profitable adjacent swap existed. The four-item rows also distinguish the two move relations by their counts. This check covers the stated valuations and sizes only. The general verdict rests on the declaration and proof analysis above.
