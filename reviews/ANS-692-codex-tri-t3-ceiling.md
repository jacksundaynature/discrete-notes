# ANS-692 — Review of the strip bound and window-method ceilings

**Verdict:** The strip reduction and potential-function argument are mathematically sound, with the details supplied below. The three window-method ceilings are **PROVED**, including independent exact verification of their witnesses.

The requested height-9 reconstruction was **blocked by sandbox permissions**. Consequently, this review does **not** independently certify the numerical conclusion \(t(3)\ge 0.542961\). I also found an input-range defect in `check.cpp`: an unrestricted positive `mu` can cause signed integer overflow. The specified height-9 parameters are safely below that overflow range.

| Item | Verdict |
|---|---|
| 1. Finite-region domination and passage to \(t(3)\) | **PROVED**, with explicit boundary and symmetry arguments below |
| 2. Transition system and potential inequalities | **PROVED** as a lower-bound criterion; **GAP** if interpreted as proving exact optimality |
| 3. Checker and height-9 reproduction | **ADEQUATE** mathematical checking logic for the specified parameters; **NEEDS FIX** for unrestricted input; **GAP** in this review’s height-9 execution |
| 4. Window-method ceilings | **PROVED**, by hand and independent integer computation |
| 5. Literature | **ADEQUATE** bounded search; no novelty conclusion |

Here **PROVED** denotes an argument given below, including any explicitly identified exhaustive computation. **Numerical** results state their tested range. Statements concerning unexecuted height-8 or height-9 computations remain unverified in this review.

## Sources and integrity

References below use:

- **[S]**: the working note on the strip.
- **[C]**: the working note on the limits.
- **[070]**: the supplied version-3 `paper.md`.

All **22** entries of [S]’s `SHA256SUMS` and all **37** entries of [C]’s manifest matched their files. Nothing listed was missing. The SHA-256 of [S]’s manifest is

```text
1cc6dcf7a452f4abfc93715d4444ba856992bba345a28a559bc0d40036b09b1f
```

I compiled both C++ programs from the supplied sources; I did not execute the frozen binaries.

The new verification programs were written after reading the supplied material. They use separate geometric formulations and do not import the supplied transition generator or `hits` function, but they are **not blind implementations**.

## 1. Strip reduction and the bound for \(t(3)\)

### 1.1 The strip is a valid relaxation — PROVED

The relevant definition is [070], lines 13–17: bars are disjoint three-cell windows in the three specified directions, and maximality means that every window meets a bar.

For the strip
\[
H=\mathbb Z\times\{0,\ldots,h-1\},
\]
allow bars meeting \(H\), require disjointness only inside \(H\), and require every window contained in \(H\) to meet a bar.

Restricting any maximal plane packing to the bars meeting \(H\) gives such a strip configuration. Possible overlaps outside \(H\) are irrelevant. Thus a lower bound proved for every strip configuration applies to restrictions of plane packings.

This also explains why the boundary bars included in [S], `NOTE.md:12`, are necessary: vertical and diagonal bars can have first row \(-2\) or \(-1\).

### 1.2 Domination of finite regions of the same height — PROVED

[S], `NOTE.md:18`, says:

> “\(R\) の重みを横方向に足すと帯の重みになる”

The assertion is correct. For arbitrary finite-region weights, one additional symmetry step is needed to obtain the single shared function \(b\) used by the program.

Suppose \(R\subset H\) has a certificate as in [070], Proposition 8, with weights \(c_d(x,s)\), normalization \(S\) in each direction, and minimum weight at least \(T\). Extend the weights by zero and put
\[
a(s)=\sum_x c_1(x,s),\qquad
b_2(s)=\sum_x c_2(x,s),\qquad
b_3(s)=\sum_x c_3(x,s).
\]
Each of these functions has total \(S\).

For every horizontal translate \(R+(u,0)\), the restriction of a strip configuration is an admissible finite-region configuration. Its translated certificate weight is therefore at least \(T\). Summing these inequalities over a long interval of translations gives
\[
\text{strip weight over \(N\) columns}\ \ge NT-O(1).
\]
The boundary error is bounded because the certificate has finite support and bars have bounded diameter.

Hence these translation-invariant strip weights certify average weight at least \(T\).

To make the weights of directions 2 and 3 equal, use
\[
\sigma(x,y)=(y-x,y).
\]
This preserves the strip, reverses horizontal bars, and exchanges vertical and diagonal bars without changing their lowest row. Both a configuration and its reflected configuration satisfy the preceding bound. Adding the two inequalities gives integer strip weights
\[
a'(s)=2a(s),\qquad b(s)=b_2(s)+b_3(s),
\]
with normalization \(2S\) and certified average at least \(2T\). Therefore
\[
\frac{3(2T)}{2S}=\frac{3T}{S}.
\]

Thus the optimized strip method with the program’s shared \(b\)-weights is never weaker than a finite-region certificate contained in the same height.

The 61-cell hexagon in [070], Section 6, occupies nine rows, so the comparison asserted in [S] applies.

### 1.3 Conversion of strip weight to density — PROVED

This verifies [S], `NOTE.md:13–14`.

Take a periodic maximal plane packing. A finite-index period lattice contains horizontal and vertical periods, so choose a rectangular period of dimensions \(L,M\).

Let \(h_d\) be the number of direction-\(d\) bars per cell. For each of the \(M\) vertical translates of the strip, take its average weight per column. Averaging these quantities over the vertical translates gives
\[
S(h_1+h_2+h_3).
\]
Indeed, each orientation’s row-weight function has total \(S\). Counting a boundary-crossing diagonal bar at its first visible column instead of its full starting column only shifts its horizontal counting position and does not change this average.

If every strip configuration has average weight at least \(\mu\), then
\[
S(h_1+h_2+h_3)\ge\mu.
\]
Disjoint three-cell bars have covered-cell density
\[
D=3(h_1+h_2+h_3).
\]
Consequently
\[
D\ge\frac{3\mu}{S}.
\]
Taking the infimum over the periodic maximal packings used in [070] proves
\[
t(3)\ge\frac{3\mu}{S}.
\]

There is no missing strip-height factor.

### 1.4 Reachability from state zero — PROVED

The important sentence is [S], `NOTE.md:16`: only states reachable from state zero need be checked.

Here is a precise boundary argument.

Start with any bi-infinite strip configuration and fix a column \(A\). Remove every bar whose leftmost strip cell is left of \(A\). Every removed strip cell has column at most \(A+1\), because a bar’s horizontal span is at most three columns.

Consider windows contained in the half-strip \(x\ge A\). If such a window becomes unblocked after this removal, it previously met a removed bar. It therefore contains a cell of column at most \(A+1\), and all its cells have column at most \(A+3\).

Whenever one of these windows remains unblocked, add that window itself as a bar. This preserves disjointness inside the strip. Only finitely many windows can require attention, and every added bar lies in columns \(A,\ldots,A+3\). Adding bars cannot unblock another window.

The resulting half-strip configuration:

1. starts with no incoming reservations or uncovered history at column \(A\), hence with state zero;
2. blocks every window contained in the half-strip;
3. agrees with the original configuration beyond column \(A+3\).

After two further columns, its stored histories also agree with the original ones. Thus the original configuration’s eventual states are reachable from zero.

The modification changes only finitely many columns, so it does not change the limiting average weight of a periodic configuration. This justifies the reachability restriction without assuming that every formally possible state is reachable.

## 2. Transition system and potential inequalities

### 2.1 State information and transitions — PROVED

The meanings in [S], `check.cpp:2–4`, are sufficient:

- codes \(0,\ldots,8\) store the horizontal and diagonal uncovered runs;
- code 9 denotes the second cell of a horizontal bar;
- code 10 denotes a covered cell with no remaining strip reservation;
- code 11 denotes the second cell of a diagonal bar.

For a free current cell, leaving it uncovered is allowed exactly when doing so completes no uncovered three-cell window. The tests in `check.cpp:27` cover the horizontal, diagonal and vertical directions.

The alternatives in `check.cpp:28–29` include:

- all three directions starting in the current row;
- vertical bars entering from lowest rows \(-1,-2\);
- diagonal bars entering from below.

The vertical and diagonal bars with lowest row \(-2\) have the same one-cell strip footprint and the same weight. Keeping one representative is sufficient.

Reservations prevent overlapping bars from producing a valid infinite continuation. Some finite prefixes can reserve bars that would collide two columns later; those branches subsequently die. They cannot create an invalid infinite walk or an artificially cheap cycle.

### 2.2 Top-row identifications — PROVED

This verifies [S], `NOTE.md:17`, `strip2.cpp:16`, and `check.cpp:19–20`.

A diagonal run of length one stored at the top row cannot constrain a later in-strip window: its next continuation lies outside the strip. Its distinction from zero can therefore be discarded.

Similarly, a diagonal second cell in the top row has no remaining strip cell after it. It can use the same code as any other covered cell with no reservation.

These identifications discard only information about cells outside the strip.

### 2.3 The potential certificate — PROVED

Suppose every checked transition \(s\to t\), of column cost \(c\), satisfies
\[
p(s)+\mu\le c+p(t).
\]
For a walk \(s_0,\ldots,s_N\), summation gives
\[
\sum_{i=0}^{N-1}c_i
\ge N\mu+p(s_0)-p(s_N).
\]
There are finitely many certificate states, so the final potential difference is bounded. Division by \(N\) proves that every infinite walk has lower average cost at least \(\mu\).

Together with Section 1, this proves the claimed lower-bound mechanism.

The certificate need only contain state zero and be closed under every generated successor. It need not prove that every listed state is reachable. Extra states impose additional inequalities and do not weaken the conclusion.

### 2.4 Exact minimum versus certified lower bound — GAP if exactness is intended

The inequalities prove
\[
\text{minimum average}\ge\mu.
\]
They do not by themselves prove equality.

In particular, minimum slack zero is insufficient. A two-edge cycle with costs \(1,3\), potential zero and \(\mu=1\) has a zero-slack edge, but its minimum cycle average is \(2\).

Likewise, rejection after increasing `mu` with the potential held fixed proves only that the old potential no longer works.

For an exact-minimum claim, supply a matching closed walk of mean \(\mu\), or another exact upper-bound certificate. For the intended claim \(t(3)\ge3\mu/S\), exact optimality is unnecessary.

### 2.5 Independent small-state comparison — numerical, exhaustive for \(h=3,4\)

I wrote `strip_geometry_review.py`, using explicit clipped bar footprints. It constructs the reachable weighted transition relation and compares it with an instrumented copy of the checker’s recursion. Costs encode the bar-row counts as base-16 digits, so the comparison checks the weight categories rather than merely one accidental choice of weights.

| Height | Reachable states | Raw checker transitions | Distinct weighted transitions | Result |
|---|---:|---:|---:|---|
| 3 | 138 | 1,888 | 1,417 | All matched |
| 4 | 793 | 18,297 | 13,748 | All matched |

Transition multiplicities are immaterial to the minimum-weight problem; equivalent alternatives can give the same weighted transition.

These computations support the model and boundary handling. They do not replace the requested height-9 check.

## 3. Checker, reconstruction and controls

### 3.1 What `check.cpp` actually verifies — ADEQUATE for the specified inputs

The checker does not read the layered graph used by the search. Its column recursion is structurally separate from `strip2.cpp`’s row-layer construction.

The relevant checks are:

| Requirement | Source |
|---|---|
| Nonnegative weights and both normalization sums | `check.cpp:31` |
| Complete key/potential arrays and no trailing certificate bytes | `check.cpp:32` |
| Strictly ordered distinct keys and permitted encodings | `check.cpp:33` |
| Inclusion of state zero | `check.cpp:34` |
| Every generated successor belongs to the certificate | `check.cpp:22` |
| Every generated transition satisfies the potential inequality | `check.cpp:22` |

Thus the checker tests the certificate properties required by the proof. It does not trust the search program’s graph, convergence test or claimed minimum.

For the supplied weights I independently verified
\[
\sum a=\sum b=1{,}000{,}000
\]
at both heights 8 and 9.

### 3.2 Input-range defect — NEEDS FIX

`check.cpp:31` permits every positive representable `mu`, whereas line 22 evaluates

```cpp
long long z=c+pot[j]-ps-mu;
```

This can overflow.

Using the independently generated height-3 certificate, normalized weights
\[
a=(5,5,5),\qquad b=(3,3,3,3,3),\qquad S=15,
\]
and one potential raised by \(10^6\), I ran a sanitizer build with
\[
\mu=9223372036854775807.
\]
The certificate’s structure and weight normalization pass the preliminary checks. UndefinedBehaviorSanitizer then reports at `check.cpp:22`:

```text
signed integer overflow:
-999995 - 9223372036854775807
cannot be represented in type 'long long'
```

This is an input-validation defect, not a counterexample to the supplied height-9 certificate.

A simple arithmetic safeguard is to reject
\[
\mu>hS.
\]
There are at most \(h\) charged bar initiations in a column, each of weight at most \(S\), so this is a safe upper bound for meaningful inputs. With the existing bounds on \(h,S\), and 32-bit potentials, subsequent arithmetic is then safely within `long long`.

For robust parsing, replace `atoi`/`atoll` by checked conversions that reject out-of-range or malformed arguments.

The specified values \(\mu=180987\), \(S=10^6\) are safely inside the arithmetic range. This defect does not invalidate an otherwise successful run with those values.

### 3.3 Height-9 reconstruction — GAP caused by the environment

Both source builds succeeded:

```text
clang++ -O3 -std=c++17 -pthread strip2.cpp -o strip2_review
clang++ -O3 -std=c++17 -pthread check.cpp -o check_review
```

I attempted the reconstruction under the supplied monitor, with a 3300 MB limit and a 1200-second timeout:

```text
python3 guard.py 3300 1200 \
  nice -n 15 ./strip2_review 9 40 build g9.bin
```

The environment rejected both required operations:

```text
nice: setpriority: Operation not permitted
PermissionError: [Errno 1] Operation not permitted: 'ps'
```

Following `AGENTS.md`, I stopped this line instead of bypassing either restriction. Neither `g9.bin` nor `g9.bin.pot` was produced.

Accordingly, I did **not** independently verify:

- the height-9 certificate hash in [S], `NOTE.md:40`;
- the 5,714,007-state certificate;
- the 1,515,636,923-transition run;
- the reported minimum slack zero;
- the height-9 memory maximum;
- the height-8 full certificate run.

The counts in [S], `NOTE.md:26–31`, remain author-reported in this review.

Therefore the numerical conclusion
\[
t(3)\ge0.542961
\]
must remain **unconfirmed by this review’s full execution**. The mathematical argument needed to infer it from a successful certificate check is proved above.

### 3.4 The five controls — meaningful, with limited scope

The controls in [S], `NOTE.md:32`, test distinct failure modes.

| Control | What it tests |
|---|---|
| Raise `mu` | Evaluation of the potential inequalities |
| Break a weight sum | Normalization required for the density conversion |
| Move weight while preserving sums | Dependence on individual weights |
| Remove a nonzero state | Successor closure of the certificate |
| Raise one potential | Dependence on the supplied potential values |

None independently validates the geometric model or establishes exact optimality.

I reproduced all five **types** of control using the independently generated height-3 certificate. Its unchanged run returned:

```text
h 3 states 138 transitions 1888 least slack 0
mu 1 S 15 : OK, t(3) >= 3*mu/S
```

The mutations gave:

| Mutation | Observed result |
|---|---|
| Raise `mu` to 100 | Exit 1, slack \(-99\) |
| Increase one weight by 1 | Exit 3, normalization rejected |
| Transfer 5 between horizontal weights | Exit 1, slack \(-3\) |
| Remove the middle nonzero state | Exit 3, missing successor detected |
| Raise its potential by \(10^6\) | Exit 1, slack \(-999999\) |

I also ran the actual height-9 wrong-sum input `c1.txt`; it was rejected before certificate loading.

The other original height-8/9 controls were not rerun because their certificates were unavailable.

## 4. Window-method ceilings

### 4.1 Averaging proof — PROVED

The assertion in [C], `NOTE.md:7–8`, is correct.

An important detail is that physical translation acts differently on the position coordinates for the three directions. Translation by \((u,v)\) sends
\[
\begin{aligned}
(1,e,x,y)&\mapsto(1,e,x+u,y+v),\\
(2,e,x,y)&\mapsto(2,e,x+v,y+u),\\
(3,e,x,y)&\mapsto(3,e,x+u-v,y+v).
\end{aligned}
\]
Each coordinate map is unimodular and preserves \((d,e)\).

Let \(L\) have index \(D\), and let
\[
F=\{\tau_\ell p_j:\ell\in L,\ 1\le j\le n\}
\]
meet every window. Take any finite certificate \(c\), normalized to \(S\) in each of its six \((d,e)\) classes, with certified minimum \(T\).

For every representative \(r\) of \(\mathbb Z^2/L\), the translated family \(\tau_rF\) meets all windows of \(Q\). Since the certificate has finite support, this gives
\[
\sum_{p\in\tau_rF}c(p)\ge T.
\]
Summing over the \(D\) representatives and using the unimodular coordinate actions,
\[
DT
\le
\sum_{j=1}^n\sum_{z\in\mathbb Z^2}c(\tau_zp_j)
=nS.
\]
Thus
\[
\boxed{\frac{m^2T}{S}\le\frac{m^2n}{D}}.
\]

If templates duplicate an orbit, counting them with multiplicity still gives a valid upper bound because all weights are nonnegative.

These families need not be disjoint packings: Section 4’s certificates constrain arbitrary families of positions meeting \(Q\). That distinction is essential.

### 4.2 Independent integer verification — PROVED by exhaustive finite checks

The witnesses are the final successful arrangements in:

- [C], `s2.txt:6`;
- [C], `s4.txt:6`;
- [C], `s6.txt:7`.

My `ceiling_review.py` does not call `lev.hits`. It uses actual discrete bars and windows:

1. Set \(q=4\), so the window length is \(K=4m\).
2. Find an integer bar start realizing each declared \((d,e,x,y)\).
3. Enumerate intersections by common lattice cells, including the additional \(1\) in the starts of window types 2 and 3.
4. Reduce the resulting window indices modulo the physical period lattice.
5. Check every window residue of all three types.

Write the lattice as
\[
L=\langle(C,0),(A,B)\rangle,\qquad D=CB.
\]

| \(m\) | \((C,A,B)\) | \(D\) | \(n\) | Covered residues by type | Exact ceiling |
|---|---|---:|---:|---|---|
| 2 | \((6,2,6)\) | 36 | 16 | \(36,36,36\) | \(16/9\) |
| 4 | \((98,80,1)\) | 98 | 12 | \(98,98,98\) | \(96/49\) |
| 6 | \((289,81,1)\) | 289 | 16 | \(289,289,289\) | \(576/289\) |

All three arrangements cover every window residue.

I also removed **each** listed position in turn. Every removal destroyed coverage:

| \(m\) | Positions individually removed | Range of uncovered residues |
|---|---:|---:|
| 2 | 16 | 4–7 |
| 4 | 12 | 14–20 |
| 6 | 16 | 30–42 |

Combining these computations with the averaging proof establishes all three claimed ceilings.

### 4.3 Scope of the conclusion — ADEQUATE with qualification

These are upper bounds on the certificate value \(m^2T/S\), for the certificate class in [070], Section 4. They are not claims of sharpness, and they are not upper bounds on \(t(3)\).

In particular, this certificate class cannot reach \(2\) for any of the three fixed values \(m=2,4,6\).

The extrapolations in [C], `NOTE.md:38–49`, remain **heuristic**. Finite timing samples do not prove an intrinsic computational barrier near \(1.75\), a universal state-growth law, or the impossibility of better algorithms. The categorical wording in the final paragraph should be softened to describe the present implementation and observed searches.

## 5. Literature

### 5.1 Established methodological background

The reduction of long-run cost on a finite transition graph to minimum cycle mean is classical. A suitable reference is R. M. Karp, “A characterization of the minimum cycle mean in a digraph,” *Discrete Mathematics* **23** (1978), 309–311. The publisher’s indexed abstract and Berkeley technical-report record identify this problem and its algorithmic characterization. [Karp, publisher record](https://www.sciencedirect.com/science/article/pii/0012365X78900110), [Berkeley report](https://www2.eecs.berkeley.edu/Pubs/TechRpts/1977/29121.html).

The potential-function certificate is also standard: subtract the candidate mean from edge costs and certify nonnegative reduced costs. Young, Tarjan and Orlin explicitly discuss shortest-path potentials and the minimum-mean-cycle connection. This is an appropriate reference for [S]’s checking mechanism. [Young–Tarjan–Orlin, *Faster Parametric Shortest Path and Minimum Balance Algorithms*](https://www.cs.ucr.edu/~neal/Tarjan91Faster.pdf).

For the packing context, Walzer, Axenovich and Ueckerdt discuss sparse maximal packings of finite cell shapes, including periodic approximation of the minimum density. That is relevant general background, but does not by itself establish the constants reviewed here. [*Clumsy packings with polyominoes*, author manuscript](https://iag.math.kit.edu/downloads/discrete-math/MA-papers/a-walzer-ueckerdt-clumsy-domino.pdf).

Perino, Matoz-Fernandez, Pasinetti and Ramirez-Pastor study straight rods on the triangular lattice using random sequential adsorption, jamming and percolation simulations. Their stated objective concerns the random process rather than the smallest density among all maximal packings, so its jamming results must not be substituted for the extremal quantity \(t(3)\). [arXiv:1703.07680](https://arxiv.org/abs/1703.07680).

### 5.2 Search scope and limitations

The searches were completed on **2026-12-25**, before the final recorded time **22:04:31 JST**.

The web queries were:

```text
"clumsy packing" "triangular"
"triangular lattice" "maximal" "rods" minimum density
"minimum mean cycle" potential certificate Karp 1978
site:arxiv.org "triangular lattice" "rods" jamming
"clumsy packings" polyominoes Walzer Axenovich Ueckerdt
"triangular lattice" "saturation number" straight
site:oeis.org "clumsy" triangular
site:github.com/the-omega-institute/trureturing "triangular" packing
"maximal packings" bars triangular lattice minimum strip
site:oeis.org "triangular" "packing" "maximal"
minimum density dominating sets grids strips minimum mean cycle algorithm
"A characterization of the minimum cycle mean in a digraph" Karp 1978 309 311
Goddard "Clumsy packing of rectangles" 1995
site:arxiv.org "triangular lattice" "minimum" "maximal packing"
```

I also searched GitHub issues in `the-omega-institute/trureturing` and pull requests in `lefttosolve2/open-math-agents`, using each of:

```text
"triangular" "packing"
"clumsy"
"triangular lattice" "bar"
```

Returned titles were screened. The focused trureturing query returned no issue; the focused Left to Solve query returned unrelated-looking titles, including spin-model results. This was not an exhaustive inspection of repository code, issue bodies or all pull requests.

No matching earlier proof of the three ceilings or the particular height-9 bound was located in this bounded search. That is **not a novelty certification**. Some publisher pages could not be opened directly; indexed metadata and accessible author manuscripts supplied the references above.

No MathOverflow page or Stack Exchange API was used.

## Reproducibility and required follow-up

All new programs and logs are in the assigned working directory:

| File | Purpose |
|---|---|
| `ceiling_review.py`, `ceiling_review.log` | Manifest checks, geometric ceiling verification and all removal controls |
| `strip_geometry_review.py`, `strip_geometry_review.log` | Exhaustive height-3/4 transition comparison |
| `checker_controls_review.py`, `checker_controls_review.log` | Small certificate, five control types and overflow reproduction |
| `build9.log`, `build9.guard.log` | Record of the blocked height-9 attempt |

The remaining requirements for a fully independently reproduced strip result are:

1. Run the frozen height-9 reconstruction and unmodified checker in an environment permitting the required priority and memory monitoring.
2. Confirm the certificate hash, state count, transition count and nonnegative minimum slack.
3. Retain “certified lower bound” wording unless a matching exact-minimum witness is supplied.
4. Fix the checker’s argument parsing and `mu` range.

The hand proofs and the three ceiling constants pass this review. The height-9 numerical certificate remains pending the blocked full execution.
