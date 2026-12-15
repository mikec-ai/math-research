# A restriction on the proposed quadratic-image step

This addresses part of H3 in [PR 287887](https://github.com/lefttosolve2/open-math-agents/pull/287887), not the unconditional Green problem. Fable suggested the fixed-polynomial calculation. The following version trims at half the size threshold and controls bad primes for varying coefficients.

Let X,Y be subsets of [1,N], each of size at least κ N^θ for a fixed κ>0 and 3/8<θ<1/2. Suppose each lies in a rational quadratic image of integer parameters between 0 and N. Write the two quadratics as f(t)=at²+bt+c and g(t)=At²+Bt+C, with aA nonzero. Their coefficients may depend on N. Suppose all sums are prime.

**Necessary conditions.** For all sufficiently large N the two vertex values sum to zero,

    c−b²/(4a) = −C+B²/(4A).

Moreover, among good odd primes p≤Q=floor(κ N^θ/2), those for which −aA is a square modulo p have total weight ∑ log(p)/p at most (1/2−θ)log N+o(log N). At the proposed H3 scale θ=0.49·0.9=0.441, this permits at most 0.059 log N+o(log N). Thus the remaining case needs a varying nonsquare class with few splitting primes.

**Proof.** Select three distinct values of each image and preimages between 0 and N. Interpolation by Cramer's rule gives numerators and denominators bounded by a fixed polynomial in N. This carries over to both vertex values and their difference after reflection. Exclude 2, primes dividing denominators, leading numerators, and the numerator of that difference if nonzero. Their product is at most N^O(1). Their total weight is O(log log N), by Mertens through log N and bounding 1/p by 1/log N above it.

Trim off integers through Q. By the [collision estimate](growth.md), if x_p,y_p count occupied residues of the two trimmed sets, then

    ∑_{p≤Q} log p (1/x_p+1/y_p) ≤ 2 log N + O(1).

The first support and the reflection of the second are disjoint. At a good prime they lie in u+a·Sq and v−A·Sq, with Sq including zero, u and v the respective reflected vertex centers. If u≠v their intersection has size p/4+O(1), uniformly. Indeed away from the two centers expand both indicators using the quadratic character χ. Each linear character sums to zero and ∑χ((x−u)(x−v))=−1 by the bijection x↦(x−u)/(x−v) away from v. The excluded centers cost O(1). Thus x_p+y_p≤3p/4+O(1). The reciprocal sum is at least 4/(x_p+y_p), forcing (16/3)θ≤2 in the limit, a contradiction.

If the centers coincide, the two images agree exactly for split primes and have size (p+1)/2 there. The reciprocal sum is at least 8/(p+1) on these primes and 4/p everywhere else. Summing yields the claimed restriction. For a fixed square class of −aA, either all good primes split or the prime number theorem in fixed arithmetic progressions gives split weight (θ/2+o(1))log N. Both contradict the restriction. The latter estimate is not asserted uniformly in varying square classes. The argument does not supply the inverse theorem H2 either.
