# Why sparse changes at shared random shifts cannot win in expectation

The [common shift construction](centres.md) permits a counterexample to Erdős 1204(i) if correlations give a fixed gain. The following test allows arbitrary selections of primes, arbitrarily many groups and arbitrary fixed choices at small primes. It excludes such a gain in expectation for sufficiently sparse changes. The [deterministic test](prime-deficit.md) uses information unavailable to the random choice.

## Statement

Let L=log H, y=H/L² and z→∞ with log z=o(L). On the integers [1,H] omit one class at every prime through y as follows.

* At primes ≤z fix any classes in advance.
* Partition any E⊆{p prime : z<p≤y} with ∑_{p∈E} 1/p ≤ 1/10 into nonempty groups. Independently for each group i draw a uniform t_i from [1,H]. At each of its primes omit t_i mod p.
* At all other primes through y omit zero.

The choices of E and its partition are made before the draws. If S is the surviving set then

    E |S| ≤ (1+o(1)) H/L.                                           (1)

This includes prime groups reaching below every fixed power of H. It also includes sets E selected using the exact primes, with no interval or regularity hypothesis. A deterministic choice of the t_i could perform differently. The result does not even bound the maximum over one group.

Pass to any subsequence on which the measures μ_H=∑_{p∈E} p^−1 δ_{log p/L} converge weakly on [0,1] to μ of mass w≤1/10. Every sequence has such a subsequence. Away from zero, Mertens' theorem gives dμ=α(x)dx/x for a measurable 0≤α≤1. There may be an atom at zero. Write

    δ = ∫₀¹ (α(x)−α(1−x))₊ dx/x,
    R = ∫_{x+y>1} dμ(x)dμ(y).

We will get limsup E |S| L/H ≤ exp(−4δ/5−R/10). When μ has positive mass away from zero the bound is strict. Indeed R=0 rules out mass above 1/2, in which case δ is the mass away from zero. This also proves (1) without any limit assumption.

## Counting before the draws

Let C be the candidates after imposing the fixed small classes and the zero classes outside E. The claim is

    limsup |C| L/H ≤ exp(w) − δ − R/2.                              (2)

Weight each candidate by log n. The terms from n≤H/L² can be ignored in the final unweighted upper bound, and on the rest log n≥L−2log L.

Fix 0<η<1/4. The part of the log weight from powers of primes p≤H^η is O(ηH)+o(H), with an absolute implied constant. To see this, the elements divisible by p^j≤√H give indices in [1,Y], Y=H/p^j, avoiding a class at every prime ≤√Y outside E and p. The ordinary additive large sieve gives O(Y/L) such indices. Indeed the squarefree denominator ∑_{d≤√Y} 1/φ(d) is ≥log√Y by grouping the harmonic sum by squarefree kernel. Removing primes in E and p loses at most a factor 2∏_{ℓ∈E}(1−1/ℓ)^−1=O(1) by splitting off the removed factors. Summing with log p gives the claim by Mertens. For p^j>√H the trivial count H/p^j suffices as in [the small-factor argument](symmetric.md). The contribution of powers j≥2 for p>H^η is o(H) by the same trivial bound.

For a prime p>H^η occurring in n∈C write n=sdp. Here s contains all prime factors ≤z with multiplicities and d is supported on E and primes y<ℓ≤H. The prime factors of s must belong to the set F of primes ≤z where the prescribed class is nonzero. For a fixed s,d put T=H/(sd). At each ℓ∈F not dividing s the prime p must avoid one specified nonzero class, depending on sd. Put

    W(s) = ∏_{ℓ∈F, ℓ∤s} (1−1/(ℓ−1)).

For T≥H^η the sum of log p over the allowed **large** p≤T is at most

    (1+o_η(1)) T W(s) + O_η(T/L³),                                (3)

even when we drop the restriction on which large primes may occur. Use the [prime sieve here](symmetric.md#sieving-the-remaining-prime) with b_ℓ=1, x=T, divisor cutoff T^(1/6), and ∑_{ℓ≤z} log ℓ/ℓ=o(log T). Multiplying its count by log T suffices. If a class excludes all odd primes the sum is zero. Uniformity in the classes is essential.

Two exact identities, with s over all F-supported positive integers, are

    ∑ W(s)/s=1,      ∑ W(s) log s/s=∑_{ℓ∈F} ℓ log ℓ/(ℓ−1)² = O(log z).

The local factor of the first is 1−1/(ℓ−1)+∑_{j≥1}ℓ^−j=1. Thus the weight of s>H^ε tends to zero for every fixed ε>0. Meanwhile ∑_d 1/d=e^{w+o(1)} over all supported d, including d>H, by the Euler product, since z→∞ and the primes above y have reciprocal mass o(1). Errors in (3) sum to o_η(H) by the harmonic sum over sd≤H, using uniqueness of the split. This gives the baseline e^w. We deduct two disjoint losses.

1. For d=q₁q₂>H with q₁,q₂ distinct primes of E, no p is possible. These d have reciprocal mass tending to R/2 by weak convergence. The repeated prime weights total o(1). The boundary x+y=1 is null since the only possible atom is zero.
2. For d=q a single prime of E with x=log q/L strictly inside (η,1−η), use the following matching argument. The budget from (3), normalized by H, has limiting density α(x)dx/x there. A terminal p>H^η in a candidate must also lie in E since q>H^η. Use the joint measure with weight (log p)/H on (x,t)=(log q/L,log p/L) from all s,p,q with p,q∈E above H^η and spq≤H satisfying the fixed small classes. The first marginal of any weak limit is bounded by α(x)dx/x on the interior by (3). Its support is on x+t=1. Indeed s>H^ε contributes o(1) by (3) and the second identity for W. The terms spq≤H^(1−ε) contribute o(1) since each integer there appears at most η^−2 times. Let ε decrease to zero.

   Swapping p,q preserves eligibility and multiplies the weight by x/t. Thus if the limiting first marginal on the interior is f(x)dx/x, then f(x)=f(1−x) almost everywhere. Equivalently the joint measure divided by t is invariant under coordinate exchange. We get f(x)≤min(α(x),α(1−x)). This costs at least the integral defining δ restricted to (η,1−η). The deduction uses no prime number theorem for an arbitrary subset of primes.

First take the limsup for fixed η, passing to further weak limits as needed, and then let η decrease to zero. This proves (2).

## Cost of the draws

For a group E_i write P_i=∏_{p∈E_i}(1−1/p)≥9/10. For each fixed n, separate t_i=n. At all nonzero distances inclusion-exclusion only sees squarefree d≤H supported on E_i. There are H/d+O(1) nonzero distances divisible by each such d, counting both directions. The survival probability is at most P_i plus the sum of 1/d for squarefree d>H supported on E_i with an **odd** number of factors, plus the absolute rounding errors. This follows by subtracting the omitted part of the full Euler product. It is valid regardless of the sign of the full truncation error.

Summed over groups the rounding errors are o(1) uniformly in n. The unit term costs O(#E/H). Each nonunit d appears in at most one group. The number of E-supported squarefree integers ≤H is O(H/L), since their total log weight is at most

    ∑_{m supported on E, m≤H} ∑_{p≤H/m} log p ≪ H ∑_m 1/m ≪ H,

and there are at most √H integers below √H.

Write T_k=μ^{⊗k}{x₁+⋯+x_k>1}. The limsup of the total odd tail across groups is ≤∑_{k≥3 odd} T_k/k!. For each k count ordered prime tuples disregarding groups, allow repetitions and use weak convergence. The sum boundary has zero mass even with the possible atom at zero. The series is dominated by ∑(1/10)^k/k!. Independence across groups and 1+u≤exp(u) therefore give a uniform survival upper bound in the limit of

    exp(−w + (10/9) ∑_{k≥3 odd} T_k/k!).                            (4)

## Reflecting the two largest factors

For k≥3 we have

    T_k ≤ binom(k,2) w^(k−2) ( (1+(k−1)²)R + 2wδ ).

Choose the two largest coordinates x,y. Both are strictly between zero and one almost surely on the tail. If x+y>1 we can charge R directly. Otherwise, on these two coordinates replace α(v) by min(α(v),α(1−v)), at cost ≤2wδ in the pair integral. Reflect both coordinates. Their sum is now above one off a null set. The price in the density is

    (1−x)(1−y)/(xy) ≤ (k−1)²,

because the sum of all the other coordinates except x is at most (k−1)y and exceeds 1−x, and likewise with x,y exchanged. Sum over the choices of the pair and integrate the others.

Even summing over **all** k≥3, the coefficient of R is at most ((w²+3w+2)e^w−2)/2 < 3/10, and that of δ is at most w(e^w−1)<1/50. Use w≤1/10 and e^w≤10/9. Combining (2) and (4) and using 1−u≤exp(−u) proves the stated bound.

Run `python3 -OB erdos1204/check_prime_deficit.py` for finite checks including the reflection estimate with an atom at zero. These checks are independent of the analytic inputs.
