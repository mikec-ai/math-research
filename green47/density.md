# Recovering a positive fraction without a logarithmic loss

This strengthens the last step of section 1 of [the propagation proof](transfer.md) and connects it with the sharper exception count. The first pass puts at least half of S into O(L^100) signed square classes at the common center h/k. Discard classes having fewer than √N/L^210 members. Their total size is o(|S|). In every surviving class e, the same compression as before gives an index set I_e in an interval of diameter H_e=√(N/(k|e|)), where

    k|e| ≤ L^(420+o(1)),      H_e/|I_e| ≪ L^210.

There is only one survivor for all sufficiently large N. To see this, take two distinct survivors e,e′. The primitive quadratic character χ corresponding to ee′ is nonprincipal, with conductor at most 4|ee′|, a fixed power of L. Let Z=N^.2 and Y=exp(L^.25). Apply the Euler product bound from section 2 of the propagation proof at Z. The reciprocal weight of nonsplit primes through Z is at least (1/2−o(1))log L by the bound at Z, and removing all primes through Y costs at most (1/4+o(1))log L by Mertens. Thus nonsplit primes in (Y,Z] have weight at least (1/4−o(1))log L.

On this band all primes are eventually good for k,e,e′. For each survivor the sum of missing input fractions ρ_p is O((H_e+Z²)/|I_e|)=O(L^210), hence their reciprocal-weighted sum is o(1). For each nonsplit prime the two full square images with the same center intersect only at the vertex. Their union has size p. The occupancy bound for A therefore forces ρ_p+ρ′_p≥(p−1)/(2p), a contradiction.

The unique survivor contains at least |S|/3 members. Consequently its class has the full lower bound ≫√N/L^100 needed for the sharper exception argument. The same reasoning applies to any fixed moment b by replacing 100 in the number of classes by b and 210 by 110+b.
