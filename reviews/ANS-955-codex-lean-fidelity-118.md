# Lean fidelity review of report 118 — *Fair Shares and Varied Pairs*

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `FairShares.lean` of [AMR-2026-118](../papers/fair-shares-varied-pairs-simple/lean/README.md), which is published unchanged, and about an earlier README of the Lean folder; line numbers of the paper refer to its version 1. The two points it asks to change in the README, and the status of the paper, were changed afterwards and not reviewed again. In this copy a link to an online copy of a book is removed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `c99b60a2534ab76ea7ec49b3693c0e811aa92352cd9ba32a2ce157095ca5bf5f`.

**Overall verdict: ADEQUATE for the conjecture in Question 8.9, Theorem 1, and both corollaries.** The formalization covers every position and move in the paper. Its extra cases are harmless. I found no harmful difference. The README needs a small correction about empty types and an update to its review status.

I reviewed the frozen `FairShares.lean` and `README.md` by inspection. Both files passed `shasum -a 256 -c SHA256SUMS`, and the Lean digest begins `649298fe` as requested. I did not compile Lean. The successful compilation, absence of warnings, and standard-axiom output are the coordinator’s results. Line numbers below refer to the frozen files and the supplied `paper.md`.

## 1. Optiongraphs and congruences

The following excerpts are from Baltushkin, Ernst and Sieben, [arXiv:2505.04919v2](https://arxiv.org/pdf/2505.04919v2). I have typeset the source formulas in Markdown.

| Declaration | Lean lines | Verdict | Finding |
|---|---:|---|---|
| `IsCongruence` | 25–28 | **ADEQUATE** | `Setoid D` supplies the equivalence relation. The two direct images under `Quotient.mk θ` are exactly the sets of classes met by the options. |
| `IsSimple` | 30–31 | **ADEQUATE** | `⊥` is equality. Requiring every congruence to equal `⊥` is equivalent to requiring the largest congruence to be trivial. |
| `OptionPreserving` | 33–34 | **ADEQUATE** | The target options at `f p` equal the direct image under `f` of the source options at `p`. Both inclusions are required. |
| `restrict` | 36–37 | **ADEQUATE** | The subtype retains precisely the original arrows with both endpoints in `S`. Under the closure hypothesis at lines 94 and 507, the inclusion preserves all options. |
| General carrier convention | 23, 55, 79, 88, 94 | **DIFFERENT (harmless)** | The generic definitions and lemmas allow empty carriers. The source requires a nonempty carrier. The game itself has a position for every `n`. |

**Congruence.** The source says “\(p\mathrel{\theta}q\) implies \([\mathrm{Opt}(p)]=[\mathrm{Opt}(q)]\), where \([S]:=\{[s]\mid s\in S\}\).” The Lean images are sets, so repeated representatives of a class contribute once. `isCongruence_iff` at lines 57–72 gives the apparently one-sided matching condition. Applying it to \(q,p\) using symmetry of \(\theta\) supplies the reverse inclusion at lines 70–72. An empty option set has empty image, while any option contributes a class. Thus a terminal and a nonterminal position cannot be related. [§3.2, p. 3](https://arxiv.org/pdf/2505.04919v2#page=3)

**Simplicity.** The source says “An optiongraph is simple if \(\bowtie\) is trivial” and identifies \(\bowtie\) as the maximum of \(\mathrm{Con}(\mathsf D)\). Equality is the minimum and is a congruence by `isCongruence_bot` at lines 74–76. If the maximum is equality, every congruence lies between equality and equality. Conversely, if every congruence is equality, this holds for the maximum. Mathlib identifies the bottom setoid with equality in `Mathlib/Data/Setoid/Basic.lean`, lines 194 and 202–203. [§8.2, p. 8](https://arxiv.org/pdf/2505.04919v2#page=8)

**Option preservation.** The source’s equation is “\(\mathrm{Opt}_{\mathsf D}(f(p))=f(\mathrm{Opt}_{\mathsf C}(p))\) for all \(p\in\mathsf C\).” Lean’s `D` plays the role of \(\mathsf C\) and `E` that of \(\mathsf D\). In particular, every target option at \(f(p)\) must lift to a source option at \(p\). When the source option set is empty, the equation forces the target option set there to be empty too. The kernel proof uses the full equality at lines 79–86. [§2, p. 2](https://arxiv.org/pdf/2505.04919v2#page=2)

**Restriction.** The source requires a “nonempty set” of positions and defines a suboptiongraph by requiring its inclusion to preserve options. For the inclusion \(i:S\hookrightarrow D\), line 37 gives
\[
i[\operatorname{restrict}(\mathrm{Opt},S)(p)]
=\mathrm{Opt}(i(p))\cap S.
\]
Closure makes this \(\mathrm{Opt}(i(p))\), including when that set is empty. For arbitrary \(S\), `restrict` still defines the induced graph, but the inclusion may lose options. `IsSimple.restrict` uses closure at lines 115–116 to extend a congruence by singleton classes outside \(S\), exactly as in `paper.md` line 57. [§2, p. 2](https://arxiv.org/pdf/2505.04919v2#page=2) · [§4, p. 4](https://arxiv.org/pdf/2505.04919v2#page=4)

## 2. Positions and legal moves

I opened *Winning Ways*, vol. 2, chapter 12, p. 380. Its two rules read “Divide any heap into two or more equal-sized heaps” and “Unite any two heaps of different sizes.” Martin’s introduction independently states the same rules for a general number of almonds. The book’s opening suggestion of up to ten almonds places no bound on the conjecture, which explicitly says “with any number of almonds.” *Winning Ways*, p. 380 (link removed in this copy) · [Martin, §1, p. 1](https://math.colgate.edu/~integers/vb18/vb18.pdf#page=1) · [Question 8.9, p. 9](https://arxiv.org/pdf/2505.04919v2#page=9)

| Declaration | Lean lines | Verdict | Finding |
|---|---:|---|---|
| `Move` | 43–47 | **ADEQUATE** on positions | Both alternatives implement exactly one legal operation, with all untouched heap multiplicities retained. |
| `Move` on arbitrary natural-number multisets | 45–47 | **DIFFERENT (harmless)** | The raw relation admits zero entries. Positivity of the source partition excludes every such witness in the game. |
| `Opt` | 49–50 | **ADEQUATE** | All and only one-move targets are included as a set of partitions of the same total. |
| `Move.sum_eq`, `Move.pos`, `pos_parts`, `exists_opt` | 174–189, 199–202 | **ADEQUATE** | Together they establish that every move from a position yields a valid position of the same total. |

**Positions.** At the README’s Mathlib commit, `Mathlib/Combinatorics/Enumerative/Partition/Basic.lean` lines 57–64 give `parts : Multiset ℕ`, `parts_pos`, and `parts_sum`. These are precisely the data in `paper.md` line 13. Every \(n\) has the all-ones partition. For \(n=0\), positivity and sum zero force the empty multiset, which has no move. This is a one-vertex graph with an empty option set. For \(n>0\), the all-ones position admits neither move, and any heap \(a>1\) can be split with \(k=a,m=1\). Thus there is exactly one terminal position for every \(n\).

**Division.** Line 46 removes one occurrence of \(km\) and adds exactly \(k\) copies of \(m\) to the same remainder \(u\). The condition \(2\le k\) allows division into any legal number of equal heaps. Conversely, dividing a heap of size \(h\) into \(k\) heaps of size \(m\) gives \(h=km\) and exactly these witnesses. Although `Move` alone permits \(0\to\{0,0\}\), a source part \(km>0\) forces \(m>0\), as used at lines 151 and 184.

**Union.** Line 47 removes one occurrence each of \(a,b\), requires \(a\ne b\), and inserts one \(a+b\). Both removed entries are positive in a partition. Equal-sized heaps cannot be united, even when there are several copies. A heap of size 1 may be united with a larger heap. Multiset equality permits arbitrary order, and the shared remainder \(u\) accounts for all other copies. For instance, uniting 1 and 2 in \(\{1,2,2,3\}\) gives \(\{2,3,3\}\). Choosing either 2 gives the same option.

**Completeness.** Lines 174–189 prove preservation of sum and positivity. Lines 201–202 construct the target partition from any witness of `Move P.parts t`. Thus typing the target in `Opt` loses no legal move. Conversely, membership in `Opt P` supplies the move witness directly.

## 3. Theorem 1 and the corollaries

| Declaration | Lean lines | Paper lines | Verdict |
|---|---:|---:|---|
| `simple` | 494–500 | 21–23 | **DIFFERENT (harmless)** |
| `optionPreserving_injective` | 502–504 | 51–53 | **DIFFERENT (harmless)** |
| `simple_restrict` | 506–508 | 55–57 | **DIFFERENT (harmless)** |

- **`simple`** quantifies over all natural \(n\). It proves Theorem 1 for \(n\ge1\) and includes the paper’s explicit \(n=0\) observation. `Setoid.ext` establishes both directions of equality with the diagonal relation. The substantive implication comes from `eq_of_rel` at lines 396–488.
- **`optionPreserving_injective`** also includes \(n=0\). The target `E : Type*` has a free universe level. The domain `n.Partition` is small, and the theorem allows targets in any `Type u`. Neither finiteness nor a shared universe is imposed. Although `E` has no `Nonempty` hypothesis, applying `f` to the all-ones partition supplies an inhabitant. For an empty target there is no such function. Lines 79–92 prove the kernel argument of Corollary 1.
- **`simple_restrict`** retains precisely the closure hypothesis `∀ P ∈ S, Opt P ⊆ S`. It includes \(n=0\) and drops `S.Nonempty`. If \(S=\varnothing\), there is exactly one equivalence relation on its subtype, and it is equality. This extra case is true under Lean’s extended convention. Every nonempty closed \(S\) gives the source’s suboptiongraph. Lines 94–122 prove the extension argument, including the use of closure.

These declarations settle the named example in Question 8.9. The paper correctly limits its claim to that example at lines 17–23.

## 4. README accuracy and proof comparison

| README lines | Verdict | Finding |
|---|---|---|
| 1–5, 25–32 | **ADEQUATE** | The three results and proof references match the file. I found no `sorry` or `native_decide`. Lines 512–514 contain the three `#print axioms` commands. The axiom output is coordinator-reported. |
| 7 | **DIFFERENT (harmless)** | The review-status sentence becomes stale with this review. Authorship and human-review history cannot be established from the source files. |
| 11–18 | **DIFFERENT (harmless)** | The definitions match. Line 15 overstates nonemptiness by saying it holds for every type used except empty `S`. The generic variables `D` and `E` also admit empty types. |
| 19–21 | **ADEQUATE** | The partition and move descriptions hold for game positions. Line 20 would be clearer with “on positive input multisets.” |
| 29 | **DIFFERENT (harmless)** | The table accurately describes the Lean extension. The paper explicitly requires nonempty \(S\). |
| 34 | **ADEQUATE** | The file omits the computer checks and the cycle remark, as stated. |
| 38 | **ADEQUATE** | Step 1 uses induction on the count of large heaps. |
| 39 | **ADEQUATE** | Step 3 uses sums and a comparison of the two largest heaps. The minimum is taken only over options lowering the count by one. |
| 41–54 | **ADEQUATE** for the version and checksum information checked | The local Mathlib checkout’s `HEAD` matches the stated commit, its `lean-toolchain` matches the stated Lean version, and both checksums pass. I did not independently verify the tag, runtime, peak memory, or build output. |

**Step 1.** The paper at line 29 identifies \(r(P)\) with shortest distance to the terminal position. Lean lines 263–272 and 284–324 prove the required inequality directly. If \(r(P)=0\), \(P\) has no options, whereas a related \(Q\) with a large heap could split it into ones. If \(r(P)=k+1\), split one large heap of \(P\) into ones and match the resulting \(R\) with an option \(S\) of \(Q\). Induction gives \(r(S)\le k\), and the one-move bound gives \(r(Q)\le r(S)+1\). Symmetry gives equality. This verifies README line 38.

**Step 2.** The paper at line 31 uses the longest walk staying at \(r=1\). Lean lines 327–381 implement the same argument by induction on \(n-l\) for \(k<l\). Matching growth forces \(k+1,l+1\) until the larger heap reaches \(n\) and cannot grow. Lines 400–419 handle zero and one large heap. This is the paper’s walk argument expressed recursively.

**Steps 3 and 4.** The paper at lines 33–47 reconstructs a sorted tuple using its lexicographically least predecessor and the cardinality of \(D(P)\). Lean lines 420–425 first use induction to make rank-lowering options common to related positions. Write their large multisets as \(x::u\) and \(y::v\), choosing maxima \(x,y\). Deleting a heap of size \(a\) lowers the large-heap sum by \(a\), and uniting two large heaps preserves it. Thus deleting a maximum minimizes that sum among rank-lowering options. Tied maxima give the same residual multiset. Lines 426–450 and 480–484 compare the two deletions in both directions and obtain \(u=v\).

If \(x<y\), the common remainder is nonempty because \(r\ge2\). Choose \(c\in u\). Then \(c\le x<y\), so uniting \(c\) with \(y\) is legal. The resulting rank-lowering option has large-heap sum \(y+\sum u>x+\sum u\), impossible for any rank-lowering option of \(P\). Lines 451–474 and 485–488 exclude both strict inequalities. This verifies README line 39, including the case of repeated maxima. The rank restriction matters because uniting a large heap with a one can increase the large-heap sum while preserving rank.

Two editorial details remain. The frozen folder contains only `lean/`, so the relative link `../paper.md` at README line 3 resolves only in the assembled report tree. The supplied `paper.md` line 5 still says there is no formal proof. That status needs updating when the Lean module accompanies the paper.

## 5. Independent numerical check

I generated all integer partitions directly for **\(0\le n\le15\)**, generated splits by proper positive divisors and unions by pairs of indices with unequal values, and deduplicated the resulting options. The check covered **684 positions and 3,453 directed position–option pairs**. For each \(n\), refinement from one class by the sets of successor classes reached the discrete partition. For all **563 positions with \(r\ge2\)**, the unique rank-lowering option of minimum large-heap sum was the position obtained by splitting a largest heap into ones. These finite checks support the boundary and multiplicity analysis. The general verdict rests on the declaration and proof comparisons above.
