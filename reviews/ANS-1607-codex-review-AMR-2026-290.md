# Referee report on *Nonexistence of 18.9 and 22.11 quadridoku tilings*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-290](../papers/quadridoku-tilings/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed both exclusions and independently reproduced all eight rows of the enumeration. The reviewer read the manuscript before completing the hand derivation and wrote the separate enumeration before reading the supplied programs. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `f5a2ae3820fbc708490d74cd3c1ae28341745c8ea1d627125227e538a4df7939`.

CORRECT

**PROVED — CORRECT.** Neither a hole-free 18.9 nor a hole-free 22.11 quadridoku tiling exists. The argument also works without the single-tile removal condition. The signed crossing rule and the case analysis in `paper.md` lines 19–106 suffice for a hand proof.

**COMPUTED — CORRECT.** I independently reproduced all eight rows of `paper.md` lines 116–125. The two enumerations agreed on every marked matching and every normalized assignment for connected matchings. For nine runs, all eight regular matchings are connected and none admits directions. For eleven runs, 62 of 79 are connected and none of those 62 admits directions.

**OPEN — Outside the result.** The proof answers the first part of Ridout’s question 3. It leaves the general existence question in the second part unresolved. The argument uses the absence of holes.

All line references below are one-based and refer to the reviewed release.

## 1. Source, definitions and scope

**PROVED — CORRECT, `paper.md` lines 1–15, 133 and 137–138.** The source asks precisely about adapting a proof for 12.8 to exclude 18.9 and 22.11. The quotation on line 11 gives the first sentence of question 3. The second sentence asks about the entire conjecture. Both pairs occur in Conjecture 7.1(i), and Ridout identifies them as the two exclusions still requiring proof after his discussion of the four smaller exceptions. His §6.3 uses the run graph for 12.8. Retaining endpoint order and directed edges is a valid refinement of that approach. [Ridout, §10, printed p. 49](https://arxiv.org/pdf/2511.12680#page=50) · [§§6.3–7, printed pp. 30–32](https://arxiv.org/pdf/2511.12680#page=31)

Ridout specifies edge connectivity before deletion, permits vertex connectivity after deletion, counts runs of at least two tiles, and requires equal run length in the generalization. The restriction to hole-free tilings appears on printed p. 2 and is reinforced by the extra hole parameter in §9. The source’s size threshold is immaterial for both pairs. [Ridout, printed pp. 2–6](https://arxiv.org/pdf/2511.12680#page=3) · [§9, printed p. 42](https://arxiv.org/pdf/2511.12680#page=43)

The incidence lower bound is \(2\rho\). Equation (8.5) gives \(4\rho-\lfloor\rho^2/3\rfloor\), hence \(36-27=9\) and \(44-40=4\). Both pairs satisfy both bounds. [Ridout, §8.2, printed p. 38](https://arxiv.org/pdf/2511.12680#page=39)

The title and theorem have the source’s scope under line 15. There is no separate abstract with a stronger claim. The secondary citation’s title and author agree with the bibliographic record. [Blackburn, *Tredoku Patterns*](https://arxiv.org/abs/2407.10752)

## 2. From tiles to signed chords

**PROVED — CORRECT, lines 19–23.** Each tile has two opposite-side pairs, each supporting at most one maximal run through it. The \(4n\) incidences exhaust the \(2(2n)\) available pairs. Thus every midpoint segment belongs to a run of four tiles.

Order the tiles along a rooted spanning tree of their edge-adjacency graph, parents first. Each added outline is a cycle sharing an entire edge with the preceding graph. After deletion of any vertex the two pieces remain connected and still share at least one vertex. Induction gives a plane graph without a cut vertex. Its outer facial walk is a simple cycle by the facial-cycle property of 2-connected plane graphs. Every point inside that cycle missing from the closed tile union would lie in a bounded component of its complement. The no-hole assumption therefore makes the union a closed polygonal disk. This also deals with possible vertex contacts away from shared sides.

A run traverses successive parallel sides. In a chosen travel direction the projection on the inward normal at its first edge increases by the positive altitude of a lozenge on each step. Thus the midpoint path cannot return, self-intersect or close. Maximality puts both ends on boundary edges. Shared edges propagate the three unoriented edge directions. The two boundary edges of each run have opposite directed labels because the path enters at one and exits at the other.

**PROVED — CORRECT, lines 25–33.** Let \(u,v\) be the first two directed boundary edges in the order \(X,Y,X,Y\). The entering-edge direction persists along each path because the opposite side reverses the tile orientation and passage to the adjacent tile reverses it again. At a common tile the forward vectors of \(X,Y\) are respectively parallel to \(v,u\). Their signs are fixed by pointing left of their own entering edges. They are \((v,-u)\) for \(\det(u,v)>0\) and \((-v,u)\) for \(\det(u,v)<0\). In both cases the crossing determinant is \(\det(u,v)\).

Two different paths can intersect only transversely at a tile centre. At an interior edge midpoint there is just one continuing path. Each crossing of the oriented arc \(X\) switches sides, so successive crossings along \(Y\) would have opposite signs. The determinant calculation rules this out. Separation of the disk gives precisely one crossing for alternating ends and zero otherwise. In the stated counterclockwise order \(Y\) starts on the right of \(X\) and finishes on its left. Thus the determinant is positive and the label difference is \(1\) or \(2\) modulo six.

Consequently every chord has four distinct neighbours, and a four-clique would need four distinct residues modulo three. On either side of a chord the number of open-arc endpoints is \(4+2t\), where \(t\) counts wholly enclosed chords. The shorter distance is odd, at least five and at most \(n\). This gives exactly the length candidates on line 33.

## 3. Length 7

**PROVED — CORRECT, lines 37–45.** With ends \(0,7\), six interior positions contain four crossing ends and one complete pair. Only \(1,6\) can be that pair. The four intervening ports cross both fixed chords. For a port with mark \(i\), its other two crossings are divided between ports and exterior chords. This proves \(q_i=2-\deg_{\rm ports}(i)\) and \(\sum q_i=8-2e\).

Normalizing to \(3\) at position 0 gives port starts \(4,5\) and marks \(1,2\) as direction labels. For an exterior opening \(b\) covering a mark of label \(a\), the crossing rule gives \(b=a-1\) or \(a-2\) modulo six. Hence \(b\in\{-1,0,1\}\), with only \(0\) possible for both mark labels together. In these representatives a crossing between nonempty spans forces strictly increasing opening labels. Reversing the circle from position 7 and replacing \(d\) by \(3-d\) restores the normalization and preserves the rule.

**PROVED — CORRECT, lines 47–49.** Suppose all spans are nonempty and one covers just mark 1. A crossing neighbour needs an endpoint inside that chord, so it covers mark 1 or 2. The remaining capacities at those marks are at most one and two. Three distinct neighbours force equality and disjoint use of those capacities. In particular, the second chord covering 1 also stops at 1. Both singletons need all three neighbours, so they cross each other and both chords covering 2. The latter open after the first two because they omit 1 and cross both singletons.

The two successive strict increases force the first two labels to be \(-1,0\) and both later labels to be \(1\). The later chords cannot cross each other. If either stops at 2, a third neighbour must be a further chord opening after mark 2, since marks 1 and 2 are saturated. Its opening would have to exceed \(1\). Thus both later chords cover 3 and have exactly two exterior neighbours already, forcing size two. A fifth chord could cover only 4 and could meet at most the two chords ending after 3. It needs three neighbours. For three exterior chords the initial demand for three neighbours already fails. Reversal excludes the other extreme.

**PROVED — CORRECT, lines 51–56.** With three exterior chords every span has size at least two, giving \(6\le8-2e\).

- For \(e=0\), each extreme has coverage two. The two sets of two covering chords overlap, and a chord in the overlap covers all four marks. It has no exterior crossing, so each remaining chord has at most one exterior crossing and needs at least three marks. This requires at least ten incidences.
- For \(e=1\), all spans have size two and every mark is covered. Hence \(12\) and \(34\) occur. Adding \(23\) gives coverage \((1,2,2,1)\), requiring the sole port crossing to join the extremes. Any intervening port disjoint from both reverses order with each, forcing the extremes themselves to reverse order, a contradiction. If an outer pair is duplicated, the two ports of the unduplicated pair have degree one each among ports and must cross each other. Their labels differ, forcing their covering chord to open with \(0\). All three exterior chords cross pairwise, so their labels in order are \(-1,0,1\). The unduplicated pair must open first or last because its span is disjoint from the duplicate spans. This excludes \(0\).

With five exterior chords the degree sum is \(12+2e\le15\), hence \(e\le1\). For \(e=0\), the two chords covering 1 also cover 2, and the two covering 4 also cover 3. These exhaust all capacities with at most four chords. For \(e=1\), five nonempty spans of total size six have just one size-two span and four singletons. Both extremes need coverage and neither permits a singleton. A single size-two span cannot cover both.

**PROVED — CORRECT, lines 58–72.** An empty chord needs four exterior neighbours, forcing five exterior chords. Every other exterior chord has an endpoint inside it. Every further empty chord therefore lies in the same gap and crosses all the others. Three empty chords together with any fourth exterior chord give a forbidden four-clique. At least three nonempty chords remain. At most two can extend to a given side of the gap because all on that side cover its adjacent mark. Thus there are extensions on both sides, including when testing whether an end gap is possible.

An empty opening follows every entering opening and precedes every leaving opening. Its possible labels are the intersection of \(\{0,1,2,3\}\) and \(\{3,4,5,0\}\) modulo six. Two such labels cannot differ by 1 or 2, so only one empty chord exists. There are two chords on each side. For empty label \(0\) the entering and leaving labels are respectively \(-1,1\), and for \(3\) they are \(1,-1\).

Each adjacent mark has coverage two and hence no port neighbour. A pair of marks separated by the gap either includes such a mark or has one between them. In the latter case reversal of order with that intermediate port forces reversal for the pair too. An uncovered mark would need two neighbours on its side, where at most three marks occur and the adjacent one is unavailable. Thus all marks are covered. The common opening label on each side forces a common mark label there, precluding crossings within that side. Hence \(e=0\).

Every mark now has coverage two. Both chords on each side cover its entire set of marks and cannot cross each other. If one side has \(s\) marks, counting crossings between the sides gives \(2(3-s)=2(3-(4-s))\), so \(s=2\). Each chord needs exactly one opposite neighbour. In the gap each entering chord crosses exactly the leaving chords whose openings precede its closing. The two sets are nested and cannot be disjoint singletons. This finishes the empty case.

## 4. Lengths 9 and 11

**PROVED — CORRECT, lines 76–84.** The two internal chords among positions 1 through 8 have separation five after excluding seven. Two distinct starts from \(1,2,3\) give crossing chords. Counting the open intervals containing the remaining positions gives, in order, \(2220,1221,0222\). The four ports have \(16-4-6-2e=6-2e\) incidences available for exterior crossings.

For nine runs each of two exterior chords needs at least three marks. For eleven runs four exterior chords require \((16-6+2e)/2=5+e\) crossings among themselves, at most five by exclusion of a four-clique. Both force \(e=0\). Reversing port order leaves capacity one at each middle mark in all three rows. Two size-three spans both use both middle marks. With four exterior chords the graph is \(K_4\) minus one edge, hence the span sizes are \(1,1,2,2\). The two pairs must be \(12,34\) to avoid reusing a middle mark. The singletons are extreme, and neither can cross the chord covering the opposite pair. This contradicts their required exterior degree three.

**PROVED — CORRECT, lines 86–94.** On each side of a diameter the three complete chords must have separation five. Their starts are distinct in \(1,\ldots,5\), so they cross pairwise. If their spread is at most three, the position after the last start precedes the earliest closing and lies inside all three. Its port completes a four-clique. Thus the starts are \(1,t,5\), with \(t=2,3,4\). Directly deleting the starts and their translates by five gives the three rows on lines 90–92.

Each side uses six port incidences, and the diameter uses four. This exhausts all sixteen, forcing reverse matching. Writing the rows as \(2211,1221,1122\), their required partners are obtained by reversing and subtracting each entry from three. The results are \(2211,2112,1122\). Only the first and last are available. Reflection exchanges those two cases. With the first row on both sides the matching is \((3,20),(4,19),(8,15),(9,14)\). The pair \((4,19)\) has shorter distance \(22-15=7\), already excluded.

## 5. The direction cycle

**PROVED — CORRECT, lines 98–108.** The length-five perfect matching satisfies \(s_i+s_{i-5}=1\). The step five generates the cyclic group of order 18 or 22 and flips parity, so exactly one parity consists of starts. After rotation the starts are \(2j\). The next two starts fall inside the forward interval of length five and their ends fall outside it. Thus each increment and the sum of two consecutive increments must belong to \(\{1,2\}\) modulo six. The possible integer sums are \(2,3,4\), forcing both summands to be 1. Closure requires \(n=0\bmod6\), impossible in both cases.

For the nine-run control an explicit matching is
\[
(0,5),(2,7),(4,9),(6,11),(8,13),(10,15),(12,17),(14,1),(16,3).
\]
In this order its colours are \(0,1,2,0,1,2,0,1,2\). Each index meets precisely those at offsets \(\pm1,\pm2\) modulo nine, verifying the stated distinction between ordinary colouring and directed feasibility.

## 6. Enumeration and controls

**PROVED — CORRECT, `paper.md` lines 112–127 and `programs/diagrams.py` lines 4–49.** An enclosed pair on the shorter arc of a shortest chord would have smaller distance. The arc therefore contains exactly the \(k\) crossing ends. Rotation gives the fixed pair and a common direction shift fixes label 0. Each open arc has \(k+2t\) ends, giving opposite endpoint parity for even \(k\) and equal parity for odd \(k\). The even case takes each available even position once as a domain point. The odd case takes the first unused position and tries each available same-parity partner. Neither duplicates a matching. Every further crossing of a placed chord consumes a free point on each side, proving the pruning bound. With no points left it forces degree exactly \(k\).

**PROVED — CORRECT, `programs/diagrams.py` lines 52–112 and `programs/check.py` lines 43–60.** A tile path connects the incident runs because every shared side supplies a common run and each tile joins its two runs. On a connected graph the tree traversal reaches every chord. For a later child opening the residue difference \(1,2\) gives the unique permitted increment. For an earlier child opening subtracting three gives \(-2,-1\), as required. The all-endpoint test checks every constraint, including those off the tree. Each assignment recovers its colouring by reduction modulo three, which proves uniqueness of generation. The independent degree check in `check.py` covers the optional degree argument omitted during lifting.

**COMPUTED — CORRECT, `paper.md` lines 116–125, `programs/check.py` lines 63–73 and `output/counts.txt` lines 4–13.** My program `audit.py` sweeps the endpoints in order. After fixing \((0,k+1)\), the \(k\) intervening openings each owe \(k-1\) crossings. At every subsequent position it opens a new chord if one remains available, or closes any active chord whose residual degree equals the number of later active openings. Closing decrements exactly those later openings. Earlier active openings enclose the closing chord and contribute no crossing with it. The algorithm discards negative debts and debts exceeding the number of other active plus unopened chords. Every matching has a unique such event sequence, and each crossing is counted at its first closing. I then tested six possible opening directions directly by constraint propagation with the first fixed to zero.

| Run length | Runs | Regular | Connected | Admitting labels | Assignments |
|---:|---:|---:|---:|---:|---:|
| 3 | 4 | 1 | 1 | 0 | 0 |
| 3 | 8 | 8 | 4 | 0 | 0 |
| 4 | 6 | 1 | 1 | 1 | 1 |
| 4 | 7 | 4 | 4 | 3 | 3 |
| 4 | 8 | 2 | 2 | 1 | 30 |
| 4 | 9 | 8 | 8 | 0 | 0 |
| 4 | 10 | 17 | 12 | 1 | 15 |
| 4 | 11 | 79 | 62 | 0 | 0 |

The released `check.py` lines 70–72 compare three of the four numerical columns with embedded constants. The saved-output comparison covers all four. I separately compared the complete matching lists and the sets of normalized endpoint tuples for every connected matching. All agreed. The six manifest digests matched, and running `programs/check.py` with bytecode writing disabled reproduced `output/counts.txt` byte for byte.

**COMPUTED — CORRECT, additional checks on lines 37–94.** In `marked.py` I rotated every matching from the sweep to each possible origin and deduplicated the resulting tuples of pairs. With the pair \((0,7)\) fixed, the following counts include all regular diagrams, including disconnected ones. The final column imposes the signed rule on the chosen chord, ports and exterior chords, ignoring the inner chord \((1,6)\).

| Runs | Span case | Regular | Without a four-clique | Locally feasible |
|---:|---|---:|---:|---:|
| 9 | All nonempty | 2 | 2 | 0 |
| 9 | Some empty | 0 | 0 | 0 |
| 11 | All nonempty | 2 | 2 | 0 |
| 11 | Some empty | 15 | 3 | 0 |

After excluding length seven, there were two regular diagrams with \((0,9)\) for eleven runs. Both contained a four-clique. There were none with \((0,9)\) for nine runs or \((0,11)\) for eleven runs after that exclusion.

**PROVED and COMPUTED — CORRECT, `paper.md` lines 129–133 and `programs/check.py` lines 10–40.** In the order \(A,P,A,E,P,E\), the two opening increments from \(A\) through \(P\) to \(E\) range independently over \(1,2\). Their sums give \(\{2,3,4\}\) for root 0 and \(\{5,0,1\}\) for root 3. Direct enumeration gave both sets.

The side-two hexagon splits into three \(120^\circ\) sectors, each a lozenge subdivided into four unit lozenges. The two unit edges on each of the three seams give six distinct runs, each extending two tiles in each direction. They exhaust the 24 incidence slots. Deleting a tile leaves its block connected and at least one edge of every seam intact. The independent six-run output was
\[
\begin{aligned}
M&=((0,5),(1,8),(2,7),(3,10),(4,9),(6,11)),\\
D&=(0,1,1,2,2,3,3,4,4,5,5,0).
\end{aligned}
\]
The three negative controls respectively make crossing chords \((0,5),(1,8)\) parallel, demand degree three from degree-four chords, and change the label at 11 from 0 to 1 while its mate at 6 retains 3. Each violates the indicated condition.

## What failed

**COMPUTED.** Two preliminary versions of my sweep returned zero even for the hexagon. I had charged crossings to earlier active openings and then bounded the residual degree using only later openings. An earlier active chord can still close first and cross the chord under consideration. I corrected both rules before obtaining the reported counts. The final comparison checked individual matchings and assignments.

The environment rejected the requested priority adjustment with `setpriority: Operation not permitted`. The small Python enumeration continued. I used one computation at a time. I found no mathematical gap or counterexample in the release.

## What I did not check

I read the full manuscript before completing my own derivation of every case, so the hand review did not fully follow the requested independence order. I wrote the independent sweep and direct six-direction solver before reading the released programs.

I did not run the release wrapper in place because `run_checks.sh` lines 9–10 create a temporary file in the read-only release. I checked the digests and compared the program output in memory. I did not measure peak memory, test every supported Python or shell version, or formally verify the programs.

I did not audit the search history on line 140, the other parts of Conjecture 7.1, tilings with holes, or geometric realizability of every surviving assignment in the control rows.
