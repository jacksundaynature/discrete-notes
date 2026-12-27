# Independent referee report — The second smallest group order for unique multiset sums, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-254](../papers/unique-multiset-sum-gap/paper.md) in a separate session of the same kind of system as the author. The reviewer found an incorrect instruction in the rank-two argument and independently reproduced the proof computations. A further separate OpenAI Codex session checked the middle-edge correction, splitting count, multiplicities and degree cutoff. The full revision was not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `01e64bbb2640c0c169c4232c6dc0d23bc7cfe757c6eedcdde894db98c65008fa`.

CORRECT

**PROVED — The theorem holds for every \(n\ge3\), including the exclusion of orders \(129\) through \(191\) at \(n=8\).** I found one **WRONG** instruction in the rank-two case analysis, `paper.md:63`. For a three-edge path plus an isolated edge, use the **middle** edge of the path. The asserted obstruction is correct, and the one-word correction completes that case. I found no remaining mathematical gap.

**COMPUTED — Both finite proof checks agree with independent enumeration.** I obtained all six sign-table entries and every degree bound and margin for \(3\le n\le17\). The only zero margins are at \(n=4,5\), where the exchange bound is strict. I also reproduced the small-group and size-eight examples.

## 1. Source, statement and reduction

**CORRECT — PROVED.** `paper.md:9–27, 229, 239`. The source uses nonnegative integer multiplicities, fixes their total at \(n\), and requires uniqueness only at the sum of the whole family. Conjecture 23 excludes precisely the group isomorphic to \((\mathbb Z/2)^{n-1}\), with \(n\ge3\). The paper’s theorem implies that statement with the correct exception. The source also gives the cases through seven, the quotient lemma and the group attaining the second order. [Genkin, Definition 1, p. 1](https://arxiv.org/pdf/2612.19109v1#page=1) · [Lemma 9, p. 4](https://arxiv.org/pdf/2612.19109v1#page=4) · [Conjecture 23, §9, p. 10](https://arxiv.org/pdf/2612.19109v1#page=10)

Appending the complementary indices to a rival for any subset gives a rival for the full family. This proves subset uniqueness, including distinctness of labels. Translation changes every length-\(s\) sum by the same amount. With one label translated to zero, any two equal subset sums on the other labels can be padded to equal length with zeros. Thus \(M=|G|\ge2^{n-1}\).

For the induction, the size-two case below order three is immediate. If \(0,h\) are labels with \(h\) of order two, drop \(h\) and project modulo \(\langle h\rangle\). A rival on the retained indices lifts with sum error \(0\) or \(h\). Append \(h\) in the first case and zero in the second. The first word retains the rival multiplicities and the second omits \(h\), so both contradict uniqueness. The quotient order is strictly below \(3\cdot2^{n-3}\). Induction gives an elementary abelian quotient with the nonzero projected labels a basis. Each retained label doubles into \(\{0,h\}\), and \(2x=h\) would equate \(x,x\) to \(0,h\). The labels generate by projection and inclusion of \(h\), and their \(n-1\) nonzero members form a basis since the order is \(2^{n-1}\).

It therefore suffices to exclude \(M<3\cdot2^{n-2}\) with distinct doubles. Two different unordered pairs with equal sums would either include a genuine two-element subset or be two doubles. Both possibilities are excluded. Rearranging a difference equality now gives uniqueness of every nonzero ordered difference.

## 2. Arrows and crossing

**CORRECT — PROVED.** `paper.md:31–57`. I checked the argument in the group itself, including the case where an occupied coset has just one mark.

After translating the center to zero, arrows have distinct inputs and distinct outputs. If zero is present, \(2b=0+2b\) as a pair-sum identity with \(2b\) a label rules out every nonloop arrow. For an anchor \(g\), the marks \(\sigma(S)-|S|g\) are distinct by padding. Cyclic succession within occupied cosets is a permutation, and the sum of its positive gaps is at most \(M\). With \(d=|T|-|S|\), the successor relation gives
\[
\sigma(T)-\sigma(S)=(m+d)g.
\]

For four distinct consecutive labels under doubling, the relative coefficients are \(0,1,3,7\). The integers \(0,\ldots,10\) have respective representations
\[
0,\ 1,\ 1+1,\ 3,\ 3+1,\ 3+1+1,\ 3+3,\ 7,\ 7+1,\ 7+1+1,\ 7+3.
\]
For \(12,13\) subtract \(7\), for \(14,\ldots,20\) subtract \(14\), and for \(21,22\) subtract \(21\). The resulting representations use at most five coins including the subtracted sevens. Thus a gap \(1\le m\le11\) permits payment of \(11-m\) in \(4-d\) slots for \(d\le0\), or \(11+m\) in \(4+d\) slots for \(d\ge1\). The change in integer coefficient sum guarantees different anchor multiplicities even for a full turn. This forces \(M\ge12\cdot2^{n-4}\), contradicting the strict hypothesis.

With eight arrows any cycle has length at most three and sum zero. There are enough distinct outputs off the cycle to split one for each deleted cycle label. The last split leaves a repetition. Thus a terminal arrow \(g\to2g\) exists with \(4g\notin A\). Orders one and two would involve zero, and order three would give a cycle.

On the other \(n-2\) labels the mean gap is below three. For \(m\le3\), if \(d\ge m-1\), the proposed replacement has \(m+1\) copies of \(2g\) and \(d-m+1\) copies of \(g\), with the required length and sum. Hence \(d\le m-2\). At \(m=1\), \(d\le-1\), and \(T\) padded with \(2-d\) copies of \(g\) rivals \(S\) with both anchors.

For \(m=2\), or \(m=3,d\le0\), the word in line 45 has length \(n+1-m\) and sum \(\sigma(A)\). Count original output occurrences separately in its two subset terms, even when the same label occurs in both. Splitting \(m-1\) such occurrences would contradict uniqueness. Consequently the two counts in line 47 sum to at most \(m-2\). For \(m=2\) both vanish, and for \(m=3\) both are at most one. Their two indicator expectations sum to at most \(2(k+1)2^{-k}\le14/64\).

For the remaining case \(m=3,d=1\), the displacement of \(Q\) from \(P\) is \(4g\), and \(P=\varnothing\) would put \(4g\) in the family. The support thus has size at least three. To justify the frequency bound, two distinct rows of equal displacement and size difference give equal-length, equal-sum words \(P+Q'\) and \(P'+Q\). Equality of multiplicities would identify the signed rows. Subset uniqueness forces both words to repeat, giving both crossings. Their containment-and-avoidance events are disjoint, as are their separation events in a uniform permutation. The ratio of the two probabilities for support size \(s\) is at most \(\binom{s}{\lfloor s/2\rfloor}2^{-s}\), at most \(3/8\) for \(s\ge3\). Therefore
\[
\mathbb E(4-m)_+\le14/64+3/8=19/32<1,
\]
whereas \(\mathbb E m<3\) implies \(\mathbb E(4-m)_+>1\). This proves Lemma 1.

## 3. Balanced rows

**CORRECT — PROVED, with one WRONG parenthetical instruction.** `paper.md:61–65`. Positive pairs are distinct because a fixed positive pair determines the negative pair by subset uniqueness. At a vertex of degree three, each incident negative pair must use the other two neighbors. Subtracting two displacements equates the doubles of two neighbors. Higher degree requires more than two negative labels.

**WRONG — PROVED.** Line 63 says “use an end edge of the longest path”. Take the four positive edges \(ab,bc,cd,ef\). For \(ab\), the negative pair \(ce\) misses \(ab\) and meets \(bc,cd,ef\). For \(cd\), the pair \(be\) works in the same way. The remaining edges after deleting either end edge are not pairwise disjoint. This is a counterexample to the choice of edge in the parenthesis.

Replace the parenthesis with “choose an edge whose deletion leaves three disjoint edges, using the middle edge in the three-edge path case.” For \(bc\), the negative pair must meet \(ab,cd,ef\), which requires three labels. For four isolated edges any edge works, and for a two-edge path plus two isolated edges either path edge works.

The other maximum-degree-two graphs with four edges are exhausted as follows.

- In a triangle plus a separate edge, two negatives choose the same separate endpoint. Canceling it and the common triangle vertex in the two displacements equates the doubles of the other two vertices.
- In two two-edge paths, the negatives for the first path use the opposite leaf and the second center. Subtraction equates the leaf doubles.
- In a four-cycle the opposite edges are forced as negatives. Subtracting adjacent displacements equates opposite doubles.
- In the path \(a,b,c,d,e\), the middle negatives are \(ad,be\). For \(ab\), the choice \(cd\) gives \(2a=2c\) on comparison with \(bc\), so \(ce\) is forced. Reflection gives \(ca\) for \(de\). Adding the end displacements and subtracting the middle ones yields \(a+b+d+e=4c\), a rival for a subset.

This proves the three-row limit.

**CORRECT — PROVED.** `paper.md:67–80`. In a marked order the only inversion of an original negative before an original positive is \(t,s\). Both crossings force any separating candidate to use \(t\) positively and \(s\) negatively. Its other signs on the six labels must agree with the original signs wherever used. A wholly internal candidate has rank three and swaps just \(s,t\), contradicting distinct doubles. Candidates cross both ways externally since they cannot have opposite signs at a shared internal position.

Given the internal order, the probability of separating a candidate with \(i,j\) external signs is
\[
\frac{\binom63}{\binom{6+i+j}{3+i}}.
\]
Indeed the first three internal positions and exterior positives form the initial block, with the other positions in the final block. Multiplication by \(\binom{i+j}{i}\) gives \(4/7\) at total one. Pascal’s identity gives the weighted recurrence in line 75, so the ratio stays at most \(4/7\). The exterior permutation bound therefore leaves conditional probability at least \(3/7\) of no separation.

For multiplicity, a marked row has two positives before \(l\), a negative at \(l\), a positive at \(r\), and two negatives after \(r\). Equal left endpoints would force each right endpoint later than the other, and reversal excludes equal right endpoints. For \(l_i<l_j\), crossing forces \(r_i=l_j\) or \(r_i>r_j\). In the latter case the only possible witnesses to the crossings are \(r_i\) positive in row \(i\) and negative in row \(j\), and \(l_i\) negative in row \(i\) and positive in row \(j\). In the touching case an intermediate row would have right endpoint both \(<r_i\) and \(\ge l_j=r_i\), and a later row could not cross row \(i\). Thus among four intervals the last two would have the same two prescribed positives and two prescribed negatives from the first two. The remaining ordered difference is unique, a contradiction. Multiplicity is at most three.

Interchanging the middle positions gives expected mark count \(u\). Hence \(3h\ge3u/7\), and the mass is at most
\[
\frac5{16}u+\frac{35}{128}(1-u-h)\le\frac{35}{128}.
\]

**CORRECT — PROVED using the sign enumeration below.** `paper.md:82–107`. Conditioning on core signs preserves both crossings outside the core between agreeing rows. For one rank-two row the nine allowed assignments come from three choices on each side. Residual size is at least two. A one-sided row is alone by crossing. A residual ordered singleton difference uses all four core positions, so its reverse at the same assignment would force equal doubles. Every other residual row reverses both signs, and stripping those signs leaves nonempty support with both crossings preserved. Thus the residual mass is at most \(1/4+(1/4)(1/2)=3/8\), giving \(1/16+9(3/8)/16=35/128\).

For two rows the two crossings save at least two positions among eight incidences. For three rows a position with \(s\le3\) incidences witnesses at most \(\lfloor s^2/4\rfloor\le s-1\) directed crossings. Thus six crossings save at least six of twelve incidences. This proves the core limit of six.

For core size at most five the largest bounds from the table are \(2/16+10/64=9/32\) and \(3/16+5/64=17/64\). On six labels a fully internal triple occupies its whole assignment. Any proper subset of that assignment gives it no mass and permits no other agreeing higher row by crossing. Two such triples sharing two positives would differ by reversing the remaining two signs, forcing equal doubles. Each position can occur in at most two positive triples, hence at most four triples occur. For three core rows the bound is \(3/16+11/128=35/128\). For two, the allowed two-subsets established below are distinct for different internal triples, so the bound is \(2/16+8/64=1/4\).

Finally, a rank-one row forces every other row to reverse its signs. Removing these signs doubles the displacement, which is nonzero since the original displacement is a difference of distinct labels with distinct doubles. Induction on the remaining labels gives \(1/4+(1/4)(1/3)=1/3\). This proves Lemma 2.

**CORRECT — COMPUTED.** `paper.md:96–105`, `programs/signs.py:6–48`, `output/signs.txt:1–7`. I fixed the first row to \((\{0,1\},\{2,3\})\) by relabeling, enumerated the remaining rows as unordered collections, and required full support, both crossings, and the swap exclusion. For each surviving family I tested all subsets by set difference and intersection, then deleted each member of every allowed triple in the six-position, two-row case. To recover labelled family counts I multiplied by \(\binom b2\binom{b-2}2/j\), since each family has \(j\) possible distinguished rows.

| Positions | Rows | Families | Maximum allowed assignments |
|---:|---:|---:|---:|
| 4 | 2 | 3 | 4 |
| 4 | 3 | 0 | — |
| 5 | 2 | 180 | 10 |
| 5 | 3 | 240 | 5 |
| 6 | 2 | 360 | 16 |
| 6 | 3 | 1,800 | 7 |

Every required triple had an allowed two-subset. Allowing swaps on four positions gives all \(\binom63=20\) triples of distinct positive pairs, since the negatives are their complements. The program’s opening comment about retaining all row permutations is inaccurate if read literally. It uses `combinations`, keeping each unordered family once. All tested properties are invariant under row order.

## 4. Mean exchange probability

**CORRECT — PROVED.** `paper.md:111–147`. Canceling the common portion of the two exterior subsets gives the stated displacement. Conversely flipping the prescribed signs gives the witness, unique by subset uniqueness. Hence the exchange probability is the sum of the masses, symmetric under reversal.

A match \(2b+u=2a+v\) gives the two helper incidences with ordered endpoints \((b,v),(a,u)\). Each incidence recovers its distinguished side by uniqueness of the doubled label. Thus \(\mathbb E j=2\mathbb E m\). For a helper \(2b+u=2c+a\), substitution gives \(a+u+\sigma(Q)=2c+\sigma(P)\). Since \(a\) is exterior to the row, the left word can repeat only through \(u\in Q\). Opposing helpers give \(a+b+u+v=2c+2c'\), forcing \(u=v\) and precluding an exchange. In one direction the arrow \(b\to a\) and all \(c\to u\) have center \(2b-a\), giving at most six helpers. In two directions each set is a singleton.

With no helpers the stated bounds follow from Lemma 2. Through size seven there are at most five exterior labels, so without a match the mass is at most \(3/16\). With a match, stripping the reversed pair leaves at most one rank-one row on three labels, giving \(5/16\). A match with helpers has just its own row and \(j=1\), since another row would reverse the forced sign.

For an unmatched pair with one helper direction, stripping the common signs preserves crossings. With \(j=1\) the residual size is at least three, giving \(3/16\) before stripping. For \(j\ge2\) the residual binomial probability is at most \(1/4\). At even size the largest eligible coefficient has imbalance two, starting at \(1/4\) and with successive ratio \(r(2r-1)/(2(r+1)(r-1))\le1\) for \(r\ge2\). At odd size use the average of the probabilities at imbalances two and four. Thus the bound before stripping is \(2^{-j}/4\le1/16\). The proposed right side for \(j=1\) without a match is \(7/32\) or \(49/192\), and for \(2\le j\le6\) it is at least \(1/16\). With a match and one helper it is \((B+D)/2\ge1/4\). Averaging cancels the correction. Through five, equality would require all pairs matched, impossible because then \(j\le1\) everywhere with mean two.

## 5. Complementary cuts and large sizes

**CORRECT — PROVED.** `paper.md:151–169`. Complementing the exchange within the exterior reverses the endpoints. Every ordered pair occurs on \(2^{n-2}\) cuts. A second pivot cannot be in the first pivot’s exterior subset, since cancellation would equate a subset and a repeated word. Thus a pivot count equals one plus the corresponding degree.

At a nonedge, if both opposite labels can be used in the respective representations, removing them leaves a length-\(n\) representation of the target. Uniqueness makes the remainders complementary subsets. Reinserting each deleted label must create a repetition by subset uniqueness, so the opposite endpoint is a pivot, a contradiction. At a fixed missing incidence each pivot determines its subset, hence its cut on that side. Its charge is at most the reciprocal of the pivot count, giving at most two in both orientations.

After subtracting the missing label \(a\), the image \(x-sa\) has minimum length \(s\). A shorter representation would allow padding with \(a\). Thus the image determines length and sum. A translated subset with the same value would contradict minimality if shorter, or subset uniqueness after padding the repeated word if longer or equal. The \(2^{n-1}\) excluded sums are distinct by the reduction. Summing the charge bound gives \(2n(M-2^{n-1})\).

**CORRECT — PROVED.** `paper.md:171–186`. Conditional on the cut, the endpoints are independent and uniform on the two parts. Summing incident degrees gives \(\mathbb E D'=nt\) conditionally, and summing over edges gives \(\sum d_v^2/(kl)\ge nt^2\). Thus the nonedge denominator has expectation at most \(1-R+nR-nR^2\). Cauchy–Schwarz on the nonedges and Lemma 4 give the displayed two-sided inequality. The derivative of the difference in line 183 is \(-2(n-1)+(3n-1)R<0\) on the claimed interval. At \(9/32\) the difference is \((115n-2001)/2048\), with numerators \(-46,69,184\) at \(17,18,19\). The analytic argument starts at precisely the stated integer boundary.

## 6. Degree bounds and conclusion

**CORRECT — PROVED.** `paper.md:190–208`. For a fixed row the cost is nonincreasing in the opposite degree, so taking the last \(l-x_i\) sorted entries gives a lower bound. Both orientations hold simultaneously. Allowing nongraphical lists enlarges the minimization domain. For the larger sizes the relaxed cost is linear in the column proportions at fixed row list. Three positive weights admit a nonzero perturbation preserving mass and mean. Choose the nonincreasing-cost direction and continue until one vanishes. Iteration gives the two-degree interpolation. Rounding down preserves a lower bound. The full graph costs \(\lambda kl\ge kl\), so its omission is harmless. In a saturating matching every nonedge has maximum endpoint degree one. The two initial bounds and the cutoff by nonnegative residual cost are therefore valid.

**CORRECT — COMPUTED.** `paper.md:208–221`, `programs/cuts.py:6–66`, `output/cuts.txt:1–16`. I enumerated every sorted smaller-side list without an edge cutoff. Through ten I grouped all opposite lists by equal sum and evaluated both costs. For eleven through seventeen I constructed the lower convex hull of \((j,(l+1)!f(j))\) by increasing \(j\), deleting a middle point whenever successive slopes failed to increase. I evaluated the hull segment containing \(e/l\), multiplied by \(l\), and floored in scaled units. This includes integral means and full lists. All individual bounds agreed with the saved output.

| \(n\) | \(\Delta_n\) | \(n\) | \(\Delta_n\) | \(n\) | \(\Delta_n\) |
|---:|---:|---:|---:|---:|---:|
| 3 | \(3/2\) | 8 | \(40\) | 13 | \(67951/15\) |
| 4 | \(0\) | 9 | \(209\) | 14 | \(34951/3\) |
| 5 | \(0\) | 10 | \(2207/3\) | 15 | \(281443/10\) |
| 6 | \(14/3\) | 11 | \(2255/6\) | 16 | \(940016/15\) |
| 7 | \(35\) | 12 | \(1396\) | 17 | \(1378649/10\) |

Unit weight at four gives \(-2\). At eight the four bounds are \(11/3,20/3,26/3,28/3\). Their weighted sum is \(2056\), so the lower bound is \(2056-3584(9/32)=1048\). For \(M\le191\) the upper bound is \(16(191-128)=1008\).

**CORRECT — PROVED using the computations.** `paper.md:223–229`. Integrality gives \(M\le3\cdot2^{n-2}-1\). Lemma 4 bounds the cost above by \(2n(2^{n-2}-1)\), while the degree calculation bounds it below by that amount plus \(\Delta_n+\lambda T(B-R)\). This addition is positive at every size from three through seventeen, using strictness at four and five. The large-size argument covers the rest.

The minimum example consists of zero and the \(n-1\) binary basis vectors. Each vector must occur an odd number of times, leaving exactly one zero. For the second order take \(0,1,3\) in the cyclic factor of \((\mathbb Z/2)^{n-3}\times\mathbb Z/6\) and the \(n-3\) binary basis vectors with cyclic coordinate zero. An extra binary pair leaves only one cyclic slot, which cannot give \(4\). Otherwise three cyclic entries sum to \(4\bmod6\), hence to \(4\) as integers since their sum lies in \([0,9]\). The only triple is \(0,1,3\). This also covers \(n=3\). The title, opening statement and conclusion agree.

## 7. Reproduction and examples

**CORRECT — COMPUTED.** `paper.md:233`, `programs/words.py:14–94`, `output/words.txt:1–35`, `README.md:7–15`, `run_checks.sh:1–14`. My independent program used a group addition table and nondecreasing index words. It tested 37, 1,115 and 68,927 zero-containing candidates respectively at sizes three, four and five over all listed groups. It reproduced every survivor count. For survivors with distinct doubles I grouped repeated representations by sum and length to recover pivots, checked complementary adjacency and evaluated both inequalities directly. These survivors numbered six in \(\mathbb Z/7\) and forty in \(\mathbb Z/15\), with none elsewhere in the lists. The order-24 counts were \(0,200,1120\) for \((24),(2,12),(2,2,6)\).

For size eight write \(e_1,\ldots,e_5\) for the binary units with cyclic coordinate zero and \(c_i=(0,i)\). In each of the \(\binom{15}{8}=6435\) word searches the target word was \(c_0,c_1,c_t,e_1,\ldots,e_5\). The complete additional representations were as follows.

| Modulus | \(t\) | Total hits | Additional word |
|---:|---:|---:|---|
| 6 | 3 | 1 | None |
| 5 | 3 | 2 | \(c_3,c_3,c_3,e_1,\ldots,e_5\) |
| 6 | 2 | 2 | \(c_1,c_1,c_1,e_1,\ldots,e_5\) |

All nine manifest hashes matched. I ran the three supplied Python programs separately with assertions enabled and compared their complete standard output to the saved files. All three matched.

## What failed and what I did not check

**WRONG — PROVED.** The end-edge instruction at `paper.md:63` fails on \(ab,bc,cd,ef\) as shown above. Choosing \(bc\) repairs it. The comment at `programs/signs.py:1` also overstates the permutations enumerated. Neither issue changes a bound or a computed result.

**OPEN — Scope of review.** I checked the source question and the cited cyclicity restrictions, including the use of cyclicity to bound preimages of a doubled difference. I did not independently verify the entire cyclic classification or its formalization. [Renneson, §§4, 7–8](https://hexagonmath.org/pdf/2612.01482v1)

I did not audit the search history in `paper.md:235`, repeat the source’s exhaustive searches, enumerate orders \(129\)–\(191\) individually, classify equality at the second order, or formalize the proof. I did not execute the shell wrapper in the read-only release directory because it creates a temporary directory there. I verified its manifest and program-output comparisons separately.
