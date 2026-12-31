# Referee report on *Near-maximum sum-free sets outside every maximum set in finite vector spaces*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-421](../papers/near-maximum-sum-free-sets/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The referee reproduced the maximality examples, support counts, rank partitions and offset models. The overlap reviewer checked the main argument. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `c9d6e0d1d7b99be763ede6f9b42e0cbc3955fd988e479a1a7200c5498a7f61a8`.

CORRECT

**PROVED.** The theorem in `paper.md`, lines 13–19, holds with the stated strict bound \(p>32s^3\). The maximum is \(tq\). The least deficit outside every maximum set is \(1\) in dimension one and \(k-1\) in higher dimensions when \(\ell=1\). For \(n\ge2\) and \(\ell\ge2\), the proof gives the interval \([\lceil q/s\rceil,q]\) for the least deficit. I found no gap in the proof or discrepancy with the source.

**COMPUTED.** I independently reproduced the twelve maximality examples, all four labelled-support counts, the 350 rank partitions and the 406 offset models. The supplied verification script also passed on a working copy.

**OPEN.** The exact least deficit for \(n\ge2,\ \ell\ge2\) and the full classification of maximum sets remain undetermined by this argument.

## 1. Source and quantifiers — CORRECT · PROVED

`paper.md`, lines 9–19, 155–159. I read the source’s definitions, main theorem statements, relevant sumset and projection arguments, Fourier setup and concluding problems. The versioned PDF address failed to open directly. The [arXiv record](https://arxiv.org/abs/2512.22835) lists only v1, and the [accessible PDF](https://arxiv.org/pdf/2512.22835) identifies itself as v1.

The source allows repeated summands and requires a nonempty set. Substitution gives
\[
sm+2+(s-1)=s(m+1)+1,
\]
so \(t=m+1\). Theorem I.3 covers \(0\le\lambda\le s-3\), excluding the residue under review. Problem VI.2 asks for containment to fail against **every** set of maximum size. The manuscript uses this criterion correctly. The example in the source is \((2,1,2)\). [Wei, Zhang and Ge, pp. 2–3 and 31](https://arxiv.org/pdf/2512.22835#page=31)

Problem VI.2 leaves the quantifier on \(n\) implicit. The manuscript’s distinction resolves the ambiguity. If dimension one alone suffices, every pair qualifies. For any fixed \(n\ge2\), or uniformly over all \(n\ge1\), precisely \((k,1,k)\) qualify. Indeed \(k-1\) works in every dimension for \(\ell=1\), whereas \(p^{n-1}/s\) diverges for fixed \(n\ge2\) along primes \(p\equiv1\bmod s\), which are unbounded by Dirichlet’s theorem. The size result also answers the cardinality part of VI.1. The manuscript makes no claim to the full structural part.

## 2. Projection lemma — CORRECT · PROVED

**Fibre bounds and rank criterion, lines 23–51.** The sumset inequalities agree with [Theorems II.1–II.2 of the source](https://arxiv.org/pdf/2512.22835#page=6), iterating Cauchy–Davenport for several sets. In a projected equation, fix every position except two. If their signed fibres have sizes summing to more than \(q\), the first meets the required translate of the negative of the second. This works for two occurrences of the same fibre because each occurrence can be chosen independently.

The signed sum of all \(s\) fibres omits zero. If its period is \(K\), it consequently omits \(K\), giving
\[
\sum_j |A_{x_j}|\le q-|K|+(s-1)|K|
\le q+(s-2)q/p.
\]
Here \(K\) is proper, and every proper subgroup of the vector space has index at least \(p\). For \(n=1\), an equation in the projection would itself be a solution. For occupied ranks with sum at least \(p+s-1\), the signed sum of their initial rank segments has size \(p\) by Cauchy–Davenport. Representing zero yields the desired density bound by monotonicity. Repeated ranks are allowed.

**Small supports, lines 53–59.** Two nonempty level sets with thresholds \(u,1-u\) cannot participate in a projected equation in those two positions. Otherwise their densities would sum to more than one. Thus
\[
N(u)+N(1-u)\le p+s-2-(s-2)w\le 2t+3-s.
\]
If one is empty the bound is \(w\le2t-1\). Integration gives \(2B\le2t\) for \(s=3\) and \(2B\le2t-1\) for \(s\ge4\). Both contradict the respective strict hypotheses.

**Intermediate supports, lines 61–76.** The initial blocks use the low ranks \(1,\ldots,t-6\) and disjoint descending strips of length \(s-1\) from the top of \([1,R]\). If \(L_i>w\), all strip entries have zero density. Otherwise capping at \(w\) leaves every strip entry at least \(L_i\). The minimum of \(i+(s-1)L_i\) occurs at \(t-6\), giving
\[
st+5(s-1)^2-6\ge st+s.
\]
The unused ranks run from \(t-5\) through \(t+5(s-1)-1\), below \(2t\) since \(t>10s\). The five final blocks use the first three runs of five in forward, forward and reverse order, then each remaining run of five in forward order. Their sums are at least \(st+4+10(s-3)\ge st+s\), including \(s=3\). Hence
\[
B\le(t-1)D=t-1+(s-2)(t-1)/p<t-2/s.
\]
The zero padding beyond the support and the transition at \(w=2t\) are both covered.

**Large supports, lines 78–100.** Orthogonality gives zero for the normalized count of solutions. Taking absolute values after removing the zero frequency and applying Parseval gives, for the largest nonzero modulus \(F\),
\[
\alpha^s\le F^{s-2}\alpha(1-\alpha).
\]
Since \(\alpha>(p-2)/(sp)>1/(2s)\) and \((s-1)/(s-2)\le2\), this implies \(F\ge(2s)^{-2}\).

For the corresponding functional, \(w>R=p-s-1\) implies \(w\ge p-s\). The capped complementary ranks sum to at least \(w+1\). With \(s-2\) copies of \(2s\) the sum reaches \(p+s-1\), even at \(s=3\). Capping increases densities, so summing the rank inequalities bounds the original ranks as well. Solving gives
\[
b_{2s}\le \frac{p+s-2-2B}{p(s-2)}
<\frac1s+\frac{1+4/[s(s-2)]}{p}\le\frac1s+\frac3p.
\]
The first \(2s-1\) ranks contribute at most \(2s-1\) positive deviation from \(1/s\), and the rest at most \(3\). Negative deviation exceeds positive deviation by \(p/s-B<2/s\). The character sum of the constant vanishes, whence
\[
F\le(4s+5)/p<1/(4s^2),
\]
using \(4s+5<8s\). This contradicts the lower bound. The three support ranges exhaust \(w\ge t+2\).

## 3. Maximum and containment — CORRECT · PROVED

**Lines 104–106.** The proposed interval is well defined since \(0<k-\ell<p\). The two projected intervals are consecutive and their largest endpoint is \(s(t-1)+1=p-s<p\). This gives \(tq\) points. Any larger set satisfies the projection hypothesis, including when \(s=3\). With \(w=t\), even the smallest occupied density exceeds \(B-(t-1)>1/2\), so filling the support is safe. With \(w=t+1\), Cauchy–Davenport forces an equation. If constant, it is all zero, and simultaneous replacement on opposite sides gives two distinct indices. Their densities sum to at most one, leaving at most \(t-1\) from the other indices. Hence \(B\le t\).

**Lines 108–114.** The two smallest densities sum to more than \(1-1/s\). If \(b_t\le1/2\), the smallest exceeds \(1/2-1/s\). The distinct-index equation then has total density greater than
\[
1-1/s+(s-2)(1/2-1/s)=s/2-1+1/s\ge5/4>D.
\]
Thus there are \(t\) heavy indices. Two heavy positions violate the two-position bound even if their indices coincide. A light index on both sides permits a simultaneous heavy replacement. For \(\ell\ge2\), at most one heavy position forces the light index on both sides, a contradiction. For \(\ell=1\), the target must be heavy, and every input must be light. This proves the asserted uniqueness of the projected equation.

**Lines 116–122.** Of the \(t\) heavy fibres, the target misses \(kU\). Thus the deficit is at least \(|kU|-|U|\). Kneser gives
\[
|kU|-|U|\ge(k-1)(|U+K|-|K|)+|U+K|-|U|.
\]
A deficit below \(k-1\) forces the nonnegative integer \(|U+K|-|K|\) to vanish. Consequently \(U\subseteq u+K\), and \(K\)-periodicity together with \(ku\in kU\) gives \(kU=ku+K\). Completing the light fibre to its coset and the target to its complementary allowed set gives size \((t-1)q+|K|+q-|K|=tq\). The occupied support is preserved, so the unique projected equation stays impossible. For \(n\ge2\), \(q/s>k-1\) puts every required positive deficit below the projection threshold. For \(s=3\), the only deficit below one is zero.

## 4. Higher-dimensional example — CORRECT · PROVED

`paper.md`, lines 126–135. The \(k+1\) points \(0,e,\ldots,ke\) are distinct. The size is \(2+(t-1)q+q-(k+1)=tq-(k-1)\). In relative coordinates, \(kA\) meets the support only at \(t\), where it has precisely the omitted points \(kU\).

For sums of offsets from \(1\) through \(kt-1\), an interior offset can be chosen because \([1,t-1]+[0,(k-1)t]=[1,kt-1]\). Its full fibre supplies any required second coordinate. At \(kt\), the upper fibre has \(q-k-1>q/2\) elements, so two copies fill \(H\), and the remaining \(k-2\) summands can be fixed. Missing points at relative coordinate \(t\) already belong to \(kA\). At coordinate zero, a new \(u\notin kU\) reaches the old upper fibre with \(k-1\) zeros. A new \(je\), \(2\le j\le k\), reaches it with \(k-1\) copies of \(e\), since \(k<j+k-1<p\). This exhausts the complement, including \(k=2\).

## 5. Dimension one and products — CORRECT · PROVED

`paper.md`, lines 139–149 and 19. Reflection changes the equation to a sum congruent to \(\ell t-(k-\ell)a=1\). Its integer range is \([0,p-1]\), and one is impossible. The three intervals for \(2D_0\) cover \([2,2t-2]\) for \(t\ge7\). In the induction step, \([2,ht-2]\) and \([t+2,(h+1)t-2]\) overlap for \(h\ge2\). The endpoints are attained, and reflection excludes the other hole. Therefore the displayed integer sumset formula holds.

For a new offset \(x\), the required old sum is \(1-x\) on the left or \(x-t+1\) on the right, modulo \(p\). The holes \(1,t-1\) use old sum zero on the respective sides. For \(t+1\le x\le p-4\), the right choice ranges from \(2\) to \((s-1)t-2\). The last three offsets use \(4,3,2\) on the left. In particular the reflected choice at \(p-3\) would require the missing \((s-1)t-1\). The example is maximal of size \(t-1\), and any sum-free set of size \(t\) is itself maximum.

In the product, each witness uses the new point once. Fix all but one old position and solve for the last coordinate vector there, possible because its sign is a unit and the old fibre is full. This proves maximality and deficit \(q\).

## 6. Finite checks — CORRECT · COMPUTED

`paper.md`, lines 151–155. I wrote the independent checks before reading the supplied programs. I also verified all nine manifest entries and ran `run_checks.sh` on a copy. All three outputs matched byte for byte.

- **Direct examples.** I tabulated vector addition, formed both iterated sumsets with repetitions, tried every missing point, checked the prescribed addition and tested every single deletion with reinsertion. All twelve examples were sum-free and maximal. The 1,003 missing points gave zero valid extensions. The \((13,2,3,1)\) row in \((p,n,k,\ell)\) order gave \(a=8\), size \(37\), and \(132\) missing points. The supplied `examples.py`, lines 10–56, covers the stated cases and controls.
- **Projection.** I translated the marked element to zero, then enumerated ordered tuples in each translated support. Each tuple with at least two unmarked positions rules out the unique translation \(z=(\sum_{\rm right}x-\sum_{\rm left}x)/(k-\ell)\). The counts agree with `projection.py`, lines 10–35.

| \((p,k,\ell)\) | Labelled supports | Survivors |
|---|---:|---:|
| \((13,3,1)\) | 2,860 | 12 |
| \((11,3,2)\) | 495 | 0 |
| \((19,4,2)\) | 15,504 | 0 |
| \((17,5,3)\) | 2,040 | 0 |

- **Ranks.** I removed the smallest and \(s-1\) largest remaining ranks successively, then checked the last five groups for exact coverage and capped sums. All 350 cases passed for \(3\le s\le16,\ 10s\le t\le10s+24\). The consecutive control starting at \(t-1\) failed in all 25 cases for \(s=4\), since its sum is \(4t+2<4t+4\). This matches `projection.py`, lines 37–58.
- **Offsets.** I formed integer sumsets and the two sets of possible new offsets \(1-y\) and \(t+y-1\) modulo \(p\) for old sums \(y\). All 406 requested cases passed for \(3\le s\le16,\ 7\le t\le35\), including the endpoint control. My loop also passed the 29 cases \(s=17\). The supplied `offsets.py`, lines 2–20, covers exactly the advertised range.
- **Additional counterexample search.** I enumerated one-dimensional sum-free sets by increasing residues, retaining all lower sumsets and pruning as soon as disjointness failed. Zero is forbidden, and every superset of a failed set also fails, so this explores every admissible set. For all primes \(23\le p\le43\) with \(s\mid p-1,\ t\ge7\), the maximum was \(t\). The complete list of \((p,k,\ell)\) tested was \((29,3,1),(31,2,1),(37,2,1),(37,3,1),(41,3,1),(41,4,1),(41,3,2),(43,2,1),(43,5,1),(43,4,2)\).

## What failed and what I did not check

**COMPUTED.** My first independent offset check inverted the sign when solving for a new right-hand offset. I corrected it to \(x=t+y-1\pmod p\) and reran the full check. The manuscript and its program use the correct equation. The two deliberate negative controls failed as intended. I found no counterexample or missing proof step.

**OPEN.** I did not audit every proof or bibliographic reference in the source, independently reproduce the README’s literature-search history, or verify authorship and review-history statements. I did not exhaustively enumerate higher-dimensional sets or test every prime above the theorem’s threshold. The general conclusions rest on the proofs above.
