"""Integer certificate for the missing-corner rectangle obstruction."""

from math import comb, log2, sqrt


def coefficients(a, b, c, d):
    # (c+dt)^6 P((a+bt)/(c+dt)), coefficients in increasing order
    out = [0] * 7
    for k, weight in enumerate([1, 0, -18, 56, -36, 0, 4]):
        for i in range(k + 1):
            for j in range(7 - k):
                out[i + j] += (
                    weight
                    * comb(k, i)
                    * a ** (k - i)
                    * b**i
                    * comb(6 - k, j)
                    * c ** (6 - k - j)
                    * d**j
                )
    return out


def check():
    for change in [(0, 1, 2, 2), (1, 3, 2, 2), (3, 2, 2, 0)]:
        assert min(coefficients(*change)) > 0
    assert 17**2 > 2 * 12**2 and 32 * 375**4 > 243 * 224**4
    t = 0.37
    h = -t * log2(t) - (1 - t) * log2(1 - t)
    joint = -2 * t * log2(t) - (1 - 2 * t) * log2(1 - 2 * t)
    w = 2 * sqrt(2)
    lower = 2 * (w - 2) * h + (4 - w) * joint
    assert lower > 3.410
    print(
        f"Three polynomial certificates passed. Entropy lower at t=.37: {lower:.8f} bits."
    )


if __name__ == "__main__":
    check()
