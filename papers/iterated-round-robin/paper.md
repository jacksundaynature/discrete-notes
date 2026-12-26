# Two agents: iterated picking sequences converge under adjacent swaps

2026-12-26 (version 1)

> **Status.** AMR-2026-144. Written by AI systems. Statement, proofs, programs and text are by Anthropic Claude. The proof of Lemma 4 and the increasing order in Theorem 1 were found by another instance of Claude, which wrote the Lean proof. OpenAI Codex reviewed an earlier draft ([ANS-953](../../reviews/ANS-953-codex-review-irr-144.md)): correct, Theorem 1 proves the conjecture. That draft had a longer proof of Lemma 4, by induction, and did not state the increasing order; these two points were not reviewed again in this text, but they are proved in Lean (`step_below`). Codex also compared the Lean statements with the conjecture and the report ([ANS-961](../../reviews/ANS-961-codex-lean-fidelity-144.md)): adequate. The reviewers had the proofs, so the reviews were not blind. Section 9 lists the changes. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 6).
>
> **What rests on what.** Theorem 1 and all lemmas are proved by hand, for every number of items. Theorem 1 and the conjecture are also proved in Lean (Section 8). The programs test the main steps of the proof on small and on random cases and search for cycles directly; no proof depends on them.

## Abstract

In iterated Round Robin, agents announce rankings of $`m`$ items, the items are handed out by a round-robin picking sequence, and in each step one agent may change her announced ranking if this gives her a better bundle. Lucet, Surugue, Benabbou, Beynier, Maudet and Novaro conjecture that with two agents, and with changes restricted to swaps of two neighbouring items, this process always reaches an equilibrium (Conjecture 3.15 of arXiv:2610.23040; they prove $`m=4`$). We prove it for all $`m`$. The proof gives more: the picking sequence, the starting rankings and the additive utilities may be arbitrary, the agents need not choose best responses, and there is an explicit order in which every step goes up. With three agents cycles exist already for $`m=5`$, by the same authors.

## 1. The model and the result

There are two agents and a set $`G`$ of $`m`$ items. Agent $`i`$ has a real value $`v_i(g)`$ for each item, and $`v_i(S)=\sum_{g\in S}v_i(g)`$. A *bid* is a linear order of $`G`$. A *picking sequence* is a word $`s=s_1\cdots s_m`$ in the letters 1 and 2. Given bids $`(r_1,r_2)`$, in turn $`t`$ agent $`s_t`$ receives the item that is highest in her bid among the items still present. Round Robin is $`s=1212\cdots`$.

An *adjacent swap* exchanges two items that are neighbours in one agent's current bid. It is *profitable* if the bundle of this agent after the swap has a strictly larger value for her than before.

**Theorem 1.** Let there be two agents, any picking sequence, and any additive values. Then there is no cyclic sequence of profitable adjacent swaps. So from every pair of bids, each sequence of profitable adjacent swaps is finite, and if it cannot be continued it ends at a pair of bids at which no agent has a profitable adjacent swap. Moreover, for a fixed picking sequence and fixed values there is an explicit strict partial order on the pairs of bids, given in Section 5, in which every profitable adjacent swap goes to a larger pair.

The first sentence follows from the last. The second follows from the first because there are finitely many pairs of bids.

**The conjecture.** [LSBBMN] state (Conjecture 3.15): "When $`n=2`$, and $`m\ge5`$, IRR converges to a PNE under adjacent swaps." IRR is iterated Round Robin and PNE is pure Nash equilibrium. The table compares the setting there with Theorem 1.

| | [LSBBMN], Sections 2 and 3 | Theorem 1 |
|---|---|---|
| picking sequence | $`1212\cdots`$ | any word in 1 and 2 |
| values | additive, non-negative; $`v_i(g)\gt v_i(g')`$ exactly if $`g\succ_ig'`$ for a strict order $`\succ_i`$, so different items have different values | additive, any real numbers; equal and negative values are allowed |
| first bids | the true orders, $`r^0={\succ}`$ | any bids |
| who moves | one agent, chosen arbitrarily among those with a strictly profitable manipulation, $`v_i(A'(i))\gt v_i(A(i))`$ | the same |
| the move | a best response among the allowed manipulations | any strictly profitable adjacent swap |
| number of items | $`m\ge5`$ conjectured, $`m=4`$ proved | every $`m`$ |

"Converges" means there that no execution enters a cycle, that is, $`r^t=r^{t'}`$ for no $`t\lt t'`$ (Definition 2.9). If the allowed manipulations are the adjacent swaps, each step is a profitable adjacent swap. So Theorem 1 contains Conjecture 3.15. The result is not an equilibrium with respect to all bids: the agents have no profitable adjacent swap, but one of them may still gain by a larger change.

**Equal values.** Profitable means strictly larger value. A swap that leaves the bundle unchanged is not a step. With equal values a swap may change the bundle but not its value; it is not a step either. The word "strictly" is needed: with the sequence 12 and two items of the same value for agent 1, she could exchange the two items in her bid again and again, each time with a new bundle of the same value. If the values of different items are different, each swap that changes the bundle also changes its value, by the first remark of Section 5.

## 2. What a swap does

We fix $`s`$. By symmetry we describe swaps of one agent, called $`M`$ (mover); the other agent is $`O`$. Let $`a`$ be the bid of $`M`$ and $`b`$ the bid of $`O`$. Write $`A_i`$ and $`B_k`$ for the sets of the first $`i`$ items of $`a`$ and the first $`k`$ items of $`b`$.

Suppose $`M`$ swaps the items at places $`j`$ and $`j+1`$ of $`a`$. Of these two items let $`x`$ be the one that is higher in $`b`$, and $`z`$ the other. Let $`\rho`$ be the place of $`x`$ in $`b`$, and put

$$X=A_{j-1}\cup B_{\rho-1},\qquad n=|X|.$$

Then $`x,z\notin X`$, so $`n\le m-2`$. The set $`X`$ is the same before and after the swap. We call $`n`$ the *level* of the swap. We compare the bid $`a^x`$, in which $`x`$ stands directly above $`z`$, with the bid $`a^z`$, in which $`z`$ stands directly above $`x`$. The swap goes from one to the other.

For $`Y\subseteq G`$ with $`|Y|=N`$ let $`g_M(Y)`$ be the bundle that $`M`$ receives if the items of $`Y`$ are removed and the rest is handed out in the turns $`s_{N+1}\cdots s_m`$. Define

$$\psi_M(Y)=v_M(Y)+v_M(g_M(Y)).$$

**Lemma 2.** If the swap changes the bundle of $`M`$, then $`s_{n+2}`$ is $`O`$, and

$$v_M(\text{bundle under }a^z)-v_M(\text{bundle under }a^x)=\psi_M(X\cup\lbrace z\rbrace)-\psi_M(X\cup\lbrace x\rbrace),$$

where $`g_M(X\cup\lbrace x\rbrace)`$ and $`g_M(X\cup\lbrace z\rbrace)`$ are the same for $`a^x`$ and $`a^z`$.

*Proof.* The last claim holds because after removal of $`x`$ or $`z`$ the bids $`a^x`$ and $`a^z`$ give the same order. Run the sequence with $`a^x`$ and with $`a^z`$. The runs agree until a turn $`\tau`$ of $`M`$ at which $`A_{j-1}`$ is gone and $`x,z`$ are both present; if there is no such turn, the bundles are equal. Let $`T`$ be the set of items taken before turn $`\tau`$. In both runs $`T`$ is the union of a first part of $`a`$ and a first part of $`b`$. It contains $`A_{j-1}`$ but neither $`x`$ nor $`z`$, so $`T=A_{j-1}\cup B_k`$ with $`k\lt\rho`$, and $`T\subseteq X`$. In turn $`\tau`$, $`M`$ takes $`x`$ under $`a^x`$ and $`z`$ under $`a^z`$. After that, the other one of $`x,z`$ is the highest present item for $`M`$. As long as an item of $`X`$ is present, $`O`$ takes the highest such item in $`b`$, in both runs, because $`X\setminus T\subseteq B_{\rho-1}`$. If $`M`$ has a turn before the items of $`X\setminus T`$ are used up, or directly after that, she takes the other one of $`x,z`$; then both runs have the same items present and the same bundles, and they agree from there on. So if the bundles differ at the end, $`O`$ has all the turns from $`\tau+1`$ until $`X`$ is used up, and the next turn too. (There is a next turn, as one of $`x,z`$ is still present.) At this moment the items taken are $`X\cup\lbrace x\rbrace`$ or $`X\cup\lbrace z\rbrace`$. These are $`n+1`$ items, so the next turn has number $`n+2`$, and $`s_{n+2}`$ is $`O`$. Let $`M_T`$ be what $`M`$ has received before turn $`\tau`$. Her bundles are $`M_T\cup\lbrace x\rbrace\cup g_M(X\cup\lbrace x\rbrace)`$ and $`M_T\cup\lbrace z\rbrace\cup g_M(X\cup\lbrace z\rbrace)`$. The difference of their values is

$$v_M(z)+v_M(g_M(X\cup\lbrace z\rbrace))-v_M(x)-v_M(g_M(X\cup\lbrace x\rbrace)),$$

and adding and subtracting $`v_M(X)`$ gives the claim. ∎

## 3. The words

For $`0\le N\le m`$ let $`F_N=F_N(a,b)`$ be the family of all sets of the form $`A_i\cup B_k`$ that have exactly $`N`$ elements. For $`Y\in F_N`$ let $`i(Y)`$ and $`k(Y)`$ be the largest $`i`$ and $`k`$ with $`A_i\subseteq Y`$ and $`B_k\subseteq Y`$. Then $`Y=A_{i(Y)}\cup B_{k(Y)}`$. If $`Y\ne Y'`$ are in $`F_N`$ and $`i(Y)\le i(Y')`$, then $`k(Y)\gt k(Y')`$, since otherwise $`Y\subseteq Y'`$ and the sizes would give $`Y=Y'`$; by the same argument with the roles exchanged, $`i(Y)\lt i(Y')`$. So $`F_N`$ is linearly ordered by increasing $`i(Y)`$, and this is the order of decreasing $`k(Y)`$. The first set is $`B_N`$ and the last is $`A_N`$. We use this order if the letter $`s_{N+1}`$ is $`O`$, and write $`W_N`$ for the word of the numbers $`\psi_M(Y)`$, $`Y\in F_N`$, in this order. If $`s_{N+1}`$ is $`M`$, we exchange the roles of the agents: $`W_N`$ is the word of the numbers $`\psi_O(Y)`$ in the reverse order, from $`A_N`$ to $`B_N`$. So $`W_N`$ belongs to the agent who does not have turn $`N+1`$. It is defined for $`N\le m-1`$.

**Lemma 3.** Consider a swap of level $`n`$, by either agent.

(a) If $`n+2\le N\le m-1`$, the swap does not change $`W_N`$.

(b) Let the swap change the bundle of the mover. Then $`W_{n+1}`$ belongs to the mover. If the swap goes from $`a^x`$ to $`a^z`$, it inserts one number into $`W_{n+1}`$, directly after a number that was there. If it goes from $`a^z`$ to $`a^x`$, it deletes one number that is not the first. If the swap is profitable, the inserted number is larger than the number directly before it, and the deleted number is smaller than the number directly before it.

*Proof.* Let $`M`$ be the mover. The bids $`a^x`$ and $`a^z`$ have the same first parts $`A_i`$ except for $`i=j`$, where they are $`A_{j-1}\cup\lbrace x\rbrace`$ and $`A_{j-1}\cup\lbrace z\rbrace`$. For $`k\ge\rho`$ we have $`x\in B_k`$, so

$$A_{j-1}\cup\lbrace x\rbrace\cup B_k=A_{j-1}\cup B_k,\qquad A_{j-1}\cup\lbrace z\rbrace\cup B_k=A_{j+1}\cup B_k,$$

and these sets occur for both bids. For $`k\lt\rho`$ the two sets are contained in $`X\cup\lbrace x\rbrace`$ and in $`X\cup\lbrace z\rbrace`$, so they have at most $`n+1`$ elements, and with $`n+1`$ elements they are equal to $`X\cup\lbrace x\rbrace`$ and $`X\cup\lbrace z\rbrace`$.

(a) Let $`N\ge n+2`$. By the above, $`F_N`$ is the same for both bids. Each $`Y\in F_N`$ contains $`x`$: if $`Y=A_i\cup B_k`$ does not contain $`x`$, then $`k\lt\rho`$, and $`A_i\subseteq A_{j-1}\cup\lbrace z\rbrace`$, so $`Y\subseteq X\cup\lbrace z\rbrace`$ has at most $`n+1`$ elements. So on the complement of $`Y`$ the bids $`a^x`$ and $`a^z`$ give the same order, and $`\psi_M(Y)`$ and $`\psi_O(Y)`$ do not change. The order of $`F_N`$ does not change either, because it is the order of decreasing $`k(Y)`$, and $`b`$ is not changed.

(b) By Lemma 2, $`s_{n+2}`$ is $`O`$, so $`W_{n+1}`$ belongs to $`M`$. The set $`X\cup\lbrace x\rbrace=A_{j-1}\cup B_\rho`$ is in $`F_{n+1}`$ for both bids. The set $`X\cup\lbrace z\rbrace=A_{j-1}\cup\lbrace z\rbrace\cup B_{\rho-1}`$ is in $`F_{n+1}`$ for $`a^z`$. It is not in $`F_{n+1}`$ for $`a^x`$: a first part of $`a^x`$ without $`x`$ lies in $`A_{j-1}`$, and a first part of $`b`$ without $`x`$ lies in $`B_{\rho-1}`$, so their union does not contain $`z`$. By the first paragraph all other sets of $`F_{n+1}`$ are the same for both bids. As in (a), each $`Y\in F_{n+1}`$ other than $`X\cup\lbrace z\rbrace`$ contains $`x`$, and so its number and the order of these sets do not change.

Take the bid $`a^z`$. We show that $`X\cup\lbrace x\rbrace`$ comes directly before $`X\cup\lbrace z\rbrace`$ in $`F_{n+1}`$. We have $`k(X\cup\lbrace z\rbrace)=\rho-1`$ and $`k(X\cup\lbrace x\rbrace)\ge\rho`$, so it comes before. Let $`Y\in F_{n+1}`$ come after $`X\cup\lbrace x\rbrace`$ and before $`X\cup\lbrace z\rbrace`$. Then $`k(Y)\ge\rho`$ and $`i(Y)\gt i(X\cup\lbrace x\rbrace)\ge j-1`$, so $`Y\supseteq A_{j-1}\cup B_\rho=X\cup\lbrace x\rbrace`$, and the sizes give $`Y=X\cup\lbrace x\rbrace`$, a contradiction.

So the swap inserts or deletes the number $`\psi_M(X\cup\lbrace z\rbrace)`$ directly after $`\psi_M(X\cup\lbrace x\rbrace)`$. By Lemma 2, going from $`a^x`$ to $`a^z`$ is profitable exactly if $`\psi_M(X\cup\lbrace z\rbrace)\gt\psi_M(X\cup\lbrace x\rbrace)`$, and going from $`a^z`$ to $`a^x`$ exactly if the opposite strict inequality holds. ∎

## 4. A fact about words

This section can be read alone. We consider finite words of real numbers (any linearly ordered set would do) and two kinds of moves:

- *insert* a number directly after a number of the word that is strictly smaller;
- *delete* a number, if the number directly before it is strictly larger.

The first number of a word is never inserted or deleted. For words $`S`$ and $`T`$ write $`S\lhd T`$ if, when both are read from the end to the beginning, $`S`$ comes before $`T`$ in the lexicographic order: at the first place where they differ, $`T`$ has the larger number, or $`T`$ goes on where $`S`$ has ended. This is a strict linear order on the words.

**Lemma 4.** If a move leads from $`S`$ to $`T`$, then $`S\lhd T`$. So no sequence of one or more moves leads from a word back to itself.

*Proof.* Let $`p`$ be the number directly before the place of the move and $`q`$ the number that is inserted or deleted. The part of the word after the place of the move is the same in $`S`$ and $`T`$, and it is read first. After it, one of the two words continues with $`q`$, and the other with $`p`$. For an insertion, $`T`$ continues with $`q`$, and $`q\gt p`$. For a deletion, $`T`$ continues with $`p`$, and $`p\gt q`$. ∎

## 5. Proof of Theorem 1

For two pairs of bids $`r,r'`$ with the words $`W_N`$ and $`W'_N`$ write $`r\sqsubset r'`$ if there is an $`N`$ with $`0\le N\le m-1`$ such that $`W_N\lhd W'_N`$, and $`W_{N'}=W'_{N'}`$ for all $`N'`$ with $`N\lt N'\le m-1`$. In other words, the tuples $`(W_{m-1},W_{m-2},\dots,W_0)`$ are compared lexicographically, and the single words are compared by $`\lhd`$. This relation is irreflexive and transitive. It is not linear, since different pairs of bids can have the same words.

Let a profitable adjacent swap of level $`n`$ lead from $`r`$ to $`r'`$. It changes the bundle of the mover. By Lemma 2, $`n+2\le m`$, so $`W_{n+1}`$ is defined. By Lemma 3(a) the swap does not change $`W_N`$ for $`N\ge n+2`$. By Lemma 3(b) it changes $`W_{n+1}`$ by a move of Section 4, so $`W_{n+1}\lhd W'_{n+1}`$ by Lemma 4. So $`r\sqsubset r'`$. This is the last sentence of Theorem 1. As the relation is transitive and irreflexive, there is no cyclic sequence of profitable adjacent swaps. ∎

**Remark (which items are exchanged).** A swap that changes the bundles exchanges exactly one item of $`M`$ for one item of $`O`$. One of the two is $`x`$. The other one, $`y`$, is the item that $`M`$ receives in addition if, after removal of $`X\cup\lbrace x\rbrace`$, the turns are $`M\,s_{n+3}\cdots s_m`$ instead of $`O\,s_{n+3}\cdots s_m`$. Under $`a^x`$ agent $`M`$ has $`x`$, under $`a^z`$ she has $`y`$. The theorem does not need this.

*Proof.* First a general fact. Let $`R`$ be a set of items, $`w`$ a sequence of $`|R|-1`$ turns, and let $`D(Mw;R)`$, $`D(Ow;R)`$ be the bundles of $`M`$ for the turns $`Mw`$ and $`Ow`$. Then $`D(Mw;R)`$ is $`D(Ow;R)`$ with one item added. Induction on $`|R|`$: let $`g`$ and $`p`$ be the highest items of $`R`$ for $`M`$ and for $`O`$. If $`g=p`$, then $`D(Mw;R)=\lbrace g\rbrace\cup D(w;R\setminus g)`$ and $`D(Ow;R)=D(w;R\setminus g)`$. Let $`g\ne p`$ and $`w=w_1w'`$. If $`w_1=O`$, then $`D(Mw;R)=\lbrace g\rbrace\cup D(w';R\setminus\lbrace g,p\rbrace)=D(Mw';R\setminus p)`$ and $`D(Ow;R)=D(Ow';R\setminus p)`$. If $`w_1=M`$, then $`D(Mw;R)=\lbrace g\rbrace\cup D(Mw';R\setminus g)`$ and $`D(Ow;R)=\lbrace g\rbrace\cup D(w';R\setminus\lbrace g,p\rbrace)=\lbrace g\rbrace\cup D(Ow';R\setminus g)`$. In both cases the induction hypothesis applies.

Now let $`R=G\setminus(X\cup\lbrace x\rbrace)`$ and $`w=s_{n+3}\cdots s_m`$. The highest item of $`R`$ for $`M`$ is $`z`$, as $`A_{j-1}\subseteq X`$. So $`D(Mw;R)=\lbrace z\rbrace\cup D(w;R\setminus z)`$. After removal of $`X\cup\lbrace z\rbrace`$, the first turn $`s_{n+2}=O`$ takes $`x`$, so $`g_M(X\cup\lbrace z\rbrace)=D(w;R\setminus z)`$. And $`g_M(X\cup\lbrace x\rbrace)=D(Ow;R)`$. By the general fact, $`\lbrace z\rbrace\cup g_M(X\cup\lbrace z\rbrace)=\lbrace y\rbrace\cup g_M(X\cup\lbrace x\rbrace)`$ for one item $`y`$ of $`R`$. With the bundles in the proof of Lemma 2 this is the claim. ∎

**Remark (limits).** The two restrictions in Theorem 1 matter: [LSBBMN] give cycles under adjacent swaps for three agents and five items (Proposition 3.16), and cycles for two agents and four items if any two items of a bid may be swapped (Proposition 3.11). No pair of bids occurs twice, so there are at most $`(m!)^2-1`$ steps. Whether there is a much better bound, for example a polynomial one, is open here; the order of Section 5 did not give us one.

## 6. Earlier work

The question is Conjecture 3.15 of [LSBBMN] (version 1, 16 October 2026). On 2026-12-26 we looked for a solution in these places and did not find one:

- DataCite: all records of the first two authors of [LSBBMN]; the arXiv number in descriptions and related identifiers; titles and abstracts with iterated round robin, round robin with convergence, round robin with adjacent swaps, round robin with two agents, picking sequence with best response, adjacent swaps with bids, rankings or agents and with equilibrium, cycle or convergence. The recent Zenodo series that treat many open questions at once were searched by author and topic.
- GitHub: code, repositories and issues, by the arXiv number and the title words; file lists of three large collections of formal proofs (two of these lists were incomplete).
- A web search with the authors and the statement.

The collection AFTD records the conjecture as an open statement (entry OP-339, seen on the same day). Its text allows any choice of the moving agent and asks only for truthful first bids.

The citation lists of OpenAlex and Semantic Scholar could not be read on that day (rate limits). A paper that cites [LSBBMN] could have been missed.

The reviews searched separately, with partial access to DataCite, GitHub and the citation indexes, and found no solution either (ANS-953, Section 5).

## 7. Programs

`sh run_checks.sh [folder]` runs the first three programs (about one minute, Python 3, standard library).

- `programs/check_proof.py m [samples]` takes pairs of bids, a picking sequence and random integer values (equal and negative values occur) and goes through all adjacent swaps. It checks that the words $`W_N`$ with $`N\ge n+2`$, computed for either agent as owner, do not change. For each swap that changes the bundles it checks that one item is exchanged for one and that $`x`$ is one of the two, that $`s_{n+2}`$ is the other agent, that $`W_{n+1}`$ changes by one number directly after the number of $`X\cup\lbrace x\rbrace`$, and that the gain is the difference of these two numbers, with the sign given by the change of length. For each profitable swap it checks that the pair of bids goes up in the order of Section 5. It does not test separately the runs in the proof of Lemma 2 or the description of $`y`$ in the first remark of Section 5. All bids and all picking sequences for $`m=2,3,4`$; random ones for $`m=5,6,7,9,12`$.
- `programs/check_words.py`: Lemma 4 for all words with 1 to 7 letters from a set of 4 numbers. As a control, moves next to an equal number are allowed; then there are moves back and forth.
- `programs/check_cycles.py` does not use the proof. It searches the graph of all bids for cycles of profitable adjacent swaps, for all picking sequences and all pairs of true orders, $`m\le4`$: none. As a control it finds cycles in the two situations of the second remark of Section 5.
- `programs/search_truthful.cpp`: Round Robin from the truthful bids, any profitable adjacent swap. No cycle for all pairs of true orders with $`m\le8`$, nor for every 40th pair with $`m=9`$ (arguments `9 40 3`). The longest sequences have 4, 6, 11, 18, 26 steps for $`m=4,\dots,8`$. Output in `output/search_truthful.txt`; this search is not repeated by `run_checks.sh`.

The reviewer's own search covers all pairs for $`m=9`$: no cycle, longest sequence 35 steps (ANS-953, Section 3). Before the proof was known to it, Codex had also searched from the truthful bids up to $`m=10`$ and from all bids up to $`m=6`$ and found no cycle (report ANS-919, not included).

## 8. The Lean proof

The folder [lean](lean/README.md) contains a Lean 4 proof (`PickingSwaps.lean`, Mathlib), written by another instance of Claude. The main theorems are:

| Here | Lean |
|---|---|
| Theorem 1, first sentence | `no_cycle` |
| Theorem 1, second sentence | `converges_step`, with `no_infinite` and `equilibrium_of_stuck` |
| Theorem 1, last sentence | `step_below`, with the order `Below` |
| Conjecture 3.15 of [LSBBMN] | `conjecture_3_15`, for the statement `Conjecture315` |

A bid is a list that contains every item once (`Bid`), a picking sequence is a list of truth values of length $`m`$, `alloc` hands out the items, and `Step` is a profitable adjacent swap. `Conjecture315` has $`m\ge5`$, Round Robin, non-negative values that differ for different items, the true orders as first bids, and best responses among the adjacent swaps (`BestStep`). The full table is in [lean/README.md](lean/README.md). The file has no `sorry` and no `native_decide`; the main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. It was compiled twice, by the instance of Claude that wrote it and again by another one, with exit status 0. ANS-961 judges the definitions and statements adequate. The remark on the exchanged items and the programs are not formalised.

## 9. Review and changes

[ANS-953](../../reviews/ANS-953-codex-review-irr-144.md) reviewed a draft, which is not included; its line numbers refer to that draft. Verdict: correct, no gap in Lemmas 2 to 4 or in the proof of Theorem 1. It noted that the draft said too much about what `check_proof.py` checks; Section 7 now says it exactly. After the review these parts changed: the comparison with the conjecture and the paragraph on equal values in Section 1 were written out; the proof by induction of Lemma 4 was replaced by the present one, and the order was added to Theorem 1 and Section 5; the program for Lemma 4, the Lean proof and Section 8 were added; the record of the search in Section 6 was extended. Lemmas 2 and 3 and their proofs were not changed.

## References

- [LSBBMN] M. Lucet, H. Surugue, N. Benabbou, A. Beynier, N. Maudet, A. Novaro, On the convergence of iterated Round Robin, arXiv:2610.23040v1 (2026).
