# Finiteness in the range $t\le C d^2$

Fix $C>0$. Suppose infinitely many collisions in this range. By [the preliminary estimates](README.md), $d\to\infty$, $j\asymp n$, $n\ll_C d^6$ and $t/n\ll_C(\log d)/\sqrt d$. We prove that the number $M$ of distinct primes $p>d$ dividing terms from both intervals is $o(d)$, contradicting (2). Constants may depend on $C$. This proof does not use the separate cube-root span estimate.

## 1. Two ends and a middle range

Fix a large constant $A$. Primes $p\le Ad$ contribute $o_A(d)$ by Chebyshev's bound. Every remaining prime divides $t+h+k+1$ for some $0\le h,k<d$. In particular $t>(A-2)d$ if any remain. Those with $p\ge t/A$ obey
$$
 t<qp\le t+2d,\qquad 1\le q\le 2A
$$
for an integer $q$. For each of these finitely many $q$ the possible primes occupy an interval of length $O(d)$ and contribute $o(d)$ uniformly in its location. Indeed sieve by any fixed finite set of small primes. The surviving proportion is at most the product of $1-1/p$ over that set plus $o(1)$ by periodicity. The products tend to zero by comparison with the harmonic series.

For the remaining primes use dyadic blocks $[P,2P)$ starting at $Ad$ with $P<t/A$. Write
$$
 Q=t/P,\qquad L=d/Q,\qquad \rho=\min(P/d,Q),\qquad R=\lfloor \rho^{1/1000}\rfloor .
$$
Here $Q$ is a real scale, and we use lowercase $q$ for an integer. We have $\rho\ge A$, $L\gg_C \rho$ and $Q L=d$. Take $A$ sufficiently large. We claim **at most $O_C(d/R)$ common divisors in the block**, counting all integers $m$ dividing an individual factor on each side, regardless of primality. Such $m$ must satisfy
$$
 t<qm\le t+2d,\quad q\asymp Q,\qquad \|j/m\|\le d/P\le R^{-1000}. \tag{5}
$$
Thus for each $q$, $m$ lies in an interval of length $O(L)$ inside $[P,2P)$.

## 2. A local test by determinants

Let $k$ be the least positive integer with $\lambda=j/P^{k+1}\le R^{-100}$. It exists with $k\le7$, since $j\ll_C d^6$, $P\ge d$ and $R^{100}\le(P/d)^{1/10}$.

If $k=1$ count the possible cofactors. With $um=j-h$ and $vm=t+1+h+l$, we have $v\ll t/P$, $u\asymp n/P$, $|u-vj/t|\ll nd/(tP)$. Given $u$, there are at most $1+O(dP/n)$ choices of $m$. Thus the count is
$$
 \ll t/P+nd/P^2+td/n+d^2/P\ll_C d/R.
$$
Here $t\le Cd^2$, $n/P^2\le3R^{-100}$, and $t/n\ll_C(\log d)/\sqrt d$ with $R\ll_C d^{1/1000}$.

Take $k\ge2$ and $F=j/P^k>R^{-100}$. First suppose $F\ge Q R^{-120}$. Then
$$
 \lambda L^k\ge R^{-120} QL^2/P=R^{-120}d^2/t\ge R^{-120}/C
$$
using $L\ge1$. Choose
$$
 s=\max(1,\lfloor(R^{-200}/\lambda)^{1/k}\rfloor).
$$
We have $2^{-k}R^{-200}\le\lambda s^k\le R^{-100}$ and $sR\ll_C L$. The latter follows from $R\ll_C L$ and $s\le1+C^{1/k}L R^{-80/k}$.

Fix $q$. Split the integers in its interval into residue classes modulo $s$ and then into chunks of at most $R$ consecutive positions in each class. There are $O(L/R+s)=O_C(L/R)$ chunks. If a chunk contains $k+1$ hits, write them as $m_i=m_0'+s v_i$ with $0\le v_0<\cdots<v_k<R$. Form the determinant with rows
$$
 (1,v_i,\ldots,v_i^{k-1},j/m_i).
$$
Its absolute value is exactly
$$
 V\,\frac{j s^k}{\prod_{i=0}^k m_i},
 \qquad V=\prod_{i<l}(v_l-v_i).
$$
For example, multiply row $i$ by $m_i$, move the final column to the front and use the triangular change from monomials to $1,(m_0'+s v),\ldots,v^{k-1}(m_0'+s v)$. This gives the Vandermonde determinant times $j s^k$, up to sign.

Since $1\le V\le R^{28}$, the absolute value is $\gg R^{-200}$ and $\ll R^{-72}$. Replacing the last column by nearest integers changes the determinant by $O(R^{28-1000})$ by (5) and expansion in minors. We obtain a nonzero integer of absolute value below 1, impossible for large $R$. Each chunk has at most $k$ hits. Summing over $O(Q)$ choices of $q$ gives the required $O_C(d/R)$.

## 3. When the previous derivative varies slowly

It remains that $R^{-100}<F<Q R^{-120}$. Put $r=k-1$. Use consecutive chunks of at most $R$ integers for each $q$, now with step 1. A chunk with $r+1$ hits gives the same determinant identity of order $r$, hence
$$
 \left\|V\,\frac{j}{\prod_{i=0}^r m_i}\right\|\ll R^{28-1000},\qquad
 1\le V\le R^{28}.
$$
Since all $m_i=(t/q)(1+O(d/t))$, it follows that
$$
 \left\|Vj(q/t)^k\right\|\ll R^{28-1000}+R^{28} Fd/t\ll R^{-972}.
$$
Indeed $d/t=(d/P)/Q\le R^{-1000}/Q$ and $F<Q R^{-120}$.

For each fixed $V$, the real function $Vj(q/t)^k$ over $q\asymp Q$ has size comparable to $VF$ and derivative comparable to $VF/Q$. Thus the count of integer $q$ satisfying the last inequality is
$$
 \ll (1+VF)\left(1+\frac{Q R^{-972}}{VF}\right).
$$
The first factor bounds the number of possible nearest integers. The second bounds the number of grid points in the inverse image of each small interval. Summing over the at most $R^{28}$ choices of $V$ gives $O(Q/R)$ exceptional $q$. In detail, after division by $Q$ the sum is at most a constant times
$$
 R^{28}/Q + R^{56}F/Q+ R^{28-972}(1+1/F)\ll 1/R.
$$
Each exceptional $q$ allows $O(L)$ integers. For every other $q$ each chunk has at most $r$ hits, giving $O(L/R)$ per $q$. This again gives $O_C(d/R)$.

## 4. Summation

Over these dyadic blocks,
$$
 \sum_P\frac{1}{R}\ll
 \sum_P\big((d/P)^{1/1000}+(P/t)^{1/1000}\big)\ll A^{-1/1000}.
$$
Combining the middle and end ranges gives $\limsup M/d\ll_C A^{-1/1000}$ for every sufficiently large fixed $A$. Letting $A$ grow contradicts (2).

The constants are intentionally coarse. This is a finiteness argument and does not supply a usable numerical cutoff.
