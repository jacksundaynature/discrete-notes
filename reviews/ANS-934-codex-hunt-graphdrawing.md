# ANS-934 (excerpt for AMR-2026-162): two conjectures on transparent rectangle visibility graphs

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is an excerpt from a longer answer of OpenAI Codex, not a review: Sections 3 and 4, with the arguments and the program that are the source of [AMR-2026-162](../papers/transparent-rectangle-visibility-14-edges/paper.md). The list of other questions and the record of the searches are left out. The text of the excerpt is unchanged. SHA-256 of the complete report: `8060dc367c4509c72de82e92d40ceca067930726ecb53101d32ba36a114bd495`.

## 3. Conjecture 11 — the minimum is 15

### 3.1. Two interval graphs

**PROVED.** A finite simple graph \(G\) is a TRVG exactly when its edges can be partitioned into two spanning interval graphs.

Project each rectangle’s interior onto each axis. A vertical line witnesses intersection of the two \(x\)-intervals, and a horizontal line witnesses intersection of the two \(y\)-intervals. A pair overlapping on both axes would have intersecting rectangle interiors. Thus the two intersection graphs partition \(E(G)\).

Conversely, use an interval representation of each part as the coordinates of the rectangles. The following ordering criterion supplies representations with strictly separated nonintersecting intervals, so even boundary contacts can be avoided.

**Order criterion.** A graph \(H\) is an interval graph if and only if there is an order \(v_0,\ldots,v_{s-1}\) such that
\[
 i<j<k,\quad v_iv_k\in E(H)\quad\Longrightarrow\quad v_iv_j\in E(H).
\]
Necessity follows by sorting intervals by left endpoint. For sufficiency set
\[
 r_i=\max\bigl(\{i\}\cup\{j>i:v_iv_j\in E(H)\}\bigr),
 \qquad I_i=[3i,3r_i+1].
\]
For \(i<j\), the interiors overlap exactly when \(j\le r_i\), as required. Nonadjacent intervals have positive separation. Constructing the Cartesian products therefore proves the converse.

### 3.2. Reducing arbitrary orders to finitely many cases

**PROVED.** Disjoint unions can be placed in boxes with pairwise disjoint projections on both axes. It suffices to handle connected graphs.

A vertex isolated in one projection can be given arbitrarily many children. Choose pairwise separated small intervals strictly inside its interval on the isolated axis. On the other axis give the children mutually separated intervals beyond the entire current drawing. Each child now sees only its parent and has an isolated interval on the other axis. For a tree, begin with the root alone and iterate.

For a connected graph containing a cycle, repeatedly delete leaves. Its remaining core \(H\) is connected, has minimum degree at least two, and contains every original cycle. The deleted vertices form trees attached to core vertices. This also follows by reversing the deletion sequence, which adds a new vertex with exactly one earlier neighbor each time.

Mark the set \(S\) of core vertices with at least one child outside the core. Form \(H_S\) by adding **one** leaf at each marked vertex. Writing \(m=|E(H)|\), we have
\[
 |V(H)|\le m,\qquad |S|\le14-m.
\]

If \(H_S\) is representable, each added leaf meets its parent on one axis and is isolated on the other. Inside the open overlap with its parent, choose as many mutually separated subintervals as there are children at that parent. Replace the leaf by those children, using fresh mutually separated intervals beyond the drawing on the other axis. Shrinking the seeing interval cannot introduce an unwanted neighbor. The operation works simultaneously for different parents by choosing all fresh intervals on each axis mutually separated. Each child now has an isolated projection, so the tree construction finishes the drawing.

Consequently it suffices to test every connected simple core of minimum degree at least two and \(3\le m\le14\), with all subsets \(S\) of size at most \(14-m\).

### 3.3. Why the generation covers every core

**PROVED.** Start with all simple cycles of lengths 3 through 14. Use either of the following augmentations, subject to the 14-edge budget.

1. Join two existing vertices by a path with new internal vertices. Allow coincident ends for a cycle of length at least three. A one-edge path must add a missing edge.
2. From an existing vertex run a path of positive length to a new vertex and attach a new cycle of length at least three there. All other vertices of the path and cycle are new.

To prove completeness, take a core \(H\), start with any cycle in it, and maintain a connected subgraph \(J\) of minimum degree at least two. If some edge outside \(J\) has both ends in \(J\), add it. Otherwise, if \(J\ne H\), take an edge from \(J\) to the outside and continue a simple path, always choosing a neighbor other than the predecessor. Minimum degree ensures a choice. Stop at the first return to \(J\) or the first repetition of an outside vertex. The former gives operation 1 and the latter gives operation 2. Simplicity and the prohibition on immediate reversal ensure a cycle has length at least three. Each augmentation adds edges of \(H\), so this process ends at \(H\).

Retaining one representative per isomorphism class is sufficient because every choice of endpoints and every marking subset is tried on the representative.

### 3.4. Finite verification

**COMPUTED.** Each of the following tests found an edge partition and two valid orders. The middle column counts cores up to isomorphism. The last column counts all marking subsets on the retained representatives, including the empty set.

| Core edges | Cores | Marked cases |
|---:|---:|---:|
| 3 | 1 | 8 |
| 4 | 1 | 16 |
| 5 | 2 | 48 |
| 6 | 5 | 176 |
| 7 | 9 | 544 |
| 8 | 22 | 2,031 |
| 9 | 60 | 7,707 |
| 10 | 164 | 23,007 |
| 11 | 494 | 50,163 |
| 12 | 1,624 | 71,658 |
| 13 | 5,602 | 57,934 |
| 14 | 20,600 | 20,600 |
| **Total** | **28,584** | **233,892** |

The first implementation saved the two vertex orders and edge mask for each case. A separately written Python verifier reconstructed the interval intersections from the orders and compared both edge sets exactly. It also checked each core’s full marking set, the starting cycles, and **315,992** possible augmentations against the core list by explicit adjacency-preserving bijections. Its initial closure check included over-budget augmentations by one edge. I corrected the bound and reran the complete audit. The verifier rejected an invalid one-track \(C_4\) witness.

The recognition program rejected \(K_{3,5}\). A separate enumeration of all two-colorings found zero partitions into two forests for \(K_{3,5}\), and 216 for \(K_{3,4}\), counting the colors as distinct. The attachment construction passed exact rational-coordinate tests on all 3,047 unlabelled rooted trees of orders 1 through 11.

### 3.5. Reproduction code

The following self-contained C++17 program reproduces the table. It exits with status 1 if the negative control is accepted and 2 if a marked case fails. I compiled it with `clang++ -std=c++17 -O3 reproduce.cpp -o reproduce` and ran it to exit status 0.

The search in `orderOK` enforces the order criterion directly. If an earlier vertex still has a neighbor left, the next vertex must be its neighbor. Components can be concatenated. `solve` fixes one edge’s color by symmetry and tries balanced partitions first, followed by every remaining partition.

For deduplication, `canon` refines vertex colors by neighbor-color counts and individualizes a vertex in a tied class. The skipped branches are twins whose transposition preserves the colored graph. Each terminal key is an actual upper adjacency triangle in some vertex order. Thus equal keys can only merge isomorphic graphs. The proof of coverage would even tolerate retaining extra representatives.

```cpp
#include <algorithm>
#include <iostream>
#include <vector>
#include <set>
#include <string>
using namespace std;
using V = vector<int>;

int sizeOf(int s) { return __builtin_popcount(s); }
int low(int s) { return __builtin_ctz(s); }

void linkEdge(V& g, int a, int b) {
    g[a] |= 1 << b;
    g[b] |= 1 << a;
}

string canon(const V& g, V c) {
    int n = g.size();
    for (;;) {
        vector<pair<V,int>> rows;
        for (int i = 0; i < n; ++i) {
            V r(n+1);
            r[0] = c[i];
            for (int b = g[i]; b; b &= b-1)
                ++r[1+c[low(b)]];
            rows.push_back({r,i});
        }
        sort(rows.begin(), rows.end());
        int k = 0;
        V t(n);
        for (int i = 0; i < n; ++i) {
            if (i && rows[i].first != rows[i-1].first) ++k;
            t[rows[i].second] = k;
        }
        if (k == n-1) {
            string s;
            for (auto a : rows) for (auto b : rows)
                if (t[a.second] < t[b.second])
                    s += '0' + ((g[a.second] >> b.second) & 1);
            return s;
        }
        if (t != c) {
            c = t;
            continue;
        }
        V blocks(n);
        for (int i = 0; i < n; ++i) blocks[c[i]] |= 1 << i;
        int z = 0;
        for (int b : blocks)
            if (sizeOf(b) > 1 && (!z || sizeOf(b) < sizeOf(z)))
                z = b;
        string best;
        while (z) {
            int i = low(z);
            z &= z-1;
            for (int b = z; b; b &= b-1) {
                int j = low(b);
                if (!((g[i]^g[j]) & ~((1<<i)|(1<<j))))
                    z ^= 1 << j;
            }
            t = c;
            t[i] = k+1;
            string s = canon(g,t);
            if (best.empty() || s < best) best = s;
        }
        return best;
    }
}

bool orderOK(const V& g, int left, int used) {
    if (!left) return true;
    int can = left;
    for (int b = used; b; b &= b-1) {
        int a = g[low(b)] & left;
        if (a) can &= a;
    }
    for (int b = can; b; b &= b-1) {
        int x = b & -b;
        if (orderOK(g,left-x,used+x)) return true;
    }
    return false;
}

bool interval(const V& g) {
    int r = (1 << g.size()) - 1;
    while (r) {
        int u = r & -r;
        for (int todo = u; todo;) {
            int v = low(todo);
            todo &= todo-1;
            todo |= g[v] & ~u;
            u |= g[v];
        }
        if (!orderOK(g,u,0)) return false;
        r ^= u;
    }
    return true;
}

bool solve(const V& g) {
    vector<pair<int,int>> e;
    int n = g.size();
    for (int i = 0; i < n; ++i)
        for (int b = g[i] & ((1<<i)-1); b; b &= b-1)
            e.push_back({i,low(b)});
    int m = e.size();
    for (int pass = 0; pass < 2; ++pass)
        for (int x = 1; x < (1<<m); x += 2) {
            if ((abs(2*sizeOf(x)-m) > 1) != pass) continue;
            V a(n), b(n);
            for (int i = 0; i < m; ++i)
                linkEdge((x>>i)&1 ? a : b, e[i].first, e[i].second);
            if (interval(a) && interval(b)) return true;
        }
    return false;
}

int main() {
    V bad(8);
    for (int i = 0; i < 3; ++i)
        for (int j = 3; j < 8; ++j) linkEdge(bad,i,j);
    if (solve(bad)) return 1;

    vector<set<string>> seen(15);
    vector<vector<V>> L(15);
    auto put = [&](V g, int m) {
        if (seen[m].insert(canon(g,V(g.size()))).second)
            L[m].push_back(g);
    };
    for (int n = 3; n <= 14; ++n) {
        V g(n);
        for (int i = 0; i < n; ++i) linkEdge(g,i,(i+1)%n);
        put(g,n);
    }
    for (int m = 3; m <= 14; ++m) {
        int count = 0;
        for (auto& g : L[m]) {
            int n = g.size();
            for (int mask = 0; mask < (1<<n); ++mask)
                if (sizeOf(mask) <= 14-m) {
                    V h = g;
                    for (int b = mask; b; b &= b-1) {
                        h.push_back(0);
                        linkEdge(h,low(b),h.size()-1);
                    }
                    if (!solve(h)) return 2;
                    ++count;
                }
            for (int k = 1; k <= 14-m; ++k)
                for (int i = 0; i < n; ++i)
                    for (int j = i; j < max(n,n+k-3); ++j) {
                        if (j == i && k < 3) continue;
                        if (k == 1 && ((g[i]>>j)&1)) continue;
                        V h = g;
                        h.resize(n+k-1);
                        int u = i;
                        for (int v = n; v < h.size(); ++v) {
                            linkEdge(h,u,v);
                            u = v;
                        }
                        linkEdge(h,u,j);
                        put(h,m+k);
                    }
        }
        cout << m << " " << L[m].size() << " " << count << endl;
    }
}
```

For clarity, in the last loop \(k\) counts new edges. The new path runs from \(i\) through \(n,\ldots,n+k-2\). An old endpoint \(j\) closes an ear. An endpoint \(n\le j\le n+k-4\) closes a cycle of length at least three on a positive-length stem. Every tested graph has at most 14 vertices because the core has at most \(m\) vertices and at most \(14-m\) leaves are appended. All subsets and adjacency masks fit in the integer type used.

### 3.6. Sharpness

**PROVED.** A triangle-free interval graph is a forest. In a cycle choose an interval with smallest right endpoint among the cycle vertices. Its two neighbors on the cycle both extend up to that endpoint and begin strictly before it. They intersect each other, giving a triangle.

Thus any triangle-free TRVG on \(n\ge1\) vertices has at most \(2n-2\) edges, by applying the forest bound to each projection. In particular \(K_{3,5}\) has \(15>2\cdot8-2\) edges and is impossible. This is also the bipartite obstruction in the source’s [Theorem 2](https://arxiv.org/pdf/2506.14522v1#page=3).

The finite verification and the attachment reduction prove that every graph with at most 14 edges is representable. Together these prove Conjecture 11. No uniqueness assertion is needed.

## 4. Conjecture 12 — a counting proof

**PROVED.** If a TRVG \(G\) has \(n\ge1\) vertices, \(m\) edges and \(t\) triangles, then
\[
                         m\le 2n-2+t. \tag{1}
\]

In one projection, sort the intervals by nondecreasing right endpoint, breaking ties arbitrarily. Write \(d_i\) for the number of neighbors of interval \(i\) later in this order. These neighbors form a clique because they all contain points just to the left of the right endpoint of \(i\). Consequently the number of triangles in this projection is exactly \(\sum_i\binom{d_i}{2}\), counting each at its earliest vertex.

For a nonnegative integer \(d\),
\[
 d\le {\bf1}_{d>0}+\binom d2 .
\]
The last interval has \(d_i=0\). Summing gives at most \(n-1\) edges plus the number of triangles in the projection. The two projections partition edges, so their monochromatic triangles are disjoint subsets of the triangles of \(G\). Adding proves (1).

Now put \(n=2a+s\), with \(a\ge3\) and \(s\in\{5,6,7\}\). In \(D_n^a\) each vertex has degree \(s-1\), so
\[
 m=\frac{n(s-1)}2.
\]
A triple is a triangle exactly when all three successive clockwise gaps are at least \(a+1\). Subtract \(a+1\) from each gap. The three nonnegative remainders sum to \(s-a-3\). There are \(n\) choices of starting vertex and each triangle has three starts. Hence
\[
 t=
 \begin{cases}
 0,&s<a+3,\\[2mm]
 \displaystyle\frac n3\binom{s-a-1}{2},&s\ge a+3 .
 \end{cases}
\]

The whole range violates (1).

| \(s\) | Triangle count | Excess \(m-(2n-2+t)\) |
|---|---:|---:|
| 5, all \(a\ge3\) | \(0\) | \(2\) |
| 6, \(a=3\) | \(4\) | \(4\) |
| 6, \(a\ge4\) | \(0\) | \(n/2+2\) |
| 7, \(a=3\) | \(13\) | \(2\) |
| 7, \(a=4\) | \(5\) | \(12\) |
| 7, \(a\ge5\) | \(0\) | \(n+2\) |

This proves Conjecture 12. Combining it with [Theorem 6(iii)–(iv) of the source](https://arxiv.org/pdf/2506.14522v1#page=3) gives the exact criterion
\[
 \boxed{\quad a\ge3\quad\Longrightarrow\quad
 D_n^a\text{ is a TRVG}\ \Longleftrightarrow\ n\le2a+4.\quad}
\]

**COMPUTED.** I independently generated pairs and triples by cyclic distance for all \(3\le a\le100\) and \(2a+4\le n\le2a+7\). The edge and triangle counts agreed in all 392 cases. The strict obstruction fired for all 294 conjectured negatives and failed on all 98 boundary controls \(n=2a+4\), as required by the source’s positive construction. The proof of the infinite range uses no computation.
