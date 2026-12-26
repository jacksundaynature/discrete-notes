# Referee report on AMR-2026-160, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-160](../papers/pareto-equilibria-reachability/paper.md), which was not published; the line numbers refer to it. The corrections made afterwards are listed in Section 11 of the paper and were not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `d25f28955cb3ca501a9e852bcab0e69191d76e9d3b1bfce3966b4b3cf4d2f818`.

**No theorem or counterexample is withdrawn.** Theorems 1 and 3, Corollary 2 and Proposition 4 under its stated reading are **CORRECT**. Two source attributions need correction. The report silently fixes the starting state in [Bh]’s Pareto comparison, and it cites [BBGT] Theorem 5 for both versions when that theorem covers only costs. Both repairs are local. The computational totals reproduce, with qualifications about sampling and the layouts tested.

Line numbers below refer to `paper.md` unless a different file is named.

## 1. Definitions and source statements

**GAP — lines 9, 13–15, 37–40 and 44.** Line 13 says “of **all** plays from the initial state [Bh, Section 2.3]”. In [Bh], Definition 2.2 allows any starting state, and §2.3 forms the comparison set from \(\mathrm{Plays}(\mathcal G)\). Problem 3 fixes \(s\) for the NE outcome. The printed Pareto definition does not explicitly restrict the comparison plays to \(s\). This distinction can change the answer. Take two isolated self-loop states \(s,t\), one player, only forced actions and target \(\{t\}\). The unique outcome from \(s\) is Pareto optimal among plays from \(s\), but the play from \(t\) dominates it under the unrestricted definition. [Bhaduri, Definitions 2.2–2.4 and Problem 3](https://arxiv.org/pdf/2505.07501v4#page=3)

**PROVED — repair.** State Theorem 1 for both conventions. For unrestricted comparison in line 44, guess the first state as well. For hardness, every vertex of the constructed graph is reachable from \(s\). Prepending a path from \(s\) to the start of any comparison play preserves all its reachability winners. Thus any strict improvement from an arbitrary start also gives one from \(s\). This applies to both examples in §6. For the qualitative identification with [BBGT] on arbitrary turn-based inputs, use the initialized convention or first restrict the arena to vertices reachable from \(s\). The quantitative argument already uses the initialized convention throughout.

**CORRECT — lines 15, 17, 19 and 110–112.** The statement of Problem 3, the open hardness question and the two operations in the printed procedure agree with [Bh]. The ellipsis in line 110 skips a faulty internal reference to Lemma 3.5. Reachability SWDP is treated in Lemma 3.1. The report explicitly supplies the final yes/no convention. [Bhaduri, §3.1, p. 69](https://arxiv.org/pdf/2505.07501v4#page=8)

**CORRECT — lines 9 and 19, complexity table.** Both NE columns of Table 1 give NP-hardness and a \(\Sigma_2^p\) upper bound for the Pareto problem. The SPE columns give PSPACE-completeness. The table uses the common row label “Prob. 3”. The detailed qualitative appendix numbers the corresponding problem 7. [Brihaye et al., Table 1 and Appendix E.1](https://arxiv.org/pdf/1907.05481#page=3)

## 2. Theorem 1 and Corollary 2

### Membership

**CORRECT — PROVED, lines 35–46, with the starting-state clarification above.** Set both Boolean bounds equal to \(\mathbf 1_W\). This forces the exact winner set, including every zero coordinate. The cited NP result applies to finite concurrent deterministic games with one reachability objective per player and an explicit transition table. The direct reference is [Bouyer et al., Theorem 5.4, §5.1](https://arxiv.org/pdf/1503.06826#page=26). The Boolean threshold formulation is also stated in [Bhaduri, §2.4, Problem 1](https://arxiv.org/pdf/2505.07501v4#page=5).

For strict domination choose \(j\notin W\). Record first hits of \(W\cup\{j\}\), grouping simultaneous hits, and shorten each intervening walk with endpoints fixed. At most \(|W|+1\) segments of at most \(|St|-1\) edges suffice. Extra targets visited on the shortened path are harmless. Legal joint actions certify its edges, and totality supplies an infinite continuation. When \(W\) contains every player, there is no such \(j\). The machine guesses \(W\), requires a positive answer to the exact-NE query and a negative answer to the domination query. This gives \(\mathsf{NP}^{\mathsf{NP}}=\Sigma_2^p\).

### Hardness

**CORRECT — PROVED, lines 48–64.** Negating the DNF matrix of the standard \(\exists\forall\)-DNF problem produces the CNF \(C\) in (1) in linear time. The two quantifier blocks retain their order. The construction has \(O(1+a+b)\) vertices, \(3+2a+m\) players and at most two legal joint moves per vertex. Give every inactive player a singleton action set and the active owner two actions at a binary choice. The explicit table therefore has polynomial size under [Bh]’s legal-move size convention. Only \(D,G\) ever choose, and every edge except a sink loop advances along a branch. The \(O(a+b)\) at line 64 can be written \(O(1+a+b)\) to include \(a=b=0\) literally. [Bhaduri, §2.2 and the representation remark](https://arxiv.org/pdf/2505.07501v4#page=4)

**Lemma 5 — CORRECT, PROVED, lines 66–84.** A strategy of \(D\) selects the ordinary branch and \(x\), with arbitrary choices on the other histories. A veto by \(G\) supports this outcome. \(D\) already wins, and \(G\) cannot change the branch. On admission \(G\) can win by vetoing. After a veto \(D\) can win by taking the ordinary branch. These deviations exclude every other outcome even with full history dependence. The proof needs only existence of a supporting profile for each ordinary play.

**Lemma 6 — CORRECT, PROVED, lines 86–88.** The veto misses \(D\). Containment forces each selected marker \(M_{i,x_i}\), hence equality of all existential bits. Another ordinary play then gives equality. An admitted play preserves every \(K_j\) exactly when every clause has a true literal. It then adds \(B\). The argument includes an empty clause, the empty conjunction and either empty variable block.

**Theorem 1 — CORRECT, PROVED, lines 23 and 90–92.** For each \(x\), the ordinary NE payoff is maximal exactly when no \(y\) satisfies \(C(x,y)\). This gives the required many-one reduction with all three graph and action restrictions. The number of players grows with the input. Only two have nontrivial choices.

**Corollary 2 — CORRECT, PROVED, lines 25–27 and 130.** The precise wording is “\(\mathsf P^{\mathsf{NP}}\)-hard under polynomial-time many-one reductions.” Every language in \(\Delta_2^p=\mathsf P^{\mathsf{NP}}\) is in \(\Sigma_2^p\), so Theorem 1 supplies such a reduction for each language. Membership of PODP in \(\Delta_2^p\) would give the reverse inclusion by closure under these reductions. The conditional equality is justified.

## 3. Theorem 3

**WRONG — citation only, line 31 and `README.md` line 16.** The phrase “Theorem 5 for both versions” overstates the scope of that theorem. In [BBGT] v1 the statement of Theorem 5 explicitly assumes a quantitative reachability game. Use **Problem 3, Theorem 5 and Proposition 6** for costs, and **Problem 7, Theorem 12 and Proposition 10** for qualitative gains. Lines 19 and 29 can retain the common Table 1 numbering if they explain it. [Brihaye et al., Theorem 5](https://arxiv.org/pdf/1907.05481#page=12), [Proposition 6](https://arxiv.org/pdf/1907.05481#page=31), [Theorem 12 and Proposition 10](https://arxiv.org/pdf/1907.05481#page=37)

**Qualitative hardness — CORRECT, PROVED, lines 29–31 and 90.** The arena is already turn-based. In the initialized game the gain vectors are exactly the indicators of the winner sets. The comparison domain in [BBGT] is \(\mathrm{Plays}(v_0)\). The reachability argument in §1 of this review also resolves the difference with the unrestricted reading of [Bh]. [Brihaye et al., Appendix E.1](https://arxiv.org/pdf/1907.05481#page=34)

**Quantitative timing — CORRECT, PROVED, lines 96–98.** Put \(n=a+b\). The first edge reaches the unmarked ordinary vertex or the gate. The second reaches ordinary \(D\), admitted \(D,B\), or veto \(G\). Each variable consumes two further edges, one to the decision and one to its value. The resulting first-hit times are as follows.

| Target | Ordinary | Admitted | Veto |
|---|---:|---:|---:|
| \(D\) | \(2\) | \(2\) | \(\infty\) |
| \(B\) | \(\infty\) | \(2\) | \(\infty\) |
| \(G\) | \(\infty\) | \(\infty\) | \(2\) |
| \(M_{i,t}\) | \(2i+2\) if \(x_i=t\) | \(2i+2\) if \(x'_i=t\) | \(\infty\) |
| \(K_j\) | \(2n+3\) | \(2r_j+2\) if satisfied | \(\infty\) |

Unselected markers and unsatisfied challenge clauses have cost \(\infty\). Here \(r_j\) is the first variable position whose chosen literal satisfies \(C_j\), so \(r_j\le n\). The ordinary branch reaches its last \(x\)-label at \(2a+2\), or \(D\) at 2 if \(a=0\). The \(2b\) padding vertices and one further edge give \(2n+3\). The abstract’s “with one vertex moved” at line 9 omits the padding and the initial unmarked vertex when comparing directly with §4. I would describe all three changes there.

**Lemma 5 for costs — CORRECT, PROVED, line 100.** Ordinary \(D\) already achieves the earliest possible hit, 2. The gate is off path. On an admitted challenge \(G\) can improve from \(\infty\) to 2, and on a veto \(D\) can do the same. Thus the ordinary cost profiles are exactly the NE profiles.

**Lemma 6 for costs — CORRECT, PROVED, lines 102–104.** Weak improvement requires preserving every finite ordinary coordinate. \(D\) rules out veto, the markers force \(x'=x\), and the clause coordinates require \(C(x,y)\). The matching ordinary play gives equality. A matching satisfying challenge ties \(D\) and the selected markers, improves each clause time, keeps \(G\) and unselected markers at infinity, and improves \(B\) strictly even for \(m=0\). Thus **strict domination is exactly admission with \(x'=x\) and \(C(x,y)\)**. This establishes Theorem 3 with the corrected membership citations.

**Early-clause control — CORRECT, PROVED, line 106.** With any clause player at ordinary time 2, its earliest possible admitted hit is at least 4, possibly infinite. Thus for \(m>0\) every ordinary profile in that control is Pareto optimal. A single tautological clause \(x\lor\neg x\) gives a false quantified instance and a positive control answer. This also explains the direction of all control errors.

## 4. Proposition 4 and the two readings

**CORRECT — PROVED, lines 33 and 108–126.** The paragraph following Lemma 3.2 specifies a search for a reachable SCC meeting more target sets than the maximum NE welfare. Line 112 identifies the inferred output convention. For the empty conjunction the two ordinary NE winner sets have size 2. Each admitted play retains its matching pair and adds \(B\). Veto wins only for \(G\). The true answer is **no**. Every SCC is a singleton, and the largest label has size 2. The SCC reading therefore gives **yes**. Restricting the search to cyclic SCCs has the same effect. [Bhaduri, §3.1, immediately after Lemma 3.2](https://arxiv.org/pdf/2505.07501v4#page=8)

**CORRECT — PROVED, line 128 and ANS-930 §4.6.** For \(C=x\), the ordinary \(x=0\) outcome retains \(M_{1,0}\) and \(K_1\). Admission at zero loses \(K_1\), and admission at one loses \(M_{1,0}\). This ordinary NE is Pareto optimal. Maximum NE welfare is 3, and admission at one wins for 4 players. Consequently the count reading gives **no** on a **yes** instance. The SCC reading gives **yes**. On the empty conjunction the count reading gives the correct **no**. I retain the earlier counterexample with its scope explicitly limited to the count reading.

## 5. Programs and numerical reproduction

**CORRECT — COMPUTED, lines 134–139 and `output/run_checks.out` lines 1–23.** The frozen manifest digest begins `54a9ea64`. All five listed files passed the checksum check. I ran `bash run_checks.sh` with temporary storage inside the assigned working folder. It exited 0 and reproduced the recorded checks. I also independently generated target-hit traces, enumerated strategies by assignment prefixes, grouped \(D\)’s strategies by their outcomes against both gate actions, and compared each player’s payoff with the best unilateral alternative. The independent computation included the literal unpadded §4 graph.

| Check | Cases | Result |
|---|---:|---:|
| Direct quantified formula | 332 | 210 true, 122 false |
| Boolean, early clauses | 332 | 0 mismatches |
| Boolean, late clauses | 332 | 0 mismatches |
| Boolean, literal §4 | 332 | 0 mismatches |
| Costs, §5 | 332 | 0 mismatches |
| SCC reading, each Boolean layout | 332 | 122 errors |
| Count reading, each Boolean layout | 332 | 162 errors |
| Costs, early clauses, second draw | 195 | 56 errors |

**Exhaustive strategies — CORRECT, PROVED for the enumeration method and COMPUTED for the stated range, `programs/check.py` lines 55–102.** The only free choices are the root, \(2^a-1\) ordinary assignment histories, \(2^{a+b}-1\) admitted assignment histories and the gate. Thus there are \(2^{2^a+2^{a+b}}\) profiles per game. Unrolling distinguishes histories after reconvergence. The first sink visit fixes every remaining cost. Minimizing over the deviator’s children while following the other player’s fixed choices computes the best deviation, and finite versus infinite cost suffices for Boolean improvement. Independently I counted 488,624 profiles per main layout and 72,528 in the control. The NE outcomes were exactly the ordinary plays throughout.

**Timing — CORRECT, COMPUTED, line 137 and `programs/check.py` lines 146–156.** The supplied test uses the single clause \(x_1\), so its challenge clause labels occur at the first variable. I checked positive unit clauses for every variable simultaneously on all paths for \((1,0),(2,1),(1,3),(3,2),(0,0),(0,2)\), respectively 5, 13, 19, 41, 3 and 6 paths including veto. Every first-hit check passed, including the last universal position when present.

**GAP — sampling description, line 136 and `programs/check.py` lines 120–132.** “332 instances” counts runs. The four prefixed cases recur in the systematic enumeration. There are **328 distinct** \((a,b,C)\) triples. Clause construction uses distinct literals, and formula construction uses distinct clauses, up to the chosen order. “A random third” uses independent retention probability \(0.35\) with seed 160. The five split counts in code order are \(15,67,67,92,91\). State these conventions to make the range exact.

**CORRECT with a layout clarification — lines 92, 134–136 and `programs/check.py` lines 35–43, 158–171.** `paper` puts the clauses with \(D\) at time 2. `late` puts them at \(2(a+b)+3\). Both include the initial unmarked vertex and \(2b\) padding vertices. The Boolean runs test the two clause placements with this padding. Forced unmarked steps preserve winner sets and the corresponding strategic choices. The separate unpadded run above confirms the literal §4 result.

**CORRECT — COMPUTED, lines 138–139 and `programs/check.py` lines 173–178.** The control advances the same random generator to a second call of `instances`, takes the first 200 entries, then excludes five empty conjunctions. All 56 errors among the remaining 195 were false positives, as predicted by the early-clause argument. The 162 count-reading errors refer to the full 332-run Boolean sample.

## 6. Editorial disposition

**CORRECT after the two source repairs.** Keep the completeness statements, the many-one hardness corollary and the qualified reading of Proposition 4. Amend lines 13, 31, 44 and 136, and synchronize `README.md` lines 5 and 16. For line 42, citing Theorem 5.4 directly would make the dependency easier to check. The mathematical verdict uses the cited membership theorems and the arguments above. The finite computations provide separate checks of the constructions and examples.
