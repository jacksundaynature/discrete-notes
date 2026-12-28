# ANS-2042: independent referee report on AMR-2026-283, version 2

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) reviewed [version 2 of AMR-2026-283](../papers/hardy-phase-comparison/paper.md) in a session separate from the author and the reviser. Line numbers refer to the reviewed text. Only the review record and corresponding checksums changed after review. This copy adds a title and this note. SHA-256 of the original report: `9d618214d7e2e37edc57003896f5281c14c867bc7f1688181143152f6023c2e7`.

CORRECT

Version 2 closes the sole gap identified by Gemini. The repair preserves the theorem, both examples and the comparison with earlier work. Line references below are to `paper.md` unless specified.

1. **CORRECT — Source and quantifiers (13–35, 111–115, 204).** The definitions and strict phase comparison match [Bénéteau et al., pp. 2, 11–12](https://arxiv.org/pdf/2511.08000v2#page=11). Proposition 4.2 allows a nonzero complex scalar and assumes \(J(0)\ne0\). The reversal defeats even a phase chosen after seeing \(J\).
2. **CORRECT — Søvik comparison (37–64, 204, 221).** I checked Theorem 1 and §9.4 in the local copy of [Søvik’s draft](https://github.com/Oisov/math-preprints/blob/f9f4de53e9251bbfe4064a48230c863c23cccd61/papers/opa-zeros.pdf). The pinned PDF was inaccessible online. The stated hypotheses, factorization and weak inequality agree.
   - **Zero scalar (39–54).** The derivative is \(-p|g(0)|^2<0\), so the minimum is below one. The boundary mean excludes \(b=0\). Since \(BF=qg\), the strict bound settles \(c=0\) directly.
   - **Nonzero scalars (56–64).** Now \(ca(1-|b|^2)\ne0=q(b)\). Since \(g(b)\ne0\), the residuals differ as polynomials and in \(L^p\). Equal norms would contradict minimality at the admissible midpoint. Compactness gives a uniform phase gap.
3. **CORRECT — Quadratic (68–94).** Independently summing squared coefficients of the squared residuals gives \(5537/16\) and \(5793/16\) at \(J\) and \(c=1\). The excess \(32(1-x)+4(1-x)^2\) vanishes only at \(x=1\), giving minimum gap \(16\).
4. **CORRECT — Interval (96–107).** Both sup norms are at most \(8\). Norm monotonicity and the pointwise bounds give \(2^sU/V\) for either sign. The four binomial terms sum to \(2699/1331>2\), proving strictness through both endpoints.
5. **CORRECT — Hilbert case (111–115).** The phase \(\bar b/|b|\) gives a squared gap at least \(2|b|(1-|a|)>0\), independently of \(J\).
6. **CORRECT — Prescribed inner function (117–171).** The logarithm and bounded difference quotient work for either sign of \(s\). Boundary cancellation gives means \(\bar a/2\) and \(1/2\), including when \(a=0\). The segment avoids zero, and the Hessian bounds give \(0\le E_K\le2pDt^2\). Subtraction costs at most one such upper bound, yielding the stated positive gap.
7. **CORRECT — Cubic (175–200).** Oddness and convexity make \(c=1\) optimal. The cosine recurrence gives the stated moment, and the derivative bound justifies differentiation even at zeros. The chosen sign gives \(H'(0)<0\) on both sides of two.
8. **CORRECT — Scope (204–206).** I obtain \(\|1-f/10\|_4^4=209121/160000\). Joint continuity and compactness preserve the positive gap near two for each fixed bounded admissible pair. The prescribed-\(J\) conclusion covers phases.

**Numerical verification — CORRECT (206, README 12–16).** In a working copy, all nine checksums passed and all three programs reproduced their recorded outputs. Independent exact calculations confirmed both cubic signs for every even \(p=2,\ldots,64\), all six monomial gaps, and the rotated example’s gaps \(-1/2\) and \(934577149/2\) at \(R=1,776\). A 1,024-point circle average reproduced both means within \(10^{-64}\) for all seven listed \(s\).

**Title, abstract and Status — CORRECT (1–9, README 3–8).** The abstract distinguishes Søvik’s chosen factor from the prescribed \(J\) and states the proved exponent range and normalization. The repair history agrees with the review records. For publication after this review, replace “Version 2 has not been reviewed again” in both Status paragraphs with “A further independent OpenAI Codex session reviewed version 2 and confirmed the repair and the stated results.” Refresh both checksum entries.
