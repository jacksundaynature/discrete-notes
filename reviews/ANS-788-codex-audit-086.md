# ANS-788 — Adversarial audit

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of AMR-2026-020, AMR-2026-021, AMR-2026-086, AMR-2026-087, AMR-2026-088 and AMR-2026-090. Its Finding 1 applies to version 1 of [AMR-2026-086](../papers/power-law-reversible-reaction-steady-states/paper.md); the abstract and the summaries of version 2 state the assumption (S). The corrections for [AMR-2026-090](../papers/nash-welfare-efx-bounded-values/paper.md) (Findings 2 and 3) are made on 2026-12-26. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `1c5cc1e3abbc09e03efaeff1b684b02be611312d2d660126d0e918f16e646a7a`.

Audited on **2026-12-26 JST**, against repository commit `87fb09829ededc866d851a81bca3110ecc1a02f3`.

**I found no false main theorem under the hypotheses stated in the bodies of these reports.** I found two missing-hypothesis problems in standalone summaries, and one discrepancy between a computational control and its description. None requires changing a main proof.

I found **no error in AMR-2026-087, 088, 020 or 021** within the verification scope described below.

All line references below refer to the relevant report’s `paper.md`, unless another file is named. I did not read or rely on the earlier review files. The published repository was left unchanged.

Labels:

- **PROVED:** a written mathematical argument, including a computer-assisted proof where its finite checks were verified.
- **COMPUTED:** a finite calculation, with its range stated.
- **CONJECTURED:** an observation or extrapolation without a proof.

## Findings, ordered by severity

### 1. AMR-2026-086: the summaries omit the sign hypothesis (S)

**GAP — presentation; repairable.**

Locations: `paper.md:9`, local `README.md:3`, repository `README.md:84`.

The abstract describes the classification for real kinetic orders without stating the restriction

\[
d_i=0\quad\text{or}\quad \operatorname{sign}(d_i)=\operatorname{sign}(\nu_i),
\]

which appears explicitly in `paper.md:19–23`. The repository README gives the same unqualified classification.

**PROVED counterexample to the unrestricted reading.** Take

\[
\nu=(1,-1),\qquad
\alpha=(7,1),\qquad \beta=(1,7),\qquad
k_1=k_2=\frac3{40},\qquad
\kappa_1=\kappa_2=c_1=c_2=1.
\]

Each side has one species, so both sides satisfy the stated “good side” condition. At a steady state,

\[
x_1=1+t,\qquad x_2=1-t,\qquad -1<t<1.
\]

The scalar steady-state equation is \(F(t)=0\), where

\[
\begin{aligned}
F(t)
&=\frac3{40}\left((1+t)^7(1-t)-(1+t)(1-t)^7\right)-t\\
&=\frac{t}{10}\left(-1+21t^2-21t^4-9t^6\right).
\end{aligned}
\]

Put \(Q(z)=-1+21z-21z^2-9z^3\). Then

\[
Q(0)=-1,\qquad Q(1/4)=179/64>0,\qquad Q(1)=-10.
\]

Thus \(Q\) has two distinct roots in \((0,1)\). Descartes’ rule gives at most two positive roots, counted with multiplicity, so these roots are simple. Consequently \(F\) has exactly five simple roots in \((-1,1)\): zero and two opposite pairs. They give five nondegenerate positive steady states.

This example violates (S): its gaps are \((-6,6)\). It therefore **does not contradict Theorem 1**, whose surrounding hypotheses correctly include (S).

**Repair:** add “Under the sign-compatibility assumption (S)” to the abstract and both README summaries.

### 2. AMR-2026-090: the standalone guarantees need the positive-product convention

**GAP — presentation; repairable.**

Locations: `paper.md:9`, local `README.md:3`, repository `README.md:88`.

The body assumes \(m\ge n\) and strictly positive item values, ensuring that the maximum Nash product is positive (`paper.md:13`). The standalone summaries omit this condition.

**PROVED counterexample under unrestricted plain-product maximization.** Let three agents value each of two goods at 1. Every allocation has Nash product zero, so every allocation maximizes the plain product. Giving both goods to one agent fails every positive EFX approximation: an empty agent has utility 0, while deleting one good from the two-good bundle leaves value 1.

This does not contradict either theorem, which inherits `paper.md:13`. Remark 3 (`paper.md:130`) correctly explains the alternative convention for fewer goods: first maximize the number of agents receiving positive utility.

**Repair:** state the positive-product setting in the summaries, or explicitly adopt that alternative convention.

### 3. AMR-2026-090: `sum` mode retains a positivity restriction

**GAP — computational description; minor and repairable.**

Location: `paper.md:139`:

> “If the sum of the utilities is maximised instead of the product, the same program reports violations.”

In `programs/brute.cpp:20–22`, allocations are admitted to the maximizer list only when **every agent has positive utility**, including when `useSum` is true. Thus this control maximizes the sum **among positive-utility allocations**, rather than over all allocations.

**COMPUTED example:** with two agents, three goods, and

\[
v_1=(2,2,2),\qquad v_2=(1,1,1),
\]

the unrestricted maximum sum is 6; the maximum among allocations giving both agents positive utility is 5.

**Repair:** qualify the control’s description, or disable the `pos` filter in `sum` mode. The filter is harmless in the intended MNW setting, where every maximizer has positive product.

## Verification method

I wrote and ran the initial definition-based tests in `independent.py` before opening the supplied program sources. Later checks and certificate replays were not blind.

Additional audit programs are `exact_extra.py`, `summary_counterexample.py` and `supplement.py`. They import no report programs. `replay.py` records selected supplied-checker runs.

For the large \(24/41\) certificate, I adapted the supplied checker in the working folder:

- streamed the first stage;
- stored retained windows as packed integers;
- cached an unchanged legality test;
- used the certificate’s proved left–right reflection symmetry, with orbit weights.

The successful run reproduced the full retained-window count and produced an equality-window list **byte-for-byte identical** to the supplied list. This was a replay of the supplied checker’s logic, not a fresh independent implementation.

Three attempts stopped at the 285-second limit. The completed run used the request’s exception for a computation essential to the proof: **305.83 seconds**, one worker thread, and approximately **1.32 GB** peak resident memory.

## AMR-2026-086 — Power-law reversible reactions

### Main statements with quantifiers

**PROVED.** Fix \(n\ge1\), nonzero real \(\nu_i\), and real gaps \(d_i\) satisfying (S). Consider every choice of nonnegative orders \(\alpha,\beta\) with \(\beta-\alpha=d\), and positive rate and flow constants.

- If each sign side of \(\nu\) either has at most one species or has every nonzero gap of absolute value at least 1, every such system has at most three distinct positive steady states, including degenerate states.
- If a side contains at least two species and a gap strictly between 0 and 1 in absolute value, there exists a choice of orders and positive constants, with those fixed \(\nu,d\), giving at least five nondegenerate positive steady states.
- For every \(n\ge2\), there exists a positive common gap \(\eta\) and an \(n\)-species system with all \(\nu_i=1\), having at least \(n\) positive steady states for odd \(n\), and at least \(n+1\) for even \(n\). The gap may depend on \(n\).

### Definition-based tests

**COMPUTED.**

- 120 exact polynomial cases, with one to three species and sign-compatible integer gaps: no violation.
- 80 one-species cases with gap \(1/2\), converted exactly by \(x=z^2\): no violation.
- The sign-compatible examples
  \[
  x'=-(x-1)(x-2)(x-3),\qquad x'=-(x-1)^3
  \]
  confirm the three-root and degenerate boundaries.
- Independent rational bounds obtained by integer root extraction give signs \(+,-,+,-,+,-\) for both E2 and E5 at
  \[
  t=0,\ 100,\ 10^5,\ 10^9,\ 3\cdot10^9,\ 10^{12}.
  \]
  Hence each has at least five distinct roots.
- The supplied interval checker passed E1–E5, including simplicity checks, and the examples for \(n=2,\ldots,8\).

### Proof audit

| Location | Verdict | Re-derivation |
|---|---|---|
| 39–47: scalar reduction and direction exchange | **CORRECT** | The flow equations force \(x_i=r_i+\sigma_i t\). Under (S), \(w'/w=\sum_i d_i\sigma_i/x_i\ge0\). Exchanging both reaction directions preserves the original vector field and (S). |
| 53: concavity of \(s\) | **CORRECT** | For \(f(t)=\sigma t/(r+\sigma t)\), \(f''=-2r\sigma^2/(r+\sigma t)^3\le0\), for either sign of \(\sigma\). Nonnegative orders preserve concavity, and \(s(0+)=-1\). |
| 57: all gaps zero | **CORRECT** | An analytic, nonzero concave function cannot have three distinct zeros without vanishing on an interval. Thus \(u'\) has at most two zeros, and Rolle gives at most three intersections. |
| 68–78: representation of \(G\) | **CORRECT** | Multiplication by the positive-side factors cancels their denominators. Negative-side inverse powers have nonnegative Taylor coefficients on the positive domain. For \(F=\sum f_kt^k\), \(tF'/F\) has derivative equal to a nonnegative variance divided by \(t\). |
| 80–86: case (i) | **CORRECT** | At a zero of \(D\), \(p=1+s+G\ge1+s>0\), and \(tD'\le p(1-p-s)\le-2sp<0\). Every zero is a strict downward crossing, so there is at most one. |
| 88–100: case (ii) | **CORRECT** | The bounds on \(ts'\), \(t^2s''\) and \(s\) give \(stD'\le-2\delta\alpha_1y^2(1-y)<0\). Here \(\alpha_1>0\) follows from \(s>0\). The endpoints \(\delta=0,1\) belong to the other cases. |
| 66, 102: Theorem 1 | **CORRECT** | At most one zero of \(D=t\varphi'\) gives at most two zeros of \(\varphi\), hence at most two critical points of \(h\). Rolle counts distinct intersections even when they are degenerate. |
| 106–128: limit construction for Theorem 2 | **CORRECT** | The limits at \(T=a^{-1/2}\) and \(\Theta=\theta/a\) have opposite signs. In particular \(D(\Theta)\to3\varepsilon/8>0\). A small vertical shift of \(\varphi\) creates the required alternating extrema; a regular level supplies five simple intersections. |
| 130–132: return to the finite system | **CORRECT** | The exponential approximation converges in \(C^1\) on the chosen compact interval. The five simple roots persist. The determinant formula equates scalar simplicity with nonsingularity of the full Jacobian. |
| 136–157: Theorem 3 | **CORRECT** | The rational derivatives establish the Chebyshev property and interpolation. With \(\lambda=\sqrt\eta\), the displayed remainder is \(o(\eta)\) uniformly on the fixed sample interval. All orders and constants are admissible for sufficiently small \(\eta\). The endpoint signs give the stated parity-dependent count. |
| 33: fixed-\(n\) bound | **CORRECT, for nondegenerate states** | The common support has at most \(n+3=n+2+1\) monomials. Substituting \(k=2\) into the cited fewnomial bound gives \((e^2+3)n^2/2\). This is not a bound stated there for degenerate roots. |

**Abstract/status/README:** the status correctly distinguishes the reviewed note from later changes. The theorem statements are correct with the global hypotheses. The summary qualification in Finding 1 is needed.

## AMR-2026-087 — CUT games

### Main statements with quantifiers

**PROVED, partly computer-assisted.** Let \(C\) be any finite or infinite set of positive integers containing 1, excluding 2, and containing an even element. Let \(x\ge4\) be its least even element and \(y\) its least odd element above 1, or \(y=\infty\) if none exists.

For every positive heap size \(n\):

- If \(y\le2x-1\),
  \[
  G_C(n)=2\left\lfloor\frac{n-1}{x}\right\rfloor+((n-1)\bmod2).
  \]
- If \(y\ge2x+1\), that formula holds through \(n=2x\), but \(G_C(2x+1)=1\).
- If \(2x+1\le y\le3x-1\) and either \(y>19x/9\) or \(x\le60\), the sequence depends only on \(x,y\) and is arithmetic-periodic from its beginning. The four stated period/saltus formulas are correct; the remaining covered cases have their periods and first-period values in the certificates.

The periodicity criterion quantifies over every \(p\ge1\), power of two \(s\), and game satisfying its two hypotheses. The second hypothesis must supply, for every \(e\ge p\) and \(0\le v<s\), an allowed cut consisting of a **nonempty** multiset of excesses below \(p\), optionally augmented by an equal pair. Then

\[
g(qp+r)=qs+g(r)
\]

for every \(q\ge0\) and \(0\le r<p\).

### Definition-based tests

**COMPUTED.**

- 54 cut sets with \(x=4,6,8\), through excess 100; all applicable formula tests and 14 finite period comparisons passed.
- 27 comparisons between the minimal cut set and the largest permitted cut set, truncated only above the largest relevant cut: identical through excess 100.
- \(\{1,4,9\}\), through excess 300: period 40 and saltus 16 passed every available comparison.
- Empty, \(\{1\}\), odd-only cut sets, and \(y=\infty\) for \(x=4,6,8\) passed their boundary checks.
- All 132 supplied certificates passed `check2.py`; covering and period-table checks passed.
- An additional exact check confirmed coverage of all 51 finite parameter points with \(x\le60\) outside the open-cone range.

### Proof audit

| Location | Verdict | Re-derivation |
|---|---|---|
| 66–68: exclusion in Theorem 1 | **CORRECT** | Odd cuts flip the low bit. For even cuts, equality of the quotient XOR would force quotient sum at least \(q\), leaving a negative residue sum because \(c\ge x>r\). |
| 70–75: reachability | **CORRECT** | The four cases exhaust smaller values. The repeated components cancel in pairs. At the boundary \(y=2x-1\), the permitted value \(t=0\) is an excess-zero heap, not an empty heap. |
| 77: sharpness | **CORRECT** | At excess \(2x\), no odd cut above 1 is available; binary cuts cannot give 1; even cuts give 0 or values at least 2. The stated \(x\)-cut reaches 0, so the mex is 1. |
| 83–87: Theorem 3 | **CORRECT** | Lifting a member of nonempty \(M\) shifts only the high bits, since all low values are below the power-of-two saltus. For exclusion, quotient XOR \(q\), quotient sum at most \(q\), and XOR at most sum force equality; the residues would give an illegal move to \(g(r)\). |
| 103–105: T1–T2 | **CORRECT** | The parity windows partition the first period. Sums of two parity intervals give exactly the stated binary-cut interval. |
| 107: T3 | **CORRECT** | Closure under adding window minima supplies a lower bound for every multiset, irrespective of its cardinality. Separate parity tests exclude every even cut at least \(x\) and odd cut at least \(y\). |
| 109–113: T4–T5 | **CORRECT** | The stored witnesses are genuine multisets. An equal pair fills the required excess, and zero padding supplies the exact arity. There are nonempty components outside the pair, as required by Theorem 3. |
| 115–123: parameter coverage and Theorem 2 | **CORRECT, computer-assisted** | The determinant-four lattice argument gives the stated parametrization. The cone and half-line checks cover all sectors below \(d/x=8/9\); the remaining finite cases are covered. All 132 records agree with the four period formulas where applicable. |
| 47–51: corollary | **CORRECT as a reduction to the cited earlier cases** | The new results cover the claimed middle range. The excluded basic cases and \(y>3x\) are imported results, rather than additional consequences of the certificates. |
| 133–141: sector observation | **CONJECTURED beyond the certified cones** | Finite apparent periodicity, especially under a faster relaxed computation rule, does not prove the suggested general formula. The text correctly labels it as an observation. |

**Abstract/status/README:** consistent with what is proved. In particular, Theorem 2 is explicitly computer-assisted, periods are not claimed minimal, and the unresolved strip is retained. **No error found.**

## AMR-2026-088 — Heraclitus walks

### Main statements with quantifiers

**PROVED.** For every set \(S\subseteq\mathbb Z_{>0}\) containing 1 and 2, and every \(s\in S\),

\[
\{a(0),\ldots,a(s)\}
=[-\lfloor s/2\rfloor,\lceil s/2\rceil],
\]

and \(a(s)\) is an endpoint or an inner neighbour of an endpoint.

For every consecutive pair \(s<s'\) in \(S\), writing \(g=s'-s\), every integer index \(s<n\le s'\) satisfies

\[
-\frac{3g}{8}-\frac14
\le |a(n)|-\frac n2
\le \frac g4+\frac12,
\]

and the maximum on that interval is at least \(g/4-1/2\).

Thus every integer occurs when \(S\) is infinite. For finite \(S\), after leaving the interval at \(M=\max S\), the walk proceeds outward by unit steps. For every \(t\ge3\), some finite \(S\) containing 1 and \(t\) fails the checkpoint-set conclusion.

The checkpoint conclusion is an equality **of sets**, not a claim that the terms occur in rank order.

### Definition-based tests

**COMPUTED.** All 512 sets

\[
\{1,2\}\subseteq S\subseteq\{1,\ldots,11\}
\]

passed the checkpoint, endpoint, deviation and finite-tail assertions through \(2\max S+5\). The counterexample construction was independently checked for \(t=5,\ldots,60\).

### Proof audit

| Location | Verdict | Re-derivation |
|---|---|---|
| 47–64: base and first step | **CORRECT** | The eight endpoint cases give distances \(1,2,s,s+1\). If the least unused rank is inaccessible, the outward unit step gives the next rank. The small overlapping cases \(s=1,2\) cause no exception. |
| 66–71: climb and crossing | **CORRECT** | Any competing unused point across the interval requires a step at least \(s'\). The positive tie preference gives exactly the stated ceiling/floor crossing thresholds. |
| 73–77: descent | **CORRECT** | The next point is the least-magnitude reachable unused point on the arrival side. A descent step of size 1 can occur only at the final adjacent pair, since 2 is available whenever more room remains. |
| 79–81: ascent and Theorem 1 | **CORRECT** | The next unvisited point is at distance 1 or 2 by the no-adjacent-pair property. Smaller-rank points on both sides have already been used. Counting distinct visited points fixes the finishing index. |
| 83: corollaries | **CORRECT** | Unbounded checkpoints exhaust all ranks. For finite \(S\), the competing cross-interval step never becomes available, so the final climb continues indefinitely. |
| 90–97: deviation upper bound and maximum lower bound | **CORRECT** | During the climb, \(d=f+j/2\); its final value lies in the stated interval around \(g/4\). Later indices and the bound on arrival magnitude give the same upper bound. The case \(g=1\) is treated separately. |
| 99–109: deviation lower bound | **CORRECT** | The descent has \(\ell\le(E-C)/2\le g/4+1/2\), including \(\ell=0\). Substitution gives \(-3g/8-1/4\). The ascent estimate is stronger by \(1/2\). |
| 111–117: sharpness of \(3/8\) | **CORRECT** | The explicit walk for \(\{1,2,4k\}\) gives deviation \((3-3k)/2\) with gap \(4k-2\), forcing the asymptotic coefficient \(3/8\). |
| 121–126: Proposition 3 | **CORRECT** | For \(t\ge5\), the next value after the \(t\)-checkpoint is \(t-1\), outside \(R_{t+1}\). The two listed short walks settle \(t=3,4\). |

**Abstract/status/README:** match the set-valued checkpoint theorem and do not claim to settle arbitrary infinite \(S\) without 2. The acknowledgement of the earlier special-case mechanism is appropriate to the sources I could inspect. **No error found.**

## AMR-2026-090 — Bounded values and MNW

### Main statements with quantifiers

**PROVED.** For every \(n\ge2\), \(m\ge n\), and strictly positive additive valuation profile:

- If every item value is an integer in \(\{1,\ldots,K\}\), where \(K\ge1\) is an integer, **every** MNW allocation is
  \[
  \beta_K=\min\left\{\frac1q,\frac{q+1}{K}\right\},
  \qquad q=\lfloor\sqrt K\rfloor,
  \]
  EFX.
- If \(K\ge1\) is real and each agent’s largest item value is at most \(K\) times that agent’s smallest, every MNW allocation is \(1/\sqrt K\)-EFX.
- For each admissible \(K\), a two-agent, three-good instance attains the corresponding limiting guarantee. For constants below 1, this excludes every larger EFX factor.

### Definition-based tests

**COMPUTED.** Exhaustive testing of 11,707 two-agent profiles gave:

| Goods | \(K\) | Minimum EFX ratio over all MNW allocations |
|---:|---:|---:|
| 3 | 1 | 1 |
| 3 | 2 | 1 |
| 3 | 3 | \(2/3\) |
| 3 | 4 | \(1/2\) |
| 4 | 2 | 1 |
| 4 | 3 | \(3/4\) |

A further 150 rational profiles, with two or three agents and agent-specific value ranges, passed the squared real-valued guarantee. The supplied exact checker passed its examples through \(K=2000\), arithmetic checks through \(K=400\), and 60 rational real-valued examples.

### Proof audit

For the notation of the paper, single-good optimality gives

\[
\sum_{g\in A_j}\frac{a_g}{x+a_g}\le1.
\]

Selecting two distinct goods realizing the minimum \(s\) and maximum \(D\)—also possible when \(s=D\)—gives

\[
sD\le x^2,\qquad
t\le\frac{x(x+D)}{x+s}.
\]

These are the essential inequalities.

| Location | Verdict | Re-derivation |
|---|---|---|
| 35–58: transfer inequalities | **CORRECT** | Moving one good preserves positive utility for the donor when its bundle has at least two goods. Product optimality gives each summand bound; summing gives the displayed inequality. Cross multiplication gives \(sD\le x^2\). Replacing denominators by \(x+D\) gives the bound on \(t\). |
| 69–73: Theorem 2 bound | **CORRECT** | \((x+D)/(x+s)\) is nonincreasing in \(x\). Substituting \(x\ge\sqrt{sD}\) gives \(t/x\le\sqrt{D/s}\le\sqrt K\). Equality at \(D=s\) is harmless. |
| 77–84: sharp example | **CORRECT** | The six nontrivial allocations have products \(F,G,H\) as listed. The differences \(F-G=b^2-d\) and \(F-H=(b^2-1)+d(b-1)\) are nonnegative. The bad deletion has ratio \(b/d\). |
| 90: \(K=1,2\) | **CORRECT** | Integrality turns \(t<x+1\) into \(t\le x\). |
| 92: \(x\le q\) | **CORRECT** | \(D\le x^2\) gives \(t\le x^2\), hence \(x/t\ge1/q\). |
| 94–108: \(x=q+1\) | **CORRECT** | The strict bounds \(t<q(q+1)+1\) or \(t<K+1\) give the claimed integer bounds, including the transition \(K=q(q+1)\). |
| 110–122: \(x\ge q+2\) | **CORRECT** | The quotient \((x+1)/(x+K)\) is nondecreasing in \(x\). Both subsequent cross-multiplied inequalities hold for \(q\ge2\); the exceptional \(q=1,K=3\) is explicitly correct. |
| 124: Theorem 1 sharpness | **CORRECT** | Both choices of \((b,d)\) satisfy \(1\le b\le d\le K\), \(b^2\ge d\), and \(b/d=\beta_K\). |
| 128–131: Remarks 1–4 | **CORRECT** | Positive utility is explicitly retained in Remark 1. The strict example inequalities establish the tie-breaking assertion. The fewer-goods statement uses the stated refined convention. The zero-value remark does not claim every such instance is bad. |
| 139 and `brute.cpp:20–22` | **GAP in description** | The sum control retains the positive-utility filter; see Finding 3. |

**Abstract/status/README:** the status and attribution distinguish the bound from the earlier sharp example. The standalone domain qualification and control description need the repairs in Findings 2–3. **No error found in either theorem or its proof.**

## AMR-2026-020 — Maximal bar packings

### Main statements with quantifiers

**PROVED, computer-assisted for the optimal lower bounds.**

For every maximal packing of \(\mathbb Z^2\) by horizontal or vertical bars, every translated \(N\times N\) square, and every positive integer \(N\):

\[
\#\text{covered cells}\ge
\begin{cases}
(24/41)N^2-47N,&m=3,\\
(8/17)N^2-46N,&m=4.
\end{cases}
\]

Periodic maximal packings attaining these limiting densities exist.

For \(m=3\), every periodic maximal packing attaining \(24/41\) has the stated covered set \(X\), up to a grid translation, rotation or reflection. There are uncountably many distinct bar packings with covered set \(X\).

For packings invariant under vertical translation by \(h\), without an assumed horizontal period, the stated minima are

\[
\rho_1=1,\quad \rho_h=3/5\ (2\le h\le8),\quad \rho_9=16/27.
\]

### Definition-based tests and certificate replays

**COMPUTED.**

- Exhaustive maximal bar-mask tests on \(3\times3\), \(3\times4\) and \(4\times4\) tori found no violation.
- Independent residue checks verified disjointness, maximality and covered counts \(48/82\) and \(8/17\).
- The exact finite checks reproduced:

| Check | Result |
|---|---|
| \(3\times3\), \(27/47\) certificate | 10,101 windows; minimum 0; 590 equalities |
| \(4\times4\), \(m=4\) certificate | 2,241,993 windows; minimum 0; 15,716 equalities |
| \(4\times5\), stage 1 | 16,368,517 windows; minimum 0; maximum 15,960,645; 180 equalities |
| \(6\times6\), stage 2 | Weighted retained count 116,088,157; minimum 0; 2,446 equalities; no violations |
| Equality-window file | 2,446 lines, byte-identical to the supplied file |
| Uniqueness | 472 covered \(9\times9\) patterns; 328 permitted patterns; all 18 exceptional classes excluded |
| Vertical periods \(1,\ldots,9\) | Every certificate passed, with minimum slack 0; corrupt control rejected |

The period-nine construction and its stated controls also passed.

### Proof audit

| Location | Verdict | Re-derivation |
|---|---|---|
| 68–97, 251–263: Theorem 1 | **CORRECT** | Distinct covered residues identify unique bars. Every row has the stated covered proportion. Checking all residues in both directions excludes every possible added bar. |
| 118–124: legal windows | **CORRECT** | The continuation equivalences encode complete bars locally; empty-run exclusions follow from maximality. Allowing windows that do not extend to a global packing strengthens the check. |
| 145–169: finite inequalities | **CORRECT, computer-assisted** | The formulas match the checker. Since each \(S\ge0\), a negative \(R\) requires \(\Sigma\le2,565,647\). The slightly larger implemented cutoff cannot discard a violation or an equality window. |
| 175–209: summation identity | **CORRECT** | Each shift changes a square sum by \(O(N)\), uniformly in its position. Transposition cancels the \(C\) terms. The surviving coefficients are exactly \(1,889,280,000X-1,105,920,000N^2\). Their ratio is \(24/41\). |
| 211–221: constant 47 | **CORRECT** | The verified extrema justify the error estimates. The displayed arithmetic gives \(K_R=87,588,279,852\), and \(K_R/1,889,280,000<47\). |
| 267–281: Theorem 3 | **CORRECT, computer-assisted** | The finite \(D\ge0\) check passed. Summation gives error \(492,272N\), and \(492,272/10,880<46\). |
| 35–43: minimum-density corollary | **CORRECT** | The uniform square bounds imply the lower-density statements even for nonperiodic packings. The periodic constructions attain them. |
| 289–300: Theorem 4(a) | **CORRECT, computer-assisted** | Periodicity makes the average slack zero, forcing every local slack to vanish. The finite elimination is sound: deleting an unsupported local window cannot delete an actual global configuration. The unique-neighbour property then fixes the covered set. |
| 302–311: Theorem 4(b) | **CORRECT** | The two frame tilings preserve the covered cells. Residue arithmetic excludes overlapping frames. Independent choices in infinitely many disjoint frames give an injection from binary sequences. |
| 313–315: nonperiodic remarks | **CORRECT** | A finite modification preserves density and can be completed maximally using finitely many additions. Integer nonnegative slack with total \(o(N^2)\) gives the asserted local-pattern conclusion at almost all positions. |
| 319–327: \(27/47\) bound | **CORRECT, computer-assisted** | The finite check passed; summation leaves \(1692X-972N^2+O(N)\), giving \(27/47\). |
| 331–355: Theorem 5 | **CORRECT, computer-assisted** | The state graph retains the required horizontal continuation and empty-run information. Vertical placements are checked by disjoint cyclic triples. Summing the verified potential inequalities telescopes, without requiring horizontal periodicity. |

**Abstract/status/README:** correctly distinguish explicit upper constructions, computer-assisted optimal lower bounds, uniqueness, and the narrower Lean results. The repository README separately points to the sequel for \(m\ge5\); the paper’s “not settled here” wording is consistent with that distinction.

I did **not** compile the Lean files: their documented memory requirements, 3.3 and 4.0 GB, exceed this request’s limit. Their claimed compilation and axiom closures are therefore not independently re-established by this audit.

**No error found.**

## AMR-2026-021 — Most frequent subsequences

### Main statements with quantifiers

**PROVED, partly computer-assisted.**

For every finite alphabet size \(k\ge1\) and every nonempty word \(w\) over that alphabet, the normalized exponential growth rate of the maximum subsequence multiplicity in \(w^m\) is

\[
\lambda(w)=1/x^*(w),
\]

where \(x^*\) is the threshold at which the explicitly defined matrices have joint spectral radius 1. Moreover,

\[
\mu_k=\inf_{\text{nonempty }w}\lambda(w).
\]

For binary words, the period-32 certificate proves \(\mu_2\le1.5268\).

For

\[
w=0010110110110100,
\]

every fixed finite binary word \(v\) and every fixed nonnegative bound \(B\) have a threshold \(m_0\) such that, for every \(m\ge m_0\), **no** most frequent subsequence of \(w^m\) is \(uv^ru'\), for any \(r\ge0\) and prefixes/suffixes of length at most \(B\). A word containing another letter cannot occur and is excluded trivially.

### Definition-based tests

**COMPUTED.**

- Literal enumeration of position subsets for 90 binary periodic sources, of source length at most 12.
- 3,720 exact coefficient/count comparisons for the cyclic transfer formula, including empty targets, empty sources and absent letters.
- All supplied upper and lower certificates passed `check.py`, including its controls.
- The rational-interval checker for (F1)–(F3) passed, as did all seven damaged-certificate controls.

The unary boundary agrees with the theorem: central binomial coefficients give \(\lambda=2\), and the one-position transfer matrix has threshold \(x=1/2\).

### Proof audit

| Location | Verdict | Re-derivation |
|---|---|---|
| 19–27: existence of limits | **CORRECT** | Joining occurrences gives supermultiplicativity. The corresponding minima remain supermultiplicative, so Fekete applies; \(2^n\) bounds the quantities above. |
| 50–63: transfer identity | **CORRECT** | The last-position residue records exactly the positive distances \(d,d+p,\ldots\). Starting from \(e_p\) represents the empty occurrence at position zero. Summing endpoints through \(mp\) gives the stated bound. |
| 65–67: strict contraction below \(x\) | **CORRECT** | Entrywise \(A_a(y)\le(y/x)A_a(x)\). Thus \(\rho(y)<1\) when \(\rho(x)\le1\), which supplies a uniform product bound before taking \(y\uparrow x\). |
| 69–74: converse | **CORRECT** | The series \(\sum H(n)x^n\) converges for \(x<1/\lambda\). It bounds all \(A_ve_p\). The strictly positive vector \(\sum_aA_ae_p\) converts this into a bound on every matrix entry of every product. |
| 76–78: infimum over periodic words | **CORRECT** | Fixing the number of chosen positions in each block gives at most \((p+1)^mM(w)^m\) occurrences. Taking roots and then \(p\to\infty\) proves the reverse inequality for the infimum. |
| 82–86: Proposition 2 | **CORRECT** | The downward convex hull is bounded and invariant. Its positive member supplies a positive multiple of the initial vector. The transfer bound then gives the claimed upper rate. |
| 88–93: Proposition 3 | **CORRECT** | An invariant nonzero nonnegative lower vector prevents decay of the repeated product. Strict monotonicity below the threshold gives the contradiction needed for the lower rate. |
| 97–111: bounds and Corollary 4 | **CORRECT, computer-assisted** | All stated certificates passed. The table correctly distinguishes lower bounds for a particular word from a global lower bound for \(\mu_2\). |
| 144–151: (F1)–(F3) | **CORRECT, computer-assisted** | The checker encloses the threshold and eigenvectors, verifies all required contraction inequalities and 196 exit tests, and proves the infinite tail in (F3) using an invariant cone. This is not merely a finite check of \(a_r\). |
| 155–159: Lemma A | **CORRECT** | A sufficiently long run without contraction follows one critical cycle. Fine–Wilf excludes this for a different primitive period, forcing a contraction at bounded intervals. |
| 161–165: Lemma B | **CORRECT** | The critical prefixes approach \(s^*\). Any word leaving the prefix language falls strictly below it by (F2) and nonincrease of \(H\); words remaining in the language reduce to \(a_r<s^*\). |
| 173–184: Lemma C, generating function and variance | **CORRECT** | Conjugation accounts for block boundaries, with factor \(1/(1-t)\) and no extra \(t^{-1}\). The denominator \((1-t)^7\) gives strictly positive variance and strict contraction off the real axis. |
| 186–198: Lemma C, uniformity and maximization | **CORRECT** | The Fourier error is controlled in \(L^1\), uniformly in the coefficient index. Positive-coefficient bounds discard \(r\) outside a linear range in \(m\); the uniform estimate then justifies maximizing over \(r\). |
| 202–210: Theorem 5 | **CORRECT, computer-assisted** | Noncritical periods lose exponentially. Critical periods reduce to finitely many prefix/suffix constants, whose maximum is strictly improved using Lemma B. Palindromic reversal handles the other critical cycle. Empty periods and \(r=0\) are explicitly covered. |
| 214–224: observed maximizers | **CONJECTURED as a structural explanation** | The finite counts do not identify unrestricted maximizers. The text correctly preserves this limitation. |

**Abstract/status/README:** match the established results and identify the computer-assisted components. The theorem excludes one fixed repeated block, not a bounded number of different blocks. **No error found.**

## Prior-work search: the last six months

The target window was **2026-06-26 through 2026-12-26**. I used general web searches and domain-restricted searches on arXiv, Zenodo and GitHub, including these topic strings:

| Report | Search terms |
|---|---|
| 086 | `power-law reversible reaction steady states`; `fully open multistationarity`; `Correia steady states` |
| 087 | `CUT middle odd cut arithmetic-periodicity`; `Ellis Thanatipanonda`; `Davis`; `Yamashita` |
| 088 | `Heraclitus transform Sloane Caveney`; `1 and 2`; `contains 2`; the relevant OEIS identifiers |
| 090 | `Nash welfare bounded values EFX`; `bi-valued goods`; `2610.00122` |
| 020 | `Goddard maximal bar packings`; `clumsy packing`; `mistiling`; `24/41`; `8/17` |
| 021 | `most frequent subsequence Fang Conjecture 5.5`; `subword entropy joint spectral radius`; `periodic subsequence`; `1.5268` |

I additionally searched issues and pull requests in `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`, using the corresponding topic terms and `created:>=2026-06-26`, with up to ten returned records per query.

The relevant findings were:

- **086:** Correia’s December 2026 record contains the mass-action three-state theorem, including degenerate states. That prior result is already acknowledged. I did not locate the full real-order classification or the five-state construction in an earlier record. [Correia, version 2.1](https://zenodo.org/records/25021451).
- **087:** the October Family A and Family B records establish acknowledged earlier cases. Davis’s November proof treats the sharp threshold for equality with the base game, rather than the new middle-range periodicity theorem. [Family A PR](https://github.com/the-omega-institute/trureturing/pull/19800), [Family B issue](https://github.com/the-omega-institute/trureturing/issues/19829), [Davis’s proof](https://itsdavis.com/solved-conjectures/results/cut-family-b/proof/).
- **088:** the OEIS records confirm Caveney’s earlier square-plus-2 and Fibonacci block descriptions. The October factorial issue contains the special-case descent-and-filling proof. I did not find a prior statement for every set containing 1 and 2. [A400196 data](https://github.com/oeis/oeisdata/blob/main/seq/A400/A400196.seq), [A377092 data](https://github.com/oeis/oeisdata/blob/main/seq/A377/A377092.seq), [factorial proof issue](https://github.com/the-omega-institute/trureturing/issues/15013).
- **090:** Lin, Wu and Zhou’s 2026 preprint contains the acknowledged three-value sharp example. Its Example 5.2 supports the attribution in the report. I did not locate the full bounded-range guarantee in the searched records. [Preprint, Section 5](https://arxiv.org/html/2610.00122v1#S5).
- **020:** I found no preceding six-month record containing either complete optimal-density result. Checking the older primary source confirmed Goddard’s conjecture and his stated stronger lower bound \(4m/(2m^2+m+1)\); that attribution is correct. [Goddard’s manuscript, Section 4](https://people.computing.clemson.edu/~goddard/papers/dominoMistiling.pdf).
- **021:** I found no preceding record containing the \(1.5268\) bound or the stated disproof of Conjecture 5.5. Fang’s original conjecture was confirmed in the journal text. The recent length counterexamples concern Conjecture 5.7, which the report correctly distinguishes. [Fang’s journal paper](https://jexpmath.org/index.php/jem/article/download/Vol-1Issue-2Paper-2/Vol-1Issue-2Paper-2/64885), [recent length-result account](https://sarveshkapre.com/blogs/fang-subsequences/).

**Access limitations:** the SeqFan attachment could not be retrieved, so I did not independently verify the report’s quotation from it. Direct Zenodo API searches for all six topic groups failed; some individual records were accessible, while the cited Heraclitus records and Yamashita’s version-3 record were not. Direct arXiv and GitHub search pages also failed in tested cases; indexed searches and the GitHub connector supplied the stated coverage instead.

These searches support the listed attribution checks. They do **not** establish novelty or exclude an unindexed earlier result.
