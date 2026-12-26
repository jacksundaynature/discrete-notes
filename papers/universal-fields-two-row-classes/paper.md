# Universal external fields for multispin systems exist only if the interaction matrix has at most two classes of rows

2026-12-26 (version 1).

> **Status.** AMR-2026-107. Written by AI systems (Anthropic Claude; Lemma 4 and Proposition 3 are due to OpenAI Codex, [ANS-807](../../reviews/ANS-807-codex-potts-question2.md)). Codex reviewed the text before the last corrections ([ANS-837](../../reviews/ANS-837-codex-review-universal-fields.md); not a blind review): Theorems 1 and 2 and all proofs correct, repairs asked for in one remark and in the description of the sources. They are made here; Section 8 lists them, and they were not reviewed again. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

For spin systems with two spins, Weitz's reduction from general graphs to trees rests on external fields that turn every joint law $`\mu`$ of the $`d`$ neighbours into a product measure with the same output of belief propagation, and that do not depend on $`\mu`$. Liu, Mani and Pernice (arXiv:2411.06541) gave multispin systems without such fields. They asked for weaker substitutes: random fields with a potential (Question 1), and random fields with an inequality for a distance (Question 2). We show that for a positive interaction matrix $`A`$ and $`d\ge2`$ these weaker forms, with a strictly monotone potential in Question 1 and with a continuous distance that separates points in Question 2, are possible only in the known case. If the rows of $`A`$ belong to at most two classes up to scalar factors, then fixed universal fields exist, as for two spins. If there are three classes or more, then there are no random universal fields for which the inequality of Question 2 holds with a distance that is continuous and separates points, and none as in Question 1 with a strictly monotone potential. For norms the potential need not be continuous. This contains the Potts model with $`q\ge3`$ colours, ferromagnetic or antiferromagnetic, at every positive temperature except the trivial one, and we add the case of proper colourings ($`\beta=0`$). So the answer to Question 2 depends on how it is read. Read literally it is yes, for a trivial reason: the zero function is a pseudometric and satisfies the inequality. A true metric is not enough to exclude such solutions, since the discrete metric works for all positive matrices. For the distances that can be used for the purpose of the question, contraction on trees in a norm after a potential, the answer is no as soon as there are three classes of rows.

## 1 Results

**Overview of Question 2**, for a positive matrix with at least three classes of rows, for example the Potts matrix with $`q\ge3`$, $`\beta\gt0`$, $`\beta\ne1`$, and $`d\ge2`$. The definitions are below.

| distance $`\mathscr D`$ | potential $`\varphi`$ | fields | inequality possible? | where |
|---|---|---|---|---|
| zero pseudometric | any | any | yes, trivially | ANS-807 |
| discrete metric | any injective one | random with a density | yes | Proposition 3 (ANS-807) |
| continuous and separating points | continuous, strictly monotone | any fixed or random ones | no | Theorem 1 |
| any norm | strictly monotone, continuous or not | any fixed or random ones | no | Theorem 1 |

With at most two classes the inequality is possible in all rows, with fixed fields. For $`\beta=0`$ and $`q\ge3`$ the answer is also no in the last two rows, where $`\varphi`$ is a real function on the closed interval $`[0,1]`$ (Theorem 2).

**The setting.** Let $`q,d\ge2`$ and let $`A`$ be a $`q\times q`$ matrix with entries $`A_{ca}\ge0`$. We do not need symmetry. The row $`c`$ is $`A_c=(A_{ca})_a`$. For a probability measure $`\mu`$ on $`[q]^d`$ let

```math
G_c(\mu)=\mathbb E_{\tau\sim\mu}\prod_{i=1}^dA_{c,\tau(i)},\qquad F_c(\mu)=\frac{G_c(\mu)}{\sum_bG_b(\mu)}.
```

$`F`$ is defined if $`\sum_bG_b(\mu)\gt0`$; we call such $`\mu`$ *admissible*. If $`A`$ is positive (all entries are positive), all $`\mu`$ are admissible. Fields are $`\lambda=(\lambda_{j,a})`$, $`j\in[d]`$, $`a\in[q]`$, with $`\lambda_{j,a}\ge0`$, and $`(\lambda\star\mu)(\tau)\propto\mu(\tau)\prod_j\lambda_{j,\tau(j)}`$. For a tuple $`\Lambda=(\lambda^{(1)},\dots,\lambda^{(d)})`$ of fields let

```math
T_\Lambda\mu=\bigotimes_{i=1}^d(\lambda^{(i)}\star\mu)_i,
```

where $`(\cdot)_i`$ is the marginal law of the position $`i`$. A law $`\xi`$ of $`\Lambda`$ is required to be such that $`T_\Lambda\mu`$ is defined almost surely, for every admissible $`\mu`$. If no column of $`A`$ is $`0`$, this means that all $`\lambda^{(i)}_{j,a}`$ are positive almost surely, as one sees from the point masses at the constant words $`aa\dots a`$.

**The questions** of Liu, Mani and Pernice [LMP], for given $`A`$ and $`d`$. *Question 1:* are there a monotone $`\varphi:[0,1]\to\mathbb R`$ and a $`\xi`$ with $`\varphi(F(\mu))=\mathbb E_\xi\,\varphi(F(T_\Lambda\mu))`$ for all $`\mu`$? As [LMP] say, $`\varphi`$ must be invertible, so we read "monotone" as strictly monotone; a constant $`\varphi`$ would be a trivial solution. *Question 2:* are there a bounded potential $`\varphi:[0,1]\to\mathbb R`$, a (pseudo)metric $`\mathscr D`$ on $`\mathbb R^q`$ and a $`\xi`$ with

```math
\mathscr D\bigl(\varphi(F(\mu)),\varphi(F(\nu))\bigr)\le\mathbb E_\xi\,\mathscr D\bigl(\varphi(F(T_\Lambda\mu)),\varphi(F(T_\Lambda\nu))\bigr)\qquad\text{for all }\mu,\nu\text{?} \qquad\text{(1)}
```

Here $`\varphi`$ acts on each coordinate, and the same $`\Lambda`$ is used for $`\mu`$ and $`\nu`$. A *bounded potential* is a function that is smooth and strictly monotone, with constants $`L,L'\gt0`$ such that $`|\varphi(p)|\le L`$ and $`|\varphi'(p)|\ge L'`$ for all $`p\in[0,1]`$ [LMP, Appendix B]. We allow larger classes of $`\varphi`$, so our negative results contain this case.

Let $`\mathcal F^{\mathrm{prod}}`$ be the set of all $`F(\nu)`$ with admissible product measures $`\nu`$. We write $`\rho(x,y)=\mathscr D(\varphi(x),\varphi(y))`$ and consider functions $`\rho:\mathcal F^{\mathrm{prod}}\times\mathcal F^{\mathrm{prod}}\to[0,\infty)`$ with

```math
\rho(F(\mu),F(\nu))\le\mathbb E_\xi\,\rho\bigl(F(T_\Lambda\mu),F(T_\Lambda\nu)\bigr) \qquad\text{(2)}
```

for all admissible $`\mu,\nu`$ with $`F(\mu),F(\nu)\in\mathcal F^{\mathrm{prod}}`$. We say that $`\rho`$ *separates points* if $`\rho(x,x)=0`$ and $`\rho(x,y)\gt0`$ for $`x\ne y`$. The triangle inequality and symmetry are not needed.

Two rows are in the same *class* if they are proportional.

**Theorem 1.** *Let $`A`$ be positive and $`d\ge2`$. The following are equivalent.*

1. *The rows of $`A`$ belong to at most two classes.*
2. *There is a fixed tuple $`\Lambda`$ of positive fields with $`F(T_\Lambda\mu)=F(\mu)`$ for all $`\mu`$.*
3. *There are $`\xi`$ and a continuous $`\rho`$ that separates points with (2).*
4. *There are $`\xi`$, a norm $`N`$ on $`\mathbb R^q`$ and a strictly monotone $`\varphi:(0,1)\to\mathbb R`$ with (2) for $`\rho(x,y)=N(\varphi(x)-\varphi(y))`$.*
5. *There are $`\xi`$ and a strictly monotone $`\varphi:(0,1)\to\mathbb R`$ with $`\varphi(F(\mu))=\mathbb E_\xi\,\varphi(F(T_\Lambda\mu))`$ for all $`\mu`$.*

In 4 and 5, $`\varphi`$ need not be continuous.

**Corollary.** *For the Potts matrix $`A=\mathbf 1\mathbf 1^\top-(1-\beta)I_q`$ with $`q\ge3`$, $`\beta\gt0`$, $`\beta\ne1`$ and $`d\ge2`$ there are no $`\xi`$ as in 3, 4 and 5.* Indeed, two rows of $`A`$ are proportional only for $`\beta=1`$.

**Theorem 2.** *Let $`\beta=0`$, $`q\ge3`$ and $`d\ge2`$ (proper colourings). There are no $`\xi`$ and $`\rho`$ with (2) if $`\rho`$ separates points and is continuous, or if $`\rho(x,y)=N(\varphi(x)-\varphi(y))`$ with a norm $`N`$ and a strictly monotone $`\varphi:[0,1]\to\mathbb R`$.*

**What is needed for $`\rho`$.** Without a condition, (1) can be satisfied. For $`\mathscr D=0`$ this is trivial, so the question as it is written, with "(pseudo)metric", has the answer yes. The next statement shows that a metric is not enough, and that continuity cannot be left out in Theorem 1.

**Proposition 3** (ANS-807). *Let $`A`$ be positive and let the law of $`\Lambda`$ have a density on the tuples of positive fields. Then (2) holds with $`\rho(x,y)=1`$ for $`x\ne y`$ and $`\rho(x,x)=0`$.*

*Proof.* Let $`F(\mu)\ne F(\nu)`$. Then there are colours $`a,b`$ with $`G_a(\mu)/G_b(\mu)\ne G_a(\nu)/G_b(\nu)`$. For the fields of Section 2 with $`R=A_a`$ and $`S=A_b`$, the computation there gives $`G_a(T_\Lambda\mu)/G_b(T_\Lambda\mu)=G_a(\mu)/G_b(\mu)`$, and the same for $`\nu`$. So for these fields $`F(T_\Lambda\mu)\ne F(T_\Lambda\nu)`$. The coordinates of $`F(T_\Lambda\mu)`$ and $`F(T_\Lambda\nu)`$ are rational functions of the fields with positive denominators. So equality of the two vectors implies a polynomial equation that is not an identity, and it has probability $`0`$. Hence both sides of (2) are $`1`$. $`\square`$

This solution is of no use for contraction, since the distance of different points is always $`1`$. [LMP] have in mind a distance for which belief propagation contracts on trees. There it is given by a norm and a bounded potential (Appendix B of [LMP]); this is the case 4 of Theorem 1.

## 2 Two classes

*Proof of 1 ⇒ 2.* Let $`R,S`$ be positive vectors such that every row is a multiple $`w_cR`$ or $`w_cS`$ (with $`R=S`$ if there is one class). Then $`G_c(\mu)`$ is $`w_c^dG_R(\mu)`$ or $`w_c^dG_S(\mu)`$, where $`G_R(\mu)=\mathbb E_\mu\prod_iR_{\tau(i)}`$. So $`F(\mu)`$ is a function of $`G_R(\mu)/G_S(\mu)`$. Let $`\lambda^{(i)}_{j,\cdot}`$ be $`R`$ for $`j\lt i`$, $`\mathbf 1`$ for $`j=i`$, and $`S`$ for $`j\gt i`$. Let $`H_i=\mathbb E_\mu\prod_{j\le i}R_{\tau(j)}\prod_{j\gt i}S_{\tau(j)}`$. For the marginal $`u_i=(\lambda^{(i)}\star\mu)_i`$ we have $`R\cdot u_i/S\cdot u_i=H_i/H_{i-1}`$. The product over $`i`$ is $`H_d/H_0`$, that is, $`G_R(T_\Lambda\mu)/G_S(T_\Lambda\mu)=G_R(\mu)/G_S(\mu)`$. $`\square`$

This is Weitz's telescoping argument [W], see [LMP, Proposition 1.2].

*2 ⇒ 3, 4, 5* is clear: take $`\rho(x,y)=|x-y|`$ with a norm, and $`\varphi=\mathrm{id}`$. *5 ⇒ 4:* by the triangle inequality, with any norm $`N`$,

```math
N\bigl(\varphi(F(\mu))-\varphi(F(\nu))\bigr)=N\bigl(\mathbb E[\varphi(F(T_\Lambda\mu))-\varphi(F(T_\Lambda\nu))]\bigr)\le\mathbb E\,N\bigl(\varphi(F(T_\Lambda\mu))-\varphi(F(T_\Lambda\nu))\bigr).
```

It remains to prove 3 ⇒ 1 and 4 ⇒ 1. This is done in Sections 3 to 5.

## 3 The own fields are trivial

In Sections 3 to 5, $`\rho`$ is as in 3 or 4 of Theorem 1. If $`A`$ is positive, $`\mathcal F^{\mathrm{prod}}`$ is a compact subset of $`(0,1)^q`$. So $`\rho`$ is bounded in both cases.

**Lemma 4.** *Let $`A`$ be positive with at least two classes of rows, and let (2) hold. Then $`\lambda^{(i)}_{i,a}=\lambda^{(i)}_{i,b}`$ almost surely, for all $`i,a,b`$.*

This is due to ANS-807, for the antiferromagnetic Potts model and continuous $`\rho`$, with another proof (at a maximum of the function $`f`$ below).

*Proof.* First let the columns $`a,b`$ of $`A`$ be not proportional. Let $`\nu_t`$ be the product measure in which all positions except $`i`$ have a fixed letter, and the position $`i`$ has the letters $`a,b`$ with probabilities $`p,1-p`$, $`\log(p/(1-p))=t`$. Then $`T_\Lambda\nu_t=\nu_{t+Y}`$ with $`Y=\log(\lambda^{(i)}_{i,a}/\lambda^{(i)}_{i,b})`$. The vector $`G(\nu_t)`$ is $`C(pA_{\cdot a}+(1-p)A_{\cdot b})`$ with a positive diagonal matrix $`C`$. So $`t\mapsto F(\nu_t)`$ is injective. Let $`f(t)=\rho(F(\nu_t),F(\nu_{t+1}))\gt0`$. By (2), $`f(t)\le\mathbb E f(t+Y)`$ for all $`t`$. If $`Y_1,Y_2,\dots`$ are independent copies of $`Y`$ and $`S_n=Y_1+\dots+Y_n`$, then $`f(t)\le\mathbb E f(t+S_n)`$ by induction.

We have $`f(t)\to0`$ for $`t\to\pm\infty`$. For continuous $`\rho`$ this holds because $`F(\nu_t)`$ converges. In the case 4, each coordinate $`F_c(\nu_t)`$ is a fractional linear function of $`p`$, so it is constant or strictly monotone in $`t`$. So $`\varphi(F_c(\nu_t))`$ is monotone and bounded, and it has limits for $`t\to\pm\infty`$. Hence $`\varphi(F_c(\nu_t))-\varphi(F_c(\nu_{t+1}))\to0`$.

If $`Y`$ is not $`0`$ almost surely, then $`P(|S_n|\le K)\to0`$ for every $`K`$ (for a constant $`Y\ne0`$ this is clear, otherwise the concentration function of $`S_n`$ is $`O(n^{-1/2})`$). As $`f`$ is bounded, $`\mathbb E f(t+S_n)\to0`$, and $`f(t)\le0`$. This is a contradiction, so $`Y=0`$ almost surely.

Now let the columns $`a,b`$ be proportional. As the rank of $`A`$ is at least $`2`$, there is a column $`c`$ that is not proportional to them. Then $`\lambda^{(i)}_{i,a}=\lambda^{(i)}_{i,c}=\lambda^{(i)}_{i,b}`$ almost surely. $`\square`$

**Consequence.** If $`\nu`$ is a product measure, then $`T_\Lambda\nu=\nu`$ almost surely. Indeed, tilting the positions $`j\ne i`$ does not change the marginal $`i`$ of a product measure.

## 4 A flow on product measures

Fix a word $`w`$ on the positions $`3,\dots,d`$. All measures in this section have this word there. Let $`\Delta`$ be the set of all positive probability vectors on $`[q]`$, and for $`z=(u,v)\in\Delta^2`$ let $`\nu_z=u\otimes v\otimes\delta_w`$. Let $`C_c=\prod_{j\ge3}A_{c,w(j)}`$ and $`f(z)=F(\nu_z)`$.

**Lifts.** Let $`M`$ be an antisymmetric real $`q\times q`$ matrix. For small $`|\varepsilon|`$ let $`\mu_{z,\varepsilon}`$ be the measure with the mass $`u_av_b+\varepsilon M_{ab}`$ at the word $`abw`$. The entries of $`M`$ have the sum $`0`$, so this is a probability measure. As $`A_{ca}A_{cb}`$ is symmetric in $`a,b`$,

```math
G_c(\mu_{z,\varepsilon})=C_c\sum_{a,b}(u_av_b+\varepsilon M_{ab})A_{ca}A_{cb}=G_c(\nu_z),\qquad\text{so}\quad F(\mu_{z,\varepsilon})=f(z). \qquad\text{(3)}
```

Let $`l_a=\lambda^{(1)}_{2,a}`$ and $`l'_a=\lambda^{(2)}_{1,a}`$; these are random positive vectors. By Lemma 4, $`T_\Lambda\mu_{z,\varepsilon}=\nu_{z'}`$ with $`z'=(u',v')`$,

```math
u'_a=\frac{u_a\,(l\cdot v)+\varepsilon(Ml)_a}{l\cdot v+\varepsilon\,\mathbf 1^\top Ml},\qquad
v'_b=\frac{v_b\,(l'\cdot u)+\varepsilon(M^\top l')_b}{l'\cdot u+\varepsilon\,\mathbf 1^\top M^\top l'}. \qquad\text{(4)}
```

(The fields at the positions $`j\ge3`$ give only common factors.) If $`z`$ is in a compact subset $`K`$ of $`\Delta^2`$, then $`l\cdot v\ge c\sum_al_a`$ with a constant $`c\gt0`$ that depends only on $`K`$. So $`(Ml)_a/(l\cdot v)`$ is bounded, *uniformly for all positive vectors $`l`$&#8203;*, together with its derivatives in $`v`$; the same holds for $`l'`$. Therefore

```math
z'=z+\varepsilon V(z,\Lambda)+O(\varepsilon^2),\qquad V=\Bigl(\frac{Ml-(\mathbf 1^\top Ml)u}{l\cdot v},\ \frac{M^\top l'-(\mathbf 1^\top M^\top l')v}{l'\cdot u}\Bigr),
```

where $`V`$ is bounded and smooth in $`z\in K`$, and the bounds and the constant in $`O`$ depend only on $`K`$ and $`M`$. No condition on the tails of $`\xi`$ is needed. Let $`\bar V(z)=\mathbb E_\xi V(z,\Lambda)`$ and let $`\phi_t`$ be the flow of the smooth vector field $`\bar V`$ on $`\Delta^2`$.

**Lemma 5.** *Let (2) hold with a continuous $`\rho`$ that separates points. Then $`f(\phi_t(z))=f(z)`$ for all $`z\in\Delta^2`$ and all small $`t\ge0`$. In the case 4 of Theorem 1, every point of $`\Delta^2`$ has a neighbourhood $`U`$ such that for every small $`t\ge0`$ this holds for almost every $`z\in U`$.*

*Proof.* Let $`z_0=z`$, let $`\Lambda_1,\Lambda_2,\dots`$ be independent with the law $`\xi`$, and let $`z_{n+1}`$ be the $`z'`$ of (4) for $`z_n`$ and $`\Lambda_{n+1}`$. Let $`y=f(\phi_t(z))`$, and let $`\nu`$ be a product measure with $`F(\nu)=y`$. Then $`T_\Lambda\nu=\nu`$ almost surely. By (3), (2) for the pair $`(\mu_{z_n,\varepsilon},\nu)`$ is

```math
\rho(f(z_n),y)\le\mathbb E\bigl[\rho(f(z_{n+1}),y)\mid z_n\bigr],\qquad\text{so}\quad\rho(f(z),y)\le\mathbb E\,\rho(f(z_n),y). \qquad\text{(5)}
```

Let $`t\gt0`$ be small and $`\varepsilon=t/n`$. As $`V`$ is bounded, $`z_0,\dots,z_n`$ stay in a fixed compact set. Let $`e_k=z_k-\phi_{k\varepsilon}(z)`$. Then $`e_{k+1}=e_k+\varepsilon(V(z_k,\Lambda_{k+1})-\bar V(z_k))+\varepsilon(\bar V(z_k)-\bar V(\phi_{k\varepsilon}(z)))+O(\varepsilon^2)`$. The second term has the conditional mean $`0`$ and is $`O(\varepsilon)`$, the third is $`O(\varepsilon|e_k|)`$. So $`\mathbb E|e_{k+1}|^2\le(1+C\varepsilon)\mathbb E|e_k|^2+C\varepsilon^2`$, and $`\mathbb E|e_n|^2\le C'\varepsilon`$. For $`n\to\infty`$, $`z_n\to\phi_t(z)`$ and $`f(z_n)\to y`$ in probability.

If $`\rho`$ is continuous (it is also bounded), the right side of (5) tends to $`\rho(y,y)=0`$. So $`f(z)=y`$.

Let $`\rho(x,y)=N(\varphi(x)-\varphi(y))`$ with a strictly monotone $`\varphi`$. The set $`J`$ of the points where $`\varphi`$ is not continuous is countable. A coordinate $`f_c`$ is a rational function on the connected set $`\Delta^2`$. If it is not constant, $`f_c^{-1}(J)`$ has measure zero, and so has $`\phi_t^{-1}(f_c^{-1}(J))`$, since $`\phi_t`$ is a diffeomorphism onto its image. So for almost all $`z`$, each coordinate of $`f`$ is constant or $`\varphi`$ is continuous at $`y_c=f_c(\phi_t(z))`$. Then $`\varphi(f(z_n))\to\varphi(y)`$ in probability, the right side of (5) tends to $`0`$, and $`f(z)=y`$. $`\square`$

**Corollary 6.** *If (2) holds, then for all $`z=(u,v)\in\Delta^2`$ and all antisymmetric $`M`$ the number*

```math
\frac{A_cMP}{A_c\cdot u}+\frac{A_cM^\top Q}{A_c\cdot v},\qquad P=\mathbb E\frac{l}{l\cdot v},\quad Q=\mathbb E\frac{l'}{l'\cdot u}, \qquad\text{(6)}
```

*is the same for all rows $`A_c`$.*

*Proof.* We have $`\log G_c(\nu_z)=\log C_c+\log(A_c\cdot u)+\log(A_c\cdot v)`$. The derivative along $`\bar V`$ is (6) minus $`\mathbf 1^\top MP+\mathbf 1^\top M^\top Q`$, which does not depend on $`c`$. If (6) is different for two rows $`c,c'`$ at some point, then it is different in a neighbourhood, with the same sign of the difference. So $`G_c/G_{c'}`$ is strictly monotone along the flow for small $`t`$, for all starting points in this neighbourhood, and $`f(\phi_t(z))\ne f(z)`$. This contradicts Lemma 5. $`\square`$

Note that $`P`$ depends only on $`v`$, and $`Q`$ only on $`u`$. Moreover $`P\cdot v=1`$ and $`Q\cdot u=1`$, and $`P,Q`$ are positive and finite.

## 5 Three classes

*Proof of 3 ⇒ 1 and 4 ⇒ 1.* Assume that (2) holds, and that $`R_1,R_2,R_3`$ are three rows of $`A`$, no two of them proportional. Fix $`v\in\Delta`$. For $`u\in\Delta`$ and a row $`x`$ among $`R_1,R_2,R_3`$ let $`r=(x\cdot v)/(x\cdot u)`$. Write $`r_1,r_2,r_3`$ for the three values. For almost every $`u`$ they are different, because $`r_i=r_j`$ is a linear equation $`u\cdot(R_i/(R_i\cdot v)-R_j/(R_j\cdot v))=0`$ that is not trivial. Let $`u`$ be such.

Let $`\theta=Q\cdot v`$ and $`\theta'=P\cdot u`$; these are positive. Fix a letter $`a`$, and let $`\delta_a`$ be the unit vector. For a vector $`h`$ and $`M=\delta_ah^\top-h\delta_a^\top`$, (6) is

```math
\frac{x_a(h\cdot P)-(x\cdot h)P_a}{x\cdot u}+\frac{(x\cdot h)Q_a-x_a(h\cdot Q)}{x\cdot v}.
```

Take $`h=v`$ and $`h=u`$, and put $`\tilde x_a=x_a/(x\cdot v)`$. By Corollary 6 there are numbers $`K,K'`$, the same for the three rows, with

```math
\tilde x_a(r-\theta)-rP_a+Q_a=K,\qquad \tilde x_a(\theta'r-1)-P_a+Q_a/r=K'.
```

Multiply the first equation by $`r(\theta'r-1)`$ and the second one by $`r(r-\theta)`$. The left sides then have the same term with $`\tilde x_a`$. So each of $`r_1,r_2,r_3`$ is a zero of the polynomial

```math
(K-Q_a+rP_a)\,r(\theta'r-1)-\bigl((K'+P_a)r-Q_a\bigr)(r-\theta).
```

Its degree is $`3`$, the coefficient of $`r^3`$ is $`\theta'P_a`$ and the constant term is $`-\theta Q_a`$. So $`\theta Q_a=\theta'r_1r_2r_3P_a`$ for every $`a`$. The product with $`u`$, with $`Q\cdot u=1`$, gives $`\theta=\theta'^2r_1r_2r_3`$. The product with $`v`$, with $`P\cdot v=1`$, gives $`\theta^2=\theta'r_1r_2r_3`$. Hence $`\theta\theta'=1`$ and $`r_1r_2r_3=\theta^3=(P\cdot u)^{-3}`$, that is,

```math
\prod_{j=1}^3(R_j\cdot u)=C\,(P\cdot u)^3,\qquad C=\prod_{j=1}^3(R_j\cdot v). \qquad\text{(7)}
```

Here $`v`$, $`P`$ and $`C`$ are fixed. So (7) holds for almost every $`u\in\Delta`$. Both sides are homogeneous polynomials in $`u`$ of degree $`3`$, so they are equal as polynomials. By unique factorisation $`R_1,R_2,R_3`$ are multiples of $`P`$. This is a contradiction. $`\square`$

For the Potts model the proof can be shortened: use only the letters $`1,2`$ in the first two positions. But this is not enough for all $`A`$. For the rows $`(1,1,1)`$, $`(1,1,\frac12)`$, $`(2,1,1)`$ the restrictions to any two letters have only two classes.

## 6 Proper colourings

*Proof of Theorem 2.* Let $`\beta=0`$, so $`G_c(\mu)=\mu(\text{the colour }c\text{ does not occur})`$. The constant words are admissible, so all fields are positive almost surely. For the boundedness of $`\rho`$ see the remark below. Let $`a,b,c`$ be three colours.

*Own fields.* Let $`i\in\{1,2\}`$. In the proof of Lemma 4 take the letter $`c`$ in all positions except $`i`$. Then $`G_a=1-p`$, $`G_b=p`$, $`G_c=0`$, and $`G_e=1`$ for the other colours, so $`t\mapsto F(\nu_t)`$ is injective and has limits. The rest of the proof is the same and gives $`\lambda^{(i)}_{i,a}=\lambda^{(i)}_{i,b}`$ almost surely.

*Flow.* Let $`w=a^{d-2}`$, and use only the letters $`a,b`$ in the positions $`1,2`$. Let $`p_1,p_2\in(0,1)`$ be the probabilities of $`a`$ there. Then $`G_b=p_1p_2`$ and $`G_e=1`$ for $`e\ne a,b`$, while $`G_a`$ is $`(1-p_1)(1-p_2)`$ for $`d=2`$ and $`0`$ for $`d\ge3`$. Lemma 5 is proved as before, with $`M_{ab}=1=-M_{ba}`$. So $`F_b/F_c=p_1p_2`$ is constant along the flow of $`\bar V`$. With $`\kappa=l_b/l_a`$, $`\kappa'=l'_b/l'_a`$ and $`p_i'=1-p_i`$, the flow is

```math
\dot p_1=\mathbb E\,\frac{\kappa p_1'+p_1}{p_2+\kappa p_2'},\qquad \dot p_2=-\mathbb E\,\frac{\kappa'p_2'+p_2}{p_1+\kappa'p_1'}.
```

So $`p_2\,\mathbb E\frac{\kappa p_1'+p_1}{p_2+\kappa p_2'}=\mathbb E\frac{p_1(\kappa'p_2'+p_2)}{p_1+\kappa'p_1'}`$ for all $`p_1,p_2\in(0,1)`$, by the argument in the proof of Corollary 6. Fix $`p_2`$ and let $`p_1\to0`$. The integrands are bounded, by $`\max(p_1/p_2,p_1'/p_2')`$ and $`\max(p_2,p_1p_2'/p_1')`$. The right side tends to $`0`$, because $`\kappa'\gt0`$. The left side tends to $`p_2\,\mathbb E\frac{\kappa}{p_2+\kappa p_2'}\gt0`$. This is a contradiction. $`\square`$

*Remark.* We used $`\rho`$ only on two families of product measures: $`\nu_t`$, and the measures with parameters in a compact subset of $`(0,1)^2`$. On both, the values of $`F`$ lie in a compact subset of $`\mathcal F^{\mathrm{prod}}`$. For a continuous $`\rho`$ this gives the boundedness that is needed, also if $`\mathcal F^{\mathrm{prod}}`$ is not compact. In the case of a norm, $`\varphi`$ is bounded on $`[0,1]`$.

## 7 Relation to earlier results, and what is open

- [LMP, Theorem 1.3] has, for each $`q\ge3`$ and $`d\ge2`$, a family of symmetric matrices for which the answer to Question 1 is negative, among them the ferromagnetic Potts model. Theorem 1 characterises all positive matrices, and includes Question 2 for continuous distances.
- For the antiferromagnetic Potts model, $`0\le\beta\lt1`$, the negative answer to Question 1 is in [AMR-2026-098](../potts-product-image-convexity/paper.md), with a shorter proof. Fixed fields with $`\varphi=\mathrm{id}`$ were excluded before in two records in Zenodo: for $`q=3`$, $`d=2`$, $`\beta=0`$ by He [H], and for $`\beta=0`$, $`q=d+1`$, $`d\ge2`$, and for $`q=3`$, $`d=2`$, $`0\lt\beta\lt1`$ by DannyExperiments [D].
- ANS-807 has: the trivial solution of Question 2 with $`\mathscr D=0`$; the solution with the discrete metric for positive $`A`$; the negative answer for the supremum norm with $`q=3`$, $`d=2`$, $`0\le\beta\lt1`$ and all potentials; the negative answer for some other norms at $`\beta=0`$; and Lemma 4 for the antiferromagnetic Potts model. It leaves open the case of an arbitrary continuous distance. The new parts here are the flow argument (Section 4), the elimination (Section 5) and the statement for all positive matrices.
- The results say that a reduction to trees with universal fields is impossible in this form. They do not say anything on spatial mixing or on the mixing of Glauber dynamics for these models. For example, they do not concern fields that depend on the input, or inequalities that are required only for a restricted class of inputs, such as laws with lower bounds for the marginals.
- *Inputs with full support.* Let $`A`$ be positive, let the fields be positive almost surely, and let $`\rho`$ be defined and continuous on $`\mathcal F\times\mathcal F`$, where $`\mathcal F`$ is the compact set of all $`F(\mu)`$; this is so if $`\mathscr D`$ and $`\varphi`$ are continuous. Then it is enough to have (2) for all $`\mu,\nu`$ with full support. Indeed, every $`\mu`$ is a limit of such measures, for fixed positive $`\Lambda`$ the terms in (2) are continuous in $`(\mu,\nu)`$, and $`\rho`$ is bounded, so (2) follows for all $`\mu,\nu`$ by dominated convergence. If $`\rho`$ is defined only on $`\mathcal F^{\mathrm{prod}}`$, one needs approximations whose outputs stay in $`\mathcal F^{\mathrm{prod}}`$; [ANS-837](../../reviews/ANS-837-codex-review-universal-fields.md) shows that they exist.
- *Open.* Matrices with zeros other than $`\beta=0`$; conditions on $`\rho`$ between continuity and measurability; a quantitative version for restricted inputs.

**Search.** On 2026-12-26 we searched DataCite for combinations of "external fields", "belief propagation", "strong spatial mixing", "Weitz", "multispin", "self-avoiding walk tree", "Potts" and "universal". Apart from [LMP], [H] and [D] we found nothing on these questions. The search was limited. We could not get the citation list of [LMP] from OpenAlex and did not read a thesis of one of its authors that may contain related material. ANS-837 found two more papers that cite [LMP], arXiv:2608.25491 and arXiv:2610.42059, and says that the passages it read do not contain this classification.

## 8 Checks

`programs/check.py` (output in `data/logs/check.txt`):

- (3) and (4) with rational arithmetic for 300 random cases with $`q\le4`$. The matrices have 2 to 5 rows.
- (6) for the fields of Section 2: it is the same for all rows in 200 of 200 random cases with two classes (control). With a third random row it is not in 200 of 200 cases.
- The equations of Corollary 6 are linear in $`P`$, $`Q`$ and the common values. For one $`v`$ and three vectors $`u`$ the linear system has no solution in all 12 random cases with three classes, $`q=2,3`$ (for $`q=2`$ with three rows, a rectangular $`A`$), for the matrix at the end of Section 5 and for two Potts matrices; it has solutions in all 12 control cases with two classes.
- The coefficients of the polynomial in Section 5.
- A simulation of the chain $`z_n`$ for the Potts model with $`q=3`$, $`d=2`$, $`\beta=0,\frac12,2`$ with 4,000 trajectories, $`\varepsilon=10^{-2},10^{-3},10^{-4}`$, and fields with $`\log\kappa`$ of Cauchy type, cut off at $`\pm300`$. We compare $`f(z_n)`$ with the value of $`f`$ at the mean of the end points. The mean distance decreases about like $`\sqrt\varepsilon`$, while $`f(z)`$ stays away from this value.

These checks do not replace the proofs.

**Review.** ANS-837 is a report of Codex on this text before the last corrections, with the proofs at hand. It finds Theorems 1 and 2, Proposition 3, Lemmas 4 and 5 and Corollary 6 correct, and found no counterexample. Codex also wrote its own program with exact arithmetic, among others for the formulas of Section 4 with fields between $`10^{-30}`$ and $`10^{30}`$ and for the linear equations of Corollary 6 for 16 matrices with three classes and 12 with at most two. After it we made these changes: the remark on inputs with full support in Section 7, whose first version did not say on which set $`\rho`$ is defined; the exact conditions on the potential in [LMP]; the qualifications in the abstract and below the table; what is in [D]; the description of the simulation; the two citing papers. The theorems and proofs were not changed. These changes were not reviewed.

**Who did what.** Lemma 4 (for the antiferromagnetic Potts model) and Proposition 3 are from ANS-807, by Codex. The rest is by Claude.

## References

- [D] DannyExperiments, *Equal belief-propagation images without universal fields*, Zenodo, 2026, doi:10.5281/zenodo.24722110.
- [H] Z. He, *Two obstructions to product-message representations in Potts belief propagation*, Zenodo, 2026, doi:10.5281/zenodo.24701498. Only the abstract was available to us.
- [LMP] K. Liu, N. Mani, F. Pernice, *Counterexamples to a Weitz-style reduction for multispin systems*, arXiv:2411.06541v2.
- [W] D. Weitz, *Counting independent sets up to the tree threshold*, STOC 2006.
