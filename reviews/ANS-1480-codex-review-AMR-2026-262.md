# Independent referee report — Sharp reset thresholds for two codeword lengths, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-262](../papers/two-codeword-lengths/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently checked the finite cases. A further separate OpenAI Codex session identified an ambiguity about gains after a restoration. Another separate OpenAI Codex session verified the revised iteration and summation in Section 2. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `a2b50c5156e3307a6901d043c377757687b3f48e99a8d551ba04ae7ce4216e02`.

CORRECT

**PROVED — CORRECT.** Theorem 1 holds for every finite alphabet of size at least two and every pair \(1\le m<k\). Synchronization is equivalent to coprimality. For coprime lengths the maximum threshold is \(2mk-k-m\), and the stated subalphabet powers are exactly the equality cases. Theorem 2 holds over arbitrary finite alphabets. The proof covers every configuration through height four.

**COMPUTED — CORRECT.** I reproduced both rows of the 58-case table, the binary census of all 458,328 trees of exact heights 2–5, the restricted statistics, the three shortest-word examples, and the 105 single-short-leaf cases through height 15. I also tested the construction of Theorem 1 independently on 197,690 binary and 2,088 ternary instances.

**OPEN.** The report leaves the general question unresolved for synchronizing codes with three or more lengths outside the proved and computed ranges. I found no claim in the opening summary that exceeds the proofs or computations.

Line references below are to `paper.md` unless a program is named.

## 1. Source and scope

**PROVED — CORRECT, lines 9–25, 163–168, 174–178.** I read the v1 source, including the definitions in §§1–2, Theorems 1.1–1.3, Corollary 3.5, Lemma 5.1 and the question in §8. The source uses the full proper-prefix state set, permits a reset to any common state, and asks for the bound under the synchronization hypothesis. The alphabet, maximality, height and threshold conventions agree. The general estimate is \((k-1)(4k-5)\). The pure-letter criterion for \(k\ge3\) is \(2r\le k+1\), so the strict inequality in the restricted census correctly excludes that criterion. [Chadha, *Quadratic reset bounds for finite maximal prefix codes*, v1](https://arxiv.org/html/2611.05675v1) · [§8](https://arxiv.org/html/2611.05675v1#S8)

For \(m=k-1\), the short set \(A\) determines precisely the source's code \(A\cup(\Sigma^k\setminus A\Sigma)\), and
\[
B(k-1,k)=2(k-1)^2-1,\qquad
B(k-1,k)-B(m,k)=(k-1-m)(2k-1).
\]
Thus the bound and equality characterization specialize correctly. The source's Theorem 1.2 also includes a polynomial-time construction. The present construction supports that reading of “recovers” in line 25. At each of at most \(k-1\) stages one can enumerate \(A^2\) and test membership by direct comparison. In the closed case one can enumerate \(\Sigma^g\) to find a missing block, since \(|\Sigma|^g\le|\Sigma|^m\le |C|\) by fullness through depth \(m\). The output has length \(O(k^2)\). These operations take polynomial time in the explicitly listed input.

The reversal of order in line 25 is genuine. With \(A=\{aa\}\), \(k=5\), and an input beginning `baa` with sufficient continuation, the first start reads a long word and the second reads `aa`, giving boundaries 5 and 3.

## 2. Theorem 1

### Decoder and backward recurrence

**PROVED — CORRECT, lines 13, 29–37.** A missing child can be added as a leaf, and in a full finite tree every word is prefix-comparable with a leaf. This proves the maximality criterion and forces the displayed description of \(C\) at two lengths. Every transition increments depth modulo \(\gcd(m,k)\), including a return from depth \(m-1\) or \(k-1\). The root and a depth-one state therefore obstruct synchronization when the gcd exceeds one.

For any reset of length \(n\), we have \(n>0\) because \(k\ge2\). A depth-\((k-1)\) state completes on the first letter, so the common final depth \(h\) satisfies \(h<n\). A path without a completion would have depth at least \(n\). Every path therefore completed, and its last completion was at \(n-h\). Removing the common suffix of length \(h\) gives a root reset. In particular every shortest reset ends at the root.

For a word of length \(n\), put \(H(i)=1\) if its suffix starting at boundary \(i\) belongs to \(C^*\). Set \(H(n)=1\) and \(H(i)=0\) for \(i>n\). The first leaf gives
\[
H(i)=
\begin{cases}
H(i+m),&w[i:i+m]\in A,\\
H(i+k),&\text{otherwise}.
\end{cases}
\]
When fewer than \(m\) letters remain both alternatives overshoot. In the window \(i+1,\ldots,i+k\), the outgoing position \(i+k\) has residue \(i\). Thus a long step preserves the mask and a short step copies the bit \(m\) places ahead. A full window means the scanned suffix has good starts \(0,\ldots,k-1\), including the empty suffix if appropriate. Its length is at least \(k-1\), so every nonroot initial state completes within it and subsequently follows a good start. This proves sufficiency for the literal decoder.

### Interval dynamics and construction

**PROVED — CORRECT, lines 39–57.** Coprimality makes \(+m\) a single cycle. Copying the successor changes an interval only at its two ends. After a gain at \(i\) to size \(p<k\), the next possible gain is at \(i-m\) and the next possible loss at \(i+(p-1)m\) modulo \(k\). Their first backward distances are \(m\) and \(\delta_p=k-((p-1)m\bmod k)\). For \(2\le p<k\) these are distinct. The loss comes first exactly when
\[
(p-1)m<jk<pm
\]
for an integer \(j\). The multiples in question are exactly \(jk\) for \(1\le j<m\), since \(m<k\) and \((k-1)m>(m-1)k\). The residues \(pm\bmod k\) at those crossings are distinct and lie in \(1,\ldots,m-1\). For \(m=1\) this list is empty.

The first \(m-1\) backward steps cannot pass the short test. A short word then gives size two, already full if \(k=2\). At a crossing the length-\(m\) window at backward distance \(\delta_p\) is exactly \(u[x:m]v[0:x]\), with \(x=m-\delta_p\). If it is long, the gain at \(m\) succeeds. If all choices fail with the present \(v\), prepending \(v_0\) loses exactly the last point before distance \(m\). The beginning survives even for \(p=2\), and the newly exposed last point is first visited at \(\delta_p+m>m\). The short test at \(m\) therefore restores size \(p\). Prepending the donor \(u_0\) now succeeds. The two attempts cost \(2m\).

**PROVED — CORRECT, lines 59–67.** Self-splicing gives a rotation of \(A\) into itself, hence onto itself by finiteness. Its powers generate rotation by \(g=\gcd(x,m)\). Undoing the rotation of a splice replaces the first \(x\) letters of a recipient by those of a donor. Conjugating by block rotations permits replacement on every cyclic interval of \(x/g\) blocks out of \(m/g\).

If replacement is possible on \(I\) and \(J\), first replace on \(I\), then use that result as donor on \(J\) in the original recipient. This replaces exactly \(I\cap J\). For two distinct blocks, the sets of intervals containing them have the same cardinality. Equality of these sets would make a nonzero translation preserve a nonempty proper cyclic interval, whereas its unique entering edge would have to be fixed. Thus each singleton is an intersection of available intervals. Independent replacements and rotation give \(A=D^{m/g}\) with a common nonempty proper block set \(D\).

For the long insertion, an explicit choice with \(q\notin D\) of length \(g\) and any letter \(c\) is
\[
y=q\,c^{\,k-m+x-g}\,q\,c^{\,m-x-g}.
\]
The two copies begin at offsets \(0\) and \(k-m+x\). All exponents are nonnegative. The first dangerous window begins with the second copy of \(q\), and the next dangerous window contains the first copy at offset \(m-x\), divisible by \(g\). In fact the window at distance \(m\) also contains the second copy at offset \(x\), aligned because \(g\mid x\). Thus the early-stop allowance in line 65 is harmless. The gain at \(k+m\) is forced.

There are \(k-1\) increases of record size and \(m-1\) crossings. This gives \((k-1)m+(m-1)k=B(m,k)\). If \(m>1\) and \(A\) is not a subalphabet power, closure at \(x=1\) is impossible by the preceding argument. That crossing costs at most \(2m<m+k\). For \(m=1\), \(A\) itself is the required subalphabet.

### Lower bound and example

**PROVED — CORRECT, lines 69–75.** For \(A=T^m\) choose \(b\in\Sigma\setminus T\). The states \(b^j\), \(1\le j<k\), exist and cannot complete short. Their first returns occur at \(k-j\). A shortest reset ends at the root, so it has length at least \(k-1\) and all \(k\) starts must be good.

Let \(d_p\) be the first backward distance at which the window has size \(p\). Until the first gain after \(d_p\), losses remove only the last point. Extinction would prevent a full window forever. The first subsequent gain is therefore at distance \(m+tk\) from \(d_p\), for \(t\ge0\). At a crossing, a gain at distance \(m\) would join two adjacent \(T^m\) words, forcing the intervening loss at \(\delta_p\). Such a gain can only restore the old record. Any later gain, whether or not the beginning has moved, occurs strictly after this restoration and requires at least another \(m\) steps **if measured from the restoration alone**. For the record bound one must also account for the forced loss when adjacent short words recur.

More explicitly, suppose the size first exceeds \(p\) before distance \(m+k\) from the original record. Each gain before then moves the beginning back by \(m\), so successive gains in that range must occur at \(m,2m,\ldots\), with no skipped opportunity. At the first such gain the intervening loss forces the size back to at most \(p\). Whenever a gain restores size \(p\), the new beginning again carries a short word and the same crossing forces a loss before the next gain at distance \(m\). If a gain starts from size below \(p-1\), it cannot reach \(p\). Induction rules out a new record throughout this range. Equivalently, take the **last** gain to size \(p\) before the first gain to size \(p+1\). Between those two gains there can be no loss, since recovery would require another gain to \(p\). Their separation is \(m+tk\), and the crossing rules out \(t=0\). This last argument directly gives the claimed inequality from \(d_p\), including repeated restorations. It makes explicit the quantifier in line 73.

With \(d_2\ge m\), summing gives \(d_k\ge B(m,k)\). For \(m=3,k=5\) the word \(a^3b^5a^6b^5a^3\) has the following complete boundary paths.
 
```text
0 → 3 → 8 → 11 → 14 → 19 → 22
1 → 6 → 11 → 14 → 19 → 22
2 → 7 → 12 → 17 → 22
3 → 8 → 11 → 14 → 19 → 22
4 → 9 → 12 → 17 → 22
```

Its length is \(30-5-3=22\), so it is shortest.

## 3. Theorem 2

**PROVED — CORRECT, lines 77–79.** Repeating a one-letter leaf \(k-1\) times completes every nonroot path and fixes the root after each completion. Uniform lengths preserve depth differences modulo \(k\). With Theorem 1 this leaves only the length set \(\{2,3,4\}\). Each constant ray meets one leaf by fullness and prefix-freeness.

**PROVED — CORRECT, lines 81–98, pure square.** Reading \(a^3\) maps onto \(\{\varepsilon,a\}\), since all nonroot paths complete within three letters and the two cycle states alternate. In particular \(f(\varepsilon)=-1\). A depth-three state has response \(h\) as defined in line 83. If no short middle word works, then \(f(aw)=-f(w)\) for \(|w|\le11\).

If every \(ab\) is a leaf, \(f(abv)=f(v)\) gives the first rule. Otherwise fix an internal \(ab\). If \(abc\) is a leaf, \(f(bcv)=-f(v)\) through length 9. At the empty tail this excludes a leaf \(bc\). For each \(d\), comparison of \(f(bcdu)\) with \(-f(du)\) gives the rule according to the status of \(bcd\). If \(abc\) is internal, \(f(bcdu)=-f(u)\) through \(|u|=8\). A leaf \(bc\) gives the first rule directly. An internal \(bc\) excludes a leaf \(bcd\), since \(f(u)=-f(u)\) is impossible. Hence \(h(u)=-f(u)\), which at \(u=dv\) gives the first rule through length 7. The two choices differ at the empty tail, so the assignment is consistent.

A step-two letter \(d\) has \(f(d)=f(dd)=1\). If parsing a leaf \(z\) by these steps leaves a lone step-two \(d\), the same complete steps on \(zd\) leave \(dd\). The signs would coincide, contrary to \(f(z)=-1\) and \(f(zd)=1\). All these words have length at most five. Thus each leaf consumes whole steps, and their number is even because \(f(z)=f(\varepsilon)\). Removing complete leaves now proves the rule on arbitrary words, as the remaining proper prefix has length at most three. The letter \(a\) has step one because \(f(a)=1\). The two cycle states therefore always give opposite signs after the terminal \(a^3\), contradicting synchronization. The bound \(3+11+3=17\) follows.

**PROVED — CORRECT, lines 100–106 and 128–134, pure fourth power.** With no pure square, a pure cube and a pure fourth power give the required two-letter restriction. If there is no pure cube, both letters of a two-letter triple have pure fourth powers. Restriction preserves fullness. Without pair leaves the two-length construction covers starts \(0,\ldots,3\), which suffice for every state in the original decoder. With pair leaves, relabeling leaves just the two rows of the table. The finite verification follows below.

If every triple uses three distinct letters, \(xxyz\) has jumps \(0\to4\) and \(1\to4\). For `abbab` followed by \(xxyz\), the paths are \(0\to2\to6\to9\), \(2\to6\to9\), \(1\to5\to9\), \(3\to5\to9\). Here `bab` and `bba` are internal when `ba` is internal. For `abaaaa` followed by \(xxyz\), they are \(0\to2\to6\to10\), \(2\to6\to10\), \(1\to3\to7\to10\), \(3\to7\to10\). The length-four jumps use the internal prefix `aaa`. These paths allow coincidences between the letters of the pair and triple.

**PROVED — CORRECT, lines 136–146, all pure leaves cubes.** In the first test the start \(-1\) completes at 2 or 3 and meets one of the other paths. In the second test \(0\to3\) and \(-2\to1\to3\). In the third, an internal \(xyz\) forces the jump to 4 on `xyzz` while a leaf \(yzz\) takes 1 to 4. If \(yzz\) is internal, `yzzz` gives the same merger using the pure cube \(zzz\) and preceding \(y^3\). Each flanking cube sends all states onto its three-cycle and fixes the cycle pointwise. Rotation acts transitively on its three unordered pairs, so the second use of the block gives length at most 16.

If the tests all fail, adjacent marks are impossible. Immediately before a mark, the current pair is internal and the current triple must be internal by failure of test two. Away from marks and their predecessors, both consecutive pairs are internal and the triple must be a leaf by failure of test three. The jumps are therefore \(4,2\) at each disjoint pair \(j-1,j\) and 3 elsewhere. This permutes the outputs of the translation by 3 and gives an injective map. In constant left context the three starts have first images strictly positive, so none lies on another's path. Injectivity rules out any later intersection by tracing a putative meeting backwards. Equal final depths would identify the last boundary, including an initial boundary if there was no completion. Thus a reset is impossible. Taking \(m=k-1\) and \(A=\{a^{k-1}\}\) proves sharpness at each claimed height.

## 4. Finite checks and programs

**COMPUTED — CORRECT, lines 106–128 and 170–172, `blocks.py` lines 4–54.** My `finite.py` generated the internal prefixes and ran the literal decoder on each of the four suffixes of every candidate. With six or four eligible triples, respectively, the case count is \(3\cdot2^{e-2}-1\) for \(e\) eligible triples. The two pure bits have three permitted assignments, and the empty set is excluded. The first-success counts in the printed column order were as follows.

| Pair leaves | Cases | `aababaababab` | `abbbaabbbaab` | `abbaaabbaaab` | `abaaabaab` | `abaabbbbab` |
|---|---:|---:|---:|---:|---:|---:|
| `ab` | 47 | 36 | 5 | 4 | 1 | 1 |
| `ab`, `ba` | 11 | 6 | 3 | 0 | 1 | 1 |

Every case had a successful column. Both empty-triple controls rejected every column, and all 58 cases rejected \(a^{17}\). The paper's truncated slices are valid because a jump past the end accesses a zero bit.

**COMPUTED — CORRECT, lines 150–161, `trees.cpp` lines 20–94 and 111–165.** My `referee.cpp` generated trees by expanding every nonempty subset of the leaves at the previous maximum depth, carrying forward all shallower trees for the next round. Pruning the last level uniquely reverses this operation. I used strings for internal prefixes, built transitions by looking up extended strings, and searched forward from all internal states to any singleton. The results were as follows.

| Height | Exact trees | Nonsynchronizing | Maximum | Ties | Two lengths |
|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 1 | 1 | 2 | 2 |
| 3 | 21 | 1 | 7 | 2 | 16 |
| 4 | 651 | 19 | 17 | 2 | 270 |
| 5 | 457,653 | 13 | 31 | 2 | 65,804 |

I checked the maximum cases individually against the single pure short leaf criterion and the gcd, bound and equality assertions on every two-length tree. At height four, 117 trees had minimum depth two and leaf `00`. Eight failed to synchronize. For the other 109, breadth-first search from the image of `000` to a set sent to the root by `000` gave maximum shortest middle length 5.

The submitted rank recursion counts all ordered trees because rank zero is a leaf and positive ranks encode each ordered pair once. Internal heap indices are at most 31, and the child-index guards precede the bit shifts. Reverse transitions collect exactly the parents of internal targets and the leaf completions when the root belongs to the target. The empty preimage cannot grow. The root-reset argument justifies the reverse target, and the middle-word loop covers lengths 0 through 11 by removing the leading binary sentinel. The submitted forward and reverse checks agreed throughout.

**COMPUTED — CORRECT, lines 163–168, `trees.cpp` lines 138–139 and 166–171.** Applying the stated strict pure-length filter gave the following results.

| Height | Retained | Nonsynchronizing | Maximum | Ties |
|---:|---:|---:|---:|---:|
| 4 | 141 | 5 | 10 | 4 |
| 5 | 204,765 | 12 | 20 | 2 |

For each example the short leaves below specify the whole tree by completing all remaining branches at height \(k\). Independent subset search gave the stated minimum, and forward parsing gave the following paths.

At height four, the short leaves are `000,001,011,10` and the reset is `0111001110`.

```text
0 → 3 → 5 → 8 → 10
1 → 5 → 8 → 10
2 → 6 → 10
3 → 5 → 8 → 10
```

At height five, the short leaves are `0000,001,0100,0110,1000,1100` and the reset is `00101000011110010100`.

```text
0 → 3 → 7 → 10 → 15 → 20
1 → 6 → 11 → 15 → 20
2 → 7 → 10 → 15 → 20
3 → 7 → 10 → 15 → 20
4 → 8 → 13 → 16 → 20
```

**COMPUTED — CORRECT, lines 170–172, `ages.py` lines 11–76.** My independent search used a \(k\)-bit mask of suffixes in \(C^*\) and the leading run of `a` capped at \(m\). Initially only bit zero is set. On prepending a letter, shift the old bits one place toward higher indices and insert old bit \(m-1\) if the new run reaches \(m\), otherwise old bit \(k-1\). Discard overflow and the absorbing zero mask. The full mask is necessary and sufficient here by the states \(b^j\) and the root-reset argument. This gives an exact breadth-first search independent of the submitted age projection.

For \(1\le m<k\le15\), all 71 coprime pairs gave \(2mk-k-m\) and all 34 other pairs exhausted the search without success. I parsed the explicit crossing witnesses from each start, including their one-letter truncations and equal-length all-`b` controls. All 71 witnesses passed and both controls failed for every pair. In the submitted projection, \(a^i\) realizes each clean depth \(0\le i<m\), and \(b^i\) realizes each spoiled depth \(1\le i<k\). The root has a singleton fiber. The witness index \(\lfloor jk/m\rfloor\) is the zero-based index of the block crossing \(jk\) for coprime lengths, and reversal places the long gap on the correct side.

**COMPUTED — CORRECT, lines 35–67, additional construction check.** My `construct.py` tested every nonempty proper \(A\subset\Sigma^m\) for coprime \(m<k\le9\), with \(m\le4\) for binary and \(m\le2\) for ternary alphabets. I parsed forward after each gain and checked that the good offsets were exactly \(\{jm\bmod k:0\le j<p\}\) at size \(p\). The 197,690 binary and 2,088 ternary instances included 67,310 and 320 two-attempt steps, respectively, and 78 and 24 closed-splice long insertions. All final lengths obeyed the bound, and every construction attaining it had a subalphabet power.

**COMPUTED — CORRECT, release files and controls.** All nine manifest entries passed SHA-256 verification. I compiled and ran the submitted C++ program and ran both Python programs sequentially. Their printed results matched the saved outputs. The uniform-tree, reduced-budget, constant-input, triple-deletion and shortened-witness controls passed in the stated ranges.

## What failed

**PROVED — CORRECT after clarification, line 73.** The phrase “The gain would at best restore size \(p\)” can leave a reader wondering about another gain before the original distance \(m+k\). The last-visit argument above resolves that point. I recommend adding one sentence to the proof.

> Take the last visit to size \(p\) before first reaching \(p+1\). It begins with a gain, and no loss can intervene before the next gain, so the crossing excludes distance \(m\) from this visit.

I found no mathematical gap or counterexample. My first construction checker mishandled offsets beyond the end of a short suffix because slicing there returned the empty word. I corrected it to count only positions at or before the end and reran the full stated range. My initial example lookup also depended on leaf traversal order. I sorted the short leaves and reran the census, confirming all three examples.

## What I did not check

**OPEN / unverified.** I did not audit the historical search activity in line 178, the source's Lean development, or its full algorithmic cost analysis. I checked the cited definitions, question and relevant statements against the v1 HTML and local text extraction. The abstract landing page was inaccessible through the web tool. I ran the release checks individually because the wrapper creates a temporary directory in the read-only release folder. I did not independently compare a second distance for every tree against a per-tree export, as the saved files contain aggregates. I did not exhaust binary height six, arbitrary alphabets at height five, or the unrestricted problem.
