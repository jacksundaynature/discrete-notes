**Verdict: CORRECT in all requested items.** No unresolved GAP or WRONG was found. References below are to `paper.md`.

| Item | Location | Verdict |
|---|---|---|
| Lemma 2, including its strengthened conclusion | Lines 60–63 | **CORRECT — proved** |
| Lemma 4 and its attribution | Lines 115–125 | **CORRECT — proved** |
| Finite verification of (F2) | Lines 69–70 | **CORRECT** |
| Exact identities and cone argument for (F3) | Lines 72–90 | **CORRECT** |
| Word counts and equivalence statements | Lines 23–34 | **CORRECT — exact finite enumeration** |
| Section 8’s account of changes | Lines 170–182 | **CORRECT** |

**Lemma 2.** Appending copies of \(v_j\) preserves \(\alpha_j(u)\). A first exit from \(\mathcal T\) therefore gives the strict bound through (F2) and (F1). Otherwise, the infinite word belongs to the closure of \(\{F_r:r\ge0\}\), whose only additional possible limit is \(u_av_i^\infty\). Distinct primitive cycle classes exclude that limit. Primitivity of \(v_j\) then aligns the terminal phases and gives \(\alpha_j(u)=a_r\). The newly stated equality \(uv_j^\infty=F_r\) is justified.

**Lemma 4.** The previously missing argument is now present. If
\[
L=\alpha_i(x)g_{ij}(h)>s,
\]
Lemma 2 forces \(xv_i^nhv_j^\infty=F_{r_n}\) for sufficiently large \(n\). A bounded subsequence of \(r_n\) would force one fixed eventually-\(v_j\)-periodic word to contain arbitrarily long \(v_i\)-repetitions at a fixed position, contradicting the distinct primitive cycle classes. Hence \(r_n\to\infty\), so \(a_{r_n}\to s\), contradicting convergence to \(L>s\).

Taking independent suprema over \(x,h\), together with the positive explicit product \(\alpha_i(u_a)g_{ij}(c)=s\), gives the asserted individual equalities. If some \(a_r>s\), convergence to \(s\) ensures that the maximum is attained at a finite index. The attribution accurately reflects ANS-475.

**Section 3.** The explanation of (F2) correctly separates the vector bounds from the prefix-language checks. Perron-vector domination propagates the vector bounds indefinitely. The common-prefix conditions justify folding the prefix tree at \(R_0=J_0=5\); when \(q|v_i|>n_0\), the first disagreement is already fixed, leaving finitely many smaller \(q\).

For (F3), direct algebra gives exactly
\[
P^9d=XD\gamma+Wd,\qquad
\gamma'=D\gamma+ED\gamma+LWd,
\]
and
\[
e'=Wd-X(ED\gamma+LWd).
\]
No accuracy assumption on the saved approximate modes is required. Nine consecutive successful indices cover all residues modulo nine, even when their invariant cones differ.

**Section 1 counts.** Independent enumeration from the displayed table confirms:

| Quantity | Count |
|---|---:|
| Distinct listed words | 16 |
| Closure under reversal and complementation | 32 |
| Cyclic classes represented by that closure | 8 |
| Classes allowing shifts, reversal and complementation | 4 |
| Classes allowing only reversal and complementation | 11 |

Among the listed words, six equivalence classes contain one listed word and five contain two. Thus the statement that the 16 words are not pairwise inequivalent is correct. Each of the eight cyclic classes has 16 words, giving 128 words altogether and 96 outside the failing set.

**Section 8.** The listed mathematical changes agree with the reviewed note and ANS-475. File comparison also confirms that the three two-cycle programs and two certificates are byte-identical to those submitted with the note; both one-cycle certificate files match those submitted earlier. Changes to the copied Codex programs concern input paths only. The one-cycle replay changes concern paths, comments and messages.

**Fresh verification.** I ran the `twocycle/verify16.py` command appearing in `run_all.sh`. It exited successfully and its complete output matched `logs/verify16.log` byte-for-byte. It checked 44 endpoint instances and 18,121 exit inequalities, reproduced exactly the 16 listed failures and six excess cases, and completed all 32 failing-endpoint cone checks by \(r=15\). All 24 manifest hashes also matched.

This was the requested spot-run and editorial confirmation; I did not rerun the full suite or conduct a new literature search.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-029](../papers/most-frequent-subsequences-length-16/paper.md) before its last changes; its line numbers refer to that version. After the report only the statements about the review status in the paper and its README, and the list of hashes, were changed. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `ee45fd481cee5fc47a8d94f8ef141e055778082aba59750feda6e814a4c7f842`.
