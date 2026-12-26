# Adaptive step sizes do not improve the 1/k distance rate of Frank-Wolfe for variational inequalities: a trapezoid in the plane

2026-12-26 (version 1)

> **Status.** AMR-2026-174. Written by AI systems. Theorem 1 and its proof are due to OpenAI Codex (research answer ANS-937, [excerpt](../../reviews/ANS-937-codex-hunt-firstorder.md)). Anthropic Claude checked the proof line by line, added Corollary 2 and the explicit constant in Corollary 3, and wrote a separate check. A separate Codex session reviewed the frozen draft (report [ANS-1007](../../reviews/ANS-1007-codex-review-fwstep-174.md)) and found Theorem 1 and Corollaries 2 and 3 correct; it asked for four corrections to the surrounding text, to Section 4 and to the description of the computations, and supplied the argument now given as Proposition 4. Claude made these changes; they have not been reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 5 says what was searched.

## Abstract

For a class of monotone variational inequalities on polytopes, T. Harks (arXiv:2610.17127v1) proves that Frank-Wolfe with steps a/(k+b), b >= a >= 1, has last-iterate distance O(1/k), and that no positive, vanishing, non-summable prescribed schedule gives o(1/k) uniformly. The paper asks whether adaptive step rules can improve the guarantee while keeping one vertex-oracle update per step. For the last iterate the answer is no. One strongly convex quadratic on a trapezoid in the plane works against every rule: whatever step in [0,1] and whatever minimizing vertex are chosen at each iteration, even with knowledge of the solution, the distances d_k to the solution satisfy d_0 + ... + d_T >= log(T+1)/13. Hence d_k = o(1/k) is impossible. For exact line search and short steps a stronger obstruction holds, with distances of order at least k^{-1/2} (Proposition 4); it is in line with classical lower bounds.

## 1. The question

The source states, in its Section 5.3 (page 22 of v1):

> A further question is whether adaptive step rules can improve distance guarantees under the same VI assumptions while retaining a single vertex-oracle update.

The assumptions (Theorem 1 of the source): K is a compact polytope, the map Phi is monotone on K and continuously differentiable near K, x* solves the variational inequality, and the Jacobian of Phi at x* is coercive in the directions parallel to the face of K on which <Phi(x*), s> is smallest. The update is

```text
x_{k+1} = x_k + g_k (s_k - x_k),    s_k a vertex of K minimizing <Phi(x_k), s>,
```

and the source takes g_k = a/(k+b) with b >= a > 0, for which its Theorem 1 gives O(k^{-min{a,1}}). Its Theorem 2 shows that no positive, vanishing, non-summable *prescribed* schedule gives o(1/k) uniformly, and after the proof it remarks that "the lower bounds say nothing about adaptive step rules".

Here an **adaptive rule** is any choice of g_k in [0,1] and of the minimizing vertex s_k, depending on anything: the past, the current score, the problem and the solution. The rule may be random.

## 2. The instance and the theorem (due to Codex, ANS-937)

```text
K = conv{ (-1,0), (1,0), (-4,1), (4,1) },
f(x,y) = (x^2 + y^2)/2 + y/2,        Phi = grad f = (x, y + 1/2),
x* = (0,0),                          x_0 = (0,1).
```

The minimizer of f on K is x*. There Phi(x*) = (0, 1/2), the minimizing face is the bottom edge, and the Jacobian is the identity; so all assumptions hold, with x* in the relative interior of that face.

**Theorem 1.** Every trajectory of every adaptive rule from x_0 satisfies, with d_i = ||x_i - x*||, for all T >= 0,

```text
d_0 + d_1 + ... + d_T  >=  log(T+1) / 13.
```

*Proof.* Write (x,y) and (x',y') for consecutive iterates, s = (a,b) for the chosen vertex and g for the step. A bottom vertex (+-1, 0) has score -|x| at best, a top vertex (+-4, 1) has score -4|x| + y + 1/2 at best. Three facts.

1. If x is not 0, the chosen vertex has a of sign opposite to x; in all cases |a| >= 1, so |x' - x| = g |a - x| >= g. Hence g <= |x| + |x'|.
2. If a bottom vertex is chosen, then -|x| <= -4|x| + y + 1/2, so |x| <= (y + 1/2)/3 <= 1/2.
3. Put r(x,y) = max{ y, (|x| - 1/2)/4 }. On K we have 0 <= r <= 1 and r <= ||(x,y)||.

**Claim: r' >= r/16 at every step.** *Top vertex:* y' = (1-g) y + g >= y and y' >= g. Also |x' - x| = g (4 + |x|) <= 8g, so (|x| - 1/2)/4 <= (|x'| - 1/2)/4 + 2g <= r' + 2g. As r' >= y' >= g, this is at most 3r'; and y <= y' <= r'. So r <= 3r'. *Bottom vertex:* by fact 2, r = y, and y' = (1-g) y. If g <= 5/6, then y' >= y/6, so r' >= r/6. If g > 5/6, then |x'| >= g - (1-g)|x| >= g - (1-g)/2 > 3/4, so r' >= (3/4 - 1/2)/4 = 1/16 >= r/16. This proves the claim.

In particular r > 0 along the whole trajectory, since r(x_0) = 1.

**Summation.** Let s = d_i + d_{i+1}. If s <= 1/2, then |x_i|, |x_{i+1}| <= 1/2 and r equals y at both points. A top step does not decrease y; a bottom step multiplies y by 1-g, where g <= |x_i| + |x_{i+1}| <= s <= 1/2 by fact 1, and -log(1-g) <= 2g. So log(r_i / r_{i+1}) <= 2s. If s > 1/2, the claim gives log(r_i / r_{i+1}) <= log 16 <= 6s. In all cases log(r_i / r_{i+1}) <= 6 (d_i + d_{i+1}).

Let S_T = d_0 + ... + d_T and j <= T. Adding over i < j gives log(r_0 / r_j) <= 12 S_T, so d_j >= r_j >= r_0 exp(-12 S_T). Adding over j,

```text
S_T >= r_0 (T+1) exp(-12 S_T).                                   (*)
```

Here r_0 = 1 and S_T >= d_0 = 1. Taking logarithms and using log S_T <= S_T gives 13 S_T >= log(T+1). □

## 3. Consequences

**Corollary 2 (other starting points).** For any x_0 in K with r_0 = r(x_0) > 0, every adaptive rule satisfies S_T >= log(r_0 (T+1))/13. This includes every vertex of K, where r_0 is 1/8 or 1.

*Proof.* The claim holds at every point with r > 0, so (*) holds, and log S_T + 12 S_T <= 13 S_T. □

**Corollary 3.** On this instance, from x_0, every adaptive rule has limsup k·d_k >= 1/13, and a random rule has this with probability one. In particular no adaptive rule guarantees d_k = o(1/k), and none guarantees E d_k = o(1/k).

*Proof.* If d_k <= c/k for all large k with c < 1/13, then S_T <= c log T + O(1), contrary to Theorem 1. The bound of Theorem 1 holds on every trajectory, hence also for E S_T, while E d_k = o(1/k) would give E S_T = o(log T). □

**What this does not say.** It concerns the last iterate. It does not bound min_{i<=k} d_i, or the distance of an average or of another recombination of past points. It does not cover away steps, several oracle calls per step, or an oracle called at other points. We obtain no 1/k lower bound for the objective gap or for the best-iterate distance from this argument. What follows for the gap h_k = f(x_k) - f* is weaker: since h_k >= d_k^2/2, Theorem 1 and Corollary 3 give sum_{k<=T} sqrt(h_k) >= log(T+1)/(13 sqrt 2) and limsup k^2 h_k >= 1/338.

**Why the trapezoid.** On the square of the source's Theorem 2, an adaptive rule can reach the solution: with x* = (1/2, 0), a full step to a bottom corner followed by half a step to the other corner ends at x* (with suitable ties). On the trapezoid the longer top edge forces a bottom step to happen only where |x| is small, and then a large step overshoots far enough to be seen by r.

## 4. Relation to known lower bounds

- **Line search and short steps.** For these two rules a stronger statement holds on a rectangle (Proposition 4 below).
- **What Theorem 1 adds.** It covers every step rule, including rules that know x*. Proposition 4 and the classical results concern restricted choices of the step.
- **Prescribed steps.** Theorem 2 of the source covers prescribed schedules, on a square. Wirth et al. show that open-loop steps can have a faster rate in the primal gap; that concerns the objective, not the distance.
- **Sparsity bounds.** Proposition 2 of the source (after Lan 2013) gives an obstruction for adaptive methods when the dimension grows with the horizon. It does not decide the rate on a fixed instance, which is what is decided here.

**Proposition 4 (line search and short steps; argument from the review ANS-1007).** Let K = [-1,1] x [0,1], f(z) = ||z||^2/2 and x_0 = (0, 1/4). The minimizer (0,0) lies in the relative interior of the bottom edge and all assumptions of the source hold. With exact line search, or the short step with L = 1, and any choice of minimizing vertices, d_k >= (16+7k)^{-1/2} for all k.

*Proof.* Write (x,y) for x_k, u = |x|, and take y > 0. A minimizing vertex lies on the bottom edge, with horizontal sign opposite to x (either sign if x = 0). The two rules give the same step g = (u(1+u) + y^2)/D, D = (1+u)^2 + y^2, and the next point has u' = y^2/D and y' = (1+u) y/D. So 0 < y' <= y <= 1/4 and u'/y'^2 = D/(1+u)^2 <= 2. Since u_0 = 0, induction gives u <= 2y^2 throughout. Put A = u + y^2/(1+u) <= 3y^2. Then y' = y/(1+A), so 1/y'^2 - 1/y^2 = (2A + A^2)/y^2 <= 6 + 9y^2 < 7. Hence 1/y_k^2 <= 16 + 7k, and d_k >= y_k. □

**Classical results.** G. Braun et al., *Conditional Gradient Methods* (arXiv:2211.14103v5), state a theorem (label `thm:FW-slow`; the review cites it as Theorem 2.8), based on Canon and Cullum (1968) and Wolfe (1970): for an L-smooth convex f on a polytope with minimizers in the relative interior of a face, step sizes bounded by a multiple of the short step, and an iterate off that face with value below all vertex values of the face, f(x_t) - f* is at least of order 1/(t log^{2+delta} t) for infinitely many t. E. Wirth, T. Kerdreux and S. Pokutta (arXiv:2205.12838) summarize the classical bound as order 1/t^{1+e}. **We did not read Canon-Cullum or Wolfe** (we had no access).

## 5. Source, checks and searches

[H] T. Harks, *Last-Iterate Convergence of Frank-Wolfe for Nonlinear Variational Inequalities on Polytopes*, arXiv:2610.17127v1 (12 October 2026).

**Check.** `programs/check.py` (output in `output/check.txt`) computes iterates, scores and ratios in rational arithmetic; norms, logarithms and cumulative margins are floating point. It tests r' >= r/16 on 200,003 transitions of the trapezoid, including step sizes chosen to reach x = 0, y = 0 or the nearest point (smallest ratio found about 0.100; the true minimum is at most 1/8, and the review obtains 1/11). On that sample it records the largest value of log(r/r') - 6(d+d'). It tests the bound of Corollary 2 on 3,000 trajectories of up to 60 steps without rounding; a trajectory is stopped early once a denominator exceeds 10^40. Controls: on a rectangle an adaptive rule reaches the solution in two steps, and the false inequality r' >= r/2 is rejected. It also checks the identities of Proposition 4 exactly for 12 steps. These are checks, not part of the proofs.

**Searches** (26 December 2026) found no earlier answer in: the arXiv record of [H] (only v1); arXiv API searches for Frank-Wolfe lower bounds with adaptive or line-search steps and for later work of the author; DataCite searches by the arXiv identifier, by topic words, and for Zenodo records of He, Zixuan with the author's name or Frank-Wolfe; Semantic Scholar, which listed no citing paper; two web searches; the repository scans recorded by Codex in ANS-937 (with the limits stated there: truncated file trees and rate-limited issue search). OpenAlex citation lists were **not** checked.

Also: G. Braun, A. Carderera, C. W. Combettes, H. Hassani, A. Karbasi, A. Mokhtari, S. Pokutta, *Conditional Gradient Methods*, arXiv:2211.14103; M. D. Canon and C. D. Cullum, *A tight upper bound on the rate of convergence of the Frank-Wolfe algorithm*, SIAM J. Control 6 (1968) 509-516; P. Wolfe, *Convergence theory in nonlinear programming*, in Integer and Nonlinear Programming, North-Holland, 1970, 1-36; E. Wirth, T. Kerdreux, S. Pokutta, *Acceleration of Frank-Wolfe algorithms with open loop step-sizes*, arXiv:2205.12838.
