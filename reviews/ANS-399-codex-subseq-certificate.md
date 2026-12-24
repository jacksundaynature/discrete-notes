**Verdict: CORRECT, with repairable gaps in the proof sketch.** I independently certify
\[
\boxed{\mu_2\le 1.53203}.
\]
This improvement uses the period-16 candidate `0001001110011101` already mentioned in the scout report. For the requested period-15 word, I independently certify
\[
\boxed{\lambda(000100100111011)\le 1.5322867<1.5324}.
\]

Here \(\lambda(w)=\lim_{N\to\infty}\max_v\operatorname{occ}(w^N,v)^{1/(N|w|)}\). All reported upper bounds have certificates generated using rational arithmetic and checked by a separate integer-arithmetic program. I did not read the author’s programs.

The mathematical results below are **PROVED**. Certificate verification is **COMPUTED, using exact arithmetic**. The broader word search is **HEURISTIC**. The requested DataCite/Zenodo investigation was blocked; the literature conclusion is therefore qualified.

**Referee findings.** Line references are to the supplied frozen `SCOUT.md`. Quoted phrases below translate the Japanese original.

| Lines | Verdict | Finding |
|---|---|---|
| 64–67 | **CORRECT** | The matrices and normalized growth-rate formula are correct. A complete proof follows. |
| 70 | **GAP, repaired** | “Appending \(a\) is exactly \(A_a(x)\)” needs an initial vector and a precise endpoint generating function. |
| 71 | **GAP, repaired** | “For \(x<x^*\), the products are bounded” needs a strict-contraction argument. JSR at most \(1\) alone does not imply bounded products. |
| 72 | **GAP, repaired** | Bounded action on the initial vector must be extended to every column. The explicit strictly positive vector below supplies this step. |
| 73 | **CORRECT** | The periodic-infimum assertion follows from an elementary block argument given below. |
| 75 | **CORRECT** | The certificate implication holds, including vectors with zero coordinates, provided the stated strictly positive vertex exists. |
| 84, 87 | **CORRECT** | The bound \(1.5324\) is independently certified, and improved to \(1.5322867\) for that word. I did not verify the author’s particular 75-vertex certificate. |
| 85 | **CORRECT as a lower estimate** | The displayed period-16 estimate is consistent with an independently checked lower witness. I obtain an upper certificate at \(1.53203\). |
| 59–62 | **GAP in independent prior-art coverage** | The accessible sources yielded no improvement on Fang’s exact bound, but DataCite/Zenodo could not be inspected successfully. |

No mathematical counterexample to the principal claim was found.

**1. Complete transfer and certificate lemma — PROVED.**

Let \(\Sigma\) be a finite alphabet, let \(w=w_1\cdots w_p\in\Sigma^p\), with \(p\ge1\), and put \(W=w^\infty\). Define
\[
F(u)=\max_v\operatorname{occ}(u,v),\qquad
H(n)=F(W_1\cdots W_n).
\]
Include the empty subsequence, whose occurrence count is \(1\).

For \(0<x<1\), define
\[
d(r,s)=\text{the unique member of }\{1,\ldots,p\}
                    \text{ congruent to }r-s\pmod p
\]
and
\[
A_a(x)_{r,s}
=\mathbf1_{\{w_r=a\}}\frac{x^{d(r,s)}}{1-x^p}.
\]
Let
\[
\rho(x)=\lim_{m\to\infty}
\max_{a_1,\ldots,a_m\in\Sigma}
\|A_{a_m}(x)\cdots A_{a_1}(x)\|_\infty^{1/m}.
\]
This limit exists by submultiplicativity. Set
\[
x^*(w)=\sup\{x\in(0,1):\rho(x)\le1\}.
\]

Then
\[
\boxed{\lambda(w)=\lim_{N\to\infty}F(w^N)^{1/(pN)}
                   =\frac1{x^*(w)}},
\qquad
\boxed{\mu_k=\inf_{w\in[k]^+}\lambda(w)}.
\]

Furthermore, suppose a finite set \(V\subset\mathbb R_{\ge0}^p\) contains a strictly positive vector, and, for every \(v\in V\) and \(a\in\Sigma\),
\[
A_a(x)v\le\sum_{u\in V}\alpha_u u,
\qquad
\alpha_u\ge0,\quad \sum_u\alpha_u\le1.
\tag{1}
\]
Then
\[
\lambda(w)\le 1/x,\qquad \mu_k\le1/x.
\tag{2}
\]
The subconvex formulation (1) is the author’s convex formulation after adjoining the zero vector.

*Existence of the limits.*

For any words \(u,t\),
\[
F(ut)\ge F(u)F(t):
\]
concatenate a maximizing subsequence in each block and concatenate their position sets. Consequently \(F(w^{N+M})\ge F(w^N)F(w^M)\). Fekete’s lemma, together with \(F(w^N)\le2^{pN}\), proves existence of \(\lambda(w)\).

Monotonicity gives, for \(pN\le n<p(N+1)\),
\[
F(w^N)\le H(n)\le F(w^{N+1}),
\]
so \(H(n)^{1/n}\to\lambda(w)\). This also handles incomplete final periods.

Likewise,
\[
M_k(n+m)\ge M_k(n)M_k(m),
\]
by splitting any length-\((n+m)\) word at position \(n\). Thus \(\mu_k\) exists by Fekete’s lemma.

Finally, some letter occurs \(c\ge1\) times in \(w\), and
\[
F(w^N)\ge\max_j\binom{cN}{j}\ge\frac{2^{cN}}{cN+1}.
\]
Hence \(\lambda(w)>1\).

*The transfer identity, including the initial boundary.*

Let \(e_p\) represent a virtual endpoint at position \(0\), whose residue is \(p\). For a nonempty target \(v=a_1\cdots a_m\), define
\[
f_v(x)=A_{a_m}(x)\cdots A_{a_1}(x)e_p.
\]
Its \(r\)-th coordinate is exactly
\[
f_v(x)_r=
\sum_{\substack{1\le j_1<\cdots<j_m\\
W_{j_i}=a_i,\ j_m\equiv r\pmod p}}
x^{j_m}.
\tag{3}
\]

Indeed, from an endpoint of residue \(s\), the possible positive gaps to residue \(r\) are
\[
d(r,s),\ d(r,s)+p,\ d(r,s)+2p,\ldots.
\]
Their generating function is \(x^{d(r,s)}/(1-x^p)\), and the new letter must equal \(w_r\). Multiplication therefore appends one letter exactly. Starting from \(e_p\) gives first positions \(r,r+p,\ldots\), with \(r=p\) interpreted as \(p,2p,\ldots\).

Writing \(g_v(j)\) for the number of occurrences ending exactly at \(j\), (3) yields
\[
G_v(x):=\mathbf1^\mathsf T f_v(x)=\sum_{j\ge1}g_v(j)x^j,
\qquad
\operatorname{occ}(W_1\cdots W_n,v)=\sum_{j\le n}g_v(j).
\tag{4}
\]
Thus any uniform bound \(G_v(x)\le C_x\) implies
\[
H(n)\le \max(1,C_x)x^{-n}.
\tag{5}
\]

*Uniform endpoint bounds control all columns.*

If \(x<1/\lambda(w)\), convergence of \(H(n)^{1/n}\) implies
\[
C_x:=\sum_{j\ge1}H(j)x^j<\infty.
\]
Since \(g_v(j)\le H(j)\), equation (4) gives \(G_v(x)\le C_x\), uniformly in nonempty \(v\).

Now define
\[
h(x)=\sum_{a\in\Sigma}A_a(x)e_p.
\]
Explicitly,
\[
h(x)_r=\frac{x^r}{1-x^p}>0,\qquad 1\le r\le p.
\tag{6}
\]
For every matrix product \(P\),
\[
Ph(x)=\sum_{a\in\Sigma}PA_a(x)e_p.
\]
Each summand represents a nonempty target, so every coordinate of \(Ph(x)\) is at most \(|\Sigma|C_x\). Nonnegativity and (6) therefore give
\[
\|P\|_\infty\le
\frac{|\Sigma|C_x}{\min_r h(x)_r}.
\tag{7}
\]
In particular, \(\rho(x)\le1\).

This argument covers zero rows, absent letters, and individual columns without assuming positivity of any individual matrix. Positivity comes from the sum (6).

*The reverse implication and exact threshold.*

If \(\rho(x)<1\), all matrix products are uniformly bounded. Equations (4)–(5) then imply \(\lambda(w)\le1/x\).

For \(0<y<x<1\), entrywise,
\[
A_a(y)\le\frac yx A_a(x).
\tag{8}
\]
This follows because every gap is at least \(1\). Hence
\[
\rho(y)\le\frac yx\rho(x).
\tag{9}
\]
If \(\rho(x)\le1\), then \(\rho(y)<1\) for every \(y<x\). Therefore
\[
\lambda(w)\le1/y,
\]
and letting \(y\uparrow x\) gives \(\lambda(w)\le1/x\).

We have proved both
\[
x<1/\lambda(w)\Longrightarrow\rho(x)\le1,
\qquad
\rho(x)\le1\Longrightarrow x\le1/\lambda(w).
\]
Their suprema establish \(x^*(w)=1/\lambda(w)\).

This proof makes no boundedness assertion at \(x=x^*\). In general, a matrix such as
\(\begin{pmatrix}1&1\\0&1\end{pmatrix}\) has spectral radius \(1\) and unbounded powers. The strict comparison (8) supplies the missing justification in line 71.

*The infimum over periodic words.*

Since \(M_k(pN)\le F(w^N)\), every periodic rate satisfies \(\mu_k\le\lambda(w)\).

Conversely, choose a length-\(p\) word \(w\) with \(F(w)=M_k(p)\). For any target \(v\), partition an occurrence in \(w^N\) according to how many selected positions lie in each block. Each block contributes a length in \(\{0,\ldots,p\}\), so there are at most \((p+1)^N\) possibilities. For each possibility, the number of occurrences is at most \(F(w)^N\). Thus
\[
F(w^N)\le(p+1)^N M_k(p)^N,
\]
and
\[
\lambda(w)\le\bigl((p+1)M_k(p)\bigr)^{1/p}.
\]
Letting \(p\to\infty\) proves the asserted infimum identity.

*The finite certificate.*

Define the compact downward convex set
\[
K=\left\{z\ge0:
z\le\sum_{v\in V}\alpha_vv,\quad
\alpha_v\ge0,\quad\sum_v\alpha_v\le1\right\}.
\]
Condition (1) and nonnegativity imply \(A_aK\subseteq K\).

A strictly positive vertex dominates a positive multiple of every coordinate vector. Consequently all matrix products are uniformly bounded on coordinate vectors, and hence in matrix norm. Equations (4)–(5) prove (2). This proves the upper-bound direction directly, including a certificate at a boundary point if one exists.

**2. Independent certificates — COMPUTED with exact arithmetic.**

The selected results are:

| Period word \(w\) | Certified lower bound for \(\lambda(w)\) | Certified upper bound | Stored vertices | Scalar upper-certificate inequalities |
|---|---:|---:|---:|---:|
| `0011` | 1.5537738 | 1.553774 | 7 | 56 |
| `0001100111` | 1.5504863 | 1.5504866 | 26 | 520 |
| `000100100111011` | 1.5322865 | **1.5322867** | 283 | 8,490 |
| `0001001110011101` | 1.5316949 | **1.53203** | 265 | 8,480 |

Every displayed decimal endpoint is an exact rational number. The lower endpoints bound the corresponding periodic rate; the upper endpoints also bound \(\mu_2\).

The stored-vertex counts exclude one implicit zero vertex. Its invariance inequalities are trivial.

The `0011` interval contains
\[
\sqrt{1+\sqrt2}=1.553773974\ldots,
\]
agreeing with Fang’s theorem. The second interval independently confirms the approximately \(1.5504865\) value proposed for `0001100111`. [Fang’s paper](https://arxiv.org/html/2406.02971v3)

The exact generator, `exact_generator.py`, starts with a positive integer vector. For each matrix image it uses a rational simplex calculation to find a dominating subconvex combination. When this fails, it adds an integer vector rounded upward from that image. Neither floating-point arithmetic nor numerical proposal files are used by this generator. It uses `gmpy2` rational numbers when available, with `fractions.Fraction` as a fallback.

The separate `checker.py` imports no generator code and trusts no supplied matrices. For \(x=a/b\), it reconstructs
\[
D=b^p-a^p,\qquad
N_{c,r,s}=\mathbf1_{\{w_r=c\}}a^{d(r,s)}b^{p-d(r,s)}.
\]
For supplied integer weights \(t_j\) with common denominator \(Q\), it checks
\[
t_j\ge0,\qquad \sum_jt_j\le Q,
\]
and, for every coordinate,
\[
D\sum_jt_jV_j[r]\ \ge\
Q\sum_sN_{c,r,s}V_i[s].
\tag{10}
\]
These comparisons use integers only. It also checks dimensions, nonnegative vertices, and existence of a strictly positive vertex.

Lower certificates use a target cycle \(t\) and a nonzero nonnegative integer vector \(z\), and verify
\[
A_t(1/L)z\ge z.
\]
Iteration implies JSR at least \(1\), which, by the strict threshold comparison above, proves \(\lambda(w)\ge L\). The target cycles used were respectively
`01`, `1001`, `000111001011`, and `00101100101101`.

**Broken controls and independent definition check.**

- Erasing the first image witness from the period-16 certificate produced:
  ```text
  FAIL inequality vertex=0 letter=0 row=0: negative integer slack
  ```
- A unary certificate for \(w=0,x=1/2\) passed. Changing \(x\) to \(2/3\), where the matrix expands by \(2\), caused rejection.
- An all-zero vertex set was rejected for missing positivity.
- Literal enumeration of position subsets agreed with an independently implemented truncated gap-series transfer calculation in **9,000 endpoint-coefficient comparisons**: every binary period of length \(1\)–\(4\), input length \(10\), and target lengths \(1\)–\(4\).

The final verification replay passed all four upper certificates, all four lower certificates, the definition checks, and the rejection controls.

**Saved artifacts and reproduction.**

All files below are in the designated working folder.

| File | Purpose |
|---|---|
| `exact_generator.py` | Rational-only certificate generator |
| `checker.py` | Independent integer-arithmetic upper checker |
| `exact_0011_tight.json` | Upper certificate at 1.553774 |
| `exact_0001100111_tight.json` | Upper certificate at 1.5504866 |
| `exact_period15_best.json` | Requested word’s upper certificate at 1.5322867 |
| `exact_period16_153203.json` | Best upper certificate, at 1.53203 |
| `check_lower.py`, `lower_*.json` | Exact periodic-rate lower checks |
| `broken_control.json` | Deliberately invalid period-16 certificate |
| `definition_check.py`, `test_checker.py` | Definition comparison and checker controls |
| `verify_all.py`, `verification.log` | Complete verification replay and output |
| `manifest.json` | Artifact sizes and SHA-256 hashes |

Run from that folder:
```sh
python3 verify_all.py
```

To regenerate the best certificate independently:
```sh
python3 exact_generator.py 0001001110011101 1.53203 regenerated16.json
python3 checker.py regenerated16.json
```

The SHA-256 of `exact_period16_153203.json` is:
```text
037f79d8882b9a9ce2b036aeadbada6ee5e68c5f0bf8d0e16d32e76204875ba5
```

**3. Further periodic-word search — HEURISTIC, followed by exact certification.**

A bounded stochastic search evaluated 28,430 distinct words, including periods up to \(20\). Its 15 shortlisted candidates did not produce certificates at \(1.5322\) within the imposed vertex cap. A separate bounded neighborhood search attempted 171 candidates derived from the period-15 and period-16 words; none closed at \(1.532\) within its limits.

The beam-search stage emitted NumPy matrix-multiplication warnings. Its scores served only to propose candidates; all bounds reported here come from the independent exact checks.

The successful improvement uses the author’s existing period-16 candidate. I claim its independent certification, not discovery of that word. Refinement certified \(1.53203\). Attempts at \(1.532028\), \(1.532027\), and \(1.532026\) reached their vertex limits without closure. These failures establish neither lower bounds nor optimality.

Scripts and outputs are retained as `search.py`, `search_candidates.json`, `search.log`, `neighborhood.py`, `neighborhood.log`, and the refinement scripts and logs.

**4. Prior art — qualified result and blocked coverage.**

Searches were performed on **2026-12-24 JST**; the final recorded verification time was **09:26:49 JST**.

The comparison baseline is Fang’s exact bound \(\sqrt{1+\sqrt2}\), rather than its rounded decimal \(1.5538\).

- **arXiv and publication sources:** I inspected Fang’s paper and Bukh–Saatashvili’s paper. Fang presents the \(0001100111\) improvement conditionally on an unproved structural assertion. Bukh–Saatashvili explicitly state in their computation discussion that their numerical bounds do not improve Fang’s bounds. [Fang, §5](https://arxiv.org/html/2406.02971v3#S5), [Bukh–Saatashvili, §2](https://arxiv.org/html/2509.22619v1#S2)
- **Web searches:** Queries included `"subword entropy" upper bound`, `"most frequent subsequences" upper bound 2026`, `"most frequent subsequences" "joint spectral"`, and numerical searches involving `1.5505`, `1.5538`, and `1.5324`. No inspected result supplied an improved universal upper bound.
- **GitHub:** I searched `2406.02971`, `2509.22619`, `"subword entropy"`, `"most frequent subsequences"`, the period-15 word, and `"1.5324" "subsequence"`. Repository-specific issue/PR searches covered `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`. I also read Fang’s repository README. The relevant additional result found was Romman’s disproof of the most-frequent-subsequence **length** conjecture. Kapre’s related work also concerns maximizing-subsequence length. These do not provide the requested frequency upper-bound improvement. [Fang’s repository](https://github.com/fwjmath/maxocc-subword), [Romman’s result](https://github.com/aliromman/math/pull/42), [Kapre’s account](https://sarveshkapre.com/blogs/fang-subsequences/)
- **DataCite/Zenodo — BLOCKED:** I attempted DataCite searches for `"subword entropy"`, `"most frequent subsequences"`, `Fang AND subsequence`, and `"maximal number of subword"`, plus direct retrieval of the three Zenodo records named in the scout report. The web tool could not access the endpoints; direct requests failed with DNS-resolution errors. No successful DataCite metadata search or Zenodo full-text inspection was completed.

**Prior-art finding:** No improvement on Fang’s exact upper bound was found in the sources successfully inspected. The blocked DataCite/Zenodo portion prevents a complete priority clearance or an exhaustive claim that no such published bound exists.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`SCOUT.md`, not included), written before the text of [AMR-2026-021](../papers/most-frequent-subsequences/paper.md). Its repairs of the proof of Theorem 1 are in Section 2 of the paper. Its certificates `exact_period15_best.json` and `exact_period16_153203.json` are included, unchanged, as [`up_p15_codex.json`](../papers/most-frequent-subsequences/certs/up_p15_codex.json) and [`up_p16_codex.json`](../papers/most-frequent-subsequences/certs/up_p16_codex.json). The other files that the report names are not included. The report above is unchanged. SHA-256 of the original report: `c3968bec292cc31edc61f2b0298acb767b1adb570cbe7c3647687ecac30bbbbd`.
