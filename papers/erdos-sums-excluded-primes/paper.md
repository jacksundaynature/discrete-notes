# Eventual monotonicity of Erdős sums with a thin set of excluded primes

2026-12-27 (version 1)

> **Status.** AMR-2026-291, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The exact computations in §5 are supplementary. A separate session of OpenAI Codex ([ANS-1613](../../reviews/ANS-1613-codex-review-AMR-2026-291.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer confirmed the expansion and independently reproduced the finite checks. The draft’s coefficient integral lemma lacked a measurability hypothesis. The revision requires measurable coefficients and proves continuity in both applications. Another separate OpenAI Codex session checked the repaired lemma, the expansion, the model error bound and the prime-block example. The publication edits were not reviewed again. Padhi proved the case excluding 2 and [predicted the leading coefficient](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/66775d21f051c38ba77456295ddcd3042ab5f81f) when 2 is retained. The unrestricted estimate of [Gorodetsky, Lichtman and Wong](https://arxiv.org/pdf/2303.08277#page=2) also gives eventual increase by comparison. Its error leaves the two lower coefficients undetermined. [Alexeev et al.](https://arxiv.org/pdf/2605.00301#page=3) treat sets of odd primes. No human has checked anything. There is no formal proof and no novelty claim.

## Abstract

We prove Padhi's Conjecture 7.1 [1, p. 20]. If the sum of $`(\log p)/p`$ over excluded primes converges, the Erdős sums eventually increase strictly when $`2`$ is retained and decrease strictly when it is excluded. With $`2`$ retained we compute the correction through order $`k2^{-k}`$. Separating the powers of $`2`$ leaves an analytic odd product. Its first variation contributes at linear order, while the exponential factor from the powers of $`2`$ produces both the quadratic and the logarithmic terms.

## 1. Statement and context

Let $`\mathcal P`$ be a set of primes with least member $`q`$ and complement $`\mathcal Q`$ among the primes. Assume
```math
\sum_{p\in\mathcal Q}\frac{\log p}{p}<\infty.
```
Write $`\Omega(n)`$ for the number of prime factors counted with multiplicity. With natural logarithms, put
```math
f_k^{\mathcal P}=
 \sum_{\substack{\Omega(n)=k\\p\mid n\ \Rightarrow\ p\in\mathcal P}}
 \frac1{n\log n}\quad(k\ge1),\qquad
 L=\prod_{p\in\mathcal Q}(1-1/p),\qquad a=\log 2.
```
These are the hypothesis (77) and the sums of [1, §7]. The question there is whether eventual increase is equivalent to $`q=2`$. The case $`q\ge3`$ is [1, Corollary 7.3]. For $`q=2`$, Padhi explains the pole at the end of §7, p. 25. Padhi predicted the leading coefficient in an earlier draft and removed the unproved reduction before submitting [1]. See [2].

Set $`\mathcal A=\mathcal P\setminus\{2\}`$ and define
```math
B(t,w)=t^{2w}\prod_{p\in\mathcal A}(1-2wp^{-1-t})^{-1}\quad(0<t\le1),
\qquad B_i(w)=\partial_t^i B(0,w)\quad(i=0,1)
```
by right limits. Put $`D=B_0(1)`$, $`U=B_0'(1)`$ and $`E=B_1(1)`$. Let $`\gamma`$ be Euler's constant.

**Theorem (proved).** For each fixed prime set satisfying the hypothesis above, as $`k\to\infty`$ we have the following expansions. If $`q=2`$, then
```math
\begin{aligned}
 f_k^{\mathcal P}
 &=L+2^{-k}\left(-\frac{aD}{4}k^2+aDk\log k+b_{\mathcal P}k+o(k)\right),\\
 D&=\frac14\prod_{p>2}\frac{(1-1/p)^2}{1-2/p}
                 \prod_{p\in\mathcal Q}(1-2/p)>0,\\
 b_{\mathcal P}&=\frac{E+aU}{2}+aD\left(\gamma+\log a-\frac54\right).
\end{aligned}
```
If $`q\ge3`$, then $`f_k^{\mathcal P}=L+2^{-k}(E/2+o(1))`$ with $`E>0`$. Consequently
```math
 f_{k+1}^{\mathcal P}-f_k^{\mathcal P}\sim
 \begin{cases}
 (aD/8)k^2 2^{-k} & q=2,\\
 -(E/4)2^{-k} & q\ge3 .
 \end{cases}
```

Gorodetsky, Lichtman and Wong [3, Theorems 1.2–1.3] give the unrestricted quadratic term with error $`O(k\log(k+1)2^{-k})`$ and an expansion after excluding an initial segment of primes through at least $`2`$. Their unrestricted estimate leaves both lower coefficients above undetermined. Removing an arbitrary set of odd primes also changes the logarithm in each summand upon factoring out divisors. Padhi's interior estimate requires a coefficient circle of radius greater than $`2`$ in the original variable. We follow the separation of powers of two in [3, §3, (3.1)–(3.2)] and [1, §§4–5]. Our circle is for the odd factor alone. The first moment estimate in §2 lets us replace the nonlinear remainder by one scalar integral with scaled error of order at most the square of a logarithm. For eventual increase alone, one can also transfer the unrestricted estimate of [3] by replacing the excluded Euler factors by their values at $`s=1`$. The resulting error is $`O_{\mathcal P}(k2^{-k})`$, as follows from the first-variation bound in §§2–3 applied to the difference of the two regular factors. This comparison retains the $`O(k\log(k+1)2^{-k})`$ uncertainty of [3].

For example, deleting only $`3`$ gives $`L=2/3`$ and one third of the unrestricted quadratic coefficient. An infinite example deletes the primes of indices $`2^r`$ for $`r\ge2`$, numbering from $`1`$. The thinness sum is at most $`a\sum_{r\ge2}r2^{-r}=3a/2`$ since $`p_{2^r}\ge2^r`$ and $`(\log x)/x`$ decreases for $`x\ge4`$.

## 2. Removing the factor at two

Fix $`1<R<3/2`$. With $`s=1+t`$,
```math
 B(t,w)=(t\zeta(1+t))^{2w}
 \prod_{p\in\mathcal A}\frac{(1-p^{-s})^{2w}}{1-2wp^{-s}}
 \prod_{p\notin\mathcal A}(1-p^{-s})^{2w}.
```
All positive bases use real logarithms. On $`|w|\le R`$ the first product has local logarithms
$`\sum_{\nu\ge2}((2w)^\nu-2w)p^{-\nu s}/\nu`$. Since $`2R<3`$, these and their first $`t`$-derivatives are bounded by $`O_R(p^{-2})`$ and $`O_R(p^{-2}\log p)`$. For the second product the bounds are $`O_R(1/p)`$ and $`O_R((\log p)/p)`$, summable by hypothesis. Also
```math
 \zeta(1+t)-1/t=\sum_{n\ge1}\left(n^{-1-t}-\int_n^{n+1}x^{-1-t}\,dx\right).
```
Both the summands and their first derivatives are $`O((1+\log(n+1))/n^2)`$ on $`[0,1]`$ by differentiation in $`x`$. The sum at zero is $`\gamma`$. Thus $`t\zeta(1+t)`$ extends with value one and derivative $`\gamma`$. The factored product and its derivative extend continuously to the closed cylinder and are analytic in $`w`$ on any such disc. In particular,
```math
 B(t,w)=B_0(w)+tK_t(w),\qquad K_t\longrightarrow B_1
```
uniformly there. Indeed, $`K_t(w)=\int_0^1\partial_t B(ut,w)\,du`$ extends continuously to $`t=0`$ by uniform continuity of the derivative. Substitution gives $`B_0(1/2)=\prod_{p\notin\mathcal A}(1-1/p)`$ and
```math
 D=\frac14\prod_{p>2}\frac{(1-1/p)^2}{1-2/p}
       \prod_{p>2,\ p\notin\mathcal A}(1-2/p)>0
```
by absolute convergence of the logarithms. In particular the factors for retained odd primes at $`w=1`$ are $`1+1/(p(p-2))`$. The same convergence argument gives $`L>0`$.

Set $`F_k=2^kf_k^{\mathcal P}`$. Integrate $`n^{-1-t}`$ over $`0<t<\infty`$ and use Tonelli and unique factorization. In the scaled generating product the factor for $`2`$, if present, is $`(1-we^{-at})^{-1}`$. Thus
```math
 F_k=\int_0^1\sum_{m=0}^k e^{-a(k-m)t}
 [w^m]\big(t^{-2w}B(t,w)\big)\,dt+O(1/k)
```
when $`2`$ is retained. Otherwise use only $`m=k`$. The index $`m=0`$ includes the pure power of two. The omitted integral is bounded by
$`2^k\sum_{n\ge2^k}1/(n^2\log n)\le 2^k/((2^k-1)ak)`$. At zero the bounded coefficients of the regular factor and the exponential series for the singular factor bound each fixed coefficient by a polynomial in $`\log(1/t)`$, proving convergence.

**Coefficient integral lemma.** For $`0<t\le1`$ let $`V_t(w)`$ be analytic on a neighborhood of $`|w|\le R`$, uniformly bounded by $`M`$ on that disc, with each coefficient $`[w^i]V_t`$ Lebesgue measurable in $`t`$. Both families used below, $`V_t=B_0`$ and $`V_t=K_t`$, have continuous coefficients by Cauchy's formula on $`|w|=R`$ and the joint continuity just proved. Write
```math
 c_m(t,V_t)=[w^m]t^{2-2w}V_t(w)
  =\sum_{i=0}^m [w^i]V_t(w)\ e^{-y}\frac{y^{m-i}}{(m-i)!},
 \qquad y=2\log(1/t).
```
This finite sum is measurable. Cauchy's estimate bounds the coefficients of $`V_t`$ by $`MR^{-i}`$. For fixed $`i`$ the weights over $`m\ge i`$ sum to one and their sum weighted by $`m`$ is $`i+y`$. Summing the bounds over $`i`$ gives
```math
 \sum_{m\ge0}|c_m|\ll_R M,\qquad
 \sum_{m\ge0}m|c_m|\ll_R M(1+y).
```
The substitution $`dt/t=-dy/2`$ gives integral $`1/2`$ for each weight against $`dt/t`$ on $`(0,1)`$, since successive integrations by parts give $`\int_0^\infty e^{-y}y^j\,dy=j!`$. Hence $`\int_0^1|c_m|\,dt/t\le M/(2(1-1/R))`$. If $`V_t\to V_0`$ uniformly on the disc as $`t\downarrow0`$, then
```math
 \int_0^1 c_m(t,V_t)\,\frac{dt}{t}\longrightarrow V_0(1)/2.
```
Indeed for constant $`V_0`$ this integral is half its coefficient sum through degree $`m`$, which tends to $`V_0(1)/2`$ by absolute convergence since $`R>1`$. For $`V_t-V_0`$ on $`(0,\delta)`$, apply the same absolute integral estimate with $`M`$ replaced by the supremum of the difference there on the disc. On $`[\delta,1]`$, Cauchy's estimate bounds the absolute coefficient of the difference after multiplication by $`t^{2-2w}`$ by $`2M\delta^{2-2R}R^{-m}`$. Its integral is at most this bound times $`\log(1/\delta)`$. Take $`m\to\infty`$ and then $`\delta\downarrow0`$.

## 3. The effect of retaining two

Assume $`q=2`$. The term $`tK_t`$ contributes
```math
 \int_0^1\sum_{m=0}^k e^{-a(k-m)t} c_m(t,K_t)\,\frac{dt}{t}
 =\frac E2 k+o(k).
```
Indeed, replacing the exponentials by one costs $`O(\int_0^1\min(akt,1)\,dt/t)=O(\log(k+1))`$ by the absolute sum bound. The integral limit in §2 and Cesàro averaging give the assertion. In particular, thinness supplies the one derivative needed here even for infinitely many exclusions.

For $`B_0`$ separate the constant, linear and remaining parts of the exponential. Termwise integration of logarithmic monomials gives
```math
 \int_0^1 t^r[w^m]t^{-2w}B_0(w)\,dt
 =[w^m]\frac{B_0(w)}{r+1-2w}\qquad(r\ge0).
```
This identity also follows by integrating on a sufficiently small circle about zero. For $`r=0`$ sum over $`m\le k`$, and for $`r=1`$ weight by $`-a(k-m)`$. The two contributions are respectively
```math
\begin{aligned}
 [w^k]\frac{B_0(w)}{(1-w)(1-2w)}
 &= 2^k L-D+O(R^{-k}),\\
 -\frac a2[w^k]\frac{w B_0(w)}{(1-w)^3}
 &=-\frac{aD}{4}k(k+1)+\frac{aU}{2}k+O(1).
\end{aligned}
```
In the first line subtract $`2B_0(1/2)/(1-2w)-D/(1-w)`$ and apply Cauchy's bound, using $`2B_0(1/2)=L`$. In the second line use $`B_0(w)=D-U(1-w)+(1-w)^2V(w)`$ with analytic $`V`$. The partial sums of its coefficients are bounded.

**The nonlinear remainder.** Define $`\rho(x)=e^{-x}-1+x`$ on $`x\ge0`$ and zero on $`x<0`$. Its derivative is continuous and lies between zero and $`\min(x,1)`$ for $`x\ge0`$. For every $`m\ge0`$,
```math
 0\le\rho(akt)-\rho(a(k-m)t)\le amt\min(akt,1).
```
Thanks to the extension, we can include all $`m>k`$ before replacing the argument. The first moment bound in §2 shows that
```math
\begin{aligned}
 \int_0^1\sum_{m=0}^k c_m(t,B_0)\rho(a(k-m)t)\frac{dt}{t^2}
 &=D I(ak)+O(1+\log^2(k+1)),\\
 I(x)&=\int_0^1 \rho(xt)\frac{dt}{t^2}.
\end{aligned}
```
Indeed the error is bounded by a constant times
$`\int_0^1\min(akt,1)(1+\log(1/t))\,dt/t`$, split at $`1/(ak)`$ for $`ak\ge1`$. The coefficient sum at $`w=1`$ is $`D`$, and $`\rho(x)\le x^2/2`$ for $`x\ge0`$ ensures integrability.

Integration by parts gives
```math
 I(x)=xJ(x)-\rho(x),\qquad J(x)=\int_0^x\frac{1-e^{-u}}u\,du.
```
For integers $`n\ge2`$, integrate a geometric sum to write the harmonic number $`H_n`$ as $`\int_0^1(1-(1-v)^n)\,dv/v`$. Thus
```math
 0<H_n-J(n)=\int_0^1\frac{e^{-nv}-(1-v)^n}{v}\,dv
 \le\frac n2\int_0^\infty v e^{-(n-1)v}\,dv=\frac{n}{2(n-1)^2}.
```
Here we used the difference of two $`n`$-th powers and $`0\le e^{-v}-(1-v)\le v^2/2`$ on $`[0,1]`$. Squeezing between consecutive integers by monotonicity gives $`J(x)=\log x+\gamma+o(1)`$. Consequently
```math
 D I(ak)=aDk(\log k+\log a+\gamma-1)+o(k).
```
Adding the first variation, the two coefficient expressions and this remainder proves the expansion. In particular the scaled quadratic term comes from the linear loss in the power of two. The integral remainder repairs that approximation at order $`k\log k`$.

## 4. The odd case

Here only degree $`m=k`$ occurs. The same integration at $`r=0`$ gives
$`[w^k]B_0(w)/(1-2w)=2^kL+O(R^{-k})`$ since $`B_0(1/2)=L`$. The integral with $`K_t`$ tends to $`E/2`$ by §2. To see its sign, differentiate the factored product to get
```math
 \frac{E}{2D}
 =\gamma+\sum_{p\notin\mathcal A}\frac{\log p}{p-1}
  -\sum_{p\in\mathcal A}\frac{\log p}{(p-1)(p-2)}
 \ge\gamma+a-\sum_{p>2}\frac{\log p}{(p-1)(p-2)} .
```
This derivative formula applies to the odd factor in both cases. Separate $`3,5`$ and majorize the rest by all odd integers starting at $`7`$. The function $`(\log x)/(x-2)^2`$ decreases for $`x\ge5`$, so the last sum is bounded by
```math
 \frac{\log3}{2}+\frac{\log5}{12}+
 \frac12\int_5^\infty\frac{\log x}{(x-2)^2}\,dx
 \le\frac{\log3}{2}+\frac{\log5}{4}+\frac16 .
```
Integrate by parts and use $`1/(x(x-2))\le1/(x-2)^2`$. Since $`H_n-\log(n+1)`$ increases to $`\gamma`$ by integral comparison, taking $`n=3`$ gives
$`E/(2D)\ge5/3-(\log720)/4>0`$. For the strict inequality, $`e>27/10`$ and $`e^{2/3}>17/9`$ by positive Taylor terms, and $`27^6\cdot17>720\cdot9\cdot10^6`$.

In both cases $`d_k=f_k^{\mathcal P}-L`$ is asymptotic to a nonzero constant times $`k^j2^{-k}`$, with $`j=2`$ for $`q=2`$ and $`j=0`$ for $`q\ge3`$. Hence $`d_{k+1}/d_k\to1/2`$ and $`d_{k+1}-d_k\sim-d_k/2`$. This proves the signed differences in §1 and the equivalence under (77).

## 5. Exact finite checks

**Computed.** The proof is analytic. Both programs use rational or integer arithmetic. Their finite tests are illustrative.

- [Euler products](programs/check_products.py) compares exponent vectors with successive division by linear factors for every subset of the first five primes, exponents $`s=2,3,4`$ and degrees $`0`$ through $`9`$. All 960 coefficients agree. Removing the pure power of two fails in 432 applicable cases. The critical product agrees in 32 cases, and setting the deletion multiplier to one fails in all 30 cases with an odd deletion. The program also checks the harmonic comparison at $`v=i/20`$, $`1\le i\le20`$, $`2\le n\le20`$ using Taylor bounds. All 380 reversed signs fail. The degree-20 exponential lower sum at $`20/3`$ exceeds 720, while degree 8 falls short.
- [Model integral](programs/check_integral.py) takes $`B(t,w)=1+w+t`$ and $`a=1`$ in the integral on $`(0,1)`$ in §2. It bounds the exponential by its Taylor polynomials of degrees $`4k-1,4k`$ for $`k=8,16,32,64,128`$. The coefficient weights are nonnegative. Integrating $`t^r(2\log(1/t))^i/i!`$ gives $`2^i/(r+1)^{i+1}`$. Both endpoints give the same floor for the deficit from $`3\cdot2^k`$. Let $`M_r`$ denote the integrated moment of $`((k-m)t)^r`$ before division by $`r!`$, with $`0^0=1`$. The program checks
```math
 M_0=3\cdot2^k-2+(k+1)/2,\qquad
 M_1=k^2/2+k-2+2(2/3)^k.
```
For the comparison with $`M_0-k^2/2+2I(k)`$, only $`B_0=1+w`$ incurs the linear loss $`k^2/2`$. Its first moment is $`1+4\log(1/t)`$. The remaining factor $`K_t=1`$ has absolute coefficient sum one after multiplication by $`t^{2-2w}`$, so replacing its exponential by one costs at most the integral of $`\min(kt,1)`$ against $`dt/t`$. Thus the program's looser bound for the total error is valid:
```math
 \int_0^1\min(kt,1)(3+4\log(1/t))\,\frac{dt}{t}
 =7+7\log k+2\log^2 k.
```
The program bounds $`\log k`$ by the bit length of $`k`$ and encloses $`I(k)`$ by integrating the same Taylor bounds after removing the constant and linear terms. Reversing the remainder sign fails in all five cases.

The [saved outputs](output/) cover these finite ranges only. The model integral does not evaluate the infinite prime sums. No numerical result enters the proof.

## 6. Sources and limits

1. Jaideep Sai Padhi, [*Monotonicity of Erdős sums*](https://arxiv.org/pdf/2611.11418#page=20), v1, §7, pp. 20–25. The [submission history](https://arxiv.org/abs/2611.11418) lists v1 dated 8 November 2026. Theorems 1.1 and 1.2 give unrestricted increase from index six and odd decrease at every index.
2. Jaideep Sai Padhi’s [22 October 2026 draft](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/736ac0abb65978b4d50c07aeac8bc82c8689c0df) identified the ratio $`\prod_{p\in\mathcal Q}(1-2/p)`$ at the critical point. His [5 November draft](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/3a95ba199c89abd6ec20a46039faa7c152aacbec) proposed a reduction to a prime-independent integral. A [correction later that day](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/2aa0b4713bee001aad3b6e7d8583ababee39ae8c) revised the error from freezing the numerator at $`s=1`$. The [7 November deletion](https://github.com/jaideepsaipadhi/erdos-sums-almost-primes/commit/66775d21f051c38ba77456295ddcd3042ab5f81f) records the predicted coefficient $`-(\log 2)d\prod_{p\in\mathcal Q}(1-2/p)/4`$, where $`d`$ is the unrestricted value of $`D`$. The deleted text identifies both the freezing estimate and the scalar asymptotic as unproved. Section 3 below derives the expansion directly.

3. O. Gorodetsky, J. D. Lichtman and M. D. Wong, [*On Erdős sums of almost primes*](https://arxiv.org/pdf/2303.08277#page=2), Theorems 1.2 and 1.3.
4. B. Alexeev et al., [*Primitive sets and von Mangoldt chains*](https://arxiv.org/pdf/2605.00301#page=3), Theorem 1.3 and Remarks 6.2–6.3 on the restriction to odd primes.

**Scope of checking.** For this revision we read the statement of Conjecture 7.1 and the discussion of the pole in [1], and consulted the statements in [3] and [4]. We did not audit their proofs, interval certificates or other versions, repeat the earlier literature search, or evaluate the infinite prime sums numerically.

**Open here.** The argument gives no explicit onset for general prime sets. Whether the equivalence holds assuming only $`\sum_{p\in\mathcal Q}1/p<\infty`$ is left open here.

**Limitation of the proof.** The weaker condition can destroy the finite derivative in §2. The prime reciprocal sum diverges because $`\prod_{p\le N}(1-1/p)^{-1}\ge H_N`$ and $`-\log(1-1/p)\le2/p`$. For each $`j\ge1`$ start beyond all preceding blocks and beyond $`\exp(2^j)`$. Take consecutive primes until their sum of $`(\log p)/p`$ first reaches one. This happens after finitely many terms by divergence, and the sum is at most two since each term is less than one. The union $`\mathcal Q`$ has reciprocal sum at most $`\sum_{j\ge1}2^{1-j}`$ and infinite weighted sum. At $`w=1`$ the logarithm of the excluded-prime product is continuous at zero by the reciprocal bound. Its derivative for $`t>0`$ is $`2\sum_{p\notin\mathcal A}(\log p)/(p^{1+t}-1)`$, by uniform convergence away from zero. This tends to infinity by monotone convergence. The remaining logarithmic derivatives stay bounded by §2. Since $`B_0(1)>0`$, the mean value theorem gives $`(B(t,1)-B_0(1))/t\to+\infty`$ as $`t\downarrow0`$.

## Changes

- 2026-12-27 (version 1). The draft's §2 lemma assumed only boundedness and analyticity in $`w`$. This leaves a gap. For a nonmeasurable subset $`S`$ of $`[1/2,3/4]`$, the constant function $`V_t(w)=\mathbf1_S(t)`$ tends uniformly to zero as $`t\downarrow0`$, yet $`c_0=t^2\mathbf1_S(t)`$ is nonmeasurable. We required measurable coefficients, proved continuity in both applications and detailed the integral limit. The theorem and all its coefficients are unchanged.
- Clarified the two error contributions in the finite model and the scope of the source checks. Added a prime-block example showing why the weaker condition can lose the derivative. The programs and reference outputs are unchanged.
