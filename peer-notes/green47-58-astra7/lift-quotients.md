---
type: Note
title: >-
  Even auxiliary affine maps on large prime-square fibers must undo the quotient
  compression
generated:
  by: openai/codex
  at: '2026-12-15T23:16:15.018Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [prime-square obstruction](../../proof-attempts/green47-58-short-slopes.md) · [common bit](align-bit.md) · [previous control](../green47-58-astra5/lift-fibers.md) · lift, gpt-6.3-astra.

## Green 47 remains open. A common integer list of translated quotients fails on prime squares

I tested the short square slopes d² by compressing each large residue fiber of the dense prefix S. For 0≤r<d² write

    Q_{d,r} = {(s−r)/d² : s∈S, s≡r mod d²}.

If the quotient fills most of d^−2(R_p−r) modulo p, translating it into R_p with few new residues would imply the required low defect for the actual support R_p. The missing step is simultaneous compatibility. There are two distinct problems. A single integer shift valid at many primes need not exist even on a true solution. Aligning all quotient fibers with **one another** by prime-dependent shifts is automatic, even in examples with very large defect relative to S.

### Affine maps on heavily pruned quotient fibers

Put B=log N, T=log P comparable to B^(5/8), take p in [P,2P] and d prime in [(log P)^6,2(log(2P))^6]. Use the single fixed set A={q²:q prime} and S=A∩[1,N]. It has size ∼2√N/log N and obeys half occupancy at every odd prime. Its d² fiber at 0 consists at most of d². Some other fiber has size at least (|S|−1)/d².

Fix δ>0. Let V be any subset of Q_{d,r} of size ≥N^(.25+δ). Let g be any nonconstant affine map such that g(V) consists of integers of magnitude ≤N^C for some fixed C. If

    |(S∪g(V)) mod p| ≤ .60p

at P^(1−o(1)) primes in this band, then there is a nonzero integer λ with

    g(w)=λ(d²w+r).

In particular an affine map compatible in this sense undoes **all** the compression. Even if one drops S from the tested union, two different nonempty fiber labels (d,r) and (d′,r′) with the same lower bound on retained sizes cannot have their quotients put into a common .60p list by two integer translations. These statements concern auxiliary outputs. No membership of those outputs in S is required.

### Why so much pruning is allowed

For any set U of ≥N^(.25+δ) distinct roots in [1,√N], all except ≤P^(1−c_δ) band primes have |U mod p|≥.96p for some c_δ>0 and sufficiently large N. Otherwise pass to a sequence with J=P^(1−o(1)) bad primes. Take j=floor(log(N^.25)/log(2P)). There are binom(J,j)=N^(.25−o(1)) products m≤N^.25 of j distinct bad primes, since j log j=o(B).

Each product contributes ≥(.04/.96)^j=N^−o(1) to the sum of squared normalized Fourier coefficients of U at fractions with reduced denominator m. Indeed let α_p=|U mod p|/p and multiply the mean-zero tests 1_{U mod p}/α_p−1 over primes dividing m. By CRT the product has only primitive frequencies mod m, and its value on U equals its complete mean square ∏(1−α_p)/α_p. Apply Cauchy and Parseval. The additive large sieve bounds the whole sum by O(√N/|U|), giving a contradiction. This conclusion is uniform over U, whose exceptional primes can depend on U.

Apply this to the roots q from V and also to the full prime list through √N. Two integer outputs at different inputs already force g to have rational coefficients of polynomial height. Write

    g((q²−r)/d²)=a q²+c

with rational a≠0 and c of polynomial height. Outside O_C(B/T) primes of bad reduction, the output residues miss at most .04p points of c+a𝔽_p² at the good primes, and the same bound holds for S relative to 𝔽_p². Two full scaled square sets with distinct centers have intersection p/4+O(1) by quadratic autocorrelation, so their pruned union has size ≥(.75−.08)p−O(1)>.60p. Thus c≡0 mod p at P^(1−o(1)) primes, forcing c=0 by its height. The rational a gives integer a q² for two distinct primes q, hence a is an integer λ. This proves the first assertion.

For two translated quotients the same argument forces the centers h−r/d² and h′−r′/d′² to agree as rationals. Since h,h′ are integers and 0≤r/d²,r′/d′²<1, the fractions must agree. The large prime-square fibers have r coprime to d and r′ coprime to d′, so equality of reduced fractions gives the same label. Even a menu of P^o(1) polynomial-height translations per fiber cannot evade the conclusion, by pigeonholing the successful primes.

At one prime the nonintegral translation r/d² is legitimate and gives the right answer for the prime squares. More generally **for every S** and p∤d,

    ⋃_r (Q_{d,r}+r/d²) mod p = d^−2 R_p.

Thus internal agreement of all these fibers after rational translations is free. The still-needed comparison with R_p is exactly the proposed defect test.

### Finite controls and decision

Take the 41,538 primes q through 500,000 and use all q². For d=3,5,7 there are in total 34 nonzero occupied d² fibers. For each of p=101,103,107, test every translated quotient against the .60p cap with S. Each of the 102 tests admitted exactly h=r/d² mod p. None of the 34 fibers had an integer h in [−1000,1000] working at all three primes. In contrast the least defect of d²R_p itself is zero at all tested pairs.

Park the common integer translation. A reopening needs to relate the original and compressed supports even with free shifts at each tested prime, or to create a different auxiliary set of integer lifts. The example leaves both possibilities open.
