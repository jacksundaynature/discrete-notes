# Confirmation review of AMR-2026-064, version 1

**Verdict: CORRECT on every requested item. No required correction found.**

This review concerns the submitted version 1. Line references below refer to that frozen bundle. Mathematical arguments, exact computations and limitations are distinguished explicitly.

## 1. Section 4.2 — CORRECT

**Proved:** `paper.md`, lines 118–124, now supplies a sufficient finite bound. From \(3s\ge2D\) and \(s\le11\), we obtain \(D\le16\). The four displayed inequalities follow from \(w(s,q)\ge2q-s\). Their weakest uniform consequence is
\[
2n\le(16+3)11+2=211,
\]
hence \(n\le105\). Searching through \(n=130\) therefore covers the entire required range.

**Exact computation:** My separately written enumeration selected \(s\) directly from Theorem 1, independently formed the level counts and checked every Erdős–Gallai inequality. It reproduced:

- **1146 cases**;
- maximum actual order **96**;
- exactly one failure of the general residual construction:
  \[
  (\mathrm{ID},\mathrm{dense},D,n,s)=(\mathrm{ID},\mathrm{dense},3,8,4).
  \]

The corrected dense-loop boundary in `programs/check.py`, line 21, excludes the four extraneous boundary cases identified in ANS-620.

**Explicit exception:** The graph in `paper.md`, lines 126–128, is simple and 4-regular. Its closed traces on \(\{0,1,2,3\}\), in vertex order, are
\[
\{0\},\{1,2\},\{1,2,3\},\{2,3\},
\{0,1\},\{0,1,3\},\{0,1,2,3\},\{0,2,3\}.
\]
They are nonempty and distinct. Thus the exception is covered.

## 2. Section 4.3, Case I — CORRECT

**Proved:** `paper.md`, lines 132–143.

The capacity assumptions ensure that \(s-1\) can accommodate the required traces using pairs for ID, or singletons and pairs for LD. Dense-case restrictions and the LD parity exclusion introduce no additional obstruction here. Consequently, minimality of \(s\) gives the failed weight inequality used in each construction.

For ID,
\[
2(m+1)>K(s-1)
\quad\Longrightarrow\quad
0\le T-2m\le K+1.
\]
There are enough pairs to replace, and enough distinct triples.

For LD,
\[
2(m+1)-(s-1)>D(s-1)
\quad\Longrightarrow\quad
0\le Ds-(2m-s)\le D+2.
\]
The displayed lower bound on \(m-s\) supplies enough replaceable pairs. This attains \(T=Ds\), establishing \(e=0\).

The graphicality estimate for \(D\ge4\) is valid, including the additional dense-case vertex. All three \(D=3\) arguments also work: matching the degree-one vertices for sparse ID, handling the special vertex first for dense ID, and removing zeros before applying Lemma 7 for LD.

## 3. Section 4.3, Case II — CORRECT

**Proved:** `paper.md`, lines 145–151.

Failure of the Case I capacities gives the stated lower bounds on \(m\). Together with the minimum-weight inequality, these imply \(K\ge s-2\) for ID and \(D\ge s-2\) for LD; hence \(D\ge10\).

The added estimate
\[
m\le\frac34s^2+\frac12s
 \le \binom s2+\binom s3
\]
justifies the assertion that the minimum configuration uses sets of size at most three. The same upper bound is at most \(\binom s4\) for \(s\ge12\), so an all-four-set configuration exists. Its weight satisfies
\[
4m\ge2(s-1)(s-2)\ge\frac32s^2\ge T.
\]
Lemma 4 therefore attains \(T\) using permitted sizes at most four.

Every inequality in the final graphicality estimate is valid. Cases I and II exhaust this range.

## 4. Existence of \(H\) after Lemma 6 — CORRECT

**Proved:** `paper.md`, line 95.

The prescribed degrees are almost equal and sum to \(2e\). Their average lies in \([0,s-1]\), so every prescribed integer degree lies in that interval.

There exists a simple graph with \(s\) vertices and \(e\) edges because \(0\le e\le\binom s2\). Minimizing its squared-degree sum forces its degrees to differ by at most one: a degree difference of at least two permits the stated edge transfer.

Such a degree multiset is determined by \(s\) and \(e\). Relabelling realizes the prescribed degrees at the individual detectors. This completes the existence argument.

## 5. ID trace separation in Section 5 — CORRECT

**Proved:** `paper.md`, line 163.

On an odd cycle, the distance-two graph is again a cycle. Equal singleton traces require a `010` pattern there. Empty traces correspond to edges joining two zeros in that distance-two cycle. The prescribed runs eliminate `010` and allow at most one such zero–zero edge across all components.

Two-element traces cannot coincide because these odd-cycle components have distinct open neighbourhoods. Nonempty traces from different components use disjoint detector sets. The additional triangle contributes no empty trace.

The stated number of zeros is attainable, including the triangle boundary case, and yields the claimed code size. Finally, all traces are proper subsets of \(S\), ensuring domination after complementation.

## 6. Literature and attribution — CORRECT

**Foucaud:** `paper.md`, line 193 and references F1–F2, lines 211–212.

The 2009 source is correctly identified as a **master’s thesis**. Its Section 3.2 gives the subdivision characterization and discusses regular completion. The 2012 PhD thesis contains Construction 4.1, Corollary 4.2 and Theorem 4.3 at the cited locations. Corollary 4.2 explicitly includes infinitely many regular examples. [Master’s thesis](https://perso.limos.fr/ffoucaud/Publications/MastersThesis/memoire_master2_florent_foucaud_codes_identifiants_2009.pdf), [PhD thesis, pp. 65–66](https://perso.limos.fr/ffoucaud/Publications/PhDThesis/thesis_florent_foucaud_final_version.pdf).

The deduction concerning the integer-valued part of Corollary 2 is also correct. Writing \(s=2n/(d+2)\), its threshold gives \(s>d\). The admissibility assumptions supply the parity needed for a simple \(d\)-regular graph on \(s\) vertices and a \((d-2)\)-regular completion on \(sd/2\) subdivision vertices.

**Abdul Gafur–Saputro:** `paper.md`, line 194.

Their Theorem 1 states the value \(n/2\) for \((n-2)\)-regular graphs. Their Theorem 2 states \(\lceil(2n-2)/5\rceil\) for complements of cycles of order at least seven. Combining the latter construction with the manuscript’s universal lower bound gives the claimed minimum over all \((n-3)\)-regular graphs. The attribution is accurate. [Publisher’s indexed article text](https://onlinelibrary.wiley.com/doi/10.1155/2021/8147514).

**Other attributions:** `paper.md`, line 192.

Stanton’s Lemma 6.4 and Theorems 6.5–6.6 support the description, including the possible single degree-\(d-1\) vertex. BDLP’s Lemma 15 explicitly attributes the regular LD lower bound to Slater’s Theorem 2. [Stanton, Chapter 6](https://arxiv.org/pdf/1102.2643), [BDLP, Lemma 15](https://arxiv.org/pdf/2112.01910).

The source-access qualifications in line 196 are appropriate. The manuscript explicitly declines novelty claims in lines 5 and 198; known overlap is acknowledged.

**Search limitation:** This confirmation used targeted source checks, not a new exhaustive priority search. Direct HAL and Wiley opens failed; Foucaud’s author-hosted manuscripts and the publisher’s indexed article text supplied the relevant statements. Source checking occurred between clock readings **2026-12-25 00:36:49 and 00:38:37 JST**.

## 7. `codes.py` — CORRECT

**Code audit:** `programs/codes.py`, lines 5–36.

The checker independently implements Theorem 1’s formulas and the ID/LD definitions. For the supplied certificates, it checks regularity, absence of loops, edge count, code validity, predicted size, uniqueness and complete parameter coverage.

**Exact computation:** Both the supplied checker and my separate definition-based verifier accepted all **1261 certificates**, covering every claimed instance through \(n=44\). My verifier additionally checked endpoint ranges and duplicate edges explicitly.

Four altered-data controls—missing certificate, duplicate certificate, removed edge and incorrect detector count—each made `codes.py` exit with status 1.

The last-detector removal check is correctly described as a control, not a proof of minimum size.

## 8. `run_checks.sh` and rerun — CORRECT

I ran an unchanged copy inside the permitted working folder, with temporary files also confined there. It exited **0**, printed **`ALL CHECKS PASSED`**, and reproduced `output/run_checks.out` byte for byte.

| Check | Observed result |
|---|---|
| Exhaustive graph search | 38 values; zero differences |
| Saved certificates | 1261; no bad, missing or extra instances |
| Formula comparison | 5590 cases; zero differences |
| Finite proof component | 1146 cases; exactly the stated exception |
| General constructions | 1102 cases; exactly the expected construction failure |
| Small complement degrees | 586 cases; zero failures |
| Large-case constructions | 7099 cases; zero failures |
| Corollary 2 | 2550 cases; zero differences |
| Lemma 3 | 6266 cases; zero violations |

All **17 manifest entries** matched their SHA-256 hashes.

The shell’s stated acceptance rule is exact matching of expected summary lines; it does not independently enforce every child process’s exit status. This does not invalidate the observed successful run or its documented acceptance rule.

The annealing search was not rerun. Its saved certificates were checked directly. No proof-assistant verification or novelty conclusion is asserted.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-064](../papers/identifying-codes-regular-graphs/paper.md) as submitted; the SHA-256 of that `paper.md` is `a54ff6cbbc3d234d468a3ce37dddb13d3f64ba1ff5cd0f1e444636c10c45f61d`. After the report only the statements about the reviews in the status of `paper.md` and in `README.md` were changed before version 1 was published. Version 2 added a Lean proof of the lower bounds of Theorem 1 and of Corollary 2, with the passages on it, which this report does not cover. The line numbers of `paper.md` are valid in version 1, and up to line 205 in version 2. The programs written for the review are not included. The name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `12a475360d9c479f7fbbe0dd5d2ac95efbf8bffb18b60a680b2bec0725dcc531`.
