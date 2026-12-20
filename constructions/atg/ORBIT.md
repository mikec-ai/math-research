# A three-by-three minor excludes integral lifts of two edge pairings

**Update.** The [general theorem](LIFTS.md) now treats grouped tensor powers at every modulus, auxiliary tensors and orbit closures. This note records the simpler single-copy argument.

[One-page review note](ORBIT.pdf) · [Reviewer guide](ORBIT-REVIEW.md) · [Lean source](Orbit.lean)

**Statement.** For $q\ge 2$, the four-leg rational orbit of $W_q$ contains an integral tensor congruent to $X_q$ modulo two **if and only if $q=2$**.

[Eto, Remark C.16, p. 62](https://hexagonmath.org/pdf/2612.04265v1#page=62) obtains nonexistence for $q\ge 11$ using a modular flat and records that an algebraic proof was unknown to the author. We give an elementary argument for every $q\ge 3$. It uses no geometric functional. The binary example is [Eto's Remark 7.14, p. 36](https://hexagonmath.org/pdf/2612.04265v1#page=36).

## Set-up

Take the legs in order $a,a',b,b'$. Use the standard basis and let

$$
W_m=\sum_{i,j=1}^m (e_i\otimes e_j\otimes e_i\otimes e_j
                         +e_i\otimes e_j\otimes e_j\otimes e_i),\qquad
X_n=\sum_{i,j=1}^n e_i\otimes e_i\otimes e_j\otimes e_j.
$$

In particular the two summands in $W_m$ both count when $i=j$. An integral lift has integer coefficients $U_{abcd}$ with $U_{abcd}\equiv [a=b][c=d]\pmod 2$, where the four subscripts refer to the four legs in the stated order.

## Proof

Allow any four rational $n\times m$ matrices $A,B,C,D$. Suppose $U=(A\otimes B\otimes C\otimes D)W_m$ is integral. Fix an output letter $s$ on both of the first two legs. The remaining matrix is

$$
U_{sscd}=
\left(\sum_i A_{si} C_{ci}\right)\left(\sum_j B_{sj}D_{dj}\right)
+\left(\sum_i A_{si}D_{di}\right)\left(\sum_j B_{sj}C_{cj}\right).
$$

Each term is an outer product, so every three-by-three minor vanishes over the rationals. If $n\ge3$ and $U\equiv X_n\bmod 2$, the first three rows and columns give an integer minor congruent to $\det I_3=1\bmod 2$. This contradicts vanishing. Only the **integer output** is reduced modulo two. Denominators in the four maps are unrestricted.

Take $m=n=q$ to obtain the negative orbit statement. At $q=2$ exchange the two letters on the second and fourth legs. The result in binary notation is $X_2+2e_{0101}+2e_{1010}$. Both changes of basis are involutions. This proves the assertion.

The equations given by vanishing minors are polynomial in the output coefficients. Thus the same obstruction applies to the Zariski closure of the four-leg orbit. This last observation is a separate corollary.

## Check and scope

[Orbit.lean](Orbit.lean) defines the coefficients of W and the four separate matrix actions. `EdgePairs.expansion` checks the coordinate expansion. `EdgePairs.obstruction` allows arbitrary input size and rectangular maps. `EdgePairs.classification` proves the equivalence for the rational orbit using two-sided inverses, including the binary witness. The closure corollary is separate and is given only in prose.

Run `bash constructions/atg/check-orbit.sh` with Git, Bash and elan installed. The [reviewer guide](ORBIT-REVIEW.md) also gives instructions for an existing Mathlib checkout. The [verification log](verification.txt) includes all seven axiom reports. Internal readers compared the definitions to the manuscript. These checks do not establish priority.

**Limits.** This answers the algebraic-proof question in the last paragraph of C.16. The lower bound with relabelling earlier in that remark, the value of $W'_2$ for arbitrary flats and the general lifting question in Problem 7.13 remain separate. In particular, the proof concerns one copy of $W_m$. A product covector on the grouped legs of a power need not factor across copies.
