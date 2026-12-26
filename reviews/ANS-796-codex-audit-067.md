# ANS-796 — Adversarial audit of six published reports

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of the six reports named in the title. The corrections that it asks for in [AMR-2026-069](../papers/push-pull-synchronous-average/paper.md) and [AMR-2026-073](../papers/signed-cyclic-words-density/paper.md) are made on 2026-12-26. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. In this copy the request number in the title and the name of an internal folder are replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `a97ec3fe71e1285489b97934d42526e41c6d2bb41502fe4cebf0fffbd8d97708`.

Audited repository revision: `8874dac5101b`. Audit completed on **2026-12-26, 11:54:06 JST**.

**I found two errors in summaries: an unconditional termination claim for AMR-2026-073, and omission of the restriction \(n\ge3\) from summaries of AMR-2026-069. I found no counterexample to a correctly quantified main theorem, and no unrepaired gap in the main proofs.**

For **AMR-2026-067, 071, 072 and 074, I found no error**.

Earlier review files were not consulted or used as evidence. No repository file was changed. Programs, reproduced logs and scratch files are confined to a working folder of the reviewer.

Labels used below:

- **PROVED:** a mathematical argument supports the assertion.
- **COMPUTED:** an exact or numerical calculation, with its range stated.
- **CONJECTURED:** an assertion that remains unproved.

References such as `067:62–70` mean lines 62–70 of that report’s `paper.md`. README references distinguish the report’s README from the repository’s root README.

## 1. Findings, ordered by severity

### 1.1 AMR-2026-073: the README and repository row assert termination without its necessary hypothesis

**Verdict: WRONG as written. PROVED counterexample. Repair is straightforward.**

Locations:

- `signed-cyclic-words-density/README.md:3`;
- root `README.md:74`, the AMR-2026-073 row.

Both descriptions say that a cyclic word of odd integers changes by the rule “**and becomes a word of signs**”, without imposing \(|\sigma|<\ell\).

Take
\[
\ell=2,\qquad u=(3,3).
\]
Both signs are positive, so every update adds \(1-1=0\). Thus
\[
u(t)=(3,3)\qquad\text{for every }t\ge0.
\]
It never becomes a word of signs.

The omission also matters within the random model. For example,
\[
a=\tfrac12,\qquad P=Q=\tfrac14
\]
satisfies \(\mu=0\), but the event that every entry equals \(3\) has probability
\[
(3/32)^\ell>0
\]
for every finite \(\ell\). Termination is therefore not unconditional even under admissible distributional parameters.

**Suggested repair:** replace the termination clause with:

> If \(|\sigma|<\ell\), the word becomes a word of signs. In the random model with \(|\mu|<1\), the complementary event has exponentially small probability.

The abstract, definition of the final word, and Theorem 1 already handle this correctly: `073:9`, `073:19`, `073:29–41`, and `073:83–89`. **This does not invalidate Theorem 1.**

### 1.2 AMR-2026-069: summaries omit \(n\ge3\)

**Verdict: WRONG under their literal unrestricted wording. PROVED boundary counterexample. Repair is straightforward.**

Locations:

- `069:9`, the abstract’s claim of the bound for trees and graphs of maximum degree at most six;
- `push-pull-synchronous-average/README.md:5`, including “The path needs \((4/3)n-2\) rounds”.

Take \(G=K_2\), started at either vertex. Both vertices call their sole neighbour, so
\[
T_s=1\quad\text{deterministically}.
\]
But
\[
\tfrac43\cdot2-2=\tfrac23<1.
\]

**Suggested repair:** state “For \(n\ge3\)” in the abstract and report README.

The formal setup explicitly assumes \(n\ge3\), at `069:13`; the theorem statements inherit it. The root README row at line 70 also specifies \(n\ge3\). **The correctly quantified theorems are unaffected.**

## 2. Independent computations and reproduction

The initial checks were written from the stated definitions and run **before reading the reports’ programs**.

### Independent exact checks

| Program | Range and result |
|---|---|
| `audit_exact.py words` | All admissible start words with \(2\le\ell\le6\), \(J_+,J_-\le3\), and with \(\ell=7\), \(J_+,J_-\le2\): **37,230 words**. Checked termination time, sharpness for every occurring nonzero excess pair, and every coefficient of the trace formula in range, separately by final word and lost-pair count. No discrepancy. |
| `audit_exact.py rumour` | Direct enumeration of all call profiles and rational solution of the increasing-set recurrence. All **770 connected labelled graphs with \(3\le n\le5\)**, every start, both protocols. All five stated bounds held; push&pull equality occurred only at path ends. \(K_2\) was also computed separately. |
| `audit_exact.py ft` | Exhaustive graph/subset checks through six vertices. **6,009,840 graph/subset/kind checks** for the lower bounds, using actual maximum degree at least three; regular-graph minima were also found directly. No violation. |
| `audit_refinements.py permutations` | **25 cases**, all \(d=b+2m\le8\), including \(d=0\). Compared the \(D_1,D_2\) definition, permutation enumeration and weighted Motzkin paths as exact polynomials. All agreed. |
| `audit_refinements.py parking` | \(0\le m\le4\): **807 distinguished-service fibres**, **16,027 boxed parking vectors**. Compared the parking polynomials with the defining height-product series. All agreed. |
| `audit_refinements.py statistic` | All start words with fixed final word \(-+^{\ell-1}\), \(3\le\ell\le7\), \(0\le J_-\le2\), all possible \(d\): **4,850 words**. Independently encoded them and applied the statistic; every configuration fibre agreed with \(W_{c,m}\). |
| `audit_graph_extensions.py star` | **252,028 exact completion-time cases**. Two-child lists used \(2\le D,a,b\le80\); additional lists had up to five children of degrees 2–7 at \(D=3,6,20,21,40,80\). No inequality failed. |
| `audit_density.py` | Three rational parameter triples; **96 component identities** of the eigenvector equation for \(0\le n<16\). Also exact infinite-height trace sums for \(2\le\ell\le7\), compared against direct finite enumeration with rigorous omitted-mass bounds for \(\ell\le5\). No discrepancy. |

The three density parameter triples were
\[
(a,P,Q)=
(\tfrac12,\tfrac14,\tfrac14),\quad
(\tfrac15,\tfrac12,\tfrac1{10}),\quad
(\tfrac{799}{1000},\tfrac14,\tfrac14).
\]
They include \(p=18/5>1\), and a case close to the phase boundary, \(\mu=299/300\). Their predicted limits are respectively
\[
\frac9{34},\qquad \frac{124}{675},\qquad \frac{599}{340000}.
\]

For example, in the symmetric first case the **exact finite-length** expectations are \(0.3\) at lengths 2 and 3, and approximately \(0.2802917647\) at length 7, versus limit \(9/34\). These finite values are not asserted to equal the limit.

After inspecting the supplied construction programs, I additionally checked their output with the independent detector-set checker:

- **234 constructions** for all three kinds, \(3\le d\le8\), across consecutive admissible orders beginning at \(6(d+2)^2\);
- **213 RED constructions** near the claimed thresholds, \(3\le d\le14\), checking regularity, the detector conditions and connectedness.

The even-degree exceptional boundary constructions included
\[
(d,n,s)=(4,12,6),(6,24,8),(8,40,10),(10,60,12),(12,84,14),(14,112,16).
\]

### Supplied programs reproduced

**COMPUTED:** the following reproduced the saved outputs exactly:

- the complete supplied suites for 067 and 071;
- `run_all.sh` for 069, including its controls and output comparisons;
- `run_checks.sh` for 072;
- `check_density.py` for 073;
- `check_words.py` for 074.

The 069 runner excludes its separate long tests. I did **not** independently repeat the full eight-vertex rumour enumeration or the long eight-vertex course tests.

The supplied programs inspected do test the advertised mathematical objects. In particular, rotating the terminal sign array in the density program is harmless because the number of sign changes is rotation invariant. In the other signed-word enumeration programs, the moving token frame is explicitly restored.

## 3. AMR-2026-067 — Signed cyclic words

### Main statements, with quantifiers

For every integer \(\ell\ge2\) and every labelled cyclic word \(u\) of odd integers with
\[
\left|\sum_nu_n\right|<\ell,
\]
write \(u_n=s_n(1+2e_n)\), with \(s_n\in\{-1,1\}\), \(e_n\ge0\), and let \(J_\pm\) be the excess totals at the two start signs.

**PROVED:** all excess is eventually consumed. If \((J_+,J_-)\ne(0,0)\), the last conversion time satisfies
\[
T\le\ell-2+\min(J_+,J_-).
\]
For every excess pair occurring at that length, other than \((0,0)\), some start word attains equality.

For every labelled final sign word \(w\) containing both signs, let its cyclic runs have lengths \(\kappa_1,\ldots,\kappa_{2\rho}\), and put \(\theta_k=p\) or \(q\) according to the run sign and \(t=pq\). If \(\Gamma_m(w)\) counts start words ending at \(w\) that lose exactly \(m\) pairs of runs, then, as a formal generating-function identity,
\[
\sum_{m\ge0}u^m\Gamma_m(w)
=
\frac{\operatorname{tr}\!\left(
T_{2\rho}(1+\theta_{2\rho}+A+u\theta_{2\rho}B)^{\kappa_{2\rho}-1}
\cdots
T_1(1+\theta_1+A+u\theta_1B)^{\kappa_1-1}
\right)}
{(1-t)^{\ell-2\rho}},
\]
where
\[
Ae_n=e_{n+1},\quad Be_n=(1-t^n)e_{n-1},\quad Be_0=0,\quad
T_ke_n=\theta_k^ne_n.
\]
Only \(0\le m\le\lfloor(\ell-2\rho)/2\rfloor\) can contribute.

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Lemma 2.1, `50–54` | **CORRECT — PROVED** | The three local update cases give exactly one excess decrement per conversion. If conversions cease with excess remaining, a persistent signed place forces all circulating tokens to its sign; conservation then contradicts \(|\sigma|<\ell\). |
| Theorem 3.1, `62–70` | **CORRECT — PROVED** | A token with final sign opposite the last converting place supplies two injective families of conversions. Their sizes give \(J_-,J_+\ge T-\ell+2\). The constructed word has \(c+j\) conversions at its positive excess place and last time \(\ell-2+j\). |
| Proposition 4.1, `74–87` | **CORRECT — PROVED** | Unconverted negative tokens delimit independent gaps. Matching excess to negative tokens on its right is equivalent to nonnegative partial sums and total zero. Appending \(-1\) permits the cycle-lemma count. Empty gaps contribute 1. |
| Proposition 4.2, `90–104` | **CORRECT — PROVED** | Conservation fixes the start minus count at \(D+1\). Rotation gives equal fibre sizes for the \(\ell\) possible singleton-minus outputs; stars-and-bars gives the displayed product. |
| Theorem 5.1, `116–120` | **CORRECT — PROVED** | Each surviving boundary either advances in the token frame while consuming excess, or stays fixed there. Hence \(x_i=\beta_i+E_i\) stays fixed until merging. Strict cyclic ordering is exactly the no-loss condition. |
| Theorem 6.1 and Corollary 6.2, `124–154` | **CORRECT — PROVED** | Run lengths are \(L_i=\kappa_i-E_i+E_{i-1}\). Their distribution counts produce the affine-substitution operators. Translation to their fixed point gives the trace denominator \(1-t^\rho\). Conservation identifies the extreme coefficient used in the corollary. |
| Theorem 7.1, `158–178` | **CORRECT — PROVED** | At the first disappearance, \(x_i\ge x_{i+1}<x_{i+2}\), and the merged value is \(x_i-x_{i+1}+x_{i+2}\). The remaining strict inequalities prevent a second loss and identify the index uniquely. |
| Lemma 7.2, `182–196` | **CORRECT — PROVED** | Substituting \(a=x_A-x_B\), \(c=x_C-x_B\) gives exactly the displayed lengths. Reversing these equations reconstructs the start word and preserves its sum. |
| Theorem 7.3, `206–258` | **CORRECT — PROVED** | Summing the three-run block yields a second divided difference. In centred coordinates only terms with total degree increment two contribute to the diagonal. Their geometric sum has denominator \((1-t^\rho)^2(1-t^{\rho+1})\). |
| Corollaries 7.4 and 7.5, `260–278` | **CORRECT — PROVED** | Direct extraction of the quadratic coefficient gives 7.4. Losing two pairs requires at least \(2\rho+4\) start runs, proving the short-word restriction. Zero-coefficient terms are explicitly omitted. |
| Theorem 8.1, `282–314` | **CORRECT — PROVED** | Reductions preserve the alternating sum determining \(\sigma\), terminate, and are locally confluent. Overlapping triples merge to the same alternating five-term sum; disjoint triples commute. The physical evolution performs these reductions. |
| Lemma 9.1 and Theorem 9.2, `324–342` | **CORRECT — PROVED** | Removing a reducible triple omits precisely the stated prefix/suffix sums; the omitted inequalities follow from their neighbours. The surviving run places uniquely determine the blocks. The subsequent length conditions are essential and are explicitly stated. |
| Theorem 9.3, `346–400` | **CORRECT — PROVED** | The kernel substitution annihilates the two-variable kernel. Comparing positive and negative Laurent coefficients determines \(S_j\); the Waring expansion then gives the formula for \(c_m(d)\). |
| Theorems 9.4–9.5 and Corollary 9.6, `408–476` | **CORRECT — PROVED** | Alternating divided differences count the run distributions. Centring gives \(\theta_k^{d-m}c_m(d)\); closing the degree path gives the trace condition. Polynomial-geometric summation yields the stated common denominator. |
| Lemma 10.4, `536–550` | **CORRECT — PROVED** | The two generating functions differ by \(1-cs^{-1}\); their symmetric remainder is exactly the characterization of the block transform. |
| Lemma 10.5 and Theorem 10.1, `554–596` | **CORRECT — PROVED** | Comparing homogeneous coefficients gives the scaled Hermite-basis identity. Multiplication by \(z\) becomes the stated raising/lowering operator, and the block map becomes \(T_k\). The finite-degree reductions justify taking traces after the basis changes. |
| Corollary 10.2, `598–604` | **CORRECT — PROVED** | A closed operator path with \(m\) descents contributes a polynomial in \(t^n\) of degree at most \(m\), multiplied by \(t^{\rho n}\). Summing gives only the factors \(1-t^{\rho+\lambda}\). |
| Theorem 10.3, `618–644` | **CORRECT — PROVED** | The moment-functional recurrence has descent weight \((1-t^h)^2\). Dividing by \((1-t)^{2m}\) gives the defining Dyck-path weights \([h]_t^2\). |

The stopping-time injection remains valid at \(s=0\), and the sharpness construction handles \(\ell=2\): only balanced excess pairs occur there. An all-sign start word has \(T=0\). Strictly alternating final words have no same-sign operator steps, giving \(1/(1-t^\rho)\), as required.

**Abstract/status/README comparison:** `067:9`, `067:5`, report README lines 3–22 and root README line 68 agree with the proved scope. The distinction between the formalized time results and later counting results is maintained.

**No error found.** The Lean definitions were inspected, but Lean was not rerun; see the execution limitations below.

## 4. AMR-2026-069 — Synchronous push&pull

### Main statements, with quantifiers

Let \(G\) be any finite connected simple graph with **\(n\ge3\)** vertices, and \(s\) any start vertex. Calls are independent and uniform in every round; knowledge available before the round determines transmission.

**PROVED:**

1. For every tree, and more generally every such graph of maximum degree at most six,
   \[
   \mathbb ET_s\le\tfrac43n-2,
   \]
   with equality exactly for a path started at an end.
2. For every such graph,
   \[
   \mathbb ET_s\le
   \left(\tfrac85+(1-\sqrt{3/5})^2\right)(n-1)-\tfrac35d(s).
   \]
3. For pull only,
   \[
   \mathbb ET_s\le2(n-1)-d(s)\le2n-3.
   \]
4. For push&pull on every such graph,
   \[
   \mathbb ET_s\le(3-\sqrt2)n-\frac{3+d(s)}2.
   \]

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Lemma 1, `59–107` | **CORRECT — PROVED** | The one-child inequality is the displayed quadratic. For two children, \(F<1\) forces \(\sigma\ge20\) and \(D\ge21\). The residual correction is bounded by \(Dr(1-r)/12\le D/48\). Larger lists have strictly positive extra drift. |
| Lemma 2, `109–120` | **CORRECT — PROVED** | The allowances for leaf children exceed the possible \(D/48\) correction. The \(i=0\), root degree-one and degree-two equality cases give the stated margins. |
| Theorem 1, `45–51`, `122–130` | **CORRECT — PROVED** | Summing parent completion times bounds every root-to-vertex learning time. Degree contributions total \(4n/3-5/3\), and a deepest internal vertex contributes at least another \(1/3\) slack. Equality forces a path with an end start. |
| Identity (3.1), `134–146` | **CORRECT — PROVED** | Summing expected potential decreases over rounds and grouping self-loops at each visited informed set yields \((1-D_c(S))/p(S)\), once per distinct visited set. |
| Lemma 3, `148–172` | **CORRECT — PROVED** | Independent pulls provide a lower bound. The common-neighbour union probability gives the \(q_k\) estimate. For \(k=2\), the apparently dangerous interval is excluded by the discrete values \(1/(2+N)\). |
| Theorem 2, `178–200` | **CORRECT — PROVED** | Positive singleton-boundary losses have \(i(v)=1\) and are bounded by \(\kappa(d(u)-1)\). The three block cases charge disjoint blocks; the only possible shared charge has zero preceding loss. |
| Theorem 3, `176`, `204` | **CORRECT — PROVED** | With \(c=1\), every correction is nonpositive. The path and the additional endpoint-triangle family attain the stated pull-only value. |
| Lemma 4, `222–247` | **CORRECT — PROVED** | Positive half-potential loss requires either the specified singleton boundary or the double configuration. Maximization gives \(\kappa'e-\beta(e)\); the double loss is bounded by \(\lambda(S)\). |
| Lemmas 5 and 6, `251–275` | **CORRECT — PROVED** | Earlier double sets are fully absorbed before later ones. The neighbour restrictions give exactly the possible intersections between the charging sets. |
| Theorem 4 charging groups, `277–307` | **CORRECT — PROVED** | The deletion of the exceptional \(x_j\) prevents double charging. Each group has enough vertices to pay both its singleton and double terms. The decimal comparisons used here are strict inequalities between explicit radicals and rational numbers. |
| Lemma 7, `336–344` | **CORRECT — PROVED** | The loss formula reduces to \((M-h+1)(2M-h-2)\ge0\). There is no integer between the offending roots when \(2\le h\le6\). |
| Lemma 8, `346–356` | **CORRECT — PROVED** | The listed cases exhaust \(k\ge2\). For equal residual degrees, the probability that either boundary vertex learns supplies the necessary shared-neighbour contribution. |
| Assignment of \(X\), `358–370` | **CORRECT — PROVED** | A positive loss has a singleton boundary. Its immediately preceding configurations force one of the three types. The position of the next loss determines its paying set, so paying sets are distinct. |
| Lemma 9, `372–404` | **CORRECT — PROVED** | The exact type bounds exceed \((h-2)/6\). The smallest stated margin is \(1/168\), in type 3 with \(k=2,h=3\). |
| Theorem 5, `406–412` | **CORRECT — PROVED** | Pairing every loss with its strictly larger gain leaves a nonpositive total. The initial degree-one state supplies the additional \(1/3\); equality excludes all branching and all \(k\ge2\) states. |
| Degree-eight chain, `466–476` | **CORRECT — COMPUTED, with the stated stage argument** | The positive course increment concerns a bound over every course. The separate stage expectation gives an upper bound for the actual mean. Reproduced exact outputs support the stated constants. |

An independent formula used for the star-completion tests was
\[
g(R)=
\sum_{\varnothing\ne A\subseteq R}
(-1)^{|A|+1}
\left[
1-\left(1-\frac{|A|}{D}\right)
\prod_{x\in A}\left(1-\frac1x\right)
\right]^{-1}.
\]
It follows directly by inclusion–exclusion over children still uninformed after a given number of rounds.

**Abstract/status/README comparison:** the formal results are correctly restricted by `069:13`. The abstract and report README need the \(n\ge3\) repair in Finding 1.2. The status correctly distinguishes written proofs, computations and the degree-eight limitation.

**CONJECTURED:** the universal \((4/3)n-2\) bound beyond the proved classes remains a conjecture in this report.

## 5. AMR-2026-071 — Direct trace proof and permutations

### Main statements, with quantifiers

For every \(\ell\ge2\) and every labelled final sign word \(w\) containing both signs, the generating function of all admissible start words, weighted by excesses and lost pairs, is
\[
\Gamma(w)=\operatorname{tr}
\left(X_{w_{\ell-1}\to w_\ell}\cdots
X_{w_1\to w_2}X_{w_\ell\to w_1}\right),
\]
where
\[
X_{c\to c}=\frac{1+\theta_c+A+u\theta_cB}{1-pq},
\qquad X_{c\to-c}=T_c.
\]

For every \(b,m\ge0\), put \(d=b+2m\). Define \(c_m(d)\) by the stated divided-difference operators. **PROVED:** it is the generating polynomial of permutations whose first \(b\) entries increase and whose remaining \(2m\) entries alternate beginning with an ascent, with no restriction at their join, weighted by the specified statistic \(\nu\). It is also the stated weighted Motzkin-path sum.

For the operator \(U_p\) defined by entries before the first good place,
\[
[u^mz^b]\,U_pz^{b+2m}=p^{b+m}c_m(b+2m).
\]

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Lemma 2.1, `69–95` | **CORRECT — PROVED** | Finite consumption gives a periodic stack history. Conversely, repeated output changes consume the initial stack, making a periodic history uniquely determined by its start entries. Closed-history weights give exactly \(u^mp^{J_+}q^{J_-}\). |
| Lemma 3.1, `99–117` | **CORRECT — PROVED** | Enough output changes remove every initial bottom run. Cutting at the first good place splits the history into a finite coefficient and a homogeneous-output tail. The factor \(p^k\) counts precisely the negative inputs converted at place zero. |
| Lemma 4.1, `121–155` | **CORRECT — PROVED** | Removing the first place gives the two finite geometric sums. Comparing initial-sign changes yields the extra \(u\) in the \(W\) recurrence. Apparent poles cancel because the coefficients are polynomials in \(r\). |
| Lemma 4.2, `157–194` | **CORRECT — PROVED** | Substituting \(r=\alpha/\beta\) and combining the recurrences eliminates \(U_rh,W_rh\), leaving the stated functional equation in both Laurent expansions. |
| Lemma 5.1, `199–229` | **CORRECT — PROVED** | Symmetry makes \(Vh\) polynomial in \(\alpha\). Taking the difference of the two Laurent residues cancels the \(\Phi\) term and returns \(h(z)\). Degree preservation upgrades the one-sided inverse to an inverse. |
| Lemma 5.2, `231–253` | **CORRECT — PROVED** | The Rogers generating functions and their first-order shift relation give \(VP_n^-=p^{-n}P_n^+\). The attribution to the known Hermite difference operator is appropriate. |
| Intertwining (8), `255–258` | **CORRECT — PROVED** | The recurrence implements same-sign steps; Lemmas 3.1 and 5.2 implement sign changes. |
| Section 6(a), `265–275` | **CORRECT — PROVED** | The weighted stack norm makes the maps continuous. Repeated diagonal scaling isolates the lowest nonzero coordinate of a kernel vector; the recurrence and sign-change relation then give a contradiction. |
| Section 6(b), `277–281` | **CORRECT — PROVED** | Nonnegative coefficients prevent cancellation. Dead states have sufficiently many runs to give the superexponential norm bound and hence no nonzero generalized eigenvalues. |
| Section 6(c), `283–287` | **CORRECT — PROVED** | A living stack’s \(i\)-th bottom run has at most \(i\ell\) units. There are finitely many living states with bounded run count, while the other normalized columns tend to zero. This proves complete continuity of the quotient operator. |
| Section 6(d) and Theorem A, `289–301` | **CORRECT — PROVED** | Eventual entry into the finite good-place span, followed by spectral projection, proves surjectivity on each nonzero generalized eigenspace. Injectivity follows from the dead-space estimate. Thus the multiplicities and traces agree. |
| Lemma 7.1, `309–313` | **CORRECT — PROVED** | Counting earlier smaller entries gives the two rank-difference formulas. |
| Lemma 7.2, `317–327` | **CORRECT — PROVED** | Reading divided-difference paths backwards produces insertion ranks. Deleting the terminal maximum, complementing and sorting the prefix gives the stated permutations without changing the statistic. |
| Lemma 7.3 and Theorem B, `331–345` | **CORRECT — PROVED** | Insertion of values in increasing order creates or merges blocks. Valleys and peaks contribute \([h]\) on matched height crossings; prefix entries give the level weight \(t^h\). |
| Lemma 7.4, `367–369` | **CORRECT — PROVED** | The quotient of generating functions has the Al-Salam–Chihara recurrence and its normalized moment functional. |
| Theorem C, `373–383` | **CORRECT — PROVED** | Maximal sign-change count forces alternating start signs. The negative-output counts are insertion ranks, \(J_-=\nu\), and conservation gives the factor \(p^{b+m}\). |

The infinite-dimensional trace comparison is the principal delicate step. Its weighted spaces, dead-state quotient and generalized-eigenspace argument supply the needed justification.

**Abstract/status/README comparison:** `071:9`, report README lines 3–19 and root README line 72 match the actual scope, including that Theorem C concerns entries before the first good place. The absence of a computational test for Section 6 is explicitly disclosed.

**No error found.**

## 6. AMR-2026-072 — Fault-tolerant locating-dominating sets

### Main statements, with quantifiers

For every integer \(d\ge3\), define \(F(d,n)\) by rounding up respectively
\[
\frac{2n}{d+1},\qquad \frac{3n}{d+2},\qquad \frac{3n}{d+1},
\]
and applying exactly the RED and DET parity exceptions specified at `072:19–26`.

**PROVED:**

- Every corresponding set in every finite simple graph with \(n\) vertices and maximum degree at most \(d\) has size at least \(F(d,n)\).
- For every integer \(n\ge6(d+2)^2\) with \(nd\) even, a **connected** \(d\)-regular graph attains that size.
- For RED, the eventual threshold is the least even \(n\ge d(d+1)/2\) when \(d\) is odd, and \(d(d+2)/2+1\) when \(d\) is even. The additional interval and exceptional order in Theorem 2 have the stated values.
- For DET and ERR, \(n_0(d)=\frac23d^2+O(d)\), with the explicit lower bounds stated in Theorem 3.

The minimum is over graphs and detector sets, not over detector sets in every individual regular graph.

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Definitions and external characterizations, `13–17` | **CORRECT** | The three conditions agree with Jean–Seo’s characterizations, including the asymmetric DET mixed-pair condition. |
| Theorem 1(a), RED/ERR, `61–65` | **CORRECT — PROVED** | Summing closed-neighbourhood coverage gives the bounds. Equality for RED makes the detector subgraph a matching, forcing even detector count. |
| Theorem 1(a), DET, `67–83` | **CORRECT — PROVED** | Two-element external traces are disjoint and avoid neighbours of detector leaves. Thus \(2P\le s-r\); odd \(s\) forces \(s-r\ge3\), giving the two exceptional slack values. |
| Construction bookkeeping, `87–121` | **CORRECT — PROVED** | The matching/path/cycle choices give the required incidence totals and nonnegative size slack. Cubic cases and the special pair are treated separately. |
| Lemma 2, `123–154` | **CORRECT — PROVED** | Round-robin dealing gives the degrees and sizes. A swap avoiding the two relatedness conditions introduces no repeated or forbidden pair and strictly decreases the integer defect. The displayed incidence bounds guarantee an available swap. |
| Detector conditions, `156–170` | **CORRECT — PROVED** | Linear intersections handle external pairs. Forbidden distances handle mixed pairs. The prescribed detector graph gives distinct DET neighbourhoods and excludes ERR detector twins. |
| Lemma 3, `176–178` | **CORRECT — PROVED** | The Erdős–Gallai inequalities reduce to a quadratic with nonpositive discriminant; the hypothesis also ensures \(m\ge\alpha+1\). |
| Theorem 1(b), `174–191` | **CORRECT — PROVED** | Residual degrees have even sum and are realizable by the matching cases or Lemma 3. Adding those edges leaves all detector traces unchanged. |
| Theorem 4, `195–203` | **CORRECT — PROVED** | Cross-edge exchanges join components, preserve degrees and preserve the trace properties. The special pair is protected. |
| Theorem 2, upper constructions, `211–271` | **CORRECT — PROVED** | The \(Q,H\) reformulation reduces RED validity to condition \((*)\). The cases cover all parity/slack possibilities, including odd \(d,s\), the exceptional triple trace and the even-degree exceptional order. |
| Lemma 4, `285–287` | **CORRECT — PROVED** | Counting nonleaves and leaf-incident edges proves \(X+e_1\ge(s+3)/2\), including the separate one- and two-nonleaf cases. |
| Theorem 2, lower obstructions, `275–302` | **CORRECT — PROVED** | Pair capacity rules out the largest preceding orders. The remaining \((d,n)=(7,26)\) case is excluded by the two explicit \(X,Y\) cases, without a computer assumption. |
| Theorem 3, lower bound, `308–313` | **CORRECT — PROVED** | At zero slack, pair counting of the necessary triple systems gives \(s\ge2d-1\), contradicting the chosen multiple of six. |
| Theorem 3, upper bound, `315–328` | **CORRECT — PROVED** | Bounded-incidence four-traces leave bounded-degree forbidden pairs. The two cited realization lemmas supply an appropriately typical graph with degrees \(2g'(u)\). Its divisibility conditions permit a triangle decomposition, supplying all remaining traces. |

For the last step I inspected the imported Lemmas 12 and 13 in AMR-2026-058, lines 278–298, and checked the applicable statement of **GKLO Theorem 1.1**: typicality plus triangle divisibility is sufficient for sufficiently large order. The cited theorem does support this use. [GKLO, Theorem 1.1](https://arxiv.org/pdf/1611.06827)

**COMPUTED boundary checks:** the direct enumeration found, for cubic graphs, minima \((4,4,\text{none})\) at \(n=4\) and \((4,5,5)\) at \(n=6\), in RED/DET/ERR order. The even-degree exceptional constructions attain \(F+1\), as required rather than \(F\).

**Abstract/status/README comparison:** `072:9`, the status at line 5, report README lines 5–20 and root README line 73 accurately distinguish the universal lower bounds, existential constructions, exact RED threshold and asymptotic DET/ERR thresholds.

**No error found.**

## 7. AMR-2026-073 — Density of final sign changes

### Main statement, with quantifiers

Fix \(0<a<1\), \(b=1-a\), and \(0<P,Q<1\). At each place independently choose a positive sign with probability \(a\), otherwise negative; conditional excesses are geometric with ratios \(P,Q\).

Let
\[
\mu=a\frac{1+P}{1-P}-b\frac{1+Q}{1-Q},\qquad
\rho=\frac{1+\mu}{2},
\]
and assume \(|\mu|<1\). Put
\[
D=2\rho(1-\rho)\frac{(1-P)(1-Q)}{1+PQ}.
\]

**PROVED:** constants \(C<\infty\), \(0<\omega<1\), depending on the fixed parameters, exist such that for every \(\ell\ge2\),
\[
\Pr(|\sigma|\ge\ell)\le C\ell\omega^\ell,
\]
and
\[
\left|\ell^{-1}\mathbb E[\operatorname{ch}(w);|\sigma|<\ell]-D\right|
\le C\omega^\ell.
\]
For every \(\varepsilon>0\), suitable \(C',c>0\) give an exponentially small probability of either inadmissibility or an admissible final density differing from \(D\) by more than \(\varepsilon\).

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Probability substitution, `51–60` | **CORRECT — PROVED** | The individual letter probabilities multiply to \(g^{-\ell}y^\sigma p^{J_+}q^{J_-}\). Conservation replaces \(\sigma\) by the final sign sum. |
| Self-adjoint transfer operator and (2.2), `63–89` | **CORRECT — PROVED** | The sign-dependent basis changes cancel around the trace. Positive path coefficients justify specialization even if \(p>1\) or \(q>1\). Subtracting \(H_0^\ell\) removes exactly the constant-sign outputs. |
| Lemma 2(i), `107–113` | **CORRECT — PROVED** | Direct substitution gives the two identities for \(1-\kappa_\pm\), equivalent to \(|\mu|<1\). |
| Lemma 2(ii), `115–135` | **CORRECT — PROVED** | Bounded Gaussian-binomial coefficients and \(\kappa_\pm<1\) give square summability. The Rogers generating function verifies both eigenvector components. |
| Lemma 2(iii), `137–147` | **CORRECT — PROVED** | The difference from the diagonal-block bound is a strictly positive square. The positive eigenvector bounds \(\|H\|\) by \(g\); compact perturbation, irreducibility and positive diagonal entries give simplicity and exclude \(-g\). |
| Lemma 3, `151–168` | **CORRECT — PROVED** | The coefficient recurrence and the specialization at one variable zero determine the series uniquely; the product has the same recurrence and specialization. |
| Norm and cross-term sums, `171–198` | **CORRECT — PROVED** | The four denominator products in each Mehler substitution are within the required range. Cancelling the products yields the stated norms, plus share \(\rho\), and denominator \(1+PQ\) in \(D\). |
| Theorem 1, mean and exceptional probability, `203–215` | **CORRECT — PROVED** | With \(K=H-g\Pi\), telescoping powers gives \(\ell r^{\ell-1}\|K-H_0\|_1\). Differentiating the finite transfer polynomial gives the mean with leading term \(D\) and exponentially decaying remainder. |
| Theorem 1, concentration, `217–229` | **CORRECT — PROVED** | The isolated eigenvalue is analytic near \(x=1\), with derivative \(gD\). Chernoff bounds from \(\log(\lambda(e^h)/g)=Dh+O(h^2)\) give both tails; inadmissibility is added separately. |

Two boundary points are important:

1. As \(|\mu|\to1\), the spectral gap may close. The theorem’s constants depend on the parameters, and no uniform rate is claimed.
2. At the excluded limit \(P=Q=0\), the evolution only rotates independent signs; the density is exactly \(2ab\), agreeing with the limiting formula.

The classical formula and its historical attribution are corroborated by Liu’s Theorem 4.1 and the accompanying discussion. [Liu, Section 4](https://arxiv.org/pdf/1805.02132)

**Abstract/status/README comparison:** the abstract and theorem correctly include the exceptional event. The report README and root README contain Finding 1.1. The statements that the programs do not test exponential rates are accurate: `073:244` and report README line 15.

**No error found in Theorem 1 or its supporting lemmas.**

## 8. AMR-2026-074 — One minus sign and the exclusion process

### Main statements, with quantifiers

For every integer \(\ell\ge3\), put \(L=\ell-2\) and fix the labelled final word \(w=-+^{\ell-1}\).

For every \(0\le d\le L\), \(j\ge0\), and \(m\ge0\), start words with \(d+1\) negative entries, \(J_-=j\), and \(m\) lost pairs are in bijection with \(\Omega_m(d,j)\). **PROVED:** their number is
\[
\frac1{m+1}\binom dm\binom{L-d}m
\binom Ld\binom{j+L}L,
\]
with zero outside the possible marking range.

The stated parking rule defines a configuration-valued statistic such that, for every configuration \(c\) and \(m\),
\[
\sum_{\substack{\text{start words with value }c\\
\text{and }m\text{ lost pairs}}}t^{J_-}
=
W_{c,m}(t),
\qquad
\sum_m u^mW_{c,m}
=
\frac{\operatorname{tr}(\operatorname{Op}(c)T)}{(1-t)^L}.
\]

For \(u=1\) and \(0\le t<1\), the sums over \(m\), up to a common factor within a fixed particle sector, are the stationary weights. A single \(m\) is not generally stationary.

### Proof audit

| Result and lines | Verdict | Re-derivation |
|---|---|---|
| Theorem 1, `69–83` | **CORRECT — PROVED** | The lower/upper encoding is reversible. The mark-order condition is the nonnegativity of partial sums of integers \(\delta_i\) summing to \(-1\). Starting after the first minimum gives exactly one good run choice. |
| Lemma 2, `89–137` | **CORRECT — PROVED** | The Gaussian-binomial recurrence keeps nonnegative coefficients in the specified height order. Summing the shifted binomial basis gives \(N_\pi\); evaluation at 1 gives \(m!\). The total follows from Theorem 1 and the trace formula. |
| \(q\)-hit interpretation, `141–147` | **CORRECT** | The partition substitution matches the cited generating-function definition. The report correctly uses a specialization of the sum of hit polynomials, rather than identifying \(N_\pi\) with one hit polynomial. |
| Lemma 6, `153–189` | **CORRECT — PROVED** | Moving a \(D\) past an ordinary \(E\) gives the \(t\)-weighted exchange plus deletion term; crossing the distinguished \(T\) gives only the \(t\) term. One full turn gives a geometric denominator. Repeating removes all \(D\)’s and leaves \(1/(1-t)\). |
| Corollary 7, `193–203` | **CORRECT — PROVED** | Each parking coordinate matters only modulo the current free-service count. This gives the finite box and polynomial numerator. Coprimality and the cycle lemma give the distinct rotations and unique ballot representative. |
| Theorem 3, `207–215` | **CORRECT — PROVED** | Fixing marked positions and the output determines the ballot representative and surviving service. The selected gaps supply the parking weight; the other gaps are free. This is exactly the corresponding operator-path contribution. |
| Corollary 4, `223–238` | **CORRECT — PROVED** | It is explicitly restricted to the comparison statistic. The two gap inequalities produce its displayed rule; the parking statistic has the separately stated parity rule. |
| Corollary 5, `240–250` | **CORRECT — PROVED** | Summing the exact count over \(j\) and cancelling \((1-t)^L\) leaves the Narayana factor divided by \(1-t\). |
| Stationary-weight interpretation, `35–63` | **CORRECT** | At \(u=1\), the matrices satisfy the stated quadratic relations. Operator order and the reversed configuration are specified. The example correctly shows why the fixed-\(m\) pieces need not be stationary. |

The cases \(m=0\), \(d=0\), \(d=L\), and \(j=0\) were included in the independent checks. The empty parking operation leaves its sole service and gives numerator 1.

The attribution of the parking construction to Martin is supported by his Algorithm 1; the common queue-weight normalization is his Lemma 4.2. The hit-number convention agrees with Nadeau–Tewari’s equation (4.4). [Martin](https://arxiv.org/pdf/1810.10650), [Nadeau–Tewari](https://arxiv.org/pdf/2208.04128)

**Abstract/status/README comparison:** `074:11`, the status and limit box, report README lines 3–25 and root README line 75 accurately distinguish a counting statistic from an equivalence of dynamics, and refined weights from stationary weights.

**No error found.**

## 9. Prior-work search: the last six months

Searches were conducted on **2026-12-26**, for the window **2026-06-26 through 2026-12-26**. I used undated searches and date-limited searches with
`after:2026-06-25 before:2026-12-27`, then inspected relevant candidate dates.

The table records the principal literal topic queries. The site-specific columns were web-index queries prefixed with `site:arxiv.org`, `site:zenodo.org` or `site:github.com`.

| Report | General web | arXiv | Zenodo | GitHub |
|---|---|---|---|---|
| 067 | `"cyclic" "odd integers" "sign" words 2026` | `"cyclic" "sign" "odd integers"` | `"cyclic words" "sign"` | `"cyclic" "sign-driven"` |
| 069 | `"synchronous" "push" "pull" "4/3" rumour 2026` | `synchronous push pull rumour "2026" "average"` | `synchronous push pull rumour` | `synchronous push pull rumour` |
| 071 | `"signed cyclic words" "trace"` | `"cyclic words" "trace"` | `"cyclic words" trace` | `"alternating" "Motzkin" "cyclic"` |
| 072 | `"locating-dominating" "regular" "minimum" fault tolerant 2026` | `"fault-tolerant locating-dominating" "2026"` | `"locating-dominating" "regular"` | `"locating-dominating" "regular"` |
| 073 | `"signed cyclic" "Rogers" "density"` | `"sign changes" "cyclic" "geometric"` | `"sign changes" "cyclic"` | `"signed-cyclic-words-density"` |
| 074 | `"signed cyclic words" "one minus sign"` | `"exclusion" "ring" "one second-class"` | `"exclusion" "parking"` | `"ASEP" "parking"` |

Additional indexed queries targeted `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents` using cyclic-word, synchronous-rumour and locating-dominating terms.

**Search result:** I found **no verified record in the six-month window containing an already established main result of any of the six reports**. This is a limited search result, not a proof of priority.

A relevant recent record was Gomes–Wakabayashi, submitted **3 August 2026**, on NP-hardness of ordinary locating-dominating density in infinite periodic graphs. Its stated result does not contain the finite regular-graph extremal formulas of 072. [arXiv:2608.02882](https://arxiv.org/abs/2608.02882)

Older sources checked for the claimed overlaps and attributions included:

- **069:** ACMW’s Theorem 2 gives the \(4.6n\) bound and Open Problem 3 asks for the constants. [ACMW](https://arxiv.org/pdf/1411.0948)
- **071:** Chebikin’s Theorem 9.5 contains the even alternating-permutation weighted-Dyck-path result; the cited Hermite factorization paper contains the known first-order difference operator. [Chebikin](https://arxiv.org/pdf/0804.1935), [Atakishiyev–Klimyk](https://arxiv.org/abs/math/0602375)
- **072:** Jean–Seo’s Theorems 1.2–1.4 give the three characterizations used as definitions. [Jean–Seo](https://arxiv.org/pdf/2201.09399)
- **073:** Liu’s Theorem 4.1 is the displayed Mehler formula, with the stated Rogers/Carlitz attribution. [Liu](https://arxiv.org/pdf/1805.02132)
- **074:** Martin’s algorithm and queue normalization, and Nadeau–Tewari’s hit-number convention, support the report’s acknowledged specializations.

**Access limitations:** native arXiv search, native Zenodo search and native GitHub code-search pages were inaccessible through the tool, although several individual arXiv abstracts and PDFs were accessible. The cited Zenodo record `23978919`, arXiv record `2610.32192`, and Slater’s 2002 DOI target were also inaccessible. Consequently, I could not settle whether Slater already contains the general DET lower bound, or perform a comprehensive native GitHub code/issue/PR search. Inaccessibility is not evidence that a citation is false.

## 10. Execution limitations and final verdict

The independent programs use small bounded state spaces and 280-second alarms. The platform rejected an attempted `RLIMIT_AS` setting, so an OS-enforced address-space ceiling was unavailable. No Lean run was attempted: the supplied Lean README reports approximately 6 GB for that compilation, exceeding the requested budget.

The six reports’ **correctly quantified main results survived this audit**. The concrete corrections are:

1. Restore \(|\sigma|<\ell\) in the AMR-2026-073 report README and root README row.
2. Restore \(n\ge3\) in the AMR-2026-069 abstract and report README.

**No error was found in AMR-2026-067, 071, 072 or 074.**
