# Cyclic pivot Gray codes for spanning trees of graphs without a K4 minor

2026-12-26 (version 1)

> **Status.** AMR-2026-204. Produced by AI systems only. Review by OpenAI Codex in a separate run: [ANS-1047](../../reviews/ANS-1047-codex-review-cyclicpivot-sp.md), on a working note with the same theorem and proofs; it found the theorem correct and asked for four local changes (finiteness and loops in the statement; which cycles are introduced in the proof of Lemma 2; the wording on the two arcs in Lemma 3; the description of the branch coverage of a test). These changes were made and were not reviewed again, nor was the rewriting of the introduction and the references. All proofs are by hand; the programs are checks. Nothing here is formalized. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

## Abstract

A pivot exchange replaces a spanning tree T by T − e + f, where the edges e and f have a common end. Bonamy, Hoffmann, Legrand-Duchesne and Rote [1] asked whether the spanning trees of every graph can be listed once each with a pivot exchange at every step. A preprint of J. Chang [2] states that this is so, with lists that are Hamiltonian paths; we have not checked its proof. We show that for every finite connected graph without a K4 minor the list can be taken **cyclic**: the last and first trees also differ by a pivot exchange. The graphs include all outerplanar graphs, for which Behrooznia and Mütze [3] had constructed lists that in general are not cyclic.

## 0. Question, earlier work and result

A *pivot Gray code* lists all spanning trees of a graph once each with a pivot exchange at each step. It is *cyclic* if the last and first trees also differ by a pivot exchange.

Problem 1 of [1] reads: "Does every graph G admit a pivot Gray code on its spanning trees?" The same paper says "A Gray code is a linear or cyclic order", so a list that is not cyclic answers it. The preprint [2] (Zenodo, 16 December 2026) states a positive answer for every finite connected graph, multigraphs included. It constructs Hamiltonian *paths* and says that it does not require "the last and first trees in the listing to be adjacent". **We have not checked the proof in [2].** This note does not claim Problem 1.

What this note adds to the work we know of is the cyclic form for graphs without a K4 minor. It bears partly on Remark 12 of [3], which observes that the listings of that paper for outerplanar graphs "are in general not Hamilton cycles in F(G), but only Hamilton paths": for graphs without a K4 minor, hence for all outerplanar graphs, a cyclic pivot Gray code exists. It is obtained by another construction, not by the greedy algorithm of [3].

**Theorem.** Let G be a finite connected graph without a K4 minor (every block is series-parallel; parallel edges are allowed; loops, which lie in no spanning tree, are discarded at the outset). Then G has a cyclic pivot Gray code of its spanning trees. (If G has one or two spanning trees this is read as: one tree, or two trees that differ by a pivot exchange.)

## 1. Notation

The *flip graph* 𝒯(G) has the spanning trees of G as vertices; adjacency is pivot exchange.

A *network* N is a graph with two terminals s, t, built from single edges st by series composition and parallel composition. F(N) is the set of spanning forests of N with exactly two components, one containing s and the other t. ℱ(N) is the graph on F(N) with adjacency: exchange of two edges that have a common end **in N**.

For a terminal x of N, the other terminal is x̄. A forest φ ∈ F(N) is *x-isolated* if it has no edge at x, and *x-crossable* if φ + e is a spanning tree for some edge e at x. An x-isolated forest is x-crossable, and x-isolated forests exist, since N − x is connected.

A network is a *path* if it is built by series composition only. A non-path network contains a cycle.

## 2. Reductions

**Blocks.** 𝒯(G) is the Cartesian product of the 𝒯(B) over the blocks B of G. A product of graphs, each with a Hamiltonian cycle or with at most two adjacent vertices, has a Hamiltonian cycle if it has at least three vertices (by Lemma 1 below when one factor has a cycle and the product of the others has at least two vertices; the remaining cases are trivial). So it suffices to treat 2-connected graphs.

**Parallel edges.** Let G be 2-connected. If G has only two vertices, any two spanning trees differ by a pivot exchange. Otherwise let e, e' be parallel edges. Then 𝒯(G) arises from 𝒯(G − e') by replacing every tree x that contains e by two adjacent copies x_e and x_{e'} = x − e + e'. A tree that does not contain e is adjacent to both copies of each of its neighbours; two doubled trees that are adjacent in 𝒯(G − e') have adjacent copies of the same name. Some tree of G − e' does not contain e, since G − e' is 2-connected. Cut a Hamiltonian cycle of 𝒯(G − e') at such a tree and replace each doubled tree by its two copies, always entering with the name with which the previous doubled tree was left, or with either name after a tree that is not doubled. This is a Hamiltonian cycle of 𝒯(G).

So it suffices to treat simple 2-connected graphs. For a simple graph, |𝒯| is 1 or at least 3.

## 3. Cylinders

Let P_m be the path with vertices 1..m and C_q the cycle on Z_q, q ≥ 3. Colour (i, x) by the parity of i + x.

**Lemma 1.** Let m ≥ 2 and u ≠ v in P_m × C_q. If q is odd, there is a Hamiltonian path from u to v. If q is even, there is one whenever u and v have different colours. Consequently P_m × C_q has a Hamiltonian cycle.

*Proof.* Induction on m. Call {i} × C_q the layer i.
Let m = 2 and write the vertices as (l, c), l ∈ {0, 1}, c ∈ Z_q. By symmetry u = (0,0); let v = (i, y). If y = 0, then i = 1: go (0,0), (0,1), …, (0,q−1), then (1,q−1), …, (1,1), (1,0). If y ≠ 0, pass through the columns 0, q−1, q−2, …, y+1 (k = q − y columns), taking both vertices of each, starting at (0,0) and changing layer at each column; the last vertex lies in layer l ≡ k (mod 2). Then walk in layer l through the columns y, y−1, …, 1, and back in layer 1−l through the columns 1, …, y. This path ends at (1−l, y), so it ends at v if i ≡ 1 − (q − y) (mod 2). Its mirror image under c → −c, built with q − y in place of y, ends at v if i ≡ 1 − y. If q is odd, q − y and y have different parities, so one of the two applies; if q is even and i + y is odd, both apply.
Let m ≥ 3.
(a) u and v lie in layers ≤ m−1. Take a path for P_{m−1} × C_q. It uses an edge of layer m−1: otherwise every vertex of that layer has at most one neighbour on the path (in layer m−2), so is an end of the path, but the layer has q ≥ 3 vertices. Replace such an edge (m−1,a)(m−1,b) by: (m−1,a), the layer m traversed from a to its neighbour b the long way, (m−1,b).
(b) u and v lie in layers ≥ 2: the same by the symmetry i → m+1−i.
(c) Otherwise one of them, say u, is in layer 1 and v = (m, y) is in layer m. Let w be a neighbour of y in C_q. By induction there is a Hamiltonian path of P_{m−1} × C_q from u to (m−1, w): these two are distinct, and if q is even, (m−1, w) has the colour of v, not of u. Continue with (m, w) and traverse layer m the long way to (m, y). ∎

For m = 1 there is still a Hamiltonian path between any two neighbouring vertices.

## 4. Hamiltonian paths in ℱ(N)

**Lemma 2.** Let N be a simple network with terminals s, t, assume 𝒯(M) has a Hamiltonian cycle for every subnetwork M ≠ N of N that is not a path, and let x ∈ {s, t}. Then ℱ(N) has a Hamiltonian path that starts at an x-isolated forest and ends at an x̄-crossable forest.

*Proof.* Induction on the number of edges.
**Single edge.** F(N) = {∅}.
**Path.** F(N) consists of the path minus one edge; in the order of the edges from x, consecutive ones differ by a pivot exchange. The first is x-isolated, the last x̄-isolated.
**Parallel**, N = N_1 ∥ … ∥ N_r. F(N) = F(N_1) × … × F(N_r), and ℱ(N) contains the product of the ℱ(N_i). Take the paths of the factors and list the product in the usual snake order, the last factor changing slowest. It starts at the tuple of the first elements, which is x-isolated, and ends at a tuple whose last entry is the last element of the last path, which is x̄-crossable; then the whole forest is x̄-crossable.
**Series.** N is a chain of single edges and parallel compositions, not all single edges. Write N = N_1 · N_2, where N_1 is the first member of the chain as seen from x, from x to a middle vertex m, and N_2 is the rest, from m to y = x̄. So N_1 is a path only if it is a single edge. Write F_i = F(N_i), T_i = the set of spanning trees of N_i. Then F(N) = (F_1 × T_2) ∪ (T_1 × F_2). Moves inside one factor are pivot exchanges. A *cross move* joins (α, b) ∈ F_1 × T_2 and (a, β) ∈ T_1 × F_2 when a = α + e and β = b − f with edges e of N_1 and f of N_2 at m.
For each i for which N_i is not a path, let C_i be a Hamiltonian cycle of 𝒯(N_i). Let P_1 be the path of ℱ(N_1) given by induction for the terminal x (it starts x-isolated and ends m-crossable), P_2 the path of ℱ(N_2) for the terminal m (it starts m-isolated and ends y-crossable). If N_i is not a path, |C_i| ≥ 3 and |F_i| ≥ 2.

(i) *Neither N_1 nor N_2 is a path.* The first block contains P_1 × C_2. Choose an m-isolated β_m ∈ F_1; it differs from the first element β_s of P_1, which is x-isolated, because N_1 is not a path (a forest of F_1 without edges at both x and m would leave both isolated, so N_1 would have only these two vertices, a single edge). Choose b ∈ T_2 such that Lemma 1 gives a path from (β_s, c) to (β_m, b) (c arbitrary). Cross to (β_m + e, b − f), where f is the first edge at m of the path from m to y in b. In the second block, which contains C_1 × P_2, go by Lemma 1 from there to (a, γ), where γ ∈ F_2 is y-isolated and a ∈ T_1 is chosen with the right colour and (a, γ) different from the start.
(ii) *N_1 is a single edge g, N_2 is not a path.* T_1 = {g}, F_1 = {∅}. The second block is {g} × F_2; traverse it along P_2, which starts at the m-isolated β and ends y-crossable. The first block is {∅} × T_2, a copy of 𝒯(N_2). Put b = β + f with f an edge at m, and follow C_2 from a neighbour of b round to b. The cross move leads from (∅, b) to (g, β). The start is x-isolated.
(iii) *N_2 is a path, N_1 is not.* The first block is a copy of ℱ(N_1); follow P_1, which starts x-isolated and ends at an m-crossable γ. Cross to (γ + e, N_2 minus its edge at m). The second block contains C_1 × Q, where Q is ℱ(N_2) ordered from m to y. Traverse it layer by layer (one full turn of C_1 for each element of Q). It ends at a forest (a, q) with q the last element of Q, which is y-isolated. ∎

## 5. Proof of the theorem

By §2, G is 2-connected and simple; induction on the number of edges (§2 and the induction give Hamiltonian cycles for all smaller simple series-parallel graphs that are not trees). If G has at most one edge, or is a cycle, the claim is clear: the trees of a cycle, listed by the missing edge in cyclic order, form such a list.

A *theta graph* consists of three internally disjoint paths between two vertices.

**Lemma 3.** A simple 2-connected series-parallel graph that is neither a cycle nor a theta graph is a parallel composition N_1 ∥ N_2 of two networks none of which is a path.

*Proof.* G is a parallel composition B_1 ∥ … ∥ B_k (k ≥ 2) with respect to suitable terminals, each B_i a path or a series composition. A parallel composition of two or more branches is not a path. So we are done if two branches are not paths (take one of them against the rest), or if k ≥ 4 (two groups of at least two), or if k = 3 and one branch Y is not a path (Y against the other two). If k = 3 and all branches are paths, G is a theta graph. If k = 2 and both are paths, G is a cycle. There remains k = 2 with a path p and a branch Y that is a series composition X_1 · … · X_r and not a path. Then G is a ring made of X_1, …, X_r, p, and at least one X_i is a parallel composition. If two of them are, cut the ring into two arcs, each containing one of these two, at the appropriate junction vertices; this writes G as a parallel composition of two networks neither of which is a path (an arc may consist of a single factor). If only X_i = M = M_1 ∥ … ∥ M_j (j ≥ 2) is, then G = M ∥ Q, where Q is the path formed by the rest of the ring: a parallel composition of j + 1 ≥ 3 branches with respect to the terminals of M. This is one of the cases treated above (two non-paths; k ≥ 4; k = 3 with a non-path; or a theta graph). ∎

**Main case.** G = N_1 ∥ N_2, neither a path, terminals s, t. Then T(G) = (T_1 × F_2) ∪ (F_1 × T_2), call the two parts A and B. A *cross edge* joins (a, β) ∈ A and (α, b) ∈ B with a = α + e, β = b − f, where e (in N_1) and f (in N_2) are at the same terminal; this is a pivot exchange. Let C_i be a Hamiltonian cycle of 𝒯(N_i) (induction and §2), q_i = |C_i| ≥ 3, and P_i a Hamiltonian path of ℱ(N_i) from Lemma 2 (x = s), |P_i| ≥ 2. Then A contains C_1 × P_2 and B contains P_1 × C_2. Colour A and B by the sum of the positions, as in §3.

It suffices to find two cross edges w w' and z z' (w, z ∈ A) with w ≠ z, w' ≠ z', such that the colours of w, z differ if q_1 is even, and those of w', z' differ if q_2 is even: then Lemma 1 gives Hamiltonian paths w → z in A and z' → w' in B, and with the two cross edges they form a Hamiltonian cycle.

Let α be the s-isolated first element of P_1 and e an edge at s in N_1; a_0 = α + e. For every b ∈ T_2 there is a cross edge (a_0, b − f(b)) — (α, b), where f(b) is the first edge of the s–t path of b. Call this family I; its ends in B are all distinct, and their colours follow the colour of b in C_2. The forest b − f(b) is not the same for all b: otherwise every spanning tree of N_2 would be a fixed forest β_0 plus one edge at s, so all edges of N_2 outside β_0 would be at s and join the two components; two of them (there are two, as |T_2| ≥ 3) have different other ends, since N_2 is simple, and the path of β_0 between these ends lies on a cycle, so some spanning tree does not contain β_0. Symmetrically, with β the s-isolated first element of P_2 and f at s, family II consists of the cross edges (a, β) — (α(a), β + f), a ∈ T_1, α(a) = a minus the first edge of its s–t path.

* q_1, q_2 both even. A colour pattern (colour of the A-end, colour of the B-end) occurs for each cross edge. The A-colour is not constant (family II) and the B-colour is not constant (family I). A set of pairs in {0,1}² in which both coordinates take both values contains two pairs that differ in both coordinates. The corresponding two cross edges do.
* q_2 even, q_1 odd (the other case is symmetric). We need two cross edges of different B-colour with distinct ends in A. In family I there are b, b' of different colour with b − f(b) ≠ b' − f(b'): otherwise, since both colour classes of C_2 are non-empty, b − f(b) would be constant.
* q_1, q_2 odd. Take two elements of family I with different b − f(b). ∎

**Theta graphs.** Let the paths be p_1, p_2, p_3 with a ≤ b ≤ c edges, so c ≥ 2 and a + b ≥ 3. Number the edges of each path from s to t. A spanning tree misses one edge in each of two of the paths. Let B be the trees containing p_3: they are pairs (i, j) (missing edge i of p_1 and j of p_2), and B contains the grid P_a × P_b. Let A be the other trees: a spanning tree of the cycle p_1 ∪ p_2 (given by its missing edge, numbered in cyclic order C) together with p_3 minus its edge k. So A contains C × P_c, with |C| = a + b. A pivot exchange leads from (i, j) ∈ B to A in these ways. Put back one of the two missing edges and remove an end edge of p_3, where the two edges must meet: if i = 1, put back edge i of p_1 and remove the first edge of p_3 (they meet at s); likewise if j = 1 with edge j of p_2; if i = a or j = b, put back that edge and remove the last edge of p_3 (they meet at t).
We need a Hamiltonian path of the grid from g to h and cross moves g → u, h → v with u ≠ v ∈ A, of different colours if a + b is even; Lemma 1 (c ≥ 2) then closes the cycle.
If a and b are not both even, take g = (a, b), h = (1, 1); there is a Hamiltonian path of the grid between these two corners (snake along the lines of the side whose number of lines is odd). g has a cross move to the tree of A that misses edge a of p_1 and edge c of p_3. h has cross moves to the trees that miss edge 1 of p_3 and either edge 1 of p_2 (position a+b in C) or edge 1 of p_1 (position 1). If a + b is even, these two positions have different parity, so one of them gives a colour different from u.
If a and b are both even, take g = (a, 1), h = (1, 1); the snake along the lines i = const (a lines, an even number) goes from (1,1) to (a,1). Since j = 1, g has a cross move to the tree u that misses edge a of p_1 and edge 1 of p_3. The two choices for h have positions a + b and 1 in C, both different from a and of different parity, so v ≠ u can be chosen with the other colour. ∎

## 6. Checks by computer (not part of the proof)

`programs/construct.py` builds the list along §§2–5 (without the parallel-edge reduction) and checks: the number of trees against the matrix-tree theorem, no repetition, and that every consecutive pair, including last and first, is a pivot exchange. All simple series-parallel networks with at most 10 edges, up to the program's normalisation of network expressions, passed. `programs/random_test.py` ran the same checks for 952 random simple networks with at most 20 edges and at most 1500 trees; it is time-limited, so another run gives another sample. Across the small and random runs, the line tracer reported only the two failure lines as unexecuted in the five monitored functions. A line tracer does not measure branch coverage. Three damaged lists were rejected. `programs/prism.py` checks the explicit paths for m = 2 in Lemma 1 for 3 ≤ q ≤ 60.

As a separate observation, not proved here: for the simple networks with at most 10 edges and at most 30 spanning trees, the flip graph was always a single vertex, a cycle, Hamiltonian connected or Hamiltonian laceable (`programs/hcT.py`).

**The cyclic form for other graphs.** `programs/noncyc.py`, a heuristic search, found a Hamiltonian cycle of the flip graph in every case tried: the subdivisions of K4 with each edge of length at most 4 (4096), of K_{3,3} and of the prism with lengths at most 2 (512 each), and 222974 random 2-connected graphs with 5 to 9 vertices and at most 1500 spanning trees (repetitions and isomorphic copies are counted). The authors of [3] report cyclic pivot Gray codes for all 2-connected graphs on at most 6 vertices. These observations support the guess that every finite connected graph has a cyclic pivot Gray code; we have not proved it.

## 7. Prior work

Searched on 2026-12-26. The sources: [1], [3]; fan graphs [4], which also notes that every unicyclic graph has a cyclic pivot Gray code; complete graphs [5]; some directed graphs [6]; a thesis [7] on pivot Gray codes for spanning forests of every graph and for spanning trees of graphs with a universal vertex, in whose text the words series-parallel do not occur; and [2]. We did not see the cyclic form posed as a separate question in [1], [2] or [3]. In DataCite title and description searches and among the titles of the works citing [3] (Semantic Scholar; one of them was not opened) we found no statement of the cyclic form for series-parallel graphs.

## References

1. M. Bonamy, M. Hoffmann, C. Legrand-Duchesne, G. Rote, A Gray code for arborescences of tournaments, arXiv:2603.28614.
2. J. Chang, Pivot Gray codes for spanning trees, Zenodo, 2026. https://doi.org/10.5281/zenodo.25308006
3. N. Behrooznia, T. Mütze, Listing spanning trees of outerplanar graphs by pivot-exchanges, arXiv:2409.15793.
4. B. Cameron, A. Grubb, J. Sawada, Pivot Gray codes for the spanning trees of a graph ft. the fan, arXiv:2202.01746.
5. B. Liu, D. Wong, C.-T. Lam, S.-K. Im, Generating pivot Gray codes for spanning trees of complete graphs in constant amortized time, arXiv:2510.22662.
6. B. Liu, D. Wong, Generating pivot Gray codes for spanning arborescences of complete digraphs and split digraphs in constant amortized time, arXiv:2610.37783.
7. G. Badiambile, On a Gray code for spanning forests and a graph grabbing game, thesis, Université de Montréal, 2026. https://umontreal.scholaris.ca/handle/1866/46842
8. OpenAI Codex, referee report on a working note for this text, [ANS-1047](../../reviews/ANS-1047-codex-review-cyclicpivot-sp.md), 2026.
