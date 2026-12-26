# Pareto-optimal Nash equilibria in reachability games: the decision problem is Σ₂ᵖ-complete

2026-12-26 (version 1)

> **Status.** AMR-2026-160. Written by an AI system (Anthropic Claude). The reduction and the upper bound were first given by a second AI system (OpenAI Codex) in the answer [ANS-930](../../reviews/ANS-930-excerpt.md); here they are checked line by line, the reduction is adapted to costs, and the example in Section 6 is new. Codex also reviewed a first draft ([ANS-995](../../reviews/ANS-995-codex-review-podp-160.md)). It found Theorems 1 and 3, Corollary 2 and Proposition 4 (under the reading stated in Section 6) correct, and asked for corrections of the attributions and of the description of the test sample. These corrections, listed in Section 11, were not reviewed again. Note that Codex is also the source of the reduction, so this review is not independent of it. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

Bhaduri (arXiv:2505.07501v4) asks whether the Pareto Optimal Decision Problem for concurrent reachability games is P^NP-hard: given a game, is there a pure Nash equilibrium from a given state whose payoff is Pareto optimal among the payoffs of all plays? We show that the problem is Σ₂ᵖ-complete. It is hard already for turn-based games that are acyclic except for terminal self-loops and in which only two players ever have a choice, and it does not matter whether the comparison is with all plays of the game or only with those from the given state. So the problem is P^NP-hard, and it is not in P^NP unless Σ₂ᵖ = Δ₂ᵖ. The same reduction, with one vertex moved to a later time and some vertices without targets added, shows that the corresponding problem for turn-based reachability games with costs is Σ₂ᵖ-complete as well. In the arXiv version of the paper by Brihaye, Bruyère, Goeminne and Thomasset (arXiv:1907.05481v1, Table 1), this problem is listed for Nash equilibria as NP-hard and in Σ₂ᵖ in both versions; our result fills this gap. We could not read the journal version of that paper. We also give a game with five players on which the procedure printed after Lemma 3.2 of arXiv:2505.07501v4 gives the wrong answer.

## 1 The question

We follow [Bh]. A concurrent game has finitely many states and agents, and a transition table that maps a state and one action of every agent to the next state. Strategies are pure and depend on the history of states. Agent $`i`$ has a set $`F_i`$ of target states and wins a play if the play visits $`F_i`$. For a play $`\rho`$ let $`W(\rho)`$ be the set of winners. A payoff is *Pareto optimal* if it is maximal, for the componentwise order with $`0\lt1`$, in the set of payoffs of **all** plays, not only of the equilibrium outcomes [Bh, Section 2.3]; for Boolean payoffs this means that no play has a strictly larger set of winners.

**Which plays are compared.** In [Bh, Definition 2.2] a play may start in any state, and Section 2.3 there compares with $`\mathrm{Plays}(\mathcal G)`$, the set of all plays of the game. The definition does not restrict the comparison to the plays from the state $`s`$ of Problem 3 below. We call this the *unrestricted* convention, and the comparison with the plays from $`s`$ only the *initialized* convention; [BBGT] uses the initialized one. The two can differ: let one player have the target $`\{t\}`$ in a game with two states $`s,t`$ that have only self-loops. The outcome from $`s`$ is Pareto optimal among the plays from $`s`$, but the play from $`t`$ has a larger payoff. They agree if every state is reachable from $`s`$: put a path from $`s`$ to the first state in front of a play, and the new play visits at least the same targets. Theorem 1 holds for both conventions. Every vertex of the games in Sections 4 to 6 is reachable from the initial vertex, so there we compare only with the plays from that vertex.

> **Problem 3 (Pareto Optimal Decision Problem (PODP)).** Given a game $`G`$ and a state $`s`$ in $`G`$, decide whether there exists an NE $`\bar\sigma`$ such that $`\mathrm{Payoff}(s,\bar\sigma)`$ is Pareto optimal. [Bh, Section 2.4]

After proving NP-hardness (Lemma 3.2) and describing a procedure for the upper bound, [Bh, Section 3.1] writes: "However, we leave the question of whether PODP for reachability objectives is P^NP-hard open."

Brihaye, Bruyère, Goeminne and Thomasset [BBGT] study the same question for turn-based games. We checked their paper in the arXiv version arXiv:1907.05481v1, the only version on arXiv; page numbers refer to it. We could not read the journal version (*J. Comput. Syst. Sci.* 119, 2021), so we cannot exclude that it contains a stronger result.

- *Turn-based.* An arena has "(iv) (Vᵢ)ᵢ∈Π is a partition of V between the players" (p. 4).
- *Pareto optimality over all plays.* Problem 3, for costs: "Given an initialized quantitative reachability game (G, v₀) decide whether there exists a solution σ in (G, v₀) such that (Costᵢ(⟨σ⟩v₀))ᵢ∈Π is Pareto optimal in Plays(v₀)" (p. 6). Problem 7 is the same for the qualitative version, with gains in place of costs (p. 34). A cost is the first time at which the play visits the target set, $`+\infty`$ if it never does (p. 5); a gain is 1 if the play visits the target set and 0 otherwise (p. 33). A "solution" is a Nash equilibrium or a subgame perfect equilibrium.
- *The gap.* Table 1 (p. 3) lists Problem 3 as "NP-h/Σᴾ₂" for Nash equilibria in both the qualitative and the quantitative version, and as PSPACE-c for subgame perfect equilibria. Theorem 5 (p. 12) and Proposition 6 (p. 31) say for costs that "Problem 3 is NP-hard and belongs to Σᴾ₂"; Theorem 12 (p. 37) and Proposition 10 (p. 38) say the same for Problem 7. The arXiv version contains no Σ₂ᵖ-hardness proof for Nash equilibria and no sentence that calls the exact complexity open; the word "open" does not occur in it.

## 2 Results

**Theorem 1.** PODP for concurrent reachability games is Σ₂ᵖ-complete under polynomial-time many-one reductions, both in the unrestricted and in the initialized convention. It is Σ₂ᵖ-hard already for turn-based games whose graph is acyclic except for self-loops at sinks, and in which only two players ever have more than one action.

**Corollary 2.** PODP for reachability objectives is P^NP-hard under polynomial-time many-one reductions. If it is in P^NP = Δ₂ᵖ, then Σ₂ᵖ = Δ₂ᵖ.

*Proof.* P^NP ⊆ Σ₂ᵖ, and Δ₂ᵖ is closed under polynomial-time many-one reductions. ∎

**Theorem 3.** Problems 3 (costs) and 7 (gains) of [BBGT] for Nash equilibria are Σ₂ᵖ-complete.

Membership in Σ₂ᵖ is contained in Theorem 5 and Proposition 6 of [BBGT] for costs (Problem 3), and in Theorem 12 and Proposition 10 for gains (Problem 7); we did not recheck these proofs. Hardness for gains is the turn-based case of Theorem 1, since Problem 7 of [BBGT] and PODP in the initialized convention are the same problem on turn-based games. Hardness for costs is Section 5. So the entries "NP-h/Σᴾ₂" in Table 1 of the arXiv version of [BBGT] can be replaced by "Σᴾ₂-c".

**Proposition 4.** The procedure printed after Lemma 3.2 of [Bh], read as in Section 6, answers "yes" on the game of Section 6, while the correct answer is "no".

## 3 Membership in Σ₂ᵖ

Let $`n`$ be the number of agents. A set $`W`$ of agents is the set of winners of an NE outcome and Pareto optimal if and only if

1. there is an NE whose payoff is exactly the indicator vector of $`W`$, and
2. no play $`\rho`$ has $`W(\rho)\supsetneq W`$, where $`\rho`$ ranges over the plays from $`s`$ in the initialized convention and over all plays in the unrestricted one.

Condition 1 is the constrained NE existence problem with equal lower and upper thresholds. For reachability objectives it is in NP by Bouyer, Brenguier, Markey and Ummels [BBMU], as stated in [Bh, Section 2.4] ("NP-complete for safety, reachability and co-Büchi objectives"); we did not recheck that proof. (According to ANS-995 the statement in [BBMU] is Theorem 5.4.)

The complement of condition 2 is in NP. If a play $`\rho`$ has $`W(\rho)\supseteq W\cup\{j\}`$ for some $`j\notin W`$, take the first visits of $`\rho`$ to the sets $`F_i`$, $`i\in W\cup\{j\}`$. Between two consecutive ones, and before the first one, remove cycles. This gives a path through the graph of the game with at most $`(|W|+1)\cdot|St|`$ transitions that visits all these sets, and every finite path can be continued to a play, because every state has a successor. A certificate is $`j`$ and this path, together with a joint action for each transition. In the initialized convention the path has to start in $`s`$; in the unrestricted one its first state is part of the certificate.

So the problem is decided by guessing $`W`$, checking condition 1 with an NP oracle and condition 2 with an NP oracle. It is in NP^NP = Σ₂ᵖ.

## 4 Hardness

We reduce from the Σ₂ᵖ-complete problem: given a CNF formula $`C(x,y)`$ over disjoint variables $`x=(x_1,\dots,x_a)`$ and $`y=(y_1,\dots,y_b)`$, decide whether

```math
\exists x\;\forall y\;\neg C(x,y).\qquad\text{(1)}
```

This is the usual problem ∃∀ with a DNF matrix, with the matrix negated. Let $`C=C_1\wedge\dots\wedge C_m`$; a clause may be empty, and $`m=0`$ is allowed.

**The game.** The players are $`D`$, $`G`$, $`B`$, $`M_{i,t}`$ for $`1\le i\le a`$, $`t\in\{0,1\}`$, and $`K_j`$ for $`1\le j\le m`$. Only $`D`$ and $`G`$ ever have a choice. We say that a vertex *carries* a player if it belongs to the target set of that player. The game is turn-based; a vertex with one successor may be given to any player.

- The initial vertex belongs to $`D`$ and has two successors, the *ordinary branch* and the *challenge branch*.
- *Ordinary branch.* A vertex carrying $`D`$. Then, for $`i=1,\dots,a`$, a vertex of $`D`$ with two successors; the successor for $`x_i=t`$ carries $`M_{i,t}`$, and both lead to the next variable. Then a vertex carrying all $`K_j`$. Then an absorbing sink.
- *Challenge branch.* A vertex of $`G`$ with two successors. *Veto* leads to an absorbing sink carrying $`G`$. *Admission* leads to a vertex carrying $`D`$ and $`B`$. Then, for every variable of $`x`$ and then of $`y`$, a vertex of $`D`$ with two successors. The successor for the value $`t`$ of a variable carries every $`K_j`$ whose clause contains the literal made true, and for $`x_i`$ also $`M_{i,t}`$. Then an absorbing sink.

The game has $`O(1+a+b)`$ vertices, all reachable from the initial vertex, and every vertex carries at most $`m+2`$ players; it can be written down as a concurrent game with an explicit table in polynomial time.

For an assignment $`x`$ let

```math
P_x=\{D\}\cup\{M_{i,x_i}:1\le i\le a\}\cup\{K_1,\dots,K_m\},
```

the winners of the ordinary play for $`x`$. The admitted challenge with the assignments $`x',y`$ has the winners

```math
Q_{x',y}=\{D,B\}\cup\{M_{i,x'_i}:1\le i\le a\}\cup\{K_j:C_j(x',y)\text{ true}\},
```

and the veto play has the winners $`\{G\}`$.

**Lemma 5.** The sets of winners of NE outcomes are exactly the sets $`P_x`$.

*Proof.* Let $`x`$ be given. Let $`D`$ play the ordinary branch with the assignment $`x`$ and choose anything elsewhere, and let $`G`$ veto. In the outcome $`D`$ wins, so $`D`$ has no profitable deviation. A deviation of $`G`$ does not change the outcome, because the vertex of $`G`$ is not reached. The other players have no choices. So this is an NE with winners $`P_x`$.

Conversely, consider an NE. If its outcome is an admitted challenge, then $`G`$ loses, and the deviation to veto at the same history makes $`G`$ win; this is a profitable deviation. If the outcome is the veto play, then $`D`$ loses, and the deviation to the ordinary branch at the initial vertex makes $`D`$ win. So the outcome is an ordinary play, with winners $`P_x`$ for some $`x`$. This covers all strategies, including their choices at histories that are not reached. ∎

**Lemma 6.** A play has a set of winners that strictly contains $`P_x`$ if and only if it is an admitted challenge with $`x'=x`$ and an assignment $`y`$ such that $`C(x,y)`$ is true.

*Proof.* The veto play does not contain $`D`$. An ordinary play for $`x'`$ contains $`P_x`$ only if $`x'=x`$, since it contains exactly one of $`M_{i,0}`$, $`M_{i,1}`$ for each $`i`$; then it equals $`P_x`$. An admitted challenge contains $`M_{i,x_i}`$ for all $`i`$ only if $`x'=x`$, and all $`K_j`$ only if $`C(x',y)`$ is true. Conversely, if $`x'=x`$ and $`C(x,y)`$ is true, then $`Q_{x,y}=P_x\cup\{B\}`$. ∎

*Proof of Theorem 1.* Membership is Section 3. Every vertex is reachable from the initial vertex, so the two conventions agree on this game (Section 1). By Lemmas 5 and 6, there is an NE with a Pareto optimal payoff if and only if there is an $`x`$ such that $`C(x,y)`$ is false for all $`y`$, which is (1). The game is turn-based, acyclic apart from the sinks, and only $`D`$ and $`G`$ have choices. ∎

The reduction is that of [ANS-930, Section 4.3], except that there the vertex carrying the $`K_j`$ is the first vertex of the ordinary branch, together with $`D`$. For winners this makes no difference, and both versions are checked in Section 7. The version above is the one that also works with costs.

## 5 Costs

In the quantitative version of [BBGT] the cost of a player is the first time at which the play visits his target set, $`+\infty`$ if it never does. A deviation is profitable if it lowers the cost, and a cost profile is Pareto optimal if no play has a componentwise smaller or equal and different profile.

We use the game of Section 4 with two changes in timing: one vertex without targets is inserted at the start of the ordinary branch, and after the variables of $`x`$ the ordinary branch passes through $`2b`$ vertices without targets before the vertex carrying the $`K_j`$. Number the steps from 0 at the initial vertex. Then the vertex carrying $`D`$ is reached at time 2 in both branches, the vertex carrying $`M_{i,t}`$ at time $`2i+2`$ in both branches, the vertices carrying the $`K_j`$ in the challenge branch at times at most $`2(a+b)+2`$, and the vertex carrying the $`K_j`$ in the ordinary branch at time $`2(a+b)+3`$.

*Lemma 5 for costs.* The same profile as before is an NE: $`D`$ reaches his target at time 2 in the outcome. If $`D`$ deviates to the challenge, then $`G`$ vetoes and $`D`$ never reaches his target, and a deviation inside the ordinary branch does not change the time 2. A deviation of $`G`$ changes nothing. Conversely, in an admitted challenge $`G`$ has cost $`+\infty`$ and can get cost 2 by vetoing, and in the veto play $`D`$ has cost $`+\infty`$ and can get cost 2. So the cost profiles of NE outcomes are those of the ordinary plays.

*Lemma 6 for costs.* Let $`p_x`$ be the cost profile of the ordinary play for $`x`$. A play whose profile is componentwise at most $`p_x`$ must reach the targets of $`D`$ and of all $`M_{i,x_i}`$ and $`K_j`$. As before this excludes the veto play, ordinary plays other than the one for $`x`$, and admitted challenges with $`x'\ne x`$ or with $`C(x',y)`$ false. If $`x'=x`$ and $`C(x,y)`$ is true, the admitted challenge reaches $`D`$ and the $`M_{i,x_i}`$ at the same times, every $`K_j`$ earlier, and $`B`$ at time 2 instead of never. So its profile is componentwise at most $`p_x`$ and different.

Hence, as in Section 4, a Pareto optimal NE exists if and only if (1) holds. ∎

The change of timing is needed: with the vertex carrying the $`K_j`$ at the start of the ordinary branch, the clause players are reached earlier there than in the challenge, and the equivalence fails (control in Section 7).

## 6 The procedure after Lemma 3.2 of [Bh]

[Bh, Section 3.1] describes the upper bound as follows: "First, use binary search for the threshold value v in the range [0, n] and the NP oracle for deciding SWDP […] to determine the maximum value m of v for which the procedure returns yes. Then, to check if there is a run ρ where more than m players are winners, search for any strongly connected component (SCC) C reachable from the initial state s in the underlying CGS that satisfies the following condition: there are more than m sets in F1, …, Fn with a nonempty intersection with C."

The output is not stated. We read it as: answer "no" if such an SCC exists, and "yes" otherwise.

**The example.** Take the game of Section 4 for $`a=1`$, $`b=0`$, $`m=0`$: one existential variable, no universal variable, no clause. (The added vertices without targets of Section 5 do not matter here.) The players are $`D,G,B,M_{1,0},M_{1,1}`$. The plays and their winners are

| Play | Winners |
|---|---|
| ordinary, $`x=0`$ | $`\{D,M_{1,0}\}`$ |
| ordinary, $`x=1`$ | $`\{D,M_{1,1}\}`$ |
| admitted, $`x=0`$ | $`\{D,B,M_{1,0}\}`$ |
| admitted, $`x=1`$ | $`\{D,B,M_{1,1}\}`$ |
| veto | $`\{G\}`$ |

*Correct answer: no.* By Lemma 5 the NE outcomes are the two ordinary plays, and each of them is strictly contained in the admitted play with the same value of $`x`$. This agrees with (1): the empty conjunction is true, so $`\exists x\,\neg C`$ is false.

*The procedure answers yes.* The maximum number of winners of an NE outcome is 2. The graph is acyclic apart from the sinks, so every SCC is a single vertex. Every vertex carries at most two players (the vertex after admission carries $`D`$ and $`B`$). So no SCC meets more than two target sets, and the procedure answers "yes". (If one counts only SCCs with a cycle, there are only the sinks, which carry at most one player, and the answer is the same.)

The reason is that a reachability target counts as soon as it is visited, while the SCC test only looks at single components. If the second step is read instead as "is there a play with more than m winners?", the procedure answers "no" here, which is correct. But this reading fails on the example of [ANS-930, Section 4.6] (one variable $`x`$, the single clause $`x`$): there the correct answer is "yes" (the ordinary play with $`x=0`$ is a Pareto optimal NE outcome), while the admitted challenge with $`x=1`$ has four winners, more than the three of any NE outcome, so that reading answers "no". The printed SCC test answers "yes" on that example, which is correct. So each of the two examples defeats one reading.

We do not claim more than this about the procedure: by Corollary 2, no correct procedure in P^NP exists unless Σ₂ᵖ = Δ₂ᵖ.

## 7 Computer checks

The proofs do not depend on these checks. `run_checks.sh` runs `programs/check.py`. It builds the game, unrolls it into a tree from the initial vertex, enumerates all pure strategies of $`D`$ and $`G`$ (a choice at every tree node they own, reached or not), and decides for each profile whether it is an NE by computing the best unilateral deviation of $`D`$ and of $`G`$ exactly. It compares the payoffs of NE outcomes with the payoffs of all plays and decides the problem, and it compares the answer with a direct evaluation of (1).

- 332 runs on 328 different instances $`(a,b,C)`$. A formula is a set of at most two different clauses, and a clause is a set of at most two different literals (it may be empty or contain a variable and its negation). For $`(a,b)=(1,0),(1,1),(2,0)`$ all such formulas are taken (11, 67 and 67). For $`(1,2)`$ and $`(2,1)`$ each of the 254 formulas is kept independently with probability 0.35 (pseudorandom, seed 160), which gives 92 and 91. Four instances with $`(a,b)=(1,0)`$ are run a second time as fixed examples. Of the 332 runs, 210 satisfy (1) (207 of the 328 different instances). All counts below are counts of runs. The answer agrees with (1) in all cases, for winners with the reduction of Section 4 and with that of [ANS-930], and for costs with the reduction of Section 5. (For winners the program uses the game with the extra vertices of Section 5; they carry no targets.)
- The times stated in Section 5 are checked on the game for $`(a,b)\in\{(1,0),(2,1),(1,3),(3,2)\}`$ with the single clause $`x_1`$.
- The example of Section 6: correct answer "no", the printed procedure answers "yes". On the 122 runs with answer "no", the printed procedure answers "yes" in every case. The reading by the number of winners is wrong on 162 of the 332 runs, among them the example of [ANS-930, Section 4.6].
- *Control:* for costs with the vertex carrying the $`K_j`$ at the start of the ordinary branch, the answer is wrong on 56 of 195 runs. These are the first 200 entries of a second draw of the same kind, without the five that have no clause; they contain no instance with $`(a,b)=(2,1)`$.

## 8 Related work

- [BBMU] give the complexity of constrained Nash equilibria in concurrent games; we use their NP upper bound for reachability through [Bh].
- [BBGT] introduce Problem 3 for reachability games and prove the upper bound Σ₂ᵖ for Nash equilibria and PSPACE-completeness for subgame perfect equilibria. We read the arXiv version (v1, 2019), see Section 1. A journal version appeared in *J. Comput. Syst. Sci.* 119 (2021); we could not read it. So we can say only that the gap is open in the arXiv version; the journal version may contain a stronger result.
- Bruyère, Grandmont and Raskin [BGR, Theorem 4] show that their Non-Cooperative Pareto Verification problem, in which a system player fixes a strategy and the environment responds with Pareto optimal plays, is Π₂ᵖ-complete, by a reduction from a ∃∀ problem with a negated 3-CNF matrix. That problem has no equilibria and is different from the one here.
- The answer [ANS-930] also proves that the analogous problem for safety objectives is in NP. We did not check this and do not use it.

On 2026-12-26 we searched DataCite for the topic words (Pareto optimal equilibria and reachability, concurrent games and Pareto, relevant equilibria), for the names of the authors of [Bh] and [BBGT], and for the name "He, Zixuan" together with these names and with the topic words. We looked at the papers that Semantic Scholar lists as citing [BBGT] (nine records, among them [Bh], [BGR] and arXiv:2602.08549, 2607.07151, 2411.13296, 2310.02142); for [Bh] the list was not available (rate limit). In the six of them that we could open we found no answer to the question. arXiv:2602.08549 (Remark 16) decides the existence of a Pareto optimal NE outcome, with Pareto optimality taken among NE outcomes, in exponential space for ω-automatic preferences; this is a different problem. A search of GitHub issues for the two arXiv numbers found nothing; the GitHub code search for them was refused (rate limit), so the code on GitHub was not searched. The search was not exhaustive.

## 9 What is not shown

- *Membership* relies on [BBMU] (via [Bh]) and on [BBGT]; we did not recheck these proofs.
- *Other objectives* of [Bh] (safety, Büchi, co-Büchi, parity, Muller) are not treated.
- *Subgame perfect equilibria* are not treated; [BBGT] show PSPACE-completeness.
- *A formal proof.* Nothing in this report has been checked in a proof assistant.

## 10 Provenance

- The choice of the question, the reduction of Section 4 (with the vertex carrying the $`K_j`$ at the start) and the upper bound of Section 3: Codex (ANS-930).
- The check of the proofs, the adaptation to costs (Section 5), the example of Section 6, the programs and this text: Claude.

## 11 Changes

This is the first published version. It differs from the reviewed draft, which was not published, as follows. No result was withdrawn.

- *After the review.* The starting state in the definition of Pareto optimality is made explicit: [Bh] compares with all plays of the game, the draft silently took the plays from the initial state. Theorem 1 is now stated and proved for both conventions (Sections 1 to 4). The description of the sample in Section 7 is exact; the draft called the 332 runs instances. Smaller corrections: the changes to the game are described completely in the abstract, and the size bound is written $`O(1+a+b)`$.
- *Before the review was received.* The comparison with [BBGT] was rewritten with page numbers from arXiv:1907.05481v1 (Sections 1, 2 and 8). The draft cited Theorem 5 of [BBGT] for both versions of the problem; that theorem is only about costs. The review found the same error.

The programs and their output are unchanged.

Added after the first publication, on 2026-12-26: the excerpt of [ANS-930] and the links to it. Nothing else was changed.

## References

- [ANS-930] OpenAI Codex, answer to request 930, 2026-12-26. Excerpt with the parts on [Bh]: [reviews/ANS-930-excerpt.md](../../reviews/ANS-930-excerpt.md). The complete answer also treats other questions and is not included.
- [ANS-995] OpenAI Codex, review of a first draft of this report, 2026-12-26, [reviews/ANS-995-codex-review-podp-160.md](../../reviews/ANS-995-codex-review-podp-160.md).
- [BBGT] T. Brihaye, V. Bruyère, A. Goeminne, N. Thomasset, On relevant equilibria in reachability games, arXiv:[1907.05481](https://arxiv.org/abs/1907.05481)v1, 2019 (RP 2019). Journal version: *J. Comput. Syst. Sci.* 119 (2021) 211–230, doi:[10.1016/j.jcss.2021.02.009](https://doi.org/10.1016/j.jcss.2021.02.009), not read by us.
- [BBMU] P. Bouyer, R. Brenguier, N. Markey, M. Ummels, Pure Nash equilibria in concurrent deterministic games, *Log. Methods Comput. Sci.* 11(2:9), 2015, arXiv:[1503.06826](https://arxiv.org/abs/1503.06826). Cited after [Bh]; not read by us.
- [BGR] V. Bruyère, C. Grandmont, J.-F. Raskin, As soon as possible but rationally, arXiv:[2403.00399](https://arxiv.org/abs/2403.00399)v7, 2026 (CONCUR 2024).
- [Bh] P. Bhaduri, The complexity of pure strategy relevant equilibria in concurrent games, arXiv:[2505.07501](https://arxiv.org/abs/2505.07501)v4, 2025 (GandALF 2025, EPTCS 428, 62–75).
