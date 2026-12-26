# Review of a working note for AMR-2026-079: exact thresholds for locating-dominating sets

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in Japanese for [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md) that is not published; the numbers of lines, sections and statements refer to that note. The corrections were made, and the English text was written afterwards; see [ANS-719](ANS-719-codex-079-manuscript.md). The programs and result files of the reviewer are not included. In this copy the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `47b5857aee101e472164e1d8ae8f9a98d8c4f5d93817687f318e3e95915da6e2`.

**Verdict:** Theorems A, B and C are **PROVED**, with finite computation used in Theorem A as stated. I found no counterexample. The note needs one arithmetic correction, clearer details in two construction arguments, and a citation for Lemma 1.

The submitted `run_checks.sh` completed with exit status **0** and `ALL CHECKS PASSED`. Its output matched the frozen output.

| Requested item | Verdict |
|---|---|
| 1. Theorem A, including the exceptional leave and small degrees | **PROVED**, computer-assisted in the stated finite range; one auxiliary sentence **NEEDS FIX** |
| 2. Exchange lemma | **PROVED**; its existence conclusion is already known |
| 3. At most \(4\delta\) unclean points | **PROVED** |
| 4. Theorem B and connectedness | **PROVED**, with details supplied below |
| 5. Theorem C | **PROVED** |
| 6. Programs | **ADEQUATE** for the successful suite; standalone failure status **NEEDS FIX** if these drivers are intended as pass/fail tests |
| 7. Literature | A source for Lemma 1 was found; broader priority remains undetermined |

Line references are to frozen `NOTE.md` unless another file is named.

**Independence limitation:** I read the submitted proof before completing my derivations, so this is an informed referee audit rather than a fully independent derive-before-reading review. My graph realization and definition checker were independently written. Three additional constructions were also independent of the submitted constructors.

## 1. Theorem A

### 1.1 The lower bound and the arithmetic correction

**PROVED — lines 39–41, after the following correction.**

Line 41 says that at \(n=L\), the slack is zero when \(d\not\equiv0\pmod3\), and two when \(d\equiv0\pmod3\). The correct statement is
\[
s=F(d,L)=2d-2,\qquad
\delta=
\begin{cases}
0,&d\equiv1\pmod3,\\
2,&d\equiv0,2\pmod3.
\end{cases}
\]

For example, \(d=8\), \(L=46\), \(s=14\), and
\[
\delta=10\cdot14-3\cdot46=2.
\]
Thus the residue statement as written is **FALSE**, but the correction preserves the proof: for every \(d\ge6\),
\[
4\delta\le8<2d-2.
\]

The clean-point argument proved in Section 3 below therefore excludes \(s=2d-2\) at \(n=L\).

Also, \(L\) is even. With the inherited convention that \(n_0(d)\) itself must be even for odd \(d\), failure at \(L\) gives precisely the required lower bounds:
\[
n_0(d)\ge L+1\quad(d\text{ even}),\qquad
n_0(d)\ge L+2\quad(d\text{ odd}).
\]

### 1.2 Even \(s\)

**PROVED — line 45.**

Here \(s\ge2d\). With \(H\) a perfect matching, the number of outside traces is
\[
N=n-s=\frac{(d-1)s-\delta}{3}.
\]
Consequently
\[
N\le\frac{(d-1)s}{3}\le\frac{s(s-2)}6,
\]
which implies \(N\le D(s)\) for even \(s\).

After applying Lemma 1, the average triple degree is
\[
d-1-\frac{\delta}{s}.
\]
Since \(0\le\delta\le d+3<s\), every degree is \(d-1\) or \(d-2\), and the total deficit is \(\delta\).

No matching edge needs to be forbidden inside a triple. A detector has a singleton detector neighbourhood, and a trace of size at least three automatically satisfies its mixed DET:LD condition.

### 1.3 Ordinary odd \(s\)

**PROVED — lines 46–47.**

The initial number of triples is
\[
N'=n-s+1=\frac{(d-1)s-\delta+3}{3}.
\]
For \(\delta=2\), balancing gives one point of degree \(d\), with every other point of degree \(d-1\). For \(\delta\ge3\), every degree is at most \(d-1\).

Deleting disjoint triples labelled
\[
\{1,3,z\},\qquad \{0,2,4\}
\]
does exactly what is required:

- it removes every occurrence of \(13,02,24,04\), because each pair occurred at most once;
- the five path vertices have remaining triple degree at most \(d-2\);
- if \(z\) was the degree-\(d\) point, its remaining degree is \(d-1\);
- after including the special pair \(04\), the remaining incidence deficit is \(\delta-2\).

The existence of the disjoint second triple should be stated explicitly. In the hand-proof range, the available number of triples exceeds \(7d+11\), whereas the triples meeting any fixed triple number at most \(3d\). Hence a disjoint triple exists. The finite cases are covered by computation; the Fano-plane obstruction at \(d=4,n=13\) is correctly identified.

The packing-number inequalities in line 47 are correct. At \(s=2d-1\):

- if \(3\nmid d\), then \(s\equiv1,3\pmod6\), \(\delta\equiv0\pmod3\), and \(\delta\ge3\);
- if \(3\mid d\), then \(s\equiv5\pmod6\), \(\delta\equiv1\pmod3\), and the ordinary construction works for \(\delta\ge7\).

This leaves exactly the \(\delta=4\) case addressed next.

### 1.4 The case \(s=2d-1,\ \delta=4,\ d\equiv0\pmod6\)

**PROVED — line 48.**

Admissibility excludes odd \(d\) in this case. Indeed, if \(d\equiv3\pmod6\), then
\[
n=\frac{(d+2)(2d-1)-4}{3}
\]
is odd.

Take \(D(s)-1\) triples and balance their degrees. Their degree sum is
\[
s(d-1)-7.
\]
Since \(s\ge11\), exactly seven points have degree \(d-2\), and all others have degree \(d-1\).

The leave degree at a point is
\[
s-1-2r(v).
\]
It is therefore two at those seven points and zero elsewhere. The leave is consequently \(C_7\) or \(C_3\cup C_4\).

For the \(C_7\) case, use the cyclic order
\[
(0,2,4,x,1,3,y)
\]
and add \(A=\{0,4,x,y\}\). The unused pairs \(4x\) and \(y0\) are disjoint. Every three-subset of \(A\) contains one of them, so \(A\) contains no existing triple.

For \(C_3\cup C_4\), use
\[
C_4=(0,2,4,m),\qquad C_3=(1,3,k),
\]
and add \(A=\{0,4,m,k\}\). Every three-subset except possibly \(\{0,4,k\}\) contains an unused pair. The role of \(k\) can be assigned to any of the three triangle vertices, and at most one choice can complete the pair \(04\) to a block. A valid choice therefore exists.

In both cases, the added four-trace supplies exactly the four missing incidences required outside the three internal vertices of \(P_5\). No special pair is used, and the trace count is \(D(s)=n-s\).

**Notation repair:** in the \(C_3\cup C_4\) branch, the final expression \(A=\{0,4,x,y\}\) should be replaced by \(A=\{0,4,m,k\}\), or \(x=m,y=k\) should be declared.

### 1.5 Adding the missing incidences

**PROVED — line 49.**

Work with the original partial triple system. For a deficit point \(w\), exclude:

1. triples containing \(w\): at most \(d-1\);
2. triples sharing at least two points with an existing four-trace: at most six per four-trace.

The second bound follows because each of the six pairs of a four-set belongs to at most one original triple. It also excludes triples already used for an enlargement.

There are at most \(d+3\) enlargements. Thus the stated bound of \(7d+11\) excluded triples is valid.

If the chosen triple \(T\) meets every earlier four-trace in at most one point, then \(T\cup\{w\}\) meets each in at most two points. Moreover, this new four-set cannot contain a different original triple: that triple would share a pair with \(T\).

Hence:

- distinct three-traces meet in at most one point;
- a three-trace and a four-trace meet in at most two;
- distinct four-traces meet in at most two.

These are sufficient for the outside–outside DET:LD conditions. A four-trace automatically has at least two elements outside any detector neighbourhood of size at most two, and outside the special pair.

The numerical thresholds in line 52 are conservative but valid. In an ordinary case, the number of triples available for enlargement is at least
\[
\frac{(d-1)s-d-6}{3}.
\]
This exceeds \(7d+11\) throughout the asserted hand-proof range: \(d\ge21,\ s\ge2d-1\), or \(d\ge6,\ s>80\).

The outer degrees are between \(d-4\) and \(d-2\), have even sum, and satisfy the cited graphicality criterion in this range. The general connectedness theorem of AMR-2026-075 applies without imposing the older restriction that all traces intersect in at most one point.

### 1.6 The small degrees and finite coverage

**PROVED, with the stated computational component — lines 15 and 52.**

The lower bounds at the small degrees also follow by hand:

- \(d=4,n=12,s=6,\delta=0\): a clean point would force \(s\ge7\);
- \(d=5,n=14,s=6,\delta=0\): a clean point would force \(s\ge9\).

Thus \(n_0(4)\ge13\) and \(n_0(5)\ge16\).

The rerun supplies the corresponding existence results and covers the remaining finite interval:

- \(d=4\): every \(13\le n\le260\), with \(n=13\) supplied by exhaustive search;
- \(d=5\): \(n=16,18\) by exhaustive search, and every admissible \(20\le n\le302\) by `det.py`;
- \(6\le d\le20\): every admissible \(n>L\) with \(F(d,n)\le80\).

For \(d=4,5\), these intervals overlap the existing upper range \(n\ge6(d+2)^2\). The hand construction covers the remaining range for \(d\ge6\).

Therefore
\[
\boxed{
n_0(4)=13,\qquad n_0(5)=16,\qquad
n_0(d)=
\begin{cases}
L+1,&d\ge6\text{ even},\\
L+2,&d\ge6\text{ odd}.
\end{cases}}
\]

## 2. Lemma 1: balancing degrees

**PROVED — lines 31–33.**

The argument is correct. A triple containing both \(x,y\), if present, contributes equally to their degrees and is omitted from both matchings. Thus
\[
|M_x|-|M_y|=r(x)-r(y).
\]
The matchings have no common edge, since such an edge would be a pair repeated in two triples.

Their union consists of alternating paths and cycles. A positive difference in matching sizes supplies a path with one more \(M_x\)-edge. Interchanging \(x,y\) along this path preserves the partial triple-system property:

- pairs not involving \(x,y\) remain unchanged;
- any conflicting pair involving \(x\) or \(y\) belongs to the same alternating component and is switched too;
- a point in a triple containing both \(x,y\) occurs in neither matching.

The switch reduces \(r(x)\) by one and increases \(r(y)\) by one. Repetition terminates because \(\sum_v r(v)^2\) strictly decreases.

**Known result.** The exact existence conclusion is stated in the publisher’s abstract of L. D. Andersen, A. J. W. Hilton and E. Mendelsohn, *Embedding Partial Steiner Triple Systems*, Proceedings of the London Mathematical Society (3) **41** (1980), 557–576: whenever a partial Steiner triple system with specified order and block count exists, an equitable one with those parameters exists. “Equitable” means that point degrees differ by at most one. [Publisher record and abstract](https://doi.org/10.1112/plms/s3-41.3.557)

I verified the abstract and bibliographic data, not the full original proof. Cite this paper for the conclusion; I cannot assert that the submitted exchange proof is textually the same as theirs.

## 3. The \(4\delta\) count

### 3.1 DET:LD

**PROVED — line 41.**

Let \(r\) count detector leaves, \(P\) count outside pair traces, and
\[
E=\sum_{v:x_v\ge4}(x_v-3).
\]
Double counting closed-neighbourhood incidences gives
\[
\delta=(d+2)s-3n=s-P-r+E.
\]

Distinct leaves have distinct neighbours, so \(|W|=r\). Pair traces are pairwise disjoint and avoid \(W\); hence
\[
2P\le s-r.
\]

Every unclean detector is a nonleaf, lies in a pair trace, or lies in an outside trace of size at least four. Since \(k\le4(k-3)\) for \(k\ge4\), their number is at most
\[
(s-r)+2P+4E
\le2(s-r)+4E
\le4(s-P-r+E)=4\delta.
\]

A clean leaf belongs to \(d-1\) outside triples, whose other points are all distinct. Therefore
\[
2(d-1)\le s-1.
\]
Thus \(4\delta<s\) implies \(s\ge2d-1\), as claimed.

### 3.2 ERR:LD

**PROVED — line 56.**

Here
\[
\delta=
\sum_{u\in S}(\deg_H(u)-2)
+\sum_{v\notin S}(|A_v|-3).
\]
All terms are nonnegative.

A detector of degree \(k\ge3\) can make itself and at most \(k\) neighbours unclean, and
\[
k+1\le4(k-2).
\]
An outside trace of size \(a\ge4\) makes at most \(a\le4(a-3)\) points unclean. Summing, even with overlaps counted repeatedly, gives the asserted \(4\delta\) bound.

## 4. Theorem B

### 4.1 Long and short triples

**PROVED — lines 60–64.**

For \(d\ge41\),
\[
t=\left\lfloor\frac{d-2}{3}\right\rfloor\ge13,\qquad
r=d-2-3t\in\{0,1,2\}.
\]
The quoted Simpson theorem supplies the required perfect or hooked sequence of defect seven. Also,
\[
2(7+3t)\le2d+10<s.
\]
The developed triples therefore form a partial triple system, with every cyclic pair distance at least seven and degree \(3t\) at every detector.

For the short triples:

- if \(3\nmid s\), multiplication by three permutes \(\mathbb Z_s\), so consecutive groups in the step-three cyclic order give the required disjoint triples of type \(\{i,i+3,i+6\}\); their distances \(3,6\) differ from the distances \(1,2\) of the first class;
- if \(3\mid s\), each class \(\{i,i+1,i+5\}\), \(i\equiv c\pmod3\), partitions the points, and the two classes do not repeat pairs.

These short triples avoid the relevant forbidden distance, four or two, and repeat no pair from a long triple.

### 4.2 The exceptional \(r=2,\ s\equiv2\pmod3,\ \delta=1\) case

**PROVED — line 65.**

Write \(s=3q+2\). Take \(q\) consecutive triples in the first class, leaving points \(p,p'\).

In the step-three cyclic order, start at \(p\) and take \(q+1\) consecutive groups of three. This uses \(s+1\) successive positions. Since the order has length \(s\), precisely \(p\) occurs twice and every other point once.

Combining the two families:

- \(p\) has total short degree two;
- \(p'\) has total short degree one;
- every other point has total short degree two.

Thus there is exactly one missing incidence. The second family is not itself a partial parallel class, but its first and last triples share only \(p\), so it remains a partial triple system. This distinction should be made explicit.

I independently completed and checked the case
\[
(d,n,s,\delta)=(46,1629,104,1).
\]

### 4.3 Enlargements

**PROVED — line 65, with the omitted bound supplied.**

In addition to the exclusions used for DET, reject a triple \(T\) if its enlargement would contain
\[
\{u-h,u,u+h\}.
\]
Any newly contained such set must use the added point \(w\). There are only three possibilities for \(u\), and each requires one particular pair in \(T\). Pair uniqueness therefore excludes at most three additional triples.

At any step, the total exclusions are at most
\[
(d-2)+6(\delta-1)+3\le7d-5.
\]
Meanwhile
\[
N=n-s
=\frac{(d-2)s-\delta}{3}
\ge\frac{(d-2)(2d+11)-d}{3}>7d-5
\]
for \(d\ge41\). Hence all enlargements can be chosen.

The resulting traces satisfy:

- three versus three: symmetric difference at least four;
- three versus four: symmetric difference at least three;
- four versus four: symmetric difference at least four.

For a detector, a three-trace avoids its neighbourhood pair. A four-trace can violate the mixed condition only by containing its closed detector neighbourhood, which was explicitly excluded.

The outer degree sequence has even sum and entries \(d-4,d-3\). The graphicality criterion applies with ample room.

### 4.4 Connectedness

**PROVED — line 65.**

The sentence about distances seven and eight deserves a little more explanation when \(r=0\), because some long triples are removed. One can preserve those two orbits when choosing deletions.

Alternatively, the following argument works for arbitrary allowed deletions:

- for \(3\mid s\), \(H\) is already connected;
- for \(3\nmid s\) and odd \(s\), the step-two graph \(H\) is connected;
- for \(3\nmid s\) and even \(s\), \(H\) has its even and odd components. A surviving distance-seven pair joins them.

There are \(s\) long triples supplying the distance-seven pairs, whereas at most \(\delta/3\le d/3<s\) triples are deleted. At least one survives. Enlargements retain all original memberships.

Every outside vertex has a detector neighbour, so the whole graph is connected. Consequently
\[
\boxed{F(d,n)\ge2d+11,\ d\ge41
\ \Longrightarrow\ \text{a connected attaining graph exists}.}
\]

The stated bound on \(n_0(d)\) follows by the same rounding argument as in AMR-2026-077.

## 5. Theorem C

**PROVED — lines 19 and 56.**

Suppose \(u\) is clean, with neighbours \(a,b\), whose other neighbours are \(a',b'\).

The detector–detector conditions give
\[
a'\ne b,\qquad b'\ne a,\qquad a'\ne b'.
\]
The first two exclude a triangle through \(u\); the third excludes equal detector neighbourhoods at \(a,b\).

No outside triple containing \(u\) can also contain \(a'\). Otherwise its symmetric difference with \(B_a=\{u,a'\}\), after deleting \(a\), has size at most one. The same argument excludes \(b'\).

There are \(d-2\) outside triples through \(u\). They intersect pairwise only in \(u\), since two triples sharing two points have symmetric difference two. Their other \(2(d-2)\) points are distinct and avoid \(a',b'\). Therefore
\[
2(d-2)+2\le s-1,
\]
so \(s\ge2d-1\).

At the specified maximum admissible \(M\),
\[
F(d,M)=2d-2,
\qquad
\delta=
\begin{cases}
0,&3\nmid d,\\
1,&d\equiv0\pmod6,\\
4,&d\equiv3\pmod6.
\end{cases}
\]
For \(d\ge4,\ d\ne9\), this satisfies \(4\delta<2d-2\). A clean point exists, giving a contradiction.

Thus
\[
\boxed{n_0(d)>M\qquad(d\ge4,\ d\ne9).}
\]
The exception \(d=9\) is correctly retained. Exactness above \(M\) remains a **CONJECTURE**.

## 6. Programs and reproduced computations

### 6.1 Integrity and suite result

**ADEQUATE.**

All frozen checksums passed. The manifest hash was
```text
735669772b0268e4ac19d9345dad658273416a70fc49912211ab22550615941d
```

I ran the unmodified suite from a scratch copy, with temporary files directed into the working directory. It finished with exit status zero, and its output matched `output/run_checks.out`.

The rerun included:

| Component | Reproduced scope |
|---|---|
| DET exhaustive search | All five specified cases |
| ERR exhaustive search | All three specified cases |
| `det.py` | \(d=4,5\) through \(s=130\); \(d=6,\ldots,24,36\) through \(s=80\) |
| `err.py` | The ranges explicitly invoked by the runner, including \(d=4\) through \(n=216\) |
| `chord.py` | \(d=4,6,7,9,10,12\) |
| `errcyc.py` | \(d=41,42,43,46\), totaling 309 successful cases, with negative controls detected |

The larger ERR sweeps for \(d=5,\ldots,8\) appear in the saved outputs. I inspected those outputs but did not rerun those entire sweeps. Likewise, the runner does not reproduce every extra degree mentioned in lines 72 and 74.

### 6.2 Do they check the definitions?

**ADEQUATE.**

- `det.py:99–110` evaluates all three DET pair types directly.
- `err.py:40–42` evaluates the ERR condition for every vertex pair.
- `chord.py:35–36` uses that direct ERR checker.
- `errcyc.py:61–86` uses a specialized, logically sufficient checker rather than literally iterating over all vertex pairs. It checks potentially conflicting outside pairs through a pair index, mixed pairs through detector-neighbourhood pairs, and detector pairs through the cycle-length condition.
- Erdős–Gallai is used for existence of outer edges. Those edges do not affect any detector neighbourhood or trace, so this separation is valid.

The exhaustive programs also search traces of arbitrary permitted size up to \(d\), not merely sizes three and four. This matters: the \(d=5,n=16\) witness uses five-element traces.

In `small.cpp` and `small_err.cpp`, ordering detector degrees loses no graph up to relabelling. Increasing candidate indices loses no trace family, since repeated traces are prohibited by the separation conditions. The remaining pruning conditions are necessary conditions, and the final residual graphicality test is sufficient for completion. Their exhaustive-search interpretation is sound.

### 6.3 Independent tests

**NUMERICAL — all completed cases passed.**

My program constructs actual outer edges by Havel–Hakimi, checks regularity, reconstructs neighbourhoods from the completed graph, and evaluates every defining vertex-pair condition.

It checked 16 DET graphs:

- the three small witnesses \((d,n)=(4,13),(5,16),(5,18)\);
- submitted-constructor witnesses at
  \[
  (6,27),(6,28),(7,38),(7,40),(8,47),
  (9,60),(12,103),(12,106),(18,232),(21,308);
  \]
- three independently constructed binary triple-system examples:
  \[
  (d,n,s)=(7,42,14),(15,170,30),(31,682,62).
  \]

It also checked the completed ERR graph
\[
(d,n,s,\delta)=(46,1629,104,1).
\]
All 17 graphs were connected.

A separate arithmetic check covered \(6\le d\le500\), including 163,271 admissible DET targets with
\[
2d-1\le s<\max(84,2d+4),\qquad 0\le\delta\le d+3.
\]
It confirmed the corrected lower-bound residues, packing-capacity inequalities, exceptional-case parity, greedy numerical bounds where invoked, and the ERR lower-bound slack formulas. These finite checks supplement the proofs; they are not substitutes for them.

The scratch programs and records are:
```text
independent_check.py
independent_check.log
parameter_check.py
parameter_check.log
failure_check.py
failure_status.log
failure_check.log
run_checks.log
```

### 6.4 Failure exit status

**Runner: ADEQUATE. Standalone drivers: NEEDS FIX if intended as automated pass/fail checks.**

The runner records execution errors and unexpected output counts, and exits with its accumulated failure flag (`run_checks.sh:13–20`). With compiler and Python commands deliberately returning 23, the unmodified runner returned **1** and did not print success.

Individual drivers behave differently. In particular, `det.py:127–136` prints a nonempty failure list but still returns zero. I reproduced this with its known \(d=4,n=13\) construction failure. Other search drivers likewise primarily report outcomes through printed summaries.

This does not invalidate the successful suite: its expected-output checks detect unexpected failures. For standalone use, add explicit failure exits or document that callers must interpret the summaries. The exhaustive programs intentionally return zero for both “exists” and “none”; those are search results, not execution failures.

## 7. Literature and required edits

The literature searches were performed on **2026-12-25 JST**. They covered equitable partial triple systems, balancing by switching, maximum triple packings, locating domination combined with triple systems and regular graphs, OEIS-indexed material, and indexed issues or pull requests in the two specified repositories. No MathOverflow page or Stack Exchange API was used.

The substantive finding is the Andersen–Hilton–Mendelsohn reference in Section 2: Lemma 1’s conclusion is an established result.

For the maximum packing number in line 35, a readable modern reference describes the maximum leaves in every residue class, from which the displayed formula follows directly: Demirkale, Donovan and Grannell, *Enumerations of maximum partial triple systems on 16 and 17 points*, Introduction, pp. 2–3. [Accessible paper](https://arxiv.org/pdf/1708.07646)

I did not read the original Schönheim and Hanani proofs. The broader searches did not identify the exact locating-domination threshold theorem in inspected results, but they do not establish priority. Retaining “novelty is not claimed” is appropriate.

Before converting this note into a paper:

1. **Correct line 41:** \(\delta=0\) for \(d\equiv1\pmod3\), and \(\delta=2\) for \(d\equiv0,2\pmod3\).
2. **Clarify line 48:** use \(A=\{0,4,m,k\}\) in the \(C_3\cup C_4\) branch.
3. **Expand line 65:** explain the exceptional overlapping short class, the three extra exclusions, and connectedness after deletions.
4. **Cite Andersen–Hilton–Mendelsohn for Lemma 1.**
5. **Describe program status precisely:** distinguish the full runner’s nonzero failure status from standalone reporting, and distinguish the reproduced ranges from saved earlier computations.

With these corrections and explanations, the three theorem statements are supported. The proposed general exact formula for ERR:LD remains conjectural.
