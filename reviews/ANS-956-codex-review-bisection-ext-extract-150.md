# ANS-956 (excerpt): review of a draft on splitting for other values of α

> *Editorial note (2026-12-26; added on publication, not part of the report).* These are the verdict and the supplementary result of the Codex review of an earlier draft of Theorems 3 and 4. In that draft, "Theorem A" is Theorem 4, "Theorem B" is Theorem 3, "report 150, Theorem 1" is Theorem 1, and line numbers refer to the draft. The text of the excerpt is unchanged. The report belongs to [AMR-2026-150](../papers/no-exact-pq-hyperplane-splitting/paper.md). SHA-256 of the complete report: `bc1120853480dc35243e1d00ad1ebdf02cfcca45dad2f6b7cbac867f7a45644b`.

**Theorem A — CORRECT. Theorem B — CORRECT.** Both conclusions are **PROVED**. Two literal statements about the planar step function need endpoint qualifications. The scale and perturbation arguments work with the details below.

**The answer to Portal and Rubin’s question is negative for every \(d\ge2\), \(0<\alpha\le1/2\), and \(p\ge q\ge d+1\).** The extension and the stated Theorem 1 of report 150 cover that range. The extension leaves general position at \(d\ge3,\ \alpha=1/2\) open in line 67. Section 4 below gives a supplementary proof covering that case too.

[...]

## 4. Supplementary result — PROVED

**Theorem B also holds at \(\alpha=1/2\) in general position**, with even colour sizes and the same bound \(\max(k,d-1)+1\). This addresses the case singled out in line 67. The following argument is independent of the proof of report 150.

Use the \(v_i,u_A,V_i,C_A\) of lines 42–44. For each colour form the odd polynomial on the sphere
\[
F_i(u)=(u\cdot v_i)\prod_{A\ni i}\bigl(1-(u\cdot u_A)^2\bigr).
\]
It vanishes at all assigned normals. Outside \(V_i\) and the incident double caps its absolute value has a positive lower bound by compactness, taking the cap interiors for the excluded neighbourhoods. A vacuous complement imposes no restriction.

The multiplier calculation in Section 2 gives an odd polynomial restriction \(f_i\) with \(Hf_i=F_i\), since the harmonic expansion is finite. Choose \(c>0\) so small that \(1+cf_i>0\) for every \(i\). Then \(\mu_i=(1+cf_i)\sigma\) is a probability with hemisphere masses \(1/2\pm cF_i(u)\). At assigned directions both are exactly \(1/2\). For some common \(\rho>0\), outside the allowed bands and caps the smaller mass is at most \(1/2-2\rho\). Use the compactness and scale argument of B at population threshold \(1/2-\rho\).

It remains to preserve exact halves in the finite approximation. Fix a colour. Partition the sphere off the finitely many assigned equators into sign cells for the assigned normals, retaining the nonempty cells. Each is open with positive mass \(w_D\), and the omitted equators have zero mass. The weights satisfy
\[
\sum_D w_D=1,\qquad
\sum_{D:\,u_A\cdot x>0\text{ on }D}w_D=\tfrac12
\quad(A\ni i).
\]
This affine system has rational coefficients and right-hand side. Row reduction gives a rational particular solution and rational basis of the homogeneous space. Approximate the real free parameters by rationals to obtain positive rational \(w'_D\) with \(\sum_D|w'_D-w_D|<\rho/3\).

Take a sufficiently large common multiple \(m\) of their denominators and of \(2\). In each cell take exactly \(mw'_D\) independent samples from the original conditional probability on that cell. The uniform half-space approximation argument of Section 2 applies separately to the finitely many conditional probabilities, with error below \(\rho/3\) simultaneously with positive probability. For any closed half-space the total discrepancy from \(\mu_i\) is then less than \(2\rho/3\), by summing the conditional errors with weights \(w'_D\) and adding the weight error. Every assigned hyperplane has exactly \(m/2\) points strictly on each side by the rational equations. The conditional laws are absolutely continuous on the sphere, so the scaled union is almost surely in general position as before.

Consequently every empirical half-split lies in the population region with both masses at least \(1/2-\rho\), while all designated half-splits hold exactly. Lines 60–62 now give the asserted bound. This removes the general-position exception for the hyperplane question. It does not establish the sharper bound \(k\) of the odd-size construction in general position.
