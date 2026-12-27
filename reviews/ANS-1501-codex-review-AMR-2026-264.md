# Independent referee report — Triple rendezvous in binary automata with two permutation cycles or a letter of minimum rank, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-264](../papers/triple-rendezvous-two-cycles/paper.md) in a separate session of the same kind of system as the author. The reviewer found the theorems correct and reproduced the eleven-state census. A later check found a gap in the case of two missing rotation positions in Section 2.3. A further separate OpenAI Codex session checked the replacement rotation argument. The full revision, including the Zhang and Perera attributions, was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `89ecc32e30884e273a4c536272806290db27e11d263ed6a5736ec937f03cfc11`.

CORRECT

**PROVED — CORRECT.** Theorem 1, its corollary, and Theorem 2 hold as stated. The proof covers the boundary \(m=2l-1\), including the final rotation that costs one letter more than the general estimate allows. The singular-letter argument in Theorem 2 also works when the successive difference vectors are independent.

**COMPUTED — CORRECT.** I independently reproduced every row of the eleven-state census. Among 6,386,400 marked completions passing the rotation test, 997,056 synchronize, 5,289,028 avoid a triple through length 14, and **zero satisfy both conditions**. I also reproduced the six-state counts and maxima, the controls, and the construction checks. The distributed verification script passed in a working copy.

**OPEN.** The unrestricted binary maximum for all \(n\ge6\) remains unresolved by this paper. The scope stated at lines 17–37 and 201 agrees with the proofs and computation.

Line references below are to `paper.md`, version 1, unless a program is named.

## 1. Question, sources, and scope

**PROVED — CORRECT, lines 9–15, 37, 196–197.** The starting triple consists of distinct states, the destination is free, words act from left to right, and the maximum in the question ranges over synchronizing binary automata. The source imposes no strong-connectivity hypothesis on the conjecture. I checked the definition, Theorem A, Conjecture 7.1 on page 8, the supplementary scope table, and Theorem B against [Enkai Zhang, arXiv:2609.19173v2](https://arxiv.org/pdf/2609.19173). Theorem B gives the two stated finite ranges, starting at \(n=3\) for the unrestricted class and \(n=6\) for the permutation plus rank-\((n-1)\) class. The supplementary scope table specifies the additional rank and involution restrictions outside the circular background.

The second source announces the bound used in line 37. Substituting \(n=3r\) gives
\[
\left\lfloor\frac{9r-1}{2}\right\rfloor
=4r+\left\lfloor\frac{r-1}{2}\right\rfloor .
\]
I checked this comparison against [Praveen Perera’s record and abstract](https://aixiv.online/abs/2612.07581). The linked Zenodo PDF was inaccessible through the reader.

**PROVED — CORRECT, lines 17–35.** The separate injectivity assumption applies to all three alternatives of Theorem 1. The corollary restricts both maxima to the stated cycle lengths. Theorem 2 allows an arbitrary second letter in its first and third rows. Theorem 3 retains separate injectivity and synchronization. These quantifiers agree with the arguments below.

## 2. Theorem 1

### Pair reduction, rotation, and equal lengths

**PROVED — CORRECT, lines 41–51.** A reset merges every pair. Conversely, if every pair is mergeable, choose two distinct states of the current image and append a word merging them. Each iteration strictly reduces the image size until one state remains.

Since \(a\) is injective separately on \(A,B\), each fibre has size at most two, and every double has one preimage on each cycle. Counting inputs and occupied outputs gives
\[
x+y=h_A+h_B=n-\mathop{\mathrm{rank}}\nolimits(a)=d.
\]
Synchronization rules out \(d=0\). For any collision \(pa=qa\), the pair \(P_j=pb^{-j},Q_j=qb^{-j}\) merges under \(b^ja\). If the weights at the two endpoints total at least three with both occupied, the corresponding original states supply a triple. In particular the cost starting with \(a\) is \(j+2\). The more general prefix \(ab^i\) and a merger of length \(s\) cost \(1+i+s\).

**PROVED — CORRECT, lines 55–59.** When \(m=l\), the \(m\) pairs obtained by rotating one collision partition \(Q\), and all merge within \(m\) letters. If \(T_3>2m+1\), every word of length at most \(m+1\) therefore leaves at most two tokens on each pair. The total forces equality throughout. The \(m\) equations have disjoint supports and rank \(m\) in \(2m\) variables.

For completeness, let \(V_j\) be the affine span of the word images of the initial vector through length \(j\). Each letter maps \(V_j\) into \(V_{j+1}\). If \(V_j=V_{j+1}\), all further images belong to \(V_j\). Otherwise the dimension grows by at least one. Starting at zero, \(m+1\) strict increases are impossible inside dimension \(m\). A reset puts all \(2m\) tokens on one state, violating balance. Thus \(T_3\le2m+1\), and \(2m+1\le\lfloor8m/3\rfloor\) for \(m\ge3\).

### One collision and unequal lengths

**PROVED — CORRECT, lines 63–65.** Assume \(T_3>D\). If the unique double is short, its first two encounters with the short collision input have distinct long partners because \(l<m\). At most one partner is a hole. The cost is at most \(2l+1\le D\), using \(m\ge l+1\).

If the double is long, its first encounter at \(t<m\) forces \(Q_t=h\), since \(m+1\le D\). Thus the hole is short. For \(l<m\le2l-2\), \(m\) is not divisible by \(l\), so the next encounter has an occupied partner. Its cost is at most \(2m+1\le D\), the latter inequality following from \(4l-2m\ge4\). At \(m=2l-1\), \(D=2m\), and \(t+m+2>2m\) forces \(t=m-1\). The outstanding cases have \(x=1>h_A=0\), as required for §2.3.

### Excess of long doubles

**PROVED — CORRECT, lines 69–83.** Put \(F=B\cap a(A)\) and \(R=A\setminus a(A)\). Injectivity gives \(|F|=|R|=v\). If \(v=0\), both letters permute \(A\), precluding a reset. Also \(Z_B\subseteq F\) and \(H_A\subseteq R\).

For distinct \(u,w\in A\), the \(x\) rotations putting a long double at \(u\) give distinct positions \(wb^{-i}\). At most \(h_A\) are holes. Thus at least \(x-h_A\) shifts give total weight at least three on the pair. This is the precise upper-count interpretation of “only \(h_A\) of which are holes” at line 77. For clarity, “at most \(h_A\)” would express the inequality directly.

If \(Q_j\in F\) and \(P_j\notin R\), their distinct preimages in \(A\) form such a pair. The word \(ab^iab^ja\) then costs at most \(m+j+2\). Consequently
\[
0\le j\le D-m-2,\quad Q_j\in F\quad\Longrightarrow\quad P_j\in R.
\]
With two good shifts, the smaller is at most \(m-2\), extending the range by one.

**PROVED — CORRECT, line 85.** For \(m\ge2l\), \(D\ge m+2l\). The first \(2l-1\) positions have distinct long partners and contain at least \(2v-1\) short hits, by dropping one position from two full short turns. Hence \(2v-1\le v\), so \(v=1\). The omitted position must hit \(F\), fixing \(qb\) and therefore \(q\) for every collision. Each short input participates in at most one collision, so \(d=1\). This includes \(l=1\).

**PROVED — CORRECT, line 87.** At \(m=2l-1\), \(n\ge6\) implies \(l\ge3\), and \(D=2m\). The implication covers \(0\le j\le2l-3\). Dropping two positions gives \(2v-2\le v\).

- For \(v=2\), both omitted positions must hit \(F\), so \(F=\{qb,qb^2\}\). In a cycle of length at least three, exactly one member of this set has its successor in the set. This fixes \(q\), giving \(d=1\).
- For \(v=1\), a short double would occupy the sole position of \(F\). Its two appearances by \(2l-1\) would require two distinct long holes, since \(2l+1\le2m\). This contradicts \(h_A\le1\). Thus \(y=0\).
- If \(x-h_A\ge2\), the improved shift bound covers \(j=2l-2\). The single omitted position \(qb\) must be in \(F\), again forcing \(d=1\), inconsistent with \(x\ge2\).
- Hence \(h_B=x-h_A=1\). Each long double occurs at a unique \(j\in[0,m-1]\) for a fixed collision. Its short partner must be the unique hole. At \(j+m\) the partner changes because \(m\equiv-1\pmod l\). Avoidance implies \(j+m+2>2m\), hence \(j=m-1\). Only one long double is possible, giving \(d=1\).

**PROVED — CORRECT, lines 89–91.** In both ranges, \(x=1,\ y=h_A=0,\ v=1\). Write \(F=\{c\}\), \(ua=c\) with \(u\in A\). The first \(j_0<l\) with \(Q_{j_0}=c\) is in the implication range, including when \(m=2l-1\) because \(l-1\le2l-3\). Thus \(P_{j_0}\) is the only member of \(R\). At \(j=j_0+l\) the long partner differs and has an \(A\)-preimage \(w\ne u\). The two rotation costs from \(z\) to \(u,w\) are distinct, so their minimum is at most \(m-2\). The other endpoint is occupied. This gives cost at most \(m+2l\), sufficient for \(m\ge2l\).

At \(m=2l-1\), \(j\le m-1\) already gives cost at most \(2m\). If \(j=m\), §2.2 forces \(p=zb^{m-1}\ne z\). The images of \(u,w\) are \(c,p\), respectively, whereas \(pa=z\). Thus neither input is \(p\). Two distinct costs in \([0,m-2]\) have minimum at most \(m-3\), giving \(m-3+m+3=2m\). This closes the last case without an extra letter.

## 3. Attainment and the corollary

**PROVED — CORRECT, lines 93–102 and 23.** The exceptions in lines 98–99 agree with Zhang’s table (2) at \(k=0\). The long inputs have image \((A\setminus\{A_{m-1}\})\cup\{B_{r-1}\}\); the short inputs have image \(\{A_0,A_{m-1}\}\cup\{B_1,\ldots,B_{r-2}\}\). Each list is injective, their intersection is \(\{A_0\}\), and \(B_0\) is missing. Thus both conditions 1 and 3 apply. [Zhang, §§3–5](https://arxiv.org/pdf/2609.19173#page=3)

**PROVED — CORRECT, lines 104–106.** A mixed orbit has size \(2r\) and constant offset, exhausting that offset. For a long pair with gap \(g\le r\), the input \(m-1-g\) is at least \(r-1>p\). At gap one its image is \(A_{r-1}\), otherwise \(A_{m-g}\), giving offsets zero and \(g-1\) with \(B_{r-1}\). A short pair rotated to include \(B_{r-1}\) yields a long or mixed pair. Offset one yields \(\{A_0,A_{m-1}\}\).

For \(\delta=2,\ldots,r-1\) the first route gives \(\{A_0,A_{r-\delta}\}\), hence offset \(r-1-\delta\). For \(2\le\delta\le r-2\) the second route gives \(\{B_{r-1-\delta},A_{m-1}\}\), hence offset \(r-\delta\) in the first route’s domain. Composition gives \(\delta-1\). The endpoint \(r-1\ge2\) goes to zero directly. For \(r=2\) the base offsets suffice, and for \(r=3\) the only additional offset is two. Every pair is mergeable.

**PROVED — CORRECT, lines 108–125.** The labels agree with Zhang’s equation (3) for \(k=0\). Rotation preserves each type and lowers the label by at most one. Under \(a\), the four aligned exceptions give the merger at \(p\), two long pairs of labels \(3r-1,4r-1\), and the fixed pair at \(m-1\). A short pair acquiring \(A_0\) cannot be aligned because \(B_0\) is missing. One acquiring \(A_{m-1}\) cannot supply \(B_{r-1}\) from a short input.

For short output indices \(1,\ldots,r-2\), all aligned preimages are aligned. At short index \(r-1\), the required input \(A_{m-1}\) can be paired with \(B_{r-1}\) or \(A_{m-2}\). The latter gives the unique ordinary entry, decreasing the label from \(m+1\) to \(m\). An ordinary pair entering \(B\) has sole long index \(m-1\), so the drop is one. In an ordinary-to-ordinary transition a least long index other than \(m-1\) has long image of index at most one greater. If the sole long state leaves, its replacement has index at most \(m-1\). These checks cover the empty middle index range at \(r=2\).

A first collision leaves \(A_0\) with a partner other than \(B_0\), requiring at least \(2m-1\) further steps. The stated witness has length \(1+(m-2)+1+(m-1)+1=2m\). At \(r=2\), explicitly,
\[
a=(0,2,1,5,0,3),\qquad b=(1,2,3,0,5,4).
\]
The triple \(\{0,2,4\}\) reaches \(\{0,1\}\), then \(\{2,3\}\) under \(b^2\), then \(\{1,5\}\) under \(a\), then \(\{0,4\}\) under \(b^3\), then \(\{0\}\) under \(a\). For \(r\ge3\), \(A_0a=A_1\) supplies the third input as stated. Both restricted maxima are therefore \(4r\).

## 4. Theorem 2

**PROVED — CORRECT, lines 25–33, 129–133.** A fibre of size at least three gives \(T_3=1\). Otherwise rank is at least \(\lceil n/2\rceil\). At the prescribed rank the even fibres are all pairs. Appending \(a\) to any word through length \(r+1\) under the assumed delay forces all pair sums to be two. The resulting dimension is \(2r-r=r\). At odd order the \(r+1\) occupied outputs of \(a\) must remain distinct through \(wa\), since rank at most \(r\) would force a triple in \(awa\). Consequently the indicator of \(Qa\) evolves under \(w\) to meet every fibre exactly once. The dimension is \(2r+1-(r+1)=r\). In both cases the affine argument excludes a reset.

**PROVED — CORRECT, lines 135–145.** Under \(T_3>r+1\), all words through length \(r\) give balance. The successive differences \(M^je\), \(0\le j<r\), belong to \(U\). If the first dependent iterate is \(M^ke\), its predecessor span is invariant, hence contains all later iterates.

In the independent case, \(M^je\) for \(1\le j<r\) are \(r-1\) independent vectors vanishing at the holes of \(b\). In \(U\) each pair has one free coordinate, so the holes meet at most one pair. Singularity supplies a hole, and balance gives its mate weight two. Thus \(e\) is a signed unit difference. Its successive nonzero images in \(U\) are differences supported on single pairs, each new support distinct by independence. The first \(r-1\) input pairs therefore cover the complement of the hole pair bijectively. The last pair must supply both preimages of the double. This proves \(M^re=0\).

The comparison for \(M^jf\) uses lengths \(j+2\le r+1\). The nonzero invariant span \(W\) has room for at most \(r-1\) strict increases in \(U\). At the first redundant iterate of \(f\), the current span is invariant since all earlier generators map into it. Now
\[
M^j\mathbf1-\mathbf1=\sum_{i=0}^{j-1}M^ie,\qquad
M^jM_a\mathbf1-\mathbf1=\sum_{i=0}^{j-1}M^ie+M^jf
\]
belong to \(U\) for every \(j\). A balanced input to \(a\) always gives \(M_a\mathbf1\). Induction at the last \(a\) proves universal balance, impossible for a reset.

**PROVED — CORRECT, lines 149–157.** For the singular construction the extra pair maps to \(A_{r-1}\) and stays there, giving weight two on that pair, while the other states are permuted. From \(S\) the cycle of length \(2s-1\) replaces exactly the initial \(j\) long entries by their mates for \(j<s\). At \(j=s\) the moving part contains \(B_0,B_2,\ldots,B_{s-1}\), alongside fixed \(A_0\) and the extra \(A_{r-1}\) when present. Thus pair zero has both members and pair one has neither. The restriction of \(b\) to the support after \(a\) and its subsequent rotations is injective, including the single occupied extra state. Hence a run of \(b\)’s cannot create an earlier triple. The first successful gap requires \(s\) rotations, giving \(s+2\).

On \(S\), the map \(b^sa\) doubles \(A_1\) and omits \(A_2\). Every proper nonempty cyclic subset has a member followed by a nonmember. A rotation places this boundary at \(A_1,A_2\); the inverse image gains one state. Iteration constructs a reset. This includes \(s=2,r=3\) in the singular family.

**PROVED — CORRECT, line 161.** The singleton is \(r\). Each interval \([j,j+r]\), \(0\le j\le r\), contains \(r\) and cannot contain both members of a pair separated by \(r+1\) in the linear ordering. Its size forces a transversal. All such gaps preserve the largest weight after the next \(a\). At \(j=r+1\) the rotated support is \(\{r+1,\ldots,2r,0\}\); \(0,r+1\) collide, forcing rank at most \(r\). Any shorter putative witness has all its internal gaps at most \(r\). For synchronization, take the shorter directed separation \(k\le r\), rotate to \(\{0,k\}\), cycle \(k\) to \(r\) by \(a\), and apply \(b^{r+1}a\). Both states then map to zero.

## 5. Finite verification

**PROVED — CORRECT, lines 35, 165–170.** Marking one collision and conjugating by independent rotations preserves both letters’ word actions up to relabelling, with \(b\) fixed. Every eligible map has a normalized representative. The remaining matched inputs can be chosen and paired in
\[
\binom{m-1}{d-1}\binom{l-1}{d-1}(d-1)!
\]
ways. Assigning double outputs and holes contributes \(\binom{11}{d}d!\binom{11-d}{d}\). The remaining \(11-2d\) inputs biject to singleton outputs. A final collision produces a triple exactly when one input has weight two and the other positive. This gives the 13 rotations \(0,\ldots,12\) inclusive. Rank eleven is impossible for synchronization, rank ten falls under Theorem 1, and \(d\le l\) exhausts the remaining splits.

**COMPUTED — CORRECT, lines 173–187.** My independent `independent.cpp` chose disjoint output sets \(Z,H\) first. For each input \(i\) I formed two 13-bit masks recording \(ib^{-j}\in Z\) and \(ib^{-j}\notin H\). A mixed edge was allowed exactly when neither endpoint’s double mask intersected the other’s occupied mask. I enumerated size-\(d\) matchings containing \((0,m)\) in this graph, then all assignments and completions.

For each completed map I computed the shortest merger distances of all 55 unordered pairs in one breadth-first search. Seed every collision pair at distance one. For a reached \(\{x,y\}\) and either letter, insert every distinct pair in the product of the two inverse fibres at distance one greater, on first discovery. These are exactly the reversed pair transitions. Synchronization requires all 55 distances finite. Avoidance requires every occupied pair containing a double to have distance greater than 13, allowing infinity. This tests the two properties separately.

| \(m\) | \(d\) | Patterns | Pass rotation | Completions | Avoid through 14 | Synchronizing | Both |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 2 | 79,200 | 0 | 0 | 0 | 0 | 0 |
| 6 | 3 | 6,652,800 | 0 | 0 | 0 | 0 | 0 |
| 6 | 4 | 66,528,000 | 0 | 0 | 0 | 0 | 0 |
| 6 | 5 | 39,916,800 | 86,400 | 86,400 | 86,400 | 0 | 0 |
| 7 | 2 | 71,280 | 24 | 120,960 | 0 | 115,200 | 0 |
| 7 | 3 | 4,989,600 | 396 | 47,520 | 288 | 38,016 | 0 |
| 7 | 4 | 33,264,000 | 100,800 | 604,800 | 604,800 | 0 | 0 |
| 8 | 2 | 55,440 | 120 | 604,800 | 1,060 | 518,400 | 0 |
| 8 | 3 | 2,328,480 | 14,472 | 1,736,640 | 1,693,440 | 43,200 | 0 |
| 9 | 2 | 31,680 | 632 | 3,185,280 | 2,903,040 | 282,240 | 0 |
| **Total** | | **153,917,280** | **202,844** | **6,386,400** | **5,289,028** | **997,056** | **0** |

All ten rows matched `output/census.txt`. The number failing both tests is \(6,386,400-5,289,028-997,056=100,316\). In particular, nonsynchronization alone would misclassify those completions. Theorem 3 follows with the stated multiplicity convention.

**PROVED — CORRECT, lines 189–190 and program logic.**

- `census.cpp:21–75,83–166` starts at depth one and expands through depth 13, detecting preimages through depth 14. A singleton reached later has all its continuations available from a depth-zero singleton. The pair queue has room for all 55 pairs. Full-set search is independent of the avoidance result. The pattern counter uses \((11-d)!/(11-2d)!\), exactly the number of ordered double assignments times hole choices for a fixed double set.
- `forward.cpp:14–63,65–136` uses the marked mixed collision as an accepting orbit. Since \(\gcd(m,11-m)=1\), every mixed pair rotates to it. Separate injectivity prevents an internal pair from mapping directly to the diagonal. The same-cycle gap orbits and their outgoing edges therefore suffice. The forward search starts after one letter and checks 13 further letters, with all double–singleton and double–double starts. Permuting the short inputs after the marked one enumerates all remaining matchings.
- `check.py:7–61,64–145` starts from every triple, retains pairs after a reduction, and checks synchronization separately. The large-order reverse pair test includes diagonal targets. The construction arrays and parameter ranges agree with the text.

**COMPUTED — CORRECT, line 192.** My `small.py` used inverse images from all singletons for \(T_3\) and repeatedly removed pairs having a letter leading outside the current set of potentially unmergeable pairs. At stabilization every remaining pair stays distinct under every word. The empty remainder is equivalent to synchronization.

I verified the Zhang, unrestricted even, and odd constructions for \(2\le r\le30\), and the singular even construction for \(3\le r\le30\), including the specified Zhang triple and word. The six-state enumeration gave the following results.

| Cycles | Maps tested | Synchronizing | Maximum \(T_3\) |
|---|---:|---:|---:|
| \(3,3\) | 14,400 | 11,340 | 6 |
| \(4,2\) | 10,800 | 7,808 | 8 |
| \(5,1\) | 4,320 | 3,000 | 6 |

I obtained the four saved control results in order as \((\mathrm{true},8)\), \((\mathrm{false},\infty)\), \((\mathrm{true},2)\), and \((\mathrm{true},14)\). For the last example, on states \(0,\ldots,10\) in order, the complete maps are
\[
\begin{aligned}
a&=(1,9,3,4,2,8,7,9,5,10,0),\\
b&=(1,2,3,4,5,0,7,8,6,9,10).
\end{aligned}
\]
The cycles of \(b\) have lengths \(6,3,1,1\). A forward search gave the triple \(\{1,3,7\}\) and length-14 word `aaaabaaababbaa`, ending at 9. A reset to 9 is `aabbabababaabbbaabbabababbaaaabbabababbaaaabbabababbaa`. The inverse search excluded shorter triple witnesses.

**COMPUTED — CORRECT, release checks.** I copied the release into the working folder and ran `run_checks.sh` there. All ten manifest entries verified, both C++ programs and the Python checks reproduced the saved outputs, and the script exited successfully. The two census outputs agreed row by row.

## 6. What failed and what I did not check

**COMPUTED — Expected failures, line 192 and `check.py:93–106`.** The four negative controls rejected the claimed values as intended. The six-state Zhang example takes eight letters, two permutations cannot synchronize or merge a triple, the early-collision example takes two letters, and the odd example at \(r=3\) takes six. An initial comparison script used an unsupported Python `zip` keyword. I reran it with explicit length checks and verified all ten rows and totals.

**OPEN — Limits of this review.** I could not access the linked Perera PDF and checked only the announced bound. I did not reproduce Zhang’s full census, audit the supplementary position cases, verify the authors’ search history, or formally mechanize the proofs. My exhaustive enumerations covered the six-state maps and the normalized eleven-state patterns and completions specified above. I did not enumerate the unrestricted eleven-state class or larger orders.
