# ANS-2044: independent referee report on AMR-2026-293, version 2

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) reviewed [version 2 of AMR-2026-293](../papers/multiplayer-war/paper.md) in a session separate from the author and the reviser. Line numbers refer to the reviewed text. Only the review record and corresponding checksums changed after review. This copy adds a title and this note. SHA-256 of the original report: `50ea176f063fed51fec2bf4aabdd2af2e35d55f146abfd560810a896a3322a75`.

CORRECT

Version 2 repairs both defects identified by Gemini. The general comparison, the sharp orders in \(m\), and the four-player drift theorem all hold. One sentence in the review history needs updating before publication.

1. **CORRECT — Gemini 1, §2, lines 42–62.** Expanding the mean successor product gives \(P\Pr(\sum B_i\le1)\), hence \(q=K/P>0\). The increment covariance \(-1\) gives \(D(x_1x_2)=1\). Stopping the nonnegative product at \(T\wedge n\) proves \(E\le ab\), which justifies passage to the limit in the bounded-state stopping identity. For three players \(K=\sum x_i-2\) is conserved and \(c_3=1\), giving \(E=F=f^*\).

2. **CORRECT — Gemini 2, §3, lines 66–86.** The terminal second moments and Cauchy–Schwarz give \(a^2\le(a^2+u)uS\), including simultaneous eliminations. If \(u<a/(2R)\), the two terms total less than \(3a^2/4\). Combining \(E\ge a/(2dR)\) and \(E\ge a\) with \(q\ge R/[a(1+R)]\) gives the stated minimum at \(R=1/(2d)\).

3. **CORRECT — Gemini 3, §4, lines 90–127.** The product expansion adds only nonnegative higher-order terms. The upper overshoot costs at most \(d^2\) in the quadratic, and the early rounds contribute at most \(a+(d-a)a/m<2a\) when \(a<d\). The two integral pieces each give \(2AC\), proving \(E\le2a+32ac/d\). The pair bound and \(E\le ab\) then give \(Eq\le19m\), since \(2m^2-19m+65\) has negative discriminant and positive leading coefficient.

4. **CORRECT — Gemini 4, §4, lines 129–155 and Changes, line 228.** The new family has \(a=1,\ b=c=d=m-1\), so \(E\le34\). Exactly \(q=1-(1-1/d)^2(1-1/d^2)^{d-2}\le(3d-2)/d^2<3/d\). Thus \(1/((2m-1)c_m)\le I_m<102/(dc_m)\). Both endpoints have order \(m^{-2}\). The old two-singleton example is now described accurately.

5. **CORRECT — Gemini 5, abstract, lines 9–15.** Equal hands of size \(m\) give \(E\ge m\) and probability of exactly two successes greater than \((m-1)/(6m)\ge1/8\). Hence \(m/(8c_m)\le S_m\le19m/c_m\). Together with point 4 and \(c_m/m\to1/4\), this proves both sharp orders over the specified positive hands.

6. **CORRECT — Gemini 6, §5, lines 159–206.** The cases exhaust all hands and retain precisely the positive successors. I independently expanded the rational drift over the integers and reproduced every entry of lines 190–193. Both upper-bound polynomials have positive constant terms. Four twos attain \(DF=5/11\), and the displayed division at \((1,b,b,b)\) gives limit \(4/3\). Scaling and stopping give \(5f^*/8\le E\le11f^*/6\). The two examples give opposite errors. The abstract correctly assigns sharpness to the drift.

7. **CORRECT — Gemini 7, §6, line 210. Numerical.** Independent exact first-step systems and Bernoulli generating polynomials reproduced all 1,185 states for \(3\le m\le8\), totals \(m\) through \(m+12\). On all 715 sorted four-player hands from 1 through 10, \(Df^*\) ranged from \(6/11\) to \(283323/197830\). I reproduced all five rejected controls and the 3 and 24 negative coefficients in independent offsets.

**Numerical — Repair and release.** I independently checked both families with rational arithmetic for \(4\le m\le64\). For \(4\le m\le12\), counting surviving winner sequences through \(d^2\) and bounding the residual time by the smallest pair product gave upper bounds below 3. The release script passed in a working-folder copy. All seven hashes and both archived outputs matched.

**CORRECT — Title, abstract and mathematical scope of Status, lines 1–15.** The stopping rule matches the source. The omitted term in Lemma 5.5 is \(-P K_{ab}/K^2\) for distinct \(a,b\). The comparison uses its own proof. The possible overlap with the four-player formula remains explicitly open. I checked the local source extract after the online PDF was inaccessible. [Adjei, Krishnan and Mossel, §§2, 5–6](https://arxiv.org/pdf/2409.05201v4)

**Editorial update — `paper.md:5` and `README.md:5`.** “Version 2 was not reviewed again” described the handoff before this referee report. Replace it in both files with “A further independent OpenAI Codex session reviewed version 2 and reproduced the exact computational checks.” Renew `SHA256SUMS` after the edit.
