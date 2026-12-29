# When a moving sync dot splits in the forced swarmalator ring

2026-12-27 (version 1)

> **Status.** AMR-2026-376, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The local splitting proof uses computer-assisted interval bounds. The necessary forcing estimate is analytic. Nothing in Lean. A separate OpenAI Codex session ([ANS-3131](../../reviews/ANS-3131-codex-review-AMR-2026-376.md)), the same kind of system as the author, reviewed an earlier draft and returned GAP. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee revised the initial CORRECT verdict to GAP over a complex-time estimate and an unreproducible snapshot. The overlap reviewer checked the replacement radial bounds, prescribed masses and new sweep. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

Anwar, Ghosh and O’Keeffe ask in [1, §V, p. 7], “What is the critical driving $`F_c`$ at which the chimera grows out of unsteady incoherence?” Their §III describes two slowly moving sync dots and a train making full circuits. It associates onset with a peak in mean speed. We treat one mechanism for the loss of coherence on decreasing the drive. The result concerns a locally attracting moving state with a train concentrated into two packets. The transition selected from unsteady incoherence remains open.

**Theorem 1 (proved with intervals).** Set $`K=-2`$. For every positive integer $`m`$ take $`N=1000m`$ and four groups of sizes $`m(462,461,50,27)`$. There is a smooth local branch of periodic solutions crossing a splitting threshold at

```math
0.6179666939 < F_{\rm split} < 0.6179666960,\qquad
22.8046532692 < T < 22.8046532713
```

where $`T`$ is the period at the crossing. The two large groups stay on opposite sides of $`x=0`$ in a fixed spatial gauge. The smaller groups each make one clockwise circuit about $`(0,\pi)`$ in lifted position and phase. Their phases lie strictly between the large groups' phases on the arc through $`\pi`$.

For $`F`$ sufficiently close to the crossing on its high side, the orbit attracts locally modulo spatial translation and time shift, including perturbations of individual particles. On the low side the largest group is unstable to splitting. Its $`462m-1`$ identical internal blocks each have a conjugate pair crossing the unit circle transversely. All other multipliers except the two symmetry multipliers are strictly inside at the crossing. For the period average $`\bar V`$ of Eq. (7) of [1] along this branch,

```math
0.0687<\bar V(F_{\rm split})<0.0689,\qquad
0.313<\bar V'(F_{\rm split})<0.317.
```

Thus the stability edge is a regular point of the speed curve, with positive slope. Even when a speed peak and a change of attractor occur together in a simulation, equating a smooth branch maximum with the loss of coherence needs separate justification.

Theorem 2 below gives a necessary forcing bound for two coherent dots with arbitrary remaining motion. The first result tests both collective and internal modes. The second uses only a necessary condition for linear stability within the groups. The specific orbit, sign of the crossing and speed derivative require solving a periodic boundary value problem in the moving field. The static-dot threshold of [1, Eq. (39)] at $`1/\sqrt2`$ addresses a different solution.

## 2. Equations and splitting

Both angles are taken modulo $`2\pi`$. We use real lifts, resonant forcing, zero natural velocities in the rotating frame and $`J=1`$. Equations (3)–(4) of [1] with $`K=-2`$ give

```math
\begin{aligned}
\dot x_i &= \sum_j w_j\sin(x_j-x_i)\cos(\theta_j-\theta_i),\\
\dot\theta_i &=-F\sin\theta_i-2\sum_j w_j\cos(x_j-x_i)\sin(\theta_j-\theta_i).
\end{aligned}
```

Here $`w_j=1/N`$ for individuals. Uniqueness preserves coincidence, so we may instead sum over representatives with weights equal to population fractions. Write $`y=(x,\theta)`$ with all positions first, and $`f`$ for the right side. Antisymmetry conserves $`\sum w_j x_j`$. The ensemble mean speed is $`V=\sum w_j\sqrt{\dot x_j^2+\dot\theta_j^2}`$. The rainbow moments $`\langle e^{i(x\pm\theta)}\rangle`$ and the phase and position moments $`\langle e^{i\theta}\rangle,\langle e^{ix}\rangle`$ of [1, Eqs. (5)–(6)] measure order. The local criterion here uses growth of infinitesimal differences within a group.

Put $`c_{ij}=\cos(x_j-x_i)\cos(\theta_j-\theta_i)`$ and $`b_{ij}=-\sin(x_j-x_i)\sin(\theta_j-\theta_i)`$. Write $`C_i=\sum_jw_jc_{ij}`$ and $`B_i=\sum_jw_jb_{ij}`$. Internal zero-sum perturbations of group $`i`$ of size $`n_i`$ obey $`n_i-1`$ copies of

```math
\dot u=L_i u,\qquad
L_i=\begin{pmatrix}-C_i&-B_i\\2B_i&2C_i-F\cos\theta_i\end{pmatrix},
\qquad H_i={\rm tr}\,L_i=C_i-F\cos\theta_i .
```

Indeed the source variations cancel by their two zero sums, leaving the receiver derivative, including $`w_i`$ in $`C_i`$. Choosing a basis of zero-sum label vectors gives the copies. Group means obey $`D_y f`$, completing a direct sum of dimension $`2N`$. Its off-diagonal pair blocks are $`w_j\left(\begin{smallmatrix}c_{ij}&b_{ij}\\-2b_{ij}&-2c_{ij}\end{smallmatrix}\right)`$, its diagonal blocks $`L_i+w_i\,{\rm diag}(1,-2)`$. At two equal static dots with phases $`\pm\pi/4`$ and $`\cos(x_1-x_2)=F/\sqrt2`$ this gives $`H_i=1/2-F/\sqrt2`$.

For a periodic motion let $`W_i`$ be the internal period matrix and $`g_i`$ the time mean of $`H_i`$. Liouville's formula gives $`\det W_i=e^{Tg_i}`$. A nonreal pair therefore has modulus $`e^{Tg_i/2}`$. A positive mean forces instability even for real multipliers, while a negative mean alone permits a real expanding direction.

## 3. A necessary condition independent of the train

**Theorem 2 (proved analytically).** Let two exact groups of size at least two have total mass $`p=1-q`$. Assume for all forward time that $`0<\delta=x_1-x_2<\pi`$ in a continuous lift, $`\cos(\delta/2)\ge a>0`$ and $`\sin(\delta/2)\ge b>0`$. Suppose both internal fundamental matrices $`W_i(t)`$ starting at the identity satisfy $`\limsup_{t\to\infty}t^{-1}\log\|W_i(t)\|\le0`$. For $`0\le F\le p/\sqrt2`$ one must have

```math
\frac p2-\frac F{\sqrt2}\le
q\max\left\{\frac{1+\lambda}{2a},\frac{1-\lambda}{2b}\right\},
\qquad \lambda=\frac F{\sqrt2\,p}.
```

For example, $`p=0.92`$ and $`\pi/4\le\delta\le\pi/2`$ exclude $`F=0.45`$. The left side exceeds $`0.141`$ and the right side is below $`0.078`$ using $`a=1/\sqrt2,b=\sin(\pi/8)`$. With fixed positive $`a,b`$ and $`q\to0`$ the lower limit of admissible forcing is at least $`1/\sqrt2`$.

**Proof.** Let $`z=\cos(\theta_1-\theta_2)`$. The two dots contribute $`-p\sin\delta\,z`$ to $`\dot\delta`$ and $`p(1+z\cos\delta)/2`$ to $`(C_1+C_2)/2`$, regardless of the mass imbalance. Since

```math
(\cos\theta_1+\cos\theta_2)/2\le\sqrt{(1+z)/2}\le(1+z/2)/\sqrt2,
```

adding $`dU(\delta)/dt`$ to the half-sum of traces with $`U'=(\cos\delta-\lambda)/(2\sin\delta)`$ cancels the linear term in $`z`$ in this lower estimate. For a remaining particle let $`X,\Theta`$ be offsets from the position and phase midpoints, $`\beta=(\theta_1-\theta_2)/2`$ and $`d=\delta/2`$. In the half-sum of the two $`C`$'s its coefficients of $`\cos X\cos\Theta\cos\beta`$ and $`\sin X\sin\Theta\sin\beta`$ per unit mass are $`\cos d,\sin d`$. In $`\dot\delta`$ they are $`-2\sin d,2\cos d`$. The combined coefficients are therefore $`(1+\lambda)/(2\cos d),(1-\lambda)/(2\sin d)`$. Here $`0\le\lambda\le1/2`$. Cauchy–Schwarz gives $`|\cos X\cos\Theta|+|\sin X\sin\Theta|\le1`$. Summing gives the stated left side minus the stated right side as a pointwise lower bound for the modified trace average. The bounds on separation keep the angle in a compact subinterval of the open semicircle and bound the primitive $`U`$. Its time derivative has vanishing long-time mean, and $`\int_0^t H_i=\log\det W_i(t)\le2\log\|W_i(t)\|_2`$. Taking upper time averages proves the result.

## 4. Certifying the periodic solution

**Proof of Theorem 1, existence and crossing.** Use $`w=(462,461,50,27)/1000`$. For $`n=512`$ let $`h=T/n`$, $`\Phi`$ be the four-group flow and $`b_i(y)=\int_0^1 H_i(\Phi_{sh}(y,F),F)\,ds`$ with the parameter dependence understood. Form a square system $`G`$ in $`n`$ eight-dimensional nodes, $`F,T`$ and a scalar drift $`d`$. Use $`e=(1,1,1,1,0,0,0,0)^t`$ and cyclic indexing. The equations are

```math
\Phi_h(y_k,F)+de/n-y_{k+1}=0,\quad
w^t x_0=0,\quad \theta_1(0)+85/100=0,\quad
g=n^{-1}\sum_k b_1(y_k)=0.
```

Here $`x_0`$ denotes the four positions at node zero. Summing the weighted spatial equations gives $`d=0`$. Replacing the last zero by a small scalar $`g`$ thus specifies the mean trace $`g_1`$ along an actual periodic orbit.

The centers for $`T,F`$ are $`22.804653270218928,0.61796669496781875`$. At node zero use

```math
\begin{aligned}
x&=(0.43982508364755324,-0.60799105321263036,1.5037482346034259,0.070269450210434597),\\
\theta&=(-0.85,0.85707961807155575,1.7129246269282496,2.0759113572738901).
\end{aligned}
```

Use the binary64 values built by the program as exact centers. Take successive midpoints of enclosed endpoints, keeping the original node for the final return. The closed maximum-norm box about this center $`c`$ has radius $`r=2^{-30}`$, including both parameters and zero-centered drift.

The following explains the certificate in [check.cpp](programs/check.cpp). Inequalities use interval endpoints. Printed decimals in [the log](output/check.txt) are diagnostics rounded to nearest.

### 4.1. Local enclosures

Use degree 39 in physical time on each step. For angle differences $`a_\pm=x_j-x_i\pm(\theta_j-\theta_i)`$ let $`s_\pm,c_\pm`$ denote their sines and cosines. The pair entries in the two velocities and in $`C,B`$ before weighting are

```math
(s_++s_-)/2,\quad s_--s_+,\quad (c_++c_-)/2,\quad(c_+-c_-)/2 .
```

For a series $`a`$ with sine $`s`$ and cosine $`c`$ the degree $`l>0`$ coefficients are $`s_l=\sum_{j=1}^l ja_jc_{l-j}/l`$ and $`c_l=-\sum_{j=1}^l ja_js_{l-j}/l`$. This is differentiation of the two functions. Use the same recurrence for individual phases. Integrate each vector-field coefficient by division by its new degree. For the extended system $`\dot F=0`$ compute $`P=D_{y,F}(\Phi_t,F)`$ from $`P'=JP`$, $`J=D_{y,F}(f,0)`$, and each internal matrix from $`W_i'=L_iW_i`$, all initially identities. Products use ordinary coefficient convolution. Compute $`D_{y,F}H_1\,P`$ by the chain rule, differentiating $`c_{1j}`$ and the forcing term with the state and parameter treated as independent variables before multiplication by $`P`$. Divide coefficients of this product and of $`H_i`$ by degree plus one for normalized step averages. At fixed initial data the $`T`$ derivatives of the endpoint and of $`b_1`$ are $`f(\Phi_h,F)/n`$ and $`(H_1(\Phi_h,F)-b_1)/T`$.

**Complex time enclosure.** Start each step with arbitrary real data in its box and fixed real $`|F|<0.64`$. For complex time $`t`$ put $`X=\max_i|x_i(t)-x_i(0)|`$ and $`Y=\max_i|\theta_i(t)-\theta_i(0)|`$. If $`X+Y\le r`$, then $`|\Im a_\pm|\le 2r`$. Since both trigonometric moduli at $`z`$ are at most $`\cosh(\Im z)`$, the pair formulas and the unit sum of the weights give

```math
|\dot x_i|\le A,\qquad |\dot\theta_i|\le 2A+0.64D,
\qquad A\ge\cosh(2r),\quad D\ge\cosh r .
```

Along each radius use the following successive bounds. The last two columns start at zero and accumulate $`\Delta A`$ and $`\Delta(2A+0.64D)`$ respectively, where $`\Delta`$ is the length of the current radial interval.

| Radius interval | Sum bound $`r`$ | A | D | Position bound | Phase bound |
|---|---:|---:|---:|---:|---:|
| 0 to 0.05 | 0.20 | 1.09 | 1.03 | 0.0545 | 0.14196 |
| 0.05 to 0.09 | 0.40 | 1.34 | 1.09 | 0.1081 | 0.277064 |
| 0.09 to 0.13 | 0.66 | 2.01 | 1.23 | 0.1885 | 0.469352 |

In each row the last two entries sum to less than the proposed $`r`$. More explicitly, start Picard iteration at the constant initial state and integrate the field of the preceding iterate from zero to $`t`$. Induction gives the table bounds throughout each interval for every iterate. All iterates are entire, and the field has a common finite Lipschitz bound on their convex displacement box. Along radii the successive differences are bounded by $`M L^k |t|^{k+1}/(k+1)!`$ for a field bound $`M`$ and Lipschitz constant $`L`$, by iterated integration. Uniform convergence gives a holomorphic solution for $`|t|<0.13`$ with the stated bounds.

**Derivatives and tails.** The position and phase displacements are below $`0.19`$ and $`0.47`$ respectively. For either difference $`z`$ of two positions or two phases,

```math
|\cos z|^2+|\sin z|^2=\cosh(2\Im z).
```

Here the imaginary parts of position and phase differences are bounded by $`0.38`$ and $`0.94`$ respectively, since $`2(0.469352)<0.94`$. Thus the two factors in Cauchy–Schwarz for $`|c_{ij}|+|b_{ij}|`$ have product at most $`\sqrt{\cosh(0.76)\cosh(1.88)}<\sqrt{1.31\cdot3.36}<2.1`$. The same bound covers the self pair. The forcing uses $`\cosh(0.47)<1.13`$. Each pair derivative in a phase row has the factor 2 and occurs at source and receiver. Thus the maximum absolute row sums of $`J,L_i`$ are at most $`4(2.1)+1.64(1.13)<10.3`$, including the forcing column for $`J`$. The row sum of $`D_{y,F}H_1`$ is at most $`2(2.1)+1.64(1.13)<6.1`$ since differentiating a cosine product gives two sine-cosine products obeying the same Cauchy–Schwarz bound.

The variational equations are linear with holomorphic coefficients on the disk. Integration along radii gives $`\|P\|_\infty,\|W_i\|_\infty\le e^{10.3\cdot0.13}<4`$. The pair formulas bound $`\|f\|_\infty`$ by $`2(2.01)+0.64(1.23)<4.81`$ and $`|H_i|`$ by $`2.01+0.64(1.23)`$. Consequently $`P'`$, $`\ddot y`$ and $`D_{y,F}H_1\,P`$ are bounded entrywise by $`10.3\cdot4`$, $`10.3\cdot4.81`$ and $`6.1\cdot4`$, respectively. For $`D_{y,F}H_1`$ this estimate includes the explicit forcing derivative. Use the displacement for the state after subtracting its constant term. Thus 55 bounds every scalar series used in Horner evaluation after removing the constant state term and before weighting the variational derivatives by branch tangents. Cauchy's coefficient estimate on radii increasing to $`0.13`$ gives, for $`|t|\le0.045`$, the following tail bound even for the acceleration, which is evaluated only through degree 38. Dividing coefficients by degree plus one for averaging only reduces the bound.

```math
55\,\frac{(0.045/0.13)^{39}}{1-0.045/0.13}<10^{-16}.
```

For the elementary bounds one may sum the exponential series through degree 16, retaining even terms for cosh, then bound the remainder for $`0\le z\le1.88`$ by $`z^{17}/(17!\,(1-1.88/18))`$.

Each basic operation uses binary64 endpoint bounds extended by one representable value outward, with positive reciprocals enclosed before multiplication. A square root is checked by squaring its proposed endpoints. For the initial trigonometric values the absolute midpoint is below 12. Divide by 16, sum the degree-20 Maclaurin series, add error $`0.75^{21}/21!<10^{-21}`$ using the program's $`10^{-21}`$ allowance, double four times and allow the input radius by the real Lipschitz bound. Horner evaluation adds a symmetric $`10^{-16}`$ tail. The program evaluates the defect at the center and the derivatives over the entire box separately.

### 4.2. Interval Newton test by elimination

Let $`A`$ range over derivatives on the box and **also their convex averages**. In the step rows its next-node blocks are exactly $`-I`$. To solve $`Au=-G(c)`$, propagate variations by the step derivative plus $`e\,u_d/n`$ and the center step defect. Carry $`u_F,u_T,u_d`$ unchanged. Accumulate into a zero-initialized scalar the variations of $`b_1/n`$ plus their center values. These updates are affine, so an extra constant coordinate suffices. For $`Au=e_{\rm last}`$ instead set the constant coordinate to zero and prescribe final accumulator 1. The other two scalar rows impose the linearized gauges with the appropriate right sides.

Compose step updates in blocks of 16, later matrices on the left, recursively splitting each product in half up to rounding of lengths. Retain the 32 block starts and three scalar variables. Equate each block endpoint to the next start and sum the accumulator contributions. This gives a $`259\times259`$ interval system $`Bu=l`$ for the retained coordinates. The elimination uses no division and reconstructs every deleted coordinate from its block start. In particular invertibility of each possible $`B`$ proves invertibility of the corresponding $`A`$. Interval arithmetic encloses the separate **averaged step entries before composition**, which is needed for the convex-average assertion.

Take a point preconditioner $`Y`$ by Gauss–Jordan elimination on midpoints. The checks, using maximum absolute row sums, are

```math
\begin{aligned}
\|I-YB\|_\infty &< 0.00002,\\
\sup_A\|A^{-1} G(c)\|_\infty &< 5\cdot10^{-11}<r,\\
-1.663 &< ([DG(z_*)]^{-1}e_{\rm last})_F < -1.662 .
\end{aligned}
```

In the last line $`[DG(z_*)]^{-1}`$ denotes the inverse of the Jacobian at the solution. Specifically, with $`E=I-YB`$ and $`q=\|E\|_\infty<1`$, invertibility follows from the Neumann series. Start each retained component in the symmetric interval of radius $`\|Yl\|_\infty/(1-q)`$ and apply $`u\gets Yl+Eu`$ twelve times by intervals. Recover intermediate nodes by prefix products within each block. The largest absolute center step defect is below $`3\cdot10^{-14}`$. The absolute accumulated mean defect with zero initial variation in each block is below $`2\cdot10^{-13}`$.

For clarity, define $`A(z)=\int_0^1 DG(c+s(z-c))\,ds`$. The continuous map $`z\mapsto c-A(z)^{-1}G(c)`$ maps the closed box into its interior. Brouwer gives a fixed point, which solves $`G=0`$ by the fundamental theorem of calculus. Averaging between any two solutions also proves uniqueness in the box. Smooth dependence on the prescribed trace $`g`$ follows by the implicit function theorem, and the last linear solve encloses $`dF/dg`$. Thus $`g_1`$ changes from negative to positive as $`F`$ decreases through the root.

### 4.3. Multipliers and geometry

The local state matrices and internal matrices evaluated on the full box are composed over the 512 steps by balanced products. The following inequalities hold at the root. The last column lists centers with absolute error below $`0.00002`$.

| Group | Mean trace | Trace of return matrix |
|---|---|---:|
| 1 | exactly zero | 1.28726 |
| 2 | $`(-0.000043,-0.0000429)`$ | 1.15718 |
| 3 | $`(-0.06819,-0.06817)`$ | 0.56221 |
| 4 | $`(-0.06941,-0.06938)`$ | −0.32269 |

The code checks $`4\det W_i-({\rm tr}\,W_i)^2>0`$ directly in all four cases. Section 2 and continuity give the claimed internal stability on both sides. The first modulus has derivative $`T(dg/dF)/2<0`$ at the root since $`g=0`$.

Let $`M`$ be the eight-dimensional state return derivative, $`v=f(y_0,F)`$ and $`u=v-e(e^tv)/4`$. Spatial symmetry and autonomy give $`Me=e,Mv=v`$. The initial first phase velocity is below $`-0.02`$, so these are independent. With

```math
Q=I-ee^t/4-uu^t/(u^tu),\qquad R=QMQ,
```

the certificate gives $`\|R^4\|_{\rm Frobenius}^2<0.06`$. The orthogonal complement represents the quotient by the invariant neutral plane, so all collective quotient multipliers are strictly contracting. On a spatial slice fixed by the conserved mean, take a local section transverse to the flow. Its return derivative represents the quotient by the time tangent there. Strict contraction of some iterate in a suitable norm implies local attraction, and a multiplier outside the unit disk implies instability by the linearization theorem for maps. The zero-sum internal directions have zero spatial mean and survive this reduction. Replication only changes their multiplicities.

In the lifted box at nodes, the dot positions lie in $`(0.428,0.621)`$ and $`(-0.623,-0.429)`$. Their respective nodal phase ranges are $`(-0.927,-0.673)`$ and $`(0.676,0.928)`$. The spatial speed bound 1 allows less than $`0.045`$ displacement between nodes. The two dot phases stay in $`(-0.95,-0.65)`$ and $`(0.65,0.95)`$ throughout, and the two others in $`(1,5.28)`$, by the subinterval evaluations below. For either small group, each nodal distance to $`(0,\pi)`$ exceeds $`0.5`$ and no node has zero position. There is exactly one positive-to-negative position edge starting below phase 2.4, and exactly one reverse edge starting above 3.9, with no further changes. Since the arc displacement is bounded by $`0.045\sqrt{1+2.64^2}<0.13`$, straightening each arc inside its starting disk preserves winding and the two edges cross below and above the center respectively. This gives winding $`-1`$ and excludes repetitions of a shorter closed path. Continuity preserves this geometry locally.

### 4.4. Derivative of the speed

For each step and $`0\le s\le1/n`$ evaluate at physical time $`t=sT`$ from its initial node. Denote the local velocity by $`a`$. With prime on branch data denoting differentiation in $`g`$, the required derivative is

```math
a_g=P'_{\rm time}(t)_{1:8,:}(y_k',F')^t+
          \ddot y(t)\,sT'.
```

Here the first factor consists of the first eight rows of the physical-time derivative of the extended variational matrix, and the input is the column formed by stacking the node and forcing derivatives. The drift derivative vanishes by the conservation argument. Use the reconstructed solution of $`DG\,z'=e_{\rm last}`$. For each velocity pair $`a_i`$ add $`w_i\|a_i\|_2`$ and $`w_i a_i^t(a_i)_g/\|a_i\|_2`$ to the speed and derivative integrands. The normalized time variable absorbs the period normalization. The program subdivides every step into 32 equal closed pieces and evaluates the whole time intervals, enclosing each integral by width times range. It uses the acceleration through degree 38 and weights the individual Taylor errors of $`P'_{\rm time}`$ by the magnitudes of the tangent inputs. Every group speed exceeds $`0.0006`$ throughout, justifying smooth differentiation. The enclosures give $`-0.525<d\bar V/dg<-0.521`$ and, by interval division by $`dF/dg`$, the bounds in Theorem 1. This finishes its proof.

## 5. Numerical checks and interpretation

**Numerical only.** [control.cpp](programs/control.cpp) splits every mass into two equal copies and uses direct pair sums with classical fourth-order Runge–Kutta at the printed seed. With 2048 and 8192 steps per period, the maximum return errors were below $`3.2\cdot10^{-10}`$ and $`1.3\cdot10^{-12}`$. Perturb the two copies oppositely by $`10^{-6}`$ in one component and divide their endpoint difference by $`2\cdot10^{-6}`$, once per component. The resulting first determinant gave $`|\log(\det W_1)/T|<10^{-7}`$ at both resolutions. The second gave about $`-0.000042945`$. The program also tests the trace lower estimate on 100 configurations by finite differences. Two controls must fail. Raising $`F`$ by 0.001 at fixed seed and duration gives return error above 0.01. Removing the first group's own mass from the trace shifts the predicted determinant from 1 to $`e^{-0.462T}<0.001`$.

**Numerical illustration.** Theorem 1 prescribes the four masses exactly. The separate sweep below measures local concentrations. Its counts play no role in the interval proof.

[sweep.cpp](programs/sweep.cpp) uses a fresh 1000-particle descending run. It sums the four products of a sine or cosine of position with a sine or cosine of phase, grouping by the receiver's position. Start a 64-bit unsigned state at 1, update by $`s\gets6364136223846793005s+1442695040888963407`$ modulo $`2^{64}`$ and use $`u=\lfloor s/2^{11}\rfloor/2^{53}`$. Draw $`x_i,\theta_i`$ consecutively as $`2\pi u`$. Descend from 0.700 to 0.500 in steps of 0.025, adding $`10^{-6}(2u-1)`$ to each coordinate after each change using successive draws. Run RK4 with step 0.1 for 1500 time units per value, reducing angles each integer time. Average speed at integer times 1201 through 1500.

For a dot diagnostic, at times $`1201,1206,\ldots,1496`$ count particles at distance strictly below 0.05 from each particle including itself, with Euclidean distance of shortest angular differences. Choose the largest count, first index in a tie. Among particles more than distance 1 from this center use the largest count, or zero for an empty set. Average this second count divided by 1000 to get $`U`$. This choice measures concentrations and by itself imposes no motion test.

| Driving | Second fraction | Mean speed |
|---:|---:|---:|
| 0.700 | 0.46100 | 0.0849678 |
| 0.625 | 0.46100 | 0.0791161 |
| 0.600 | 0.46100 | 0.0693484 |
| 0.575 | 0.21812 | 0.1310479 |
| 0.550 | 0.27920 | 0.1629054 |
| 0.525 | 0.18728 | 0.1500406 |
| 0.500 | 0.05590 | 0.1697616 |

At 0.625 this run's first sample gave neighborhood sizes 462, 461, 56 and 21, successively discarding centers at distance strictly below 0.05 from each winner. The first downward crossing of $`U=0.20`$ on this grid lies between 0.525 and 0.550. See [full sweep](output/sweep.txt). These figures depend on the trajectory, arithmetic and observation window. They illustrate why the forcing in Theorem 1 must be tied to a specified population partition and stability criterion.

## 6. Scope and sources

**Open.** The source's Fig. 5 uses $`K=-2`$, $`N=1000`$ and integration length 1500, with the last 20% averaged. Section V asks about growth from the incoherent side as forcing increases. The local family here has two synchronized packets in the circulating component. Equal winding gives no identity of their two spatial-phase curves. We have no proof of selection from incoherence, no global continuation, no destination for the escaping split modes and no threshold for a continuously distributed train or a large-population limit. In particular the speed derivative compares nearby periodic states of fixed masses, whereas a parameter sweep may change those masses or leave the branch.

[Anwar, Ghosh and O’Keeffe, Fig. 2 and §III.3](https://arxiv.org/html/2411.17336v1) revisit the one-dimensional states and discuss their speeds numerically. [O’Keeffe’s four-cluster construction](https://arxiv.org/abs/2606.10282) adds self-propulsion. [Xu, Xu and Wang](https://arxiv.org/abs/2611.13474) study continuum bifurcations with distributed velocities and frequencies.

**Checks and limits.** We checked the model, speed definition, numerical discussion, Fig. 5 caption, Eq. (39) and open question against the arXiv text [1]. We did not inspect the supplementary movie, read the full journal version, reproduce the source figures, repeat the earlier literature search or reconstruct the exploratory snapshot. The checks use the supplied interval implementation. We did not independently implement a second rigorous solver or audit the compiler, processor or math library.

[1] M. S. Anwar, D. Ghosh and K. O’Keeffe, [The forced one-dimensional swarmalator model](https://arxiv.org/pdf/2409.05342#page=7), arXiv:2409.05342v1 (2024), pp. 2–7. [Journal record](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.110.054205).

## Changes

Version 1, 2026-12-27. Section 4.1 replaces a false uniform estimate on a complex displacement box. With separate displacements of $`0.6`$ the imaginary part of $`a_\pm`$ can reach $`2.4`$. For example, set all real positions to zero and take the fourth phase to be $`\pi/2`$ and all others $`\pi`$. Shift both coordinates of group four by $`-0.6i`$ and those of the others by $`+0.6i`$. Its phase speed has modulus $`F\cosh(0.6)+2(1-w_4)\cosh^2(1.2)>7`$ at the central forcing value. The proof now bounds the sum of the two maximum displacements along successive radial intervals and derives the variational and Taylor bounds on the resulting disk. Section 5 drops an exploratory count whose coordinates and sampling protocol were unavailable. The four masses are prescribed inputs. The local splitting threshold and positive speed slope leave the critical driving for growth from unsteady incoherence open.
