| Item | Verdict | Reason |
|---|---|---|
| 1(a): `prop6`, `P6Hyp`, `P6` | **FAITHFUL** | Correct quantifiers, cardinalities, local nonagreement hypothesis and scale indexing. |
| 1(a): interpretation of `RAg` | **FAITHFUL** | Rooted triples determine the induced labelled rooted tree. The dedicated equivalence is absent, but its principal ingredients already exist in the file. |
| 1(b): `prop7` | **FAITHFUL** | The bound is exactly Proposition 7’s bound; allowing additional leaves is harmless. |
| 1(b): `prop7_on` | **FAITHFUL** | Correct extension to trees whose restrictions to the specified set admit the common leaf order. |
| 1(c): `thm3_main` | **FAITHFUL** | Correct threshold, number of trees, leaf set and induced unrooted agreement. |
| 1(c): `MkProp`, `Mk`, `thm3` | **FAITHFUL** | On the stated domain, `MkProp` is equivalent to `mast ≥ m`, and the defining set for `Mk` is nonempty and excludes zero. |
| 1(d): `mast`, `thm2_even`, `thm2_odd`, `thm2_theta` | **FAITHFUL** | Correct extremal function, quantifier order, real exponents, logarithmic denominator and caterpillar comparison. |
| 2: empty and small-set cases | **VACUOUS in specified boundary cases** | These cases are mathematically appropriate and do not trivialize the manuscript’s substantive conclusions. |
| 2: defaults and incompatible hypotheses | **CORRECT** | No remaining default-value or contradictory-hypothesis defect was found in the requested domain. |
| 3: the five listed exclusions | **CORRECT** | They correctly describe results not separately formalized, subject to the qualifications below. |
| 3: completeness of that list | **INCORRECT if intended as exhaustive** | The additional quantitative claims quoted in Section 8 are also absent as statements about `Mk`. |
| 3: unqualified full-theorem coverage sentences | **INCORRECT literally** | Two introductory sentences omit the exceptions that surrounding passages correctly explain. |
| Optional: absence of `sorry` | **CORRECT by source inspection** | No `sorry`, `admit` or `sorryAx` token occurs in the file. |
| Optional: fresh compilation and axiom audit | **BLOCKED** | The required process-list check failed; I did not run Lean. |

No remaining definition-level trivialization analogous to the original `Mk = 0` problem was found. The requested theorem statements match the manuscript. The qualifications concern documentation and missing interface lemmas, rather than changes needed to the principal statements.

References below use **L** for line numbers in the Lean folder’s `SeveralTrees.lean`, **P** for the draft’s `paper.md`, **R** for the draft’s folder `README.md`, and **LR** for its `lean/README.md`. The latter README and Lean file are byte-for-byte identical to their counterparts in the Lean folder.

**Scope and evidence.** The mathematical arguments below are **proved semantic conclusions** about the inspected definitions. The finite enumeration is labelled **numerical** separately. I did not re-review the proofs of versions 1–3; I inspected earlier definitions and theorem interfaces where necessary to interpret version 4. There are no conjectural findings in this report.

**1(a). Proposition 6 and rooted agreement**

**FAITHFUL.** `P6Hyp` at L10248–10254 requires exactly:

- \(k,m\ge2\);
- well-formed plane trees at every index \(v<k\);
- containment of \(X_0\) in every relevant leaf set;
- absence of an unrooted agreement set of exactly \(m\) leaves inside \(X_0\).

`P6` at L10257–10258 says that every \(X\subseteq X_0\) satisfying
\[
2^{\mathrm{sq}(k,m,j)}\le |X|
\]
contains \(S\subseteq X\) with exactly \(2^j\) leaves and `RAg t k S`. `prop6` supplies this for every \(j\le\operatorname{clog}_2m\) (L10533).

The localization to \(X_0\) is legitimate. Restriction preserves triples and quartets on its leaves. Thus trees containing \(X_0\) give precisely the induced-tree data needed on \(X_0\), even when their other leaves differ. Conversely, the manuscript’s case is obtained by taking \(X_0\) to be the common full leaf set.

“No agreement on exactly \(m\) leaves” also excludes agreement on any larger set: select an \(m\)-element subset and use quartet agreement’s heredity (`UAg.mono`, L8733–10254, with the definition of `no` specifically at L10254). There is no weaker interpretation hidden in the word “exactly.”

The numerical definitions match P133–139:

| Lean expression | Manuscript quantity |
|---|---|
| `ar m r` | \(a_r(m)\) |
| `mq m i` | \(\lceil m/2^i\rceil\) |
| `lam k m i` | \(\lambda_{i+1}\) |
| `sq k m j` | \(s_j\) |
| `Nat.clog 2 m` | \(\lceil\log_2m\rceil\), for \(m\ge2\) |

In particular, L9682–9685 defines
\[
\mathrm{sq}(0)=0,\qquad
\mathrm{sq}(1)=2+\log_2k,\qquad
\mathrm{sq}(i+2)=\mathrm{sq}(i+1)+\mathrm{lam}(i).
\]
Since `lam i` is \(\lambda_{i+1}\), this is exactly \(s_{\ell+1}=s_\ell+\lambda_\ell\). There is no indexing shift error.

The formula
\[
\mathrm{mq}(m,i)=\frac{m+2^i-1}{2^i}
\]
uses natural-number division (L9676). Its divisor is positive, and its numerator’s subtraction is exact. It is the integer ceiling, including when \(2^i\) divides \(m\).

**FAITHFUL: `RAg` does not materially weaken rooted agreement.** Its definition compares every ordered triple of distinct elements of \(S\) with the corresponding triple in `t 0` (L8721–8723). It does not merely compare increasing triples or record that some rooted triple exists.

There is an important qualification to the documentation’s statement that the equivalence with induced rooted trees “is not proved in the file” (P284; R32; LR101):

- There is no dedicated theorem identifying **`RAg`** with isomorphism of the corresponding pruned rooted trees.
- However, the file already contains `determ`, proving that well-formed rooted binary trees on the same leaves with the same rooted triples are isomorphic (L4988–4990).
- It also contains preservation of triples under pruning (`prune_some`, L456–458), existence of restrictions (`restrict_exists`, L554–566), and preservation of triples under rooted isomorphism (`iso_trip`, L4901–4907).

Here is the complete bridge argument. Let \(S\ne\varnothing\) lie in every relevant tree’s leaves. Prune `t v` and `t 0` to obtain well-formed trees \(P_v,P_0\) with leaf set \(S\). Pruning preserves their triples. Consequently, `RAg` makes all their triples equal, and `determ` gives `Iso P_v P_0`. Conversely, such isomorphisms preserve triples by `iso_trip`; pruning preservation then gives `RAg`.

Every set produced by Proposition 6 is nonempty, because its cardinality is \(2^j\). Thus this argument covers every conclusion of `prop6`.

The documentation is therefore **correct when read as saying that the dedicated equivalence lemma is absent**, but should not suggest that rooted determination itself is unformalized. A precise replacement would be:

> Proposition 6 uses rooted-triple agreement. A separate equivalence with isomorphism of the pruned rooted trees is not packaged in the file; it follows from `prune_some`, `determ` and `iso_trip`.

Here “same rooted tree” means label-preserving rooted isomorphism, rather than literal equality of the ordered `BT` syntax.

**1(b). Proposition 7**

**FAITHFUL.** `prop7` at L10722–10725 has precisely the threshold in P176:
\[
3a_{k-1}(m)+(11+4\log_2k)\lceil\log_2m\rceil+2+\log_2k
\le \log_2|X_0|.
\]
Its conclusion gives exactly \(m\) leaves of \(X_0\) with `UAg`.

`UAg` compares all quartets with those of `t 0` (L8726–8728). Under the well-formedness and leaf-containment hypotheses, this is equivalent to induced unrooted agreement by `agreeTT_iff` (L8499–8502). The hypotheses needed for that equivalence are present.

Allowing plane trees containing \(X_0\), instead of insisting that their full leaf sets equal \(X_0\), is a valid strengthening by restriction.

**FAITHFUL.** `prop7_on` at L10866–10869 replaces global planarity by `PlaneOn (t v) Y`, while retaining containment of \(Y\) in every tree. `PlaneOn` forbids \(ac\mid b\) for \(a<b<c\) in \(Y\) (L7478–7479). This is the relevant compatibility of the specified order with the induced rooted tree.

The reduction is explicit: `normalize` produces a well-formed plane tree with leaf set exactly \(Y\), preserving its quartets on \(Y\) (L10842–10863). It does not require the original trees to share an existing drawing outside \(Y\), or even to share their additional leaves.

**1(c). Theorem 3 and the inverse extremal function**

**FAITHFUL.** `B7` is exactly the parenthesized expression in the manuscript:
\[
B_7(k,m)=3a_{k-1}(m)+(11+4\log_2k)\lceil\log_2m\rceil+2+\log_2k
\]
(L10909–10910).

`thm3_main` requires \(k,m\ge2\), well-formedness of all \(k\) trees, leaf set exactly `range n`, and
\[
2^{k-1}B_7(k,m)\le\log_2n.
\]
It concludes the existence of an \(m\)-element subset with
`AgreeTT (t v) (t 0) S` for every \(v<k\) (L10922–10924).

This is equality of the induced unrooted trees, not just a caterpillar condition. The reference to `t 0` is sufficient: equality with one fixed tree expresses common agreement. Also, \(0<k\), so the reference tree is among the trees constrained by the hypotheses.

The representation by rooted `BT`s does not exclude any unrooted binary tree on at least two leaves: subdivide an edge for the root and choose an ordering of the two children at each vertex. Repeated representations of one unrooted tree do not alter the universal property. Likewise, any tuple of \(k\) trees extends to a function `ℕ → BT`; the extra function values introduce no restriction.

**Proved: for \(k\ge2\), \(n\ge1\), and every natural \(m\),**
\[
\mathrm{MkProp}(k,m,n)
\quad\Longleftrightarrow\quad
m\le\mathrm{mast}(k,n).
\]

This equivalence is not stated in the file, as LR115 acknowledges, but it follows from the definitions:

1. Trees with leaves `range n` exist for every \(n\ge1\), for example a comb. A constant tuple of this tree satisfies the antecedent of `MkProp`. Therefore `MkProp k m n` implies \(m\le n\).
2. The predicate is true at \(m=0\): choose the empty set. `AgreeTT` on the empty set is true because pruning gives `none`.
3. The predicate is downward closed in \(m\): thin an agreement set to the requested cardinality. Agreement remains true, using `agreeTT_iff` and quartet heredity.
4. `mast` is `Nat.findGreatest` of this predicate with bound \(n\) (L11054). Because the predicate holds at zero, its returned value satisfies the predicate. Downward closure therefore gives the reverse implication. The forward implication is also supplied directly by `le_mast` (L11056–11058).

Thus the bound in `findGreatest` does not discard any realizable positive-leaf instance of `MkProp`.

**Proved: `Mk` is a genuine positive minimum on the theorem’s domain.** The definition is now
```lean
sInf {n | 1 ≤ n ∧ MkProp k m n}
```
(L11006).

For \(k,m\ge2\), the defining set is nonempty. Indeed, the proof constructs
\[
R=2^{k-1}B_7(k,m),\qquad n_*=\lceil2^R\rceil,
\]
proves \(n_*\ge1\), and supplies `MkProp k m n_*` from `thm3_main` (L11012–11028). A nonempty set of natural numbers consisting only of numbers at least one has a minimum at least one. Therefore:

- `sInf ∅ = 0` is irrelevant here;
- `Mk k m = 0` is impossible;
- the infimum belongs to the defining set and satisfies `MkProp`;
- by the equivalence above, it is exactly the manuscript’s least \(n\) with \(\mathrm{mast}_k(n)\ge m\).

The zero branch still appearing at L11029–11030 is **unreachable on this domain**. Its presence does not make the repaired theorem trivial.

Finally,
\[
2^R\le n_*\le2^{R+1},
\]
so \(\log_2 M_k(m)\le1+R\), exactly as stated by `thm3` at L11010–11011 and P48. The additive one and exponent \(k-1\) are correct.

**1(d). Theorem 2**

**FAITHFUL.** The preceding argument establishes that `mast` is the intended guaranteed agreement size, rather than a maximum over a vacuously satisfied predicate.

The quantifier order is correct:

- `thm2_even p hp` chooses \(c,C>0\) and \(n_0\), then quantifies over every \(n\ge n_0\) (L11211–11214).
- `thm2_odd` has the same order (L11233–11236).
- `thm2_theta k hk` chooses \(c>0,n_0\) before quantifying over \(n\) (L11257–11259).

Thus the constants depend only on \(p\), or only on \(k\), respectively. They do not depend on \(n\) or on a chosen tuple of trees.

The expressions are also correct:

- \(k=2p\) gives exponent \(1/p=2/k\).
- \(k=2p+1\) gives exponent \(1/p=2/(k-1)\).
- The reciprocal `((p : ℝ)⁻¹)` is a real reciprocal.
- The odd case uses
  \[
  \left(\frac{\log_2n}{\log_2(\log_2n)}\right)^{1/p}.
  \]
  Both division and exponentiation have the intended real interpretation.

The eventual statements are meaningful despite Lean’s totalized logarithm and division. One can enlarge any threshold to ensure \(n\ge4\). More specifically, the odd lower-bound proof already chooses a threshold forcing \(L\ge2\) and \(\log_2L\ge1\) (L11163–11178).

`Gc (k - 1) n` is \(G_{k-1}(n)\): it quantifies over one caterpillar of arbitrary leaf order and \(k-1\) other trees (L8532–8540). Consequently the comparison uses \(k\) trees in total. The upper comparison is explicitly `mast_le_Gc` (L11073–11076); `thm2_theta` has exactly the manuscript’s first form.

**2. Vacuity and default-value audit**

| Situation | Finding | Effect on the manuscript |
|---|---|---|
| Trees without leaves | Impossible for `BT`: every constructor ultimately contains a `leaf` (L30–39). | Correct tree model. |
| `MkProp k m 0`, \(k\ge1\) | **VACUOUS**: no tuple satisfies the required leaf-set condition. | Correctly excluded from `Mk`. |
| `mast k 0` | Equals zero because `findGreatest` is bounded by zero. | Natural boundary convention; outside the asymptotic claims. |
| `X0 = ∅` in `P6Hyp` | `no` holds vacuously. | `P6`’s size premise is impossible: \(2^{s_j}>0\). |
| `X = ∅` in `P6` | Size premise impossible. | No empty agreement set can satisfy its conclusion. |
| \(|X_0|<m\) | `no` holds vacuously. | Legitimate conditional range; the other cardinality requirements remain in force. |
| Rooted agreement on at most two leaves | `RAg` is vacuous. | There is only one labelled rooted topology on one or two specified leaves. |
| Unrooted agreement on at most three leaves | `UAg` is vacuous. | There is only one labelled unrooted topology on those specified leaves. |
| \(m=2,3\) in the unrooted existence results | Agreement is automatic once enough leaves exist. | Harmless small-\(m\) cases included in the manuscript. |
| Empty set in `prop7` or `prop7_on` | Logarithmic size hypothesis impossible. | Explicitly excluded in their proofs. |
| \(n=0\) in `thm3_main` | Logarithmic size hypothesis impossible. | Explicitly excluded at L10928–10931. |

`P6Hyp` is not an inherently inconsistent structure. For example, take \(k=m=4\) replaced by the valid parameters \(k=2,m=4\), \(X_0=\{0,1,2,3\}\), and the two plane trees
\[
(((0,1),2),3),\qquad ((0,(1,2)),3).
\]
Their unrooted quartets are respectively \(01\mid23\) and \(12\mid03\). Hence they have no four-leaf agreement set, and all fields of `P6Hyp` are satisfiable. This example was also independently checked by the program below.

At the final level \(j=J=\lceil\log_2m\rceil\), `P6Hyp` together with the size premise is impossible: the conclusion would give rooted agreement on \(2^J\ge m\) leaves and therefore forbidden unrooted agreement on \(m\) leaves. This is the intended contradiction used to prove Proposition 7 (L10758–10761), and is already part of the manuscript’s argument.

**`Sit` has the intended role.** Its index condition is \(i<i_0\), and its size condition is
\[
2^{-(i_0-i)}\,2^{s_{i_0+1}}/(64k^2)\le |X'|
\]
(L10261–10272), exactly P151–152. For \(k\ge2\), its lower bound is positive, excluding \(X'=\varnothing\).

The structure alone is consistent. For instance, take \(k=m=2\), \(i=0,i_0=1,u=0\), a left comb on \(8192\) leaves, and its singleton partition. Here \(s_1=3,s_2=22\), every singleton has level zero, and the size lower bound is exactly \(8192\). The incompatibility proved by `descent` arises after adding `P6Hyp` and the induction hypotheses (L10318–10319). That is the intended mathematical result, rather than an accidental contradictory field.

The assumptions of `prop7_on` and `thm3_main` are also jointly satisfiable: choose sufficiently many leaves and identical combs. Their numerical thresholds are finite, and suitable integers exist.

**Defaults and subtraction.**

- **`sInf`:** the explicit witness at L11025–11028 proves nonemptiness in the requested domain. Together with `1 ≤ n`, this eliminates both dangerous defaults.
- **`mast`’s `findGreatest`:** the predicate holds at zero and is downward closed, as proved above. Its default cannot create a false guaranteed agreement size.
- **Level selection’s `findGreatest`:** the result zero is deliberately allowed even if the tested lower bound fails at every index. `Lev` imposes no lower bound at level zero (L10014–10015). The upper bound is proved in both cases at L10042–10053. This matches the manuscript’s special level zero.
- **`Real.logb 2 0`:** although it is zero, `B7 ≥ 2` on the relevant domain (L10912–10917). The logarithmic premises therefore exclude empty sets and zero leaves; see L10749–10754, L10870–10877 and L10928–10931.
- **`Nat.clog`:** the base is fixed at two, and \(m\ge2\). Its degenerate values at zero and one cannot affect these statements.
- **Natural subtraction:** `k - 1`, `2 * p - 1` and `p - 1` are protected by the stated lower bounds. The level differences are protected by strict index inequalities. In the greedy bounds, `(q : ℝ) - 1` is real subtraction (L9577, L9858), not truncated natural subtraction.
- **Floors and ceilings:** the ceiling used for \(n_*\) is positive. In the descent, the size inequality forces the quantity whose floor defines \(q\) to be at least two; the proof then establishes \(q>2^a\ge1\) (L10330–10340, L10422–10448).
- **`mn ∅ = 0`:** actual cells are nonempty (`cells_ne`, L9486–9488), and representatives are selected under explicit nonemptiness hypotheses (L10147–10157). Subtree leaf sets used by `srt` are also nonempty. The default is not mistaken for a representative.
- **`choose`:** fallback values outside the relevant domains are guarded. This applies to the cell-class choices, block choices and normalized trees (L9530–9536, L10174–10219, L10450–10457, L10878–10885).
- **`getD`:** there is no occurrence in the source. The inherited position function uses `idxOf`; the Theorem 3 proof uses positions on actual leaves and establishes the needed injectivity at L10933–10941.
- **Class thresholds:** the class-size lemmas require \(\tau\ge1\). The starting threshold and descent thresholds satisfy this explicitly (L10547–10551, L10331–10335).

Finally, `AgreeTT` itself is a conditional definition and could be vacuous if a restriction were absent (L8488–8489). In the principal conclusions, however, the selected nonempty set is contained in every relevant tree’s leaves. Pruning therefore exists. The same containment and well-formedness conditions protect the interpretations of `RAg` and `UAg`.

**3. What is not in Lean, and documentation accuracy**

The five exclusions in P328–334 are **correct as descriptions of results not separately formalized**:

1. The inverse asymptotic statement for \(\log M_k(m)\), the last sentence of Theorem 2.
2. The uniform estimate \(\log\log M_k(m)=O(k\log(km))\), the last sentence of Theorem 3.
3. Section 7’s separate presentation and detailed word-based argument.
4. The comparative earlier bounds quoted in Section 1.
5. The computations of Section 9.

Two distinctions matter:

- The principal order-of-growth statement displayed in Section 7 is already obtained by specializing `thm2_odd` to \(p=1\). Thus “Section 7 is not in Lean” should mean its separate development, not that its principal asymptotic consequence is unavailable.
- Familiar special cases of earlier results, such as the \(k=2\) asymptotic order, also follow from the formalized general theorems. The exclusions do not mean that every overlapping consequence is absent.

The list is **not exhaustive if it purports to list every mathematical assertion in the manuscript lacking a corresponding formal statement**. In particular, P228 also quotes
\[
M_k(m)>(m-3)^{2^{k-1}}
\]
and the uniform order \(k\log(2+m/k)\) for \(\log\log M_k(m)\), referring to another note. Neither is stated as a theorem about `Mk` in this file. Section 8’s quoted quantitative results should be added to an exhaustive exclusions list.

There are also missing interface lemmas, rather than missing principal results:

- the dedicated `RAg`–induced-rooted-isomorphism equivalence;
- `MkProp k m n ↔ m ≤ mast k n` for positive \(n\);
- positivity and the minimum/specification properties of `Mk` on the theorem’s domain.

The existing ingredients establish these interpretations, as explained above. Their absence does not invalidate the theorem statements.

**Two sentences literally overstate coverage unless read with the surrounding exceptions.**

P274 says that the file contains proofs “of Propositions 6 and 7 and Theorems 2 and 3,” without the last-sentence exceptions. R27 similarly says that version 4 adds “Propositions 6 and 7 and Theorems 2 and 3.”

The qualifications elsewhere are clear and correct: P3, P5, P37, P53 and P328–334; R3, R16 and R34; LR12–21. Consequently I found no sustained claim that the two omitted final sentences were formalized. Nevertheless, the two introductory sentences should say:

> Propositions 6 and 7, Theorem 2 except its last sentence, and the displayed bound of Theorem 3.

The rooted-agreement qualification should likewise be sharpened to distinguish an absent dedicated wrapper from the already formalized `determ` theorem.

**4. Verification performed and limitations**

**Static verification.** The independent audit verified every manifest entry in the Lean folder, the draft and the draft’s `lean` folder: respectively 2, 15 and 2 entries. It also verified byte identity between the Lean folder and the draft’s `lean` folder for the Lean file, README and manifest.

The Lean file’s SHA-256 is:
```text
20a35bc9400b9f2b875d198b9e4f6250e85974529eebfca70685ff41e5b6b4c7
```

Source searches found no `sorry`, `admit`, `sorryAx`, explicit `axiom` declaration, `native_decide` or `implemented_by`. This is source-level evidence; it does not replace a fresh kernel check of axiom dependencies.

**Numerical verification.** I wrote and ran an independent program, `audit.py`, with output in `audit-output.json`. It constructs labelled rooted binary trees, restricts them directly, suppresses the root for unrooted comparisons, and computes quartets using disjoint graph paths. It does not run or reuse the manuscript’s programs.

For every labelled rooted binary tree on \(1\le n\le6\), the checks found that rooted-triple profiles distinguish rooted isomorphism classes and quartet profiles distinguish unrooted isomorphism classes. Exhaustive agreement calculations over pairs and triples of unrooted trees, allowing repetition, gave:

| \(n\) | Rooted trees enumerated | Unrooted trees | \(\mathrm{mast}_2(n)\) | \(\mathrm{mast}_3(n)\) |
|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 |
| 2 | 1 | 1 | 2 | 2 |
| 3 | 3 | 1 | 3 | 3 |
| 4 | 15 | 3 | 3 | 3 |
| 5 | 105 | 15 | 3 | 3 |
| 6 | 945 | 105 | 4 | 3 |

At \(n=6\), this included all 5,565 unordered pairs and 198,485 unordered triples with repetition. These checks support the small-case semantic audit; they do not verify the large thresholds of Propositions 6–7 or the asymptotic proofs.

**Compilation blocked.** The required command `pgrep -x lean` failed with exit code 3:
```text
sysmon request failed with error: sysmond service not found
pgrep: Cannot get process list
```
Therefore I could not establish the required absence of another Lean process. I did not attempt the lock or run Lean. The README’s compilation report and restriction to `propext`, `Classical.choice` and `Quot.sound` were not independently revalidated in this review.

No frozen file was modified. No literature search was performed, as requested.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the Lean file of version 4 of [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md) and the paper before its last changes. Version 4 was not published separately: the published version 5 contains the reviewed Lean file unchanged, as lines 1 to 11312 of `SeveralTrees.lean`, and adds a Lean proof of most of Section 7 at the end, which this report did not cover. "The Lean folder" is the folder `lean/` of the reviewed version, whose `SeveralTrees.lean` has the SHA-256 given in Section 4. "The draft" is the paper before its last changes; the line numbers P and R refer to it. After the report, the following were changed: the two sentences that named Theorems 2 and 3 without their exceptions (Section 12 of the paper and the section *Lean* of the README) now state the exceptions; the list of what is not in Lean (Section 12) includes the results quoted in Section 8; the notes on rooted agreement use the wording proposed in the report; the statements about the review status mention this report; and the paper and the READMEs say that the file was compiled twice by Claude. In `lean/README.md` the `Status` line and one sentence on rooted agreement were changed, and version 5 added the description of its part. The program `audit.py` of the review and its output are not included. The names of internal folders were replaced and the request number was removed; nothing else in the report was changed. SHA-256 of the original report: `b0dc051b8b0cb1cf3e46a03a5a1d953130fb8b0269cb745994219d5b783db8b9`.
