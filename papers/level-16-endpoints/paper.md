# Endpoint zeros of even period polynomials at level 16

2026-12-27 (version 1)

> **Status.** AMR-2026-310, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof of endpoint vanishing. The circle consequence relies in part on the published finite computation. The checks here are supplementary. A separate session of OpenAI Codex ([ANS-1741](../../reviews/ANS-1741-codex-review-AMR-2026-310.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer checked the trace argument, reproduced both outputs and independently tested the paths and moments. The reviewer checked the weight ranges and gave an independent interior count for the negative sign. The reviewer’s independent argument for the positive-sign interior count was incomplete. The paper uses the published interior counts for both signs. The source’s SageMath computations were not rerun. No proof repair was required. The weight-range clarification and other publication edits were not reviewed again. [Ko, Mackenzie, Ross and Xue, §2](https://arxiv.org/pdf/2408.05670v2#page=5) prove the positive-sign case. For the negative sign they show that each endpoint zero must be at least double. Their [interior counts](https://arxiv.org/pdf/2408.05670v2#page=16) use SageMath for even weights 12 through 34 and analytic estimates from weight 36. See also [Paşol and Popa on period relations](https://arxiv.org/abs/1202.5802). [Jin](https://arxiv.org/abs/2607.12378) studies the odd parts of derivative period polynomials at level one. No human has checked anything. There is no formal proof and no novelty claim.

## Result

The authors of [1, Section 2, Conjecture 2.2] ask whether the even period polynomial of every level-16 newform vanishes at both $`\pm1/4`$. Their Lemma 2.1 gives the positive Fricke sign. We prove the conjecture for both signs by splitting each period at its own endpoint. Two different traces to level 8 cancel the two pairs of integrals separately.

**Theorem.** For every $`f\in S_k^{\rm new}(\Gamma_0(16))`$ with trivial character, in the normalization of [1],
```math
r_f^+(1/4)=r_f^+(-1/4)=0.
```
If the Fricke sign is $`-1`$, then $`(1-16X^2)^2\mid r_f^+(X)`$.

Here $`\Gamma_0(N)`$ consists of determinant-one integer matrices with lower left entry divisible by $`N`$. We use holomorphic cusp forms and even integer $`k\ge2`$ (odd weight gives only zero by $`-I`$). Set $`w=k-2`$ and write $`L(f,s)`$ for the continuation of $`\sum_{n\ge1}a_f(n)n^{-s}`$ with $`f(z)=\sum_{n\ge1}a_f(n)e^{2\pi inz}`$. Define
```math
P_f(X)=\int_0^{i\infty} f(z)(z-X)^w\,dz,\qquad
E_f(X)=\frac{P_f(X)+P_f(-X)}{2}.
```
In [1, Section 1] the full, even and odd polynomials are respectively $`P_f,-iE_f,P_f-E_f`$. Indeed,
```math
P_f(X)=-\frac{w!}{(2\pi i)^{w+1}}
  \sum_{j=0}^{w}\frac{(2\pi iX)^j}{j!}L(f,w+1-j).
```
This follows by expansion since the moment against $`z^m`$ is $`i^{m+1}m!L(f,m+1)/(2\pi)^{m+1}`$. Termwise Mellin integration first holds far to the right. Exponential decay at infinity and the cusp bound $`O(y^{-k}e^{-c/y})`$ at zero for some $`c>0`$ continue the integral to every required argument.

## Proof

Use the right action $`(f|_k M)(z)=(\det M)^{k/2}(cz+d)^{-k} f((az+b)/(cz+d))`$ for $`M=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)`$ of positive determinant. Put
```math
U_t=\begin{pmatrix}1&t\\0&1\end{pmatrix},\qquad
L_t=\begin{pmatrix}1&0\\t&1\end{pmatrix}.
```

**The two traces.** Newness gives
```math
f|_k L_8=-f,\qquad f|_k U_{1/2}=-f.
```
Indeed, the oldspace is spanned by $`h(z),h(2z)`$ for $`h\in S_k(\Gamma_0(8))`$. Every proper divisor of 16 divides 8, and any allowed dilation from that divisor either already lands at level 8 or factors through the dilation by 2 from level 8. The newspace is the Petersson orthogonal complement of this span.

Write $`\Gamma=\Gamma_0(16)`$, $`H=\Gamma_0(8)`$ and $`D=\mathrm{diag}(2,1)`$. For $`H`$ the two cosets of $`\Gamma`$ have representatives $`I,L_8`$, since right multiplication by $`L_8`$ changes $`c`$ by $`8d`$ with $`d`$ odd. For $`D^{-1}HD`$ they have representatives $`I,U_{1/2}`$. Indeed $`D\Gamma D^{-1}`$ consists of the elements of $`H`$ with even $`b`$, and right multiplication by $`U_1`$ switches this parity. The cusp forms for the second group are precisely $`h|_kD=2^{k/2}h(2z)`$.

For either overgroup $`K`$ with representatives $`I,A`$, the sum $`f+f|_k A`$ is a cusp form for $`K`$. Its unnormalized Petersson product with any cusp form for $`K`$ equals that of $`f`$ with the same form over $`\Gamma`$, by integrating over two translates of a fundamental domain for $`K`$. Taking the sum itself as test form proves both signs. The converse follows by the same argument.

**Splitting at the cusps.** Let $`x=1/4`$ and $`s=\pm1`$. On the path from $`0`$ to $`sx`$ use $`z=L_{4s}u`$, and on the path from $`sx`$ to $`\infty`$ use $`z=U_{sx}u`$. Both parameters run from $`0`$ to $`i\infty`$. On the first arc,
```math
z-sx=\frac{-sx}{4su+1},\qquad dz=\frac{du}{(4su+1)^2}.
```
The slash factor cancels the denominator since $`w+2=k`$. Thus
```math
P_f(sx)=x^w\int_0^{i\infty}(f|_kL_{4s})(u)\,du
       +\int_0^{i\infty}(f|_kU_{sx})(u)\,u^w\,du.
```
These paths may replace the original one by holomorphy. At each rational cusp, a coordinate sending it to infinity turns the differential into a cusp form times a polynomial of degree at most $`w`$ times the coordinate differential. The geodesic ends are then vertical and the horizontal connectors tend to zero by exponential decay.

Now $`L_4=L_8 L_{-4}`$ and $`U_x=U_{1/2}U_{-x}`$. Consequently the two first integrals cancel in the sum over $`s`$, as do the two second integrals. This proves the theorem's vanishing assertion, equivalently
```math
\sum_{j=0}^{w/2}\frac{(-1)^j(\pi/2)^{2j}}{(2j)!}\,L(f,k-1-2j)=0.
```

**Multiplicity.** Write $`W=\left(\begin{smallmatrix}0&-1\\16&0\end{smallmatrix}\right)`$. If $`f|_kW=\epsilon f`$, substitution of $`z=-1/(16u)`$ reverses the endpoints and gives $`P_f(X)=-\epsilon(4X)^wP_f(-1/(16X))`$ for $`X\ne0`$. For $`\epsilon=-1`$ this gives $`E_f(X)=(4X)^wE_f(1/(16X))`$. At $`t=\pm x`$ differentiation gives $`2E_f'(t)=wE_f(t)/t=0`$, proving divisibility as in [1, Lemma 2.3].

**Consequence using [1].** For newforms of weight $`k\ge12`$ at level 16 all zeros of $`r_f^+`$ lie on $`|X|=1/4`$. Indeed with $`m=w/2`$, [1, Sections 3 and 6, Cases 6 and 7] gives at least $`m-1`$ and $`m-2`$ distinct upper semicircle zeros for signs $`+1`$ and $`-1`$, respectively, excluding the endpoints. Negation doubles these counts. The two endpoints contribute at least two and four zeros respectively, counted with multiplicity, exhausting the degree $`2m`$. In particular for negative sign in this range each endpoint has multiplicity exactly two. This consequence uses the published interior counts.

## Examples and a control

Use the theta constants at zero with nome $`e^{\pi i\tau}`$ [2]. For positive integers $`a,b`$ put
```math
G(\tau)=4^{-a}\theta_2(\tau)^{2a}\theta_4(\tau)^{2a}\theta_3(\tau)^{4b},
\qquad f_{a,b}(z)=G(4z),\qquad k=2a+2b.
```
Let $`S=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)`$, $`T=U_1`$. Under inversion the common factor is $`(-i\tau)^{1/2}`$ and the indices 2 and 4 exchange. Under translation by one the multiplier on index 2 is $`e^{\pi i/4}`$ and indices 3 and 4 exchange. Hence
```math
G|_kS=(-1)^{k/2}G,\qquad G|_kT^2=G|_k L_2=(-1)^aG,
```
using $`L_2=ST^{-2}S^{-1}`$.

For clarity, $`\Gamma(2)`$, the kernel of reduction modulo two, is generated by $`-I,T^2,L_2`$. Subtracting a nearest even multiple of the smaller nonzero entry of the first column from the larger strictly reduces its absolute value, since their parities differ. This ends at $`(\pm1,0)^t`$ and leaves an even translation up to sign. Thus on $`\Gamma(2)`$ the character is $`(-1)^{a(B+C)/2}`$ for off-diagonal entries $`B,C`$ (the exponent is additive modulo two). Representatives for the cusps are $`\infty,0,1`$ by reduction of primitive columns modulo two. Indeed any two such columns equal modulo two can be completed to determinant-one matrices equal modulo two by adjusting the second columns. At infinity the factor $`\theta_2`$ vanishes, at zero use inversion, and at $`1=TS\infty`$ the factor $`\theta_3`$ becomes $`\theta_2`$ up to the automorphy factor. All remaining transformed theta constants are bounded after removal of that factor.

Scaling by four sends $`\Gamma_0(16)`$ to the subgroup with both off-diagonal entries divisible by four, and sends $`W`$ to $`S`$ up to scalar. The two trace representatives become $`L_2,T^2`$. Thus $`a=1`$ gives newspace elements for every $`b`$. When $`a=2,b=1`$, the character is trivial on $`\Gamma(2)`$, so scaling by two already gives a level-4 cusp form and scaling by four gives an oldform.

Write $`R(Y)=E_f(Y/4)/E_f(0)`$. Its denominator is nonzero here since $`G(it)>0`$ for $`t>0`$ by the theta series and inversion. For $`(a,b)=(1,1),(1,2)`$ the theorem and degree bound give respectively $`1-Y^2`$ and $`(1-Y^2)^2`$.

For $`(a,b)=(2,1)`$ the Fricke sign is negative, yet **$`R(1)=-2`$**. Indeed $`G|_6 T=-G`$ by the fourth power of the index-2 multiplier and interchange of the other two factors. Conjugation by $`S`$ gives $`G|_6 L_1=-G`$ as well. Both inverse matrices have the same signs. In the split formula each first term is therefore $`-x^4\int_0^{i\infty} f(z)\,dz`$ and each second term is $`-P_f(0)`$. The first equals the second by the leading coefficient of the negative-sign Fricke identity. Reciprocity now gives $`R(Y)=1-4Y^2+Y^4`$. This oldform shows why the functional equation alone does not settle the question.

## Checks and scope

The proof uses no computation. In the coordinate $`4z`$, `programs/paths.py` checks the two oriented edges for each endpoint using integer homogeneous polynomials. It tests the sign characters modulo four and compares coefficients of two formally separate lists of moments for even weights 2 through 126. Changing either trace sign alone, taking the odd projection or reversing the first edge in just one path leaves a nonzero formal residual in every tested weight.

As a numerical check, `programs/moments.py` computes $`R`$ directly from the imaginary axis for $`a=1`$ in even weights 4 through 26 and for the weight-6 oldform. With $`t=4\,\mathrm{Im}(z)`$, inversion gives $`G(i/t)=t^kG(it)`$. Thus the moment of order $`j`$ on the whole positive axis equals the sum of moments of orders $`j,w-j`$ on $`[1,\infty)`$. The program integrates the truncated Fourier series there by parts with cutoffs 96 and 144 in $`e^{-\pi t/2}`$. Both runs agree within $`10^{-32}`$ coefficientwise and reproduce the three displayed polynomials within that tolerance. These are numerical comparisons without a certified truncation or rounding bound. Only the stated examples were tested. The SageMath computations of [1] were not rerun, and the analytic estimates behind its interior zero counts were not independently audited.

## Sources and search limits

1. Grace Ko, Jennifer Mackenzie, Erick Ross, and Hui Xue, [Zeros of even and odd period polynomials](https://doi.org/10.1016/j.jmaa.2025.130189), *J. Math. Anal. Appl.* **556** (2026), 130189. [Preprint, version 2](https://arxiv.org/pdf/2408.05670v2). We used the definitions in Section 1, equation (1.1), Remarks 1.5–1.6, Section 2, and the zero counts in Sections 3 and 6.
2. NIST Digital Library of Mathematical Functions, [theta series](https://dlmf.nist.gov/20.2) and [transformations, equations 20.7.27–33](https://dlmf.nist.gov/20.7#viii).

On 2026-12-28 JST we searched by title, arXiv identifier, author names and combinations of “level 16”, “endpoint zeros”, “Fricke” and “period polynomials” on the web and GitHub. We checked the arXiv version listing, the journal statement, the research list of the third author, [trureturing](https://github.com/the-omega-institute/trureturing), [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), the [Luminary index](https://research.luminaryoddities.org/papers), and Left to Solve pull request search results. We found no resolution in the material inspected. Direct Google Scholar and Semantic Scholar citation searches were inaccessible. We did not inspect all branches, full texts or author sites. The search date is later than the version date.

## Changes

Version 1 (2026-12-27). Initial report.
