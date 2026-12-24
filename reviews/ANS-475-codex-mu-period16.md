**Verdict: Theorem K is PROVED, with the missing justification at `PERIOD16.md:64` supplied below.** The independent computations reproduce the classification:

| Classification among the 112 shifts | Count |
|---|---:|
| Failure for every sufficiently large \(m\), for each fixed repeated word and endpoint bound | 16 |
| Validity by strict dominance and Theorem D(2) | 88 |
| Validity by Proposition 9(2) | 2 |
| Six corrected words, also satisfying the conjecture | 6 |

Reversal and complementation enlarge the 16 listed failures to **32 distinct words**, occupying **8 cyclic classes**. The listed 16 words are not inequivalent under reversal and complementation: there are **11 equivalence classes under those two operations**. The wording of `PERIOD16.md:7` is correct; “16 words up to reversal and complement” should not be interpreted as 16 inequivalent representatives.

All line references below concern the frozen files.

| Location | Verdict | Finding |
|---|---|---|
| `verify16.py:80–104` | **PROVED / CORRECT** | The leaving-letter test and the finite coverage of the infinite prefix tree are sound. Independently checked using an automaton. |
| `verify16.py:105–136`; `PERIOD16.md:46–49` | **PROVED / CORRECT** | The cone inequalities cover every repetition count. Nine consecutive successful indices may use different invariant cones. |
| `PERIOD16.md:38–40`, Lemma 8 | **PROVED / CORRECT** | The prefix-tree argument and the phase alignment are valid. |
| `PERIOD16.md:42`; `verify16.py:148–150` | **PROVED / CORRECT** | The transposed check proves nonattainment of \(B_i\). Together with nonattainment of \(A_j\), this permits D(3) without determining \(J\). |
| `PERIOD16.md:55–60`, Proposition 9(2) | **PROVED / CORRECT** | The two strict bridge inequalities for both choices exclude mixed maximizing chains; symmetry then selects a single fixed repeating word. |
| `PERIOD16.md:64`, extraction of \(A_i,G_{ij}\) | **GAP, repaired below** | The stated consequence of Lemma 8 needs a compactness/nonoverlap argument. |
| `PERIOD16.md:18,64`, six corrected words | **PROVED / CORRECT** | All six have rigorously positive finite excesses. The subsequent strict comparisons pass independently. |
| `NOTE16.md:26`, applied to those six words | **WRONG as a classification** | The suggested equalities and nonattainment fail for these six. The correction in `PERIOD16.md` resolves this. |
| `PERIOD16.md:22`, one-cycle census | **PROVED / CORRECT** | All 1137 certificates passed a fresh replay through the unchanged existing checker. An independent checker also accepted a deterministic sample of 65. |

The “21 candidates corrected to 15” wording excludes the previously proved period-16 example. Including that example, the correction is **22 candidates to 16 failures**.

The failing shifts are exactly:

| Class representative | Failing left shifts |
|---|---|
| `0000010011011111` | \(8\) |
| `0000010101111101` | \(0,7,14,15\) |
| `0000101101101101` | \(0,2,4\) |
| `0001100011011011` | \(1,2,3,4,5,6,7,12\) |

All their reversals and complements fail as well.

**The leaving-letter test and infinite prefix coverage.** Write
\[
F_r=u_av_i^rcv_j^\infty,\qquad
\mathcal T=\bigcup_{r\ge0}\operatorname{Pref}(F_r).
\]
The function `on` at `verify16.py:87` tests membership in this prefix language exactly. For a tested prefix of length \(L\), sufficiently large \(r\) all give the same prefix of \(u_av_i^\infty\); the enumerated range includes such a representative. The repeated \(v_j\) suffix is also longer than necessary.

Consequently, `test` correctly checks **each letter whose extension leaves \(\mathcal T\)**. At a branching prefix, both letters may remain in the tree, and neither should be tested as an exit. The implementation handles this correctly.

Let \(H(z)=\max_d dz\). The dual certificate gives
\[
H(\widetilde A_a z)\le H(z)\qquad(z\ge0),
\]
including the exact cycle steps. Thus checking \(H\) immediately after a first forbidden extension bounds every continuation.

The two common-prefix assertions at lines 85–86 justify the finite representatives:

* If \(n_0\) is the first disagreement between \(cv_j^\infty\) and \(v_i^\infty\), then \(n_0<R_0|v_i|\) bounds how far an earlier branch can overlap a later trunk.
* For \(q|v_i|>n_0\), the common prefix of \(cv_j^\infty\) and \(v_i^qcv_j^\infty\) is already determined by that first disagreement. Hence only finitely many smaller \(q\) need the second assertion.
* The bounds by \(|c|+J_0|v_j|\) ensure that every branch has separated from competing branches before the terminal periodic part is folded.

The vector bounds are preserved exactly: if \(z_{R_0}\le\kappa y_i\), then
\[
P_i^nz_{R_0}\le\kappa y_i\qquad(n\ge0),
\]
because \(P_i y_i=y_i\). The terminal \(v_j\) tail is handled identically.

My independent checker replaces `on` and both common-prefix assertions by a subset automaton for the prefix language \(u_av_i^*cv_j^\infty\). It checks exact state recurrence at both fold points. All **44 endpoint instances**, covering the 22 candidate words, passed, including **18,121 forbidden-extension inequalities**.

**The cone proof covers all \(r\).** The argument at `verify16.py:114–135` does not assume that the saved approximate modes are accurate eigenvectors.

Put \(q=9\), let \(X\) contain the saved mode columns, let \(L\) contain their saved row functionals, and put
\[
D=\operatorname{diag}(\mu_n^q),\qquad
W=P^q-y_i\ell_i-XDL.
\]
For the exact deficit vector \(d\), one has \(\ell_i d=0\). Define
\[
c=Ld,\qquad e=d-Xc,\qquad E=LX-I.
\]
Then the following are exact identities:
\[
P^qd=XDc+Wd,
\]
\[
c'=Dc+\xi,\qquad
\xi=EDc+LWd,
\]
\[
e'=Wd-X\xi.
\]

The quantities `Hh` and `dv` bound \(Wd\) and the components of \(\xi\), respectively, relative to \(|c_1|\). The inequalities at line 132 establish preservation of:

\[
\operatorname{sgn}(c_1),\qquad
|c_n|\le\gamma_n|c_1|,\qquad
\|e\|_\infty\le\gamma|c_1|.
\]

The inequality at line 133 makes \(fd>0\) throughout that cone.

Nine consecutive successful indices suffice even when their cones differ: each cone propagates its starting vector by \(P^9\), and the nine starting indices cover every residue class modulo nine. Earlier indices are checked directly.

For independence, my verifier uses a different block-coordinate calculation. It forms \(T=P^9-y_i\ell_i\), computes the exact coordinate/error block operators directly, and uses none of the saved approximate eigenvalues. All 32 endpoint instances for the 16 failing words passed. The final cone-entry index was at most \(16\).

**Lemma 8 and the use of D(3).** If \(uv_j^\infty\) has a prefix outside \(\mathcal T\), appending sufficiently many copies of \(v_j\) exposes that exit without changing \(\alpha_j(u)\). The certificate then gives \(\alpha_j(u)<s\).

Otherwise, compactness gives
\[
uv_j^\infty=F_r
\quad\text{for some }r,
\qquad\text{or}\qquad
uv_j^\infty=u_av_i^\infty.
\]
The second possibility is excluded because the primitive cycles are not cyclic shifts of one another. In the first possibility, primitivity of \(v_j\) aligns the two terminal phases modulo \(|v_j|\); appending copies of \(v_j\) therefore proves \(\alpha_j(u)=a_r\).

For each failing word, the independent checks establish
\[
a_r<s\quad\text{for every }r\ge0,
\qquad a_r\longrightarrow s.
\]
Hence \(A_j=s\), and no finite word attains it.

The end check uses transposed letter matrices and reversed words. Under this transformation, its target endpoint functional is the original \(\beta_i\), up to the common positive normalization factor. It therefore proves that \(B_i\) is not attained.

Thus cycle \(j\) has unattained \(A_j\), and cycle \(i\) has unattained \(B_i\). Every possible member of \(J\subseteq\{i,j\}\) satisfies D(3). **Neither the dominant cycle nor equality of \(C_i,C_j\) needs to be determined.**

The resulting quantifiers are
\[
\forall v\ne\epsilon\ \forall B\
\exists m_0(v,B)\
\forall m\ge m_0(v,B):
\]
no maximizing subsequence has the form \(uv^ru'\) with \(|u|,|u'|\le B\).

**Proposition 9(2).** Apply the subsequence argument from Theorem D to any hypothetical sequence of maximizing words escaping every bounded-end single-cycle form. The selected least-variance cycle belongs to \(J\). Whichever cycle is selected, a visit to the other cycle causes one of
\[
A_iG_{ij}<A_j,\qquad G_{ji}B_i<B_j
\]
to give a fixed strict loss. A nonpower connector between two blocks of the same cycle causes the strict loss from Lemma 4a. Both contradict maximality.

It follows that, for all sufficiently large \(m\), every maximizing word belongs to one of the two bounded-end families
\[
uv_1^ru'\quad\text{or}\quad uv_2^ru'.
\]
This conclusion does not require choosing one family uniformly.

The fixed symmetry \(\phi\) preserves occurrence counts in \(w^m\) and exchanges the cycle classes. Applying it when necessary converts a maximizing word in the second family into one in the first, with only bounded phase adjustments. Thus **some** maximizing word belongs to the first family for every sufficiently large \(m\). Enlarging \(v_1\) to a fixed power gives the original endpoint bounds.

The two ordinary tie cases, `0000010011011111` and `0001001010110111`, are both fixed by reverse-complementation and satisfy the required cycle exchange.

**The missing argument for the six corrected words.** The sentence at `PERIOD16.md:64`,
> “Applied to words \(xv_i^nc'\) with \(n\to\infty\), Lemma 8 also gives…”

needs the following justification.

Fix finite \(x,h\), and suppose
\[
L:=\alpha_i(x)g_{ij}(h)>s.
\]
Then
\[
\alpha_j(xv_i^nh)\longrightarrow L>s.
\]
For all sufficiently large \(n\), the proof of Lemma 8 forces
\[
xv_i^nhv_j^\infty
=u_av_i^{r_n}cv_j^\infty,
\qquad
\alpha_j(xv_i^nh)=a_{r_n}.
\]

Necessarily \(r_n\to\infty\). Otherwise a subsequence would use one fixed \(r\), and the fixed eventually-\(v_j\)-periodic word on the right would contain arbitrarily long \(v_i\) repetitions at the fixed position \(|x|\). This would make the two primitive cycles cyclic shifts, a contradiction. Therefore \(a_{r_n}\to s\), contradicting \(L>s\).

Consequently,
\[
\alpha_i(x)g_{ij}(h)\le s
\quad\text{for every finite }x,h.
\]
Writing \(S=\alpha_i(u_a)\) and \(g=g_{ij}(c)\), the explicit chain gives \(Sg=s\). Since \(A_i\ge S>0\) and \(G_{ij}\ge g>0\), the preceding bound proves
\[
A_i=S,\qquad G_{ij}=g,\qquad A_iG_{ij}=s.
\]
The transposed argument gives the corresponding endpoint identity.

If some \(a_r>s\), convergence \(a_r\to s\) ensures that \(\max_r a_r>s\) is attained at a finite index. Lemma 8 then proves
\[
A_j=s(1+\delta),\qquad \delta>0.
\]
Similarly,
\[
B_i=G_{ij}B_j(1+\delta'),\qquad \delta'>0.
\]

The independently certified outward enclosures are:

| Corrected word | Finite witness \(r\), start/end | \(\delta\) | \(\delta'\) |
|---|---:|---:|---:|
| `1011010000101101` | \(5/5\) | \([1.829334056,1.829334057]10^{-13}\) | Same |
| `0100101011011100` | \(7/7\) | \([5.381084118,5.381084119]10^{-17}\) | \([1.645430460,1.645430461]10^{-15}\) |
| `1011011100010010` | \(9/9\) | \([4.431608732,4.431608733]10^{-19}\) | Same |
| `1100010010101101` | \(7/7\) | \([1.645430460,1.645430461]10^{-15}\) | \([5.381084118,5.381084119]10^{-17}\) |
| `0110111010001001` | \(16/16\) | \([1.365470547,1.365470548]10^{-31}\) | Same |
| `1000100101101110` | \(15/15\) | \([5.135199536,5.135199537]10^{-29}\) | Same |

These enclose the supremum excesses, rather than merely finite samples: the checker evaluates \(r=0,\ldots,29\) and bounds every later iterate by componentwise Perron-vector domination.

All six independently satisfy
\[
G_{ij}G_{ji}(1+\delta)<1,\qquad
G_{ij}G_{ji}(1+\delta')<1.
\]
Thus the strict bridge inequalities hold for both cycle choices. Moreover,
\[
\frac{C_i}{C_j}=\frac{1+\delta'}{1+\delta}.
\]
For `0100101011011100` and `1100010010101101`, the disjoint excess intervals determine the dominant cycle, respectively `0010111` and `0001011`, so D(2) applies.

The other four words have an exact cycle-exchanging symmetry: reversal for `1011010000101101`, and reverse-complementation for the remaining three. Proposition 9(2) applies. The heuristic spectral explanation at `PERIOD16.md:66` is unnecessary and is not certified here.

**Independent implementation and verification scope.** I wrote [independent.py](../papers/most-frequent-subsequences-length-16/codex/independent.py), [replay_sample.py](../papers/most-frequent-subsequences-length-16/codex/replay_sample.py), and [validation.py](../papers/most-frequent-subsequences-length-16/codex/validation.py). They import no supplied verifier. This was an independent implementation, not a blind review.

The checker reconstructs the transfer operators directly and uses outward-rounded dyadic intervals with denominator \(2^{720}\). Perron vectors are enclosed through normalized columns of powers: a normalized Perron vector is a convex combination of those normalized columns, so their coordinatewise hull encloses it. This replaces the supplied Hilbert-metric routine. Root proposals are accepted only after strict Collatz–Wielandt checks.

For rotation \(k\), with zero-based coordinates, it uses
\[
e(k)=e_{(k-1)\bmod16},\qquad
b(k)_r=
\begin{cases}
\tau,&k>0,\ r\ge k,\\
1,&\text{otherwise}.
\end{cases}
\]
The common factor \((1-\tau)^{-1}\) is omitted from all endpoint comparisons.

The completed checks were:

| Check | Result |
|---|---|
| Independent classification of all 112 two-cycle shifts | \(16+88+2+6\), as above |
| Independent endpoint analysis of all 22 candidate words | All 44 endpoint instances passed |
| Independent forbidden-extension inequalities | 18,121 passed |
| Independent one-cycle sample | 65 certificates; 3,783 contracting edges passed |
| Fresh full replay through unchanged `check_455` | 1137 certificates; 54,399 contracting edges passed |
| Direct subsequence DP versus shifted transfer coefficients | 35,280 cases passed |
| Independent damaged-input controls | Seven two-cycle controls and one one-cycle control rejected |
| Supplied damaged-input controls | All ten rejected |

The finite DP range was all seven representatives, all sixteen shifts, \(m=0,\ldots,4\), and every binary pattern of length \(0,\ldots,5\). These finite comparisons supplement the infinite certificate arguments.

The independent sample takes every 23rd certificate in sorted order, includes the final certificate, and adds the twelve weakest contraction margins and six longest cycles. The exact selected list is saved in `independent_sample.json`. Both the sample and the full replay have maximum coefficient sum
\[
\boxed{\frac{999999801401970}{10^{15}}<1.}
\]
The checker used for the full replay is byte-identical to the frozen REQ-455 checker. Complete replay and independent sampled replay are distinct verification claims.

Finally, exhaustive orbit enumeration gives **1144 primitive classes**, partitioned into the 1137 one-cycle classes and exactly the seven two-cycle classes checked here. Nonprimitive length-16 words are powers of words of lengths \(1,2,4,8\), covered by the earlier results; restricting \(z^n\) to \(n=dm\) handles \(w=z^d\). Reversal and complementation preserve occurrence counts. This completes the classification of every binary word of length 16.

Machine-readable results are in `verification_summary.json`, `independent_all.json`, and `certified_numbers.json`. No unresolved mathematical gap remains after the repair above.

The environment denied the attempted `nice` priority adjustment; the command nevertheless launched its computation. No bypass of that restriction was attempted. All reported checks completed successfully.

Final verification checkpoint: **2026-12-24 11:46:44 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`PERIOD16.md`, not included), written before the text of [AMR-2026-029](../papers/most-frequent-subsequences-length-16/paper.md). Theorem K, Lemma 8 and Proposition 9 of the note are Theorem 1, Lemma 2 and Proposition 3 of the paper; the argument that the report supplies for the six corrected words is Lemma 4. `NOTE16.md` is an earlier numerical note (not included), whose classification of these six words was wrong. Section 8 of the paper lists the differences between the note and the paper. The linked programs are included; only the paths of their input files were changed. The other files of the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `876d73b3b771c287386c2f42b0fd195b8dc307a5ce5ccb22804759ba074966b9`.
