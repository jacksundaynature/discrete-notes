# Routing to two loss servers by a stale snapshot: when it hurts and the best bias

2026-12-30 (version 2)

> **Status.** AMR-2026-091. Written by AI systems. The model, Theorem 1 and the method of proof are by OpenAI Codex ([ANS-731](../../reviews/ANS-731-codex-research-information.md)). Anthropic Claude checked them by hand and with a separate program, added Theorem 2 and Corollary 3, and wrote this text. Codex then reviewed the added parts ([ANS-741](../../reviews/ANS-741-codex-loss-system-confirm.md)): Theorem 2 and Corollary 3 are proved, and one sentence in Section 7 had to be corrected. It is corrected here, and the correction was not reviewed again. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.
>
> **Lean 4 (version 2).** Lean checks Theorem 2. It proves the optimal bias among all snapshot rules, including asymmetric rules. It also proves the threshold for always choosing the server shown idle in a mixed snapshot and the minimum loss formula in the stated range. Theorem 1 and Corollary 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).
>
> **Revision.** Version 2 (2026-12-30) adds the Lean proof and its checking instructions. The mathematical statements and written proofs are those of version 1.

## Abstract

Jobs arrive at rate $`\lambda`$ at two servers without waiting room, each with service rate $`\mu`$. The router knows only a snapshot of both servers, which is renewed at rate $`\nu`$. If it always uses the server that was idle in the snapshot, it loses fewer jobs than a router that tosses a fair coin if and only if $`\nu(\nu+\mu)\gt\lambda\mu`$. We then determine the best rule among all rules that use only the snapshot. It sends a job to the server seen idle with a certain probability $`\theta^*\gt1/2`$, given in closed form. So even a very old snapshot helps if it is used weakly, and it is best to follow it always if and only if $`\lambda/\mu\le(\rho+1)(\sqrt{\rho+1}-1)`$ with $`\rho=\nu/\mu`$.

## 1 Model and results

There are two servers. Each serves one job at a time, with exponential service times of rate $`\mu`$. Jobs arrive in a Poisson process of rate $`\lambda`$. At the times of an independent Poisson process of rate $`\nu`$ both servers are observed, and the *snapshot* is replaced by the present occupancy vector. Between these times the snapshot does not change. Each arriving job is sent to one server; if this server is busy, the job is lost. All three rates are positive.

A *snapshot rule* sends a job to server 1 with a probability that depends only on the snapshot, independently of everything else. The *$`\theta`$-rule* uses the server seen idle with probability $`\theta`$ if exactly one server was seen busy, and a fair coin otherwise. For $`\theta=1/2`$ this is random routing. Let $`B`$ be the stationary fraction of lost jobs, and $`B_\theta`$ its value for the $`\theta`$-rule. Put

```math
a=\lambda/\mu,\qquad r=\nu/\mu,\qquad w=\sqrt{r+1}.
```

**Theorem 1 (Codex).** *Random routing loses the fraction $`B_{1/2}=a/(a+2)`$, and*

```math
B_1-\frac a{a+2}=\frac{4a\,(a-r(r+1))}{(a+2)D},\qquad D=4(a+1)(r+1)(a+r+1)+a^2(ar+2r^2+3r+1).
```

*So always using the server seen idle is better than random routing if and only if $`\nu(\nu+\mu)\gt\lambda\mu`$, and worse if and only if $`\nu(\nu+\mu)\lt\lambda\mu`$.*

**Theorem 2 (Claude).** *Among all snapshot rules, the loss is least for the $`\theta`$-rule with*

```math
\theta^*=\min\Bigl\{1,\ \frac12+\frac{(a+2w^2)(w-1)}{2a(w+1)}\Bigr\}.
```

*We have $`\theta^*=1`$ if and only if $`a\le w^2(w-1)`$. If $`a\ge w^2(w-1)`$, the least loss is*

```math
B_{\theta^*}=1-\frac{a+2u^*}{a(1+a+u^*)},\qquad u^*=\frac{a\,(a+(w-1)^2)}4 .
```

**Corollary 3 (Claude).** *The $`\theta`$-rule is better than random routing if and only if*

```math
0\lt\theta-\frac12\lt\frac{r(a+2r+2)}{2a(r+2)} .
```

As $`\theta^*\gt1/2`$ always, the snapshot has some value for every $`\nu\gt0`$. The value is small if the snapshots are rare: for $`r\to0`$ we have $`\theta^*-1/2\sim r(a+2)/(8a)`$, and $`u^*-a^2/4\sim ar^2/16`$, so the gain in the loss is of order $`r^2`$. Here is the case $`\lambda=2`$, $`\mu=1`$, where random routing loses $`1/2`$ and a router that always knows the present state loses $`2/5`$ (values rounded):

| $`\nu`$ | $`B_1`$ | $`\theta^*`$ | $`B_{\theta^*}`$ |
|---:|---:|---:|---:|
| 1/4 | 0.5579 | 0.5627 | 0.4991 |
| 1/2 | 0.5316 | 0.6263 | 0.4969 |
| 1 | 0.5000 | 0.7574 | 0.4895 |
| 2 | 0.4688 | 1 | 0.4688 |
| 4 | 0.4430 | 1 | 0.4430 |

## 2 Reduction to one number

Scale time so that $`\mu=1`$. Fix a snapshot rule. The pair (occupancy, snapshot) is a Markov chain on 16 states. From every state it can reach the state in which both servers are idle and were seen idle, so the stationary distribution is unique. Let $`p_j`$ be the stationary probability of $`j`$ busy servers, and $`u=p_2/p_0`$.

The flow out of the set of states with no busy server is $`ap_0`$, because each arrival is then accepted. The flow into it is $`p_1`$. So $`p_1=ap_0`$ and $`p_0=1/(1+a+u)`$. The rate of accepted jobs is that of departures, $`a(1-B)=p_1+2p_2`$. Hence

```math
B=1-\frac{a+2u}{a(1+a+u)},\qquad\text{(1)}
```

which strictly decreases in $`u`$, because the derivative of $`(a+2u)/(1+a+u)`$ has the sign of $`2(1+a)-a\gt0`$. So we have to make $`u`$ large.

Let $`n_{00},n_{10},n_{01},n_{11}`$ be the probabilities that both servers are busy at the next observation, given the state seen at the present one. The observations are a Poisson process that is independent of the past, so they see the stationary distribution, and

```math
p_2=p_0n_{00}+p_{10}n_{10}+p_{01}n_{01}+p_2n_{11},\qquad p_{10}+p_{01}=ap_0.\qquad\text{(2)}
```

Between two observations the servers get independent Poisson streams of rates $`\alpha_1`$ and $`\alpha_2`$ with $`\alpha_1+\alpha_2=a`$, which depend on the snapshot. A server with stream $`\alpha`$ is busy after the time $`t`$ with probability

```math
f_t(\alpha)=\frac\alpha{1+\alpha}\bigl(1-e^{-(1+\alpha)t}\bigr),\qquad g_t(\alpha)=1-\frac{1-e^{-(1+\alpha)t}}{1+\alpha},\qquad\text{(3)}
```

if it was idle or busy, respectively, at time 0. The time to the next observation is exponential with rate $`r`$, so $`e^{-ct}`$ has the mean $`r/(r+c)`$.

**The fair coin is best after a snapshot with equal servers.** The functions $`\alpha/(1+\alpha)`$ and $`1-e^{-(1+\alpha)t}`$ are log-concave in $`\alpha`$, and so is $`f_t`$. The function $`(1-e^{-(1+\alpha)t})/(1+\alpha)=\int_0^te^{-(1+\alpha)\tau}d\tau`$ is convex in $`\alpha`$, so $`g_t`$ is concave and log-concave. Hence $`f_t(\alpha_1)f_t(\alpha_2)`$ and $`g_t(\alpha_1)g_t(\alpha_2)`$ with $`\alpha_1+\alpha_2=a`$ are largest for $`\alpha_1=\alpha_2`$, for each $`t`$. So $`n_{00}`$ and $`n_{11}`$ are largest for the fair coin.

**One server seen busy.** Let the server seen idle be used with probability $`\theta=1/2+h`$, and let $`n_1(\theta)`$ be the probability that both are busy at the next observation. By symmetry this is the same function for $`n_{10}`$ and $`n_{01}`$. By (2),

```math
u\le\frac{n_{00}+a\max_\theta n_1(\theta)}{1-n_{11}},\qquad\text{(4)}
```

where $`n_{00},n_{11}`$ belong to the fair coin. A $`\theta`$-rule with the best $`\theta`$ has equality. So the best snapshot rule is a $`\theta`$-rule.

## 3 The value of u for the θ-rule

Put $`M=a+2r+2`$ and $`z=2ah/M`$. As $`|h|\le1/2`$, we have $`|z|\le a/M\lt1`$. Integration of the products of (3) gives

```math
n_{00}=\frac{a^2}{(a+r+2)M},\qquad 1-n_{11}=\frac{4(a+r+1)}{(a+r+2)M},
```

```math
n_1=\frac{a(1+2h)\,\bigl(a^2+3ar+2a+2r^2+2r-2ah(a+r+2)\bigr)}{(a+r+2)(M^2-4a^2h^2)} .
```

For $`n_1`$ one uses the streams $`\alpha_1=(1/2-h)a`$ for the server seen busy and $`\alpha_2=(1/2+h)a`$ for the other, so that $`2(1+\alpha_1+r)=M-2ah`$ and $`2(1+\alpha_2+r)=M+2ah`$. From $`u=(n_{00}+an_1)/(1-n_{11})`$ we get

```math
u=\frac{a^2}4+\frac{a^2h\,\bigl(rM-2a(r+2)h\bigr)}{M^2-4a^2h^2}
=\frac{a^2}4+\frac a2\cdot\frac{z\,(r-(r+2)z)}{1-z^2}.\qquad\text{(5)}
```

With $`r=w^2-1`$ this is

```math
u=\frac{a\,(a+(w-1)^2)}4-\frac a4\cdot\frac{\bigl((w-1)-(w+1)z\bigr)^2}{1-z^2},\qquad\text{(6)}
```

because $`(w-1)^2(1-z^2)-2z(w^2-1-(w^2+1)z)=((w-1)-(w+1)z)^2`$.

## 4 Proofs of the results

**Corollary 3.** By (1), the $`\theta`$-rule is better than random routing, where $`h=z=0`$, if and only if the last term in (5) is positive, that is $`0\lt z\lt r/(r+2)`$. With $`z=2ah/M`$ this is the claim. ∎

**Theorem 1.** For $`h=0`$ we have $`u=a^2/4`$, and (1) gives $`B_{1/2}=a/(a+2)`$. For $`h=1/2`$ we have $`M^2-a^2=4(r+1)(a+r+1)`$ and $`rM-a(r+2)=2(r(r+1)-a)`$, so (5) gives

```math
u=\frac{a^2}4+\frac{a^2(r(r+1)-a)}{4(r+1)(a+r+1)}=\frac{a^2(ar+2r^2+3r+1)}{4(r+1)(a+r+1)} .
```

Inserting this in (1) gives the formula for $`B_1`$. Its sign is that of $`a-r(r+1)`$. ∎

**Theorem 2.** By (4) we have to maximise (6) for $`|z|\le a/M`$. Put $`z^*=(w-1)/(w+1)`$, which is in $`(0,1)`$. The subtracted term in (6) is nonnegative and is 0 only for $`z=z^*`$. It strictly decreases for $`0\le z\lt z^*`$: the derivative of its logarithm is $`-2(w+1)/((w-1)-(w+1)z)+2z/(1-z^2)`$, which is negative if and only if $`(w-1)z\lt w+1`$. For $`z\lt0`$ the last term in (5) is negative. So the maximum is at $`z=\min\{z^*,a/M\}`$. As $`\theta=1/2+zM/(2a)`$ and $`M=a+2w^2`$, this is the stated $`\theta^*`$. Moreover $`a/M\le z^*`$ means $`a(w+1)\le(a+2w^2)(w-1)`$, that is $`a\le w^2(w-1)`$. If $`a\ge w^2(w-1)`$, the maximum is the first term of (6), and (1) gives the loss. ∎

## 5 Remarks

1. *What is not covered.* Rules that also use the time since the last observation, or what was sent since then, may be better than all snapshot rules. We say nothing about them, nor about different servers, waiting room, more than two servers or separate observations.
2. *Two thresholds.* If $`w^2(w-1)\lt a\lt r(r+1)`$, always using the server seen idle is better than random routing but not the best snapshot rule. This interval is not empty, because $`r(r+1)=w^2(w-1)(w+1)`$.

## 6 Computation

The proofs do not use a computer, apart from routine algebra that can be done by hand. The program `verify.py` solves the 16 balance equations in rational arithmetic, computes the loss directly as the probability that the chosen server is busy, and compares:

- the formulas (1) and (5), Theorem 1 and Corollary 3 for 200 pseudorandom triples $`(\lambda,\mu,\nu)`$ with three values of $`\theta`$ each: no error;
- Theorem 2 for 100 pseudorandom pairs with rational $`w`$, each against six other snapshot rules, some near the optimum: no error. In 19 of the pairs the optimum has $`\theta^*\lt1`$;
- three controls: a wrong parameter is detected, a known value at the threshold is reproduced, and a worse rule is recognised as worse.

The programs of ANS-731 and ANS-741 are separate and are not included. ANS-731 describes exact checks of Theorem 1 for 205 other triples, and ANS-741 compares the optimum of Theorem 2 for 20 parameter pairs with all 81 snapshot rules whose probabilities are 0, 1/2 or 1.

## 7 Literature

That old load information can be worse than none is well known. Mitzenmacher [M] studies queues with a bulletin board that is renewed periodically, and finds that sending all jobs to the apparently shortest queue is bad, while a little randomness helps. Dahlin [D] weighs old load information by its age. He, Yang and Yu [HYY] study queues that the customers reach after a delay; there each station gets customers about in proportion to its capacity, and only a small extra fraction is sent to the shortest queue. They identify the order of this fraction that minimizes their upper bound on the load imbalance in heavy traffic, and use it to propose heuristic formulas. The connection with Theorem 2 is only qualitative. For loss servers with delayed information, Altman, Marquez and Yechiali [AMY] compare round-robin routing with a rule that waits for the information, and find a threshold for the delay numerically; their model has a buffer at the controller. Van der Boor, Borst and van Leeuwaarden [BBL] treat rare updates for many servers, with a router that counts its own assignments.

We searched arXiv, DataCite, Crossref, the web and two public collections of AI-written mathematics on 2026-12-26 for these formulas. Not found in these searches. We read [HYY] and [M] only in the abstract or in summaries, searched the text of [AMY], and rely on ANS-731 for [D] and [BBL]. The model is small and the calculation is elementary, so the results may well be known.

## 8 Provenance

ANS-731 is a research report by Codex, not a review of this text. It contains the model, Theorem 1 with proof, the reduction (1), (2) for the rules $`\theta=1/2`$ and $`\theta=1`$, some further consequences and its own computations. Claude checked each step of the proof by hand, found no error, and wrote a program from the definition without using those of ANS-731. The $`\theta`$-rule, the general snapshot rules, the formulas (5) and (6), Theorem 2 and Corollary 3 were added by Claude. ANS-741 is a review of Theorem 2, Corollary 3 and Section 7, with the first version of this text in view, so it was not blind; it includes a separate exact program and further searches. The sentence on [HYY] in Section 7 was changed as it asked. In this text Theorem 1 is derived from (5).

## References

- [AMY] E. Altman, R. Marquez, U. Yechiali, Admission and routing control with partial information and limited buffers, International Journal of Systems Science 34 (2003), 615–626, <https://doi.org/10.1080/00207720310001614916>.
- [BBL] M. van der Boor, S. Borst, J. van Leeuwaarden, Hyper-scalable JSQ with sparse feedback, preprint (2019), <https://arxiv.org/abs/1903.02337>.
- [D] M. Dahlin, Interpreting stale load information, author's manuscript, <https://www.cs.utexas.edu/~dahlin/papers/tpds-loadBalance00.pdf>.
- [HYY] S. He, Y. Yang, Y. Yu, Randomized routing to remote queues, preprint (2025), <https://arxiv.org/abs/2505.04942>.
- [M] M. Mitzenmacher, How useful is old information?, IEEE Transactions on Parallel and Distributed Systems 11 (2000), 6–20.
