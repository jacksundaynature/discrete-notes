# Referee report on AMR-2026-132, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-132](../papers/untouchable-sets-2q-plus-1/paper.md), which it calls "version 2"; the published text is version 1, and the line numbers refer to the draft. The gap at line 127 and the wording points were corrected afterwards; these changes were not reviewed again. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `0b72da0e220f7b65062ade9088d18bacba56e49f5ca12ed30832970dd5c77cfb`.

**Verdict.** Theorems 1–3, Lemma 4, Theorem 5 and the mathematical conclusion of Theorem 6 are **CORRECT**. There is a small **GAP** in the displayed cardinality argument on line 127 of Theorem 6. One additional injection closes it. I independently reproduced the family classification, the four examples, the full \(q=5\) enumeration and the conic exclusions for **all three** orders \(5,9,13\).

The main qualification concerns scope. The report establishes existence at four orders beyond the range reported by Héger and Nagy. It classifies one family. General existence for \(q\equiv1\pmod4,\ q\ge9\) and Dover’s conic conjecture beyond the tested orders remain unresolved by these arguments.

Line numbers refer to the frozen version 2 `paper.md`. I verified the manifest hash prefix `e54f13fc` and all 28 file digests in the manifest.

| Result | Lines | Verdict | Evidence |
|---|---:|---|---|
| Source statements and small orders | 9–11, 17–21, 75–85 | **CORRECT** for the quoted ranges and answers. Qualify “first open” as discussed below. | Literature and **COMPUTED** |
| Size and Theorem 1 | 25–40, 91–103 | **CORRECT** | **PROVED**, also tested by incidence |
| Corollary and parameter counts | 42–53, 145–148 | **CORRECT** | **COMPUTED** |
| Theorem 2 | 55, 105–123 | **CORRECT** | **PROVED** |
| Theorem 3 | 57–59, 145–148 | **CORRECT** | **PROVED** for the large-order exclusion, **COMPUTED** for the finite range |
| Lemma 4 | 65, 135–137 | **CORRECT** | **PROVED** |
| Theorem 5 | 67–69, 153–155 | **CORRECT** | **COMPUTED**, with proved reductions |
| Theorem 6 | 71–73, 125–133 | **GAP** at line 127, repaired below. **CORRECT** after repair. | **PROVED** |
| No \(11\)-point example in \(\mathrm{PG}(2,5)\) | 11, 17, 79, 152 | **CORRECT** | **COMPUTED** exhaustively |

## 1. What the sources ask

I checked the cited arXiv versions. In the quotations below I have normalized mathematical spacing and line breaks.

### Héger and Nagy

The general question in Problem 1.2 includes the following two requests.

> Given an integer \(m\in[0,q^2+q+1]\), is it true that there exists a \(k\)-avoiding point set \(S\) in \(\Pi_q\) of size \(m\)?

> Determine the spectrum \(\mathrm{Sp}(k,\Pi_q)\), the set of integers \(m\) for which a \(k\)-avoiding point set of size \(m\) exists in \(\Pi_q\).

The specific passage at the end of §3.2.2 reads as follows.

> Two particular problems are the existence of 1-avoiding sets of size \(2q\pm1\) in \(\mathrm{PG}(2,q)\). Exhaustive computer search shows that such sets of size \(2q-1\) do not exist if \(q\le11\) is odd or \(q=4\), but exist in \(\mathrm{PG}(2,8)\) and \(\mathrm{PG}(2,16)\). The size \(2q+1\) is not covered by Construction 3.1, but with computer we have found such examples for \(q=4\) and for all \(7\le q\le16\).

Their concluding discussion of odd \(q\) says the following, including the repeated word in the source.

> For untouchable sets or sets without a tangent (case \(k=1\)), computer search search suggested that on the top of the critical window, \(m=2q-1\) might always be missing from \(\mathrm{Sp}(1,q)\) if \(q\) is odd.

These are separate signs. The last suggestion concerns \(2q-1\). The \(2q+1\) sentence reports examples at \(4,7,8,9,11,13,16\), interpreting the interval over prime powers. Table 1 gives missing sizes for \(q=3,4,5,7,8,9\). In particular the \(k=1\) entry for \(q=5\) includes \(11\), and the entry for \(q=9\) omits \(19\). The \(2q+1\) sentence gives no universal assertion specific to \(q\equiv1\pmod4\). [Héger and Nagy, Problem 1.2, §§3.2.2–3.2.3, Table 1 and §5](https://arxiv.org/pdf/2409.14213v1)

### Dover

The explicit conjecture concerning conics is Dover’s. His conclusion reads as follows.

> The main place we have failed is in finding untouchable sets of size \(2q+1\) in \(\mathrm{PG}(2,q)\) for \(q\equiv1\pmod4\); we suspect these sets exist, but do not believe that conics are involved. At the very least, we conjecture that when \(q\equiv1\pmod4\), an untouchable set of size \(2q+1\) in \(\mathrm{PG}(2,q)\) may not contain a conic.

Immediately after Theorem 3.3 he says of the \(1\bmod4\) case that the proof “fails in the last step; there will be tangent lines through \((0,0,1)\)”. Proposition 3.2 discusses the availability of the conic pair even in this residue class for \(q\ge9\). The difficulty is the final added point. Dover’s Theorem 3.3 gives the \(2q+1\) construction for odd \(q\equiv3\pmod4,\ q\ge7\). His even-order constructions cover even \(q\ge8\). [Dover, §§2–4](https://arxiv.org/pdf/2505.08551v1)

**Lines 9, 17, 19, 21, 79–83, 171–172 — CORRECT with a scope qualification.** Among the \(1\bmod4\) orders through 16 the answers are no at \(5\), yes at \(9,13\). The report gives affirmative answers at \(17,29,41,49\). It answers the conic question negatively for containment at \(5,9,13\), vacuously at \(5\). The family uses parts of conics. The presence of a whole conic is a separate question. The report does not settle the minus sign, the entire spectrum, or the general plus-sign problem. The \(q=5\) result rules out a literal universal existence claim starting at \(5\).

I would change “The first open value is \(q=17\)” on line 21 to “The first \(q\equiv1\pmod4\) left undecided by these two sources is \(17\).” The stated ranges justify that wording directly. The global open-status language on lines 11, 83 and 171 is subject to the limitations of the literature search.

## 2. Theorem 1 — CORRECT, PROVED

**Lines 25–33.** The multiplicative group is cyclic of order divisible by four. In particular \(q\) is odd and \(\chi(-1)=1\). For a nonzero square the two roots have equal quadratic character. The resulting \(\chi_4\) on the square subgroup is multiplicative, with kernel the fourth powers.

Each selected conic piece has \(y\ne0\), hence also \(z\ne0\) in the chart \(x=1\). Distinct parameters give distinct \(z\) at any such \(y\). The complete conics share \(O=(1,0,0)\) and \(Z_\infty=(0,0,1)\), both included just once in the three distinguished points. No selected half contains either endpoint or \(Y_\infty=(0,1,0)\). Thus the size is \(3+4(q-1)/2=2q+1\).

**Lines 35–40, 91–103.** I obtain the following counts. In the table \(n_\sigma=\#\{i:\varepsilon_i=\sigma\}\).

| Lines | Intersection with \(S\) or count | Verdict |
|---|---|---|
| 91, 93, \(x=0\) | Exactly \(Y_\infty,Z_\infty\). | **CORRECT** |
| 94, \(y=0\) | \(O,Z_\infty\) and all \((0,t)\) with \(t\in\mathcal N\), giving \((q+3)/2\). | **CORRECT** |
| 94, \(y=y_0\ne0\) | \(1+n_{\chi(y_0)}\), including \(Z_\infty\). Both character classes occur among the nonzero \(y_0\), giving exactly (A). | **CORRECT** |
| 95, \(z=0\) | Exactly \(O,Y_\infty\). | **CORRECT** |
| 95, \(z=z_0\in\mathcal N\) | Exactly \(Y_\infty,(0,z_0)\), since \(c_i y^2\) cannot be nonsquare. | **CORRECT** |
| 95, \(z=z_0\in\mathcal Q\) | \(1+2\#\{i:\chi_4(z_0/c_i)=\varepsilon_i\}\). Both roots or neither are selected, giving (B). | **CORRECT** |
| 96, \(z=my,\ m\ne0\) | \(1+n_{\chi(m)}\). The first point is \(O\), the others have \(y=m/c_i\), and the point at infinity is absent. This repeats (A). | **CORRECT** |
| 97, \(z=my+b,\ mb\ne0\) | The possible axis point contributes \([b\in\mathcal N]\). The other points come from \(c_i y^2-my-b=0\). No root is zero and distinct conics give disjoint contributions here. | **CORRECT** |

**Line 99, nonsquare \(b\) — CORRECT.** The product of the roots is \(-b/c_i\), a nonsquare. A repeated root is impossible. Of two rational roots exactly one has the prescribed sign. With \(u=m^2/(4b)\), the discriminant is \(4b(u+c_i)\). It is square precisely when \(\chi(u+c_i)=-1\). Here \(u=-c_i\) cannot occur. Every nonsquare \(u\) arises, for example by taking \(m=2,\ b=1/u\). There is always the axis point. Thus the absence of a singleton is equivalent to (C).

**Line 101, square \(b\) — CORRECT.** There is no selected axis point. Distinct rational roots have the same sign because their product is square. A singleton therefore needs a selected double root, unique in its index since \(b\ne0\) and the \(c_i\) are distinct. Write that root as \(y_0\). The tangent has
\[
m=2c_i y_0,\qquad b=-c_i y_0^2.
\]
On conic \(j\ne i\) the two candidate ordinates in the \(y\)-coordinate are
\[
y_0\frac{c_i\pm s}{c_j},\qquad s^2=c_i(c_i-c_j).
\]
The radicand is nonzero. The two multipliers have product \(c_i/c_j\), a nonzero square, so their characters agree. Since \(\chi(y_0)=\varepsilon_i\), the required sign of a multiplier is \(\varepsilon_i\varepsilon_j\). This proves sufficiency of (D). For necessity, if an index fails (D), take any nonzero \(y_0\) of its prescribed sign. Its tangent has exactly that one selected point. This also explains why the choice of square root in (D) is immaterial.

**Line 103 — CORRECT.** The partition contains \(1+q+q+(q-1)+(q-1)^2=q^2+q+1\) lines. The argument works in characteristic \(3\), including the discriminant calculation, because \(2\) is invertible. There is no use of a prime-field ordering.

## 3. Theorem 2 — CORRECT, PROVED

**Lines 105–115.** Write \(a_0=0,\ a_i=c_i\). The indicator expression is
\[
I(u)=\frac{1-\chi(u)}{16}\prod_{i=1}^3(1+\chi(u+c_i)).
\]
At each \(-c_i\) the first factor vanishes. At zero \(I(0)=1/2\). Elsewhere \(I(u)\) is the desired indicator. Thus \(B=\sum I(u)-1/2\), with exactly the sign \((-1)^{[0\in T]}\) in the expansion.

**Line 117.** The empty term is \(q\), each linear sum vanishes, and each quadratic sum is \(-1\). For the latter, omit \(u=-b\) and use the bijection \(u\mapsto(u+a)/(u+b)\) onto \(\mathbb F_q\setminus\{1\}\) for \(a\ne b\). In fact the three positive and three negative signed quadratic terms cancel. Bounding their total below by \(-6\) is valid and conservative.

The cubic and quartic products have distinct roots even in characteristic \(3\). The quadratic character is nontrivial, the products are squarefree, and the multiplicative character bound gives \(2\sqrt q\) for each cubic and \(3\sqrt q\) for the quartic. The coefficient is exactly \(4\cdot2+3=11\) in this estimate. No extra term is required for a zero of a factor.

**Lines 120–123.** The stated bound and cutoff are correct:
\[
16B\ge q-11\sqrt q-14,\qquad
\sqrt q>\frac{11+\sqrt{177}}2=12.152\ldots .
\]
The square of the positive root lies strictly between 147 and 148. The first integer in the positive range is 148, and the first admissible order there is 149. For each counted \(u\), all three signs are \(+1\), contradicting (C).

A possible tightening, unnecessary for the result, is \(16B\ge q-11\sqrt q-8\) by the exact pair cancellation. The published threshold is valid.

## 4. Lemma 4 and Theorem 5

### Lemma 4 — CORRECT, PROVED

**Lines 65, 135–137.** A tangent at each \(P\in C\) has to acquire at least one point of \(X\). For a coordinate verification, write the conic as \((s^2,st,t^2)\) with \([s:t]\in\mathrm{PG}(1,q)\). Its tangent has equation
\[
t^2x-2st\,y+s^2z=0 .
\]
For a fixed off-conic point this is a binary quadratic in \(s,t\) with nonzero discriminant \(4(y^2-xz)\). One rational contact forces a second distinct rational contact, including the parameter at infinity. Conversely two distinct tangents meet off \(C\) and recover precisely that unordered contact pair. The action induced by changes of variables on \([s:t]\) is transitive on unordered pairs, proving the required symmetry. The fixed point \((0,1,0)\) lies on the tangents \(x=0,\ z=0\).

The reduction to \(xz=y^2\) also uses projective equivalence of nonsingular plane conics over the finite field. This standard fact could be mentioned explicitly at line 137. For odd \(q\), a nondegenerate ternary quadratic form has an isotropic vector over the finite field, and splitting off a hyperbolic plane and rescaling gives this form.

### Theorem 5 — CORRECT, COMPUTED

**Lines 67–69, 141, 153–155.** The number of off-conic points to add is exactly \(q\). I checked the supplied searches and independently found no completion at \(q=5,9,13\).

- **`ex_unt.cpp`, lines 6–22.** The dot-product incidence is symmetric in the point and line indices. The initially forbidden points are the conic and the chosen exterior point. A line currently meeting the set once must be hit again. Branching on its available points and retaining the earlier exclusions partitions the completions by the first added candidate from that line. The recursion restores the exclusions on failure. If no deficient line remains but the size is too small, the code permits further additions and checks the new deficiencies. The initial maximum over tangents and lines disjoint from the conic bounds how many deficient lines a future point can repair. Secants of the conic stay secants or acquire more points.
- **`conic_dfs2.cpp`, lines 11–51.** The field operations, masks, fixed point, remaining size and restoration are consistent. The pruning on line 24 is safe. An off-conic point lies on at least \((q-1)/2\) secants of the conic, leaving at most \((q+3)/2\) potentially deficient lines. Four 64-bit words suffice through \(q=13\). The two implementations use the same branching method. Equal node counts alone do not prove identical trees, but the candidate ordering and tie handling here explain the agreement.
- **`conic_milp.py`, lines 16–35.** With \(n_\ell=\sum_{p\in\ell}x_p\), the constraints \(2y_\ell\le n_\ell\le(q+1)y_\ell\) and binary \(y_\ell\) give exactly the allowed intersection sizes. The conic lower bounds and total size are correct. The \(q=13\) timeout provides no infeasibility certificate, as line 155 states.
- **Logs.** Both DFS logs, line 13, record `NONE` for \(q=13,\ |X|=13\) at \(3,486,889,161\) nodes. I checked the smaller cases and positive controls against the logs as well. My independent searches are described below.

### Independent conic computation for \(q=5,9\)

I used a two-stage enumeration without fixing an exterior point. Identify exterior points with edges of the complete graph on the \(q+1\) contact points. The selected edges have to cover all vertices. Enumerate these exterior subsets by increasing point index. Then choose the remaining interior points by increasing index, tracking only the lines disjoint from \(C\). A line of this kind may have zero or at least two chosen points. For its incidence mask \(M\) at the next point, update the masks of occupied and singly occupied lines by
\[
U'=U\cup M,\qquad L'=(L\setminus M)\cup(M\setminus U).
\]
An interior point hits \((q+1)/2\) such lines. Prune if more than \(r(q+1)/2\) singletons remain with \(r\) interior choices left. The tangent-cover test accounts for every tangent, and secants already have at least two points. This enumeration does not branch on a deficient line.

| \(q\) | Exterior counts \(e\) | Covering exterior subsets in that order | Completions with \(|X|=q\) |
|---:|---|---|---:|
| 5 | 3, 4, 5 | 15, 330, 1,581 | 0 |
| 9 | 5, 6, 7, 8, 9 | 945, 107,100, 2,552,130, 29,735,730, 221,317,765 | 0 |

As a control, I checked the cover counts by inclusion–exclusion with \(n=q+1\):
\[
\sum_{j=0}^{n}(-1)^j\binom nj\binom{\binom{n-j}{2}}e.
\]
The search found completions for \((q,|X|)=(5,6),(7,7),(9,10)\). I also checked line sizes and the unique line on every pair of distinct points in the generated planes.

### Additional independent computation for \(q=13\)

I used the contact graph again to reduce the search. Label its 14 vertices \(0,\ldots,13\). The induced \(\mathrm{PGL}(2,13)\) is sharply 3-transitive, since a fractional linear map can take any ordered triple of distinct parameters to \(\infty,0,1\).

1. If two selected edges share an endpoint, fix them as \(01,02\). No further symmetry restriction is imposed in this case.
2. Otherwise the cover is a perfect matching. Fix \(01\), take another endpoint to \(2\), and try \(2j\) for every \(3\le j\le13\). Complete the matching by pairing the first uncovered vertex with each possible uncovered partner. All further points are interior.

I tracked the 14 tangent and 78 disjoint-line conditions by bit masks. Outside the matching step I branched on a deficient line with fewest available points, using earlier-candidate exclusion. I pruned when \(r\) remaining points could not cover the outstanding tangent contacts at two each, or could not repair all current deficiencies at eight each. The latter bound follows from the six or seven conic secants through each off-conic point. If all deficiencies have disappeared before the target size, the search permits further points.

Both cases returned **NONE** for \(|X|=13\). The adjacent-edge case visited \(1,184,824,635\) calls and the eleven matching cases together visited \(26,154,868\). A repeat gave the same counts. As a positive control, \(|X|=14\) returned a set of 28 points including \(C\). A separate direct incidence count gave \(0:37,\ 2:76,\ 3:42,\ 4:26,\ 5:2\), where each entry is intersection size followed by number of lines. The \(q=13\) computation shares a branching principle with the paper, with a different symmetry reduction and bookkeeping.

## 5. Theorem 6 — local GAP at line 127, repaired

**Lines 71–73, 125 — CORRECT.** The proof works for all prime powers \(q\ge9\). If the covering lines are allowed to repeat, one can extend a collection of fewer than three distinct lines to three distinct lines while retaining at most one outside point. Three distinct lines are concurrent or form a triangle.

**Line 127, concurrent lines with an outside point — CORRECT.** The line \(OP\) forces \(O\) into the set. Of the \(q+1\) lines through \(O\), the three support lines and \(OP\) leave \(q-3\) tangents.

**Line 127, concurrent lines without an outside point — CORRECT through the two-out-of-three rule.** Any other line through \(O\) forces \(O\) out. The three supports with \(O\) removed have \(3q\) points. There are \(q-1\) holes. In the chosen coordinates each transversal contains precisely the three candidate points with \(b=a+c\), and exactly two holes would make a tangent. A single nonempty hole class leaves its support with exactly one point. Two nonempty classes force all three nonempty by the same rule.

**Line 127, cardinalities — GAP, immediately repairable.** The sentence lists the maps

> \(b\mapsto b-a\) … maps \(B\) into \(C\), \(a\mapsto b-a\) maps \(A\) into \(C\), and \(c\mapsto a+c\) maps \(C\) into \(B\), all injectively; so \(|A|=|B|=|C|=s\)

The listed injections yield \(|B|=|C|\) and \(|A|\le |C|\). Insert the following before the equality.

> For fixed \(b\in B\), the map \(c\mapsto b-c\) also injects \(C\) into \(A\), by the same two-out-of-three rule.

This supplies the reverse inequality. The earlier closure rule already contains everything needed for the repair.

**Line 127, stabiliser — CORRECT.** For each \(a\in A\), equality of sizes gives \(B-a=C\). The differences \(a-a'\), with \(a'\) fixed, provide \(s\) distinct elements of the additive stabiliser \(H\) of \(B\). Since \(B\) is a union of cosets of \(H\), \(|H|\mid s\), hence \(|H|=s\). This is a power of the characteristic \(p\), whereas \(3s=q-1\) is coprime to \(p\). Consequently \(s=1,\ q=4\). This also handles characteristic \(3\), where \(3s=q-1\) is already impossible.

**Lines 129–131, triangle without an outside point — CORRECT.** Each non-side line through a vertex meets exactly one opposite open-side point. If \(t\ge1\) vertices are absent, the open sides have \(q-1-t\) holes. A missing vertex forces its entire opposite open side to be absent, requiring \(q-1\) holes. With all vertices present any missing open-side point gives a tangent through the opposite vertex, and there are \(q-1\) missing points.

**Line 133, triangle with one outside point — CORRECT.** For a present vertex only the point opposite it on the line to \(P\) may be absent. For a missing vertex precisely that point has to be present and the other \(q-2\) must be absent. The total number of open-side holes is \(q-t\). Thus \(t=0\) requires \(q\le3\), and \(t\ge2\) requires \(q-t\ge2(q-2)\), impossible here. For \(t=1\), the two sides opposite present vertices have one hole between them. Join this hole to each of the \(q-2\) holes on the side opposite the absent vertex. A line through open points on different sides cannot pass through a vertex, since then it would be a side. It meets the full third side in one selected point. At most one of these distinct lines also contains \(P\), leaving at least \(q-3\) tangents.

The proof after the insertion even works for \(q\ge5\). The stated \(q\ge9\) needs no change.

## 6. Independent computations for the family and small planes

### Explicit examples — CORRECT, COMPUTED

**Lines 42–53, 145–148.** I read the actual point rows for \(17,29,41\) from `programs/examples.txt` and verified equality with the sets built from the table. The file has rows for \(13,17,29,41\). **There is no point row for 49.** For that order I generated and reread a separate 99-point list using powers of a primitive element of \(\mathbb F_7[i]\), \(i^2=-1\), and verified point-set equality with the square-class construction using \(c=(1,2,6)\), \(\varepsilon=(1,1,-1)\).

I enumerated all projective coefficient triples up to scale and used zero dot product for incidence. A second count enumerated the pencil through each point. In that extra check I initially used inconsistent representatives of projectively equal line coordinates at infinity. I corrected the normalization and compared the entire pencil with the dot-product set at every point. The two counts then agreed.

| \(q\) | Points | Intersection size \(\mapsto\) number of lines | Tangents after setting all signs to \(+1\) |
|---:|---:|---|---:|
| 17 | 35 | \(0:64,\ 2:138,\ 3:76,\ 4:24,\ 5:4,\ 10:1\) | 32 |
| 29 | 59 | \(0:182,\ 2:436,\ 3:147,\ 4:84,\ 5:21,\ 16:1\) | 49 |
| 41 | 83 | \(0:380,\ 2:802,\ 3:330,\ 4:180,\ 5:30,\ 22:1\) | 60 |
| 49 | 99 | \(0:504,\ 2:1250,\ 3:492,\ 4:120,\ 5:36,\ 6:48,\ 26:1\) | 60 |

All four examples have zero tangents. For each histogram \(h\) I checked the line count, the incidence sum and the ordered-pair sum:
\[
\sum h_j=q^2+q+1,\quad
\sum jh_j=(q+1)|S|,\quad
\sum j(j-1)h_j=|S|(|S|-1).
\]
The unique long line is \(y=0\) by its known count. At 49 there are also 6-secants. Line 53 limits the stated spectrum to the three prime examples.

I independently obtained stabiliser orders \(16,28,40\) at \(17,29,41\). The unique long line is invariant. In the chart \(y=1\) the remaining set has centroid zero by central symmetry and cardinality \((3q-1)/2\ne0\) in the field. Thus an affine stabiliser has zero translation. I fixed a basis in the set, enumerated ordered independent image pairs and tested both the affine points and the directions. The surviving matrices were respectively \(8+8,\ 14+14,\ 20+20\) diagonal and antidiagonal maps. This agrees with the dihedral group on line 53.

**Lines 63, 85, 150–151 — COMPUTED controls.** I also got the \(q=13\) point-list histogram \(0:30,\ 2:108,\ 3:36,\ 6:9\), and from the six \(q=9\) orbit representatives obtained 19 points with \(0:15,\ 2:52,\ 3:15,\ 4:4,\ 5:5\).

### Parameter sweep — CORRECT, COMPUTED

**Lines 44–51, 57–59, 141–148.** I used independently written field arithmetic with coefficient vectors in ascending powers of \(T\). My moduli for \(9,25,49,81,121,125\) were respectively
\[
T^2+1,\quad T^2+2,\quad T^2+1,\quad T^4+T+2,\quad
T^2+1,\quad T^3+T+1.
\]
I checked that every nonzero multiplier permutes the field. The square set came from squaring all nonzero elements. I implemented (B) by testing whether the three signs \(\chi_4(c_i)\varepsilon_i\) cover both values. For (C) I intersected the three masks of offending nonsquares. For (D) I enumerated the roots of \(c_jt^2-2c_it+c_i=0\) directly and checked their characters. This avoids selecting a square root in the paper’s formula.

The six composite orders are complete. If \(p^a<149\) and \(a\ge2\), then \(p\le11\). The powers of \(3\) allowed by the congruence are \(9,81\), those of \(5\) are \(25,125\), and \(7,11\) give \(49,121\). In particular \(27\equiv3\bmod4\) and \(3^5>149\).

Each row uses \(8\binom{(q-1)/2}{3}\) sign-labelled parameters. The middle column counts unordered triples **before** assigning signs.

| \(q\) | Parameters | Triples passing (C) | Parameters passing (A)–(D) |
|---:|---:|---:|---:|
| 5 | 0 | 0 | 0 |
| 9 | 32 | 4 | 0 |
| 13 | 160 | 14 | 0 |
| 17 | 448 | 24 | 16 |
| 25 | 1,760 | 52 | 0 |
| 29 | 2,912 | 28 | 28 |
| 37 | 6,528 | 36 | 0 |
| 41 | 9,120 | 40 | 40 |
| 49 | 16,192 | 32 | 96 |
| 53 | 20,800 | 0 | 0 |
| 61 | 32,480 | 0 | 0 |
| 73 | 57,120 | 0 | 0 |
| 81 | 79,040 | 40 | 0 |
| 89 | 105,952 | 0 | 0 |
| 97 | 138,368 | 0 | 0 |
| 101 | 156,800 | 0 | 0 |
| 109 | 198,432 | 0 | 0 |
| 113 | 221,760 | 0 | 0 |
| 121 | 273,760 | 0 | 0 |
| 125 | 302,560 | 0 | 0 |
| 137 | 400,928 | 0 | 0 |

The total below 149 was **2,025,152** parameters. I also tested \(149\) as a boundary control. None of its 518,592 parameters passed (C).

For Theorem 1 I compared every parameter at \(q=9,13,17,25,29\) with direct point-line counting, 5,312 tests in total. I extended the comparison using counts indexed by slopes and intercepts to every parameter at \(37,41\) and every successful parameter at 49. There were **zero disagreements**. The paper’s program loops and field treatment agree with this interpretation in `shape3.py` lines 14–47, `shape3pp.py` lines 38–79 and `run_all.sh` lines 7–10.

**Theorem 3 follows** by combining this finite calculation with Theorem 2. The quantifier over the family is essential. For example, the \(q=9,13\) examples are outside it.

### Full enumeration at \(q=5\) — CORRECT, COMPUTED

**Lines 11, 17, 79, 152 and `all5.cpp` lines 9–14.** I generated the 31 normalized points and dual lines, checked the incidence parameters, then recursively enumerated subsets in increasing point order. Each line was a bit mask. A population count of one on any intersection rejected the subset. I used no symmetry reduction.

| Size | Subsets visited | Untouchable |
|---:|---:|---:|
| 10 | 44,352,165 | 3,565 |
| 11 | 84,672,315 | 0 |
| 12 | 141,120,525 | 111,600 |

The three denominators and both positive controls agree. This settles the order-five question independently of the family and the conic restrictions.

## 7. Prior-work check and limitations

**Search record, 2026-12-26 JST.** I checked the source texts, citation indexes, DataCite metadata and search results for the titles, arXiv numbers, \(2q+1\), conics, untouchable sets and sets without tangents. This is a bounded search. I make no novelty claim.

- **Papers citing Héger–Nagy.** Semantic Scholar returned six records, including Dover, *Extremal secant size distributions in projective planes*, *Balanced intersection size distributions in finite geometries and vector spaces*, *Minimal Blocking Sets Arising from Joining Some of the Smallest Singer Orbits*, *Disjoint maximal arcs of degree 4 in PG(2,q), q even*, and a record titled *Balanced intersection size distributions in projective planes*. OpenCitations returned Dover. I checked the references and relevant passages of the two distribution preprints and the blocking-set article. I found no further resolution of the specified \(2q+1,\ q\equiv1\pmod4\) question in those passages. The six records need not represent six distinct works. [Semantic Scholar citations](https://api.semanticscholar.org/graph/v1/paper/DOI:10.1002/jcd.21968/citations?fields=title,year,externalIds) · [OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.1002/jcd.21968) · [Extremal secant sizes](https://arxiv.org/pdf/2610.28541) · [Balanced intersections](https://arxiv.org/pdf/2605.23644) · [Minimal blocking sets](https://doi.org/10.3390/math14071137)
- **Papers citing Dover.** Semantic Scholar and OpenCitations returned empty lists for the journal DOI. The OpenAlex request for the Héger–Nagy citing list hit the shared daily rate limit. I also searched by both exact titles and arXiv identifiers. The absence of indexed citations cannot establish an open problem. [Semantic Scholar citations](https://api.semanticscholar.org/graph/v1/paper/DOI:10.1002/jcd.70007/citations?fields=title,year,externalIds) · [OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.1002/jcd.70007)
- **DataCite.** Separate title-or-description phrase searches returned 2 records for “untouchable sets”, 1 for “sets without tangents”, and 4 for “sets of even type”. The first two groups gave Héger–Nagy, Dover and Van de Voorde. The even-type results also included work on codes, linear sets and Rédei blocking sets. Van de Voorde’s conic with \((q+1)/2\) exterior points has size \(3(q+1)/2\), distinct from Dover’s size. [DataCite](https://api.datacite.org/dois) · [Van de Voorde](https://arxiv.org/pdf/1201.0484) · [Linear sets and even type, §5.3](https://arxiv.org/pdf/2511.20057)
- **DataCite author searches.** I combined the requested exact creator name “He, Zixuan” with the three topic phrases, “without tangents”, “tangent-free”, “1-avoiding”, “avoiding secants”, projective planes, finite geometry and quadratic characters. I also combined the name with Héger/Heger, Nagy, Dover, Mellinger, Blokhuis, Seress, Wilbrink, Hirschfeld, Van de Voorde, Csajbók and Szőnyi. The focused topic query returned 10 titles, the broader geometry query 35, and the combined geometry-surname query 5. I found no matching resolution in those records. Some broader searches produced a partial response or timed out, including the combined topic and expanded surname queries. I do not count these as negative results. [DataCite search](https://commons.datacite.org/)
- **GitHub code search.** I used the single permitted attempt for the Dover arXiv identifier `2505.08551`. The returned object did not supply the expected usable result list to my reader, which failed while extracting it. I did not retry. The GitHub outcome is **unverified**.

**What I did not repeat.** I did not rerun the frozen binaries, the MILP solves, the wider orbit searches on line 61, the restricted \(q=17\) conic searches on line 157, the unsuccessful heuristic searches, or the \(q=13\) stabiliser computation. I did not redo the auxiliary off-conic sizes \(k<q\) in the frozen logs, or count lines individually for every failed family parameter above \(41\). The independent computations cover the requested exact sizes, including the additional \(q=13\) conic search. The broad status statements on lines 11, 21, 83 and 171 should retain a literature-search qualification.
