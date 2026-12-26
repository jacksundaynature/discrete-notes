# Adversarial audit of AMR-2026-061–066

> *Editorial note (2026-12-26; added on publication, not part of the report).* (ANS-795) The report is an audit of the published texts of the six reports named in the title. The corrections that it asks for in [AMR-2026-064](../papers/identifying-codes-regular-graphs/paper.md) and [AMR-2026-066](../papers/push-pull-guaranteed-time/paper.md) are made on 2026-12-26. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `d86b6d27e5cbb4199b443da6500da7ca805649f7e99fd4094bae2adf39a5b19f`.

**Audit date:** 26 December 2026, JST.  
**Verdict:** I found two errors in public summaries, described below. I found no counterexample or unrepaired gap in the main theorems of these six reports.

The errors concern AMR-2026-064 and AMR-2026-066. For AMR-2026-061, 062, 063 and 065, I found no error within the scope of this audit.

Throughout:

- **PROVED** means supported by the argument given here or by the reconstructed proof identified below.
- **COMPUTED** means an executed finite calculation, with its range stated.
- **CONJECTURED** means an unproved assertion; finite agreement is not a proof.

Line references refer to the audited `paper.md`, unless another file is named. The reports were 061 version 1, 062 version 6, 063 version 1, 064 version 2, 065 version 1 and 066 version 3.

## 1. Findings, ordered by severity

### 1.1 AMR-2026-066: its individual README omits the asynchronous restriction on the logarithmic lower bound

**Verdict: WRONG as an unqualified statement about push&pull; repairable by restoring the model restriction.**

The individual `README.md:5` says:

> “at most log n + 1 times the average time, at most about ¼ n log n, and at least about log n.”

The first two assertions apply to both protocols. The third applies only to the asynchronous protocol. The paragraph does not state that restriction.

**PROVED counterexample to the synchronous interpretation.** Let \(G=K_{1,n-1}\), with \(n\ge3\).

- From the centre, every leaf calls the informed centre in round 1. Completion takes exactly one round.
- From a leaf, the centre becomes informed in round 1. No other leaf becomes informed in that round, because information is evaluated before the round. Every remaining leaf becomes informed in round 2.

Thus
\[
\operatorname{gst}_{\mathrm s}(K_{1,n-1})=2
\qquad(n\ge3).
\]
Consequently, there is no universal synchronous lower bound asymptotic to \(\log n\). For example, at \(n=100\), even the more explicit bound \(\log n-1\) exceeds 2.

**COMPUTED:** independent exact call enumeration confirmed these transitions for \(n=3,10,100\).

**Repair:** replace the quoted ending by:

> “For the asynchronous protocol, it is at least \(\log n-1\).”

This error does **not** occur in the paper’s abstract (`paper.md:9`), Theorem 1.3 (`:33`), or the repository-wide README row (`README.md:67`): those state the restriction correctly.

### 1.2 AMR-2026-064: the abstract and README summaries omit feasibility and nonexistence qualifications

**Verdict: WRONG literally; an editorial overstatement, not a counterexample to Theorem 1.**

The abstract (`paper.md:9`) says:

> “For every d ≥ 3 and every n with nd even”

and subsequently describes the answer in each case as the least admissible \(s\). The individual `README.md:5` and repository-wide `README.md:65` repeat this unrestricted formulation.

Two qualifications are necessary.

1. **A simple \(d\)-regular graph requires \(d\le n-1\).**  
   For example, \((d,n)=(5,4)\) satisfies \(d\ge3\) and \(nd\) even, but no such graph exists.

2. **Complete graphs have no identifying code.**  
   For \((d,n)=(3,4)\), the only graph is \(K_4\), and
   \[
   N[v]\cap S=S
   \]
   for every vertex \(v\). No choice of \(S\) identifies all vertices. There is no finite least code size.

**COMPUTED:** exhaustive examination of all subsets of \(K_4\) found no identifying code.

Theorem 1 itself handles both issues correctly: it assumes \(3\le d\le n-1\) (`paper.md:22`) and explicitly says that no identifying code exists when \(D=0\) (`:26`).

**Repair:** use, in all three summaries:

> “For every \(3\le d\le n-1\) with \(nd\) even, we determine the minimum sizes, including nonexistence of identifying codes when \(d=n-1\). In the remaining cases the identifying-code answer, and in all cases the locating-dominating answer, is the least admitted \(s\) in Theorem 1.”

### 1.3 No main-theorem error found

| Report | Main mathematical verdict | Other finding |
|---|---|---|
| AMR-2026-061 | **CORRECT** | None found |
| AMR-2026-062 | **CORRECT** | None found |
| AMR-2026-063 | **CORRECT**, with its stated hypotheses | None found |
| AMR-2026-064 | **CORRECT**, computer-assisted as disclosed | Summary qualifications missing |
| AMR-2026-065 | **CORRECT** | None found |
| AMR-2026-066 | **CORRECT** | Individual README loses a model restriction |

“No error found” is limited to this audit. It is not a novelty certification or a verification of every historical review statement.

## 2. Independent computations and audit scope

I did not read the earlier review files. I wrote and ran the initial definition-based programs before opening the reports’ programs. This was an adversarial reading of the supplied mathematical texts, not a blind review.

All programs and scratch outputs were written in the assigned working folder. No repository file was changed. Computations were sequential and single-threaded; none required a five-minute run or large-memory enumeration. I used neither `nice` nor `ps`.

The retained programs are:

| File | Purpose |
|---|---|
| `independent.py` | Mex recurrence and certified periods; exhaustive labelled trees; exhaustive small graphs; rational spreading recurrences |
| `finite.py` | Independent reconstruction of the 1,146 mandatory cases in 064; direct checking of all 1,261 supplied code witnesses |
| `laps.py` | Definition-based losing positions, rows, kinks, signs, component counts and final cycles |
| `boundaries.py` | Small extremal tree constructions, exact synchronous stars and complete-graph boundaries |
| `input_fingerprints.txt` | Fingerprints of the six audited papers |

### 2.1 Executed results

**COMPUTED:**

- **Subtraction games:** 1,440 games with
  \[
  1\le a\le5,\quad a<b\le12,\quad
  c=kh+r,\quad k\in\{20,21,22\},\quad0\le r<h=a+b.
  \]
  No failure of period classification, residue-class stability, affine outcome preperiod at these three values, equality of outcome and Grundy periods, or applicable gcd conclusions.
- **Lap dynamics:** 2,522 triples with \(a+b\le25\), all residues, and 12 transitions each: **30,264 lap transitions**. No failure in the tested kink rules or conditional component monotonicity. Among primitive triples reaching a fixed row in this range, there were **546 fixed-row cases and 659 cycles**; no failure of the tested final-row conclusions.
- **Trees:** all **11,465 rooted, non-plane binary trees on labelled leaf sets of sizes 1–7**. Forgetting the root covers every unrooted tree of these sizes, with repetitions. No failure of the tested bounds.
- **Regular graphs:** exhaustive enumeration of all simple labelled graphs through six vertices, filtering for regular degree at least three. All ten ID/LD minima for the five feasible parameter pairs agreed with Theorem 1.
- **064 mandatory finite calculation:** exactly **1,146 cases**, largest \(n=96\), with exactly the disclosed exception.
- **064 witnesses:** all **1,261 supplied witnesses** passed independent degree, trace, distinctness and predicted-size checks.
- **Spreading:** all connected labelled graphs on \(2\le n\le5\): **771 graphs and 3,806 starts**. Asynchronous expectations, synchronous expectations, synchronous transition probabilities and synchronous quantiles were computed with rational arithmetic.

For the synchronous inequality involving \(\log n\), I used the rational lower bound
\[
\log n>
2\sum_{j=0}^{29}
\frac{((n-1)/(n+1))^{2j+1}}{2j+1}.
\]
Every tested inequality already held with this smaller right-hand side. Those comparisons therefore did not depend on floating-point logarithms.

### 2.2 Boundaries included

The subtraction checks included \(a=1\), common divisors, \(r=0\), and \(c=a+b\). The last is outside the conjecture’s non-additive case and must not be treated as a counterexample to the eventual theorem. For example,
\[
p(1,2,3)=4,\qquad p(2,4,6)=8.
\]

Tree checks included one leaf, two leaves, zero chain bounds and \(r=1\). Graph checks included complete graphs and the sparse/dense boundary.

The asymptotic graph constructions cannot be certified by small examples. Their verdicts below rest on the proofs.

## 3. AMR-2026-061: large third moves

### 3.1 Main assertions, with quantifiers

Fix integers \(1\le a<b\), and put \(h=a+b\).

**Theorem A.** There exists \(N(a,b)\) such that, for every integer \(c\ge N(a,b)\), the least eventual Grundy period divides at least one of \(h,a+c,b+c\). More precisely, for each residue \(r\bmod h\), one of the following descriptions holds for all sufficiently large \(c\equiv r\bmod h\):

\[
p=a+c,\qquad p=b+c,\qquad
p=q_r\text{ for a fixed }q_r\mid h.
\]

**Corollary B.** For each fixed \(a,b,r\), the least outcome preperiod is \(\alpha c+\beta\), with fixed integers \(\alpha,\beta\), for all sufficiently large \(c\equiv r\bmod h\).

**Theorem C.** If
\[
\delta=|(b\bmod2a)-a|
\]
is smaller than the least prime factor of \(h\), the gcd statement holds for every sufficiently large \(c\).

These are eventual assertions. They do not supply a numerical threshold.

### 3.2 Independent test

The program computed Grundy values directly by mex and retained the complete last-\(c\) recurrence state. A repeated state certifies the infinite continuation. It then computed the outcome period and the last disagreement with its periodic continuation.

**COMPUTED:** the 1,440-game family above had no exception. The three examples at `paper.md:37` gave periods
\[
7,\quad2555,\quad664,
\]
respectively.

Three affine data points are only a finite test of Corollary B; the proof is required for eventual affinity.

### 3.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Lemma 2.1, 55–57 | **CORRECT** | A losing position forces both \(n+a\) and \(n+b\) to be winning. The third predecessor condition then makes \(n+h\) losing. |
| Proposition 2.2, 59–76 | **CORRECT** | Induct on laps. A residue cannot switch on and later off: the alleged obstruction would require adjacent members of the independent translated row. Once the delayed input stabilizes, propagation gives the stated stable interior. |
| Lemma 2.3, 92–94 | **CORRECT** | An absent class would have to be contained in an independent forbidden set. Every class is a cycle of length at least three, so this is impossible. |
| Lemma 2.4, 96–100 | **CORRECT** | For fixed \(t\), all changes occur in a bounded initial strip of the lap. Its recurrence depends on \(c\) only through \(r\). |
| Lemma 3.1, 106–114 | **CORRECT** | The explicit two-move row gives the interval \(K_0\). Maximality outside the forbidden set yields the configuration of adjacent kinks and excludes three consecutive kinks. |
| Lemma 3.2, 116–127 | **CORRECT** | The relevant free components have two or three vertices. Each new kink has one free and one forbidden endpoint, recovering its unique predecessor and sign. |
| Lemma 3.3, 129–135 | **CORRECT** | For opposite predecessor signs, the resulting intermediate kink would be both free and forbidden. Thus an overlap descends from an equal-sign overlap. |
| Lemma 3.4, 139–163 | **CORRECT** | The interleaved induction is valid. The decisive comparison is \(A+a<B+b\), following from \(A-B\le b-2a<b-a\). It remains strict when \(b<2a\). |
| Proposition 3.5, 165–167 | **CORRECT** | Adjacent kink pairs vanish; isolated kinks survive with distinct images. The distance change is \(s(y)-s(x)\), preserving cyclic order. |
| Lemma 4.1, 178–180 | **CORRECT** | Between isolated kinks the row alternates. Successive kink distances are odd. |
| Lemma 4.2, 184–186 | **CORRECT** | A kink-bearing class followed by an empty class would have persistent alternating signs, forcing a positive cyclic gap to decrease indefinitely. |
| Lemma 4.3, 190–196 | **CORRECT** | Signed target distances change by \(s(\tau(x))-s(x)\). Isolation excludes an intervening image. Distance one produces a sign change rather than a negative distance. |
| Theorem 4.4, 198–215 | **CORRECT** | Nonincreasing integer target distances stabilize. A persistent sign propagates through classes and targets. Otherwise every distance is one, and the row is fixed. |
| Proposition 5.1, 219–252 | **CORRECT** | In a moving frame, switch times satisfy a finite max recurrence. Positive-weight paths terminate because every class has a kink; negative-weight cycles cannot improve the maximum. This gives the required shift of all switch times. |
| Theorem A, 254–258 | **CORRECT** | Obtain a candidate period from 5.1. A proper divisor is at most half the candidate. On the sufficiently long \(h\)-periodic interior, Fine–Wilf forces eventual \(h\)-periodicity, contradicting the non-fixed-row case. |
| Corollary B, 260–266 | **CORRECT** | The last disagreement is the maximum of finitely many affine functions. Fixed \(c\bmod h\) makes the bounded offsets fixed. The maximum is eventually one affine function. |
| Lemmas 6.1–6.2, 282–290 | **CORRECT** | Nonempty kink sets determine the rows. A period dividing \(a+c\) forces the plus sign; one dividing \(b+c\) forces the minus sign. |
| Theorem 6.3, 292–294 | **CORRECT** | With no kinks, alternation and the two translation invariances force period two in the primitive game. |
| Theorem C, 296–298 | **CORRECT** | \(h/q\) divides the nonzero kink count, which is at most \(\delta\). The least-prime-factor hypothesis forces \(h/q=1\). Dilation preserves the conclusion. |
| Lemma 6.4, 300–310 | **CORRECT** | Permutation sums give the displacement congruence; translation orbits give divisibility; odd cyclic gaps give the parity condition. |
| Theorem 6.5, 312–320 | **CORRECT** | A failing true row would itself supply an integer tuple satisfying every listed necessary condition. |
| Proposition 6.6, 324–328 | **CORRECT** | A nonempty proper interval of residues has no nontrivial translation symmetry. For \(r=\pm a\), the initial maximal independent set persists. |

The lower-bound condition on \(c\) in the Fine–Wilf step is explicitly increased in the proof; it is not incorrectly inferred from the weaker bound in Proposition 5.1.

### 3.4 Abstract, status, README and programs

The abstract (`:9`), limitations (`:35`), individual README (`:3,15–20`) and repository row (`:62`) correctly distinguish the proved outcome-preperiod statement from the unproved Grundy-preperiod statement.

I inspected `programs/direct.c:15–35` after the independent computation. Its repeated window is a recurrence certificate, not merely a visually repeated suffix. The distinctions in `check_periods.py:27–44` between Grundy preperiods and outcome preperiods match the text.

**No error found in 061.**

## 4. AMR-2026-062: caterpillars and one binary tree

### 4.1 Main assertions, with quantifiers

For every \(m\ge4\), the least number of labelled leaves forcing an agreement set of size \(m\) between any caterpillar and any unrooted binary tree is
\[
P(m)=p_{m-1}+1.
\]
Equivalently, for every \(r\ge1\),
\[
U(r)=p_{r+1}.
\]

The other principal assertions are:

- For every \(a,d\ge0\), the maximum rooted-tree size under chain bounds \(a,d\) is \(D(a,d)\).
- For every \(k\ge2,m\ge4\), with \(q=2^{k-2}\),
  \[
  p_{m-3}^{q}+1\le P_k(m)\le p_{m-1}^{q}+1.
  \]
- For arbitrary nonnegative bounds \(a_\varepsilon,d_\varepsilon\), Theorem 9’s product of Delannoy numbers is both an upper bound and attainable.
- For all \(a,d\ge0\) and \(\max(a,d)\le r\le a+d\),
  \[
  F(r;a,d)=\sum_{j=r-a}^{d}D(r-j,j).
  \]
  The stated reduction covers all other nonnegative triples.

### 4.2 Independent test

Trees were generated by unordered recursive bipartitions of labelled leaf sets. Agreement was tested through the induced quartet splits; chains were tested through rooted triples, rather than through the report’s optimization routines.

**COMPUTED:** the minimum maximum agreement sizes for \(n=1,\ldots,7\) were
\[
1,2,3,3,3,4,4.
\]
In particular, \(P(4)=6\).

Every enumerated tree satisfied the applicable Delannoy and truncated-sum bounds. Independent constructions gave:

\[
\begin{array}{c|ccc}
r&1&2&3\\ \hline
\text{leaves}&2&5&12\\
\text{maximum agreement size}&2&3&4
\end{array}
\]
and \(R(2,2)\) had 13 leaves and chain bounds \((2,2)\).

These checks do not exhaust the larger sharp thresholds \(13,30,\ldots\).

### 4.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Agreement description, 21–25 | **CORRECT** | The induced tree is the ordered caterpillar precisely when its interior selected leaves attach at distinct path vertices in the specified order. |
| Theorem 3 upper bound, 47–51 | **CORRECT** | Separated extrema reduce two chain parameters. When both extrema are in one root branch, a leaf of the other branch divides that branch into two restrictions with reduced parameters. |
| Theorem 3 construction, 53–55 | **CORRECT** | In \(((A,H),M)\), any chain crossing blocks gains one initial step and continues in a block whose corresponding bound is one smaller. Zero bounds give a single leaf. |
| Pell sum and Theorem 1 lower bound, 59–69 | **CORRECT** | Delannoy antidiagonal sums satisfy the Pell recurrence. For different endpoint blocks, the endpoint-chain bounds and intervening singleton blocks sum to \(r+1\). For one block, the two chains can each be extended as stated. |
| Lemma 4, 75–77 | **CORRECT** | A non-caterpillar six-leaf tree has three cherries; the listed cases produce an agreeing quartet. The caterpillar case uses the cited two-caterpillar result. |
| Leaf types, 85–95 | **CORRECT** | Failure of both free conditions would require contradictory inequalities in the two branches. |
| Lemma 5, 99–105 | **CORRECT** | The largest selected leaf either permits an extra larger leaf, contradicting maximality, or has the stated critical chain. Reverse order gives the second part. |
| Proposition 6, 107–121 | **CORRECT** | Lemma 5 bounds \(L,H\) by \(U(r-1)\). A doubly critical leaf has a separated three-leaf gadget. These gadgets are disjoint, and an \(r\)-leaf agreement set among their centres extends to \(r+2\) leaves. |
| Theorem 1, 29, 59–121 | **CORRECT** | Matching lower and upper Pell recurrences, with \(U(1)=2,U(2)=5\), give equality for all \(r\). |
| Corollary 2, 31–33 | **CORRECT** | Inverting the thresholds gives the exact intervals. The Pell formula gives the stated logarithmic coefficient. |
| Theorem 7 upper bound, 143–147 | **CORRECT** | For each type, a chain has at most \(p_{m-1}\) leaves. Longest-chain ranks for all types distinguish every pair, giving the product bound. |
| Theorem 7 lower bound, 149–151 | **CORRECT** | Remove the first and last leaves of the common caterpillar. All remaining pairs have one type, so their first differing coordinate is fixed and they induce an agreement set in the base tree. |
| Corollary 8, 135–141 | **CORRECT** | The upper and lower thresholds are offset by two indices, giving \(L\le g_k(n)\le L+2\). |
| Theorem 9, 157–159 | **CORRECT** | The same rank-vector argument gives the upper bound. Substitution at distinct type coordinates gives the product construction, including zero parameters. |
| Reduction of \(F\), 272–276 | **CORRECT** | Chains are agreement sets, and every agreement set has at most \(a(R)+d(R)+1\) leaves. These justify both truncations. |
| Theorem 10 upper bound, 280–299 | **CORRECT** | Replace a consecutive interval of standard blocks by \(R\). All four endpoint cases retain the \(r+1\) bound; Pell subtraction gives the desired sum. |
| Theorem 10 lower bound, 301–308 | **CORRECT** | Root between allowed blocks. On the side toward the endpoint block, count the separate branches; on the other side, all usable smaller blocks contribute at most one leaf. This handles chains ending on either side of the root. |
| Remarks 3–4, 310–318 | **CORRECT** | Remark 3 follows from Theorem 10 and the agreement bound. The displayed obstruction in Remark 4 forces a forbidden three-leaf chain in either proposed partition. |

The lower-bound proof of Theorem 10 now treats the endpoint-side case explicitly. I found no surviving version of the false step described in the provenance section.

### 4.4 Abstract, status, README and programs

The abstract (`:9–15`) and repository row (`README.md:63`) agree with the proved thresholds and asymptotic constants. They do not claim the Pell threshold for two arbitrary trees.

The Lean declarations inspected include the agreement-based definitions and the corresponding numerical theorems. I did not recompile or fully audit the 5,000-plus-line formalization. The status explicitly distinguishes the formalized statements from the path description and other material not formalized.

The independent tests preceded inspection of the report’s construction program. Its separately stated quartet search is consistent with the definition it claims to test.

**No error found in 062.**

## 5. AMR-2026-063: the gcd statement

### 5.1 Main assertions, with quantifiers

Let \(h=a+b\), \(\delta=|(b\bmod2a)-a|\), and \(0\le r<h\).

**Theorem 1.1:** for every \(1\le a<b\), if at least one of
\[
b\ge3a,\quad
\delta\le r\le h-\delta,\quad
2a<b<3a\text{ and }r\le b-2a,\quad
r=0
\]
holds, then for every sufficiently large \(c\equiv r\bmod h\), a least period dividing at least two sums satisfies the gcd statement.

The additional results retain essential hypotheses:

- **1.2:** primitive \((a,b,r)\), condition \((*)\) in every lap, a fixed final row, and uniform sign imply \(q=\gcd(h,r+sa)\).
- **1.3:** primitive parameters, \(\delta\ge1\), the nonoverlap residue interval, a fixed final row, and no vanished kinks imply \(q=h\) for a mixed row.
- **1.4:** under primitivity, \((*)\), and a nonempty fixed final kink set, \(h/q\) divides the repetition exponent of **each** cycle word.
- **1.5:** for \(\delta\le5\), the full eventual gcd conclusion holds if \(b\ge3a\), or for the specified nonoverlap residues when \(b<3a\).

The paper does not prove the full gcd statement for arbitrary parameters.

### 5.2 Independent test

The mex tests checked the applicable conclusions directly. The additional lap program computed losing positions first and derived rows, kinks and signs from them.

**COMPUTED:** no failure in 30,264 transitions, including 53 type-X occurrences. For the primitive fixed rows reached in the tested range, no failure occurred in:

- component monotonicity when \((*)\) held;
- the uniform-row gcd conclusion;
- the mixed-row conclusion when no kink vanished and the residue condition held;
- the cycle-by-cycle divisibility in Theorem 1.4.

Twelve transitions do not certify settling for arbitrary parameters; only rows actually fixed within that range were used for final-row tests.

### 5.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Lemma 2.1, 73–87 | **CORRECT** | Parts 1–3 follow from the predecessor/free-path rules in 061. A second adjacent kink cannot belong to an overlap, giving parts 4–5. |
| Field rules W0–W5, 93–112 | **CORRECT** | The parity complement turns alternation into constant fields. A kink wall has the stated parity orientation, and the sign selects the appropriate preceding endpoint. |
| Theorem 3.1, Steps 1–2, 130–170 | **CORRECT** | Images of an arc connect. Vertical edges connect the corresponding images. An ordinary bare diagonal retains a connecting edge; the exceptional case removes a leaf with empty image. |
| Theorem 3.1, Steps 3–4, 172–187 | **CORRECT** | Every new component reaches an old arc image. The double-overlap exceptional case is exactly where \((*)\) excludes contradictory signs. The resulting component map is translation-equivariant, so orbit counts cannot increase. |
| Initial connectivity, 193–201 | **CORRECT** | The discrete derivative of the initial interval has exactly two endpoints. Other classes vanish; the remaining class contains one nonempty proper arc. |
| Theorem 1.2, 203–207 | **CORRECT** | Final rows have no overlaps. Modulo \(e=\gcd(h,r+sa)\), both permitted edge directions become steps on one circle. The derivative support is a nonempty proper arc, so it admits no nontrivial translation. |
| Lemma 5.1, 213–223 | **CORRECT** | Disjoint intervals eliminate overlaps. The \(r=0\) and small positive-residue cases give translating plus-sign rows. The remaining case follows from Lemma 5.2. |
| Lemma 5.2(a), 227–239 | **CORRECT** | The two candidates switch on at \(x_0+ta\) and \(B_{t-1}\). Their residues differ, excluding equality; the earlier candidate fixes the sign. |
| Lemma 5.2(b), 241–245 | **CORRECT** | The initial gap forces \(t\ge2\). A neighbouring switch gives \(B_1\ge x_0+3a\), and propagation gives \(B_{t-1}>x_0+ta\). The strict inequality in the hypothesis is retained. |
| Theorem 1.1, 63 | **CORRECT** | Divide by the common gcd. Non-fixed rows already have a full-sum period. A mixed fixed row divides no other sum. Uniform fixed rows are covered by 1.2. |
| Lemma 6.1, 268–276 | **CORRECT** | The interval of initial kink labels gives at most three translation pieces for the successor map. A genuine third piece would make one odd gap the sum of two odd gaps, impossible. |
| Lemma 6.2, 278–288 | **CORRECT** | Translation by one commutes with the target map away from one class. Commuting through all \(d\) classes forces the last commutator to vanish. |
| Lemma 6.3, 290–302 | **CORRECT** | The coboundary correction makes the distance difference constant on classes. Summing over classes forces the remaining constant to zero. The single-kink-per-class case is handled separately. |
| Lemma 6.4, 304–308 | **CORRECT** | Target rotation preserves blocks. Equal distances imply equal signs, so consecutive block labels remain consecutive residues by induction. |
| Lemma 6.5, 310–329 | **CORRECT** | Threshold superlevel sets of the potential difference remain circular arcs. A shift symmetry would force every such set to be empty or full, hence make the word constant. |
| Theorem 1.3, 331 | **CORRECT** | A translation symmetry induces a shift symmetry of the nonconstant block word. It must remain within a block; translating a block longer than the purported period would then fill the whole residue circle. |
| Theorem 1.4, 335–363 | **CORRECT** | Noncrossing contours have common slope. Every component lies within a band. Transitivity under \(\Lambda\) reduces a symmetry modulo \(\Lambda\) to a contour-preserving translation, whose quotient embeds in \(\mathbb Z/k\). |
| Corollary 1.5, 365–367 | **CORRECT** | A nonprimitive mixed cycle needs at least four signs. With at most five kinks, only the four-cycle case survives, forcing \(4r\equiv0\bmod h\); the residue and degree inequalities exclude it. |

The exceptional bare-diagonal case deserves attention because the report’s own finite range does not exercise it (`:388`). Its proof removes a leaf with no successor image; I found no missing connection there. I do not count an unexercised branch as computationally verified.

### 5.4 Abstract, status and README

The abstract (`:9`), explicit open cases (`:21–26`), individual README (`:3–5`) and repository row (`README.md:64`) preserve the conditional scope.

The remarks do not promote the general validity of \((*)\) from computation to proof.

**No error found in 063.**

## 6. AMR-2026-064: identifying and locating-dominating codes

### 6.1 Main theorem, with quantifiers

For every \(3\le d\le n-1\) with \(nd\) even, minimize over all simple \(d\)-regular graphs on \(n\) vertices and all eligible detector sets. Connectivity is not required.

With \(D=n-1-d\), the answer is the least admitted \(s\) satisfying:

| Kind | \(2d\le n-1\) | \(2d\ge n\) |
|---|---|---|
| ID | \(w(s,n)\le(d+1)s\) | \(w(s,n-1)\le Ds\) |
| LD | \(w(s,n-s)\le ds\) | \(n-s\le2^s-1\) and \(w(s,n-s-1)\le Ds\) |

There is no ID code when \(D=0\). The stated odd-\(s\), full-subset parity cases are excluded for LD.

Corollary 2’s equalities require the exact size thresholds at `paper.md:31`, not merely an informal interpretation of “about \(d^2/2\).”

### 6.2 Independent exact test

**COMPUTED:**

| \((d,n)\) | Minimum ID | Minimum LD |
|---|---:|---:|
| \((3,4)\) | No code | 3 |
| \((4,5)\) | No code | 4 |
| \((3,6)\) | 4 | 3 |
| \((4,6)\) | 5 | 3 |
| \((5,6)\) | No code | 5 |

The mandatory construction calculation was independently reconstructed using layer cardinalities and Havel–Hakimi, rather than the authors’ Erdős–Gallai routine. It produced:

```text
FINITE 1146 max_n 96
exception: dense ID, D=3, n=8, s=4
residual degrees: 3,1,0,0
```

That sequence is nongraphic. This is the disclosed failure of the generic construction, not an exception to the theorem.

The explicit replacement graph at `paper.md:128` is 4-regular. Its eight traces on detectors \(0,1,2,3\) are
\[
\{0\},\{1,2\},\{1,2,3\},\{2,3\},
\{0,1\},\{0,1,3\},\{0,1,2,3\},\{0,2,3\}.
\]
They are nonempty and distinct.

### 6.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Lower bounds, 41–49 | **CORRECT** | Count trace incidences in the graph or complement. At most one empty complement trace is allowed. The full family of subsets gives the parity obstruction. |
| Lemma 3, 64–75 | **CORRECT** | Testing \(s=\lfloor(n-1)/2\rfloor\) works except in the two explicitly separated ID cases. The sparse \(D=3,n=8\) and dense \(D=3\) boundaries are handled. |
| Lemma 4, 77–79 | **CORRECT** | If the layer-size total is not maximal, some used layer can be advanced into an unsaturated next layer. Thus attainable totals have no gaps. |
| Lemma 5, 81–89 | **CORRECT** | Concavity of the maximum total gives the required capacity. For LD, a parity adjustment by \(2e\) reaches the interval; the only collapsed interval is precisely the full-subset case covered by the exclusion. |
| Lemma 6 and detector graph, 91–95 | **CORRECT** | Swapping one detector for another preserves set sizes and decreases squared degrees. A separate edge swap realizes the required almost-regular graph inside the detector set. |
| Lemma 7, 99–101 | **CORRECT** | The supplied proof checks Erdős–Gallai directly. For \(k>b\), the needed inequality follows from \(k(a+b+1-k)\le(a+b+1)^2/4\le Nb\). |
| Section 4.1, 107–114 | **CORRECT** | All residual degrees are positive, and convexity reduces the sufficient graphicality condition to the two endpoint calculations. |
| Section 4.2, 116–128 | **CORRECT — COMPUTED** | The parameter bounds make the list finite. The 1,146-case calculation and sole replacement graph were independently confirmed. |
| Section 4.3 Case I, 132–143 | **CORRECT** | Minimality of \(s\) bounds the excess above pairs. It can be allocated to triples. The \(D=3\) cases have the separate constructions needed when residual zero degrees occur. |
| Section 4.3 Case II, 145–151 | **CORRECT** | Minimality gives \(K\ge s-2\) or \(D\ge s-2\). For \(s\ge12\), layers through size four provide sufficient capacity, and the residual degrees satisfy Lemma 7. |
| \(D=0,1\), 157–159 | **CORRECT** | Complete graphs have identical closed traces; complements that are matchings give the stated partner constraints. |
| \(D=2\), 161–167 | **CORRECT** | The distance-two cycle construction controls singleton and empty traces for ID. The LD words give distinct outside traces and the stated detector count. |
| Theorem 1, 22–29, 151–167 | **CORRECT — computer-assisted** | The necessary conditions and all construction ranges match, including the finite exception. |
| Corollary 2, 31–33 | **CORRECT** | The thresholds guarantee sufficient singleton/pair capacity. \(w(s,m)\ge2m-s\) supplies the converse; the selected LD size is not a full-subset exclusion. |

At the lower endpoint \(s=12\) of Case II, the capacity inequality is already valid:
\[
2(s-1)(s-2)\ge\tfrac32s^2.
\]
The residual graphicality estimate is also valid at its smallest stated degree \(D=10\).

### 6.4 Abstract, status, README and programs

The missing summary qualifications are Finding 1.2. The theorem, status box and discussion of computer assistance are accurate.

After the independent checks, I inspected `check.py:16–29` and `build.py:35–50`. The finite mode checks residual degree sequences determined by layer counts; detector balancing preserves these counts. It therefore tests the construction step claimed in the text.

The Lean material is restricted to lower bounds, as disclosed. I did not treat it as a formal proof of the constructions.

## 7. AMR-2026-065: the fastest asynchronous graph

### 7.1 Main assertions, with quantifiers

For every connected simple graph \(G\) on \(n\ge3\) vertices and every start \(s\),
\[
a(G,s)\ge
\frac{n-1}{2n-1}\bigl(\log(n-1)+\gamma\bigr)
\]
and
\[
a(G,s)\ge\tfrac12\log n+\tfrac12\log\log n-14.
\]

There is a universal constant \(C\) such that for every \(n\ge3\), some connected \(G\) and hub \(h\) satisfy
\[
a(G,h)\le\tfrac12\log n+\tfrac12\log\log n+C,
\]
\[
\max_s a(G,s)\le\tfrac12\log n+\log\log n+C.
\]

Hence the best-start minimum has the asserted two-term asymptotic, while the minimum of the worst-start expectation has an undetermined positive \(\log\log n\) coefficient.

### 7.2 Independent exact test

For each nonempty informed set, the program derived every possible new-vertex rate from
\[
r_{uv}=1/d(u)+1/d(v)
\]
and solved the remaining-time recurrence in rational arithmetic.

**COMPUTED:** the best-start minima for \(n=2,3,4,5\) were
\[
\tfrac12,\quad1,\quad\tfrac{11}{8},\quad\tfrac{9819}{5957}.
\]
The \(n=3,4,5\) values agree with `paper.md:217–219`.

Every tested start also satisfied the stronger rational bound from the remark at `:79`,
\[
a(G,s)\ge\frac{n-1}{2n-1}H_{n-1}.
\]

The exhaustive \(n=6,7,8\) table was not independently repeated in this audit.

### 7.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Two-clock representation, 53–61 | **CORRECT** | The directed clock toward an uninformed endpoint has exactly the original infection rate. Independent clocks may therefore be used for different target vertices. |
| Lemma 2.1, 63–65 | **CORRECT** | Conditional on the fixed-time history, future target-clock processes are independent. Multiply their nonzero-ring probabilities and use \(1-x\le e^{-x}\). |
| Theorem 1.1, 69–75 | **CORRECT** | The target rates outside the start sum to at most \(2n-1\). Jensen bounds the sum of no-ring probabilities, giving the Gumbel comparison and its expectation. |
| Lemma 3.1, 91–93 | **CORRECT** | The infection rate is at most \(2|I|+\eta n\). The differential inequality with initial value one gives the stated bound. |
| Lemma 3.2, 95–113 | **CORRECT** | Markov bounds excessive early growth. At least \(\kappa n\) slow targets remain. Their independent clocks give the doubly exponential term. The separate \(t_1'<0\) case handles the boundary correctly. |
| Theorem 1.2, 115–150 | **CORRECT** | Small total deficit gives many targets with rates at most \(2+2\eta\). Otherwise dyadic deficit classes give a useful class or a contradiction after summation. |
| Lemma 4.1(a), 160–166 | **CORRECT** | Losing at least two distinct neighbours requires two matching-partner collisions. The per-vertex probability is \(O(D^4/N^2)\), summable over vertices. |
| Lemma 4.1(b), 168 | **CORRECT** | Choose matching-edge occurrences and union-bound over \(U\). With \(u_0=N/(20D^2)\), the exponential base is below 0.26; small \(u\) gives the vanishing part of the sum. |
| Lemma 4.1(c), 170–176 | **CORRECT** | Partner-switching bounds martingale increments. The chosen deviation and union bound dominate the number of candidate sets for sufficiently large \(D\). |
| Cut bounds (4.1), 178–184 | **CORRECT** | Small sets lose at most four incident matching occurrences per vertex to internal edges, plus one to multiplicity. Large sets lose at most \(x\) boundary edges. |
| Theorem 1.3, hub start, 186–193 | **CORRECT** | The four ranges sum to \(\frac12\log N+\frac12\log D+O(1)\). The chosen \(\varepsilon\) keeps its accumulated errors bounded. |
| Theorem 1.3, other starts, 195–203 | **CORRECT** | The hub is the next informed vertex with a history-uniform probability at least \(1/[3(D+1)]\). Summing the survival-weighted waits gives \(\frac12\log D+O(1)\). The \(k=N\) case is explicitly covered by the hub rate. |

I checked the numerical margins in Theorem 1.2. In particular,
\[
8\log150+34.3<75,
\]
and the derivative comparison retains the contradiction for all larger \(y\). The cutoff \(y=16.5\) also leaves a margin below 14.

### 7.4 Abstract, status, README and programs

The abstract, README and repository row preserve the distinction between best and worst starts. “Attained” in the README is in the stated bounded-error asymptotic sense.

The exact small-graph program uses the correct infection rates and subset recurrence. Its simulations are expressly separated from proof. The report accurately says that small graphs cannot meaningfully test Theorem 1.2’s constants (`:240`).

**No error found in 065.**

## 8. AMR-2026-066: guaranteed spreading time

### 8.1 Main assertions, with quantifiers

For every connected simple graph on \(n\ge2\) vertices, in either protocol,
\[
\operatorname{gst}(G)\le(\log n+1)\operatorname{ast}(G).
\]

Uniformly over connected graphs as \(n\to\infty\), in either protocol,
\[
\operatorname{gst}(G)\le
\frac n4\bigl(\log n+24\log\log n+O(1)\bigr).
\]

For every connected graph on \(n\ge3\) vertices,
\[
\operatorname{gst}_{\mathrm a}(G)\ge\log n-1.
\]
Conversely, a universal constant \(C\) gives, for every \(n\ge3\), some connected graph with
\[
\operatorname{gst}_{\mathrm a}(G)
\le\log n+3\log\log n+C.
\]

The synchronous maximum-average assertion remains **CONJECTURED** in the generality stated in Conjecture 1.4.

### 8.2 Independent exact test

Synchronous transitions were obtained by enumerating every vertex’s call, using the informed set before the round throughout. This avoids accidentally allowing information to traverse multiple edges within one round.

**COMPUTED:** all 3,806 starts passed the synchronous guaranteed/average inequality. All tested cuts passed the exact cut lower bound. The maximum synchronous expected times for \(n=2,3,4,5\) were
\[
1,\quad2,\quad\tfrac{10}{3},\quad\tfrac{14}{3}.
\]

The star calculation in Finding 1.1 supplies a counterexample to the README’s unqualified lower-bound wording.

I did not compute asynchronous quantiles in this audit; the asynchronous numerical verification was of expectations and the associated exact rate bounds.

### 8.3 Proof audit

| Result and lines | Verdict | Re-derived step |
|---|---|---|
| Lemma 2.1, 72–74 | **CORRECT** | A boundary vertex contributes \(j/d(u)\ge1/s\); the other side contributes at least \(1/(n-s)\). Their sum is at least \(4/n\). |
| Lemma 2.2, 76–78 | **CORRECT** | At a slow index, at most \(d/4\) neighbours lie before the entering vertex, and at most \(d/4\) remain after the next slow cut. The intervening blocks are disjoint, yielding the degree charge. |
| Submultiplicative tail, 84–90 | **CORRECT** | Restarting from the original single vertex is slower under the same future calls. Conditioning on noncompletion gives \(S(s+t)\le S(s)S(t)\). |
| Tail inequality, 92–110 | **CORRECT** | \(H(t)\le\mu S(t)\) makes \(e^{t/\mu}H(t)\) nonincreasing. Monotonicity of \(S\) then gives \(S(t)\le e^{1-t/\mu}\). The treatment between integer times is valid. |
| Theorem 1.1, 112 | **CORRECT** | Substitute the largest mean. In discrete time the real-time tail is constant between integers, so no extra rounding term is required here. |
| Remark 3.1, 118–124 | **CORRECT as a conditional implication; applicability remains unverified** | IFRA would give the displayed integral/sum lower bound on the mean. The paper explicitly says that the exact assumptions of the cited papers have not been checked. This is not used in a main theorem. |
| Theorem 1.2, asynchronous, 128–139 | **CORRECT** | Conditional on an infection order, exponential waits factor. The cut lower bound and reciprocal-rate sum bound control the logarithm of the moment-generating function. |
| Theorem 1.2, synchronous, 142–154 | **CORRECT** | The no-change probability is at most \(e^{-A}\). The geometric waiting time is independent of the next changed set. Expanding simultaneous infections into an admissible order and inserting skipped factors can only enlarge the bound. |
| Theorem 1.3 lower bound, 158–164 | **CORRECT** | The target-clock completion bound forces \(t\ge2\log(n-1)/c\), which is at least \(\log n-1\). |
| Construction and (5.1), 166–182 | **CORRECT** | Both parity cases retain the matching expansion. Simplification and removal of hub edges lose at most two boundary occurrences per smaller-side vertex. |
| Singleton moment bound, 188 | **CORRECT** | \(A\ge2-3/(D+1)>\theta\). Since \(A/(A-\theta)\) decreases with \(A\), the claimed bound follows even if the actual rate is larger. |
| Hub-start moment bound, 190–199 | **CORRECT** | The three bulk ranges contribute \(\log n+\log D+O(1)\); the final singleton contributes a factor \(O(D)\), giving \(O(nD^2)\). |
| Other-start argument, 202–218 | **CORRECT** | Stop when the hub is informed or \(D^3\) vertices are informed. The stopped exponential moment is \(O(D^4)\); the bad event has probability at most \(1/(2n)\). Strong Markov and the hub bound give the asserted quantile. |

The inequality used at `:196`,
\[
-\log(1-y)\le y+y^2\qquad(0\le y\le0.6),
\]
is valid on that entire interval. It is not being extended to \(y\) close to one.

### 8.4 Abstract, status, README and programs

The paper’s abstract and repository-wide row correctly restrict the lower bound to asynchronous spreading. The individual README needs the correction in Finding 1.1.

The status correctly separates theorems, floating-point evidence and the conditional reliability-theory remark. The synchronous computation is explicitly described as non-rigorous in floating point (`:232`); it is not presented as a general proof.

The inspected `small.py` distinguishes exact cut/order calculations from floating-point quantiles. Its synchronous transition calculation uses the old informed set, as required.

## 9. Prior-work search: the last six months

The search window was **26 June–26 December 2026**. Searches were conducted during this audit on 26 December JST. They covered general web results, arXiv-targeted searches, Zenodo-targeted searches, GitHub issues and code, and Left to Solve pull requests.

These were limited searches. I did not find an accessible independent record already containing a complete main result of one of the six reports, but access failures prevent a comprehensive priority conclusion.

### 9.1 AMR-2026-061 and 063

Search terms included:

- “subtraction games”, “large third move”, “period”, “Ward”, “gcd”;
- “subtraction games” with 2026/date restrictions;
- GitHub `"subtraction game" "period"` with the six-month creation window;
- subtraction-game code in `the-omega-institute/trureturing`;
- subtraction-period pull requests in `lefttosolve2/open-math-agents`.

Relevant reached records:

- Low’s December paper states equality of least outcome and Grundy periods for at most three moves. It supports the cited reduction; it does not state the large-\(c\) classification or the conditional gcd results audited here. [Low, arXiv:2612.36820v1](https://arxiv.org/html/2612.36820v1)
- Manabe’s September paper, revised in December, classifies pure periodicity. Its abstract explicitly excludes determining general eventual periods with positive preperiod. [Manabe, arXiv:2609.05358v3](https://arxiv.org/abs/2609.05358v3)
- Zhao, Zhang and Shi concern three fixed moves and a varying **fourth** move. Their quadratic examples therefore do not contradict the two-fixed-move theorem. [arXiv:2611.28065v2](https://arxiv.org/abs/2611.28065)
- I checked Ward’s original Conjecture 1 directly: the divisibility and gcd formulation quoted in the reports matches its non-additive case. [Ward’s paper](https://arxiv.org/pdf/1606.04029)

GitHub results included work on pure periodicity and other subtraction-game questions, rather than the general large-third-move theorem.

**Not reached:** the Zenodo records 24485894, 25294952 and 25126564; the attempted arXiv API search; the attempted DataCite API search; and Pan’s arXiv:2611.31336v2 page. Flammenkamp’s thesis was not independently examined in this audit.

### 9.2 AMR-2026-062

Search terms included:

- “agreement subtree”, “caterpillar”, “Pell”, “Delannoy”;
- “common subtree” and “binary tree”;
- arXiv and Zenodo restrictions;
- GitHub agreement-subtree issues, repository code and Left to Solve pull requests.

The July paper of Currie and coauthors was reached in full HTML. Its Theorem 2 supplies the stated triple-exponential bound for arbitrary trees; despite the abstract’s “four-times” wording, the displayed theorem uses \(\operatorname{tw}_3\). It does not give the caterpillar–tree Pell threshold or the bounded-chain Delannoy formulas. Thus `062:155` is not a misquotation on this point. [Currie et al., arXiv:2607.12778v2, Theorem 2](https://arxiv.org/html/2607.12778v2)

The GitHub results concerned other extremal or probabilistic agreement-subtree problems. No complete matching result was found.

**Limit:** the Zenodo-targeted searches did not produce an accessible matching record; DataCite API access failed. This is weaker than a successful exhaustive metadata search.

### 9.3 AMR-2026-064

Search terms included:

- “identifying codes regular graphs minimum”;
- “locating-dominating regular graphs”;
- arXiv and Zenodo restrictions;
- GitHub identifying-code issues, regular-code code searches and Left to Solve pull requests.

A recent arXiv search result on identifying codes in **oriented** graphs concerned orientation complexity, not minima over undirected regular graphs. Its direct page could not be opened, so I did not use it to establish any theorem-level comparison.

The older regular-graph locating-dominating paper was reachable through search and is already acknowledged by 064. It concerns special regular families rather than the full \((d,n)\) theorem. [Abdul Gafur and Saputro](https://onlinelibrary.wiley.com/doi/10.1155/2021/8147514)

The relevant GitHub result concerned the snub-square grid, a different problem. [Left to Solve proposal 91013](https://github.com/lefttosolve2/open-math-agents/pull/91013)

**Limit:** no complete matching six-month record was found, but the inaccessible arXiv page and unsuccessful DataCite access remain search limitations.

### 9.4 AMR-2026-065 and 066

Search terms included:

- “asynchronous push pull rumour fastest graph”;
- “guaranteed rumour spreading best constants”;
- “hub expander”, “constant”, “high probability”;
- arXiv, Zenodo and GitHub restrictions;
- rumour-spreading pull requests in Left to Solve.

The accessible established baseline was Acan and coauthors’ paper. Its abstract distinguishes logarithmic asynchronous lower bounds from the statements applying to both protocols, consistent with the model restriction identified in Finding 1.1. It does not state the sharp constants proved in these reports. [Acan et al., arXiv:1411.0948](https://arxiv.org/abs/1411.0948)

Searches also returned work on geometric social-network models and other protocols. Those results did not contain the all-connected-graph extremal assertions audited here. The targeted GitHub issue and Left to Solve pull-request searches returned no matching rumour-spreading result.

**Limit:** Zenodo searches did not yield a usable matching record. I did not inspect every citing paper or establish priority from a citation database.

## 10. Remaining limits and required corrections

**PROVED findings:** the synchronous star refutes an unqualified logarithmic lower bound; impossible degree pairs and complete graphs refute the literal unrestricted summary in 064.

**COMPUTED findings:** the independent finite checks listed above found no main-theorem exception, and the mandatory 064 calculation was reproduced.

**CONJECTURED assertions remain conjectural:** general Ward gcd cases outside the stated hypotheses; the general validity of \((*)\); affine Grundy preperiods in the scope only tested by 061; and the unrestricted synchronous maximum-average conjecture in 066.

Lean was not run. Its required shared lock is outside the permitted scratch-writing folder, and I did not bypass that restriction. Formalization declarations were inspected, but compilation and axiom claims were not independently certified here.

The concrete corrections required by this audit are:

1. Add **“for the asynchronous protocol”** to the logarithmic lower-bound sentence in 066’s individual README.
2. Add **\(d\le n-1\)** and the **complete-graph ID nonexistence case** to 064’s abstract, individual README and repository README row.

I found no mathematical correction to require in the main theorems of 061–066.
