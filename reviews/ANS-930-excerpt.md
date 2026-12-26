# ANS-930 (excerpt for AMR-2026-160): Pareto-optimal equilibria in reachability games

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt. It contains the parts of the answer that concern the paper of Bhaduri (arXiv:2505.07501), on which [AMR-2026-160](../papers/pareto-equilibria-reachability/paper.md) builds. The parts on other questions are left out: the remaining candidates and their screening, the second result with its tests, and two paragraphs of Section 6. Omissions are marked by [...]. The omitted parts are also mentioned in some sentences that remain. The programs `paths.py`, `arena.py` and `verify.py` are Codex's and are not included. In this copy the title is replaced and every `\operatorname` is replaced by `\mathrm`; otherwise the text of the excerpt is unchanged. SHA-256 of the complete answer: `38c4b2493b80b3a294611056e4988e4bf79bdafcc81bedc624b29b99994de1e7`. This is the source of the reduction, not a review of the paper.

**Source and question.** [Bhaduri, arXiv:2505.07501v4](https://arxiv.org/html/2505.07501v4), Problem 3, §3.1, immediately after Lemma 3.2. Is reachability \(\mathsf{PODP}\) \(\mathsf P^{\mathsf{NP}}\)-hard?  
**PROVED.** Yes. It is \(\boldsymbol{\Sigma_2^p}\)-complete under polynomial-time many-one reductions, even for turn-based games acyclic except for terminal self-loops, with only two players making choices.  
**PROVED.** The paper’s proposed upper-bound procedure is incorrect. Its stated class inclusion would imply \(\Sigma_2^p=\Delta_2^p\).  
**COMPUTED.** Two independent exact checks covered 13,624 formula/split instances and 2,544 instances respectively. The winner-count shortcut failed on 6,386 instances in the first check.  
**Length and dependencies.** The lower bound takes one branching gadget and two assignment paths. The upper bound uses constrained pure Nash equilibrium existence in NP, plus a polynomial-length path certificate. The hardness source is two-block quantified Boolean satisfiability.  
[...]

No novelty is claimed.

[...]

## 1. Candidate register

I screened the requested earlier answers and public README before selecting the sources. I checked the arXiv submission histories and used the latest versions listed below. Quotations retain the source wording, with mathematical typesetting normalized.

### A. Reachability Pareto optimality — selected

> However, we leave the question of whether \(\mathsf{PODP}\) for reachability objectives is \(\mathsf{P}^{\mathsf{NP}}\)-hard open.

[The Complexity of Pure Strategy Relevant Equilibria in Concurrent Games, v4, §3.1, after Lemma 3.2](https://arxiv.org/html/2505.07501v4#S3.SS1).

The input is a finite deterministic concurrent game with an explicit transition table, initial state \(s\), and one target set \(F_i\) per agent. Strategies are pure functions of state histories. A player wins iff the play ever visits \(F_i\). The question is whether some pure Nash equilibrium from \(s\) has a winner set maximal under inclusion among **all** plays from \(s\). Rational-synthesis researchers need the complexity of this selection step. Hardness for welfare maximization or for maximality just among equilibria would be too weak.

### B. Safety Pareto optimality — dropped under filter (b)

> As in the case of reachability, we leave the question of whether \(\mathsf{PODP}\) for safety objectives is \(\mathsf{P}^{\mathsf{NP}}\)-hard open.

[Same paper, v4, §3.2, after Lemma 3.4](https://arxiv.org/html/2505.07501v4#S3.SS2).

The quantifiers are those of A, with player \(i\) winning iff the entire play avoids \(F_i\). Designers of safety specifications would use an exact bound to choose between SAT and stronger oracle procedures. An NP lower bound alone would repeat the source.

[...]

## 2. Screening before the proofs

### Exclusions and prior-work searches — COMPUTED

The exclusion scan covered the 165 numbered answers in the two requested ranges and the public README. I extracted arXiv identifiers and checked source titles and relevant terms as well. None of the five selected identifiers appeared in that screen.

I searched on **26 December 2026 JST**. The last clock reading for this report was **14:19:28 JST**. The searches used the source identifiers, topic words and author surnames, with additional searches for solution, counterexample, hardness and subsequent work. On DataCite I used `query` with `sort=-created`, repeating each combined topic-and-surname query with the requested `"He, Zixuan"` term. All ten combined requests eventually returned records lists of length zero. I also used broader queries, which recovered several source records. The combined searches alone were too restrictive to establish absence.

| Candidates | Topic and surname searches | Prior-work finding and index limits |
|---|---|---|
| A, B | `Pareto optimal equilibria`, `concurrent games`, `PODP`, reachability, safety, Bhaduri | DataCite, web and arXiv accessible. The broader DataCite query `"Pareto" "concurrent games"` returned two records, including the source. I inspected only the first 25 of 1,313 surname-only results. GitHub coverage partial as detailed below. |

[...]

For **every row**, I searched indexed GitHub pages and inspected available recursive path listings for the six requested repositories. The Kiwi and Open Math Swarm snapshots were complete at 22,910 and 428 paths. The TrureTuring, Open Math Agents and two formal-papers listings were truncated at 55,441, 60,999, 69,026 and 69,194 paths respectively. I also searched the local Open Math Agents `upstream/main` snapshot in Markdown, JSON and Lean. The scoped issue-search API returned HTTP 403. I could inspect the first 100 all-state issues and pull requests, numbered 5019–5118, plus limited cached results. I stopped a broader cache scan before its time limit and have excluded it from the evidence. Older issue bodies, comments and files outside truncated listings remain incompletely searched. No matching solution surfaced in the inspected material. [Kiwi](https://github.com/aadrianvv/kiwi-math-slopdrop) · [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

### Mathematical filters and disposition

**A — Keep.** The cited constrained-equilibrium theorem handles a specified vector. An unrestricted play that improves that vector may fail to be an equilibrium. The earlier turn-based qualitative reachability paper gives NP-hardness and a \(\Sigma_2^p\) upper bound in Table 1. Its table does not give the matching hardness. The source’s own SAT construction allows the sole decision maker to win unconditionally, so every profile there is an equilibrium. A reduction must distinguish feasible plays from equilibrium outcomes. [Bouyer et al., Theorems 5.4 and 5.6](https://arxiv.org/pdf/1503.06826) · [Brihaye et al., Table 1](https://orbi.umons.ac.be/bitstream/20.500.12907/17822/1/RP19__VersionLongue.pdf#page=3)

**B — Drop under (b) as a hardness target.** For a guessed equilibrium winner set \(W\), a strict improvement exists iff for some \(j\notin W\) one can stay forever outside the union of unsafe sets of \(W\cup\{j\}\). This is a reachable-cycle test in the induced graph. Combined with the constrained-equilibrium theorem, it gives NP membership immediately. With the source’s Lemma 3.4 lower bound, this yields NP-completeness. Under many-one reductions the requested stronger hardness would therefore be equivalent to \(\mathsf{NP}=\mathsf{coNP}\). I did not pursue that collapse question. [Source, §3.2](https://arxiv.org/html/2505.07501v4#S3.SS2) · [Bouyer et al., Theorem 5.6](https://arxiv.org/pdf/1503.06826)

[...]

## 3. Exact tests performed before the proofs — COMPUTED

All programs used finite integer, Boolean or set operations. The final sequential replay was `python3 verify.py`. The checks below are independent of the general proofs.

### A. Equilibrium and dominance

`paths.py` enumerated assignments and obtained winner sets by collecting satisfied clauses and variable markers. It compared strict set inclusion with direct evaluation of the quantified formula. For every total variable count \(0\le n\le3\), every split into two blocks, and every set of at most three distinct clauses, it used all \(3^n\) possible clauses with each variable absent, positive or negative. This includes the empty clause and empty conjunction.

`arena.py` independently built a labeled game graph, unrolled histories, enumerated complete pure strategies including off-path decisions, computed the payoff matrix, and checked unilateral deviations by rows and columns. It compared the result with recursive Boolean quantifier evaluation. It used \(0\le n\le2\), every split and every ordered list of zero to three clauses, allowing repetitions.

| Program | Instances | Yes | Discrepancies with quantified truth |
|---|---:|---:|---:|
| `paths.py` | 13,624 | 8,378 | 0 |
| `arena.py` | 2,544 | 1,990 | 0 |

**Controls.** Requiring an equilibrium to have as many winners as the largest feasible play disagreed with the correct decision on 6,386 instances in `paths.py`. In `arena.py`, deleting the two marker objectives for the single existential variable changed the answer from yes to no for the one-clause formula \(C(x)=x\). Both controls exposed the intended defect.

An early draft of the arena checker also asserted a safety encoding of clause satisfaction. That assertion failed. I removed the safety claim from the construction and reran the reachability checks. The safety observation in B uses the separate graph test described there.

[...]

## 4. Complete answer to Problem 3 for reachability — PROVED

### 4.1. The decision problem and the upper-bound issue

Write \(W(\rho)\) for the set of winners along a play from the designated state. Boolean coordinatewise Pareto improvement is precisely strict inclusion of winner sets. The source’s definition before §2.4 takes the feasible profiles from all plays. Its Problem 3 is therefore

\[
\exists\text{ pure NE }\sigma\quad
\neg\exists\text{ play }\rho\quad
W(\mathrm{Out}(\sigma))\subsetneq W(\rho).
\]

The proposed upper bound after Lemma 3.2 first computes the maximum number of equilibrium winners and then looks for a play with more winners. A larger set can omit a winner of the equilibrium under consideration. There is a second issue in the reachability case. A target visited on the way to a final strongly connected component need never occur inside that component. [Source, §§2.3–2.4 and 3.1](https://arxiv.org/html/2505.07501v4#S3.SS1)

### 4.2. Membership in \(\Sigma_2^p\)

Guess a set \(W\) of players. Ask whether there is a pure NE with exactly that payoff vector by imposing equal lower and upper Boolean constraints. This is in NP by Bouyer, Brenguier, Markey and Ummels, Theorem 5.4. Their model uses finite deterministic concurrent games and pure strategies on state histories. [Pure Nash Equilibria in Concurrent Deterministic Games](https://arxiv.org/pdf/1503.06826)

A second NP query asks whether some play wins for every member of \(W\) and at least one player \(j\notin W\). Guess \(j\) and a finite path visiting all those targets. If a witness exists, order the required targets by their first visits, breaking simultaneous visits arbitrarily. Between successive recorded visits, erase cycles while retaining the endpoints. The resulting path has at most \((|W|+1)|V|\) edges. Every finite path extends to an infinite play in the total game graph.

Accept exactly when the first query succeeds and the second fails. Thus the problem is in \(\mathsf{NP}^{\mathsf{NP}}=\Sigma_2^p\).

### 4.3. Hardness construction

Reduce from the following \(\Sigma_2^p\)-complete language, with \(C\) a CNF over disjoint variable blocks \(X,Y\).

\[
\exists x\ \forall y\ \neg C(x,y).
\tag{1}
\]

Equivalently, some assignment to \(X\) has no satisfying extension to \(Y\). This is the usual existential-universal DNF problem with the matrix negated into CNF. One can also obtain this form from a polynomial-time predicate by encoding its rejecting computation in CNF and putting the auxiliary variables in \(Y\).

Write \(X=(x_1,\ldots,x_a)\), \(Y=(y_1,\ldots,y_b)\), and \(C=\bigwedge_{j=1}^m C_j\). Use the following players.

- \(D\) chooses the branch and all truth values.
- \(G\) can veto the challenge.
- \(B\) records a bonus.
- \(M_{i,0},M_{i,1}\) record the two possible values of each \(x_i\).
- \(K_j\) records clause \(C_j\).

Only \(D\) and \(G\) ever have a choice. A label on a vertex lists the players whose reachability targets contain that vertex. All unmentioned labels are empty.

At the initial vertex \(D\) chooses between two branches.

1. **Ordinary branch.** Visit a vertex labeled with \(D\) and all \(K_j\). Then \(D\) assigns \(X\) in order. Choosing \(x_i=t\) visits a vertex labeled \(M_{i,t}\). Finish in an absorbing sink.
2. **Challenge branch.** First \(G\) chooses between veto and admission. Veto leads to an absorbing sink labeled only \(G\). Admission visits a vertex labeled \(D,B\). Then \(D\) assigns \(X,Y\) in order. Each assignment vertex carries all \(K_j\) for clauses made true by the literal selected there. A choice \(x_i=t\) also carries \(M_{i,t}\). Finish in an absorbing sink.

Each variable uses a choice vertex, two labeled successors and a common continuation. Both branches use separate vertices. All states other than choice vertices and sinks have a single successor. Each player’s target is the union of its labeled vertices.

The graph has \(O(a+b+1)\) states and polynomially many label incidences. Each state has at most two legal joint moves. The explicit table is polynomial even when every clause and marker is assigned to a separate player. The construction is turn-based and has no cycles except the terminal loops.

### 4.4. Equilibrium outcomes

Every ordinary outcome is a Nash equilibrium outcome. Player \(D\) already wins, \(G\) cannot change the outcome unilaterally, and every remaining player has only forced actions.

No admitted challenge is an equilibrium outcome. At the gate, \(G\) can switch to veto and win. No veto outcome is an equilibrium outcome either. Player \(D\) can change the first move to the ordinary branch and win.

Consequently the pure NE winner sets are exactly

\[
P_x=\{D\}\cup\{M_{i,x_i}:1\le i\le a\}
           \cup\{K_j:1\le j\le m\}.
\]

This argument covers all history-dependent pure strategies, including arbitrary choices on unreached histories.

### 4.5. Pareto comparison

An admitted challenge has winner set

\[
Q_{x',y}=\{D,B\}\cup\{M_{i,x'_i}:1\le i\le a\}
                 \cup\{K_j:C_j(x',y)=1\}.
\]

The veto winner set is \(\{G\}\). It cannot contain \(P_x\), since \(D\in P_x\). All ordinary profiles have equal cardinality, so none strictly contains another.

For an admitted challenge to contain \(P_x\), it must preserve the marker for every existential variable. Each variable contributes just one marker, forcing \(x'=x\). It must also preserve all clause players, forcing \(C(x,y)=1\). Conversely, if \(C(x,y)=1\), the challenge retains every winner and adds \(B\). Hence

\[
P_x\subsetneq Q_{x',y}
\quad\Longleftrightarrow\quad
x'=x\ \land\ C(x,y)=1.
\]

There is a Pareto-optimal equilibrium precisely when some \(P_x\) has no such challenger. This is (1). The reduction proves \(\Sigma_2^p\)-hardness, completing the classification. Since \(\mathsf P^{\mathsf{NP}}\subseteq\Sigma_2^p\), it answers the stated hardness question affirmatively. ∎

### 4.6. A small witness against the winner-count procedure

Take \(X=\{x\}\), \(Y=\varnothing\), and the single clause \(x\). The outcomes are

| Outcome | Winner set |
|---|---|
| Ordinary, \(x=0\) | \(\{D,M_{1,0},K_1\}\) |
| Ordinary, \(x=1\) | \(\{D,M_{1,1},K_1\}\) |
| Admitted, \(x=0\) | \(\{D,B,M_{1,0}\}\) |
| Admitted, \(x=1\) | \(\{D,B,M_{1,1},K_1\}\) |
| Veto | \(\{G\}\) |

The first row is a Pareto-optimal equilibrium. The fourth row has more winners than any equilibrium but lacks \(M_{1,0}\). This directly refutes the inference from a larger winner count to failure of Pareto optimality. The general reduction works with both quantified blocks nonempty and arbitrarily many clauses.

[...]

## 6. Verification limits

[...]

**COMPUTED** applies to the enumerations in §3 and to the stated search coverage. The two game programs check overlapping finite families independently. The two tree programs check the same finite family using different representations. The search did not exhaust GitHub history, every DataCite record, or unindexed work.

[...]
