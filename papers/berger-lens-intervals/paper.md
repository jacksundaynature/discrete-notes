# Sharp parameter intervals for zero-holonomy lenses in Berger spheres

2026-12-27 (version 1)

> **Status.** AMR-2026-336, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Computer-assisted quadrature, root finding and rational arithmetic are supplementary checks. Nothing in Lean. A separate OpenAI Codex session ([ANS-1821](../../reviews/ANS-1821-codex-review-AMR-2026-336.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer reproduced the saved output and independently checked the six signs, three examples, limiting coefficient and five scaled widths. The reviewer also tested the profile equations at 72 parameter triples and the amplitude criterion at 1,640 triples. The overlap reviewer independently computed four examples and the limiting coefficient. No proof repair was required. The publication edits were not reviewed again. [Liu and Ma](https://arxiv.org/pdf/2609.23484v1#page=3) proved existence at sufficiently large mean curvature for each fixed metric with κ > 8τ₀² and certified one example. [Torralbo](https://arxiv.org/pdf/0911.5128#page=8) gave the period and a rational closure criterion. [Bueno](https://webs.um.es/jabueno/miwiki/lib/exe/fetch.php?media=delaunayberger.pdf)’s description of self-intersecting nodoids conflicts with Liu and Ma’s example, as they explain in [Remark 8.1](https://arxiv.org/html/2609.23484v1#S8). [Käse and Torralbo](https://arxiv.org/pdf/2412.16070) distinguish [pitch-zero rotations](https://arxiv.org/abs/2203.10968) from the screw motions in their tube classification. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

Liu and Ma [1, p. 3, Scope] ask for the exact parameters for zero-holonomy embedded lenses. For each positive normalized mean curvature we obtain one open interval of metric parameters for embeddedness and a strictly smaller interval for containment in an open hemisphere. Both have the same upper endpoint, where the energy leaves the admissible family. The holonomy is strictly decreasing in the radial parameter by a positive integral formula for its negative derivative. A separate estimate controls angular amplitude at both geometric thresholds. These arguments give uniqueness, finite examples and the leading width of the hemispherical interval at small mean curvature.

## 1. Classification

Write $`\kappa>0`$, $`\tau_0\ne0`$ for the original metric parameters and $`H`$ for signed mean curvature. Put

```math
h=2|H|/\sqrt\kappa,\qquad \tau=2|\tau_0|/\sqrt\kappa,\qquad T=\tau^2.
```

We use the rotations $`(z,w)\mapsto(z,e^{i\beta}w)`$ on the underlying unit three-sphere in $`\mathbb C^2`$. A lens here comes from a nonconstant interior radial oscillation with zero real advance of $`\arg z`$ over one period. We distinguish simplicity modulo $`2\pi`$ from the extra requirement of lying in some open Euclidean hemisphere, as defined in [1, Definition 2.3].

**Theorem.** For every $`h>0`$ there are cutoffs

```math
0<L_\pi(h)<L_{\pi/2}(h)<U(h)<1/\sqrt2 .
```

| Property | Exact range |
|---|---|
| Zero angular advance | $`0<\tau<U(h)`$ |
| Embedded lens | $`L_\pi(h)<\tau<U(h)`$ |
| Embedded lens in an open hemisphere | $`L_{\pi/2}(h)<\tau<U(h)`$ |

The energy at zero advance is unique. The equations in Sections 4 and 5 define the cutoffs by definite integrals with unique scalar crossings. There is no lens at $`h=0`$. The upper cutoff increases strictly and continuously from zero to $`1/\sqrt2`$. Thus $`\kappa\le8\tau_0^2`$ excludes all these lenses. For each fixed $`\kappa>8\tau_0^2`$ every sufficiently large $`|H|`$ gives a hemispherical lens, recovering [1, Theorem 1.1]. Each fixed metric excludes sufficiently small $`|H|`$, while every positive $`h`$ works for some metric.

For $`C=\pi/2,\pi`$, as $`h\to\infty`$ we have $`hL_C(h)\to1/(2C)`$. As $`h\downarrow0`$,

```math
U\sim\frac{2h}{\pi}\log(1/h),\qquad L_\pi\sim U/3,\qquad
U-L_{\pi/2}\sim 2b^2 U^3,
\qquad
(2b^2-1)\,\mathrm{arsinh}\, b=3b\sqrt{1+b^2},
```

where $`b`$ is the unique positive solution. In particular $`2b^2>12`$.

The question in Scope concerns this construction. Question 1.3 of [1] allows other embedded surfaces and remains outside the theorem.

## 2. Profile and geometry

Write $`(z,w)=(\cos\rho\,e^{i\alpha},\sin\rho\,e^{i\beta})`$, $`t=\sin^2\rho`$, $`f=t(1-t)`$, $`J=1-t+Tt`$. In [1, (2.1)] the metric is $`4/\kappa`$ times

```math
d\rho^2+(1-t)d\alpha^2+t\,d\beta^2+(T-1)((1-t)d\alpha+t\,d\beta)^2 .
```

Removing the factor multiplies mean curvature by $`2/\sqrt\kappa`$, and reversing orientation changes its sign. We take half the trace with second form $`\langle\nabla_XY,N\rangle`$.

Here is a derivation of the quadrature in [1, (3.1)–(3.7)]. On $`0<t<1`$ the angular determinant is $`Tf`$ and the volume density in $`(t,\alpha,\beta)`$ is $`\tau/2`$. Taking the Gram determinant of the profile velocity and the rotation field gives the area integrand per unit rotation angle, with dots for differentiation in a profile parameter $`u`$,

```math
\mathcal L=\sqrt{\frac{J}{4(1-t)}\dot t^2+Tf\dot\alpha^2}.
```

Choose the normal to the left of the directed profile in the quotient oriented by $`dt\wedge d\alpha`$. A variation $`\delta\alpha`$ has normal component times area density $`(\tau/2)\dot t\,\delta\alpha`$ by the volume determinant. Equating the integrated variation of $`\mathcal L`$ to $`-2h`$ times the integrated normal speed against area, then integrating by parts, gives $`\frac{d}{du}(Tf\dot\alpha/\mathcal L)=\tau h\dot t`$ for CMC, and conversely on each monotone branch, since there this variation tests arbitrary normal speeds. By continuity this suffices at isolated turns. Thus $`\tau f\dot\alpha/\mathcal L=e+ht`$ with constant $`e`$. A zero advance requires both signs, since identically zero gives only a radial arc. This excludes $`h=0`$ and forces $`e=-ha`$, $`0<a<1`$. A constant-radius regular profile has nonzero angular speed.

Set $`d=1-a`$, $`P=f-h^2(t-a)^2`$ and $`R=\sqrt{J/t}/(1-t)`$. The signs at $`0,a,1`$ give two simple roots $`0<t_1<a<t_2<1`$. On the increasing branch,

```math
\frac{d\alpha}{dt}=\frac{h(t-a)R(t)}{2\tau\sqrt P}.
```

On the return branch the derivative changes sign. Indeed with $`m=(1+2ah^2)/(2(1+h^2))`$, $`\ell=\sqrt{1+4h^2ad}/(2(1+h^2))`$, take $`t=m-\ell\cos u`$ and $`d\alpha/du=h(t-a)R(t)/(2\tau\sqrt{1+h^2})`$ for a full cycle. This is smooth and regular even at the two turns. The first integral holds there by continuity.

Let $`B_-,B_+`$ be the unsigned changes before and after $`t=a`$ on the increasing branch. The full advance is $`D/\tau`$, where $`D=2\tau(B_+-B_-)`$. At a zero, start at angle zero at the lower turn. The outgoing graph falls to $`-B_+`$ and returns to zero, and the returning graph is its negative. Hence they meet modulo $`2\pi`$ in the interior exactly if $`B_+\ge\pi`$. Even at equality the two arcs are distinct nearby. Below this threshold the closed profile is simple, and taking its product with the free rotation circle is an injective immersion of a compact torus, hence an embedding. Averaging a strictly positive Euclidean scalar product with a pole over each rotation circle leaves a strict half-plane condition on $`z`$. Its modulus is positive and the lifted arguments fill $`[-B_+,B_+]`$, so this holds exactly for $`B_+<\pi/2`$, when pole $`(1,0)`$ works. This proves necessity as well as the sufficiency used in [1, Proposition 4.1].

For fixed endpoints of integration use $`Y=h(t-a)/\sqrt f`$. In terms of $`s=\sqrt{t/(1-t)}`$ we have $`Y=h(ds-a/s)`$ and $`dY/d\log s=\sqrt{Y^2+4h^2ad}`$. For $`0\le x\le\pi/2`$ put

```math
y=\sin x,\quad p=2h\sqrt{ad},\quad r=\sqrt{y^2+p^2},\quad z_0=y/r,\qquad
t_\pm=\frac{2ah^2+y^2\pm yr}{2(h^2+y^2)},\quad F(t)=\sqrt{tJ(t)}.
```

Solving at $`Y=\pm y`$ and using $`dt=2f\,d\log s`$ gives

```math
B_\pm=\frac1\tau\int_0^{\pi/2}z_0 F(t_\pm)\,dx,\qquad
\sqrt{(1-t_+)/t_+}=\frac{2hd}{r+y},\quad
\sqrt{t_-/(1-t_-)}=\frac{2ha}{r+y}.
```

## 3. A strictly decreasing period

For fixed $`h,\tau>0`$ we claim

```math
D_a=-h\int_T^\infty
\frac{\sqrt{x-T}}{[x+h^2(1-a+ax)^2]^{3/2}}\,dx<0.
```

In fact, with $`w=(1-t)/t`$, use $`\sqrt{T+w}-\sqrt T=\pi^{-1}\int_0^\infty \sqrt v\,[(v+T)^{-1}-(v+T+w)^{-1}]\,dv`$ (substitute $`v=s^2`$ and integrate the two simple fractions). Dividing by $`1-t`$ gives

```math
R(t)=\frac{\tau}{1-t}+\int_T^\infty\frac{\sqrt{x-T}}{\pi x}\frac{dx}{1+(x-1)t}.
```

Write $`c=h/\sqrt{1+h^2}`$ and average $`t=m-\ell\cos u`$ uniformly over $`[0,\pi]`$, denoting this by $`E`$. Then $`D/\pi=cE[(t-a)R]`$. For a positive affine denominator $`A+Bt`$, substituting $`\tan(u/2)`$ gives its mean reciprocal as the reciprocal geometric mean of its endpoint values. With $`j=1-a+ax`$ the product of the endpoint values of $`1+(x-1)t`$ is $`(x+h^2j^2)/(1+h^2)`$ by the root sum and product. Thus

```math
cE\frac{t-a}{1-t}=1-c,\qquad
cE\frac{t-a}{1+(x-1)t}=\frac{c-hj/\sqrt{x+h^2j^2}}{x-1}.
```

The second quotient extends continuously at one. Its derivative in $`a`$ is $`-hx/(x+h^2j^2)^{3/2}`$, giving the claim. Indeed the original weighted kernel is absolutely integrable with tail $`O(x^{-3/2})`$ on compact interior energy intervals. After averaging, the weighted derivative has tail $`O(x^{-5/2})`$ uniformly for $`a`$ bounded away from zero up to one, and is bounded on finite intervals starting at $`T>0`$. This also permits integration of the derivative up to the limiting energy.

Pairing the two signs gives

```math
F(t_+)^2-F(t_-)^2=(t_+-t_-)
\frac{h^2[1-2a(1-T)]+Ty^2}{h^2+y^2}.
```

For $`T\ge1/2`$ this is positive for $`y>0`$. Otherwise a zero requires both signs, so

```math
\frac1{2(1-T)}<a<\frac{1+T/h^2}{2(1-T)}.
```

For each $`1/2<a<1`$, the continued $`D`$ is negative at $`T=0`$ by pairing, positive at $`T=1/2`$. Increasing $`T`$ strictly increases the ratio of new to old $`R`$ as a function of $`t`$, by squaring. Subtract the ratio at $`a`$ from this ratio inside the signed average. Multiplication by $`t-a`$ makes the difference positive almost everywhere. Thus a zero becomes positive, and stays positive for every larger $`T`$. There is a unique root $`\tau=\sigma_h(a)`$ and it increases strictly with $`a`$ by the derivative formula. Strict crossing and continuity give continuity of this inverse.


## 4. Endpoint and dependence on curvature

At $`a\uparrow1`$ the paired integrands converge for $`y>0`$ and are bounded by $`\max(1,\tau)/\tau`$. Since $`t_+\to1`$ and $`t_-\to h^2/(h^2+y^2)`$,

```math
B_+(1,\tau)=\pi/2,\qquad
\tau B_-(1,\tau)=h I_h(\tau),\qquad
I_h(\tau)=\int_0^{\pi/2}\frac{\sqrt{h^2\tau^2+\sin^2 x}}{h^2+\sin^2 x}\,dx .
```

In particular the upper cutoff is the unique solution

```math
\pi U=2h I_h(U).
```

Indeed $`B_-(1,\tau)`$ decreases strictly from infinity and is below $`\pi/2`$ at $`T=1/2`$ by the paired sign formula at one. The limiting value $`D(1,\tau)=\pi\tau-2hI_h(\tau)`$ must be strictly negative for an interior zero, and this suffices since $`D(1/2,\tau)>0`$. At the limiting energy the polynomial has $`t_2=1`$. Consequently $`\sigma_h`$ has range $`(0,U)`$, with limits zero and $`U`$ in increasing order. The endpoint equation gives continuity in $`h`$ by strict crossing.

To compare different $`h`$ let $`P_0=1/(1+h^2)`$, $`K=(1-T)/T`$, and define

```math
g(v)=\frac{\sqrt{(1-v)(1+Kv)}-1}{v},\qquad g(0)=(K-1)/2 .
```

Take the arcsine probability law $`d\mu=du/(\pi\sqrt{u(1-u)})`$ on $`(0,1)`$, and let $`\nu`$ be its tilt by $`u/(1-P_0u)`$, normalized to mass one. For $`0<T<1/2`$ we have

```math
\tau<U(h)\quad\Longleftrightarrow\quad E_\nu g(P_0u)>0 .
```

In fact at $`a=1`$ on the negative branch $`P=(1-t)((1+h^2)t-h^2)`$. Substitution of $`t=1-P_0u`$ gives $`2B_-(1,\tau)/\pi=cE_\mu[\sqrt{(1-v)(1+Kv)}/(1-v)]`$ with $`v=P_0u`$. This endpoint substitution agrees with the paired limit by $`t=h^2/(h^2+y^2)`$. Subtract $`1=cE_\mu[1/(1-v)]`$ to get the test.

The square root is strictly concave, so its secant slope $`g`$ strictly decreases. Increasing $`P_0`$ decreases the integrand and tilts the measure by an increasing likelihood ratio, which further decreases its mean. Indeed the covariance of an increasing and a decreasing function is nonpositive by averaging the product of their differences on two independent samples. At $`P_0\downarrow0`$ the mean tends to $`(K-1)/2>0`$. At $`P_0\uparrow1`$ the normalizer $`(1/c-1)/P_0`$ diverges while the mass before each $`1-\epsilon`$ stays bounded, so the mean tends to $`g(1)=-1`$. The mean is continuous in the interior by local domination. Thus each such $`\tau`$ has exactly one equality in $`h`$, with strict existence above it. This proves strict increase of $`U`$ and both endpoint limits.

## 5. The two lower cutoffs

At fixed $`h,\tau`$ we show that $`B_+`$ decreases in $`a`$ wherever $`B_+\ge\pi/2`$ and $`1/2\le a<1`$. Put

```math
s_0=2a-1,\quad k=(1+p^2)^{-1/2},\quad q^2=d/a,\quad
\lambda=q^2/T,\quad v=\frac{2hd}{r+y},\quad
v^2=q^2\frac{1-z_0}{1+z_0}.
```

The integrand is $`G=z_0\sqrt{1+v^2/T}/(1+v^2)`$. Since $`0\le z_0\le k<1`$, the tangent bound for the square root gives

```math
B_+\le\int z_0\,dx+\frac{\lambda k}{2(1+k)}\int(1-z_0)\,dx.
```

Thus $`B_+\ge\pi/2`$ forces $`\lambda\ge2(1+k)/k`$. For $`x>0`$ we have $`2ad(\log z_0)_a=s_0(1-z_0^2)`$ and $`2ad(\log v)_a=-(1+s_0z_0)`$. Using $`1+v^2=(1+s_0z_0)/(a(1+z_0))`$ yields

```math
2ad\,G_a=\frac{a z_0(1-z_0)}{\sqrt{1+v^2/T}}\,[1-(\lambda-1)z_0].
```

The derivative extends continuously at the lower integration endpoint and is bounded locally uniformly for interior $`a`$. Substitution $`y=pz_0/\sqrt{1-z_0^2}`$ gives the bracket at $`z=z_0`$ the weight, up to a positive factor,

```math
\frac{z}{1+z}\,
\frac1{\sqrt{(1-z)(1+z+\lambda(1-z))}}\,
\frac1{\sqrt{1-z^2/k^2}}\qquad (0<z<k).
```

All factors increase for $`\lambda>1`$. The weight is integrable, with mean coordinate strictly above $`k/2`$ by pairing $`z`$ and $`k-z`$. As $`(\lambda-1)k/2>1`$ under the necessary bound, the derivative integrates to a strictly negative number.

Now $`B_+`$ decreases strictly in $`\tau`$ at fixed $`a`$ by the formula for $`G`$. Along $`\tau=\sigma_h(a)`$ this reinforces every downward crossing of $`C\ge\pi/2`$: at equality the fixed-metric derivative is strictly negative in a neighborhood, and increasing the metric parameter decreases the value further. Hence there is at most one crossing by continuity. At the left end $`\tau B_+`$ has a positive limit by the paired formula, while at the right end $`\lambda\to0`$, forcing $`B_+<\pi/2`$ eventually. Define $`a_C`$ by the unique equality $`B_+(a_C,\sigma_h(a_C))=C`$ and $`L_C=\sigma_h(a_C)`$. The order and all strict intervals now follow.

**Direct test.** After testing $`\tau<U`$, put $`b_C=1/2`$ if $`B_+(1/2,\tau)\le C`$, and otherwise take the unique crossing of $`B_+(b_C,\tau)=C`$ at fixed metric. The same derivative estimate and $`\lambda\to0`$ give this crossing. The remaining test is $`D(b_C,\tau)>0`$, since the zero must lie to its right. At a zero the lower energy bound in Section 3 gives $`\lambda<(1-2T)/T`$, so for $`T\ge1/6`$ all zeros already satisfy the hemisphere condition.

## 6. Finite ranges and examples

For $`0<T<1/2`$ write $`A=K-1`$. If $`h^2\ge T/(1-2T)`$ then $`P_0\le A/K`$, making $`g(P_0u)>0`$ almost everywhere. Conversely $`g(v)\le(A-Kv)/2`$, and

```math
E_\nu v=1-\frac{c(1+c)}2=P_0\frac{2+c}{2(1+c)}
```

by writing $`u^2/(1-P_0u)=(u/(1-P_0u)-u)/P_0`$ and using $`E_\mu u=1/2`$. Thus $`c(1+c)\le 2T/(1-T)`$ excludes a zero.

At $`\tau=13/20`$ and $`0<h\le4/3`$, $`c(1+c)\le36/25<338/231`$ excludes a zero. For the same metric and $`h=3/2`$ one has $`A=62/169`$, $`K=231/169`$, $`P_0=4/13`$, $`c>4/5`$. For $`0\le v\le P_0`$ set $`w=v(A-Kv)`$. Then $`|A-Kv|\le A`$, $`\sqrt{1+w}\ge\sqrt{1-v}>4/5`$, so

```math
g(v)=\frac{A-Kv}2-\frac{v(A-Kv)^2}{2(1+\sqrt{1+w})^2}
\ge\frac{A-Kv}2-\frac{P_0 A^2}4 .
```

Taking means gives at least $`(A-KP_0\cdot7/9)/2-P_0A^2/4=10607/1113879>0`$. By monotonicity of $`U`$ and the $`1/6`$ criterion the entire band $`16/25\le\tau\le13/20`$, $`h\ge3/2`$ has hemispherical lenses.

For $`h=1`$, $`0<\tau\le3/20`$ the sufficient condition holds, and Section 3 gives $`1/2<a<11/20`$, hence $`p>49/50`$. Since $`Y`$ increases in $`t`$ and decreases in $`a`$, $`(1-1/\sqrt2)/2\le t_-\le11/20`$, so $`f(t_-)\ge1/8`$. Also $`z_0\ge y/\sqrt2`$, giving $`B_-=B_+\ge1/(4\tau)`$. Thus at $`1/20`$ the profile intersects itself. At $`3/20`$ it exceeds the hemisphere amplitude but is embedded, since

```math
B_+\le\frac{\arctan(1/p)}{2\tau\sqrt{1-T}}<\pi .
```

Indeed $`F^2=t-(1-T)t^2\le1/(4(1-T))`$, $`\int z_0\,dx=\arctan(1/p)`$ by substituting $`\cos x`$, and $`\arctan(1/p)<\pi/4+1/99<27\pi/100`$ while $`2\tau\sqrt{1-T}>27/100`$.


## 7. Endpoint asymptotics

**Large curvature.** At $`\tau=j/h`$ for fixed $`j>0`$, a zero exists eventually since $`U\to1/\sqrt2`$. The two bounds of Section 3 imply $`a\to1/2`$. Uniformly in $`x`$, $`p/h\to1`$, $`hz_0\to y`$, $`t_+\to1/2`$, hence $`B_+\to1/(2j)`$. Testing fixed $`j`$ on both sides of $`1/(2C)`$ proves the assertion about $`hL_C`$.

**Small curvature.** Let $`M=\log(1/h)`$. Replacing the numerator in $`I_h(U)`$ by $`\sin x`$ incurs an error at most $`hU\int dx/(h^2+\sin^2x)=\pi U/(2\sqrt{1+h^2})`$ by tangent substitution. The integral with the replaced numerator equals $`\mathrm{arsinh}(1/h)/\sqrt{1+h^2}`$ by cosine substitution. The endpoint equation gives $`U\sim2hM/\pi`$. Also $`0\le I'_h\le\pi/(2\sqrt{1+h^2})`$ by the same bound.

Uniformly on $`1/2\le a\le1`$ and for $`\tau/U`$ in a compact subinterval of $`(0,\infty)`$,

```math
-D_a\sim 4hM .
```

Indeed the integral for $`-D_a/h`$ is bounded above by $`\log(1/(Th^2))+O(1)`$ using $`1/x`$ up to $`h^{-2}`$ and $`8h^{-3}x^{-5/2}`$ beyond. On $`[TM,h^{-2}/M]`$ its integrand is uniformly $`(1+o(1))/x`$ since $`T/x\le1/M`$ and $`h^2(1-a+ax)^2/x\le2h^2(x+1/x)=o(1)`$. Both logarithmic lengths are asymptotic to $`4M`$.

For each fixed $`1/2<a<1`$ and $`j>0`$, integrate from $`a`$ to one and use $`D(1,U)=0`$, $`D_\tau(1,\tau)=\pi+O(h)`$. This gives

```math
\frac{D(a,jU)}{\pi U}\longrightarrow j-(2a-1),
\qquad \frac{\sigma_h(a)}U\longrightarrow 2a-1
```

by bracketing. At $`\tau=\sigma_h(a)`$ for this fixed $`a`$ we obtain

```math
B_+\longrightarrow \frac\pi2+\frac{\pi d}{2(2a-1)}
=\frac{\pi a}{2(2a-1)} .
```

To see this, replace $`\sqrt{\tau^2+v^2}`$ in $`\tau G`$ by $`\tau+v`$. The error is at most the integral of $`\min(\tau,h/y)`$ since $`v\le h/y`$. Split at $`y=h/\tau`$ to get $`O(h[1+\log(\tau/h)])=o(hM)`$ using the antiderivative $`\log\tan(x/2)`$ of $`1/\sin x`$. Dropping the denominator $`1+v^2`$ in the $`\tau`$ term costs $`O(\tau h)`$ by integrating $`\min(1,h^2/y^2)`$. Here $`\int z_0\,dx=\arctan(1/p)\to\pi/2`$. For $`y\ge h`$, $`z_0v/(1+v^2)=(hd/y)(1+O(h^2/y^2))`$ by the formula for $`r`$. Integrating gives $`hdM+O(h)`$ since $`\int_{\arcsin h}^{\pi/2}\sin^{-3}x\,dx=O(h^{-2})`$. The smaller arc contributes $`O(h)`$. Dividing by $`\tau`$ proves the limit.

The limit crosses $`\pi`$ at $`a=2/3`$ and exceeds $`\pi/2`$ at every fixed interior $`a>1/2`$. Bracketing the crossings using Section 5 therefore gives $`a_\pi\to2/3`$, $`L_\pi/U\to1/3`$, $`a_{\pi/2}\to1`$ and $`L_{\pi/2}/U\to1`$ (for the last limit use the lower bound from every fixed $`a<1`$).

**Width at the hemisphere boundary.** Take $`a=a_{\pi/2}`$, $`\tau=L_{\pi/2}`$. Then $`q,p\to0`$ and $`\lambda\ge4`$. Subtracting $`\int z_0\,dx`$ from the equality for the excursion gives

```math
\arctan p=\int_0^{\pi/2}z_0
\left[\frac{\sqrt{1+\lambda w}}{1+q^2w}-1\right]dx,\qquad
w=\frac{1-z_0}{1+z_0}=\frac{p^2}{(r+y)^2}.
```

The bracket is eventually nonnegative since $`\lambda\ge2q^2+q^4`$. On $`p\le y\le2p`$ both $`z_0`$ and $`w`$ are bounded below by positive constants, and the arc has length at least $`p`$. Hence $`\lambda`$ is bounded. Along any convergent subsequence write $`\lambda\to b^2`$. Divide by $`p`$, substitute $`y=p\sinh u`$, and use $`w=e^{-2u}`$. On $`y\le1/2`$ the transformed integrand extended by zero is bounded by a constant times $`\sinh u\,e^{-2u}`$ since $`dx/dy`$ is bounded there. On $`y>1/2`$ the divided integral is $`O(p)`$ by $`w\le p^2/(4y^2)`$. Dominated convergence gives

```math
1=\int_0^\infty\sinh u\,(\sqrt{1+b^2 e^{-2u}}-1)\,du
=\frac12\int_0^1 (s^{-2}-1)(\sqrt{1+b^2s^2}-1)\,ds .
```

The last expression increases continuously from zero to infinity by pointwise comparison and restriction to $`[1/4,1/2]`$ for divergence. It is strictly less than $`b^2/6`$ by the tangent bound. By integration by parts the $`s^{-2}`$ integral alone is $`1-\sqrt{1+b^2}+b\,\mathrm{arsinh}\,b`$, and the integral without that factor is $`(\sqrt{1+b^2}+(\mathrm{arsinh}\,b)/b)/2-1`$. This proves the stated equation, forces the same limit on every subsequence and yields $`d\sim b^2U^2`$. In particular replacing the square root by its tangent would change the leading coefficient.

Finally apply both derivative estimates of this section to

```math
D(1,U)-D(1,\tau)=D(a,\tau)-D(1,\tau).
```

The left side is $`(\pi+O(h))(U-\tau)`$ and the right side is asymptotic to $`4hMd`$. Therefore $`U-L_{\pi/2}\sim2b^2 U^3`$, as asserted in Section 1.

## 8. Checks and limitations

**Numerical evidence.** The program integrates the turning-angle and radial formulas separately at five triples, including round and stretched metrics, and compares centered differences with the integral for $`D_a`$. The six signed values of $`10^4(B_+-B_-)`$ in the saved output use the radial formula. Their signs bracket zeros for the three examples. For $`h=10^{-2},10^{-3},10^{-4},10^{-12},10^{-40}`$ the computed ratios $`(U-L_{\pi/2})/U^3`$ are approximately 9.89, 11.12, 11.72, 13.29 and 14.07. The limiting integral gives $`2b^2\approx14.54486`$. The program rejects six reversed advances, five reversed derivatives, the trial $`b^2=6`$ and a last ratio in $`(11.9,12.1)`$. These are floating-point diagnostics. The proof uses no numerical quadrature or assumed rate of convergence.

To resolve narrow intervals the program solves the amplitude equality divided by $`p`$ at fixed $`\tau`$ for $`\lambda`$. It computes the difference $`D(a,\tau)-D(1,\tau)`$ by subtracting the affine averages in Section 3 before integration. With $`j=1-a+ax`$, $`Q=\sqrt{x+h^2j^2}`$, $`Q_1=\sqrt{x+h^2x^2}`$, rationalization gives

```math
hd\int_T^\infty\frac{\sqrt{x-T}(x+j)}{(xQ+jQ_1)Q Q_1}\,dx .
```

Equating this to $`\pi(U-\tau)-2h[I_h(U)-I_h(\tau)]`$ avoids subtracting two nearly identical cutoffs. The finite quadrature windows are described in the README.

**Scope of reading.** We used the version of [1] below, especially the Scope paragraph, normalization, hemisphere definition and profile equations. We did not audit the large-curvature proof or rational certificate of [1] line by line, read all its references, or verify a complete citation list or all repository contents. The profile classification and implications above use the displayed derivations. Other rotation actions, nonzero periods and general nonrotational competitors are unclassified here.

## Reference

1. Jihao Liu and Xiang Ma, *Embedded constant mean curvature tori in hemispheres of Berger spheres*, [arXiv:2609.23484v1](https://arxiv.org/abs/2609.23484v1), 20 September 2026, especially p. 3 and Sections 2–4.

## Changes

- 2026-12-27 (version 1). First version.
