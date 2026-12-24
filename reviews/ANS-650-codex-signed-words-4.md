**ANS-650 — Review of NOTE39 and confirmation of the NOTE38 fixes**

**Verdict:** The requested NOTE38 fixes are adequate. NOTE39’s Lemmas 1–2, Theorem 3, Corollary 4, and Theorem 5 are **PROVED**. One sentence describing the computational controls needs qualification. The controls that still agree do not weaken the proved results.

References below are to the frozen NOTE39 and revised NOTE38 specified in the request. This was not a blind review: I read the supplied arguments before completing the separate derivations. My independent verification program imports none of the supplied programs.

| Requested item | Verdict |
|---|---|
| A. NOTE38 fixes | **PROVED / adequate** |
| B1. Lemma 1 and uniqueness | **PROVED** |
| B2. Lemma 2, basis change, and short trace formula | **PROVED** |
| B3. Smaller denominator and negative indices | **PROVED** |
| B4. General q-secant identity | **PROVED** |
| B5. Checks and surviving controls | Numerical results reproduced; one wording correction required |

**Part A.** The revised NOTE38 resolves the issues identified in ANS-647.

- **Theorem 5, lines 85–88:** “a term with \(d<2m\) is \(0\), that is, it is left out” supplies the necessary convention before any negative output power is evaluated.
- **Theorem 6, lines 109–113:** the explicit restriction \(d_k\ge2m_k\) for every \(k\) excludes all invalid intermediate degrees. It is precisely the restriction obtained by expanding the corrected block operators.
- **Theorem 3, lines 50–55:** the range \(0\le m\le(\ell-2\rho)/2\), together with the reconstruction conditions in line 55, correctly distinguishes the free invariant data from actual start words with positive run lengths.
- **Corollary 7, lines 115–119:** calling the denominator common, without claiming minimality, accurately states what its proof establishes.

No further correction to these requested points is needed.

**B1. Lemma 1 — PROVED** (NOTE39, lines 24–40).

The uniqueness assertion in line 28 applies to arbitrary polynomial \(Y\), not only to individual monomials. Here is a direct proof.

Suppose two pairs satisfy (1), and subtract them. Then
\[
\Delta S(s+ts^{-1})+s^{-1}\Delta W(s)=0,
\qquad
\Delta W(s)=\Delta W(s^{-1}).
\]
Consequently,
\[
s\,\Delta S(s+ts^{-1})
=
s^{-1}\Delta S(s^{-1}+ts).
\]
If \(\Delta S\ne0\) has degree \(D\), the left side has a nonzero term of degree \(D+1\) in \(s\), whereas the right side has no exponent above \(D-1\). This is impossible. Thus \(\Delta S=\Delta W=0\).

The generating functions in lines 36–40 correctly give
\[
Y(c)=\sum_{n\ge0}\frac{H_n(\eta)c^n}{(t)_n},
\qquad
S(c)=\sum_{n\ge0}\frac{h_n(\zeta)c^n}{(t)_n},
\]
and
\[
Y(c)=S(c)+s^{-1}cY(c).
\]
Coefficientwise, the last term supplies a symmetric Laurent polynomial. Uniqueness therefore identifies its polynomial part with \(\mathcal B H_n\), proving
\[
\mathcal B H_n=h_n.
\]
There is no missing existence or uniqueness assumption.

**B2. Lemma 2 and Theorem 3 — PROVED** (lines 44–65).

The polynomials \(P_n^{(k)}\) are monic, so they form a basis over
\[
R=\mathbb Z[[p,q]][u].
\]
Their definition requires only powers of the unit \(1-t\). It requires neither square roots nor inverses of \(u,p,q\).

Equation (2) gives the coefficient of \((z-\gamma_{k+1})^{n-2j}\) in \(M_kP_n^{(k)}\) as
\[
\frac{u^j\theta_k^{n-j}}{(1-t)^{2j}}
\,t^j\alpha_{n,j}
=
\theta_k^n\alpha_{n,j}
\left(\frac{u\theta_{k+1}}{(1-t)^2}\right)^j.
\]
This proves Lemma 2, including the cases \(u=0\) or one of \(p,q=0\).

The scaling in lines 63–64 is also correct. With
\[
\varepsilon_n=(1-t)^nP_n^{(k)},
\]
multiplication by \(z\) becomes
\[
\frac{1}{1-t}
\bigl(1+\theta_k+A+u\theta_kB\bigr),
\]
while \(M_k\) becomes \(T_k\). Since multiplication occurs first, the block matrix has the order
\[
C_k\longleftrightarrow
(1-t)^{-(\kappa_k-1)}
T_k(1+\theta_k+A+u\theta_kB)^{\kappa_k-1}.
\]

The infinite trace has a valid finite interpretation. Modulo \(I^N\), where \(I=(p,q)\), a centered output term of degree \(r=d-2m\) in \(M_k\) contains
\[
\theta_k^{d-m}=\theta_k^{r+m}.
\]
It vanishes when \(r\ge N\). Thus every block operator has image in the invariant finite free module of polynomials of degree below \(N\). The monic basis changes and the scaling preserve this module. The source and target bases close cyclically, so their intermediate changes cancel in the product.

On the short-form side, the leftmost \(T_{2\rho}\) likewise kills every output coordinate \(e_n\) with \(n\ge N\). Hence both traces are well defined and equal modulo every \(I^N\).

Finally, a contributing diagonal path has equally many \(A\)'s and \(B\)'s. Writing \(L=\ell-2\rho\), its \(u\)-degree satisfies
\[
2m\le L.
\]
This proves finiteness in \(u\) and justifies the exchange of the block sums with the trace. The stated short formula follows.

**B3. Corollary 4 — PROVED** (lines 67–69).

Fix a choice of scalar, raising, and lowering terms in the expanded product. A diagonal contribution with \(u\)-degree \(m\) has \(m\) lowering steps and \(m\) raising steps.

Let \(n_0\ge0\) be the smallest initial height for which this path stays nonnegative. For every \(n\ge n_0\), its contribution has the form
\[
g\prod_k\theta_k^{n+a_k}
\prod_{i=1}^{m}(1-t^{n+b_i}),
\]
with fixed integer offsets. Expanding the last product gives terms whose sums over initial height are
\[
\sum_{n\ge n_0}t^{(\rho+\lambda)n}
=
\frac{t^{(\rho+\lambda)n_0}}
     {1-t^{\rho+\lambda}},
\qquad 0\le\lambda\le m.
\]
Thus each factor \(1-t^{\rho+\lambda}\) is needed at most to the first power in this common denominator.

Negative indices cause no difficulty. One may use the lower limit \(n_0\) throughout. Equivalently, as the note explains, an inadmissible path first attempts to descend from height zero; its product then contains \(1-t^0=0\). That calculation is legitimate in the Laurent localization, without assigning a meaning to \(e_{-1}\) in the original module.

After clearing the displayed denominator, the result is an integer Laurent polynomial. It is also an integer formal power series, since \(\Gamma_m\in\mathbb Z[[p,q]]\). Therefore it is an ordinary polynomial in \(\mathbb Z[p,q]\). This proves the stronger denominator assertion.

**B4. Theorem 5 — PROVED for every \(m\ge0\)** (lines 79–89).

The continued fraction in line 80 is exactly the q-secant definition in Josuat-Vergès, Definition 1, equation (2). Theorem 1.4, equation (8), concerns this same normalization. [Josuat-Vergès, *A q-enumeration of alternating permutations*, pp. 1–3](https://arxiv.org/pdf/0907.1004#page=1)

The note’s proof correctly establishes the general identity. The series \(K(c)\) has constant term one, so division by it is valid. Its equation
\[
K(tc)=(1+tc^2)K(c)
\]
and the equation for \(Y(c)\) give
\[
(1-c\eta+c^2)Z(c)=(1+tc^2)Z(tc).
\]
Coefficient comparison yields
\[
\eta Q_n
=
Q_{n+1}+(1-t^n)^2Q_{n-1}.
\]
The \(Q_n\) are monic, and
\[
L(Q_0)=1,\qquad L(Q_n)=0\quad(n>0).
\]

Repeated multiplication by \(\eta\) therefore identifies
\[
L(\eta^{2m})
\]
with the sum over nonnegative paths from height zero back to zero in \(2m\) steps. These are precisely Dyck paths. A downward step from height \(n\) has weight \((1-t^n)^2\). Since every such path has \(m\) downward steps,
\[
(1-t)^{2m}c_m(2m)
=
(1-t)^{2m}
\sum_D\prod_{\text{down steps at height }n}[n]_t^2.
\]
Cancellation in \(\mathbb Q(t)\) proves
\[
\boxed{c_m(2m)=E_{2m}(t)}.
\]
Both sides are polynomials, so the result also covers specializations such as \(t=1\). The case \(m=0\) gives \(1=1\).

**B5. Computations and controls.**

**Numerical verification.** I reran the complete supplied `run_all.sh` suite. Both resulting logs, `trace.log` and `basis.log`, are byte-identical to the frozen logs.

The separate `verify_independent.py` additionally completed:

- Lemma 1 as 13 polynomial identities, \(0\le n\le12\).
- Lemma 2 as 52 exact rational polynomial evaluations, \(0\le n\le12\).
- Equality of the \(D_1,D_2\) definition, the weighted Dyck-path sum, and Josuat-Vergès’s Theorem 1.4 formula for \(0\le m\le8\).
- Direct integer-update enumeration of 14,848 initial words at lengths \(2,\ldots,8\), with respective bounds \(3,3,3,2,2,1,1\) on each of \(J_+,J_-\). All 6,514 coefficient comparisons passed.

The independent trace implementation sums each closed operator path over all its admissible initial heights using a geometric series; it does not use the supplied matrix-truncation code.

**One literal overstatement — FALSE as worded, easily repaired.** Line 95 says the shifted-\(B\) control makes the \(m=1\) part wrong “for all final words with \(\ell\le7\).” Some final words cannot have an \(m=1\) contribution. For example, \(w=-+-+\) has \(L=0\), so the original and modified formulas both have \(\Gamma_1=0\).

Replace that phrase by:

> “for every tested \(m=1\) comparison at lengths \(\ell\le7\).”

That is what the program and logs establish.

The controls that still agree do not contradict the theorems. At length eight, the shifted-\(B\) control passes 24 of the 252 tested \(m=1\) comparisons, 140 of 180 \(m=2\) comparisons, and all 24 \(m=3\) comparisons. These are agreements within the finite coefficient window, not identities.

Similarly, the denominator checks establish only absence of terms in the tested high-degree region. Passing after deleting a denominator factor does not, by itself, prove that the factor is unnecessary.

Nevertheless, the note’s nonminimality assertion is independently true. Its own example in lines 71–72 gives
\[
\Gamma_1=\frac{2t}{(1-t)^2(1-t^2)}
\qquad(w=--++).
\]
Corollary 4 supplies the larger common denominator
\[
(1-t)^3(1-t^2).
\]
Thus at least one factor \(1-t\) is unnecessary in this example. The finite tests are supporting evidence; this exact formula proves nonminimality.

The verification files and logs remain in the designated working folder. No Lean verification or novelty assessment was performed. The environment rejected the requested `nice` priority adjustment; the same launched command continued and completed the supplied suite. No bypass was attempted.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the revised form of NOTE38, the note of [ANS-647](ANS-647-codex-signed-words-3.md), and about a fourth working note in English, NOTE39, from which Section 10 of version 2 of [AMR-2026-067](../papers/signed-cyclic-words/paper.md) is made. The notes are not included, and the line numbers refer to them. Lemmas 1 and 2 of NOTE39 are Lemmas 10.4 and 10.5 of the paper, Theorem 3 is Theorem 10.1, Corollary 4 is Corollary 10.2, and Theorem 5 is Theorem 10.3. For the numbers of NOTE38 see the note in ANS-647. The sentence on the control that the report corrects is now in Section 12 of the paper, in the corrected form. The programs `trace.py` and `basis.py` correspond to `check_trace.py` and `check_basis.py`. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `e2dd6a86a9b54271d24c9904a2cb925ebf33669078df25bb9a7dce9e17586b71`.
