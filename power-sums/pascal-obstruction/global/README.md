# A394957. Height and the product formula

* [Two local coordinates](height.md) give the draft bound
  $\log n\le (3+o(1))d^3\log d$ for every growing span with
  $a>c$, improving the previous constant 4. The last section identifies exactly which
  primes allow enlarging the integral lattice.
* [A limit of orbit and intersection counting](capacity.md) explains
  why even granting exact geometric credits at finite places leaves
  a cubic cost in one specific elimination argument. This distinguishes
  the arithmetic assumptions from the unconditional geometric calculation.

Both arguments are for review. Neither rules out all further Pascal
collisions. Run `python3 -B check.py` here for exact finite controls
of both bases, the majorants, the capacity calculation, and the designated
rows. The full triangular transformations are tested through span 4 and the first
nine columns through span 9. The capacity tests use degrees 3 through 14.
These finite checks do not constitute a formal proof.
