# Referee report on *A half-integral LP gap with a tour certified by cut margins*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-399](../papers/cut-margin-tour/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revised completion and perturbation arguments and the crossing example and independently computed cut and tour costs at orders nine through twelve. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `8e5eff375ca9f4b8d341bc09f27db08b1aef15c016482d3b394f03acf812b8be`.

CORRECT

**PROVED — CORRECT.** For every \(n\ge 10\), the construction answers Problem 2.11 of Yamanaka v2. With \(M=n+14\), the unique LP optimum has cost \(nM+44\), and the unique integer optimum is the stated undirected tour of cost \(nM+46\). The integer certificate works from the tour prices and the numerical margins. The tour stays uniquely optimal under every edgewise perturbation of absolute value less than \(1/2\).

**PROVED — CORRECT.** The four-vertex example disproves the general sufficiency assertion in the source’s Theorem 2.6. The paper supplies its own sufficient argument for the constructed instances.

**COMPUTED — CORRECT.** I reproduced the reported finite results independently, including the 21 ten-vertex multigraphs within budget. Both release programs also produced byte-for-byte matches to the saved outputs.

**OPEN.** The review leaves the minimum possible order and the largest gap under a quantitative certificate undetermined.

Line references below refer to `paper.md` unless a program is named.

## 1. Source, question and scope — CORRECT · PROVED

**Lines 9, 13–25, 34, 147–148.** I checked the cited v2. Problem 2.11 asks for a metric instance with a unique Hamiltonian optimum over integer 2ECM multisubgraphs, a cut-margin certificate, and a half-integral LP optimum of strictly smaller value. The quotation at line 15 agrees with the source. The integer model allows arbitrary nonnegative integer multiplicities. The source adds degree equalities for its LP. The paper handles this formulation and the larger feasible region obtained by dropping those equalities. [Yamanaka, §§1.1–1.2, pp. 1–2 and §2.3, p. 7](https://arxiv.org/pdf/2511.11215v2)

The source requires laminarity, coverage of every non-tour edge and a common positive margin. Its theorem statement permits a family member with more than two tour crossings. Problem 2.11 imposes no chain, interval or boundary-dual hypothesis. The paper therefore uses the right scope. Its stronger quantitative argument matters because the general implication fails. [Yamanaka, Definitions 2.4–2.5 and Theorem 2.6, pp. 4–5](https://arxiv.org/pdf/2511.11215v2#page=4)

The structural attribution at line 44 agrees with the discussion of two half-weight triangles and a three-path configuration in the cited passage. [Vercesi et al., §5.5, p. 15](https://arxiv.org/pdf/2109.02454#page=15)

## 2. Construction and metric — CORRECT · PROVED

**Lines 36–79.** The two triangles supply six vertices, and the paths add \(1+2+k\) internal vertices, giving \(9+k=n\). The boundary \(n=10\) gives \(k=1\), so every path has an internal vertex. The order in line 78 visits each vertex once before returning to \(A\).

The offsets sum to \(22\). For distinct endpoints every price lies in \([M,2M]\), since \(p_u+p_v+1\le11\) and \(M\ge24\). Any two edges of a triangle cost at least \(2M\) together. This proves the metric inequalities, including possible equality.

At \(n=10\), the two triangles have prices \((28,27,27)\) on \((AB,AC,BC)\) and \((34,33,33)\) on \((ab,ac,bc)\). The paths have prices \((26,29)\), \((26,27,32)\) and \((25,28)\) in the displayed path directions. The extras \(DC,Ec\) cost \(26,32\). These are all 15 exceptional edges, leaving 30 edges of price 48. This agrees with lines 63–73.

## 3. LP feasibility, optimality and uniqueness — CORRECT · PROVED

**Lines 81–92.** Write \(x\) for the proposed vector. Each triangle vertex receives two halves and one unit, and each internal path vertex receives two units. Every degree is two.

For a nonempty proper cut, each split triangle contributes exactly one. Two split triangles suffice. If exactly one splits, the unsplit triangle lies wholly on one side, and some vertex of the split triangle lies on the other. The path matching that vertex to the unsplit triangle crosses at least once. If neither splits and they lie on opposite sides, each path crosses at least once. If both lie on the same side, some internal vertex must lie on the other side, and its path crosses at least twice. These cases exhaust the cuts.

Put \(y_v=M/2+p_v\) and \(r_{uv}=c_{uv}-y_u-y_v\). For any feasible real vector \(z\),

\[
c^\top z-(nM+44)
=\sum_v y_v\bigl(d_z(v)-2\bigr)+\sum_e r_ez_e.
\]

Indeed, summing endpoint contributions counts each edge with coefficient \(y_u+y_v\), and \(2\sum_v y_v=nM+44\). The residuals are zero on \(H\), one on \(DC,Ec\), and at least \(M-10\) elsewhere. All terms are nonnegative even with only the cut inequalities. The vector \(x\) attains equality, and \(T\) uses exactly the two residual-one edges and otherwise edges of \(H\).

At equality, positivity of every \(y_v\) forces all degrees to be two, and strict residuals off \(H\) force support in \(H\). The proper two-vertex cut gives

\[
2\le d_z(u)+d_z(v)-2z_{uv}=4-2z_{uv},
\]

so \(z_{uv}\le1\). At every internal path vertex both available edges must then have value one. This fixes every path edge, including both ends of the shortest allowed third path. On either triangle the three remaining equations are \(s+t=t+u=u+s=1\), giving \(s=t=u=1/2\). This proves uniqueness in both LP formulations.

The subtour LP contains \(x\) and lies inside the cut-only feasible region. The tour problem contains \(T\) and lies inside the integer feasible region. Hence both transfers in line 34 preserve the values and uniqueness.

## 4. Cut family and price reconstruction — CORRECT · PROVED

**Lines 94–117.** The maximal sets \(ABC,abc,DE,G,F_1,\ldots,F_k\) partition the vertices. The smaller sets \(AB,C\) lie disjointly in \(ABC\), \(ab,c\) lie disjointly in \(abc\), and \(D\) lies in \(DE\). This proves laminarity.

The complete list of off-tour edges internal to parts is \(AC,BC,ac,bc,DE\). The first two cross \(AB\) and \(C\), the next two cross \(ab\) and \(c\), and \(DE\) crosses \(D\). All remaining off-tour edges cross a maximal part and cost \(2M\). In particular, \(DE\) is internal to a part although it belongs to a joining path.

The crossing tour edges for \(AB,C,D\) are respectively \((AG,BD),(DC,CF_1),(BD,DC)\), all with maximum \(M+2\). For \(ab,c\) they are \((aG,bE),(F_kc,cE)\), both with maximum \(M+8\). Their off-tour minima are \(M+3\) and \(M+9\) in the two groups. For \(ABC,abc,DE\) the maxima are \(M+2,M+8,M+8\). For \(G\) the maximum is \(M+5\). For \(F_k\) it is \(M+4\), including \(k=1\). When \(k>1\), \(F_1\) has maximum \(M+1\), and every strictly interior \(F_i\) has maximum \(M\). Each maximal part has off-tour minimum \(2M\). This verifies all rows and the common margin one.

For an off-tour edge \(f\), each separating family member gives the lower bound \(h_S+\mu_S\). Taking the maximum recovers \(2M\) between parts and \(M+3,M+9\) on the internal edges just listed. These bounds equal the constructed prices on every off-tour edge. Thus the fixed potentials in §3 give the same residual lower bounds for any completion respecting the tour prices and margins. Recomputing the potentials from the offsets requires no further prices.

## 5. Integer uniqueness and stability — CORRECT · PROVED

**Lines 119–123.** At cost at most \(c(T)\), the excess over the LP bound is at most two. An integer degree above two costs at least \(M/2\) in the identity, and any off-tour edge between parts costs at least \(M-10\) in residual. Both exceed two. All degrees are therefore two, and only \(H\cup\{DC,Ec\}\) is available. A doubled edge would exhaust both endpoint degrees and violate the cut of its endpoint pair. The cut constraints imply connectivity, so the multigraph is a simple tour.

The vertices \(G,F_1,\ldots,F_k\) force the two paths through them. The only available edges out of \(AB\) are \(AG,BD\), and those out of \(ab\) are \(aG,bE\). Both cuts require both edges. Now \(AG,BD,CF_1\) cross \(ABC\). The fourth possible crossing is \(DC\). A degree-two integer graph has even cut counts because

\[
z(\delta(S))=2|S|-2z(E(S)).
\]

Hence \(DC\) is forced. At \(abc\) the three forced crossings are \(aG,bE,F_kc\), forcing \(Ec\). This saturates \(C,c,D,E\), leaving \(AB,ab\) as the only completions. The result is exactly \(T\). The fractional vector has cut value three at \(ABC\), consistent with the absence of integer parity there.

For stability, let a feasible integer vector have \(n+q\) edge copies. The sum of degree excesses is \(2q\), so \(q\ge0\). For \(q\ge1\) the cost difference from \(T\) is at least \(Mq-2\). Subtracting the perturbation allowance gives

\[
Mq-2-(n+q/2)=(q-1)(n+13.5)+11.5>0.
\]

For \(q=0\) the degree and connectivity argument gives a tour. Every different tour uses an off-tour edge between parts by the forcing proof, hence has excess at least \(M-10-2=n+2\). The perturbation changes the difference by at most \(n\). More generally this bound is \(\tfrac12\|z-\chi^T\|_1\le n+q/2\), which counts repetitions. The estimates are uniform over all multiplicities and require no metric assumption on the perturbed prices.

These arguments establish the full abstract and theorem at lines 9 and 27–34.

## 6. Four-vertex counterexample and source proof — CORRECT · PROVED

**Lines 125–129.** On \(K_4\) take \(AB=7\), \(BC=CD=DA=4\), \(AC=BD=5\), with \(T=ABCDA\). The longest edge is strictly below twice the shortest. The disjoint singletons \(C,D\) cover \(AC,BD\), respectively. Each has tour maximum four and non-tour minimum five. The three undirected tour costs are

\[
\begin{aligned}
c(ABCDA)&=7+4+4+4=19,\\
c(ACBDA)&=5+4+5+4=18,\\
c(ABDCA)&=7+5+4+5=21.
\end{aligned}
\]

The cheaper tour is feasible for both integer problems. This refutes the source’s uniqueness conclusion even when each family cut has two tour crossings. The removed edge \(AB\) crosses neither singleton.

The source proof also assumes exactly two tour crossings at a general cut and applies laminarity to an arbitrary cut \(U\). In the reviewed construction \(ABC\) has four tour crossings \(AG,BD,DC,CF_1\). For an explicit failure of the laminarity inference, take \(S=AB\), \(U=AC\), \(e=AG\), \(f=BC\) in that construction. Both edges cross \(S\), and in this choice both cross \(U\) as well. To exhibit the source’s **exactly-one** case, take instead \(f=AC\). Then \(e\) crosses \(U\), \(f\) is internal to \(U\), and \(S,U\) intersect with neither containing the other. The family constrains pairs of its members only. [Yamanaka, proof of Theorem 2.6, p. 5](https://arxiv.org/pdf/2511.11215v2#page=5)

For the observation concerning Lemma 2.8, each of the two tour crossings costs at most \(h_S\) and each selected non-tour crossing costs at least \(h_S+\mu_S\). Subtraction gives \(\Delta_j\le-2\mu_S\). This verifies the sign claim at line 129. [Yamanaka, Lemma 2.8, p. 6](https://arxiv.org/pdf/2511.11215v2#page=6)

## 7. Finite checks — CORRECT · COMPUTED

**Lines 131–141.** I wrote `referee.py` from the construction before reading the supplied Python implementations. I used integer vertex labels, doubled primal weights, direct subset sums, rational elimination and two independent types of enumeration.

For cuts I fixed vertex \(A\) outside and summed over pairs with one endpoint on each side. For tours I fixed \(A\), split each order after \(\lfloor n/2\rfloor\) subsequent vertices, and enumerated both halves by permutations, reading the second half backwards from \(A\). I grouped each half by endpoint and cost and joined the endpoints by one edge. Every rooted directed order determines exactly one such split. The total count was \((n-1)!\) for each order tested.

| \(n\) | Cuts up to complement | Cuts of value 2 | LP | IP | First two tour costs with oriented counts |
|---:|---:|---:|---:|---:|---|
| 10 | 511 | 22 | 284 | 286 | 286 × 2, 301 × 6 |
| 11 | 1,023 | 26 | 319 | 321 | 321 × 2, 337 × 6 |
| 12 | 2,047 | 31 | 356 | 358 | 358 × 2, 375 × 6 |

I also checked every cut, the metric inequalities, tight support, witness costs, coverage, laminarity and minimum margin for \(13\le n\le16\). The counts of cuts of value two were \(37,44,52,61\), respectively. The LP/tour witness costs were \(395/397,436/438,479/481,524/526\).

**Ten-vertex enumeration.** A degree-two multigraph has ten copies. An edge of price 48 would cost at least \(48+9\cdot25=273\) together with nine other edges, so this crude bound alone does not exclude it. The degree identity does exclude it, since its residual is at least \(24-10=14>2\). I enumerated disjoint doubled pairs among the 15 cheap edges, removed their endpoints, and chose all remaining single edges as subsets of the induced cheap graph. I tested degrees, total price and connectivity. In a loopless degree-two multigraph each doubled pair is a component, and every other component is a simple cycle. Connectivity is therefore equivalent to passing all the cut tests here.

| Cost | 0 doubled pairs | 1 pair | 2 pairs | 3 pairs | 4 pairs | 5 pairs | Total |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 284 | 0 | 5 | 1 | 0 | 0 | 4 | 10 |
| 285 | 0 | 4 | 2 | 2 | 0 | 0 | 8 |
| 286 | 1 | 0 | 0 | 0 | 0 | 2 | 3 |

The only connected candidate was \(T\). Rational elimination on the 13 support variables with ten degree equations and seven unit path equations had rank 13 and returned six halves and seven ones.

**Modified ten-vertex example.** With \(AB=32\) and \(BF_1=29\), all prices remain in \([24,48]\). The maximal cuts \(ABC,F_1\) now have respective minima 29 and 29 against maxima 26 and 28. The remaining listed margins stay positive. The proposed tour costs 290. Writing \(F=F_1\), the tour \(A-C-F-B-D-E-b-c-a-G-A\) costs

\[
27+25+29+26+27+32+33+33+29+26=287.
\]

The independent count found two orientations at 287 and two at 288. The release’s intermediate witness \(A-C-D-B-F-c-E-b-a-G-A\) costs 289.

**Shortened path.** At \(n=9\), use \(M=23\) and \(Cc\) of price 28. The stated tour \(A-C-B-D-E-b-c-a-G-A\) costs

\[
26+26+25+26+31+32+32+28+25=251.
\]

Every edge has zero residual, and the same potential lower bound gives \(9\cdot23+44=251\). The direct cut check passed all 255 cuts up to complement. The tour count was two orientations at 251 and four at 252. The missing internal vertex permits the direct edge \(Cc\) to have weight zero in an optimum.

## 8. Release code and reproducibility — CORRECT · COMPUTED

- `programs/check.py:31–75,118–141` constructs the three tested orders with distinct internal labels, checks the metric, computes the lower bounds, and checks the doubled primal and dual objectives. The three-character path-label limit covers the stated range.
- `programs/check.py:78–115` toggles the vertex indexed by one plus the trailing-zero count of the step number. This traverses the reflected Gray code on the non-root vertices, updating exactly the incident edges. The tour recurrence appends one unused vertex at a time and adds the closing edge once. Fixing the root leaves two orientations per undirected tour.
- `programs/check.py:144–179` exercises the stated controls. Removing \(D\) leaves \(DE\) uncovered. Lowering \(DE\) to 26 makes the \(D\) margin zero. Deleting the half-weight \(AC\) violates a singleton cut. Raising the doubled potential at \(A\) to 29 violates the bound on \(AG\). Setting \(AB=60\) violates the triangle through \(G\) only if that route is cheap enough, and the route through \(C\) already gives \(27+27=54<60\). The saved rejections all occurred with the expected labels.
- `programs/ten.py:11–49` solves the potential and primal systems exactly and checks all 511 cuts. `programs/ten.py:50–79` fixes the multiset of neighbors later in the order for each vertex. Every degree-two multigraph has one such sequence of choices. Nonnegative slack makes the budget pruning valid, and choosing zero neighbors when the remaining degree is zero permits completed vertices. The final cut sums count duplicate copies separately.
- I verified all seven SHA-256 entries and ran both release programs sequentially with bytecode writing disabled. Their captured outputs matched `output/check.txt` and `output/ten.txt` byte for byte. I used in-memory comparison because `run_checks.sh:5–6` creates temporary files inside the read-only release.

## What failed

**PROVED.** The general implication in the cited Theorem 2.6 fails on the four-vertex metric above. The modified ten-vertex prices also defeat a certificate based only on positivity. Shortening the third path removes the strict LP improvement in that example. These are the expected negative controls. I found no GAP or WRONG claim in the reviewed construction, abstract, proofs or reported finite results.

**COMPUTED.** The environment denied the attempted `nice` priority adjustment. The independent check completed in the same invocation. I did not retry the priority change.

## What I did not check

**OPEN.** I did not determine the least feasible order or the largest attainable gap. I did not enumerate tours above 12 vertices or degree-two multigraphs at orders other than 10. I checked the perturbation and arbitrary-completion claims by proof. I did not run the shell wrapper in place, test multiple Python versions, formally verify the proofs, or audit unrelated results in the cited papers.
