# Referee report on AMR-2026-161, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-161](../papers/suffixient-set-sensitivity/paper.md), which it calls version 1; the line numbers refer to it. Afterwards some sentences were made more precise and the proof of a count, which is due to the review, was added to Section 4; this was not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `3b35c1bb8305e33c898a3183fd1c669c0142d1d1964ff5137c14c4dabbcddcb9`.

**Verdict — CORRECT.** The cut lemma, the absolute upper bound \(20\lceil\sqrt{n+2}\rceil+2\), and the binary lower bound for every sufficiently large input length all hold. I withdraw no mathematical claim. The sign correction in line 118 is justified. I give an independent count proving \(6m-4\) for every \(m\ge3\) below.

Two wording clarifications would improve the report. In line 44, \((c,j)\) determines \(x\) and leaves up to two choices for \(y\). In line 23, the two-sided asymptotic statement applies to alphabets with at least two letters. The upper bound holds for every alphabet.

Line numbers refer to the frozen `paper.md`. All six entries in `SHA256SUMS` verified. I checked [1] against the available version 7 text and metadata. The direct web request for the versioned arXiv page failed, but the local version contained the relevant statements, proofs and example. The bibliographic details in line 132 agree with that version. [Fujimaru, Navarro, Romana and Urbina, *Smallest Suffixient Sets: Effectiveness, Resilience, and Calculation*, v7](https://arxiv.org/abs/2506.05638v7)

## 1. Definitions and inequality (1) — PROVED

**CORRECT — lines 9, 13–19, 21–23.** The signed maximum, rotation, implicit fresh terminator and right-extensions agree with [1, §§2–3, 8]. The empty context is allowed. A position covers a chain of suffixes of the prefix ending there, so it covers at most one suffix-maximal extension. Conversely, choosing an end position for each maximal extension covers all extensions by finiteness. Thus \(\chi(w)=s(E(w\$))\), including \(w=\epsilon\). A common fresh terminator can be chosen outside both edited words.

The qualifier on line 23 matters if “every alphabet” in line 9 is carried over to the lower bound. On a unary alphabet every rotation fixes its input, for example. The binary witnesses suffice over every alphabet containing two letters.

**CORRECT — lines 25–29.** For \(D\subseteq E\), each maximal element of \(D\) has a maximal extension in \(E\) under the suffix order. Two different maximal elements of \(D\) are incomparable, whereas the suffixes of any single word are totally ordered. The chosen extensions are therefore distinct. For the upper inequality, every maximal element of \(E\) is maximal in whichever of \(D,E\setminus D\) contains it. Both arguments include empty sets.

## 2. Cut lemma — PROVED

**CORRECT — lines 33–40.** Maximality here is within \(E(T)\setminus D\). Its maximal elements \(U\) form a suffix antichain. Old factors are closed under taking factors. A one-letter factor is always old, even with several cuts. Thus a non-old extension has length at least two and crosses an interior cut. With no cuts the difference is empty.

**CORRECT — line 42, choice of the two occurrences.** If \(xe\) is old and some \(xg\) is old with \(g\ne e\), the collection already witnesses \(xe\in D\), even if the two witnesses lie in different pieces. This proves uniqueness of the old continuation in the second kind. If \(xe\) is new, its competing extension need only occur in \(T\). In either case choose a crossing occurrence of the new \(xa\) and any occurrence of \(xb\). For any cut strictly inside that occurrence of \(xa\), the distance \(d\) from its start to the cut is positive, and \(i\) can be zero. The aligned position in the other occurrence is \(j\). The two different actual letters force the forward common prefix length to be exactly \(i\).

**CORRECT — lines 42–44, determination by \((c,j)\).** If the backward match exceeded \(d\), the same preceding letter \(z\) would give both \(zxa\) and \(zxb\). The former is new because it contains \(xa\). For the second kind, \(zxb\in D\) would require an old \(zxg\) with \(g\ne b\), making \(xg\) old and contradicting uniqueness. In either kind a longer member of the difference would end in \(y\). This proves that the backward match is exactly \(d\), including when one occurrence starts at zero.

Consequently \(x=T[c-d,c+i)\) is fixed. **The pair need not determine \(y\) uniquely.** On `a|ab`, \(c=1,j=2,d=1,i=0\) gives \(x=\mathtt a\) and both `aa` and `ab`. Line 44 makes the correct distinction. Multiple representations of a word cause only overcounting.

**CORRECT — line 46, short matches.** Fix both \(c\) and \(i\). First-kind words end at the same position \(c+i\). Second-kind contexts end just before it. If \(x_1\) is a suffix of \(x_2\), oldness of \(x_2e_2\) implies oldness of \(x_1e_2\), forcing \(e_2=e_1\). Thus each kind contributes at most one maximal word. There are \(K\) possible short lengths per cut. The reasoning uses the same global collection of pieces for every cut, so \(2K\) per cut holds for arbitrary \(t\).

**CORRECT — line 48, blocks and periodicity.** The final block may be shorter. Two distinct starts in a block have distance
\[
1\le q\le\lceil K/2\rceil-1<K/2.
\]
For \(K=1,2\) there is no such pair. Otherwise the overlap gives period \(q\) of \(P\), and its least period \(p\) satisfies \(p\le q\). The Fine–Wilf threshold \(K\ge p+q-\gcd(p,q)\) holds since \(p+q<K\). Minimality forces \(\gcd(p,q)=p\). This applies to every pair in the block.

All copies thus have the same phase and overlap in more than \(p\) positions. Their union agrees with one periodic sequence and extends to a common maximal \(p\)-periodic interval \([L,R)\). In particular, if \(R<N\), the next letter differs from the prescribed periodic letter for every such start. The copy at \(c\) can be treated independently with endpoint \(H\). Both periodic sequences start with \(P\), so their phases agree when indexed from their respective starts.

**CORRECT — lines 50–52, all three endpoint cases.**

| Condition | Reason for the count | Maximum |
|---|---|---:|
| \(R-j>v\) | If \(H=N\), the cut-side suffix runs out before any mismatch. Otherwise the first mismatch is at \(v\), with fixed letters \(T[H]\) and \(\pi_v\). All contexts end at \(H\) exclusively. | 2 |
| \(R-j<v\) | If \(R=N\), the other suffix runs out. Otherwise the mismatch is at \(R-j\), with letters \(T[R]\) and \(\pi_{R-j}\). Congruence of \(j\bmod p\) fixes the latter. All contexts end at \(R\) exclusively on the \(j\)-side. | 2 |
| \(R-j=v\) | Only \(j=R-v\) is possible. The two texts may continue matching beyond the periodic intervals, or one may end. The pair argument still permits at most two words. | 2 |

In each strict case the contexts form one suffix chain, and appending either of two fixed letters gives at most two chains. The equality case requires no assertion about a mismatch at the periodic endpoint.

**CORRECT — lines 35–37, 54.** At most \(6\lceil N/\beta\rceil\) long-match words and \(2K\) short-match words per cut cover \(U\). Taking the union over cuts proves the stated bound.

## 3. The four operations and the constant — PROVED

**CORRECT — lines 58–67.** For rotation, \(Y,X,\$\) all occur in \(XY\$\). For substitution and insertion the common pieces are \(X,Y\$\), and the extra piece is the isolated letter \(c\). For deletion only \(X,Y\$\) are needed. Empty pieces may be dropped. In particular, isolating the terminator in the rotation row avoids assuming that \(X\$\) occurred in the original word.

Adding \(c\) cannot change the continuation set of a nonempty context, since an extension of such a context has length at least two. Only the empty context can gain extensions. When the other pieces contain two or more letters they already contribute every such letter to \(D_0\). Otherwise the terminator is their sole letter, and both it and \(c\) can enter \(D\). This proves the \(+2\), attained for insertion into the empty word. The inclusion \(D_0\subseteq E(w\$)\) follows even when the two witnessing factors come from different pieces.

**CORRECT — lines 69–73.** With \(h=\lceil\sqrt{n+2}\rceil\), \(K=2h\) gives \(\beta=h\). Both terminated lengths are at most \(h^2\). Thus the cost per cut is at most \(4h+6h=10h\). Applying (1) to \(D\subseteq E(T)\) and \(D_0\subseteq E(w\$)\) gives \(20h+2\). In reverse, insertion and deletion exchange roles, substitution reverses, and the rotation swaps its two pieces back. The reverse target has length \(n+1\), so the original \(h\) works in both directions. No alphabet-dependent factor enters.

## 4. Lower bound and attribution — PROVED

**CORRECT — lines 77–92.** For binary words each branching context contributes both letters, and extending a context on the left preserves the suffix comparison for either fixed final letter. Hence \(s(E(V))=2|\mathcal L(V)|\). Every block has length \(4m+4\), and \(PQ\) has length \(4m+4+t\). The four input lengths differ from \(|W|\) by \(-1,0,1,0\). In the first two inputs, insert an \(a\) or replace the next \(b\) by \(a\) after \(ab^{2m}\). In the deletion input remove the extra \(a\), and in the rotation move the final \(P\) to the front.

The unpadded target and all four inputs are those of [1, Lemmas 6–7]. Its Theorem 1 states the lower bound. The report supplies a direct count sufficient for arbitrary padding and an explicit choice of input for every large length. The proof of [1, Theorem 1] invokes the quadratic-length family. Line 23 appropriately restricts the direct appeal to those example lengths. [Source, §§4.2–4.3](https://arxiv.org/pdf/2506.05638v7)

**CORRECT — lines 94–100.**

1. **Line 96.** Both complete \(h_i\) gaps follow exactly \(i\) copies of \(b\). A longer common left context must include the preceding \(a\), locking in gap \(i\). Every gap following \(i\) has length \(h_i\). The longer gap in \(Q\) witnesses the \(b\)-continuation only before this left extension.
2. **Line 97.** Only the first complete \(i\) has enough preceding \(b\)'s. For \(i>1\), extending one letter left fixes the preceding gap at \(h_i+1=h_{i-1}\), whose successors are \(i-1,i\). For \(i=1\), the extra letter requires at least \(2m+1\) preceding \(b\)'s, possible only after \(Q\), whose successor is \(1\).
3. **Line 98.** The two occurrences of the consecutive gaps \(i,h_i\) have next gaps \(i,i+1\). Their left histories disagree immediately beyond \(b^{h_i}\), even for the first block. The two follow letters therefore cannot survive any common left extension.

The last gap distinguishes the first two families, and the third has three \(a\)'s. Indices within each family are distinguishable. Padding only lengthens the already longest gap.

**CORRECT — lines 102–106.** Pure powers form one chain. For \(b^dab^j\) the delicate assertion about preceding gaps follows by listing the possibilities for a gap longer than \(j\), \(1\le j\le m-2\).

- A large block gap \(h_i\) has predecessor \(i\le h_j\).
- A small gap \(i>j\) has predecessor \(h_i\) or \(h_{i-1}\), both at most \(h_j\).
- Outside the blocks, a long initial gap has no predecessor, the deletion word's \(Q\) follows \(0\), and the rotation's final \(P\) follows \(h_{m-1}\). The gap after the long initial run leading into \(U\) is \(1\), hence at most \(j\).

Thus \(d\le h_j\), including \(d=0\). The longer branching context of item 3 still exists in all four words and ends in \(b^{h_j}A_j\). This excludes those \(j\). The remaining candidates number at most \((m-1)+1+2=m+2\), allowing \(0,2m\) for deletion. A terminal incomplete gap can supply the longer continuation but cannot supply the following \(a\).

**CORRECT — lines 108–110.** The last internal complete gap has to recur with two different successor lengths. The extra zero and \(2m\) in the deletion input occur only once each. Small gaps have a fixed successor. For each \(h_i\) the two possible successors force the smaller length for \(j\), including the rotation's final pair \(m-1,2m\). All candidates for that \(i\) end just before the same two follow positions and form a suffix chain. The total is at most \(1+(m+2)+(m-1)=2m+2\).

**CORRECT — lines 112–116.** New extensions ending in the terminator form a chain. For the others, the longer of two nested suffix contexts carries its old continuation over to the shorter, which has only one old continuation. This gives the second chain. Thus the loss in passing to terminated inputs is at most two, yielding \(6m-12-(4m+4+2)=2m-18\).

Writing \(\Delta=|V|-|W|\), take \(t=n-4m(m+1)-\Delta\). Since \(\Delta\le1\), the stated choice of \(m\) makes this nonnegative for each operation. Maximality gives \(n<4(m+1)(m+2)+1\), hence \(m=\sqrt n/2+O(1)\). The increase is at least \(\sqrt n-O(1)\) for every sufficiently large **input** length.

## 5. The sign in [1] — CORRECT

**PROVED — line 118.** In [1, pp. 11–12], Lemma 6 states \(6m+4\), its proof ends with \(6m-4\), and Example 1 gives \(20\) for \(m=4\). The plus sign recurs in the proofs of Corollaries 2 and 3. The five displayed groups in Lemma 6 count \(2+2(m-1)+2(m-1)+2(m-2)+2=6m-4\). [Source, Lemma 6 and Example 1](https://arxiv.org/pdf/2506.05638v7)

An independent exact count also settles which sign is correct. Set \(t=0\). The following are all the suffix-maximal binary branching contexts of \(W\).

| Number of \(a\)'s | Contexts | Count |
|---|---|---:|
| Zero | \(b^{2m+1}\) | \(1\) |
| One | \(A_{2m}\), \(b^iA_{h_i}\), \(b^{h_i+1}A_i\) for \(1\le i\le m-1\) | \(2m-1\) |
| At least two | \(b^{h_i}A_iA_{h_i}A_i\) for \(1\le i\le m-2\) | \(m-2\) |

For the first row, the longest run is \(2m+2\) and the next longest is \(2m\). The two follow letters of \(b^{2m+1}\) in the longest run have different preceding letters. For the second row, \(A_{2m}\) branches at \(P,Q\) and the \(P\) occurrence starts the word. Items 1 and 2 of the report work through \(i=m-1\) as well. The first \(h_{m-1}\) is complete and the first \(m-1\) still follows \(h_{m-1}+1\). These exhaust the possible complete gap lengths other than the longest, with at most one maximal context per length. For the last row use item 3 and the two-position argument of line 108. In \(W\) the last \(h_{m-1}\) is incomplete, and \(P,Q\) have unique gap lengths. This proves
\[
\mathrm{sre}(W)=2\bigl(1+(2m-1)+(m-2)\bigr)=6m-4
\quad(m\ge3).
\]
The diagnosis of a typographical error is plausible. The numerical identity itself follows by counting.

## 6. Programs and independent tests — COMPUTED

**CORRECT — lines 120–122.** I reran both frozen programs with assertions enabled. Both exited successfully and their outputs matched the frozen `.out` files byte for byte.

- **`check_upper.py`, lines 5–25, 39–84, 86–144.** The direct minimum covers all position subsets in increasing cardinality. The cut test checks coverage of the global maximal difference, groups distinct words by length or block separately for each cut, and tests \(1\le K\le N\). Larger \(K\) give only short matches. I reproduced 511 position-set comparisons, 141,377 word/cut cases, 4,175 near-periodic cases and 12,291 isolated-letter cases. The largest block had four members. The `a|ab` control is valid.
- **`check_lower.py`, lines 3–24, 29–66.** At unequal following letters, `prev[q]` gives the longest common left context. Every branching context is a suffix of one such context, so taking suffix maxima there is sufficient. Reversing and testing the next sorted word correctly detects proper suffixes. The run reproduced 448 operation cases for \(3\le m\le16\), with maximum \(|\mathcal L(V)|-2m=1\). Lines 61–63 print the unpadded comparison with \(6m-4\) for every tested \(m\). The output agrees throughout.

**Independent checks.** I wrote the factor-set and suffix-order tests before reading the supplied programs. I used seed 980, enumerated factors of the pieces separately, computed maxima by reverse lexicographic order, and reconstructed the two possible extensions for each aligned pair.

| Test | Range and result |
|---|---|
| Cut lemma | All binary words of lengths \(0\)–\(8\) with zero through three available interior cuts, then 150 random, 150 periodic and 150 perturbed-periodic samples of lengths \(12\)–\(74\), with one to six cuts. Period seeds had lengths \(1\)–\(8\). All \(1\le K\le N+1\). **24,524 word/cut cases, 224,697 word/cut/\(K\) cases, zero failures.** |
| Intermediate counts | All 56,111 counted maximal words across the cases were covered. The checks included uniqueness of the old letter, one word per short kind, congruence and common periodic endpoint for contributing starts in multi-start blocks, and the two-word bound in each endpoint case. The \(>,<,=\) branches were exercised 696, 405 and 32 times respectively, counting starts with multiplicity over thresholds. Largest block size 4. |
| Theorem | Every split of every binary word through length 8, then one sampled split per longer word, with sampled edit letters including fresh symbols. **4,547 rotations, 4,547 insertions, 4,020 deletions and 4,020 substitutions**, each checked in both directions. Piece inclusions, (1), the isolated-letter increment, the cut contribution and the final constant all passed. Largest observed \(s(D)-s(D_0)=2\), largest absolute change in \(\chi\) was 6. |
| Padded family | Independent lexicographically adjacent suffix comparisons for \(3\le m\le20\) and \(t\in\{0,1,2,7,8m+7,8m+8,11m+9\}\). All **504 operation cases** passed the factor, class-count and terminated-difference checks. At \(t=0\) all target counts were \(6m-4\). The deletion input had \(|\mathcal L(V)|=2m+1\) throughout this sample. |

These finite tests support the intermediate claims. The general bounds follow from the proofs above.

## 7. Does the upper bound follow at once from known results?

**CORRECT — lines 13, 77, 126, with a citation clarification.** I found no immediate deduction from the results checked. In [1], Lemma 5 transfers sensitivity bounds between operations, leaving the size of the rotation bound to be established. The endpoint lemmas control adding a letter at an extreme. Applying them letter by letter to move a long piece can cost linear order. Likewise, a bound on the *size* of \(\chi\) by another repetitiveness measure does not by itself control the *difference* of two \(\chi\) values. The estimate needed here is on the suffix-maximal extensions lost when the text is split into pieces. Fine–Wilf supplies the common period once the aligned starts have been identified. The two chains in each strict endpoint case supply the additional count. [Source, §§4 and 8](https://arxiv.org/pdf/2506.05638v7) · [Fine–Wilf periodicity lemma](https://isa-afp.org/browser_info/current/AFP/Combinatorics_Words/outline.pdf#page=174)

For line 126, [1] states the increase bound in its abstract. Its Lemmas 2–3 are phrased for \(\mathrm{sre}\). The absolute bound for \(\chi\) can be made explicit in a few lines. Prepending applies Lemma 3 directly to \(w\$\). For appending \(c\) to nonempty \(w\), the additions from \(E(w)\) to \(E(wc\$)\) lie on at most three chains. One ends in \(c\), one in \(\$\), and the old companion extensions newly activated by \(wc\) form the chain in the proof of Lemma 2. Indeed a companion activated by the final \(\$\) with a pre-existing continuation other than \(c\) would require a suffix context of \(wc\) with a unique old continuation. For clarity, a direct way to count is to use \(E(wc)\) first. If appending \(c\) activates an old companion \(xa\) at a suffix \(x\) of \(w\), and appending \(\$\) activates \(yb\) at a suffix \(y\) of \(wc\), these two companion chains need not coincide. The following argument avoids needing that coincidence.

For each suffix \(x\) of \(w\) with an old continuation, \(x\$\in E(w\$)\). They form a single chain. The new non-dollar extensions in \(E(wc\$)\) relative to \(E(w\$)\) that come from the append step are on the \(c\)-ending chain, because any old companion for a suffix of \(w\) was already activated by \(\$\) in \(w\$\). Those coming from the new terminal step form one companion chain by line 112. All dollar-ending extensions of \(w\$\) contribute exactly one maximal word, as do those of \(wc\$\). Hence the increase is at most two. For the decrease, \(s(E(wc))\ge s(E(w))\) and line 112 bound it by two. The empty input is immediate. I would cite [1, §4.1] and use this direct comparison if the exact constant is retained.

**Scope of the literature check — line 128.** On 2026-12-26 JST I checked the supplied v7 text, its arXiv metadata and the local `suffixient` arXiv listing, and searched the web for combinations of `suffixient`, `additive sensitivity`, `edits`, `rotation`, `upper bound`, `right-maximal` and `supermaximal extensions`. The maintenance result concerns processing successive letters, and the reversal result concerns a different transformation. I did not independently reproduce the authors’ search history on line 128. No novelty verdict is made. [Smallest Suffixient Set Maintenance in Near-Real-Time](https://dkppl.de/bin/paper/mfcs26suffixient.pdf) · [Tight bounds on the sensitivity of BWT runs under string reversal](https://aixiv.online/abs/2612.09234)
