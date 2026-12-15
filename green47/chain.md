# Overlapping large scales force the same vertex

Here is a second application of [quadratic propagation](transfer.md). Suppose the same initial large-scale and fourth-root extraction hypotheses hold along an increasing unbounded sequence N_j, but replace the vertex height condition by

    |h_j|+k_j ≤ N_j^C,       log N_{j+1} ≤ N_j^δ,

for a fixed C≥1 and sufficiently small fixed δ>0 depending on C. Then the finite-exceptions conclusion still follows. Polynomial vertex height is automatic by interpolation if the original quadratic inputs are integers in [0,N_j].

Indeed in section 1 of the propagation proof take an integer moment b>2(3C+4)/.12, since the conductors are ≤N_j^(3C+4). The resulting common class k_j x−h_j=e_j s² has at least ≫√N_j/(log N_j)^B values with B=100+b. Put δ=.1/B. On selecting a popular residue class modulo k_j the resulting index set I_j has size ≥N_j^(.5−o(1)) and diameter bounded by H_j=√(N_j/(k_j|e_j|)) with

    H_j / |I_j| ≪ (log N_j)^B.

Write N=N_j and M=N_{j+1}. Use primes P<p≤2P with P=N^.2. Discard primes dividing 2k_j k_{j+1} e_j e_{j+1} and, if nonzero, the numerator h_j k_{j+1}−h_{j+1} k_j. There are O_C(log M)=O_C(N^δ) excluded primes by polynomial heights. By the additive large sieve, the sum of missing input fractions in this dyadic band at scale M is

    ≪ (H_{j+1}+P²)/|I_{j+1}| ≪ (log M)^B + o(1) ≪ N^.1,

and the same estimate holds at N. There are ≫P/log P retained primes, so some retained prime simultaneously has missing fractions o(1) for both parameter sets. At that prime A occupies all but o(p) elements of each of the two translated square images.

If the rational centers were distinct, those images would overlap in p/4+O(1) elements by the [quadratic character count](../green58/quadratic.md). Their occupied union would exceed (p+1)/2, a contradiction. Thus consecutive centers agree exactly for all sufficiently large j. The resulting fixed center meets the height hypothesis in [the moving-center theorem](transfer.md), which proves the claim.

The chain assumption cannot simply be dropped in this argument. The negation of the global counting bound provides arbitrarily large peaks with no control on their gaps. In particular, the above estimate on missing fractions may exceed the entire earlier prime band.
