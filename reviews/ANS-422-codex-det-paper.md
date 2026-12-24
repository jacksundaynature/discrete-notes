# Confirmation review of REQ-422

**Verdict: CORRECT.** The requested mathematical arguments check out. Theorem 2 follows from Tripodo’s deficit inequality for every \(k\ge3\), and Theorem 3 holds for both fixed row sums and exactly \(kn\) ones. ANS-417’s repairs have been applied correctly.

Two useful editorial additions are supplied below: exact replacements for the decimal endpoint checks in Section 3.3, and an explicit comparison with Hu–Zuo’s Theorem 4.

All line references refer to the frozen `PAPER.md`, SHA-256:

```text
fbee5c6af159dd40faa3fa5de51af893260d866d9d29002c9619c0de7e2c7c5b
```

## 1. Item-by-item verdicts

| Location | Verdict | Finding |
|---|---|---|
| Section 3.3, lines 122–126 | **CORRECT** | Tripodo’s deficit inequality has the stated form. Its derivation does not require \(k\le14\). |
| Lines 126–128 | **CORRECT** | Both specialized deficit identities are exact. |
| Lines 130–136 | **CORRECT** | The substitution, derivative factorization, and reduction to two endpoint values are valid. |
| Line 138, \(k\ge5\) | **CORRECT** | The stated estimates imply positivity throughout this range. |
| Line 138, \(k=3,4\) | **CORRECT — numerical values confirmed** | The values are \(0.0246144784863969\ldots\) and \(0.2114266907437671\ldots\). Exact positivity proofs appear below. |
| Line 138, \(k=2\) | **CORRECT** | The endpoint is negative, approximately \(-0.1654540725245234\). This particular deficit argument fails there. |
| Theorem 3, lines 33 and 244–248 | **CORRECT** | The padding construction proves ordinary limits along all sufficiently large integer dimensions, for both maxima. |
| Lines 244 and 277: attribution | **CORRECT** | The construction agrees with ANS-404 §5. |
| Section 1, lines 41–48 | **CORRECT** | The description fairly acknowledges the common framework, previously proved cases, and the distinct weights and uniform analytic argument. |
| Lines 42 and 45: density 16 | **CORRECT** | The qualification accurately reflects Tripodo’s scope statement. |
| Line 51: Hu–Zuo comparison | **CORRECT in substance** | Their displayed Theorem 4 can now be compared explicitly; it does not supply the projective-plane constants for \(k\ge3\). |
| Section 4.1 | **CORRECT** | The elementary logarithmic estimate and all four rational-polynomial repairs are correct. |
| Section 6, lines 252–256 | **CORRECT** | Strict concavity supplies the missing positivity without assuming a plane exists. The comparison is properly restricted to the same density. |
| Section 7, lines 271 and 274 | **CORRECT** | Equality points are excluded from strict inequalities, and the actual tested parameter lists and cutoffs are stated. |

There is no **WRONG** item or unresolved mathematical **GAP** in the requested checks.

## 2. Section 3.3: independent verification

### Deficit identities — PROVED

With the paper’s notation and \(\beta=k\gamma\), specialization of Tripodo’s deficit gives exactly

\[
\Delta(k,\bar u)=\gamma k^4(\bar u-1/k)^2
\]

and

\[
\Delta(c,1/k)
=g(k/c)-\frac{\beta}{2}(1-k/c)^2.
\]

I checked these identities symbolically from Tripodo’s definition of the deficit, rather than importing the supplied comparison program.

Tripodo’s Section 3 obtains the underlying inequality before the finite certificate and cofactor arguments. Although his surrounding notation fixes \(3\le k\le14\), these preceding spectral estimates and algebraic identities remain valid for every integer \(k\ge3\). Thus the manuscript correctly distinguishes a consequence of an intermediate inequality from a theorem explicitly stated in that source. [Tripodo, Section 3](https://hexagonmath.org/pdf/2610.00457v2).

### One-variable argument — PROVED

Put

\[
\phi(x)=(1-\beta)(x-1)-\log x
+\frac{\beta}{2}(1-x^{-2}).
\]

The identity and derivative in the manuscript are correct:

\[
\Delta(c,1/k)=\phi(c/k),\qquad
\phi'(x)=
\frac{(x-1)((1-\beta)x^2-\beta x-\beta)}{x^3}.
\]

For \(k\ge3\), the earlier estimate gives

\[
0<\beta<\frac{k}{(k-1)N}\le\frac3{14}<\frac13.
\]

The quadratic factor is negative at zero and positive at one, and has exactly one positive root \(h\in(0,1)\). Consequently, \(\phi\) increases on \((0,h)\), decreases on \((h,1)\), and increases on \((1,\infty)\). Therefore its minimum on \([1/k,\infty)\) occurs at \(1/k\) or \(1\).

The endpoint formula is also exact:

\[
\phi(1/k)=
\log k-1+\frac1k
-\beta\left(\frac{k^2-1}{2}-1+\frac1k\right).
\]

For \(k\ge5\),

\[
\begin{aligned}
\beta\left(\frac{k^2-1}{2}-1+\frac1k\right)
&<
\frac{k(k+1)}{2N}-\frac1N\\
&<
\frac{k(k+1)}{2N}
\le\frac57.
\end{aligned}
\]

The last inequality is equivalent to

\[
(3k-2)(k-5)\ge0.
\]

Also \(\log k-1+1/k\) increases for \(k>1\), and \(\log5-4/5>5/7\). Hence \(\phi(1/k)>0\).

### Small endpoints — NUMERICAL and PROVED

Independent rational enclosures give:

| \(k\) | \(\phi(1/k)\), approximately |
|---|---:|
| 2 | \(-0.1654540725245234\) |
| 3 | \(0.0246144784863969\) |
| 4 | \(0.2114266907437671\) |

For a proof requiring no numerical certificate, replace the two positive decimal checks in line 138 with the following text:

> For \(k=3\) and \(k=4\), respectively,
> \[
> \phi(1/3)=\log3+\frac{10}{49}\log(9/2)-\frac{29}{21},
> \]
> \[
> \phi(1/4)=\log4+\frac{27}{169}\log(16/3)-\frac{75}{52}.
> \]
> For \(t>1\), put \(z=(t-1)/(t+1)\). The positive-term expansion of the logarithm gives
> \[
> \log t>2\left(z+\frac{z^3}{3}+\frac{z^5}{5}\right).
> \]
> Substitution yields
> \[
> \phi(1/3)>\frac{234511}{12884080}>0,\qquad
> \phi(1/4)>
> \frac{30195749331}{154756187500}>0.
> \]

The same three-term lower estimate gives \(\log5>53/35\), establishing the remaining logarithmic comparison above.

Thus every deficit in the specialized argument is nonnegative. Moreover, the column deficit vanishes only at \(c=k\). This proves the row-sum bound and is consistent with the equality analysis in Section 3.2.

## 3. Theorem 3 and its attribution

**CORRECT — PROVED.** Fix a plane block \(B\), and write

\[
n=mN+\rho,\qquad 0\le\rho<N,\qquad m\ge1.
\]

There are enough columns to choose the required \(V\), since \(mN\ge N\ge k-1\). For

\[
A=
\begin{pmatrix}
\operatorname{diag}(B,\ldots,B)&0\\
V&I_\rho
\end{pmatrix},
\]

every row has exactly \(k\) ones. Therefore \(A\) also has exactly \(kn\) ones, and

\[
|\det A|=e^{mNC_k}=e^{(n-\rho)C_k}.
\]

Together with the respective upper bounds, this gives

\[
e^{(1-\rho/n)C_k}
\le M_R(n,k)^{1/n}
\le M_T(n,k)^{1/n}
\le e^{C_k}.
\]

Since \(\rho<N\), both limits follow.

The attribution to ANS-404 §5 is accurate: that report contains this construction and its all-dimensions limit argument. Extending the conclusion to \(M_T\) uses the same lower construction and the total-count upper theorem.

Line 250 also correctly distinguishes strict nonattainment at every finite dimension from a strictly smaller limiting rate.

## 4. Hu–Zuo, Theorem 4

**Access qualification.** Search-indexed excerpts of the publisher’s article exposed the complete statement of Theorem 4 and a proof excerpt. Direct DOI and article opens returned tool errors. I therefore verified the displayed statement and its comparison, but did not inspect the complete paper.

Let \(\alpha=2^{1/3}\), and let \(b_0>1\) satisfy \(b_0^4=b_0+1\). Their Theorem 4 states, for at most \(n+h\) ones,

\[
|\det A|\le
\begin{cases}
\alpha^h,&h<4n,\\
\alpha^{4n}b_0^{h-4n},&h\ge4n.
\end{cases}
\]

It requires no \(C_4\)-free hypothesis. [Hu–Zuo, publisher’s indexed statement](https://www.sciencedirect.com/science/article/pii/S0024379526003368).

**Comparison — PROVED.** At the budget \(kn\), its exponential base is

\[
H(k)=
\begin{cases}
\alpha^{k-1},&2\le k<5,\\
\alpha^4b_0^{k-5},&k\ge5.
\end{cases}
\]

For \(k=2\), this equals the triangle constant. For every \(k\ge3\), it is strictly larger than \(e^{C_k}\):

- For \(k=3\), \(2^{2/3}>24^{1/7}\), equivalently \(2^{14}>24^3\).
- For \(k=4\), \(H(4)=2=\sqrt4>e^{C_4}\).
- For real \(k\ge5\), \(H(5)=2^{4/3}>\sqrt5\). Also \(b_0>6/5\), so
  \[
  \frac{d}{dk}\log\frac{H(k)}{\sqrt k}
  =\log b_0-\frac1{2k}
  >\frac16-\frac1{10}>0.
  \]
  Thus \(H(k)>\sqrt k>e^{C_k}\).

The inequality \(e^{C_k}<\sqrt k\) is exactly the strict-concavity calculation in Section 6.

Suggested replacement for the Hu–Zuo portion of line 51:

> Hu and Zuo [HZ, Theorem 4] give an unrestricted edge-count determinant bound. At \(t\le kn\), its base is \(2^{(k-1)/3}\) for \(2\le k<5\), and \(2^{4/3}b_0^{k-5}\) for \(k\ge5\), where \(b_0^4=b_0+1\). This matches the triangle constant at \(k=2\) but exceeds \(e^{C_k}\) for every \(k\ge3\).

Add the corresponding reference:

> [HZ] Y. Hu and Y. Zuo, *An upper bound on the number of perfect matchings in \(C_4\)-free balanced bipartite graphs*, Linear Algebra Appl. 752 (2027), 171–184. doi:10.1016/j.laa.2026.08.017.

## 5. Introduction and the ANS-417 repairs

**Section 1 — CORRECT.** The manuscript adequately credits the shared spectral framework and explicitly identifies the already established range. Its description of the changed low-degree weights and uniform analytic argument is fair.

The density-16 qualification should remain. Tripodo’s Section 8 explicitly mentions a separate proof and companion, while excluding density 15 and an all-density theorem from the scope of that paper. The current wording appropriately leaves the companion’s precise overlap unresolved. [Tripodo, Section 8](https://hexagonmath.org/pdf/2610.00457v2#page=10).

**Section 4.1 — CORRECT.** I independently reproduced every numerator and every expansion at \(k=8+u\) in lines 202–205. The logarithmic estimate used in line 159 is valid. The attribution and threshold qualification in line 207 agree with ANS-417.

**Section 6 — CORRECT.** Direct differentiation confirms

\[
F''(m)=-\frac{q^2}{2m(m-q)^2}<0.
\]

Strict concavity gives

\[
2C_k<
\log\left(\frac{k^2+(N-1)q}{N}\right)=\log k,
\]

without assuming the existence of a plane. Hence \(F'\) decreases to a positive limit and \(F\) increases. All three comparison ranges and the same-density qualification are correct.

**Section 7 — CORRECT as a repair audit.** Lines 271 and 274 now exclude equality points and state the actual parameter lists and degree cutoffs. They no longer suggest that every \(k\le3000\) was tested. The distinction between formalized inequalities and unformalized equality, limit, and comparison arguments is explicit.

I did not rebuild Lean or rerun the earlier matrix censuses in this confirmation round. Those historical verification claims remain outside this round’s fresh checks.

## 6. Verification record and disposition

**NUMERICAL / EXACT COMPUTATION.** The independently written `verify422.py` completed successfully; its `verify422.out` records:

- All seven frozen manifest hashes matched.
- Both deficit specializations, the derivative, and the endpoint identities passed exact symbolic checks.
- All four polynomial numerators and their positive-coefficient expansions matched.
- Rational logarithm enclosures confirmed the three endpoint values.
- The proposed three-term rational lower bounds passed.
- The Ryser derivative and weighted-mean identities passed.

Literature work in this round was targeted to Tripodo’s source and scope, Hu–Zuo’s title and DOI, and the requested comparisons. It was not a fresh exhaustive priority search. No MathOverflow or Stack Exchange API access was made. No heuristic claim is needed for the verdict.

Verification finished at **2026-12-24 10:00:32 JST**, read using `TZ=Asia/Tokyo date`.

**Disposition: ACCEPT the requested mathematical arguments and the application of ANS-417’s repairs.** The exact endpoint replacement makes Section 3.3 explicitly independent of decimal computation; the Hu–Zuo replacement updates the literature comparison with the accessible theorem statement.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the last draft of [AMR-2026-022](../papers/sparse-determinants/paper.md) (`PAPER.md`, not included). The two additions it proposes are in the published text. The changes made after it are named in the status paragraph of the paper and were not reviewed. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `e9277e44497eda9f64c4027813ed8617c300ad52aada6ca27d8b651a59ce6b7a`.
