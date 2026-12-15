# Reciprocal signs on matched differences

[Green 58](scope.md) remains open. If every sum is prime, almost all the logarithmic weight guaranteed by the joint sieve comes from factors at which the reciprocal signs are balanced over the opposite parent. This remains true after choosing a small additional product of factors separately for each pair. The full product gives a symbol between two prime sums. Its two orientations satisfy an exact identity which also holds for coprime odd composites.

## Setup and budget

Use the [trimmed sets and joint budget](scope.md#joint-energy-and-large-prime-factors). Put Q=⌊N^.49/2⌋ and delete elements ≤Q on both sides. Write A,B for the remaining sets, each of size ≥Q. Every q=a+b is an odd prime larger than Q for large N. For p≤Q let μ,ν denote the laws of a and −b modulo p for independent uniform choices. Write

    C_A(p)=p∑ μ²,    C_B(p)=p∑ ν²,    w_p=(log p)/p,
    E_p=p∑ (μ+ν−2/p)²=C_A(p)+C_B(p)−4.

The last equality uses disjoint supports. Define

    L_A=E_{a,a′} 1_{a≠a′} log(N/rad_Q(|a−a′|)),

with independent uniform inputs, diagonal contribution zero and rad_Q the product of distinct prime divisors ≤Q. Define L_B symmetrically. Directly counting the log divisors of each nonzero difference gives

    ∑_{p≤Q} w_p E_p + L_A + L_B ≤ .04 log N + O(1).               (1)

Indeed the sum for C_A alone is (1−1/|A|)log N−L_A+∑_{p≤Q}(log p)/|A|, and similarly for B. Use Chebyshev and ∑ w_p=.49 log N+O(1).

Give a triple (a,a′,p) with a≠a′ and odd prime p≤Q dividing a−a′ weight (log p)/|A|². Also include the triples with A and B exchanged, using their own normalization. Their total weight is

    2 log N − L_A − L_B + O(1).                                    (2)

## Conditional balance

Fix κ,γ≥0 with κ+2γ<1. At each odd p≤Q choose a list of O(p^κ) complex functions β on B, each bounded by one in magnitude. These lists can depend on the whole grid. Allow separate lists on A in the reverse direction. Call a triple bad if for some function on its list

    |E_{b∈B} β(b) (p/(a+b))| > p^(−γ),                              (3)

where parentheses denote a Legendre symbol. The test attaining the maximum may depend on both a and a′. The joint weight of bad triples in both directions is at most

    ∑_{p≤Q} w_p E_p + o(log N)
        ≤ .04 log N − L_A − L_B + o(log N).                          (4)

Consequently the weight passing all the tests is at least (1.96−o(1))log N, by subtracting (4) from (2). The loss from large factors or repetitions in the differences cancels in this subtraction. This is an aggregate statement. It does not assert balance for every fixed shift or even for every prime.

**Proof.** Let χ_p denote the Legendre symbol modulo p. Reciprocity expresses (p/(a+b)) as χ_p(a+b) times a sign depending only on p,a,b modulo 4. Enlarge the list by at most a factor four, multiplying each β by the sign as a function of b for each possible a modulo 4. Give the multiplier any unit value at unused parities.

For each resulting function put f_β(x)=E_b β(b)χ_p(x+b). The complete character identity gives

    ∑_{x mod p}|f_β(x)|²
        = p∑_{t mod p}|E_b β(b) 1_{b≡t}|² − |E_b β(b)|²
        ≤ C_B(p).

Indeed the inner product of the translates at b,b′ is p−1 when b≡b′ and −1 otherwise, the latter by summing the character of (x+b)/(x+b′). For M(x)=max_β |f_β(x)|, taken as zero for an empty list, this implies

    ∑ μ(x) M(x) ≪ p^((κ−1)/2) √(C_A(p) C_B(p)).

Put X={x in the support of μ with M(x)>p^(−γ)}. The bad triples at this p have weight at most w_p p∑_{x∈X} μ(x)², even counting the diagonal. Expand the square about 2/p to obtain

    p∑_{x∈X} μ(x)² ≤ p∑_{x∈supp μ} (μ(x)−2/p)²
                        + O(p^(γ+(κ−1)/2) √(C_A(p) C_B(p))).

The reversed calculation uses the support of b, which we reflect before adding. The two main terms together are ≤E_p by disjointness. The errors sum to o(log N) after weighting by w_p. Indeed ∑ w_p(C_A+C_B)=O(log N), the displayed exponent is negative and every fixed initial segment costs O(1) since C_A,C_B≤p. This proves (4).

## How much of the product is covered?

Let 0<θ<1/2 and 0<γ<1/2−θ. Except on triples of combined weight at most (4), we have simultaneously for **all** nonzero integers r with |r|≤p^θ

    |E_b (pr/(a+b))| ≤ p^(−γ).                                      (5)

Indeed for q=a+b the value (r/q) depends only on q modulo 8|r|, by factoring r and using quadratic reciprocity and the supplementary laws. For each r and each possible a modulo 8|r| put that function of b on the list, assigning arbitrary bounded values on unused residues. This costs O(p^(2θ)) functions, so κ=2θ works. In particular r may be chosen after seeing a−a′, including any signed subproduct of its factors within the bound. The estimate concerns an average over b with r fixed during that average.

## The remaining parity question

Fix a≠a′, set D=a′−a, q=a+b and q′=a′+b. The primes q and q′ are distinct. Define ε(n)=(n−1)/2 modulo 2 for odd n. Then

    (D/q) = (q′/q),       (−D/q′) = (q/q′),
    (D/q)(−D/q′) = (−1)^(ε(q)ε(q′)).                                 (6)

For each odd p dividing D the individual signs satisfy

    (p/q)(p/q′) = (−1)^(ε(p)(ε(q)+ε(q′))),

because q≡q′ modulo p. The factor 2 uses the supplementary law modulo 8. These equalities, including (6), hold for Jacobi symbols whenever q,q′ are coprime odd positive integers, without requiring primality. Thus the orientation constraint alone cannot distinguish prime values. For example q=9 and q′=25 satisfy it with D=16. The product fixes the relation between the signs, leaving their shared dependence on b unspecified.

For a given triple write D=s t² with s signed squarefree and t>0. If p divides s and |s/p|≤p^θ, (5) controls the full sign (D/q) at every passing triple because q is coprime to D. This small complementary factor cannot be assumed typical. Such a pair necessarily satisfies

    rad_Q(|D|) ≤ |s| t = √(|D| |s|) ≤ N^((1+.49(1+θ))/2).

Hence the sum of the two ordered-pair probabilities of admitting even one such p is at most

    (.04+o(1)) / ((1−.49(1+θ))/2)

by (1). This is at most .302+o(1) in total, with each parent normalized to mass one. The logarithmic triple weight and the ordered-pair probabilities are different measures.

## A two-row control with fixed full parity

There are actual integer rows a,a′ with a common B of size ⌈N^.49⌉ for which the Jacobi version of (5) holds even with θ=γ=1/2 at every odd prime dividing D, in both orientations, while both full signs in (6) are identically +1. The entries are composite. This tests only the inference from small products and reciprocity to long products, without the full population of rows or the joint avoidance hypothesis.

Take three distinct primes p₁,p₂,p₃ in [P,2P] for large P. Put N=⌊P^(10/3)⌋, D=8p₁p₂p₃, a=⌊N/8⌋ and a′=a+D. Choose q uniformly among integers in [N/4,N/2] with

    q≡1 mod 8,    q≡0 mod 3,    q+D≡0 mod 5,
    χ_{p₁}(q) χ_{p₂}(q) χ_{p₃}(q) = 1.

Then q and q′=q+D are coprime composites, both 1 modulo 8, and reciprocity gives the claimed full signs. Set b=q−a. All inputs are in [1,N] for large P.

To check the distribution, work first on the single progression modulo 120 given by the first three conditions. With χ=∏ χ_{p_i}, the last condition has indicator (1_{gcd(q,D)=1}+χ(q))/2. Its mean is 1/2+o(1), since the unit restriction removes O(1/P) and χ has complete-period mean zero with period O(P³)=o(N).

For either z=q or z=q′ and 0<|r|≤√(2P), the Jacobi test (p_i r/z) equals χ_{p_i}(q) times a bounded function of q modulo 8|r|. On multiplying by the indicator, we may replace the unit restriction by one at cost O(1/P) in the mean. We may also replace χ_{p_i}² by one at the same cost. The two resulting terms contain respectively one and two distinct p_j characters, with none of their primes dividing 120r. Each has complete-period mean zero by the Chinese remainder theorem, with period O(P^(5/2)) along the progression. Thus the conditional mean is O(1/P+P^(5/2)/N)=o(P^(−1/2)).

Take ⌈N^.49⌉ independent samples. The probability of a repeat is O(N^.98/N)=o(1). By Chebyshev and a union bound the probability that any of the O(√P) sample averages differs from its mean by more than 1/(3√P) is O(P^(3/2)/N^.49)=o(1). A successful sample gives the claimed B. Replacing the last condition by χ(q)=−1 produces both full signs −1 with the same bounds.

The missing step is a constraint on long products that uses the same two large integer parents across many different shifts. Neither balance of the short products nor the orientation identity alone fixes the average full sign over b.
