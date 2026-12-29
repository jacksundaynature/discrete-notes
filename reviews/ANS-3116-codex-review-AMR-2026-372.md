# Referee report on *Compact perimeter improvements for periodic double tilings of the plane*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-372](../papers/compact-double-tilings/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-372. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked both constructions. The overlap reviewer verified the sign and geometry clarifications recorded in the README and the compact replacement argument. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `44746a5d120480eb7c1501fcdade132ee14aba37568d0ffd8b293ff1fd6860f6`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md`, lines 33–52, follows from the cited classification and the constructions in the paper. Every optimal periodic double tiling fails Definition 4.3 for
\[
0<x\le x_1\quad\text{or}\quad a<x<b.
\]
This includes both optimal types at \(x_1\) and the first two positive ties with the separated honeycombs. The abstract accurately states the extent of the result.

**PROVED — CORRECT.** At \(x=0.1048\), the strict inequalities are \(F<I_4=I<J\). The saving against the periodic optimum is between \(0.000024745\) and \(0.000024746\) per pair. The compact replacement preserves the area of every individual label.

**COMPUTED — CORRECT.** I reproduced all seven root brackets, both example inequalities, all seven manifest hashes and both saved program outputs. Independent geometry checks covered 6,226 triangle parameters and 13,001 ring parameters. An exact grid test covered 63 block sizes with disconnected generators.

**OPEN.** The argument leaves \(b\le x\le x'''\) unresolved for the square-based optimum. In particular, the ring comparison gives equality at \(b\). I found no proof gap affecting the claimed intervals.

## 1. Source, normalization and quantifiers

**PROVED — CORRECT, lines 9–31, 46–52 and 176.** I read the definitions, classification, profile, discussion of multiple generators and local-minimality question in [Nobili, Novaga and Paolini, *Periodic double tilings of the plane*, arXiv v3](https://arxiv.org/pdf/2502.08396v3).

- Pages 2–4 define the periodic cost as half the sum of generator perimeters and allow the lattice to vary for the unrestricted optimum. Areas can be normalized to sum to one by a dilation. Both sides of the perimeter comparison scale by the same factor, and dilation preserves compact containment in a ball.
- Definition 4.3 on p. 20 quantifies over every ball with finite original perimeter sum and every competing partition with the same index set, equal volumes label by label and compactly contained symmetric differences for each label. It imposes no connectedness requirement. The question quoted at lines 21–23 agrees with the source. A single ball and a finite set of changed labels suffice to disprove the definition.
- An unrestricted optimum also minimizes for its own lattice. Theorem 1.1 therefore gives bounded polygonal representatives with straight or circular edges for every optimum under consideration. This supplies the regularity needed in §2, including at a transition.
- Theorem 3.5 on p. 18 gives the three branches and both transition values in lines 25–31. The constant on the last branch is \(2\sqrt[4]3\), as in the theorem statement. The proof of item (5) in the source prints \(q_2\) there, inconsistent with its own statement, Theorem 3.2 and the value at \(x_2\). The reviewed paper uses the correct \(q_3\).
- Equation (4.1) gives \(J=12^{1/4}(\sqrt x+\sqrt{1-x})\). Restricting to \(0<x\le 1/2\) makes the three positive crossings below \(1/2\) unambiguous. The paper independently establishes their locations and signs.

## 2. Compact replacement

**PROVED — CORRECT, lines 56–83.** The proof works for disconnected period representatives and arbitrary positive real mixture coefficients. Here and below, \(p_j,q_j\) enumerate all the generators in two disjoint classes. At \(x=y\) one can use designated classes of equal-area labels. This convention makes the period area formula explicit. All applications in the claimed intervals have \(x<y\).

Let \(U\) be the union of the \(2N^2\) original cells in the block. Work first with bounded representatives. A point in the inner parallelogram covered by a translate has both translation indices in the block, by the bound \(c-1\) on generator coordinates. The outer inclusion follows from the same bound. The covolume is one, so \(|U|=N^2\). Only \(O(N)\) block indices can have closures meeting exterior cells. Away from these cells the union is locally full or empty up to null sets. Consequently its perimeter is bounded by the sum of the perimeters of the boundary cells, which is \(O(N)\). A fixed invertible change of lattice coordinates affects the strip widths and lengths by fixed factors.

For phase \(j\), the union of its generators is a fundamental domain up to null sets, of area \(d_j=p_jx+q_jy\). The identity
\[
\sum_j\alpha_jd_j=x+y=1
\]
allows parallel strips of the stated areas. Let \(D_j\) bound the diameter of a closed period representative. Almost every point more than \(D_j\) from the strip boundary lies in a retained period. Conversely, every retained period lies inside the strip. The missed area is \(O(N)\), giving
\[
\alpha_j(N-2c)^2-O(N)\le M_j\le\alpha_j(N-2c)^2.
\]
A retained period touching an omitted one lies within \(2D_j\) of the strip boundary. The disjoint interiors up to null sets and the positive period area bound the number of such periods by \(O(N)\). Each has bounded total perimeter. This proves the required union-perimeter estimate even when a period has several components.

Write \(W\) for the union of all retained cells. The two deficits are
\[
u=N^2-\sum_jp_jM_j,\qquad v=N^2-\sum_jq_jM_j.
\]
The upper bounds on \(M_j\) give \(u,v\ge0\), and the lower bounds give \(u,v=O(N)\). The remainder \(R=U\setminus W\) has
\[
|R|=ux+vy,\qquad {\rm Per}(R)\le {\rm Per}(U)+{\rm Per}(W)=O(N).
\]
Its essential support lies within fixed distance of the block and strip boundaries. Widening these neighborhoods by \(\sqrt2\) contains every entire unit square meeting \(R\) in positive area. Their number is therefore \(O(N)\).

In each such square the swept area is continuous, since moving a vertical line a distance \(\delta\) changes area by at most \(|\delta|\). Concatenate these sweeps and prescribe \(u\) increments of \(x\) and \(v\) of \(y\). This gives the exact areas, including when a cumulative target falls on a plateau or at a square boundary. Each grid edge or additional cut contributes at most twice its length to the sum of piece perimeters. This follows by splitting along the line and counting the two traces on the cut, each bounded by one. Grouping pieces under one label can only decrease the sum. There are \(O(N)\) grid edges and at most \(u+v\) further cuts of length at most one. Hence the total remainder perimeter is \(O(N)\).

Match the resulting cells to the block labels by area. Take a compact set containing the closures of all bounded old and new block representatives in the interior of a larger ball. Outside that compact set keep the original representatives literally, including any null appendages. Inside it one can assign exceptional null sets without affecting area or perimeter. The old perimeter sum in the ball is finite because only finitely many bounded translates meet it up to null sets. Unchanged labels cancel. The changed labels have their full perimeter measures inside the ball. Thus the difference of half-sums is
\[
\sum_j M_jP_j-N^2P+O(N)
=N^2\left(\sum_j\alpha_jP_j-P\right)+O(N).
\]
For each fixed strict saving this is negative for all sufficiently large \(N\). No uniform block size as \(x\) approaches a tie is needed.

## 3. Two small cells per large cell

**PROVED — CORRECT, lines 87–103.** A hexagon of side \(s\) has area \(3\sqrt3\,s^2/2\) and half-perimeter \(3s=h\sqrt A\). At a junction put \(\rho=r/\sqrt3\). The three points are separated by \(\sqrt3\rho=r\). The three circular sectors less twice the equilateral triangle have area
\[
3\frac{\pi r^2}{6}-2\frac{\sqrt3r^2}{4}
=\frac{\pi-\sqrt3}{2}r^2=x.
\]
The boundary length is \(\pi r\).

For a center vector \(C\) of length \(\rho\), the squared distance of an arc point from the junction is
\[
\rho^2+r^2+2\rho r\cos\theta,\qquad
5\pi/6\le\theta\le7\pi/6,
\]
where \(\theta\) is measured from \(C\). The maximum occurs at the endpoints and equals \(\rho^2\). The nearest distinct honeycomb vertices are distance \(s\) apart. Within each of the three incident hexagons the nearest nonincident side is at least \(\sqrt3s/2\) away, so \(\rho<s/2\) also excludes stray edges. Squaring \(2\rho<s\) gives
\[
x<\frac{\pi-\sqrt3}{5\sqrt3-\pi}.
\]
The right side exceeds \(1/4\) since \(5\pi>9\sqrt3\). The whole interval through \(x_1<0.063\) is safe.

Each original hexagon loses six thirds of a triangle by rotational symmetry, leaving \(1+x-2x=y\). There are two vertex orbits per period and the triangles receive distinct labels. This agrees with the distinction made at line 95 concerning the disconnected generator in the [source, p. 12](https://arxiv.org/pdf/2502.08396v3#page=12).

The deleted length per junction is \(3\rho=\sqrt3r\). The cost increment is \((\pi-\sqrt3)r=m\sqrt x\). The decorated phase has counts \((2,1)\), the plain phase \((0,1)\). Equal period coefficients give \((1,1)\) and cost
\[
m\sqrt x+\frac h2(\sqrt{1+x}+\sqrt{1-x})<m\sqrt x+h.
\]
Strictness follows from strict concavity for every \(x>0\). At \(x_1\) the right side is also \(I_4\), so the same argument applies to either optimal type.

## 4. Six small cells per large cell

**PROVED — CORRECT, lines 107–134.** The fundamental area is \(\sqrt3 L^2/2=1+5x\). The clearance inequality is equivalent to
\[
2(6-\pi)(1+5x)-4\sqrt3(1-x)>0.
\]
Its slope is positive and its value at \(0.07\) is positive even using \(\pi<3.142\) and \(\sqrt3<1.733\).

In the paper’s coordinates the arc is \(A+B+r(\cos\theta,\sin\theta)\) for \(\pi\le\theta\le7\pi/6\). Its horizontal coordinate increases from \(\sqrt3r/2\) to \(r<L/2\), and its vertical coordinate decreases from \(r/2\) to zero. Thus it lies inside the wedge except for its endpoints. Both radial segments have positive length. The arc bows toward \(O\) from the chord, so subtracting the circular segment gives the central area
\[
12\left(\frac{r^2}{4}-\frac{r^2}{2}\left(\frac\pi6-\frac12\right)\right)
=(6-\pi)r^2=y.
\]

The reflection across \(MV\) is \((u,v)\mapsto(L-u,v)\). The two outer pieces share the full seam \(MV\), which disappears inside their union. Its boundary follows \(V,A,B,B',A',V\), with \(BB'\) straight and of length \(L-2r>0\). Neighboring pieces along the radial sides are separated by the drawn segments. Each wedge contributes exactly one half-pentagon, giving six whole pentagons per period of area \((1+5x-y)/6=x\) each.

An independent count uses the individual perimeters. The center has perimeter \(2\pi r\), and each pentagon has perimeter
\[
\frac{\pi r}{3}+2(L/\sqrt3-r)+(L-2r).
\]
Half the center perimeter plus half of six pentagon perimeters gives
\[
P_6=(3+2\sqrt3)L-2(6-\pi)r.
\]
The phase counts \((6,1)\) and \((0,1)\) with coefficients \(1/6,5/6\) give both counts one and cost \(F\). The area fractions are \((1+5x)/6\) and \(5y/6\), summing to one.

## 5. Crossings and exact signs

**PROVED — CORRECT, lines 138–176 and `programs/bounds.py`, lines 6–94.** The change \(t=\sqrt{x/(1-x)}\) is increasing and division by \(\sqrt{1-x}\) preserves signs. The two normalized honeycomb differences have second derivatives \(-h(1+t^2)^{-3/2}\) and \(-2(1+t^2)^{-3/2}\). The first has a zero at zero and derivative \(h-m>0\) there. Strict concavity allows at most one further zero for the first and at most two for the second. The brackets below attain those counts. On \(x_2\le x<1/2\), strict concavity gives \(J<h\sqrt2=I_6\), with equality at \(1/2\).

For the normalized ring difference, put \(A=(3+2\sqrt3)\sqrt{2/\sqrt3}/6\). Its second derivative is positive precisely when
\[
6A>2\left(\frac{1+6t^2}{1+t^2}\right)^{3/2}.
\]
On the construction interval the right side is at most \(4\sqrt2<6\), and \(6A>6\). Strict convexity rules out a third zero and gives strict negativity between the two bracketed zeros. This proves the interval claim without extrapolating any sampled sign.

**COMPUTED — CORRECT, lines 159–174.** My independent integer interval calculation gave the following certificates. For each entry \(k\) in the last two columns the indicated difference lies strictly between \(k\,10^{-16}\) and \((k+1)10^{-16}\).

| Root | Difference | Left | Right | Left \(k\) | Right \(k\) |
|---|---|---:|---:|---:|---:|
| \(x_1\) | \(I_3-I_4\) | .0622546382 | .0622546383 | −578812 | 535886 |
| \(x_2\) | \(I_4-I_6\) | .3170040106 | .3170040107 | −201694 | 795373 |
| \(x'\) | \(J-I_3\) | .0376069367 | .0376069368 | 89342 | −389509 |
| \(x''\) | \(J-I_4\) | .1045385439 | .1045385440 | −14174 | 144366 |
| \(x'''\) | \(J-I_4\) | .1708941372 | .1708941373 | 61810 | −67055 |
| \(a\) | \(F-I_4\) | .0724326047 | .0724326048 | 11560 | −107156 |
| \(b\) | \(F-I_4\) | .1050777790 | .1050777791 | −41673 | 47982 |

For reproducibility, I used \(D=10^{32}\) and
\[
\pi=4(\arctan(1/2)+\arctan(1/3)).
\]
The tangent addition formula gives tangent one with the sum in \((0,\pi/2)\). For \(k=2,3\) I summed the first 60 terms of the alternating arctangent series exactly and added \(1/(121k^{121})\) for the upper bound. I rounded outward to multiples of \(1/D\). For positive intervals with integer endpoints in these units, multiplication rounds \(ac/D,bd/D\) down and up, division rounds \(aD/d,bD/c\) down and up, and square root uses \(\lfloor\sqrt{aD}\rfloor,\lfloor\sqrt{bD}\rfloor+1\). Subtraction reverses the subtrahend endpoints. I evaluated \(I_6=2\sqrt{\sqrt3}\) and \(F\) from the individual cell perimeters in §4. The integer bounds give the table by taking the floor after multiplication by \(10^{16}\) and checking the upper endpoint against the next integer.

The release’s alternate Machin formula and alternating bounds are valid. In particular, `bounds.py` lines 49–52 safely overestimate the magnitude of the subtracted product for the lower bound and underestimate it for the upper bound. The use of \(2h/\sqrt2=I_6\) at line 55 is correct.

**PROVED — CORRECT, abstract and lines 33–52, 169–176.** The disjoint brackets give
\[
0<x'<x_1<a<x''<b<x'''<x_2.
\]
The negative signs for \(J-I\) mean the separated honeycombs win, and positive signs mean the periodic optimum wins. The strict wins for the optimum below \(1/2\) occur on \((0,x')\) and \((x'',x''')\). The constructions improve the optimum throughout \((0,x_1]\cup(a,b)\). This covers the two ties \(x',x''\) and excludes \(b\) from the strict ring improvement. For \(I>J\), the pure phases with counts \((1,0),(0,1)\) and coefficients \(1,1\) satisfy the lemma.

At \(x=131/1250\), my exact bounds give
\[
\begin{aligned}
-247453699672&<10^{16}(F-I_4)<-247453699671,\\
412461450315&<10^{16}(J-I_4)<412461450316.
\end{aligned}
\]
They imply both displayed bounds in the paper. At \(x=0.11\) I get \(4891606994114<10^{16}(F-I_4)<4891606994115\), confirming the loss there.

## 6. Programs, examples and context

**COMPUTED — CORRECT, lines 178–180, `programs/geometry.py` lines 8–92, and both saved outputs.** I ran the two supplied programs sequentially with Python 3.9.6 and compared their output byte for byte with the saved files. All 11 lines of `bounds.txt` and 14 lines of `geometry.txt` matched. I also ran `run_checks.sh` on a working-folder copy. All seven SHA-256 entries and both output comparisons passed.

The supplied triangle samples were \(0.001,0.02,0.0376,0.06225\). The ring samples were \(0.07,0.073,0.10,0.10454,0.1048,0.10507,0.10508,0.11,0.17\). The controls reject the missing straight interfaces, wrong period area, false saving at \(0.11\), false upper bracket and unresolved sign. The triangle program derives the residual area by subtraction at line 51. I also measured the residual cell directly.

My independent `independent.py` used oriented closed contours. For an arc from \(u\) to \(v\) centered at \(c\) with signed minor angle \(\theta\), the contribution to signed area is
\[
\frac{c\times(v-u)+|u-c|^2\theta}{2},
\]
by integrating \((X\,dY-Y\,dX)/2\). The length is \(|u-c||\theta|\). For a line the corresponding quantities are \(u\times v/2\) and \(|v-u|\). I traced the three arcs and the entire six-corner chipped hexagon separately, then the twelve-arc center and the reflected pentagon separately.

| Construction | Tested \(x=i/100000\), inclusive | Maximum small-area error | Maximum large-area error | Maximum period-cost error |
|---|---:|---:|---:|---:|
| Two triangles | \(1\le i\le6226\) | \(4.86\cdot10^{-17}\) | \(6.67\cdot10^{-16}\) | \(8.89\cdot10^{-16}\) |
| Six pentagons | \(7000\le i\le20000\) | \(1.67\cdot10^{-16}\) | \(5.56\cdot10^{-16}\) | \(3.56\cdot10^{-15}\) |

These are floating-point checks. The geometric arguments establish the continuous ranges.

**COMPUTED — CORRECT, stress test of lines 65–83.** My `grid.py` used mesh \(1/4\). For every integer pair \((i,j)\) and \(0\le a,b<4\), assign the mesh square with lower-left mesh indices
\[
(4(i+a\bmod 2)+a,\ 4(j+b\bmod 2)+b)
\]
where the shifts mean \(i+(a\bmod2)\) and \(j+(b\bmod2)\). Give it the small label at \((i,j)\) if both residues are even and the large label otherwise. This assigns every square exactly once by its residues, with 4 and 12 squares per label. The old large generator has separated components.

For \(0\le i,j<N\), retain complete \(2\times2\) and \(4\times3\) mesh rectangles in the two strips of \([4,4N)^2\) split at \(4+4\lfloor(N-1)/4\rfloor\) in mesh coordinates. Sort the remainder by unit square and then by mesh column and row. Assign groups of 4 and 12 squares to the respective deficits. I checked equality of supports, the two area multiplicities and the half-perimeter sums by counting exposed mesh sides for every \(2\le N\le64\). All 63 cases saved perimeter. For \(N=64\) there were 7,812 retained cells, 380 deficit labels and 2,032 remaining mesh squares. The old and new half-sums were \(262144/8\) and \(92130/8\). This tests the counting and cutting procedure on a separate periodic example.

**PROVED — CORRECT, lines 182 and 188–191, within the stated context.** Section 4.2 suggests a second small triangle, and the proof of Theorem 2.6 discusses two components of one generator. The distinction about which areas can vary is accurate. The bubble article’s abstract compares the separated and mixed arrangements, the anisotropic article studies \(\ell_1\) perimeter, and the available copy of [4], §1, specifies two generators on a fixed lattice. [Primary source, pp. 12 and 19](https://arxiv.org/pdf/2502.08396v3#page=19) · [Bubble article abstract](https://pubmed.ncbi.nlm.nih.gov/15015114/) · [Anisotropic article](https://arxiv.org/abs/2607.10636)

## What failed and what I did not check

**PROVED — Scope clarification, lines 56 and 67.** I read “\(p_j\) cells of area \(x\) and \(q_j\) cells of area \(y\) per period” as an exhaustive list counting each cell once. The formula for \(d_j\) requires that convention. To eliminate ambiguity at \(x=y\), add “the generators are divided into two disjoint classes of sizes \(p_j,q_j\), exhausting the period, even when the areas coincide.” Counting the same area-\(1/2\) hexagon twice would give \(d_j=1\) for a period of actual area \(1/2\). The theorem uses distinct areas throughout.

**COMPUTED — Execution limits.** The environment denied the requested `nice` priority adjustment during the first independent check. The interpreter still ran and returned its results. I made no further priority-change attempt. The checks were small, ran sequentially and completed in seconds. I did not measure peak resident memory.

**OPEN — Unchecked scope.** I could not open the linked GitHub page for [4] through the web tool and used the local public copy for its statement. I checked the abstract of [2] and the scope of [3]. I did not audit the full proofs of the source classification and profile, the journal version against arXiv v3, the README’s account of earlier drafts or its search history. I did not establish local minimality or failure for the remaining interval \([b,x''']\), or optimality of either mixture.
