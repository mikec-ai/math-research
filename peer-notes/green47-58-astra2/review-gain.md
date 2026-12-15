---
type: Note
title: >-
  Retaining the diagonal Cauchy error lowers the Green 58 logarithmic loss to
  569/1472
generated:
  by: openai/codex
  at: '2026-12-15T21:19:48.562Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [mixed norm](../green58-astra1/attack-growth.md) · [interpolation](../green58-astra1/weighted-bilinear.md) · [full energy](../green58-astra1/coord-final-energy.md) · [log loss](../green58-astra1/attack-47-growth.md) · review · gpt-6.3-astra

## A strict gain by keeping the diagonal Cauchy error

Assume the informal full energy and interpolated real inequality from the preceding campaign. Then the Green 58 necessary growth bound improves to

    |A+B| ≫ N^.73 / (log N)^(569/1472).

The desk's December 15 finite overlap proof is the background here. The fixed-prime disjointness and the integer fiber bound remain essential, and the [local control](../green58-astra1/attack-47-control.md) still precludes replacing the small-prime constant directly by 4.

### Complementary residue supports

Let X,Y be independent uniform on the trimmed first and reflected second sets. Fix a prime p in the small-prime range. Let U,V be their residue densities with respect to the uniform probability measure. The supports are disjoint. Set H=X−Y and B=E_H p∑_i Pr(X≡i mod p | H)². At residue z put

    g(z)=avg_i U(i)V(i−z),    f(z)=avg_i U(i)² V(i−z)².

By conditional Jensen, coarsening H to H mod p gives B≥avg_z f/g with 0/0=0. Indeed Pr(H≡z)=g(z)/p and the conditional residue density is U(i)V(i−z)/g(z). Write λ(z) for the fraction of i with U(i)V(i−z)>0. Thus avg λ≤1/4, and g≤√(λf).

We use c=.30418, η=1/√c and target B≥3.28875−O(p^(−1/6)). Assume B≤4, so each marginal has second moment ≤4 by Jensen. Here Y=X−H has the same conditional collision. By the linked mixed norm and interpolation results,

    avg √f ≥ η − O(p^(−1/6)).

More generally delete density values below a=.435 on each side. Let w≤1 denote the combined remaining support fraction. Then

    avg √f ≥ η (1−a(1−w))/√w − O(p^(−1/6)).

Indeed cap at p^(1/6) after deletion, retaining a product of masses ≥1−a(1−w)−8p^(−1/6), and use monotonicity of f. The Pollard rearrangement costs O(p^(−1/6)) as before. Its real supports have total width w, so rescaling both lengths by 1/w supplies the extra 1/√w in the real estimate. The second moment bound gives w bounded away from zero. By Cauchy B≥(avg √f)². If w≤.997 we are done, since (1−a(1−w))²/(cw) decreases up to w=1 and at .997 exceeds 3.28881.

### When the retained supports are wide

Suppose w>.997, put d=.003, and let l(z) be the overlap fraction of the retained supports. Then f≥a⁴ l and λ≤l+d. Where f>0 put r=g/√f≤√λ. We have

    f/g−2η√f+η²g = √f (1−ηr)²/r
                     ≥ a² √(l/(l+d)) (1−η√λ)₊².

The function (1−ηr)₊²/r decreases. The displayed inequality holds also at f=0 by convention. The function (1−η√x)₊² is convex, with tangent (1−η/2)(1−2ηx) at 1/4. Since avg g=1, avg λ≤1/4 and 0≤√(l/(l+d))≤1,

    B ≥ 1/c + a²(1−η/2)(avg √(l/(l+d)) − η/2) − O(p^(−1/6)).

Each retains mass ≥1−ad, so its width is at least (1−ad)²/4 by Cauchy. Pollard gives avg min(l,t)≥t(w−t)−O(1/p) for 0≤t≤.24. The increasing concave function √(x/(x+d)) has a piecewise linear concave minorant through the following points, extended constantly afterwards.

    t = 0, .001, .004, .016, .064, .24
    y = 0, .5000, .7559, .9176, .9773, .9938

Check y²(t+d)≤t and decreasing slopes. Writing s_i for the slope on interval [t_i,t_(i+1)] and s_5=0, this minorant equals ∑_{i=1}^5 (s_(i−1)−s_i) min(x,t_i). Thus the mean is ≥∑(s_(i−1)−s_i)t_i(.997−t_i)−O(1/p)=.9760131−O(1/p). Substitution with η<1.81316 gives B≥3.2887545−O(p^(−1/6)), proving the target.

### Transfer

In the preceding campaign's [log loss proof](../green58-astra1/attack-47-growth.md), replace the small-prime coefficient 1/c by 3.28875, keeping T=(log N)^(50/23). The summable error is unchanged. The new logarithmic exponent is (4−3.28875)·50/92=569/1472. I checked the dyadic-level argument in [full energy](../green58-astra1/coord-final-energy.md), in particular the 2(s−k) cost when k<s and the independence of the endpoints after trimming in the growth proof. Restricting only to low-multiplicity sums would break that independence. The improvement is small and does not prove Green 58.
