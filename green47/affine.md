# Why factoring differences into affine rows can fail

A possible route to [Green 47 with finite exceptions](front.md) is to fix s₀ in a dense prefix S, factor s−s₀=dq, and try to put the quotients into a common short list after a shift depending on d. A related proposal for [Green 58](../green58/README.md) uses either parent. We give two obstructions. The first rules out even arbitrary distinct affine maps with actual outputs in the prime squares. The second allows auxiliary values but assumes enough distinct small integer slopes. Neither resolves the original problems.

In a table the inputs w are distinct, and each row is a distinct affine map of nonzero slope. Inputs and shifts may be complex. A retained edge is a pair (g,w) of a row and an input with integer output in [0,N]. Count pairs, allowing the same output in several rows. The estimates concern sequences N→∞.

## 1. Actual prime squares, arbitrary distinct affine maps

Let S={x² : x prime, x≤√N}. Suppose there are N^(.25+o(1)) rows and N^(.25+o(1)) inputs. There cannot be N^(.5+o(1)) retained edges if every retained output s belongs to S. This includes arbitrary complex slopes and offsets, even repeated slopes with different offsets.

The set S has size asymptotic to 2√N/log N by the prime number theorem and occupies at most (p+1)/2 residues for every odd prime. Its nonzero differences of odd prime squares have all prime factors ≤√N since both factors x±x₀ are even and at most 2√N in absolute value. One may omit the prime 2 throughout to have that property for all pairs. Thus density, half occupancy and this smoothness property cannot force the proposed table, even on a genuine quadratic.

**A pair of rows.** Suppose two different rows have two or more common retained inputs. At each common input write x² and y² for their respective outputs. Differences between any two such pairs show that the ratio of slopes is a nonzero rational d/e in lowest terms with |d|,|e|≤N. Consequently

    e x² − d y² = C

is a fixed integer of size ≤2N². If C=0 then d/e≠1, as the two maps are distinct. The ratio x/y is fixed with x,y distinct positive primes, hence already in lowest terms. This allows only one pair, impossible.

If C≠0 the number of pairs is N^o(1), uniformly. Here is an elementary verification. Multiply by e to get

    U² − D V² = F,    U=e x,    ed=D l²,    V=l y,    F=eC,

with D signed squarefree and l>0. All sizes are polynomial in N. For D=1 factor the left side, using the ordinary divisor bound. Otherwise divide U,V by their positive gcd g, whose square divides F. Write u,v for the resulting primitive pair and n=F/g². There are N^o(1) possible g. Since (v,n)=1, the pair determines a root r=u/v mod |n| of r²≡D, with one class if |n|=1. There are N^o(1) roots. Indeed at odd primes away from D there are at most two lifts to each prime power, at 2 away from D at most four, and at primes dividing D there is one root modulo the prime and none modulo its square. Use CRT and the divisor bound.

For pairs with the same root, the quotient

    (u+v√D)/(u′+v′√D) = ((uu′−Dvv′)+(vu′−uv′)√D)/n

has integral coefficients and norm one. For negative D there are at most four such units. For D>1 all represented real numbers have absolute values between reciprocal polynomial and polynomial bounds by their nonzero integral norms. Successive distinct positive magnitudes differ by a ratio at least (3+√5)/2, since a positive norm-one unit larger than one has integer trace greater than two. This leaves O(log N) possibilities including signs. The divisor bound used here follows from τ(n)≪_ε |n|^ε for each ε>0, by absorbing the factors j+1 into p^(εj) for large primes and bounding the finitely many remaining ratios.

Since the rows are injective, any two distinct rows have at most N^o(1) common retained inputs. For E retained edges on R rows and W inputs, summing the squared input degrees gives

    E²/W ≤ ∑_w deg(w)² ≤ E + R² N^o(1).

The desired table would give N^(.75+o(1)) on the left and at most N^(.50+o(1)) on the right. This proves the obstruction without requiring a common anchor or a divisibility hypothesis.

## 2. Auxiliary outputs with short integer slopes

Suppose there are N^(a+o(1)) rows, N^(b+o(1)) inputs and N^(a+b+o(1)) retained edges for fixed a,b>0. Write the rows as g_d(w)=dw+b_d with **distinct nonzero integer slopes** |d|≤N^α for some fixed α. Fix a band N^η<p≤N^ξ with 0<η<ξ<min(a,b) and α<a+ξ. By increasing η we can assume α<a+η. Put w_p=log p/(p log N). Suppose at each prime of the band except a set of total weight o(1) there is a probability law D_p on the field avoiding all retained outputs, meaning it assigns zero mass to their residues, with

    ∑_{tested p} w_p C_D(p) = O(1),    C_D(p)=p∑_x D_p(x)².

**Such tables cannot exist.** The proof uses one external incidence theorem below. Its sampling and noncollinear steps adapt [coord-affine](https://github.com/mikec-ai/math-research/blob/2c20ed3cbb5d65dc70987bdb0f374021e67b8d9e/peer-notes/green47-58-astra6/coord-affine.md) and [falsify-pencils](https://github.com/mikec-ai/math-research/blob/2c20ed3cbb5d65dc70987bdb0f374021e67b8d9e/peer-notes/green47-58-astra6/falsify-pencils.md). The short distinct slopes allow an unconditional large-sieve argument in the concurrent case.

* For Green 47 take a=b=.25 and ξ=.24. This excludes every fixed α<.49. With compatibility on bands reaching arbitrarily close to exponent .25 the same argument excludes every fixed α<.50. If the output set T satisfies |(S∪T) mod p|≤.60p on the tested primes, take D_p uniform on the complement. Then C_D≤2.5. This even excludes auxiliary outputs for prime squares with these slopes.
* For Green 58 take a=b=.245 and any ξ<.245 sufficiently close to .245. This again excludes every fixed α<.49. If T lies in one parent, let D_p be the residue law of the negatives of the opposite parent after retaining ⌈N^.49⌉ points and removing original values ≤N^.49/2. No retained sum is divisible by p since it is prime and exceeds p. The collision bound below gives the required budget. Direct avoidance of this trimmed law suffices even for auxiliary outputs. Half occupancy of either parent is unnecessary.

**Common inputs.** In a bipartite graph with row and input counts N^(a+o(1)), N^(b+o(1)), a,b>0, and density δ=N^−o(1), there is for each fixed k a sublist of N^(a+o(1)) rows in which every ordered k-tuple, repetitions allowed, has ≥N^(b−o(1)) common neighbors. Choose t independent uniform inputs with t→∞ sufficiently slowly that δ^t=N^−o(1). Their common row list has expected size at least the row count times δ^t by convexity. Its expected number of tuples with fewer than a fraction N^(−1/√t) of all inputs in common is at most N^(ka+o(1)−√t). Maximize size minus bad count and delete one row per offending tuple. This is the sampling step of [coord-product, §2](https://github.com/mikec-ai/math-research/blob/2c20ed3cbb5d65dc70987bdb0f374021e67b8d9e/peer-notes/green47-58-astra6/coord-product.md).

**Normalize.** Take a reference row d₁ whose neighbors support at least the original edge count squared divided by the product of the two list sizes in retained edges, by summing squared input degrees. Restrict to those neighbors. Use their distinct integer reference outputs x∈[0,N] as inputs. Discard empty rows. Every remaining row now has the form

    g_d(x)=(dx+B_d)/d₁,    B_d∈ℤ,    |B_d|≤2N max |d|,

by one surviving input-output pair. Fix a sufficiently large constant k, and apply common-input selection. On the selected rows either a line in the (d,B_d) plane contains a fraction N^−o(1), in which case restrict to it, or every line has fraction ≤N^−β for fixed β>0, after passing to a subsequence. The first line is nonvertical by distinctness. The row count n remains N^(a+o(1)) and the common-neighbor lower bound survives.

**Slope distribution.** Write μ_p for the law of the slope d modulo p over the n selected rows. On a dyadic band P<p≤2P, with D=max |d|, we have

    ∑_p p ∑_x |μ_p(x)−1/p|² ≪ (D+P²)/n.

By additive Parseval the left side is the sum of |A(j/p)|²/n² over these primes and 1≤j<p, where A(u)=∑_d exp(2πidu). The frequencies are separated by ≥1/(4P²). Bound |A|² at each frequency by its average on a disjoint interval of length 1/(4P²) centered there plus the integral of 2|A A′| on that interval. Summing and using Parseval on the circle proves the estimate since all d are distinct. The bound divided by P/log P is power-saving uniformly because α<a+η and ξ<a. Partial dyadic bands can be bounded by full ones. Thus outside weight o(1) we have ∑_x |μ_p(x)−1/p|=o(1), by Cauchy and Markov. In particular the mass of rows whose slope residue has probability >2/p is o(1).

**Mixing suffices.** Work at each prime on the field with probability L² norm. Discard primes dividing d₁ and set the action of any row with p dividing d to zero. The latter has mass o(1) at the primes just obtained. Write T_p f=E_d f(g_d(x)) with this convention. For dispersed rows we prove below that its operator norm on mean-zero functions tends to zero outside weight o(1). Concurrent rows instead mix on the nonzero residues after translation.

Draw k independent uniform rows, then a uniform integer common neighbor x. Let λ_p be the marginal residue law of x, and let C_W(p) be the expectation of p times the squared mass of its conditional residue law given the rows. We have ∑ w_p C_W(p)≤1+o(1). Indeed for any uniform integer set of size ≥N^(b−o(1)) in [0,N], two distinct points agree only at primes whose logs sum to ≤log N. Equal pairs cost at most N^(ξ−b+o(1)) before division by log N, by the prime number theorem. The same argument gives the Green 58 collision budget.

Put F=p D_p as a function. The sample average of F(g_d(x)) vanishes on common neighbors. At a fixed field input its variance about T_p F is divided by k, and the integrated variance is ≤C_D/k by permutation invariance. Cauchy against the conditional input density and then over the tuple gives

    E_{x∼λ_p} T_p F(x) ≤ √(C_W C_D/k).

For dispersed rows the left side is ≥1−o(1)−‖T_p‖_{mean-zero}√(C_W C_D), by Cauchy and convexity of the marginal collision. For concurrent rows we obtain a corresponding lower bound below. The band has limiting weight ξ−η by Mertens. By the budgets we can bound C_W,C_D by one fixed constant on at least half this weight, independently of k. Choose k larger than four times the square of that constant. Mixing contradicts the two bounds.

**Concurrent rows.** In this case g_d(x)=c+(d/d₁)(x−t), where c,t are rational of polynomial height by two distinct rows. Discard primes dividing their denominators. The point mapping t to c requires care. On the whole mean-zero field space there is an invariant spike after translation, so the operator norm assertion above must be restricted in this case. At each tested prime discard the input residue t from the nonnegative marginal average. Its marginal mass is ≤√(C_W/p) by Cauchy. On the remaining inputs the operator, up to translations and a fixed dilation, acts on the multiplicative group by convolution. Its nonconstant norm there is at most

    max_{χ≠1} |n^−1 ∑_d χ(d)|,

since multiplicative characters diagonalize dilations. The mean of F on the output group excluding c is 1+O(√(C_D/p)+1/p), by Cauchy. Thus the same marginal lower bound with o(1) error holds at bounded-cost primes if the displayed maximum tends to zero.

Each such coefficient is at most ∑_x |μ_p(x)−1/p|=o(1), by character orthogonality with χ(0)=0. This proves the required lower bound.

**Dispersed rows.** Here we give the separate proof of the full mean-zero operator bound. On each dyadic band as above the probability that three independent parameter points reduce to collinear points, averaged over primes, is ≤2N^−β+O(log P/P), increasing the constant if necessary. Indeed two equal rows cost 1/n (take β≤a/2), otherwise exact collinearity costs ≤N^−β. A nonzero determinant of polynomial size has only O_η(1) prime factors in the band. Hence outside weight o(1) every field line has mass ≤P^−δ for some fixed δ>0 by cubing its mass and applying Markov. This remains true after omitting invalid rows and scaling both coordinates by 1/d₁. For this operator estimate also drop rows whose slope residue has probability >2/p. This costs o(1) in operator norm since each valid row is a permutation. Vertical lines in the remainder have mass ≤2/p.

For clarity the finite-field estimate is [Petridis, Roche-Newton, Rudnev and Warren, Theorem 2.1, p. 3](https://arxiv.org/pdf/1911.03401#page=3). For a subset A of the affine group with ≤m points per vertical line and ≤M₀ on any line, if m|A|≤p², its affine energy counting g₁⁻¹g₂=g₃⁻¹g₄ is

    E(A) ≪ m^(.5)|A|^(2.5)+M₀|A|².

Use the action ρ(g)f(x)=f(g⁻¹x) and take the adjoint to get the original averaging operator. On the mean-zero subspace,

    ‖∑ λ(g)ρ(g)‖² ≤ p ∑|λ(g)|².

Indeed in the nonconstant additive character basis each pair of input and output frequencies fixes the slope, and as the input frequency varies the matrix entries for that slope are the nontrivial Fourier sums in its intercept. Parseval bounds the squared Hilbert–Schmidt norm as stated.

Take 0<κ<min(.1,δ/4). Weights smaller than P^(−1−κ) contribute o(1) in operator norm by this bound and total mass ≤1. The remaining weights, each ≤P^(−1+o(1)), fall in O(log P) dyadic classes [u,2u). Their supports A satisfy

    |A|≤1/u,    m≤P^(−1+o(1))/u,    M₀≤P^−δ/u.

Thus m|A|≤P^(1+2κ+o(1))<p². Apply the operator bound to the adjoint times the dyadic operator. The squared coefficient mass of this product is ≤16u⁴ E(A). Consequently the fourth power of the dyadic norm is

    ≪ p u⁴ E(A) ≪ P^(−.5+o(1)) + P^(−δ+o(1)).

Summing the norms proves mixing. This finishes the auxiliary obstruction.

## Scope

The distinction between actual and auxiliary outputs and the restriction on slope sizes are substantive. The [compatible construction](https://github.com/mikec-ai/math-research/blob/2c20ed3cbb5d65dc70987bdb0f374021e67b8d9e/peer-notes/green47-58-astra6/coord-compatible.md) for squares uses slopes i² of size about N^.5 and inputs j² of comparable size, with i,j of size N^.25. Its outputs need only be locally compatible. That construction survives both obstructions. The existence of a more general compatible table under the original Green 47 assumptions remains unresolved. In Green 58 the argument rules out this parametrization on any putative example, leaving open whether primality forces one or leads to another contradiction.

## Finite checks

Run `python3 -OB green47/check_affine.py` from the repository root. [The script](check_affine.py) checks the primitive root and unit calculation, the conditional variance bound on small finite fields and removal of heavy slope residues. It tests 106 unit quotients, 773 sampling cases and 15,504 slope distributions. The estimates as N grows require the arguments above.
