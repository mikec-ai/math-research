# Long-span adjacent double summand in A394957

For a collision with r=s=j−1 and i=j−d, write D=d−1, H=2^D and h=3j−n−1. For d≥100 every such collision satisfies

    h>H/(1000 d²),      n>H²/(1000 d²).

This leaves the large-row tail open. It gives a twofold improvement in the leading logarithmic bound on d over the estimate j≥H/2. It concerns one unbalanced family (a=d−1, c=1).

## Proof

Division by the coefficient at j−1 gives

    h/j = ∏_{k=1}^D (j−k)/(2j−h+k).

Here h>0 and h≤j−1 since 2j≤n. In fact h/j<1/2. Otherwise u=1−h/j is in (0,1/2] and the product shows (1−u)(1+u)^D<1, whereas already (1−u)(1+u)²=1+u(1−u−u²)>1. Consequently h/j≤(2/3)^D. Dropping the k corrections from the product gives j≥Hh(1−h/(2j))^D≥Hh/2.

Define coefficients e_m by the power series

    ∏_{k=1}^D (1−kx)/(1+(k−h)x/2) = ∑_{m≥0} e_m x^m.

Put M=D(h+d). Then |e_m|≤(2M)^m, by expanding the 2D series, bounding each coefficient of order l by (h+d)^l, and counting at most (2D)^m weak compositions. The collision says

    Hh = j+e₁+e₂/j+e₃/j²+⋯.

In particular e₁=D(h−3d/2)/2 lies in (1/4)ℤ. If h≤H/(1000d²), then 2M/j<1/2 and the tail from e₂ has magnitude at most

    8M²/j ≤ 16d²(h+2d+d²/h)/H < 1/4.

Thus Hh=j+e₁, and the remaining tail must vanish exactly.

For l≥1 put p_l=∑_{k=1}^D [ (−k)^l−((k−h)/2)^l ]. Logarithmic differentiation gives p₁=e₁, 2e₂=p₁²−p₂ and 6e₃=p₁³−3p₁p₂+2p₃. Summing the first two powers gives

    e₂ = Dd/8 [(h−3d/2+1)²−(d+2)/4].

For h≥3d this is at least Dd h²/64. For h<3d, if nonzero, its magnitude is at least Dd/32. Neither can be cancelled, because the remaining error in j times the tail is at most 16M³/j. For h≥3d this is at most 256 d³h²/H, and for h<3d it is at most 2048 d⁶/H. The comparisons hold already at d=100 and improve thereafter since H doubles at every step.

It remains to check e₂=0. Then v=h−3d/2=−1±√(d+2)/2 and p₂=p₁². Summing cubes about their mean gives

    3e₃ = p₃−p₁³
         = (D/8)[ (d+v)³+(d+v)d(d−2)/4−2D d²−D²v³ ].

For the positive branch v≤0.06d at d≥100 and the first two terms in brackets together are less than 1.5d³, whereas 2D d²≥1.98d³. For the negative branch d+v>0 and |v|³/d≥(1+√d/2)³/d≥2.16 since this last function is increasing for d≥100. Thus D²|v|³>2D d². In either case the bracket is nonzero. Since e₃ is in (1/8)ℤ, the remaining error in j² times the tail, at most 32M⁴/j≤16384d⁸/H, is <1/8. Thus the tail cannot vanish. This proves the h bound, and n≥2j≥Hh gives the n bound.
