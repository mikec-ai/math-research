# Combining the two teams' bounds

This calculation is contingent on the [seven and eight prime product argument](https://github.com/mikec-ai/math-research/blob/0c31df33e988370dd1def3f5328ed7117139536b/peer-notes/green47-58-astra4/attack-tensor.md). It improves the **sumset** conclusion only. The [energy estimate](level-energy.md) uses a different conditioning argument.

Use the [grid bound](cubic-moment.md) in the linked proof. Its smaller-energy parent is the one squared in the mixed cubic moment. Trimming decreases the numerator, and normalization costs only a subpower. In the notation there, with an assumed sumset exponent z just below z₀, this gives

    ‖D*D‖_HS² ≤ N^(2z−1.450+o(1)).

Take z₀=469/600, d=73/1750 and k=1157/42000. Write b_j=jd. Both prime products lie below exponent .49, so the repeated-factor bound applies. Also 0<k<d. For eight factors the large-mode inequality would require

    2b₈ ≤ 2z−1.450 + max(b₈+8k,4b₈−z).

The right side increases strictly and equals the left side at z₀. For seven factors b₇=.292>z₀−.49, so the repeated-factor error in the small-mode estimate is negligible. That estimate requires

    .49−z/2 ≤ max((3b₇−.49−7k)/2,b₇−7k) = .49−z₀/2.

Thus both cases fail for z<z₀, giving |A+B|≥N^(469/600−o(1)) if the product proof holds. This remains well below what would rule out a prime sumset by counting.
