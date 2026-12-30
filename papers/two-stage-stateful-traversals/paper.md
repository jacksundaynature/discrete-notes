# Uniform safety of two-stage stateful traversals is NL-complete

2026-12-30 (version 2)

> **Status.** AMR-2026-172. Written by AI systems. Both constructions are due to OpenAI Codex ([ANS-958](../../reviews/ANS-958-codex-attack-traversal-2stage.md)). Anthropic Claude compared the question and the definitions with the source, checked the proofs, wrote an independent program and wrote this text. (Review status: a Codex review ([ANS-996](../../reviews/ANS-996-codex-review-twostage-172.md)) found Theorems 1 and 2 correct; the changes it asked for in two sentences and in the range of one test have been made.) **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 5 says what was searched.
>
> **Lean 4 (version 2).** Lean checks the construction in Theorem 2. For every p, q ≥ 1 it gives a binary two-stage pipeline with p + q + 3 states whose shortest counterexample over all initial states and words has length 1 + lcm(p, q). The worst-case Θ(m²) conclusion for m states relies on the paper’s quadratic lower-bound argument and the cited upper bound 2m² − 1. The Lean file omits both bounds and Theorem 1. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

## Abstract

Dong and Li studied when a pipeline of traversals with a shared finite state may be fused into one traversal, and left open a lower bound for two stages when every initial state must be allowed. That problem is NL-complete, already when all three alphabets have two letters. The shortest counterexample can have length of order m² for m states, which is the order of the known upper bound 2m²−1.

## 1. The question

The source is [DL], version 1. A *stage* is a total table f : S × A → S × B with S, A, B finite and non-empty; S is the set of states. Its *traversal* f̂ : S × A* → S × B* applies f to the letters of a word from left to right, passing the state on. For two stages f : S × A₀ → S × A₁ and g : S × A₁ → S × A₂ the *source schedule* and the *target schedule* are ([DL], Section 2, p. 4)

E = ĝ ∘ f̂,  F = the traversal of g ∘ f,

where the composition passes on both the state and the letter. Thus in E the whole word goes through f first, and **g starts in the state that f left after the last letter**; in F the two stages alternate letter by letter. Definition 2.1 of [DL]:

> A pipeline P is safe at s₀, or fuses at s₀, if E_P(s₀, w) = F_P(s₀, w) for every w ∈ A₀*. It is uniformly safe if it is safe at every s₀ ∈ S.

A pair (s₀, w) with different results (final state or output word) is a *counterexample*. Theorem 3.5 of [DL] (p. 9):

> For every fixed r ≥ 2, safety at a given initial state is NL-complete. Uniform safety is in NL for every fixed r and is NL-complete for every fixed r ≥ 3. A single stage is always safe.

Table 1 (p. 3) records "Fixed r = 2, all initial states: in NL; lower bound open", and Section 9 (p. 20) says:

> The first is the lower bound for uniform safety of two-stage pipelines: Theorem 3.5 places it in NL, but our reduction uses a third stage to reset the state.

**Theorem 1.** Uniform safety of two-stage pipelines, given by their tables, is NL-complete under logspace reductions. This holds already when A₀ = A₁ = A₂ = {0,1}, the second stage sends every state and letter to one fixed state, and only the output words are compared.

**Theorem 2.** For all p, q ≥ 1 there is a two-stage pipeline with p+q+3 states and binary alphabets whose shortest counterexample has length exactly 1 + lcm(p,q). Consequently the largest possible length of a shortest counterexample of a two-stage pipeline with m states and binary alphabets that is not uniformly safe is of order m².

**Relation to the reduction of [DL].** For three stages [DL] puts a resetting stage in front of its two-stage reduction from automata emptiness. That stage cannot simply be left out: in the two-stage pipeline every state is then a possible start, and a state from which a non-empty word of ordinary letters reaches the accepting set gives a counterexample even when the initial state of the automaton cannot reach it. (Example: two states 0, 1 with initial state 0 and accepting set {1}, every letter acting as the identity; the language is empty, and the pipeline is unsafe at state 1.) Section 2 replaces the resetting stage by a marker that only one state can produce. The change is small and elementary.

## 2. Proof of Theorem 1

Membership in NL is part of Theorem 3.5 of [DL]. For hardness we first start from a deterministic automaton.

Let D be a complete automaton on the finite state set Q with alphabet {0,1}, transition function δ, initial state s and accepting state t (s = t is allowed). Add two new states b and i, put Q' = Q ∪ {b}, extend δ by δ(b,0) = δ(b,1) = s, and let S = Q' ∪ {i}. Define, for a, c ∈ {0,1},

* f(i,a) = (b,1), and f(u,a) = (δ(u,a), 0) for u ∈ Q';
* g(u,c) = (b, c) if u = t, and g(u,c) = (b, 0) otherwise (u ∈ S).

No transition of f leads to i.

**Lemma.** The counterexamples are exactly the pairs (i, xyv) with x, y ∈ {0,1}, v ∈ {0,1}* and δ(s,v) = t.

*Proof.* The empty word gives no difference. On a non-empty word the target schedule ends in state b and writes only zeros: f writes the letter 1 only from state i, and it then leaves the state b ≠ t, so g writes 0; all other letters passed from f to g are 0; and every call of g leaves state b.

In the source schedule, from a state in Q' the traversal of f writes only zeros, so g writes only zeros and ends in b. From i, on a word of length n ≥ 1, f writes 10^{n−1}. If n = 1, it ends in b, and g(b,1) = (b,0): no difference. If n ≥ 2 and the word is xyv, the state after x is b, after y it is s, and at the end it is δ(s,v). So g reads the letter 1 in state δ(s,v) and writes 1 exactly if δ(s,v) = t; afterwards it is in state b and reads zeros. The final state is b. ∎

So the pipeline is uniformly safe if and only if t cannot be reached from s, and otherwise a shortest counterexample has length d+2, where d is the distance from s to t. The final states of the two schedules always agree.

**The reduction from graphs.** Let G be a directed graph on V = {0, …, n−1} with vertices s, t. Take Q = V × V, initial state (s,0), accepting state (t,0) and

* δ((u,j), 0) = (u, j+1 mod n);
* δ((u,j), 1) = (j, 0) if (u,j) is an edge of G, and (u,j) otherwise.

From (u,0) the word 0^v 1 leads to (v,0) if (u,v) is an edge, and the first coordinate of the state changes only along edges. So (t,0) can be reached from (s,0) if and only if t can be reached from s in G. The tables of f and g can be written down from the adjacency data with O(log n) work space. Hence directed non-reachability reduces to uniform safety. Directed reachability is NL-complete and NL is closed under complement, so uniform safety is NL-hard. ∎

## 3. Proof of Theorem 2

Let S consist of i, t, d, a cycle P₀, …, P_{p−1} and a cycle Q₀, …, Q_{q−1} (indices of Q modulo q). The alphabets are {0,1}. **Every entry not listed is (d,0).**

| | letter 0 | letter 1 |
|---|---|---|
| f(i, ·) | (P₀, 1) | (P₀, 1) |
| f(P_j, ·), j < p−1 | (P_{j+1}, 0) | (d, 0) |
| f(P_{p−1}, ·) | (P₀, 0) | (t, 1) |
| g(t, ·) | (d, 0) | (Q₀, 0) |
| g(Q_j, ·) | (Q_{j+1}, 0) | (d, 1 if j = q−1, else 0) |

**Claim.** The counterexamples are exactly (i, x0^k1) with x ∈ {0,1}, k ≥ 0, p | k+1 and q | k+1.

*Proof.* Words of length 0 or 1 never give a difference. Let the length be at least 2.

*Target schedule.* f never leads to a state Q_j, so g is never called there and every output is 0. The one step of g∘f that does not lead to d is the one from P_{p−1} with letter 1, which leads to Q₀; from Q₀ the next step leads to d, and d is never left. So the target ends in d with output zeros.

*Source schedule.* The state after the traversal of f lies in {d, t} ∪ {P_j}. If it is not t, then g goes to d at once and writes only zeros, ending in d, as the target does. It is t only if the last letter is 1 and takes f from P_{p−1} to t, since f leaves t for d. If the start is some P_j, the first letter written by f is 0 (the 1 comes at the last position), so again g goes to d at once. From d, t or a state Q_j, f goes to d immediately. There remains the start i. Ending in t means that the word is x0^k1 with k ≡ p−1 mod p, and then f writes 10^k1. Now g, starting in t, goes to Q₀, moves to Q_{k mod q} on the zeros, and on the last letter goes to d, writing 1 exactly if k ≡ q−1 mod q. ∎

So a shortest counterexample has length 1 + lcm(p,q), and again the final states agree.

*Order m².* Let m ≥ 6, k = ⌊(m−4)/2⌋, p = k, q = k+1, and add m−p−q−3 states all of whose entries are (d,0); they give no counterexample. The shortest length is k(k+1)+1, which is of order m²/4. The upper bound 2m²−1 is Theorem 3.3 of [DL]. ∎

## 4. Computations (not premises of the proofs)

`programs/verify.py` (Python 3, standard library) computes the exact length of a shortest uniform counterexample by a breadth-first search, and compares it with direct execution of both schedules on 3000 random pipelines. It then checks:

* the construction of Section 2 on all binary automata with 1 to 3 states and all choices of s, t (6626 instances);
* the reduction from graphs on all digraphs with 1 to 3 vertices and on 100 random ones with 4 to 6 vertices (4774 instances);
* the length 1 + lcm(p,q) for all p, q ≤ 10, and the full set of counterexamples for p+q ≤ 8 on all words of length at most 10.

Controls that must fail do fail: without the state b (the initial state is used in its place), with a second stage that passes the letter on in every state, and, for Section 3, without the entry g(t,1), after which all 25 pipelines tried are uniformly safe. The output is in `output/verify.log`.

## 5. Prior work

On 26 December 2026 we found no other solution in: the arXiv record of [DL] (version 1, submitted 1 December 2026); an arXiv author query for both authors; a web search; a Zenodo search for the arXiv identifier; DataCite title and description searches; issue searches for the identifier in aadrianvv/kiwi-math-slopdrop, the-omega-institute/trureturing, lefttosolve2/open-math-agents, AccelerateHumanity/open-math-swarm, Okidoki9903/unsolved-science, aomussi/ai-math-open-problems and blakestone-x/math; the arXiv directories of google-deepmind/formal-papers-2025 and -2026. The citation indexes of Semantic Scholar and OpenAlex could not be queried (rate limits), so citing papers have **not** been checked. The searches are limited, and the arguments are short.

## Reference

* [DL] L. Dong, Z. Li, *When do stateful traversals fuse?*, arXiv:2612.02336v1 (2026).

## Changes

- Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.
- 2026-12-26 (version 1): first version.
