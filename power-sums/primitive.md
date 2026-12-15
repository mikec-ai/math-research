# Erdős 1206(i) analytic route

Open. The quantitative issue is uniformity over varying ratios of pair sums. A linear result for one ratio or a finite family cannot settle the all-interval target.

## Exact local condition on a primitive collision

Consider positive integers a,b,c,d with a³+b³=c³+d³ and distinct unordered pairs. Divide by their common gcd, then put a+b=gA and c+d=gB, with A,B coprime. Equal A and B would give equal products by the cube identity and equal pairs, so A ≠ B. The elementary identity 4(a³+b³)=(a+b)((a+b)²+3(a−b)²) gives

    3A(a−b)² − 3B(c−d)² = (B³−A³)g².

For a prime p not dividing 6AB, if p divides a or b, then p cannot divide g. Indeed both a,b would be zero modulo p and the conic would imply c−d=0, hence c=d=0 modulo p, contradicting primitivity. Reducing the identity shows

    (3B(c−d))² = 3B(4A³−B³)g² mod p.

Consequently 3B(4A³−B³) must be a square modulo p, allowing zero. For p dividing c or d the swapped expression 3A(4B³−A³) must be a square. This supplies an exact inexpensive filter on any proposed primitive coordinates and pair-sum ratio. It does not apply before dividing the common gcd. Both integer discriminants are nonsquares: for instance if the first is square, take g=1, a=0, b=A and rational c,d with c+d=B and c−d=√(3B(4A³−B³))/(3B). This would give A³=c³+d³, impossible by Fermat's theorem for exponent three unless c or d vanishes, in which case A=B.

## Nonuniform selection criterion

Choose at least δN roots U_N. For each primitive collision e let H(e) be its largest root and write W_N(e) for the number of positive integers m≤N/H(e) such that all m e lie in U_N. If ∑ W_N(e) ≤ CN uniformly for a fixed C, then the finite target follows by independent thinning. Distinct nontrivial collisions have at least three distinct indices (two would force equal root multisets by linear independence of the difference from zero). At retention probability p=min(1,√(δ/(2C))) for positive C, expected survivors after deleting one index per retained collision are at least pδN−p³CN ≥ pδN/2. For C=0 use U_N itself.

The character tests above depend on A and B. No estimate for the weighted sum over all ratios has been proved. For any fixed finite collection of unequal ratios one can avoid all of them simply by restricting roots to a sufficiently narrow fixed relative interval. Thus a sieve estimate for only finitely many characters would not resolve the problem. The observed failure of the calculation is the loss of control of the prime restrictions as the ratio varies, not evidence for either truth value.

## Prior work

The earlier finite cube benchmarks are replication. See https://www.erdosproblemaday.com/report/1206 for exact results through at least 191 and https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/ for a sublinear construction. Neither is a proof of the requested positive-proportion statement.

## A second filter for all three pairings

For any prime p ≡ 2 mod 3, x²−xy+y² vanishes modulo p only if x=y=0 modulo p. Otherwise the ratio would yield a nontrivial cube root of unity, impossible (and p=2 is direct). Hence

    v_p(x³+y³) = v_p(x+y) + 2 min(v_p(x),v_p(y)).

Applying this to a primitive collision yields

    v_p(A) − v_p(B) = 2 min(v_p(c),v_p(d)) − 2 min(v_p(a),v_p(b)).

Only one minimum can be positive. In particular if p divides A it occurs to exactly twice the common exponent in c,d and, as p divides c+d=gB, also divides g. Each of A,B is therefore a norm in the Eisenstein integers. Replacing (a,b,c,d) by (a,−c,d,−b) and (a,−d,c,−b) gives the same constraints on signed differences after taking absolute values. The common-factor exception prevents reducing the argument to pairwise coprime coordinates without proof.
