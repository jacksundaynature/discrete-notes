# LPT on two machines with one loading and unloading server: the worst-case ratio is 3/2 for server times s ≥ 2

2027-01-02 (version 1)

> **Status.** AMR-2027-020, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-021](../../reviews/CLA-021-claude-review-AMR-2027-020.md), a summary; Section 8); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Hasani and Werner [HW] proved $`(11s+2)/(8s+1)\le\rho(s)\le(13s-2)/(8s)`$ for the worst-case ratio $`\rho(s)`$ of LPT when loading and unloading take $`s\ge2`$ time units each, and left the exact value open. We show $`\rho(s)=3/2`$ for every $`s\ge2`$. For $`s=2`$ their upper bound is already $`3/2`$, so there only the lower bound is new. The two lower bounds on the optimum in Lemma 1 and the description of the LPT schedule by blocks in Section 4 are theirs; the instances of Theorem 2, the improved lower bound in Lemma 2 and the way the bounds are combined are ours as far as we know. We found no earlier answer. Section 7 says what was searched and what could not be read.
>
> **What rests on what.** Theorems 1 and 2 are proved in the text by hand, and the text does not use unproved statements of [HW]. The computations in Section 6 are checks, except that the remarks on the additive gap after Corollary 3 rest on computed instances. Nothing here was formalized in a proof assistant.

## Abstract

Two identical machines share one server. Each job is loaded for $`s`$ time units, processed, and unloaded for $`s`$ time units without a break, and the server is needed for loading and for unloading. Hasani and Werner showed that the worst-case ratio of the makespan of the longest-processing-time rule (LPT) to the optimum lies between $`(11s+2)/(8s+1)`$ and $`(13s-2)/(8s)`$ for integer $`s\ge2`$ and integer processing times, and asked for the exact value. We prove that it is $`3/2`$ for every $`s\ge2`$, and that no instance attains it. In particular, short jobs do increase the asymptotic ratio, from $`11/8`$ to $`3/2`$. The proof also covers real processing times.

## 1. Results

**The problem.** Let $`s>0`$. There are $`n`$ jobs with processing times $`p_1,\dots,p_n\ge0`$. Job $`j`$ occupies one of two identical machines for $`e_j=p_j+2s`$ consecutive time units: loading for $`s`$, processing for $`p_j`$, unloading for $`s`$. Loading and unloading are *server operations*. The single server performs at most one of them at a time. The aim is a small makespan. All intervals are half-open, so one operation may begin when another one ends. We write $`C^*`$ for the smallest makespan. (It exists: there are finitely many assignments and orders of the server operations, and for each of them an earliest schedule.) In [HW] $`s`$ and all $`p_j`$ are positive integers; our proofs do not need this.

**LPT** ([HW, Section 1]). Sort the jobs so that $`p_1\ge p_2\ge\dots\ge p_n`$. Take them in this order. Assign each job to the machine with the smaller current completion time (ties are broken by a fixed rule), after the jobs that are already on this machine, and start it at the earliest time, not before the completion time of the machine, at which both its loading and its unloading are possible for the server. Jobs are never put into earlier gaps. Let $`C`$ be the resulting makespan.

For an integer $`s\ge1`$ let $`\rho(s)`$ be the supremum of $`C/C^*`$ over all instances with positive integers $`p_j`$. It is known that $`\rho(1)=4/3`$ ([J], quoted after [HW]), and [HW] proves, for $`s\ge2`$,
```math
\frac{11s+2}{8s+1}\ \le\ \rho(s)\ \le\ \frac{13s-2}{8s}.\qquad(1)
```
A job is *short* if $`p_j<s`$ and *long* if $`p_j\ge s`$. For instances without short jobs the exact ratio is $`(11s-3)/(8s-2)`$ [HW, Theorem 4].

**Theorem 1.** For all real $`s>0`$ and all real $`p_j\ge0`$ we have $`C<\frac32C^*`$.

**Theorem 2.** Let $`s\ge2`$ and $`r\ge1`$ be integers. For the instance with two jobs with $`p=r(2s+1)+s`$ and $`2r`$ jobs with $`p=1`$ we have
```math
C=3r(2s+1)+4s,\qquad C^*=2r(2s+1)+4s .
```

**Corollary 3.** $`\rho(s)=\frac32`$ for every integer $`s\ge2`$, and the supremum is not attained. For integer data $`C\le\frac12(3C^*-1)`$.

*Proof.* Let $`r\to\infty`$ in Theorem 2, and use Theorem 1. Let the data be integers. Then $`C`$ is an integer, since LPT only adds lengths and waits for ends of server operations. Also $`C^*`$ is an integer: if the assignment to the machines and the order of the server operations are fixed, the conditions on the starting times have the form $`S_i\ge0`$ and $`S_i\ge S_j+c_{ij}`$ with integers $`c_{ij}`$, so the earliest solution is integral. Hence $`3C^*-2C>0`$ means $`3C^*-2C\ge1`$. ∎

So for positive integer data $`\rho(s)`$ takes only the values $`4/3`$ (for $`s=1`$) and $`3/2`$. The answer to the question in [HW, Section 6] whether short jobs increase the limit of the ratio for $`s\to\infty`$ is yes: the limit is $`3/2`$, while it is $`11/8`$ for long jobs only. For real data the ratio $`3/2`$ is the supremum for every fixed $`s`$, since short jobs then always exist (scale the instances of Theorem 2).

The bound $`C\le\frac12(3C^*-1)`$ is attained for some $`s`$. Table 1 lists instances found by a computer search, with optimal makespans that were computed exactly (Section 6). We do not know whether it is attained for $`s=2`$, where the smallest value of $`3C^*-2C`$ that we found is 2.

**Table 1.** Instances with a small value of $`3C^*-2C`$.

| $`s`$ | processing times | $`C`$ | $`C^*`$ | $`C/C^*`$ | $`3C^*-2C`$ |
|---|---|---|---|---|---|
| 2 | 12, 9, 7, 4, 4, 1, 1, 1, 1 | 59 | 40 | 1.4750 | 2 |
| 2 | 17, 14, 7, 4, 4, 1, 1, 1, 1, 1, 1 | 74 | 50 | 1.4800 | 2 |
| 3 | 25, 20, 7, 2, 2, 2, 1, 1 | 85 | 57 | 1.4912 | 1 |
| 4 | 32, 25, 9, 3, 2, 1, 1, 1 | 109 | 73 | 1.4932 | 1 |
| 6 | 45, 34, 13, 2, 1, 1, 1, 1 | 154 | 103 | 1.4951 | 1 |
| 8 | 72, 57, 20, 7, 7, 6, 5, 4 | 241 | 161 | 1.4969 | 1 |
| 12 | 91, 68, 34, 11, 11, 6, 1 | 310 | 207 | 1.4976 | 1 |
| 20 | 129, 90, 54, 19, 13, 13 | 448 | 299 | 1.4983 | 1 |

## 2. Lower bounds on the optimum

Let $`E=\sum_je_j`$ and let $`P`$ be the sum of $`p_j`$ over the short jobs. Put
```math
A=\tfrac12(E+2s),\qquad B=2sn+P .
```

**Lemma 1** ([HW, Lemmas 1 and 2]). For $`n\ge1`$ we have $`C^*\ge A`$ and $`C^*\ge B`$.

*Proof.* Consider a schedule in the time interval $`[0,T]`$. During the first server operation (a loading) no job has started on the other machine, so the other machine is idle. During the last server operation (an unloading) the other machine is idle too, since a job on it would still have to be unloaded. These two operations are different and disjoint, so the total idle time of the machines is at least $`2s`$, that is, $`2T\ge E+2s`$.

Let $`x`$ be a short job. A server operation of another job has length $`s>p_x`$ and is disjoint from the two operations of $`x`$. So it does not meet the processing interval of $`x`$, which lies between these two operations. Now let $`y`$ be another short job, and suppose that the processing intervals of $`x`$ and $`y`$ have a common interior point. By symmetry let the processing of $`x`$ end first or at the same time. Then the unloading of $`x`$ begins in the processing interval of $`y`$ or at its end, and in the second case the unloadings of $`x`$ and $`y`$ coincide. Both are impossible. So the server operations and the processing intervals of the short jobs are pairwise disjoint up to end points, and $`T\ge 2sn+P`$. ∎

We need a little more in one special case.

**Lemma 2.** Let $`n\ge3`$, and suppose that some job $`\ell`$ has $`p_\ell=2s+\delta`$ with $`0<\delta<s`$. Then $`\frac32C^*\ge A+\frac12B+\frac12\delta`$.

*Proof.* Take a schedule in $`[0,T]`$ and put $`X=2T-E-2s`$ and $`Y=T-2sn-P`$. Then $`\frac32T=A+\frac12B+\frac12(X+Y)`$, so we have to show $`X+Y\ge\delta`$. Here $`X\ge0`$ is the total idle time of the machines minus $`2s`$, and $`Y\ge0`$ is the total length of the times when the server is idle and no short job is processed (proof of Lemma 1).

Let $`\ell`$ be on machine 1, loaded during $`[a-s,a)`$, processed during $`I=[a,b)`$ with $`b=a+2s+\delta`$, and unloaded during $`[b,b+s)`$. Let $`u`$ be the total length of the times in $`I`$ at which machine 2 is idle or processes a long job. At these times the server is idle and no short job is processed, so $`Y\ge u`$. If $`u\ge\delta`$, we are done. Let $`u<\delta`$. Then machine 2 is loading, unloading or processing a short job for more than $`2s`$ time units in $`I`$.

The server operations that meet $`I`$ belong to machine 2, and they lie in $`I`$, since they are disjoint from the two operations of $`\ell`$, which have the same length $`s`$ and adjoin $`I`$. There are at most two of them, since $`|I|<3s`$. So some short job $`x`$ is processed during a part of $`I`$ of positive length. By the proof of Lemma 1 the two operations of $`\ell`$ do not meet the processing interval of $`x`$. So this interval lies in $`I`$, and the loading and the unloading of $`x`$, which adjoin it, are disjoint from the operations of $`\ell`$ and hence lie in $`I`$ as well. So they are the only server operations of machine 2 that meet $`[a-s,b+s)`$. Hence machine 2 is idle from $`a-s`$ to the start of $`x`$: a job that occupied it during a part of this time would have to be unloaded before $`x`$ starts and so before $`a-s`$. In the same way machine 2 is idle from the end of $`x`$ to $`b+s`$. In particular, machine 2 is idle during the loading and during the unloading of $`\ell`$.

Since $`n\ge3`$, there is a job $`y`$ other than $`\ell`$ and $`x`$. During $`[a-s,b+s)`$ machine 1 is occupied by $`\ell`$, and machine 2 contains no part of a job other than $`x`$. So $`y`$ is entirely before $`a-s`$ or entirely after $`b+s`$. In the first case the loading of $`\ell`$ is neither the first nor the last server operation. So the idle time of machine 2 during the loading of $`\ell`$ comes in addition to the $`2s`$ in the proof of Lemma 1, and $`X\ge s>\delta`$. In the second case the same holds with the unloading of $`\ell`$. ∎

## 3. Proof of Theorem 2

Let $`a=r(2s+1)+s`$ and $`D=2r(2s+1)+4s=2a+2s`$. The jobs with $`p=1`$ are short, since $`s\ge2`$. So $`B=2s(2r+2)+2r=D`$ and $`C^*\ge D`$ by Lemma 1. The following schedule has makespan $`D`$.

* Machine 1: a long job during $`[0,a+2s)`$, then $`r`$ short jobs without gaps during $`[a+2s,2a+s)`$.
* Machine 2: $`r`$ short jobs without gaps during $`[s,a)`$, then a long job during $`[a,2a+2s)`$.

The short jobs have length $`2s+1`$, and $`r(2s+1)=a-s`$, so they fit exactly. The first long job uses the server during $`[0,s)`$ and $`[a+s,a+2s)`$, the second one during $`[a,a+s)`$ and $`[2a+s,2a+2s)`$. These four intervals are disjoint from each other and from the intervals of the short jobs. So $`C^*=D`$.

LPT starts the first long job at $`0`$, and it ends at $`a+2s`$. The second long job goes to the other machine. If it starts at $`t<s`$, its loading meets the loading of the first job. If it starts at $`t=s`$, its loading $`[s,2s)`$ is disjoint from the unloading $`[a+s,a+2s)`$ of the first job, since $`a\ge s`$, and its unloading is $`[a+2s,a+3s)`$. So it starts at $`s`$ and ends at $`a+3s`$. The first short job goes to the machine that is free at $`a+2s`$. The server is busy until $`a+3s`$, so this short job starts at $`a+3s`$. During its processing of length $`1<s`$ no server operation fits, so the next short job, which goes to the other machine, starts when the first one ends, and so on. Hence $`C=a+3s+2r(2s+1)=3r(2s+1)+4s`$. ∎

The reason for the loss is easy to see. LPT puts the two long jobs side by side and is then left with the short jobs, which cannot overlap each other. In the optimal schedule the short jobs are served while a long job is being processed.

## 4. The LPT schedule

This section describes the LPT schedule by blocks. This description is due to [HW, Sections 5.1 and 5.4] (for integer data); we give full proofs because we use it in a slightly different form.

Consider the moment when LPT places a job, of length $`e`$. Let $`c_1\le c_2`$ be the completion times of the two machines. The job goes to the machine that is free at $`c_1`$. At time $`c_2`$ all server operations placed so far are over, so the job starts at some $`S`$ with $`c_1\le S\le c_2`$. If $`S=c_2`$, we say that the job *starts a new block*; also the first of all jobs does so, at time 0. A *block* consists of a job that starts a new block and the following jobs up to the next such job. When a new block begins, all earlier jobs are finished, so a block does not depend on the earlier ones except for the shift in time. Within a block we measure time from its start, and we write $`\Delta=c_2-c_1`$.

**Lemma 3.** Let the jobs of a block placed so far be one or more, with total length $`L`$ and first job of length $`f`$. Let $`e`$ be the length of the next job. Always $`2s\le e\le f`$.

(a) *One job so far.* If $`e\le f-2s`$, the next job runs during $`[s,s+e)`$, and the state after it is clean (see (b)) with $`c_2=f`$. If $`e>f-2s`$ and the next job is long, it ends at $`f+s`$, and the state after it is bridged. If $`e>f-2s`$ and it is short, it starts a new block.

(b) *At least two jobs so far.* Then the state is of one of two kinds.

* *Clean*: $`\Delta\ge s`$ and $`2c_2=L+s+\Delta`$, and the only server operation that ends after $`c_1`$ is the unloading during $`[c_2-s,c_2)`$.
* *Bridged*: the last two unloadings are $`[c_2-2s,c_2-s)`$ and $`[c_2-s,c_2)`$, $`c_1=c_2-s`$, and $`L+2s\le 2c_2<L+4s`$.

(c) In a bridged state the next job starts a new block.

(d) In a clean state the next job

1. starts a new block if $`\Delta<2s`$;
2. starts at $`c_1`$ and leads to a clean state with the same $`c_2`$ and with $`\Delta-e`$ instead of $`\Delta`$, if $`\Delta\ge2s`$ and $`e\le\Delta-s`$ (it is *nested*);
3. ends at $`c_2+s`$ and leads to a bridged state, if $`\Delta\ge2s`$, $`\Delta-s<e<\Delta+s`$ and it is long;
4. starts a new block, if $`\Delta\ge2s`$, $`\Delta-s<e<\Delta+s`$ and it is short;
5. starts at $`c_1`$ and leads to a clean state with $`c_1+e`$ instead of $`c_2`$ and with $`e-\Delta`$ instead of $`\Delta`$, if $`\Delta\ge2s`$ and $`e\ge\Delta+s`$ (it is *overtaking*). This is impossible for a short job.

*Proof.* (a) Here $`c_1=0`$, $`c_2=f`$, and the server operations so far are $`[0,s)`$ and $`[f-s,f)`$. The next job cannot start before $`s`$. If $`e\le f-2s`$, it can start at $`s`$, since it then ends at $`s+e\le f-s`$. Let $`e>f-2s`$. If it starts at $`S\ge s`$, then it ends after $`f-s`$, so its unloading comes after that of the first job, and $`S+e\ge f+s`$. If $`e\ge3s`$, then $`S=f+s-e`$ is possible: it is at least $`s`$, and the loading ends at $`f+2s-e\le f-s`$. If $`e<3s`$, then $`S\ge f+s-e>f-2s`$, so the loading would end after $`f-s`$; hence it cannot come before the unloading of the first job either, and $`S=f`$.

The state after the second job is clean in the first case: $`c_2=f`$, $`c_1=s+e`$, $`\Delta=f-s-e\ge s`$, $`L=f+e`$ and $`2f=L+(f-e)=L+s+\Delta`$. In the second case it is bridged: the unloadings are $`[f-s,f)`$ and $`[f,f+s)`$, so $`c_1=f`$, $`c_2=f+s`$, and $`2c_2=L+2s+(f-e)`$ with $`0\le f-e<2s`$.

(c) The next job cannot be loaded before $`c_2`$, since the server is busy during $`[c_1,c_2)`$.

(d) The loading can come before the unloading $`[c_2-s,c_2)`$ only if $`c_1+s\le c_2-s`$. This gives 1. Let $`\Delta\ge2s`$. If the job starts at $`c_1`$, its loading is possible, and its unloading ends at $`c_1+e`$. It is possible if $`c_1+e\le c_2-s`$ or $`c_1+e\ge c_2+s`$, and these are cases 2 and 5; in case 5 we have $`e\ge3s`$. In case 2 the new free time is $`c_1+e`$, and $`2c_2=(L+e)+s+(\Delta-e)`$, $`\Delta-e\ge s`$. In case 5 the completion times are $`c_2`$ and $`c_1+e`$; the loading of the new job ends at $`c_1+s\le c_2-s`$, so its unloading is the only server operation that ends after $`c_2`$; $`2(c_1+e)=2c_2-2\Delta+2e=(L+e)+s+(e-\Delta)`$, and $`e-\Delta\ge s`$. In the remaining cases the job must end at $`c_2+s`$ or later, or start at $`c_2`$. If $`e\ge3s`$, it can start at $`c_2+s-e`$: this is larger than $`c_1`$ because $`e<\Delta+s`$, and the loading is possible because it ends at $`c_2+2s-e\le c_2-s`$. The new state is bridged, with $`c_2+s`$ and $`c_2`$ as completion times, and $`2(c_2+s)=(L+e)+(3s+\Delta-e)`$, where $`2s<3s+\Delta-e<4s`$. If $`e<3s`$, a start at $`c_2+s-e`$ or later, but before $`c_2`$, makes the loading meet the unloading $`[c_2-s,c_2)`$. So the job starts at $`c_2`$.

Since every job after the second one of a block is placed by (c) or (d), part (b) follows by induction. ∎

**Lemma 4.** Consider the blocks that are followed by a block whose first job is long. Let $`n'`$ be the number of their jobs, $`E'`$ the total length of these jobs, and $`t_0`$ the time when the last of these blocks is over (so $`n'=E'=t_0=0`$ if there is no such block). Then $`t_0\le\frac12E'+sn'`$, with strict inequality if $`n'>0`$. Moreover $`n'\ne1`$.

*Proof.* All jobs in such a block are long, since the jobs are sorted. By Lemma 3(a) the block has at least two jobs. If its last state is bridged, its length $`c_2`$ satisfies $`2c_2<L+4s`$. If it is clean, then $`\Delta<2s`$, since a long job starts a new block only in case 1 of (d); so $`2c_2=L+s+\Delta<L+3s`$. In both cases $`c_2<\frac12L+2s\le\frac12L+sk`$, where $`k\ge2`$ is the number of jobs in the block. Now add these inequalities. ∎

## 5. Proof of Theorem 1

Let $`j`$ be a job that ends at time $`C`$. If we delete the jobs after $`j`$ in the LPT order, the LPT schedule of the other jobs and $`C`$ do not change, and $`C^*`$ does not increase. So we may assume that the last job $`n`$ ends at time $`C`$. We have to show $`C<\frac32C^*`$; by Lemma 1 it is enough to show $`C<\frac32A`$, or $`C<\frac32B`$, or
```math
C<{}A+\tfrac12B,
```
since $`A+\frac12B\le\frac32\max(A,B)`$. If $`n=1`$, then $`C=C^*`$. Let $`n\ge2`$. We use the notation of Lemma 4.

### 5.1 The last job is long

Then all jobs are long and $`A+\frac12B=\frac12E+s(n+1)`$. Let the last block have $`k`$ jobs and total length $`L`$, so that $`n=n'+k`$ and $`E=E'+L`$. Let $`e=e_n`$; this is the smallest length, so $`E\ge ne`$.

*Case $`k=1`$.* Then $`n'\ge2`$ and $`C=t_0+e<\frac12E'+sn'+e`$. If $`e\le4s`$, then $`e\le\frac12e+2s`$ and $`C<\frac12E+s(n'+2)=A+\frac12B`$. If $`e>4s`$, then
```math
\tfrac32A-C>\tfrac34(E'+e)+\tfrac32s-\tfrac12E'-sn'-e=\tfrac14(E'-e)+\tfrac32s-sn'\ge\tfrac14(n'-1)e+\tfrac32s-sn'>\tfrac12s .
```

*Case $`k\ge2`$.* Job $`n`$ is not nested, and it is not the second job of the block in the first case of Lemma 3(a), since in these cases it would end before another job. So either the state after job $`n`$ is bridged or job $`n`$ is overtaking. If the state is bridged, then
```math
C<{}t_0+\tfrac12L+2s\le\tfrac12E+sn'+2s<{}A+\tfrac12B .
```
If job $`n`$ is overtaking, then $`k\ge3`$. Let $`\Delta\ge2s`$ be the value before job $`n`$ is placed. Then $`C=t_0+\frac12(L+s+e-\Delta)\le\frac12E+sn'+\frac12(e-s)`$. If $`e\le4s`$, this is less than $`\frac12E+sn'+4s\le A+\frac12B`$. If $`e>4s`$, then by $`E\ge(n'+3)e`$
```math
\tfrac32A-C\ge\tfrac14E+\tfrac32s-sn'-\tfrac12(e-s)\ge\tfrac14(n'+1)e+2s-sn'>0 .
```

### 5.2 The last job is short

*No long job.* By Lemma 3(a) every job starts a new block, since $`f<3s`$ and so $`e\ge2s>f-2s`$. So $`C=E=2sn+P=B\le C^*`$.

*There are long jobs.* By Lemma 3 a short job that does not start a new block ends before $`c_2`$ (it is nested, or it is in the first case of (a)), and $`c_2`$ stays the same. If this happened for all short jobs, job $`n`$ would not end at time $`C`$. So there is a first short job $`q`$ that starts a new block. All later jobs also start new blocks: by induction the block before each of them consists of one short job, so that Lemma 3(a) applies with $`f<3s`$ and $`e\ge2s>f-2s`$. Consider the block before $`q`$. Let it consist of $`k`$ long jobs of total length $`L`$ and then of short jobs of total length $`Z_1\ge0`$. Here $`k\ge1`$, since the earlier short jobs do not start new blocks. Let $`c`$ be the length of this block, and let $`Z_2`$ be the total length of $`q`$ and all later jobs. Then
```math
C=t_0+c+Z_2,\qquad E=E'+L+Z_1+Z_2 .
```
Let $`h`$ be the number of short jobs. Then $`P=Z_1+Z_2-2sh`$ and $`n=n'+k+h`$, so
```math
A+\tfrac12B=\tfrac12E+s+sn+\tfrac12P=\tfrac12(E'+L)+Z_1+Z_2+s(n'+k+1),
```
and by Lemma 4
```math
A+\tfrac12B-C\ \ge\ \tfrac12L+Z_1+s(k+1)-c,\qquad(2)
```
with strict inequality if $`n'>0`$.

*Case $`k\ge2`$.* If the state after the $`k`$ long jobs is bridged, then $`Z_1=0`$ and $`c<\frac12L+2s`$, so the right side of (2) is positive. If it is clean, then all states up to the placement of $`q`$ are clean, because nested jobs keep the state clean. Let $`\Delta`$ belong to the last one. Since $`q`$ starts a new block, we are in case 1 or 4 of Lemma 3(d), so $`\Delta<2s`$ or $`\Delta<e_q+s`$; in both cases $`\Delta<4s`$. By Lemma 3(b), $`2c=(L+Z_1)+s+\Delta<L+Z_1+5s`$. So the right side of (2) is larger than $`\frac12Z_1+s(k+1)-\frac52s>0`$.

*Case $`k=1`$, $`Z_1>0`$.* Here $`c=L`$. The state before $`q`$ is clean, and as before $`2c=(L+Z_1)+s+\Delta<L+Z_1+5s`$, so $`L<Z_1+5s`$. The right side of (2) is $`Z_1+2s-\frac12L>\frac12Z_1-\frac12s>0`$, since $`Z_1\ge2s`$.

*Case $`k=1`$, $`Z_1=0`$.* Here $`c=L`$ is the length of the last long job $`\ell`$, and Lemma 3(a) gives $`L<e_q+2s`$. The right side of (2) is $`2s-\frac12L`$.

If $`L\le4s`$ and $`n'>0`$, then (2) gives $`C<A+\frac12B`$. If $`L\le4s`$ and $`n'=0`$, then $`C=L+Z_2`$, $`B=2s+Z_2`$ and $`Z_2\ge e_q>L-2s`$, so
```math
\tfrac32B-C=3s+\tfrac12Z_2-L>2s-\tfrac12L\ge0 .
```

There remains the case $`L>4s`$. Put $`\delta=L-4s`$. Then $`p_\ell=2s+\delta`$ and $`0<\delta<e_q-2s=p_q<s`$.

* Let $`n'>0`$. Then $`n\ge3`$, (2) gives $`C<A+\frac12B+\frac12\delta`$, and the right side is at most $`\frac32C^*`$ by Lemma 2.
* Let $`n'=0`$ and $`n\ge3`$. Then $`Z_2\ge e_q+2s>4s+\delta`$, and $`\frac32B-C=3s+\frac12Z_2-(4s+\delta)>s-\frac12\delta>0`$.
* Let $`n'=0`$ and $`n=2`$. The jobs are $`\ell`$ and $`q`$, and $`C=L+e_q`$. In every schedule the two server operations of $`\ell`$ do not meet the interval of length $`e_q`$ that $`q`$ occupies, by the proof of Lemma 1. So this interval lies before $`\ell`$, after $`\ell`$, or in the processing interval of $`\ell`$. The last case is impossible, since $`e_q>L-2s=p_\ell`$. So $`C^*=C`$.

This completes the proof of Theorem 1. ∎

**Remark.** The inequality $`C\le A+\frac12B`$ is false in general, so the two bounds of Lemma 1 do not suffice. For $`s=10`$ and $`p=(51,32,28,9,1,1)`$ one gets $`C=200`$ and $`\max(A,B)=131`$, and $`200/131>3/2`$. So Lemma 1 alone does not give Theorem 1 for this instance. The exact optimum is 144.

## 6. Computation

The programs use integers only. `bash run_checks.sh` repeats everything in about one minute on four cores and compares the results with `output/`. It needs Python 3 and a C++17 compiler.

* `small.cpp` computes $`C`$ and $`C^*`$ for all instances with at most $`N`$ jobs and $`p_j\le p_{\max}`$, for $`(s,N,p_{\max})=(2,7,12)`$, $`(3,5,18)`$, $`(4,5,14)`$, $`(5,4,24)`$ and $`(1,6,10)`$, 124,143 instances in all. The optimum is found by an exhaustive search that uses no lemma of this paper. The program tests Theorem 1, Lemmas 1 and 2, and the inequalities with $`A`$ and $`B`$ that Section 5 proves in each case. There was no violation. The case $`L>4s`$ of Section 5.2, where Lemma 1 is not enough, does not occur for $`s\le2`$ with integer data; it occurs in 146 of the instances with $`s\ge3`$ in the sense that $`C>A+\frac12B`$. These runs have $`p_j\ge1`$.
* `brute.py` is a second program for $`C`$ and $`C^*`$ that shares no code with the first one. Both give the same values for the 1,217 instances that were compared.
* `random.cpp` tests the inequalities of Section 5 for the LPT schedule (without the optimum) on random instances with up to 40 jobs, for six values of $`s`$. Here $`C>A+\frac12B`$ occurs in 2,356 cases.
* `family.cpp` simulates LPT for the instances of Theorem 2 and checks the optimal schedule of Section 3, for $`2\le s\le30`$ and $`1\le r\le12`$.
* `listed.cpp` recomputes Table 1 and the example in the remark in Section 5, and prints optimal schedules.

The instances of Table 1 were found by a random local search that maximised $`C/C^*`$ among instances with at most 11 jobs. The search is not exhaustive, and it is not needed for the results.

## 7. Prior work, searches and questions

* [HW] is the source of the question. We read Sections 1, 5.1 to 5.5, 6 and the beginning of Appendix A (version 1 of 19 August 2026, the only one listed in the copy of the arXiv page that we saw, which was stored in October 2026), and the rest through an automatic summary. The bounds (1) are Theorem 5 and Proposition 1 there. Their proof of the upper bound combines $`A`$ and $`B`$ with one fixed weight.
* The companion paper [HW2] treats three or more machines with $`s=1`$. It was read through a summary only.
* Jiang et al. [J] is the source of $`\rho(1)=4/3`$; not read, quoted after [HW] and [E].
* The survey part of [E] says that Xie et al. (2012) proved the tight bound $`3/2-1/(2m)`$ for LPT on $`m`$ machines with one server that loads and unloads. This would be $`5/4`$ for two machines. According to [HW], in that model a job may wait between processing and unloading, so it is a different problem. We could not read that paper, and we do not know its exact rules. Already the instances without short jobs in [HW, Theorem 4] have ratios above $`5/4`$ in the model of this report.

On 2027-01-02 three sessions searched the web in several wordings (common server, loading and unloading, LPT, tight or exact ratio, Zenodo, arXiv) for an answer or for a later version. Nothing was found. Lists of citing papers were not consulted. The argument is short, so others, among them the authors of [HW], may have found it.

Questions that we leave open:

1. Is $`3C^*-2C=1`$ possible for $`s=2`$?
2. What is the ratio if loading takes $`s`$ and unloading $`t\ne s`$ time units?
3. What is the ratio for three or more machines and $`s\ge2`$?

## 8. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature, and whether our description of LPT agrees with [HW], were not checked by it. It read every proof and found no error in a theorem or a lemma. With its own program, whose optimum search uses no lemma of this report, it tested Theorem 1 on about 295,000 instances, among them instances with $`p_j=0`$ and about 15,000 in the case $`L>4s`$ of Section 5.2, Lemma 2 on about 141,000, inequality (2) on about 1.2 million and the states and transitions of Lemma 3 on several million states. It confirmed Table 1 and found no violation.

It reported one missing step (that $`C^*`$ is an integer for integer data, used in Corollary 3), a wrong reason in one sentence of the proof of Lemma 3(d), and several places where the wording was too short or claimed too much. These were corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [E] A. Elidrissi, R. Benmansour, K. Hasani, F. Werner, *Scheduling on parallel machines with a common server in charge of loading and unloading operations*, arXiv:2306.16669, 2023 (read through an automatic summary).
* [HW] K. Hasani, F. Werner, *Minimizing the makespan approximately on two identical parallel machines with a loading–unloading server*, arXiv:2608.18837, 2026.
* [HW2] K. Hasani, F. Werner, *Parallel machine scheduling with a single server and loading–unloading operations*, arXiv:2608.12087, 2026 (read through an automatic summary).
* [J] Y. Jiang et al., *Single-server parallel-machine scheduling with loading and unloading times*, Journal of Combinatorial Optimization 30 (2015) (not read).
