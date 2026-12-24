**ANS-564 — Referee report on NOTE12**

**Verdict: GAP in the submitted text as written, repairable as described below.** The intended theorem for fixed \(a,b,r\) and sufficiently large \(c\) is **PROVED after these proof expansions and a threshold-wording correction**. The divisor conclusions do not require the conjectured absence of rotation symmetry.

Two statements require correction:

- Line 14 must not assert a threshold \(C\) uniform in \(a\).
- Line 176 reverses the predicted and actual periods in both examples.

All line references below refer to the submitted `NOTE12.md`.

| Requested item | Verdict |
|---|---|
| 1. Fixed-\(a\) eventual-period table | **PROVED with the finite-horizon repairs below** |
| 1. Affine increment of the least preperiod | **GAP at line 164; repaired below** |
| 2. Comparison lemma, including boundary cases | **PROVED** |
| 2. Monotonicity, non-expansiveness, and orbit classification of \(G\) | **PROVED** |
| 2. §5(B), backward argument | **PROVED after making the boundary conditions and finite-to-infinite induction explicit** |
| 2. §5(A), barriers and extremal chains | **PROVED after making the fixed-window transfer explicit** |
| 3. Description of remaining open questions | **PROVED as a scope description**, subject to the qualifications below |
| 4. Numerical replay | **Partly reproduced; one additional replay was blocked before execution** |

All **39 entries** in `SHA256SUMS` matched. NOTE12’s SHA-256 is:

```text
8724a698e9b80d74ba278ffa14d7f57e89d3c7ec642f663609b8ca94da39b265
```

This was not a blind proof review: I read the supplied arguments before completing every independent derivation. The independent numerical checkers import none of the supplied mathematical programs. No novelty claim or independent literature-search claim is made here.

**Threshold wording — WRONG if interpreted as uniform in \(a\) (line 14).**

The sentence

> “There is C (depending on N, D, I, y)”

should allow dependence on \(a\), or state the hypothesis as sufficiently large \(M\). For fixed \(a,b,r\), this correction preserves the intended asymptotic theorem.

Uniformity of \(C\) in \(a\) is false. For every integer \(a\ge1\), take
\[
N=3,\quad D=1,\quad I=0,\quad y=1,\quad M=1.
\]
Then
\[
b=5a+1,\qquad h=6a+1,\qquad c=7a+2.
\]
The strict (A) inequality holds, since \(Ny=3>(I+1)D=1\). However,
\[
(\ell,p)=(9a+2,\,4a+1),
\]
rather than \(p=a+c=8a+2\). These \(c\)’s are unbounded while \(N,D,I,y\) remain fixed.

Here is a hand-verifiable description of this family. Put
\[
U=0^a1^a,\qquad V=U^2\,2.
\]
The Grundy word is
\[
U^3\,2\,U\,2\,0^{a-1}3\,1^{a-1}2\,V^\infty. \tag{F}
\]
The initial finite word follows by substitution into the mex recurrence. For the cyclic tail, with \(q=4a+1\),
\[
b\equiv a\pmod q,\qquad c\equiv-a\pmod q,
\]
and inspection of the five runs of \(V\) gives
\[
V(t)=\operatorname{mex}\{V(t-a),V(t+a)\}.
\]
During the first \(c\) positions of the displayed tail, the only option-value deviations from that circular calculation occur at tail offsets
\[
3a,\quad4a,\quad5a+1,\quad6a+1.
\]
Their actual option sets are respectively
\[
\{0,2\},\quad\{0,1,3\},\quad\{0,2\},\quad\{1,3\},
\]
whose mex values are the required \(1,2,1,0\). Thereafter every option lies in the tail, proving (F).

The tail has exactly one \(2\) per \(q\) positions, so its least period is \(q\). Its preceding \(1^{a-1}2\) already agrees with that periodic continuation, whereas the \(3\) at position \(9a+1\) does not. This proves the stated least preperiod.

A safe replacement for line 14 is:

> Fix \(a,N,D,I,y\) as in (0). There exists \(C=C(a,N,D,I,y)\) such that the conclusions hold whenever \(c=Mh+r\ge C\).

**Recurrence and comparison lemma — PROVED (lines 32–101).**

The monotonicity induction at line 39 is valid. At the births of the short and long terms, the necessary comparisons are supplied by
\[
D\ge0,\qquad Y=MD+y\ge MD.
\]
Thus missing terms do not introduce an unhandled downward jump.

For \(N\ge2\), the induction on \(i+i'\) in §2 closes. In particular:

- The \(i=0\) and \(i'=0\) cases use only explicit values with indices at most \(J\).
- In the regular \(s\ne s'\) case, both reduced indices are nonnegative and the induction parameter decreases.
- In case (e) with vector \(\widetilde p\), the auxiliary induction hypothesis uses \(\widetilde p-\widetilde q\), which is among the retained vectors.
- The omitted vector \(\widetilde q-\widetilde p\) is not silently needed.
- The estimates involving \(M-1\) and \(M-2\) remain valid when \(M=1\), using the stated nonnegativity and maximum with zero.

For \(N=1\), it is cleaner to replace the last sentence of §2 by a separate calculation. Here \(I=0,J=M\), and direct induction in (1) gives
\[
x_K=A_K=KD\qquad(K\ge0).
\]
For example, the long maximum term is at most \(KD\), because \(y\le D\), and the long minimum term is at least \(KD\), because \(y\ge0\). Every comparison inequality then reduces to a scalar inequality. This avoids interpreting expressions involving \(N-2=-1\).

The endpoint values \(y=0,y=D\), and \(D=a\) cause no additional problem. Empty word intervals are allowed, and the half-open conventions preserve the endpoint exclusions in the mex argument.

Consequently, Lemma 1 follows from (3). Its two nontrivial checks are correctly distinguished: a \(B\)-position needs both a zero option and a one option, and a \(B^*\)-position needs the corresponding checks with the next-unit caps. The proof supplies both.

**The map \(G\) and its three orbit outcomes — PROVED (lines 105–128).**

The state space is preserved because all three arguments are nondecreasing and satisfy the same additive \(N\)-periodicity. Median preserves both properties.

Monotonicity and commutation with adding constants immediately give non-expansiveness. If
\[
u-\varepsilon\le v\le u+\varepsilon,
\]
then
\[
G(u)-\varepsilon\le G(v)\le G(u)+\varepsilon.
\]
The suprema are finite because differences of states are \(N\)-periodic.

The strict cases use the correct moving frames:
\[
P^N u=u+Ny-(I+1)D,\qquad R^N u=u+Ny-ID.
\]

In case (A), \(P^{-t}u^t\) increases and is bounded above. It therefore stabilizes in finitely many steps, since it has only \(N\) integer coordinates to consider. At stabilization, a strict violation of \(P^{-1}v\le v\) forces a plateau extending indefinitely to the right, contradicting \(v_{K+N}=v_K+D\). The reversed argument proves (B).

In case (H), the bounding states exist also at equality: the relevant \(N\)-th powers are either identity or translations in the required direction. The bounded orbit is eventually periodic. On a nonconstant periodic orbit, there are both positive and negative time differences. Propagating a maximal positive difference forces
\[
Ny=(I+1)D,
\]
while propagating a minimal negative difference forces
\[
Ny=ID.
\]
Together these contradict \(D>0\). Thus the periodic orbit is constant.

This proves the classification, including both equality boundaries. It does not prove the additional rotation-symmetry assertion left open in §10.

**Finite-horizon issue in §5 — GAP as written, with the following repair.**

Lemma 3 is explicitly a finite-horizon assertion. For fixed \(M\), its displayed clean intervals eventually become empty, since their lengths are
\[
J-t(N+1).
\]
Thus it cannot simply be applied for arbitrarily large \(t\) with the same \(M\).

The repair is to use Lemma 3 only through a fixed number of turns, and then hand over to an exact recurrence or a fixed-window evolution.

In case (H), apply Lemma 3 through \(T+1\). Since \(u^{T+1}=u^T=u\), it supplies a sufficiently long consecutive interval on which \(x=A=u\). Choose \(M\) large enough that this interval contains the entire recurrence memory. The state \(u\) itself satisfies (1), because
\[
Pu\le u\le Ru.
\]
Forward induction in \(K\) then extends \(x=A=u\) forever. This proves line 134 without an infinite-horizon application of Lemma 3.

**§5(B), backward defects — PROVED with two explicit additions (lines 136–141).**

First, make the earlier-region lower bound explicit. Enlarge \(T\), if necessary, so that \(u^T\) lies below every earlier orbit state. This is possible: after entry into (B), the orbit decreases, and
\[
R^N u=u-(ID-Ny)
\]
lowers every coordinate by a positive integer. For any subsequent region \(R_t\), its left state \(w=u^{t-1}\) is then a lower bound for all earlier states.

On a fixed finite horizon, Lemma 3 transfers that lower bound to \(x,A\). Choose \(M\) so that the intervening clean stretches are longer than the short steps used in the defect argument. This justifies the assertion that a short backward step cannot leave the current region and land in another region without meeting a clean stretch.

With these boundary conditions, the backward argument is valid:

1. A defect
   \[
   A_{k-nN+s}<x_k-nD
   \]
   has \(nN>s\).

2. Tracing the maximum defining \(A_k\) backwards either replaces the defect by
   \[
   (k-1,n,s+1)\quad\text{or}\quad(k-N,n-1,s),
   \]
   or reaches a long term \(Q_k\).

3. Tracing the other element through the minimum defining \(x\) either continues within the same finite region or reaches a long minimum term.

4. That long step produces a defect one turn earlier:
   \[
   k^*=k-J-1,\qquad
   A_{k^*-(n+1)N+s+1}<x_{k^*}-(n+1)D.
   \]
   Hence \(s\) increases by at least one per backward turn.

Once \(s\ge N\), the lower bound by the right state and upper bound by the left state give exactly the contradiction at line 139:
\[
D<w_k-(Rw)_k
  =w_k-w_{k-I}-y
  \le D-y.
\]
This includes \(y=0\). The strict (B) case automatically has \(N\ge2\).

Second, Claim 1 need only be established on a finite interval. The following simultaneous induction supplies the infinite tail and removes the quantifier gap.

Put
\[
K_0=(T+N+3)J.
\]
Use the finite-turn argument to establish
\[
A_L\le A_{L-N}+D
\qquad(K_0-J\le L<K_0),
\]
and use the preceding clean stretch to seed
\[
x_K=A_{K-J}+Y
\qquad(K_0-N\le K<K_0).
\]

For \(K\ge K_0\), assume these properties at the smaller indices already reached. Then
\[
P_K=x_{K-N}+D
    =A_{K-J-N}+Y+D
    \ge A_{K-J}+Y=Q'_{K+1}.
\]
Also \(A_K\ge P_K\) and \(P'_{K+1}\ge P_K\). Therefore
\[
x_K=A_{K-J}+Y.
\]
The other maximum terms are at most \(P_K\), so
\[
A_K=P_K=A_{K-J-N}+Y+D.
\]
This last identity also gives
\[
A_K=x_{K-N}+D\le A_{K-N}+D,
\]
which propagates Claim 1 itself.

Thus the simultaneous induction continues indefinitely. In particular,
\[
x_{K+J+N}=x_K+Y+D,\qquad
A_{K+J+N}=A_K+Y+D
\]
eventually, as required.

**§5(A), barriers and extremal chains — PROVED with an explicit fixed-window handoff (lines 143–150).**

The barrier inequalities at line 145 are correct. In normalized coordinates, write \(z\) for the proposed barrier. The essential inequalities are
\[
z_{k-1}\le z_k,\qquad
z_{k-N}+D\le z_k,\qquad
z_{k-N+1}+D\ge z_k.
\]
The normalized long inputs are \(z_k,z_{k+1}\). Hence the recurrence returns exactly \((z,z)\).

The \(j=0\) boundary is important: the short minimum term there is \(w_{k+1}\), which is indeed at least \(z_k\). No nonexistent preceding \(z\)-block is needed.

To justify line 146 for arbitrarily many turns, use the barriers as an induction independent of Lemma 3:

- To the left of a fixed normalized location, the previous profile and the short-memory seed are \(w\), so the new profile is exactly \(w\).
- Monotonicity preserves the lower barrier \(z\).
- The right state \(u=Pw\) is an upper barrier.
- Once the displayed lower barrier reaches \(u\), the profile is exactly \(u\).

Thus every later normalized profile differs from the two exterior states only in one fixed finite window. The recurrence on this window is a deterministic map of finitely many integer profiles. The window and its normalized transition rule do not grow with the turn number. This supplies the missing finite-to-infinite justification.

The extremal-chain argument then excludes a nonconstant cycle of this finite map.

For a positive maximum, an \(F\)-to-\(F\) chain strictly decreases normalized position except for the combination “\(A=x_{K-1}\), followed by the long minimum”. Equality in that exceptional combination forces \(F_K=0\), contradicting the positive maximum.

For a negative minimum, the only nondecreasing combination is “long maximum, followed by \(x=A\)”. Equality again forces \(F_K=0\), contradicting the negative minimum.

The clean gap can be chosen longer than the short steps, so a nonzero extremum cannot jump across it. A strictly decreasing chain cannot remain forever in the fixed window. Hence every eventual cycle is constant.

It follows that
\[
x_K=x_{K-J-1}+Y,\qquad
A_K=A_{K-J-1}+Y
\]
eventually. The final argument at line 150 then correctly gives \(x_K=A_K\).

**Grundy letters and least periods — PROVED (lines 154–163).**

The separation of \(2\) and \(3\) in §6 is valid.

In (A) and (H), \(A=x\), so there are no \(B^*\)-blocks. The comparison inequalities exclude a third option of value at least \(2\) in a \(B\)-block. Its mex is therefore \(2\).

In (B), the two exceptional types of positions obey the alternating \(2/3\) chain along subtraction by \(a\). The chain meets a clean stretch after boundedly many steps. The exact \((x,A)\)-invariance therefore determines the letters as well.

This gives the eventual periods
\[
a+c,\qquad b+c,\qquad h
\]
in (A), (B), and (H), respectively.

The least-period argument at line 162 works after the fixed-window repairs. In (A) and (B), one period contains an \(h\)-periodic clean stretch of length
\[
P-O(1),\qquad P=a+c\ \text{or}\ b+c.
\]
If the least period were \(p'\le P/2\), this stretch would eventually be longer than \(p'+h\). Its \(h\)-periodicity would then extend to the entire \(p'\)-periodic tail.

One small justification should be added to the next sentence. Equality of the resulting regular words forces equality of the adjacent states: their zero-run starts are separated by at least \(2a\), while the pointwise difference between the adjacent states is at most \(D\le a\). Thus the starts cannot be reindexed by a nonzero unit shift. Consequently \(Pu=u\) or \(Ru=u\), forcing the excluded boundary equality.

In (H), every zero run has length \(a\). A period maps zero-run starts to zero-run starts, giving
\[
p=2aj+s,\qquad u_{K+j}=u_K+s.
\]
Since \(h=np\),
\[
N=nj,\qquad D=ns.
\]
Therefore
\[
p=h/n,\qquad n\mid\gcd(N,D).
\]

At \(Ny=(I+1)D\), the inequalities \(Pu\le u\) and identity \(P^Nu=u\) imply \(Pu=u\), yielding the additional period \(a+c\). At \(Ny=ID\), similarly \(Ru=u\), yielding \(b+c\). These prove the two gcd divisibility conclusions.

**Least preperiod — GAP at line 164, repaired by finite profiles.**

Line 164 asserts that normalized regions and their letters are independent of \(M\), then immediately concludes that the last mismatch has a fixed location. That implication needs an explicit argument, particularly when the last mismatch lies at the end of a long clean stretch.

For every fixed finite number of turns, use
\[
K=tMN+\kappa,\qquad
x_K=tMD+X_t(\kappa),\qquad
A_K=tMD+\mathcal A_t(\kappa).
\]
Short delays retain the same turn. The long delays become fixed local delays, since
\[
J=MN+I,\qquad Y=MD+y.
\]
For example, the long maximum samples local coordinate \(\kappa-I-1\) of the preceding turn and adds \(y\). Thus the normalized recurrence is independent of \(M\).

The regular states have the same property. After enlarging each region by a fixed boundary buffer, all dependence on \(M\) consists of inserting additional copies of an \(h\)-periodic clean word between fixed profiles. The mex recurrence determines the buffered letter profiles independently of \(M\) as well.

The repaired §5 arguments give a bound on the number of turns needed for exact periodicity which is independent of sufficiently large \(M\). Hence only finitely many buffered regions and intervening clean stretches can contain the last mismatch.

For (A) and (B),
\[
p(M+1)=p(M)+h.
\]
Comparison of \(g(n)\) with \(g(n+p)\) therefore compares fixed normalized profiles in adjacent turns. For (H), the final state is independent of \(M\), so its least period is fixed.

Within any intervening clean stretch, the mismatch pattern is \(h\)-periodic. Increasing its length by \(h\) either leaves it mismatch-free or shifts its rightmost mismatch by \(h\). Therefore the rightmost mismatch among the finite collection eventually has the form
\[
n_{\rm last}(M)=sMh+\beta
\]
with fixed integers \(s,\beta\). If there is no mismatch, \(\ell=0\). Otherwise,
\[
\ell(M)=n_{\rm last}(M)+1,
\]
and consequently
\[
\ell(c+h)-\ell(c)=sh.
\]

This proves the asserted affine increment. It supplies no closed formula for \(s\), \(\ell\), or the stabilization threshold.

**Scope — PROVED with qualifications (lines 26 and 185–190).**

The stated limitations are accurate:

- Exact equality in the last three rows remains unproved in general. The strict middle row is already exact when \(\gcd(N,D)=1\).
- No explicit usable threshold for \(c\) is supplied. Its dependence must be worded as discussed above.
- No closed formula for \(T\) or \(\ell\) is proved.
- The \(\sigma=-1\) assertions remain computational observations and are not consequences of this proof.
- The even band is outside the proved recurrence-based result.

The sentence that the rule fails for small \(c\) is correct, but its examples are **WRONG as printed**. The corrected values are:

| Game | Least preperiod \(\ell\) | Least period \(p\) | Large-\(c\) prediction used in the example |
|---|---:|---:|---:|
| \(\{3,16,23\}\) | 29 | **13** | 26 |
| \(\{3,28,97\}\) | 365 | **25** | 100 |

These instance values were independently computed with finite recurrence certificates. In `late.py`, the stored example tuple is `(game, prediction, actual)`. Line 176 reads its last two entries in the opposite order.

**Numerical verification — reproduced results and limits.**

All checks were sequential and used small working sets, below the requested 3 GB ceiling. No Lean process was used.

The following supplied programs were replayed successfully:

| Program | Reproduced coverage and result |
|---|---|
| `comp.py` | 8,820 nonnegative-\(y\) parameter sets; no violation of the retained comparisons or monotonicity. The omitted vector fails in 1,146 sets, as reported. |
| `bcheck.py` | 27,666 clean intervals; no failure. The reported early-turn failures of the stronger (B) controls were also reproduced. |
| `steps.py` | 1,944 sandwich checks; 730 (A) barrier checks; 730 checks of each (B) claim; 484 (H) checks. No failure. |
| `check_sec5.py` | 87,887 units; the late forms and the \(2/3\) letter rules all passed. |
| `Gmap.py` | All 257,040 parameter sets matched the stated classification; no reported symmetry exception. The observed maximum \(T\) was \(2N-3\) for \(2\le N\le16\). |

The independent checkers additionally established:

| Independent check | Range | Result |
|---|---|---|
| Comparisons and monotonicity | \(1\le N,D\le7\), \(M=1,2,3\), every \(I,y\); 2,940 sets | No failure |
| Orbit classification | \(N\le12,D\le16\), every \(I,y\); 11,856 sets | No failure |
| Clean intervals | 10,036 intervals in the smaller late-form family | No failure |
| Late forms | \(N\le6,D\le8\); 315 (A), 315 (B), 294 (H) sets | No failure |
| Direct mex periods and preperiods | \(a\le7,N\le5,D\le a\), every \(I,y\), \(M=2N+12,2N+13,2N+15\); **5,040 games** | All period predictions and affine-preperiod checks passed |

For the direct checks, repeating an entire recurrence-memory window certified indefinite periodicity. A prefix-function computation on a full period word determined its least circular period, and the last mismatch determined the least preperiod. The longest generated sequence contained **91,882 values**.

The direct computations attained equality in the stronger numerical predictions for the last three rows. That remains finite evidence, not a proof of the open equality assertions.

The independent programs are `independent_checks.py`, `direct_independent.c`, and `direct_cases.py`; their saved results are `independent_checks.json`, `direct_results.json`, and `direct_results.tsv`. Supplied-program replay outputs are under `replay/`.

**Blocked replay.** An additional attempt to replay `law.py` stopped before checker execution when setting the 2.5 GB data limit raised:

```text
ValueError: current limit exceeds maximum limit
```

That route was not retried or bypassed. Its 1,500-random-case result is therefore not counted as independently replayed here. The separate 5,040-game direct verification had already completed before this blocked attempt.

Last verification time: **2026-12-24 18:14:09 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in English (`NOTE12.md`, not included), written before the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md); its line numbers refer to that note. The note treats the case σ = +1 of the paper; in the three rows of the case (H) it had only divisibility. The numbers of the statements changed: Theorem 1 of the note is part of Theorem 1 of the paper, Lemmas 1, 2, 3, 4 of the note are Lemmas 3, 1, 5, 6 of the paper, Section 5 of the note is Section 6 (Lemma 7), and Sections 6 and 7 of the note are in Sections 7 and 8. The maps P and R are called α and β in the paper. The corrections asked for were made, and the repairs are used in the paper, with credit (Section 15). The note had no condition M ≥ 2. The family in the report has M = 1, and the paper assumes M ≥ 2, so the family does not show that the bound C of the paper has to depend on a; see Section 1 of the paper and ANS-576. The equality in the last three rows, which the report calls open, is the subject of ANS-570. The programs written for the review are not included. The name of an internal folder was removed in one place, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `10e299da2495e83e7cfeed5ac6e322bfb1907810d88be49cfcd67fe87062438c`.
