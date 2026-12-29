# Empty interior of the affine reflection centre set

2026-12-27 (version 1)

> **Status.** AMR-2026-341, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1992](../../reviews/ANS-1992-codex-review-AMR-2026-341.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. The reviewer independently reproduced the results for 194 pencils and 1,552 cells and tested 1,400 additional pencils. The overlap reviewer independently enumerated the six octagons by ray intersections. No proof repair was required. The publication edits were not reviewed again. [Giblin, Janeczko and Zwierzyński](https://arxiv.org/pdf/2609.27931v1#page=33) proved analyticity within each chamber in Proposition 6.24 of v1. Remark 6.28 leaves the possibility of a constant branch. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

We prove Conjecture 5.11 of Giblin, Janeczko and Zwierzyński [1, p. 16]. For every noncentrally symmetric convex polygon with parallel opposite sides the affine reflection energy is nonconstant on every nonempty interior open set. Each generic pencil chamber supplies a conic arc. We separate the logarithms in the oriented area by continuing their coefficients around complex branch points. When several arcs share a branch line, we isolate a moving endpoint or an extreme pole.

## 1. The question

A CPPOS is a positively oriented convex polygon $`P=(P_0,\ldots,P_{2n-1})`$ with genuine vertices, $`n\ge2`$, and parallel opposite sides. Indices are cyclic. Put

```math
e_i=P_{i+1}-P_i,\qquad e_{i+n}=-\mu_i e_i,\qquad
\mu_i>0,\qquad L_i=P_i+\mathbb R e_i.
```

On each side use the boundary involution given by restricting the affine map

```math
\sigma_i(P_i+h e_i)=P_{i+n}+h e_{i+n},\qquad h\in\mathbb R.
```

For $`p\in{\rm int}(P)`$ take the unoriented lines through $`p`$, reflect their two boundary endpoints by this involution and join the images. On each smooth interval solve the reflected line equation together with its parameter derivative to obtain the envelope point $`F`$. Join successive one-sided limits by straight segments. Traverse the completed envelope once in increasing reflected normal angle modulo $`\pi`$. With $`[x,y]=\det(x,y)`$, define

```math
A^*(p)=\tfrac12\int [F,dF],\qquad E_P(p)=-A^*(p)
\quad(p\in{\rm int}(P)),\qquad E_P|_{\partial P}=0.
```

The centre set is $`\mathcal C_{\rm ART}(P)=\arg\max_{p\in P}E_P(p)`$. The scalar invariant is the maximum divided by polygonal area. These conventions follow [1, §2, Definitions 3.1, 3.2 and 5.6, Proposition 5.1 and (23)].

**Theorem.** If $`P`$ lacks central symmetry, $`E_P`$ is nonconstant on every nonempty open subset of $`{\rm int}(P)`$. In particular $`{\rm int}(\mathcal C_{\rm ART}(P))=\varnothing`$. If $`P`$ is centrally symmetric then $`E_P\equiv0`$ and $`\mathcal C_{\rm ART}(P)=P`$.

Remove all lines through two vertices. In each remaining chamber a half-turn of the pencil has $`2n`$ distinct vertex events in fixed cyclic order. Each event changes one side at one endpoint. Each intervening cell uses a fixed unordered side pair, occurring at most once. Indeed the oriented rays to either open side form an arc shorter than a semicircle, and its intersection with the antipodal translate of the other arc is connected if nonempty.

To see the orientation directly, both endpoints advance along the positive boundary as the input ray turns positively, and so do their images $`x,y`$. The supporting inequalities on their distinct sides give $`[y-x,y'-x']>0`$ on each open cell. During a full turn the vector $`y-x`$ winds once. Indeed it has positive dot product with the inward normal at $`x`$, also through the normal cone at a vertex since the partner is in an open nonincident side there. Interpolating the normals at vertices while holding the chord fixed gives a continuous normal loop making one turn, homotopic to the chord direction by normalized linear interpolation. Endpoint exchange after a half-turn therefore gives exactly a half-turn of output direction.

## 2. Finding a curved cell

For nonparallel sides let $`S_{ij}=L_i\cap L_j`$ and $`S^*_{ij}=L_{i+n}\cap L_{j+n}`$. Call the pair compatible if both maps send $`S_{ij}`$ to $`S^*_{ij}`$. Equivalently the two restrictions extend to one affine map, since their independent directions determine its linear part once the common image is fixed. Adjacent pairs are compatible.

**Lemma 1.** Every chamber for a noncentrally symmetric polygon has an active incompatible nonparallel pair.

**Proof.** For $`i+2\le j<i+n`$ each intermediate edge is a strictly positive combination of $`e_i,e_j`$ by strict turning and the opposite directions. Write

```math
\sum_{i<l<j}e_l=r e_i+t e_j,\qquad S_{ij}=P_{i+1}+r e_i=P_j-t e_j.
```

Compatibility gives $`\sum_{i<l<j}\mu_l e_l=\mu_i r e_i+\mu_j t e_j`$ by the two images of the intersection. Taking determinants against $`e_j`$ and with $`e_i`$ expresses each endpoint ratio as a weighted mean of the intermediate ratios with strictly positive weights. If either endpoint is a global extremum the whole interval has that ratio.

All ratios equal to one would make $`P_i+P_{i+n}`$ constant. Otherwise reciprocity gives a maximum $`M>1`$ and minimum $`1/M`$. Choose $`\mu_{i-1}<\mu_i=M`$. Here $`n\ge3`$ since a four-sided CPPOS is a parallelogram. At the event through $`P_i`$ the other endpoint lies on an open side $`k`$. Suppose all active nonparallel pairs are compatible.

If $`k`$ is parallel to neither incident side, the affine extensions for $`(i-1,k)`$ and $`(i,k)`$ agree on $`L_k`$ and at $`P_i\notin L_k`$. Their common linear part has three different eigenlines, hence is scalar, contradicting the ratio change. If $`k=i+n-1`$, apply the weighted means to $`(i,i+n-1)`$ at the maximum. If $`k=i+n`$, apply them to $`(i+n,i+2n-1)`$ at the minimum. Either gives $`n`$ consecutive ratios equal to $`c\ne1`$. Closure would imply $`(1-c)(P_{h+n}-P_h)=0`$ for the start $`h`$ of that interval, an impossibility. $`\square`$

## 3. Integrating the arcs

Suppose the energy is constant on a nonempty interior open set. Pass to a smaller open set in one chamber. All input cell endpoints depend rationally on $`p`$ by intersecting a vertex line through $`p`$ with the other side. Compatible cells have point envelopes at the common affine image of $`p`$. For opposite sides take initial vertices $`(0,0),(0,1)`$ and side maps sending $`(r,0)`$ to $`(-mr,1)`$ and $`(t,1)`$ to $`(-t/m,0)`$, where $`m=\mu_i`$. For $`p=(x,y)`$ substitute $`x=(1-y)r+yt`$ to see that every output line contains

```math
\frac{(-mx,1-y)}{1+(m^2-1)y}.
```

For an incompatible nonparallel cell use the coordinates of [1, Proposition 4.3]. Let $`x`$ be zero on $`L_j`$ and one on $`L_{j+n}`$, and $`y`$ zero on $`L_i`$ and one on $`L_{i+n}`$. Put $`p=(u,v)`$, $`m=\mu_i`$, $`\nu=\mu_j`$. The inputs $`(r,0),(0,t)`$ satisfy $`t=vr/(r-u)`$ with $`r>u>0`$ and $`t>v>0`$ by interiority. Translate the output origin to $`(1,1)`$. The outputs are $`(X,0),(0,Y)`$ with

```math
X=A-mr,\qquad Y=B-\nu t.
```

The intercepts $`A,B`$ of the images of $`S_{ij}`$ cannot both vanish. On the closed cell $`X,Y<0`$ since the outputs lie in the unit strips and a zero would require adjacent reflected sides. Set

```math
\begin{aligned}
a&=A-mu, & b&=B-\nu v, & k&=m\nu uv,\\
\beta&=ab-k=AB-A\nu v-Bmu, & z&=X-a=m(u-r), &Y&=b+k/z.
\end{aligned}
```

Shrink the open set to avoid $`b\beta=0`$ for all such pairs, possible since both polynomials are nonzero. Define

```math
Q=bz^2+2kz+ak=z^2Y+kX<0,\qquad H=bz+k=zY>0,\qquad d^2=-k\beta.
```

**Lemma 2.** Up to rational functions of $`p`$, this cell contributes to twice the oriented area

```math
g\log R,\qquad g=Jd/2,\qquad
R=\frac{H_1-d}{H_1+d}\frac{H_0+d}{H_0-d}.
```

Here $`J`$ is the absolute determinant taking coordinate vectors back to physical vectors, $`z_0<z_1`$ are the cell endpoints, and $`H_l=H(z_l)`$.

**Proof.** Solve $`F_x/X+F_y/Y=1`$ and its derivative with $`F`$ held fixed. With primes denoting differentiation in $`z`$ one obtains

```math
F=\frac{(kX^2,H^2)}{Q},\qquad
F'=\frac{2k\beta}{Q^2}(-zX,H),\qquad
[F-(a/2,b/2),F']=\frac{k\beta}{Q}.
```

In particular the arc is nonconstant. At either endpoint we have fixed $`r`$ or fixed $`t`$ with $`z=-muv/(t-v)`$. Thus translations add only rational endpoint terms. For increasing $`z`$ the chord vector $`(X,-Y)`$ has determinant $`Q/z^2<0`$ with its derivative. If the coordinate change back preserves orientation we reverse the interval, and if it reverses orientation its determinant is negative. Both give the factor $`-J`$ on the increasing interval. Since

```math
H^2-d^2=bQ,\qquad
\frac{d}{dz}\log\frac{H-d}{H+d}=\frac{2d}{Q},
```

integration gives the formula with a continuous logarithm along the arc. $`\square`$

Each completing segment from $`U`$ to $`V`$ contributes $`[U,V]`$ to twice the area, again rational. Choosing local analytic branches by the integrals, constancy gives an identity of germs

```math
\sum_c g_c\log R_c=f(p)
```

with $`f`$ rational and a nonempty sum over incompatible nonparallel cells by Lemma 1. We may exchange the labels of the sides before computing a cell.

## 4. Separating the radicals

Record for each cell the lines occurring with odd multiplicity in $`d^2`$, called its branch set. For $`AB\ne0`$ these are three distinct lines $`L_i,L_j,\{\beta=0\}`$. If exactly one intercept vanishes there is just one line.

**Lemma 3.** Each three-line set occurs only once.

**Proof.** The third line joins the preimages of $`S^*_{ij}`$ on the two supports, at coordinates $`A/m,B/\nu`$. If it is another support $`L_k`$, a different pair with the same set must share an index, say $`i`$. The pair $`(i,k)`$ would require

```math
\sigma_i(S_{ik})=S^*_{ij},\qquad \sigma_i(S_{ij})=S^*_{ik}.
```

This exchanges two intersections whose order is preserved. Indeed on $`L_i`$ in direction $`e_i`$ the intersections for $`i<j<i+n`$ start at $`P_{i+1}`$ and strictly increase. For $`i<j<k<i+n`$, the supporting inequality for $`L_i`$ puts $`S_{ij}`$ at or before $`P_j`$ along $`e_j`$. The intersection $`S_{jk}`$ lies at or beyond $`P_{j+1}`$ along that line by the inequality for $`L_k`$. Thus $`S_{ij}`$ is strictly inside the half-plane of $`L_k`$, and $`[e_k,e_i]<0`$ puts $`S_{ik}`$ farther forward. Reversing traversal and plane orientation gives the corresponding order for preceding sides at or before $`P_i`$. The order is identical after shifting by $`n`$, and the side parameter is preserved. If the third line is no support, the pair is determined immediately. Pair uniqueness in the pencil finishes the proof. $`\square`$

**Lemma 4.** Choose a generic real point $`p_0`$ of the open set and a generic real line through it with complex parameter $`\lambda`$, based at zero. At any point of the parameter sphere on any simultaneously reachable sheet let $`h_c`$ be the order of $`R_c`$ in a common local parameter. Then for each branch set $`S`$,

```math
\sum_{c:\, S_c=S} h_c g_c(p_0)=0.
```

**Proof.** Choose the line to meet distinct branch lines at distinct finite parameters. The real identity on the chosen line gives a holomorphic identity near zero by the identity theorem. Each endpoint is rational in the parameter, so each log argument belongs to a quadratic extension and is nonzero at zero. The radicals and rational expressions in them admit continuation away from finitely many points, also excluding zeros and poles of the log arguments. Near any point use the square root of a local coordinate if any radical branches there, and the coordinate itself otherwise, using $`1/\lambda`$ at infinity. In this parameter all arguments are meromorphic by factoring out powers from the radicands.

Follow a path to the punctured neighborhood, turn twice around the point downstairs and retrace the path. The radicals return and the logs gain $`2\pi\mathrm i h_c`$ times a common multiplier, one at a branch point and two otherwise. Subtraction yields $`\sum h_c g_c=0`$ as a germ. Continue this new identity around the intersection with any branch line. Precisely the radicals containing the line to odd multiplicity change sign. Addition and subtraction separate the two groups. Iterate over all lines and evaluate at zero. $`\square`$

For a three-line set the order must vanish everywhere on both sheets by Lemmas 3 and 4, since its coefficient at the basepoint is nonzero and a loop about one branch point exchanges the sheets. Conjugation of the quadratic extension sends $`R`$ to $`1/R`$. Thus $`R+1/R`$ is rational without poles even at infinity, hence constant. The germ $`R`$ is then constant, and the sheet exchange forces $`R=\pm1`$. But $`R=1`$ would require $`d(H_1-H_0)=0`$, impossible because $`b\ne0`$ and $`z_1>z_0`$. For real $`d`$ the continuous nonvanishing real factor $`(H-d)/(H+d)`$ gives $`R>0`$. For purely imaginary $`d`$, equality to $`-1`$ would require $`H_0H_1=d^2<0`$. This excludes every three-line set.

## 5. A shared branch line

Fix a nonempty remaining group and label each pair so $`A=0`$, $`B\ne0`$. Then $`d^2=m^2\nu B u^2 v`$. The branch line is $`L_i`$, so the group shares $`i`$ and the same $`v`$ normalized by the opposite support. Put $`s=\sqrt v`$ positive at the basepoint, $`\alpha^2=B/\nu`$, choosing the positive real or positive imaginary root, and $`w=\alpha s`$. Use $`d=m\nu u w`$. The variable $`t`$ increases with $`z`$, and

```math
\frac{dz}{Q}=\frac{dt}{mu(Bv-\nu t^2)},\qquad
\frac{d}{dt}\log\frac{t+w}{t-w}=\frac{2\nu w}{Bv-\nu t^2}.
```

Hence we may use the following arguments and coefficients in the germ identity before applying Lemma 4,

```math
R=\frac{t_1+w}{t_1-w}\frac{t_0-w}{t_0+w},\qquad
g=Jm\nu u\alpha s/2,\qquad t_0<t_1.
```

On the parameter line $`v`$ is nonconstant affine, so all these arguments are rational in $`s`$. At every finite $`s`$ the weighted sum of orders with weights $`g_c(p_0)`$ must vanish by Lemma 4. Indeed either sign is reachable by circling $`v=0`$, and any change from a common parameter to $`s`$ multiplies all orders by the same ramification index.

At a vertex on side $`j`$ the endpoint $`t=T>0`$ is fixed. Its factor has zeros and poles over $`v=T^2/\alpha^2`$. At a vertex on side $`i`$ the value $`r>0`$ is fixed. Substituting $`t=vr/(r-u)`$ gives, up to inversion,

```math
\frac{rs+\alpha(r-u)}{rs-\alpha(r-u)}.
```

Its zeros and poles project to $`(r-u)^2-r^2 v/\alpha^2=0`$. This is an irreducible parabola in the independent affine coordinates $`u,v`$. It meets $`L_i`$ only at that vertex. Each vertex event on side $`i`$ has just one incident cell using side $`i`$, so these parabolas are distinct within the group. Choose the parameter line transverse to them, avoiding their intersections with each other, the fixed-endpoint lines and $`v=0`$. This is possible because each parabola meets the other curves in finitely many points and only finitely many directions through a generic point are tangent or parallel to an axis of a parabola. At such a crossing exactly one endpoint contributes a nonzero order, contradicting Lemma 4.

Thus all endpoints in the group are fixed on their respective sides $`j`$. Choose a cell maximizing $`t_1/|\alpha|`$ and consider $`s=t_1/\alpha`$ for that cell. No lower endpoint can occur there since its modulus is strictly smaller than its own upper endpoint modulus. Every upper zero lies on the negative real or positive imaginary ray, disjoint from the positive real and negative imaginary rays of upper poles. All contributing upper factors have a simple pole there and exactly the same phase of $`\alpha`$, since the chosen roots point along the positive real or positive imaginary axis. Their weights $`Jm\nu u(p_0)\alpha\sqrt{v(p_0)}/2`$ are positive multiples of that phase. Their weighted orders cannot sum to zero.

This excludes the last possible group, contradicting Lemma 1. An open subset of the maximizing locus would contain an interior open set of constant energy. For a centrally symmetric polygon the reflection is $`x\mapsto2o-x`$ about its centre $`o`$, giving just the envelope point $`2o-p`$ and zero energy. This proves the theorem.

## 6. Exact checks and scope

**Computed.** The symbolic checks solve the envelope equations, differentiate the area primitive and check the single-line substitution. Dropping the centre translation or changing the primitive sign fails. Reversing an interval cancels its logarithmic derivative, whereas doubling it gives a nonzero result.

The rational checks use six octagons with successive edges

```math
(a,0),(b,b),(0,c),(-d,d),(-A,0),(-B,-B),(0,-C),(D,-D),
```

where $`A=a+b-B-d+D`$, $`C=c+b-B+d-D`$, starting at the origin. For the six tuples $`(a,b,c,d,B,D)`$ in [the output](output/pencils.txt), take $`p=(x+2/13,y+5/13)`$ for integers $`-2\le x\le6`$, $`0\le y\le6`$, retaining interior points off vertex-pair lines. Across 194 pencils, three reflected test lines at the quarter points of each active first-side parameter interval agreed in their concurrence test with the supporting-line criterion. No three-line branch set repeated within a pencil. The 39 symmetric pencils had only point cells. Groups of size two and both types of endpoint occurred. A zero-edge input was rejected. In the output, single0, single1 and single2 count cells with a single branch line and zero, one or two moving endpoints respectively. The proof is independent of these finite checks.

**Search and limits.** A later-work check on 2026-12-29 JST used the arXiv version history, title, identifier, “affine reflection”, “CPPOS”, “ART-energy”, “empty interior”, author names and conjecture numbers 5.11 and 6.27 in combinations. OpenAlex showed zero citing works. The searches included a site-restricted query for OEIS pages, [Left to Solve](https://github.com/lefttosolve2/open-math-agents/pulls) pull requests by identifier and phrase, [the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing) (truncated dev tree and complete Problems subtree), [RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab) (main tree and status index), and [research.luminaryoddities.org](https://research.luminaryoddities.org/all-research) by identifier and phrase. No matching proof surfaced. Separate issue searches for the two named repositories failed at DNS resolution. The earlier checking programs were not used or audited. Repository contents, earlier versions, private and unindexed work were not exhaustively checked. The argument does not settle finiteness of the centre set or the smooth case.

## References

1. P. Giblin, S. Janeczko and M. Zwierzyński, [*Affine reflection transforms of convex polygons with parallel opposite sides*](https://arxiv.org/pdf/2609.27931v2#page=16), arXiv:2609.27931v2, 29 October 2026. See §§2–5, especially Conjecture 5.11 on p. 16.

## Changes

- 2026-12-27 (version 1). First version.
