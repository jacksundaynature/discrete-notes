# Rooms with absorbing posts that cannot be lit: fewest sides

2027-01-02 (version 1)

> **Status.** AMR-2027-013, version 1. This report was first published on 2027-01-02 as AMR-2026-441; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-014](../../reviews/CLA-014-claude-review-AMR-2027-013.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** De Winter and Tokarsky [WT] determined the least number of sides of a lattice room with two sources and at most four posts, and asked for the least number with any number of posts. The answer, 10, the table for every number of posts, the bound $`N\ge w+h+8`$ and the results for many sources and for the square tiling are ours as far as we know. We found no earlier answer. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** Theorems 1, 2 and 4 are proved by hand, except that the values of $`f(M)`$ in Table 2 that Theorem 2 leaves open are computed. Theorem 3 and Theorem 5 are exhaustive computer searches, which are finite for a reason proved in the text; the value for no posts in Theorem 3 is quoted from [WT]. Two programs that share no code agree on the smaller cases, and the larger cases reproduce the numbers of rooms in [WT]. Nothing here was formalized in a proof assistant.

## Abstract

A lattice room is a polygon made of tiles of a reflection tiling whose interior contains lattice points, the sources, that no light ray with mirror reflections can join. De Winter and Tokarsky showed that on the tiling by isosceles right triangles a room with two sources has at least 24 sides, and at least 18, 17, 16 and 16 sides if 1, 2, 3 and 4 absorbing posts are allowed, and asked how far this number goes down with more posts. We prove that it goes down to 10 and no further; an exhaustive computer search shows that 10 sides need 11 posts, and gives the fewest posts for every number of sides. More generally, if the smallest box that contains the sources of a room has width $`w`$ and height $`h`$, the room has at least $`w+h+8`$ sides, whatever the number of posts. It follows that the least number of sides for at least $`M`$ sources is $`4\sqrt M+O(1)`$, and we find its exact value for infinitely many $`M`$, including all $`M=4j^2`$; without posts the number grows linearly. On the square tiling the least number for two sources is 20, by a computer search, and we prove that the growth is $`6\sqrt2\,\sqrt M+O(1)`$.

## 1. Definitions and results

We use the definitions of [WT]. A point of $`\mathbb Z^2`$ is an *A-point* if both coordinates are even, a *B-point* if both are odd, and a *C-point* otherwise. The tiling $`\mathcal T`$ has the edges of the unit squares and, in each unit square, the diagonal that joins its A-point to its B-point. So its tiles are isosceles right triangles, and diagonals meet the A- and B-points only.

A *room with $`k`$ posts* is a union $`R`$ of tiles with connected interior whose boundary is one simple closed polygon, together with $`k`$ interior B- or C-points, the *posts*, such that every other B- and C-point of $`R`$ is a corner of $`R`$. The *sources* are the interior A-points. A *side* is a maximal segment of the boundary, and $`N`$ is the number of sides, which is also the number of corners. In other words: a room is a simple polygon formed by edges of $`\mathcal T`$ such that every B- or C-point on the boundary is a corner; its posts are then all interior B- and C-points, and $`k`$ is their number. A boundary point that is an A-point may be a corner or lie inside a side.

The walls are mirrors, and light that reaches a corner or a post is absorbed. The reason for these definitions is the following fact ([WT, Lemma 2.2], after Tokarsky [T]).

**Fact.** No light ray in a room leads from a source to a source (the same one or another one).

*Proof.* The reflections in the lines of $`\mathcal T`$ preserve the lattice and the types A, B, C. So when a ray is unfolded into a straight segment, every lattice point on the segment has the same type as the point of the room that it comes from. We put the source where the ray starts at the origin. If the ray ends at a source, the segment ends at an A-point $`(2p,2q)\neq(0,0)`$. Let $`g=\gcd(p,q)`$. The point $`(p/g,q/g)`$ lies strictly inside the segment, and it is a B- or C-point since its coordinates are not both even. So the ray meets a B- or C-point of the room before its end. This is a corner or a post. ∎

Let $`f(M)`$ be the least number of sides of a room on $`\mathcal T`$ with at least $`M`$ sources, where any number of posts is allowed. Question 2 in [WT, Section 10] asks: "Do more posts lower this number, and what is the least number of sides with any number of posts?", where "this number" is 16, the least number for two sources and at most four posts.

**Theorem 1.** Let $`R`$ be a room on $`\mathcal T`$ with $`N`$ sides and at least one source, and let $`w`$ and $`h`$ be the differences of the largest and the smallest $`x`$-coordinate and $`y`$-coordinate of its sources. Then
```math
N\ \ge\ w+h+8 .
```
In particular, a room with two or more sources has at least 10 sides. This is attained, so $`f(2)=10`$.

The bound $`w+h+8`$ is not attained for all $`w`$ and $`h`$. For example, it is 8 for a single source, but 9 sides are needed (Table 2).

**Theorem 2.** Let $`M\ge1`$ and $`s=\lceil 2\sqrt M\,\rceil`$. Then $`f(M)\ge 2s+4`$. Moreover:

(a) if $`s`$ is even and $`M`$ is not an odd square, then $`f(M)=2s+4`$;

(b) if $`s`$ is odd, then $`f(M)\in\{2s+4,2s+5,2s+6\}`$;

(c) if $`M`$ is an odd square (for example $`M=1`$), then $`2s+4\le f(M)\le 2s+8`$.

Hence $`4\sqrt M+4\le f(M)\le4\sqrt M+8`$ for all $`M`$, and $`f(4j^2)=8j+4`$ for all $`j\ge1`$.

For rooms without posts, [WT] ask whether $`12M`$ is the least number of sides for $`M`$ sources, and the count (2) below, which is theirs, gives at least $`10M+2`$. So posts change the growth from linear to a square root.

**Theorem 3** (computation). Table 1 gives, for $`10\le N\le18`$, the fewest posts of a room on $`\mathcal T`$ with $`N`$ sides and at least two sources, and the number of types of such rooms with this number of posts. Two rooms have the same type if a congruence that preserves $`\mathcal T`$ and the A-points maps one to the other. The least number of sides of a room with at least two sources and at most $`k`$ posts is

| $`k`$ | 0 | 1 | 2 | 3, 4 | 5, 6 | 7, 8 | 9 | 10 | 11 or more |
|---|---|---|---|---|---|---|---|---|---|
| sides | 24 | 18 | 17 | 16 | 14 | 13 | 12 | 11 | 10 |

The entries for $`k\le4`$ are in [WT]; the one for $`k=0`$ is taken from there, and the others we computed again.

**Table 1.** Fewest posts for two or more sources on $`\mathcal T`$, with one example each. All rooms counted here have exactly two sources.

| sides | posts | types | example (corners) |
|---|---|---|---|
| 10 | 11 | 1 | `(0,3)(1,3)(3,1)(5,3)(6,3)(6,5)(5,5)(3,7)(1,5)(0,5)` |
| 11 | 10 | 1 | `(0,3)(1,3)(3,1)(5,3)(5,4)(6,4)(6,5)(5,5)(3,7)(1,5)(0,5)` |
| 12 | 9 | 6 | `(0,1)(1,1)(2,0)(3,1)(4,0)(5,1)(6,1)(6,3)(5,3)(3,5)(1,3)(0,3)` |
| 13 | 7 | 1 | `(0,1)(1,1)(2,0)(3,1)(4,0)(4,1)(5,1)(6,2)(5,2)(5,3)(3,5)(1,3)(0,3)` |
| 14 | 5 | 1 | `(0,2)(1,1)(2,1)(2,0)(3,1)(4,0)(4,1)(5,1)(6,2)(5,2)(5,3)(3,5)(1,3)(1,2)` |
| 15 | 5 | 13 | `(0,1)(1,1)(2,0)(2,1)(3,1)(4,0)(4,1)(5,1)(6,2)(5,2)(5,3)(3,5)(1,3)(1,2)(0,2)` |
| 16 | 3 | 4 | `(0,2)(1,1)(2,1)(2,0)(3,1)(4,0)(4,1)(5,1)(6,2)(5,3)(4,3)(4,4)(3,3)(2,4)(2,3)(1,3)` |
| 17 | 2 | 6 | `(0,2)(1,1)(2,1)(2,0)(3,1)(4,0)(4,1)(5,1)(5,2)(6,2)(5,3)(4,3)(4,4)(3,3)(2,4)(2,3)(1,3)` |
| 18 | 1 | 5 | `(0,2)(1,1)(2,1)(2,0)(3,1)(4,0)(4,1)(5,1)(5,2)(6,2)(5,3)(4,3)(4,4)(3,3)(2,4)(2,3)(1,3)(1,2)` |

The room with 10 sides is the following one. `#` is a corner, `o` an A-point inside a side, `S` a source, `+` a post; the sources are $`(2,4)`$ and $`(4,4)`$.

```
y=7   . . . # . . .
y=6   . . o + o . .
y=5   # # + + + # #
y=4   o + S + S + o
y=3   # # + + + # #
y=2   . . o + o . .
y=1   . . . # . . .
```

The results on the square tiling are in Section 6.

## 2. Sides, and the length of a path

**Lemma 1.** Every side of a room on $`\mathcal T`$ is of one of the following kinds.

* *short straight*: horizontal or vertical of length 1, joining a C-point to an A- or a B-point;
* *long straight*: horizontal or vertical of length 2, joining two C-points, with an A-point in the middle;
* *short diagonal*: a vector $`(\pm1,\pm1)`$, joining an A-point to a B-point;
* *long diagonal*: a vector $`(\pm2,\pm2)`$, joining two B-points, with an A-point in the middle.

*Proof.* On a horizontal or vertical line of $`\mathcal T`$ the lattice points alternate between A and C, or between B and C. On a diagonal line they alternate between A and B. A side has no B- or C-point in its interior, so there is at most one lattice point in its interior, and this is an A-point. The two neighbours of an A-point on a straight line are C-points, and on a diagonal they are B-points. ∎

Put $`\varphi(p)=1`$ if $`p`$ is a B-point, and $`\varphi(p)=0`$ if $`p`$ is an A- or a C-point.

**Lemma 2.** Let $`p`$ and $`q`$ be corners of a room on $`\mathcal T`$, and let $`m\ge0`$ consecutive sides lead from $`p`$ to $`q=p+(d_1,d_2)`$. Then
```math
|d_1|+|d_2|\ \le\ 2m+\varphi(p)+\varphi(q).
```

*Proof.* The reflections $`x\mapsto-x`$ and $`y\mapsto-y`$ preserve $`\mathcal T`$ and the types of the points. So we may assume $`d_1,d_2\ge0`$. Let the *gain* of a side with vector $`(a,b)`$ (in the direction of the path) be $`a+b-2`$. We have to show that the sum of the gains is at most $`\varphi(p)+\varphi(q)`$.

By Lemma 1 the side $`(2,2)`$ has gain 2. We call it *good*. All other sides have gain at most 0: a short straight side has gain $`-1`$ or $`-3`$, a long straight one $`0`$ or $`-4`$, the side $`(1,1)`$ has gain 0, a diagonal side in the direction $`\pm(1,-1)`$ has gain $`-2`$, and $`(-1,-1)`$ and $`(-2,-2)`$ have gain $`-4`$ and $`-6`$.

If there is no good side, the sum is at most 0. Otherwise let there be $`r\ge1`$ good sides. They begin and end at B-points.

*Between two consecutive good sides.* Consecutive sides of the room are not parallel, so the part of the path between the two good sides is not empty. Its first side begins at a B-point and is not parallel to $`(1,1)`$. So it is a short straight side, which ends at a C-point, or a diagonal side in the direction $`\pm(1,-1)`$. Likewise its last side ends at a B-point, and it is a short straight side that begins at a C-point, or a diagonal side in the direction $`\pm(1,-1)`$. If one of the two is diagonal, its gain is $`-2`$. If both are short straight sides, they are different sides, each with gain at most $`-1`$. In both cases the sum of the gains of this part is at most $`-2`$.

*Before the first good side.* The sum of the gains is at most 0. If $`p`$ is not a B-point, this part is not empty, and its last side ends at a B-point and is not parallel to $`(1,1)`$, so its gain is at most $`-1`$. Hence the sum is at most $`\varphi(p)-1`$ in both cases. In the same way the sum after the last good side is at most $`\varphi(q)-1`$.

Altogether the sum is at most $`2r-2(r-1)+\varphi(p)-1+\varphi(q)-1=\varphi(p)+\varphi(q)`$. ∎

## 3. Proof of Theorem 1

Let $`y_1\le y_2`$ be the smallest and the largest $`y`$-coordinate of a source, so $`h=y_2-y_1`$, and define $`x_1\le x_2`$ in the same way. All four numbers are even. Let $`t`$ be any corner of $`R`$ with the largest $`y`$-coordinate $`y(t)`$; this is the largest $`y`$-coordinate on $`R`$, and it is an integer.

**Claim.** $`y(t)\ge y_2+2+\varphi(t)`$.

*Proof.* Let $`(a,y_2)`$ be a source and $`c=(a,y_2+1)`$, a C-point. The segment between them is an edge of $`\mathcal T`$. Since it starts at an interior point of $`R`$ and the boundary consists of edges of $`\mathcal T`$, all its points except possibly $`c`$ are interior. If $`c`$ is an interior point too, then $`R`$ contains points above $`c`$. If $`c`$ is on the boundary, it is a corner, and since no diagonal meets $`c`$, one horizontal and one vertical side meet at $`c`$. The vertical one does not go down, because the edge below $`c`$ is interior, so it goes up. In both cases the largest $`y`$-coordinate of $`R`$ is larger than $`y_2+1`$. So $`y(t)\ge y_2+2`$, which is the claim if $`\varphi(t)=0`$. If $`\varphi(t)=1`$, then $`y(t)`$ is odd and $`y_2+2`$ is even, so $`y(t)\ge y_2+3`$. ∎

Let $`b`$, $`l`$, $`r`$ be corners with the smallest $`y`$-, the smallest $`x`$- and the largest $`x`$-coordinate. The symmetries of $`\mathcal T`$ give the corresponding inequalities for them. So the differences $`X=x(r)-x(l)`$ and $`Y=y(t)-y(b)`$ satisfy
```math
X+Y\ \ge\ w+h+8+\varphi(t)+\varphi(b)+\varphi(l)+\varphi(r).
```
Now go once around the polygon. The four points $`t,b,l,r`$, in the order in which they occur on it, divide the closed path into four parts with $`m_1+m_2+m_3+m_4=N`$ sides. If some of the points coincide, the corresponding $`m_i`$ are 0, and Lemma 2 also holds in this case. Since the path visits $`l`$ and $`r`$ and returns, the sum of the numbers $`|d_1|`$ over the four parts is at least $`2X`$. Likewise the sum of the $`|d_2|`$ is at least $`2Y`$. Each of the four points is an end of two parts. So Lemma 2 gives
```math
2X+2Y\ \le\ 2N+2\bigl(\varphi(t)+\varphi(b)+\varphi(l)+\varphi(r)\bigr).
```
The two inequalities give $`N\ge w+h+8`$. Two different sources have $`w+h\ge2`$, so $`N\ge10`$. The room with 10 sides in Table 1 shows that this is attained. ∎

The number of posts does not occur in this proof, and the posts are not used in any way except that they make the room a room.

## 4. Proof of Theorem 2

**Lower bound.** Let $`R`$ have at least $`M`$ sources, and let $`\alpha=w/2+1`$, $`\beta=h/2+1`$. The sources are points with even coordinates in a box, so $`M\le\alpha\beta\le(\alpha+\beta)^2/4`$. Since $`\alpha+\beta`$ is an integer, it is at least $`s=\lceil2\sqrt M\,\rceil`$. By Theorem 1, $`N\ge w+h+8=2(\alpha+\beta)+4\ge2s+4`$.

**Zigzag rooms.** For even $`\alpha,\beta\ge2`$ let $`Z(\alpha,\beta)`$ be the polygon with the following corners, in this order. We call the zigzag paths through the four lists its four *walls*.

* bottom: $`(2i-1,-3)`$ for even $`i`$ and $`(2i-1,-1)`$ for odd $`i`$, where $`i=0,1,\dots,\alpha`$;
* right: $`(2\alpha+1,2i-1)`$ for even $`i`$ and $`(2\alpha-1,2i-1)`$ for odd $`i`$, where $`i=0,1,\dots,\beta`$;
* top: $`(2i-1,2\beta+1)`$ for even $`i`$ and $`(2i-1,2\beta-1)`$ for odd $`i`$, where $`i=\alpha,\alpha-1,\dots,0`$;
* left: $`(-3,2i-1)`$ for even $`i`$ and $`(-1,2i-1)`$ for odd $`i`$, where $`i=\beta,\beta-1,\dots,0`$.

For $`\alpha=\beta=2`$ this is

```
y= 5   . . # . . . # . .
y= 4   . o + o . o + o .
y= 3   # + + + # + + + #
y= 2   . o + S + S + o .
y= 1   . . # + + + # . .
y= 0   . o + S + S + o .
y=-1   # + + + # + + + #
y=-2   . o + o . o + o .
y=-3   . . # . . . # . .
```

**Lemma 3.** $`Z(\alpha,\beta)`$ is a room on $`\mathcal T`$ with $`2(\alpha+\beta)+4`$ sides and $`\alpha\beta`$ sources. It has $`3\alpha\beta+2\alpha+2\beta+5`$ posts.

*Proof.* All corners are B-points, and consecutive ones differ by $`(\pm2,\pm2)`$; for the four steps from one of the lists to the next this is because $`\alpha`$ and $`\beta`$ are even. So all sides are long diagonals. Consecutive sides are perpendicular: inside a list this is clear, and at the corner $`(2\alpha-1,-3)`$, for example, the last side of the bottom has the direction $`(1,-1)`$ and the next side goes to $`(2\alpha+1,-1)`$ in the direction $`(1,1)`$, and after it the right wall begins in the direction $`(-1,1)`$. The other three corners are similar. So every B-point on the boundary is a corner and no C-point is on the boundary. Each wall is the graph of a function over an axis, so it does not meet itself. The bottom wall lies in $`-3\le y\le-1`$, $`-1\le x\le2\alpha-1`$ and the right wall in $`2\alpha-1\le x\le2\alpha+1`$, $`-1\le y\le2\beta-1`$. They have no common point, since the bottom wall reaches $`x=2\alpha-1`$ only at the height $`-3`$. The same holds for the other pairs of neighbouring walls. Opposite walls are disjoint because $`\alpha,\beta\ge2`$, and the four sides between the walls are disjoint from each other and meet the walls only at their ends. So the polygon is simple. The number of sides is $`2\alpha+2\beta+4`$.

The A-points $`(x,y)`$ with $`0\le x\le2\alpha-2`$ and $`0\le y\le2\beta-2`$ are interior. The A-points with $`y=-2`$ and $`0\le x\le 2\alpha-2`$ are the midpoints of the sides of the bottom wall, and $`(2\alpha,-2)`$ is the midpoint of the side that joins the bottom to the right wall; by symmetry all A-points next to the box are on the boundary, and those farther away are outside. So there are $`\alpha\beta`$ sources.

The polygon arises from the octagon with the corners $`(-1,-3)`$, $`(2\alpha-1,-3)`$, $`(2\alpha+1,-1)`$, $`\dots`$, $`(-3,-1)`$, which has the area $`(2\alpha+4)(2\beta+4)-8`$, by removing $`\alpha+\beta`$ triangles of area 4. So its area is $`4\alpha\beta+4\alpha+4\beta+8`$. There are $`2N`$ lattice points on the boundary. By Pick's theorem the number of interior lattice points is $`4\alpha\beta+4\alpha+4\beta+8-N+1=4\alpha\beta+2\alpha+2\beta+5`$. ∎

**Upper bounds.** Let $`\sigma\ge4`$ be even. If $`4\mid\sigma`$, the room $`Z(\sigma/2,\sigma/2)`$ has $`\sigma^2/4`$ sources, and if $`\sigma\equiv2`$ modulo 4, the room $`Z(\sigma/2-1,\sigma/2+1)`$ has $`\sigma^2/4-1`$ sources. Both have $`2\sigma+4`$ sides. Call this number of sources $`z(\sigma)`$. By definition of $`s`$ we have $`M\le s^2/4`$.

(a) Let $`s`$ be even. If $`4\mid s`$, then $`M\le z(s)`$. If $`s\equiv2`$ modulo 4, then $`s^2/4`$ is an odd square, and since $`M`$ is not an odd square, $`M\le s^2/4-1=z(s)`$; here $`s\ge6`$, because $`s=2`$ means $`M=1`$. So $`f(M)\le2s+4`$.

(b) Let $`s`$ be odd. Then $`s\ge3`$ and $`M\le s^2/4\le(s+1)^2/4-1\le z(s+1)`$. So $`f(M)\le2(s+1)+4`$.

(c) Let $`M`$ be an odd square. Then $`s=2\sqrt M\equiv2`$ modulo 4, and $`M<(s+2)^2/4=z(s+2)`$. So $`f(M)\le2(s+2)+4`$.

In all cases $`2s+4\ge4\sqrt M+4`$. For the upper bound, $`f(M)\le2s+6<2(2\sqrt M+1)+6=4\sqrt M+8`$ in (a) and (b), and $`f(M)\le2s+8=4\sqrt M+8`$ in (c). Finally $`M=4j^2`$ has $`s=4j`$. ∎

The first values are the following. Those not determined by Theorem 2 come from the computation in Section 5.

**Table 2.**

| $`M`$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| $`2s+4`$ | 8 | 10 | 12 | 12 | 14 | 14 | 16 | 16 | 16 |
| $`f(M)`$ | 9 | 10 | 12 | 12 | 15 | 16 | 16 | 16 | 18 |

So each of the three values in (b) occurs: $`f(2)=2s+4`$, $`f(5)=2s+5`$ and $`f(6)=2s+6`$. The largest number of sources is not monotone in the number of sides: it is 4 for 12 sides and 3 for 13 sides, and 8 for 16 sides and 7 for 17 sides.

**How many posts are needed.** Let a room have $`M`$ sources, $`k_C`$ posts at C-points, $`k_B`$ posts at B-points and $`e`$ A-points inside sides. Then
```math
N\ \ge\ 10M+2+2e-4k_C-2k_B .\qquad\text{(2)}
```
This follows from the more precise equation [WT, (4.2)]. For completeness we give the argument. Every tile has exactly one vertex at a C-point. A C-point on the boundary is a corner and belongs to one or three tiles of the room, and a post at a C-point belongs to four. So the number of tiles is $`T\ge3c+4k_C`$, where $`c`$ is the number of C-points in three tiles. Consider the edges of $`\mathcal T`$ that join an A- to a C-point and run through the interior of the room. There is one at each C-point in three tiles, there are two at each post of type C, and none at a C-point in one tile. On the other hand there are four at each source and at least one at each A-point inside a side. So $`c+2k_C\ge4M+e`$, and $`T\ge12M+3e-2k_C`$. By Pick's theorem, $`T=2(M+k_B+k_C)+(N+e)-2`$, since the area is $`T/2`$. Both together give (2).

So rooms with $`O(\sqrt M)`$ sides need at least $`\frac52M-O(\sqrt M)`$ posts, and the zigzag rooms with $`\alpha=\beta`$ have $`3M+O(\sqrt M)`$.

## 5. The enumeration

**Why it is finite.** Let $`N`$ be given. A translation by a vector with even coordinates preserves $`\mathcal T`$ and the types of the points, so we may put the lowest corner (the leftmost one, if there are several) at $`(0,0)`$, $`(1,0)`$, $`(0,1)`$ or $`(1,1)`$. From each corner there are at most eight directions, and by Lemma 1 at most one short and one long side in each direction. So there are finitely many polygons with $`N`$ sides, and a search that adds one side after the other finds all of them. It can stop a branch when the path meets itself, when it goes below the first corner (or to the left of it at the same height), when two consecutive sides (also the last and the first one) are parallel, or, by Lemma 2, when $`|d_1|+|d_2|>2m+2`$ for the vector $`(d_1,d_2)`$ back to the start and the number $`m`$ of sides that are left. Two edges of $`\mathcal T`$ meet only at lattice points, so it suffices to compare lattice points to see whether the path meets itself. Every polygon is found in both directions, and we keep the counterclockwise one.

A simple polygon found in this way is a room, and its posts are determined. We count *rooms* up to translations by even vectors, and types as in Theorem 3.

**Programs.** `rooms.cpp` carries out this search and computes the numbers of sources and posts with exact integers. Table 3 gives the number of all rooms, including those without a source, the largest number of sources, and the least value of $`N-w-h`$ among the rooms with a source.

**Table 3.**

| $`N`$ | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|
| all rooms | 1520 | 5082 | 17024 | 60065 | 206424 | 753878 | 2682236 | 10014594 | 37084228 | 140105662 |
| most sources | 1 | 2 | 2 | 4 | 3 | 4 | 5 | 8 | 7 | 9 |
| least $`N-w-h`$ | 9 | 8 | 9 | 8 | 9 | 8 | 9 | 8 | 9 | 8 |

The search finds no room with a source and 8 or fewer sides. For odd $`N`$ the value 8 is impossible, as $`w`$ and $`h`$ are even.

**Checks.**

* `walk.cpp` is a second enumeration without shared code. It walks along the single edges of the tiling, does not use Lemma 2, finds the interior by a flood fill of the triangles, and tests Pick's theorem and the equation [WT, (4.2)] for every room. Its complete lists (number of rooms for each pair of numbers of sources and posts) agree with those of `rooms.cpp` for $`9\le N\le14`$ on $`\mathcal T`$ and for even $`N`$ from 12 to 28 on the square tiling.
* For $`N=16,17,18`$ the search finds 4, 6 and 5 types with 3, 2 and 1 posts. These are the numbers in [WT, Theorems 4.2 and 4.3], found there by a different method (sets of tiles). It also finds 18, 48 and 28 rooms. In [WT] the numbers are 9, 24 and 14 for a fixed pair of sources, and there are two such pairs up to translation, a horizontal and a vertical one.
* An earlier Claude session had written two exploratory programs for $`N\le15`$. Their numbers agree with Table 1. We had seen them before we wrote ours.
* `families.py` checks the examples in Tables 1 and 4, the rooms $`Z(\alpha,\beta)`$ for $`\alpha,\beta\le20`$ and the rooms of Section 6.

Theorem 3 follows from Table 1 and, for $`k=0`$, from [WT, Theorem 5.1]. Rooms with 19 to 23 sides do not matter for the table in Theorem 3, since without posts there is no such room with two sources, and with one post 18 sides are enough.

## 6. The square tiling

The tiling $`\mathcal S`$ consists of the unit squares, with the same A-, B- and C-points. A room with posts on $`\mathcal S`$ is defined as before: a simple polygon formed by edges of unit squares such that every B- or C-point on the boundary is a corner. So these are the rooms on $`\mathcal T`$ without diagonal sides, and their sides are horizontal and vertical in turn. The fact in Section 1 holds with the same proof, since the reflections in the lines of $`\mathcal S`$ also preserve the types. Without posts, the least number of sides for two sources is 34 [WT, Theorem 5.2]. [WT] do not treat posts on $`\mathcal S`$.

Let $`f_{\mathcal S}(M)`$ be the least number of sides of a room on $`\mathcal S`$ with at least $`M`$ sources and any number of posts.

**Theorem 4.** Let $`u=x+y`$ and $`v=x-y`$, and let $`U`$ and $`V`$ be the differences of the largest and the smallest value of $`u`$ and of $`v`$ on the sources of a room on $`\mathcal S`$ with $`N`$ sides. Then $`N\ge\frac32(U+V)-2`$. Consequently
```math
6\sqrt{2M-1}-8\ \le\ f_{\mathcal S}(M)\ <\ 6\sqrt{2M+1}+30\qquad(M\ge1).
```

**Theorem 5** (computation). The least number of sides of a room on $`\mathcal S`$ with at least two sources and at most $`k`$ posts is 34, 24, 22 and 20 for $`k=0`$, $`k\in\{1,2\}`$, $`k\in\{3,4\}`$ and $`k\ge5`$. In particular $`f_{\mathcal S}(2)=20`$.

**Table 4.** Fewest posts for two or more sources on $`\mathcal S`$.

| sides | posts | types | example (corners) |
|---|---|---|---|
| 20 | 5 | 7 | `(0,1)(1,1)(1,0)(2,0)(2,1)(3,1)(3,0)(5,0)(5,1)(6,1)(6,2)(5,2)(5,3)(4,3)(4,5)(3,5)(3,4)(1,4)(1,3)(0,3)` |
| 22 | 3 | 7 | `(0,1)(1,1)(1,0)(2,0)(2,1)(3,1)(3,0)(4,0)(4,1)(5,1)(5,2)(6,2)(6,3)(5,3)(5,4)(3,4)(3,3)(2,3)(2,4)(1,4)(1,3)(0,3)` |
| 24 | 1 | 2 | `(0,1)(1,1)(1,0)(2,0)(2,1)(3,1)(3,0)(4,0)(4,1)(5,1)(5,2)(6,2)(6,3)(5,3)(5,4)(4,4)(4,3)(3,3)(3,4)(2,4)(2,3)(1,3)(1,2)(0,2)` |

The same search finds no room with two sources and at most 18 sides, none without posts and at most 32 sides, and 14 types without posts and with 34 sides, as in [WT]. The number of sides on $`\mathcal S`$ is always even.

### Proof of the lower bound in Theorem 4

**Lemma 4.** If $`m\ge1`$ consecutive sides of a room on $`\mathcal S`$ lead from $`p`$ to $`p+(d_1,d_2)`$, then $`\max(|d_1|,|d_2|)\le(2m+4)/3`$.

*Proof.* By symmetry we consider $`d_1`$, so only the horizontal sides matter. By Lemma 1 they have length 1, or length 2 if they join two C-points with an A-point in the middle. Consider a horizontal side of length 2. Its ends have an odd $`x`$- and an even $`y`$-coordinate. So the next vertical side lies on a line with odd $`x`$, which contains no A-point, and it has length 1 and ends at a B-point. The next horizontal side lies on a line with odd $`y`$, so it also has length 1, and it ends at a C-point with even $`x`$ and odd $`y`$. The next vertical side ends at a point with the same even $`x`$, which is an A-point or again a C-point with odd $`y`$. In the first case the next horizontal side has length 1, since it starts at an A-point, and in the second case since $`y`$ is odd. So the two horizontal sides that follow a horizontal side of length 2 have length 1. Hence three consecutive horizontal sides have total length at most 4, and $`q`$ consecutive ones have total length at most $`(4q+2)/3`$, which is clear for $`q=0,1,2`$ and then follows for $`q+3`$ from $`q`$. Here $`q\le(m+1)/2`$. ∎

*Proof of the lower bound.* A source is an interior point, so some corner of the room has a larger value of $`u`$, and since $`u`$ is an integer at lattice points, the largest value of $`u`$ on the room is larger by at least 1 than on the sources. The same holds for the smallest value and for $`v`$. Choose four corners where $`u`$ and $`v`$ have their largest and smallest values on the room. As in Section 3 they divide the boundary into four parts with $`m_1+\dots+m_4=N`$ sides. For a vector $`(d_1,d_2)`$ we have $`\max(|d_1|,|d_2|)=\frac12(|d_1+d_2|+|d_1-d_2|)`$. The sum of $`|d_1+d_2|`$ over the four parts is at least $`2(U+2)`$, and that of $`|d_1-d_2|`$ is at least $`2(V+2)`$. So Lemma 4 (which also holds for $`m=0`$) gives
```math
(U+2)+(V+2)\ \le\ \sum_{i=1}^4\frac{2m_i+4}3=\frac{2N+16}3 ,
```
which is $`N\ge\frac32(U+V)-2`$.

At an A-point $`u`$ and $`v`$ are even and $`u/2+v/2=x`$ is even. So the sources correspond to squares of one colour of a chessboard with $`\alpha=U/2+1`$ times $`\beta=V/2+1`$ squares, and $`M\le(\alpha\beta+1)/2`$. Hence $`\alpha+\beta\ge2\sqrt{\alpha\beta}\ge2\sqrt{2M-1}`$, and $`N\ge\frac32(2(\alpha+\beta)-4)-2=3(\alpha+\beta)-8\ge6\sqrt{2M-1}-8`$. ∎

### Proof of the upper bound in Theorem 4

Let $`W_1`$ be the sequence of steps $`(1,0),(0,2),(1,0),(0,1),(2,0),(0,1)`$, whose sum is $`(4,4)`$. Let $`W_2,W_3,W_4`$ arise from $`W_1`$ by replacing $`(x,y)`$ by $`(-x,y)`$, $`(-x,-y)`$ and $`(x,-y)`$. For $`j,k\ge1`$ let $`D(j,k)`$ be the closed path that starts at $`(1,1)`$ and consists of $`j`$ times $`W_1`$, $`k`$ times $`W_2`$, $`j`$ times $`W_3`$ and $`k`$ times $`W_4`$.

**Lemma 5.** $`D(j,k)`$ is a room on $`\mathcal S`$ with $`12(j+k)`$ sides and $`8jk-2(j+k)`$ sources.

*Proof.* The steps are horizontal and vertical in turn, also where one sequence ends and the next one begins. So each step is a side. Each $`W_i`$ maps $`(1,1)`$ to a point that is congruent to it modulo 4, so for the types of the points it suffices to look at one copy of each $`W_i`$. In $`W_1`$ the corners are $`(1,1),(2,1),(2,3),(3,3),(3,4),(5,4),(5,5)`$, and the two sides of length 2 have the midpoints $`(2,2)`$ and $`(4,4)`$, which are A-points. The reflections in the lines $`x=1`$ and $`y=1`$ preserve the types. So all B- and C-points on the boundary are corners.

Let $`P_0=(1,1)`$, $`P_1=P_0+(4j,4j)`$, $`P_2=P_1+(-4k,4k)`$ and $`P_3=P_0+(-4k,4k)`$. The $`i`$-th of the four parts leads from $`P_{i-1}`$ to $`P_i`$ (with $`P_4=P_0`$). By the list of corners, the first part stays in the strip $`-1\le v\le1`$ around the line $`v=0`$ through $`P_0`$ and $`P_1`$, and it contains all A-points on this line between $`P_0`$ and $`P_1`$. By symmetry the other parts stay within distance 1, measured in $`u`$ or $`v`$, of the lines $`u=8j+2`$, $`v=-8k`$ and $`u=2`$, and contain the A-points of these lines between $`P_1,P_2`$, between $`P_2,P_3`$ and between $`P_3,P_0`$.

The path is simple. Each part is monotone in $`x`$ and $`y`$, so it does not meet itself. The first and the third part lie in disjoint strips, and so do the second and the fourth. The first part lies in $`y\le4j+1`$, and it reaches this height only at $`P_1`$, since its last step is vertical; the second part lies in $`y\ge4j+1`$. So they have only $`P_1`$ in common. The second part lies in $`x\ge x(P_2)`$ and the third in $`x\le x(P_2)`$, and the third part begins with a horizontal step, so $`P_2`$ is the only common point. The other two pairs are similar: the third part reaches the height of $`P_3`$ only at $`P_3`$, by a vertical step, and the fourth part lies below; the fourth part lies in $`x\le1`$, and the first part lies in $`x\ge1`$ and leaves $`x=1`$ with its first step.

Hence the A-points with $`2<u<8j+2`$ and $`-8k<v<0`$ are the sources: $`u`$ and $`v`$ are even at A-points, so these points are at distance at least 2 from the four lines and are enclosed by the path; the A-points on the sides of this rectangle are on the boundary, and the remaining ones are outside. They correspond to the pairs $`(u/2,-v/2)`$ with $`2\le u/2\le4j`$, $`1\le-v/2\le4k-1`$ and equal parity. Among the values of $`u/2`$ there are $`2j`$ even and $`2j-1`$ odd ones, and among those of $`-v/2`$ there are $`2k-1`$ even and $`2k`$ odd ones. So the number is $`2j(2k-1)+(2j-1)2k=8jk-2j-2k`$. ∎

*Proof of the upper bound.* $`D(j,j)`$ has $`24j`$ sides and $`8j^2-4j`$ sources. Let $`j`$ be the least positive integer with $`8j^2-4j\ge M`$. If $`j=1`$, then $`f_{\mathcal S}(M)\le24`$. Otherwise $`i=j-1`$ satisfies $`M>8i^2-4i=8(i-\frac14)^2-\frac12`$, so $`i<\frac14+\frac14\sqrt{2M+1}`$ and $`f_{\mathcal S}(M)\le24(i+1)<30+6\sqrt{2M+1}`$. ∎

**Remark.** The constant $`-2`$ in Theorem 4 is not best possible. In all rooms on $`\mathcal S`$ with at most 34 sides and a source, our computation shows $`N\ge\frac32(U+V)+12`$ (the review extended this to 40 sides). Equality holds for the rooms $`D(j,k)`$, among others: for them $`U=8j-4`$ and $`V=8k-4`$. We have not proved this inequality in general. It would give $`f_{\mathcal S}(2)\ge18`$ by hand, and 20 remains a result of the computation.

## 7. Questions

1. What is $`f(M)`$ if $`\lceil2\sqrt M\,\rceil`$ is odd, or if $`M`$ is an odd square?
2. Is $`N\ge\frac32(U+V)+12`$ for every room with a source on $`\mathcal S`$?
3. What is the least number of posts of a room with at least $`M`$ sources and $`f(M)`$ sides?
4. This report only treats rooms whose boundary is one simple polygon, as in the question of [WT]. What happens if holes and partitions are combined with posts?

## 8. Prior work and searches

* [WT] is the source of the question. We read the definitions, Section 4.2 with the proof of Theorem 4.3, and Section 10 in full on the arXiv page (version 1 of November 2026, the only one listed in the copy we saw), and the rest through automatic summaries. The abstract says that programs and coordinates accompany the paper. We read the front page of the authors' repository through an automatic summary; it mentions nothing beyond three posts. We could not open its folders, so we do not know whether the programs there were run for more posts.
* A page by Jandhyala [J] (14 December 2026) gives a simple 22-gon with two mutually invisible points and so answers another question of [WT]. It does not mention posts, according to an automatic summary. A page on the site VibeMathed lists the results of [WT] only.
* The older papers [T] and the letter with post rooms that [WT] cite were not read.

On 2027-01-02 four sessions searched the web in several wordings for an answer, for follow-up papers, for posts on the square tiling and for bounds with many sources. Nothing was found. Search pages of arXiv and Zenodo and lists of citing papers were not consulted. The number 10 is found by a short computation, so others may have found it.

## 9. Computation and review

`bash run_checks.sh` needs Python 3 and a C++17 compiler. It repeats everything up to 16 sides on $`\mathcal T`$ and up to 32 on $`\mathcal S`$, compares the two enumerations, and takes about one minute on four cores. `bash run_checks.sh --full` adds 17 and 18 sides on $`\mathcal T`$ and 34 on $`\mathcal S`$ and takes about four minutes. All computations use integers only.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature were not checked by it. It read every proof and found no error in a theorem, a lemma or a number. With its own program, which does not use Lemmas 2 and 4, it obtained all entries of Tables 1 to 4 for up to 18 sides on $`\mathcal T`$ and up to 34 on $`\mathcal S`$, and it checked Theorem 1 for up to 19 sides, the inequality in Question 2 for up to 40 sides, and the two families for small parameters. With 19 sides it found rooms with two sources and one post and none without posts.

It reported gaps in the exposition and some statements that claimed too much: the abstract did not separate what is proved from what is computed, the terms in (2) were not defined, and several small steps (integrality in Section 3, coinciding points, the two directions of a polygon, the walls in Lemma 3) were not written out. These were corrected, and the proof of (2) was added. The corrected text and this added proof were not reviewed again. No human has checked anything.

## References

* [J] V. Jandhyala, *A simple 22-gon with two mutually invisible points*, preprint, 14 December 2026, vamshij.com.
* [T] G. W. Tokarsky, *Polygonal rooms not illuminable from every point*, American Mathematical Monthly 102 (1995), 867-879 (not read; cited after [WT]).
* [WT] J. C. F. de Winter, G. W. Tokarsky, *Unilluminable rooms: minimal examples, classifications and exceptions*, arXiv:2611.13226, 2026.
