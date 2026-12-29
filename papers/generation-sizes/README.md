# AMR-2026-382

[Generation sizes do not determine fractional isomorphism](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-382, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-382. OpenAI Codex then checked the argument and corrected the examples and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proofs are analytic. Exact and numerical checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3161](../../reviews/ANS-3161-codex-review-AMR-2026-382.md)), the same kind of system as the author of the verified draft, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the projection construction and countable-type argument. The overlap reviewer checked the recursion and the separating event. No proof repair was required. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

The first converse in [§7.2, p. 43](https://arxiv.org/pdf/2408.02528v3#page=43) fails for bounded-degree akernels. A single countable-type representation suffices for the positive result.

## Reproduction

Run `./run_checks.sh` with Python 3.9 or later and `shasum`. It verifies `SHA256SUMS`, runs each program in turn and compares stdout with the files in `output/`. Use normal Python with assertions enabled. No external packages or heavy runs are needed.

- [counts.py](programs/counts.py) integrates monomials using rational arithmetic. It enumerates block choices by polynomial multiplication for 0 through 12 children. The difference for $`n`$ children and $`m`$ grandchildren is a common factor times the sum of the printed or tested coefficients at $`h`$ weighted by $`e^{-h\lambda}(h\lambda)^m/m!`$. The common factor is the cube mass times the row scale to power $`n`$ divided by $`n!`$, times the constant residual Poisson exponential after the density tilt. The tree check enumerates ordered child pairs and includes the factor $`1/2`$ and the product of the two degree multipliers. [Exact output](output/counts.txt).
- [integrate.py](programs/integrate.py) uses a 14-point Gauss–Legendre rule in each coordinate. It checks normalization and 18 joint generating function pairs per case to absolute tolerance $`3\times10^{-14}`$, and probability differences to relative tolerance $`10^{-8}`$. It reports signed differences, perturbed minus uniform. The two numerical controls require discrepancies above $`10^{-12}`$. [Numerical output](output/integrate.txt).

The controls change the fourth interval degree multiplier from four to five or change the minus sign in the density to plus. Both tests require the putative equality to fail. These finite checks supplement the proofs. They do not certify the floating-point errors or test all depths.

## Additional checks on the starting examples

The terminal and shifted cases use four equally weighted blocks, the cube and three intervals indexed by $`j=0,1,2`$. Put $`x=(a,b,c)`$ and $`S=a+b+c`$. For $`l=0,1`$ respectively take $`t=1/4,1/8`$. The cube row has offspring means $`t(l+x_j)`$ into interval $`j`$ and zero into the cube. Each interval row sends all children to interval zero with mean $`(j+l)\lambda`$. The two cube densities are uniform and $`1+\epsilon e^{tS}\Delta`$. The terminal case takes $`\lambda=1/8`$, the shifted case tests $`\lambda=1/12,2`$. Computations use $`\epsilon=1`$.

For $`|\epsilon|\le50`$, positivity follows from $`|u'|\le1/(6\sqrt3)`$ by taking the extrema, hence $`|\Delta|\le 29/3456`$ and $`50e^{3/4}(29/3456)<1`$. Normalization follows by applying the identity in §2 to $`e^{tS}`$. For a tail the interval generating functions are $`z^{j+l}`$ because their children all enter interval zero, with $`z=1`$ for the empty tail. Multiplication by the density difference cancels the coordinate-dependent Poisson zero factor, leaving a constant times $`\Delta\exp(stz^l(a+bz+cz^2))`$. The integral vanishes as in §2. The probability difference for exactly the five-vertex tree from §3, now requiring all grandchildren to be leaves, is

```math
\frac{\epsilon t^2 e^{-3tl}\lambda^2 e^{-2(1+2l)\lambda}}{4\cdot30^3}.
```

Indeed each successful child in interval $`j`$ has probability $`(j+l)\lambda e^{-(j+2l)\lambda}`$ of producing one leaf and no other child. The square of the middle probability minus the product of the extremes gives the factor following $`e^{-3tl}`$ in the numerator. Omitting leaf termination multiplies the gap by $`e^{2l\lambda}`$. Zero perturbation gives identical models and negative perturbation reverses the sign. The shifted unit-bounded example dies out almost surely. For $`\lambda>1`$ interval zero alone gives positive survival probability.

## Source and search limits

The definitions, theorem and question were compared with [arXiv:2408.02528v3](https://arxiv.org/abs/2408.02528v3), especially §§1.1, 2.2 and 7.2. The paper uses the joint process and allows asymmetry. The separate question on a different offspring rule is outside this report. Only the relevant portions of the paper and the projection reference were read. The submitted program directory was unavailable. The quoted question agrees in substance with the source. The report uses the paper’s definition through iterated degrees and its distinction between the two tree models. The supplied simulation, auxiliary finite matrix experiments and proposed symmetry obstruction were not relied upon or reproduced.

On 2026-12-29 JST, searches used the title, arXiv number, “fractional isomorphism”, “akernel”, “generation sizes”, “population” and “graphon branching” in combinations on the web and in arXiv results. The [OpenAlex citation list](https://api.openalex.org/works?filter=cites:W4403370484) returned three titles. I checked titles, not the full texts of all citing papers. I also checked the following public indexes for overlap.

- [TrureTuring](https://github.com/the-omega-institute/trureturing) via the available GitHub tree paths on main and dev and a local snapshot of Library and Blueprint. The recursive dev response was truncated. A separate D5 tree was complete. Additional subtree requests stopped at a name-resolution error.
- [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab) via main tree paths, README and status entries.
- [Luminary Oddities](https://research.luminaryoddities.org/papers) via the 830-title list and searches for “graphon” and “2408.02528”.
- [Left to Solve](https://github.com/lefttosolve2/open-math-agents/pulls) via pull request searches for “2408.02528” and “graphon branching”, and an OEIS web search for “graphon branching”.

No matching solution was located in those checks. The restricted projection result cited in the paper supplies a mixing idea. One still has to arrange the child laws so that the same restriction persists under Poisson recursion and to exhibit a separating tree event. The search did not exhaust source files, archive histories, nonindexed work or subscription databases.
