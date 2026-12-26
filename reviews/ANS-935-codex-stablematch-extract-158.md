# ANS-935 (excerpt for AMR-2026-158): doubly prime stable-marriage instances

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review. Only its Sections 1 and 2 are included, without changes; they are the source of [AMR-2026-158](../papers/doubly-prime-stable-marriage/paper.md). Another section is in [the excerpt for AMR-2026-159](ANS-935-codex-stablematch-extract-159.md). SHA-256 of the complete report: `865b24b6242beb2165507f3b0cab14a2e08cbdfee8b586af3654fd7496ec20de`.

## 1. PROVED — The least number of reachable states

### Model and statement

There are \(n\) proposers and \(n\) receivers with strict complete lists. At each step any unheld proposer can propose to the next receiver on its list. Each receiver keeps its favourite proposer so far. A state records the number \(q_p\) of proposals made by each proposer \(p\) and the current holdings. Let \(N\) count all reachable states, including the initial and terminal states. Let \(Q^*\) be the total number of proposals at termination.

Write \(\mathcal F\) for the set of reachable proposal-count vectors. A profile is **behaviourally prime** if there is no nontrivial partition of the proposers for which \(\mathcal F\) is the Cartesian product of its projections. This is the proposer form of the source’s event definition. A profile is **input-prime** if there is no partition into two or more paired blocks of equal side sizes such that everyone ranks all opposite-side members of their own block before all outsiders. **Doubly prime** means both. These are the definitions in §2 and §4, especially Lemma 7.1 and the paragraph following Corollary 7.2. [Ishida, pp. 4–5 and 12–13](https://arxiv.org/pdf/2610.05617v1#page=12)

**Theorem.** For \(n\ge2\), a doubly prime profile satisfies
\[
N\ge 3\cdot 2^{n-1}-1.
\]
Equality holds exactly when there are \(n-1\) distinct proposer first choices and \(Q^*=2n-1\). Such profiles exist for every \(n\ge2\). At \(n=1\) the sole profile has \(N=2\) and \(Q^*=1\).

### Preliminary facts

A pointer vector determines every receiver’s holder because the proposals received can be reconstructed from the indicated prefixes. Thus counting vectors counts states exactly.

Every run terminates. A free proposer who had exhausted its list would have contacted every receiver, and all \(n\) receivers would then hold distinct proposers, a contradiction. So termination occurs precisely when all receivers hold someone. The terminal vector is unique. Indeed, for two complete runs, suppose a proposal in the first is the earliest one absent from the second. All earlier proposals in the first occur in the second. If the missing proposal is a first proposal, completeness of the second run gives a contradiction. Otherwise, at the preceding receiver the proposer has already lost to a better offer, and both offers occur in the second run. That receiver can never finish with this proposer. The proposer must therefore continue in the second run too. Interchanging the runs proves equality.

Two useful consequences follow.

1. If no receiver ever receives proposals from both sides of a nontrivial proposer cut, the two projected runs can be executed independently and interleaved arbitrarily. The reachable set factors. In particular, a behaviourally prime instance has a connected graph of proposers joined by common proposal targets.
2. An input partition also gives independent runs. Within a block of size \(k\), a proposer cannot be free after contacting all \(k\) internal receivers, since they would hold \(k\) distinct internal proposers. Applying this up to the first purported cross-block proposal rules it out. Thus behavioural primality suffices for double primality.

The count-vector formulation also follows directly from the event formulation. Consecutive events of a proposer cannot lie in different product factors, since one could then select the later event without its predecessor. This explains why testing proposer cuts suffices. [Ishida, Lemmas 1 and 7.1 and Theorem 7](https://arxiv.org/pdf/2610.05617v1#page=5)

### Lower bound by counting first-choice collisions

Every subset of proposers can make just its first proposals. This gives the \(2^n\) binary vectors. Call any proposal after a proposer’s first an **extra proposal**.

Suppose first that there are at most \(n-2\) distinct first choices. There are at least two distinct proposers \(x,y\) who each lose a first-choice contest to some other proposer. For each loser \(x\), choose a witness \(w_x\) with the same first choice who is preferred there to \(x\).

Start \(x,w_x\), let \(x\) make its second proposal, and then start any subset of the remaining \(n-2\) proposers once each. This gives \(2^{n-2}\) vectors having \(x\) as their unique coordinate equal to two. The corresponding family for \(y\) is disjoint. Hence
\[
N\ge 2^n+2\cdot2^{n-2}=3\cdot2^{n-1}.
\]
This case cannot attain equality in the theorem.

If all first choices are distinct, only binary vectors occur and the profile factors for \(n\ge2\). Thus the only remaining case has **exactly one colliding pair**, with every other proposer having a separate first choice.

Start everyone once. Exactly one proposer is free. Until termination there is a single forced sequence of extra proposals, since each proposal to an occupied receiver leaves exactly one proposer free. Write \(L=Q^*-n\) for its length.

For \(1\le j\le L\), let \(S_j\) consist of the original colliding pair and the initial holders of the receivers targeted by the first \(j-1\) extra proposals. Ignore repetitions. Then
\[
|S_j|\le \min(n,j+1).
\]

Start just the members of \(S_j\) once. The original loser is free. Replay the first \(j\) extra proposals. For every step before \(j\), the target has its original holder present or has already been updated by the replay. The rejection and the identity of the next free proposer are therefore the same. At step \(j\) only the ability to make the proposal matters. The target can even be empty. Now let any subset of the proposers outside \(S_j\) make their first proposals.

This produces \(2^{n-|S_j|}\) distinct vectors. Different \(j\)’s give disjoint families because the vector determines the number of extra proposals through \(\sum_p(q_p-1)_+\).

The terminal proposal graph on both sides is connected by the first preliminary consequence, and every receiver is reached. It has \(2n\) vertices and \(Q^*\) edges. Hence \(Q^*\ge2n-1\), so \(L\ge n-1\). We obtain
\[
\begin{aligned}
N
&\ge 2^n+\sum_{j=1}^{n-1}2^{n-j-1}+\bigl(L-(n-1)\bigr)\\
&=3\cdot2^{n-1}-1+\bigl(Q^*-(2n-1)\bigr).
\end{aligned}
\]
In particular, equality at the proposed minimum forces the proposal floor.

### Equality and attainment

Suppose there is one colliding pair and \(L=n-1\). The \(n\) initial proposal edges form \(n\) components on the \(2n\) vertices, including the unused receiver. Each of the remaining \(n-1\) edges must merge two components to reach connectivity. The free proposer always belongs to the component of the original collision. Consequently the first \(n-2\) extra proposals each hit a fresh singleton first-choice pair, and the last hits the unused receiver.

To make extra proposal \(j\), both colliding proposers must have started, and each of the preceding \(j-1\) fresh holders must have started. Otherwise the first contact with that holder’s receiver would leave the sole rejection sequence unable to continue until the holder arrived. More formally, one may move all first proposals to the beginning of a prefix without changing its extra proposals: a first proposal is always enabled until made, and a free proposer who has lost at its last receiver stays free until it proposes again. Swapping an enabled first proposal earlier therefore preserves legality and the resulting vector. After moving the first proposals forward, the started subset has at most one collision. Its extra sequence agrees with the full sequence until the first absent holder, at which point it stops.

Thus the vectors with exactly \(j\) extras are precisely the \(2^{n-j-1}\) counted above. This proves sufficiency and the equality criterion.

For an explicit minimiser, let \(p_i\) rank \(r_i\) first for \(1\le i<n\). Let \(p_n\) rank \(r_1,\ldots,r_n\) in order. Each \(r_i\), \(i<n\), ranks \(p_i\) first. Complete every list arbitrarily. Then \(p_n\) visits all receivers, and the others propose only once.

Here is a direct primality check. If a product cut separates \(p_n\) from \(p_i\), combine the terminal projection on \(p_n\)’s side with the zero projection opposite. This would allow \(p_n\) to get past \(r_i\) without \(p_i\) ever proposing. Only \(p_n\) and \(p_i\) visit \(r_i\), so this is impossible. Every cut separates such a pair. The instance is doubly prime.

This proves both parts of Problem A, including the stronger assertion that **every state minimiser attains the proposal floor**. The reverse implication would require the single-collision condition in the equality criterion. [Problem A and Proposition 21.4](https://arxiv.org/pdf/2610.05617v1#page=24)

## 2. PROVED — The entire proposal-total spectrum

The connected-graph argument gives \(Q^*\ge2n-1\). The last receiver to get a first offer gets exactly one, since this offer ends the run. Each other receiver gets at most \(n\). Hence \(Q^*\le n(n-1)+1\).

Fix \(n\ge2\) and a desired total \(Q\) in that interval. Put \(k=Q-n\), so
\[
n-1\le k\le(n-1)^2.
\]
Index proposers by \(0,\ldots,n-1\) and receivers by \(0,\ldots,n-1\). Reserve receiver \(n-1\) for the last proposal.

Prescribe the following chronological list of offers.

1. Each \(i=0,\ldots,n-2\) proposes to receiver \(i\).
2. For \(t=0,\ldots,k-1\), prescribe the offer
   \[
   p_{(t-1)\bmod n}\longrightarrow r_{t\bmod(n-1)}.
   \]
3. Send \(p_{(k-1)\bmod n}\) to \(r_{n-1}\).

Each proposer lists its prescribed receivers in chronological order. Each receiver ranks its prescribed visitors in **reverse** chronological order. Append all unlisted agents in any strict order.

To verify the lists, extend the middle formula backwards to \(t=-(n-1),\ldots,-1\). These are exactly the initial diagonal offers in order. A repeated pair would require a difference divisible by both \(n\) and \(n-1\), hence at least \(n(n-1)\). The combined initial and middle segment has at most \(n(n-1)\) terms. The reserved receiver causes no repetition.

At \(t=0\) the free proposer is \(p_{n-1}\). The previous visit to the target of step \(t\) was at \(t-(n-1)\), by proposer \(p_{t\bmod n}\). The new arrival displaces that proposer, who is exactly the next scheduled proposer. Induction verifies every step, including the final offer to the reserved receiver. The total is \(n+k=Q\).

For primality, the first \(n-1\) middle offers join successive proposers in the order
\[
p_{n-1},p_0,p_1,\ldots,p_{n-2}.
\]
We check the product obstruction directly. At the first such edge crossing a putative cut, the incoming proposer and the initial holder belong to opposite sides. In the full run the holder makes a second proposal after displacement, including the final reserved offer if the displacement was last. In the projection keeping the holder’s side and zeroing the other, that second proposal would have to occur without the prescribed displacer.

For precision, at receiver \(r_i\) the first two visitors are \(p_i\) and \(p_{(i-1)\bmod n}\). Take the run prefix ending **immediately after** \(p_i\)’s second offer. No third visitor has yet come to \(r_i\): its next scheduled visit is \(n-1\) steps after the displacement, and the second offer goes to a different receiver. This also holds at \(n=2\), where the second offer goes to the reserved receiver. Projecting this prefix onto the holder’s side therefore leaves only \(p_i\) at \(r_i\), yet records its second offer. That vector is infeasible. A product would make it feasible by combination with the empty prefix. Every cut is excluded.

The integer spectrum is consequently
\[
\boxed{\{2n-1,2n,\ldots,n^2-n+1\}}.
\]
At \(n=1\) it is \(\{1\}\). This answers [Problem C](https://arxiv.org/pdf/2610.05617v1#page=26).
