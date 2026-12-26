# ANS-1001 — Acyclic cuts of tournaments with both sides of size at least two

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is the report in which the reduction of [AMR-2026-189](../papers/acyclic-cuts-fixed-bounds/paper.md) was found. In its proof of Lemma 1 a version with three triangles is proposed and then given up; only the version with two triangles is used. AMR-2026-189 leaves out the first group of constraints, so its tournaments are smaller, and it extends the result to all fixed bounds. The integer lists of the two small tournaments are the same. In ANS-1027 Codex withdrew the provisional inference in lines 147 to 153 of the original report (lines 149 to 155 of this copy), that one separator supplies both colour orders; AMR-2026-189 does not use it. The separate programs named in the report are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `5bf5d12ed150d69040a6c5aabecac3e8a9382df600fcf4f6db0109f6bd7c57a1`.

## PROVED — Main result

**The decision problem for \(k_1=k_2=2\) is NP-complete.** It remains NP-complete under condition \(H\), meaning that for every ordered pair of distinct vertices \(u,v\) there is a vertex \(w\) with \(u\to w\to v\).

The reduction below also gives a family of counterexamples to Algorithm A. On one explicit yes-instance with 2,601 vertices, every guess of two vertices per side fails, even when propagation derives every membership logically forced by the guess. This covers the restriction to alternating directed paths of length three.

The proof uses two small tournaments specified by integer lists. Section 7 gives a self-contained exhaustive verification of their finite properties. Section 8 reports separate tests of the full construction.

## 1. Two rules for acyclic cuts

Write the two sides as colors \(0,1\). Only arcs joining different colors count toward acyclicity. Call a cut **proper** if both colors occur at least twice.

For vertices \(x,y\) of the same color, the following two paths cannot both have their middle vertices of the other color:

\[
x\to u\to y,\qquad y\to v\to x.
\]

Indeed, together they form a directed crossing 4-cycle. In particular, once one such path has its middle vertex of the opposite color, **every middle vertex of a path in the reverse direction is forced to have the color of \(x,y\)**. Call this the two-path rule.

For a set \(X\) of vertices, the cut \(X\mid V\setminus X\) is acyclic exactly when the sets \(N^+(x)\setminus X\), \(x\in X\), are linearly ordered by inclusion. Two incomparable sets give the displayed cycle. Conversely, a shortest directed cycle in a bipartite tournament has length four, since a chord joining vertices three steps apart shortens any longer cycle in one of its two directions.

In particular, for \(n\ge4\), condition \(H\) is equivalent to the absence of an acyclic cut with a side of size exactly two. Empty and singleton sides always give acyclic cuts. The hard yes-instances in the request are therefore those satisfying \(H\) and admitting a proper acyclic cut.

## 2. The Boolean problem to be represented

Use the four-place relation

\[
R(a,b,c,d)\quad\Longleftrightarrow\quad
\neg(a=c\ne b=d).
\]

A directed 4-cycle on four vertices in the indicated cyclic order has acyclic crossing arcs exactly when \(R\) holds.

We use a list of **columns**, one for each Boolean symbol, including two distinguished columns \(A,B\). A constraint is an ordered quadruple of column names. Repetitions are allowed and use distinct occurrence vertices.

Given a 3-CNF formula, make two columns \(x,\bar x\) per variable and the two columns \(A,B\). For a literal \(l\), let \([l]\) denote its column. Add the following constraints.

1. For every column \(t\) other than \(A,B\), add \(R(t,A,t,B)\).
2. For every variable, add \(R(x,A,\bar x,A)\) and \(R(x,B,\bar x,B)\).
3. For every clause \(l_1\lor l_2\lor l_3\), add
   \[
   R([l_1],[\neg l_2],[l_3],B).
   \]

If \(A=B\), the first group forces every column to equal them. If \(A=0,B=1\), the second group forces \(x,\bar x\) to be opposite, and the third group excludes exactly the assignment in which all three literals are false. The first group then imposes no restriction.

We will realize \(A=0,B=1\) when a small frame splits, and prove that a monochromatic frame permits at most one exception in the whole tournament. The reduction starts from the standard NP-complete problem 3-SAT. [Trevisan, *Notes on Computational Complexity*, reduction from SAT to 3SAT](https://theory.stanford.edu/~trevisan/notes/complexitynotes01.pdf#page=14)

## 3. Construction of the tournament

A mask \(m\) denotes the set of indices of its 1-bits, starting at bit zero. In a tournament list, row \(i\) gives the out-neighbors of vertex \(i\).

### 3.1. The frame and the positions of the other vertices

Take the following tournament \(F\) on \(0,\ldots,12\):

```text
2794, 5500, 3001, 5616, 7841, 6080, 3732,
7426, 2641, 5258, 6405, 4650, 325
```

Its only proper acyclic cut up to interchange is even indices versus odd indices. Between different parities all arcs go forward in index order.

Insert an ordered sequence of **slots** between frame vertices 6 and 7. There will be ordinary vertices belonging to columns, and auxiliary vertices called **anchors**. An anchor has a prescribed color \(p\in\{0,1\}\) and a type \(h\in\{0,1,2\}\).

The out-neighbors in \(F\) of each ordinary vertex have mask \(D=8064\), namely \(\{7,\ldots,12\}\). The out-neighbors in \(F\) of an anchor of color \(p\) and type \(h\) have mask \(B_{p,h}\) from this table.

| \(p\) | \(h=0\) | \(h=1\) | \(h=2\) |
|---|---:|---:|---:|
| 0 | 2757 | 3008 | 3717 |
| 1 | 5538 | 5890 | 5896 |

Between every two consecutive slots insert a separator consisting of a triangle of color 0 followed by a triangle of color 1. Each triangle has types \(0,1,2\) with arcs \(0\to1\to2\to0\). After the last slot insert one more such separator, called the terminal separator. Denote its triangles by \(G_0,G_1\).

Some slots will also contain individual anchors. The following rules apply to all anchors.

- Between different anchor colors, arcs go forward in position order.
- Between anchors of the same color in different positions, arcs go backward. Within a separator triangle use the cyclic orientation just specified.
- Between an anchor and an ordinary vertex in different positions, arcs go forward, with the following exception. Every vertex of \(G_0\) beats the first vertex of column \(A\), and every vertex of \(G_1\) beats the first vertex of column \(B\).

The remaining within-slot rules are given below.

### 3.2. Slots and columns

Number the columns \(0,\ldots,d-1\), starting with \(A,B\). Each column \(i\) has a first vertex \(f_i\), a last vertex \(l_i\), one port \(p_t\) for each occurrence in a constraint, three vertices \(w_{t,0},w_{t,1},w_{t,2}\) for each such port, and seven vertices \(c_0,\ldots,c_6\). Subscripts \(t\) count occurrences within that column in list order, from left to right within a constraint. Column indices on \(p,w,c\) are suppressed.

Use the following slot order.

1. Put \(f_0,\ldots,f_{d-1}\) in separate slots in this order.
2. For each constraint, put its four ports in a single slot in argument order. Orient them as a directed cycle \(0\to1\to2\to3\to0\) with chords \(0\to2,\ 1\to3\). This rule also applies to repeated column names.
3. In increasing column order, then increasing \(t\), put \(w_{t,0},w_{t,1},w_{t,2}\) in three separate successive slots.
4. For each column in increasing order, put
   \[
   c_0,\ a,\ c_1,\ b
   \]
   in one slot, where \(a,b\) are individual anchors of colors \(0,1\), both of type 0. Use
   \[
   c_0\to a\to c_1\to b\to c_0,\qquad a\to b.
   \]
   The arc between \(c_0,c_1\) is specified by the tournament below. Then put \(c_2,\ldots,c_6\) in five separate successive slots.
5. Put \(l_{d-1},\ldots,l_0\) in separate slots in this **reverse** order.

Ordinary vertices of different columns in different slots have all arcs forward.

### 3.3. Arcs within a column

Use the following rules, with the constraint-slot orientation taking precedence for ports in the same slot.

- \(f_i\) loses to every other vertex in its column. \(l_i\) beats every other vertex in its column.
- The tournament on the \(c\)'s, in index order, is
  \[
  C=(70,108,16,37,11,85,28).
  \]
- Each port beats exactly \(c_3\) among the seven \(c\)'s. Each \(w_{t,j}\) beats exactly \(c_j\) among them.
- Ports in different slots are oriented forward. The three vertices of \(W_t=\{w_{t,0},w_{t,1},w_{t,2}\}\) beat \(p_t\) and lose to all other ports of the column.
- Each \(W_t\) is a directed triangle in cyclic index order. For \(t<u\), put
  \[
  w_{t,i}\to w_{u,j}\quad\Longleftrightarrow\quad
  j\not\equiv i+1\pmod3.
  \]

This specifies each arc. With \(d\) columns and \(q\) constraints there are \(8d+13q\) slots, \(9d+16q\) ordinary vertices, \(2d\) individual anchors, and six separator vertices per slot, including the terminal separator. Thus

\[
n=13+59d+94q.
\]

The tournament can be written in quadratic time in \(n\).

## 4. What the frame forces

The finite facts used here are verified by the short certificate in Section 7. Write \(M(m)\) for the set encoded by \(m\).

- \(F\) has precisely the proper cut stated in Section 3.1, up to interchange.
- The seven sets given by \(D\) and the six anchor masks are pairwise incomparable.
- For every such mask \(m\) and every \(i\in F\), the sets \(M(m)\setminus\{i\}\) and \(N_F^+(i)\) are incomparable.
- On the parity opposite \(p\), every \(B_{p,h}\) agrees with \(D\). On parity \(p\), it contains an index below 7 and misses an index at least 7.

**Lemma 1.** If the frame has its parity cut, with even vertices colored 0, every anchor has its prescribed color. Every column is monochromatic, and \(A=0,B=1\).

**Proof.** An anchor of prescribed color \(p\) beats an early frame vertex of parity \(p\) and loses to a late frame vertex of parity \(p\). If the anchor had the opposite color, these vertices and an intervening frame vertex of opposite parity would give a crossing directed 4-cycle. An intervening vertex exists because the two chosen indices have the same parity and are distinct.

Now let \(x,y\) be ordinary vertices in different slots, \(x\) earlier, with \(y\to x\). If their colors differed, a separator between them would give

\[
x\to u\to v\to y\to x
\]

by taking \(u\) of color opposite \(x\) and \(v\) of the color of \(x\). Between the two separator triangles every arc goes from color 0 to color 1. For the order \(1,0\) one needs a separate argument. In fact **the separator as specified above must supply both orders** for this inference.

This is repaired as follows. In every separator, including the terminal one, use **three** triangles in the order \(0,1,0\), with the same rules for arcs between triangles. Both orders are now available. The last triangle of the terminal separator is also subject to the same pinning rule as the first triangle of color 0. The arguments below use this corrected version, with the verification qualification in Section 8.

Since every other vertex in a column beats its first vertex, and all first vertices have their own slots, each column is monochromatic. For a first vertex \(f_i\) of \(A\) or \(B\), use an intervening separator and the backward arc from its designated terminal triangle. This forces its prescribed color. \(\square\)

**Correction to the construction size.** With the three triangles just specified the size is \(13+83d+133q\). There is also a way to use the original two triangles and keep the smaller size and the exact tested construction. It uses the following argument, which supersedes the separator change in Lemma 1.

**Lemma 1, definitive two-triangle proof.** Keep exactly the two triangles of Section 3, in order \(0,1\). The frame argument forcing the anchors is as above. For ordinary \(x,y\) with \(y\to x\), the separator between them rules out \(x=1,y=0\). If \(x=0,y=1\), use a color-1 anchor \(u\) in the separator immediately after \(x\)'s slot and a color-0 anchor \(v\) in the separator immediately before \(y\)'s slot. This works when there are at least two separators between the slots. For adjacent slots it requires a further argument.

For the application to a column, let \(x=f_i\). All vertices other than \(f_i,l_i\) in the column are between these two extremes and beat \(f_i\) and lose to \(l_i\). The slots of \(f_i,l_i\) have at least two separators between them. Hence \(f_i=l_i\) in color. For an intermediate vertex \(z\), both \(z\to f_i\) and \(l_i\to z\) are backward arcs across at least one separator. If \(z\) differs in color from the extremes, one of these two pairs has earlier color 1 and later color 0, which is impossible. Thus every column is monochromatic. The terminal pinning arcs span at least two separators, counting separators strictly before the terminal one, so they force the two constants. This proves Lemma 1 for the original construction. **All subsequent statements and counts use the original two triangles.**

## 5. Excluding a monochromatic frame

**Lemma 2.** If the restriction of an acyclic cut to \(F\) has at most one vertex of one color, then the entire tournament has at most one vertex of that color.

**Proof.** Call the majority color normal and the other color exceptional.

If \(i\) is the unique exception in \(F\), any outside exception would have incomparable out-neighborhoods with \(i\) on the normal frame vertices, by the third finite fact of Section 4. Thus assume all of \(F\) is normal.

All exceptions must have the same mask on \(F\), by pairwise incomparability. If that mask is an anchor mask, there can be at most one exception. Indeed, two anchors of the same mask occupy different positions and have the same prescribed color. Let \(x\) be the earlier and \(y\) the later. If the earlier is in a separator triangle, an in-neighbor \(z\) of \(x\) in that triangle gives \(y\to z\to x\). If the earlier is an individual anchor and the later belongs to a triangle, an out-neighbor \(z\) of \(y\) in its triangle gives the same path. In either case \(z\) has a different mask and is normal. There is also a forward path \(x\to u\to y\) via an intervening anchor of the other prescribed color whenever the two positions are separated by such an anchor.

For completeness, the case of two individual anchors of the same mask and the case of consecutive triangles of the same prescribed color require care. Two individual anchors from different slots have a full separator between them. A triangle of their own prescribed color there supplies the reverse path using a different type, and the other triangle supplies the forward path. For an individual anchor and a separator triangle, the forward path can fail if they are adjacent in the order of anchors of opposite color. In that case an ordinary vertex between them supplies it if present. A remaining possibility is a color-1 separator triangle immediately followed by an individual color-1 anchor, or an individual color-0 anchor immediately followed by the color-0 separator triangle. In the first case \(c_0\) lies between them and beats \(b\) only if \(c_0\to b\), whereas the specified arc is \(b\to c_0\). Use \(c_1\) instead, since \(c_1\to b\). In the second case \(a\to c_1\) supplies the path. For two triangles of the same color, a triangle of the other color lies between them. Terminal pinning does not affect these paths. This proves the anchor assertion.

It remains to consider ordinary exceptions. Now **all anchors are normal**. Two exceptions in distinct slots have a forward two-path through a separating anchor. Consequently, for such exceptions \(x\) earlier than \(y\),

\[
y\to z\to x\quad\Longrightarrow\quad z\text{ is exceptional}. \tag{1}
\]

We prove that two ordinary exceptions are impossible.

### 5.1. Two exceptions in one column

If \(c_0,c_1\) are both exceptional, their slot already contains the forbidden crossing cycle through \(a,b\). For any other pair \(c_i,c_j\), \(i<j\), the slots differ. Rule (1) adds every vertex of \(M(C_j)\setminus M(C_i)\) to the exception set. From each of the 21 initial pairs the closure contains all seven vertices, as certified in Section 7. Thus even two exceptional \(c\)'s are impossible.

Call the ports and the \(w\)'s the intermediate vertices. Each intermediate vertex \(x\) beats exactly one \(c_{r(x)}\), with \(r(p_t)=3\) and \(r(w_{t,j})=j\).

- If \(x\) and \(c_i\) are exceptional, choose an out-neighbor \(c_j\) of \(c_i\) with \(j\ne r(x)\). Such a neighbor exists by the certificate. Then \(c_i\to c_j\to x\) forces a second exceptional \(c\).
- If two intermediate exceptions \(x,y\) in different slots, in that order, have different \(r\)'s, then \(y\to c_{r(y)}\to x\) forces an exceptional \(c\).
- For two ports \(p_t,p_u\) in different slots, \(p_u\to w_{t,0}\to p_t\) forces an exceptional \(w\) with a different \(r\) from the port.
- For two \(w\)'s of the same index \(j\) in triples \(t<u\), use
  \[
  w_{u,j}\to w_{t,j-1}\to w_{t,j}
  \]
  with indices modulo three. This again forces an intermediate vertex with a different \(r\).
- If the two ports are in the same constraint slot, there are paths in both directions through their respective private triples, namely \(p_u\to w_{t,0}\to p_t\) and \(p_t\to w_{u,0}\to p_u\). At least one of these middle vertices must be exceptional. It and a port are in different slots and have different \(r\)'s.

Finally consider the extremes. For an exceptional first vertex and an exceptional intermediate vertex \(y\), use \(y\to c_{r(y)}\to f_i\). For an exceptional last vertex and an exceptional intermediate vertex \(x\), use \(l_i\to c_j\to x\) with \(j\ne r(x)\). For a first or last vertex paired with \(c_i\), use respectively an out-neighbor or an in-neighbor of \(c_i\) in \(C\). For \(f_i,l_i\) together, every \(c\) lies on a reverse path. In each case (1) gives a previously excluded pair.

Thus each column has at most one exception.

### 5.2. Exceptions in different columns

Let \(x\) in column \(i\) precede \(y\) in column \(j\ne i\), in different slots. If \(l_i\) is after \(y\), then \(y\to l_i\to x\) forces a second exception in column \(i\). Otherwise \(y\) must be a last vertex, and the reverse order of the last vertices implies \(f_j\) precedes \(x\). Then \(y\to f_j\to x\) forces a second exception in column \(j\).

If the two exceptions share a slot they must be ports. There are paths \(y\to l_i\to x\) and \(x\to l_j\to y\). At least one last vertex must be exceptional, again impossible. This proves Lemma 2. \(\square\)

## 6. Completing the reduction

Suppose there is a proper acyclic cut. Lemma 2 and the frame certificate force the parity cut on \(F\), up to interchange. Name the even side 0. Lemma 1 fixes all anchors and both constants and makes each column monochromatic. Each constraint slot forbids precisely the alternating coloring of its directed 4-cycle. Section 2 therefore recovers a satisfying assignment.

Conversely, take a satisfying assignment, color the frame by parity, give anchors their prescribed colors, and color whole columns according to Section 2. Put the slots and separators in construction order between 6 and 7. All crossing arcs between positions go forward. The backward arcs inside a column, between anchors of one color, and at the terminal pins have equal-colored endpoints. The frame masks ensure the required directions to every opposite-colored frame vertex.

Each separator triangle is monochromatic. Within a constraint slot the only possible directed crossing cycle uses all four vertices and is excluded by \(R\). In a slot \(c_0,a,c_1,b\), the two \(c\)'s have the same color and \(a,b\) have opposite colors, so one side of this slot has size one. Topologically ordering each slot now gives a topological order of the whole crossing digraph. The frame alone provides at least six vertices per side.

The construction is polynomial, and membership in NP follows by testing the proposed side sizes and topologically sorting the crossing arcs. This proves NP-completeness. In fact all constructed instances satisfy \(H\). A two-vertex side would contradict Lemma 2 or the parity cut on the frame.

### Consequence for Algorithm A

Take five Boolean variables and no input clauses, retaining the constraints of groups 1 and 2. The tournament has 12 columns, 20 constraints and 2,601 vertices. Its proper acyclic cuts, with the frame orientation fixed, correspond to the \(2^5\) independent choices of which column in each complementary pair receives color 1.

Suppose a four-vertex guess succeeded. Its final cut is proper, so it has this form. At least one complementary pair of columns contains no guessed vertex. Flipping that pair in the final cut gives another valid cut agreeing with all guesses. Sound propagation therefore cannot have forced **any** vertex of that pair. Completing all free vertices with one color makes both columns of the pair equal, a contradiction.

This proves a false negative for A and its directed-path restriction. The same argument defeats any fixed number \(b\) of guessed vertices followed by sound forcing and a uniform completion, by taking \(b+1\) independent pairs and requiring that the returned cut be proper.

## 7. PROVED — Reproducible finite certificate

The following Python code checks the constant-size assertions used in the proof. It uses inclusion of sets for the frame and closes all pairs for \(C\). For the frame, 2730 and 5461 are complementary masks for the odd and even vertices.

```python
from itertools import combinations

F = [2794,5500,3001,5616,7841,6080,3732,7426,2641,5258,6405,4650,325]
C = [70,108,16,37,11,85,28]
D = 8064
B = [[2757,3008,3717],[5538,5890,5896]]

def row(m):
    return {j for j in range(13) if m & (1 << j)}

def tournament(M):
    assert all(0 <= m < 2**len(M) and i not in row(m)
               for i,m in enumerate(M))
    assert all((i in row(M[j])) != (j in row(M[i]))
               for i,j in combinations(range(len(M)),2))

tournament(F)
tournament(C)
V = set(range(13))
assert all(j in row(F[i]) for i,j in combinations(V,2) if (i+j)%2)

def allowed(X):
    rows = [row(F[i])-X for i in X]
    return all(x <= y or y <= x for x,y in combinations(rows,2))

assert [s for s in range(8192)
        if 2 <= len(row(s)) <= 11 and allowed(row(s))] == [2730,5461]

def incomparable(x,y):
    return bool(x-y and y-x)

L = [D]+B[0]+B[1]
assert all(incomparable(row(x),row(y)) for x,y in combinations(L,2))
assert all(incomparable(row(x)-{i},row(y))
           for x in L for i,y in enumerate(F))
assert row(D) == set(range(7,13))
for p in (0,1):
    I = {i for i in V if i%2 == p}
    for x in B[p]:
        assert row(x)-I == row(D)-I
        assert incomparable(row(x)&I,row(D)&I)

for i,j in combinations(range(7),2):
    X = {i,j}
    while True:
        Z = X.union(*(row(C[b])-row(C[a])
                      for a,b in combinations(sorted(X),2)))
        if X == Z:
            break
        X = Z
    assert len(X) == 7

assert all(row(m)-{i} for m in C for i in range(4))
print("certificate passed")
```

## 8. COMPUTED — Checks and controls

The programs are `certificate.py`, `verify.py`, `checkpairs.py`, and `paircheck.py` in the working folder. The construction tested uses the **two-triangle separators** of Section 3 and the definitive proof of Lemma 1.

- `certificate.py` printed `certificate passed`. It checks all 8,192 frame masks, all 21 starting pairs in \(C\), and the profile conditions.
- `verify.py` compared direct source deletion in the crossing digraph with incremental enumeration by the two-path test. Up to color interchange, including the empty-side cut and singleton cuts, the counts were 15 for \(F\), 14 for \(C\), 8 for the cyclic square-residue tournament of order 7, and 8 for a transitive tournament of order 4. The last two controls respectively admit zero and three proper cuts.
- An earlier version with identical profiles inside a seven-vertex auxiliary block failed full enumeration. The whole block could be put on the exceptional side. The three distinct profiles per triangle in Section 3 address this failure.
- With both terminal pinning rules removed, the 131-vertex control had 136 acyclic cuts up to interchange, including four proper cuts. With the pins it had one proper cut.

The following counts are up to color interchange. “Full” means enumeration of all cuts with pruning as soon as an induced crossing 4-cycle appeared. For every row I also tested \(H\), tournament validity, and all \(2^{d-2}\) column assignments with constants fixed by direct topological sorting, comparing with the Boolean constraints.

| Input | Vertices | Valid column assignments | Full enumeration of proper cuts |
|---|---:|---:|---:|
| No variables, no clauses | 131 | 1 | 1 |
| \(x\lor x\lor x\) | 719 | 1 | 1 |
| Both opposite unit clauses written with triples | 813 | 0 | 0 |
| All eight sign patterns on three variables | 2,365 | 0 | — |
| The same list with the last clause removed | 2,271 | 1 | — |
| Five free variables | 2,601 | 32 | — |

`checkpairs.py` started with the frame and anchors normal and every possible pair of ordinary vertices exceptional. Two-path propagation reached a contradiction for all 1,225 pairs on a 319-vertex instance with repeated columns and all 3,486 pairs on a 531-vertex instance with mixed constraints.

For the 2,601-vertex example, `paircheck.py` checked all 160 combinations of a satisfying assignment and a free complementary pair. Each flip gave another solution. Both constant replacements failed in all 160 cases, for 320 failed completions. The universal statement about guesses follows from the flip argument in Section 6.

I also checked the two supplied 13-vertex examples independently. Both satisfy \(H\) and have the indicated fully alternating order. The vertices at zero-based indices 7 and 5 respectively escape forcing from their predecessors alone. Propagation from the first four vertices reaches all 13 in both examples.

The reported random counts describe sampled instances. The definition in the search program excludes a side of size exactly two and requires a solution with both sides of size at least three. I did not rerun the original sampling campaigns.

## 9. CONJECTURE — Scope

The NP-completeness conclusion and the counterexample to Algorithm A use the general tournament problem. The construction contains monochromatic groups in its intended crossing order. The complexity under the additional promise of a fully alternating crossing topological order remains unresolved here.
