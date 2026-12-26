# Referee report on AMR-2026-186, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-186](../papers/coalition-announcements-four-states/paper.md), which it calls frozen v1; the line numbers refer to it. The two corrections it asks for were made afterwards and not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `bfd13121feee0da7f1acdd4e62b490f9d5d18496f2f54113e182161186e0992d`.

**Verdict: CORRECT for Conjecture 1 and the five-state minimum, by a computer-assisted proof.** I withdraw no part of either conclusion. **WRONG** as written is the unrestricted definability claim on `paper.md` line 47. Restricting it to the finitely many outcomes of a fixed finite pointed model repairs the argument. **GAP** in source verification only: I verified the seven-state input as a counterexample, but could not verify its transcription against the cited Zenodo record.

I verified all six entries in `SHA256SUMS`, reran both supplied programs, and independently checked the implication on all 13,892 pointed inputs of sizes one through four. The independent check allowed every assignment of truth values to the possible final domains, including assignments that distinguish bisimilar outcomes.

Line numbers below refer to the frozen files. Source references use the section, definition, theorem and conjecture numbers of [arXiv:2612.30854v1](https://arxiv.org/html/2612.30854v1).

## 1. Semantics and announcements

**CORRECT — PROVED. `paper.md` lines 9, 13–17.** The stated conjecture and the order of quantifiers agree with the source, §2, §3 equation (1), and Conjecture 1. Both agents evaluate their announcements in the same current model. Agent \(a\) must choose one truthful \(K_a\psi\) that works against every truthful \(K_b\chi\). The update restricts the model to the intersection of their extensions. In the next round, both agents evaluate their formulas in that restriction. The announcement contents are epistemic formulas. The target \(\varphi\) may be any CAL formula. [Source semantics and conjecture](https://arxiv.org/html/2612.30854v1)

**CORRECT — PROVED. `paper.md` line 21.** The precise condition on an extension \(U\) is that **\(U\) itself is closed under bisimilarity and is a union of \(i\)-classes**. At the designated state it must also contain \(w\).

Here is a direct derivation. In a finite model, relate states agreeing on every epistemic formula. This relation preserves atoms. If \(s,t\) agree and an \(i\)-successor \(x\) of \(s\) has no agreeing \(i\)-successor of \(t\), choose for each such successor \(y\) of \(t\) an epistemic formula true at \(x\) and false at \(y\), negating if necessary. Their finite conjunction under \(\widehat K_i\) separates \(s,t\). The reverse direction is symmetric. Thus agreement is a bisimulation, and the converse follows by induction on epistemic formulas. This argument permits infinitely many atoms.

For each state in a bisimilarity-closed set \(U\), conjoin separating formulas against all states outside \(U\), then disjoin over the states in \(U\). This defines \(U\) by some epistemic \(\theta\). If \(U\) is also a union of \(i\)-classes, then \(K_i\theta\) has extension exactly \(U\), by reflexivity and class closure. Conversely, every \(K_i\theta\) is constant on \(i\)-classes and bisimulation invariant.

The distinction matters for the wording of the request. Individual \(i\)-classes inside \(U\) can fail to be bisimulation-closed. Take two identically valued states with both relations the identity. The states are bisimilar and \(K_i\top\) announces the whole domain, although neither singleton class is bisimulation-closed. The paper states the correct condition.

## 2. CAL invariance and the finite reduction

**CORRECT — PROVED. `paper.md` lines 23–25.** For any bisimulation \(Z\) linking the points, restrictions to sets with matching membership on every \(Z\)-pair preserve forth and back. Every witness to a successor obligation on one side has a matching successor on the other, and matching membership keeps that successor in the restriction.

For public announcement, the induction hypothesis gives matching membership for the precondition. If it is false at the points, both boxes are vacuously true. For coalition announcement, one can reuse the very same coalition formula in the other model and transfer each opposing formula back verbatim. Their epistemic contents give matching truth on every related pair. The induction hypothesis then applies to the updated models. This also covers the empty and full coalitions. In the paper’s set-based proof, apply the transfer to each agent’s move and intersect the resulting sets, taking an empty intersection to be the whole current domain. This supplies the implicit general-\(G\) step in line 25.

**CORRECT — PROVED. `paper.md` lines 29–35.** The order of choices in P is right. A witness for two rounds gives a first \(U\) and, in each resulting model \(N_V\), a second \(U'_V\) that works against every new opponent move. The union of their outcome types therefore satisfies \(\varphi\) throughout. A one-round move whose outcome set lies inside that union guarantees \(\varphi\). Several syntactic replies with the same extension give the same restriction, so retaining just one copy is sound. The second move can depend on the first restriction.

**CORRECT — PROVED. `paper.md` line 37.** The generated component is closed under both successor relations. The quotient map onto its bisimilarity classes is a bisimulation, since equivalent representatives see the same successor classes for each agent. Neither operation increases size. Invariance transfers validity of the formula, which suffices for the reduced search.

For the valuation reduction, partition states by equality of their **entire** atomic valuations. Give each block a fresh indicator atom. In every restriction, each original atom is equivalent there to a disjunction of indicators, and each indicator is definable in the original model by separating its block from the finitely many other blocks with literals. These equivalences persist under restriction. Moreover, across any two restrictions of the same model, equality of colors is exactly atomic agreement. Thus the move families and comparisons of pointed outcomes used in P are preserved. There is no bound on the number of atoms occurring in the target formula.

**WRONG — PROVED counterexample, repair available. `paper.md` line 47.** The sentence reads “Failure of P is necessary, not by itself sufficient, for a counterexample to the formula; for finite models it is also sufficient, since every finite set of bisimilarity types is defined by an epistemic formula.”

With infinitely many variables, even one finite-model type need not be definable among all finite models. Take a one-state model with every atom false. For any proposed defining formula, change the value of one atom absent from it. The formula retains its truth value, and the pointed type changes. The opening clause also obscures the equivalence in the finite setting.

Replace the first sentence with the following.

> For a fixed finite pointed model, P fails exactly when some epistemic target witnesses failure of the implication. Indeed, there are only finitely many pointed restrictions containing the designated state. For each type in the witnessing union, conjoin epistemic formulas separating it from every realized type outside the union, then disjoin these conjunctions. The resulting formula holds on all selected two-round outcomes, while every one-round move has an outcome where it fails.

Separation follows by the finite argument above on the disjoint union of the restrictions. The forward implication in lines 33–35 already suffices for the lower bound.

## 3. Exhaustiveness and implementation

**CORRECT — PROVED. `paper.md` lines 41–43, `check2.py` lines 7–27, 59–74.** At each recursive call, \(m\) is the number of blocks introduced. The next state enters one of the \(m\) existing blocks or starts block \(m\). Ordering blocks by first occurrence gives a unique representation of every partition. The three independent loops assign the two named relations and the valuation partition. Every state is used as the point. The command-line driver passes `False` for early stopping. There is no isomorphism, connectivity or contraction filter in this enumeration.

The count is \(nB_n^3\), where the Bell numbers for sizes 1 through 4 are \(1,2,5,15\). The phrase “without any reduction” is accurate for the labeled partition inputs after the valuation reduction of line 37. Lines 12–27 compute knowledge relative to the current domain, close under the epistemic formation rules to a fixed point, and keep exactly the truthful knowledge extensions.

**CORRECT — PROVED. `check2.py` lines 28–58.** The initial relation contains every atom-compatible pair. Each iteration removes pairs failing forth or back for either agent. Every bisimulation survives each deletion, and the fixed point is itself a bisimulation. The type representatives are local to the pointed input, and each new representative receives a permanent index. The recursive search takes one second-round outcome set per first reply. Once a one-round outcome set lies inside the current union, every extension retains that inclusion. The pruning is sound. The remaining choices depend only on the index and current union, which justifies memoization.

**CORRECT — PROVED. `paper.md` line 44, `cal.py` lines 3–65.** The refinement signature includes the old class and the two sets of successor classes. Each step refines the previous partition, so equal class counts imply stability. Stable classes give a bisimulation, and no step splits bisimilar states. Lines 19–43 take the generated component, compute the quotient relations using all members of each class, and minimize the colored relation matrices over orderings with the point first. Two bisimilar generated contractions are pointed-isomorphic: a bisimulation relating their roots reaches every state on both sides, and two matches for one state would be bisimilar in the same contraction. Thus the key identifies the required types. Lines 45–61 join the bisimilarity and agent equivalences and form every union of resulting blocks containing the point’s block.

**CORRECT — PROVED. `cal.py` lines 66–113.** In searching for failure of P, shrinking a second-round outcome set can only help avoid containing a one-round set. The minimal one-round sets suffice for the containment test. If one branch can already be answered inside the existing union, choosing that answer incurs no enlargement. Sorting branches preserves the independent choices. One representative per block-size pattern for \(a\) suffices because relabeling transports the other partition, valuation and point, all of which are enumerated. Connectivity and full contraction are independent of the chosen point here, so the `break` at line 103 is safe. Line 101 tests an impossible negative size and line 77 initializes an unused set. Both are harmless.

**CORRECT — COMPUTED. `logs/check2.txt` lines 1–6, `logs/cal.txt` lines 1–5.** Both reruns reproduced the recorded counts, controls and first five-state witness. The elapsed-time field varied. The `cal.py` counts use its retained color labels and reductions.

| States | `check2.py` pointed inputs | `cal.py` retained inputs | Failures of P in `cal.py` | Independent goal assignments | Independent failures |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 2 | 0 |
| 2 | 16 | 6 | 0 | 64 | 0 |
| 3 | 375 | 54 | 0 | 6,000 | 0 |
| 4 | 13,500 | 668 | 0 | 3,456,000 | 0 |
| 5 | Controls only | 9,005 | 12 | Source witness only | 1 witness |

**Independent check — PROVED method, COMPUTED results.** I generated partitions by mapping each state to the least member of its block, requiring \(f(i)\le i\) and \(f(f(i))=f(i)\). I generated epistemic extensions by Boolean and knowledge closure in each restriction. For each point \(w\), let \(\mathcal D\) be the \(2^{n-1}\) domains containing \(w\). For every \(F\subseteq\mathcal D\), I computed

\[
T(F)=\{S\in\mathcal D:\exists U\in A(S)\ \forall V\in B(S),\
U\cap V\in F\},
\]

where \(A(S),B(S)\) are the truthful moves in \(M|S\). I tested whether \(W\in T(T(F))\) and \(W\notin T(F)\). Every CAL target induces such an \(F\) by evaluation at \(w\) in each restriction. This test avoids type comparison, strategy-union pruning and model canonization. It found zero failures in **3,462,066** assignments over all **13,892** pointed inputs through size four.

## 4. Positive controls and minimum size

**CORRECT — PROVED and COMPUTED. `paper.md` lines 45, 47, `check2.py` lines 75–77, `logs/check2.txt` line 5.** The tuples agree with Definition 1 of the source, with \(w_1\) indexed by 0. The source target is \(\widehat K_a p\leftrightarrow\widehat K_b p\). The reported `True` means that P fails. I also evaluated the target directly and obtained false for one round and true for two. [Definition 1 and Theorem 1](https://arxiv.org/html/2612.30854v1)

**CORRECT — PROVED and COMPUTED for the encoded seven-state model. `paper.md` line 45, `check2.py` lines 78–79, `logs/check2.txt` line 6.** Reading color 1 as \(p\), the same target works. The following argument verifies both controls independently, using zero-based indices.

Let \(D=[0]_b\), \(H=W\setminus\{4\}\), and let \(p\) hold exactly at the states of color 1.

| Size | \(a\)-classes | \(b\)-classes, with \(D\) first | \(p\)-states |
|---:|---|---|---|
| 5 | \(01,\ 23,\ 4\) | \(034,\ 12\) | \(1,3,4\) |
| 7 | \(013,\ 256,\ 4\) | \(025,\ 1346\) | \(1,2,4\) |

Digits in each block denote individual states. In both models \(K_a p\) holds exactly at 4, so \(K_a\neg K_a p\) announces \(H\). The two \(b\)-classes are distinguished by \(\widehat K_b K_a p\). Applying \(K_b\) to this formula or its negation, as appropriate, makes \(D\) available. The only truthful \(b\)-extensions are \(D,W\).

Every truthful \(a\)-move keeps 1. If it keeps any \(p\)-state in \(D\), the reply \(D\) removes 1 and retains a \(b\)-possible \(p\) at 0. Otherwise the reply \(W\) leaves only the \(a\)-possibility of \(p\) at 0. Thus one round fails.

In two rounds first announce \(H\). After reply \(W\), every remaining class of each agent contains both colors. Induction on epistemic formulas shows that truth depends only on color, so every truthful knowledge announcement keeps the entire restriction. Both possibilities hold. After reply \(D\), the domain is \(03\) or \(025\), respectively. At 0, \(K_a\neg p\) keeps just 0, and both possibilities fail. The equivalence holds in both branches. I also checked these branches by direct evaluation.

**GAP — source verification only. `paper.md` lines 45, 51, 56, `check2.py` lines 75, 78–79.** The [December 7 research listing](https://worldresearchstate.com/research/browse/2026-12/164/) contains the cited title. I could not retrieve the [Zenodo record](https://zenodo.org/records/24914757) or its model files to compare the point, valuation and relations. The attribution of this exact tuple remains unverified. A source table or file reference with the state renumbering would resolve it. The explicit seven-state argument above establishes the control’s mathematical behavior independently.

**CORRECT — PROVED using the COMPUTED lower bound. `paper.md` lines 5, 9, 15–17, 35–37, 43–47.** The exhaustive calculation excludes every counterexample with one through four states for the two agents and the designated singleton coalition. The five-state witness supplies the upper bound. Hence **five is the least possible size in Conjecture 1’s setting**. The correction to line 47 and the unresolved provenance of the seven-state control have no bearing on this conclusion.
