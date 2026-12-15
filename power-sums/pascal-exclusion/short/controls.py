"""Independent finite sign and cancellation checks for the offset identities."""
from math import comb, prod


def fall(x, r):
    return prod(range(x-r+1, x+1))


def main():
    if not __debug__:
        raise SystemExit("Enable assertions")
    cases = seams = reversed_signs = 0
    for n in range(8, 90):
        for j in sorted({n//2, n//2-1, (n+2)//3}):
            for d in range(3, min(j, 12)+1):
                for r in [2, 3]:
                    q = n+r+1
                    for a in range(d+1):
                        direct = fall(j, a)*fall(n-j+d, d-a)
                        shifted = fall(j, d-r)*fall(j-a+r, r)
                        assert (direct - (-1)**(d-a)*shifted) % q == 0
                        reversed_signs += (direct + (-1)**(d-a)*shifted) % q != 0
                        cases += 1
                        if r == 3 and n-2*j in (0, 2):
                            # The potentially cancelled factor vanishes modulo q/2.
                            assert fall(j+r, r) % (q//2) == 0
                            seams += 1
    assert reversed_signs and seams
    print(f"Offset identities checked in {cases} cases including {seams} near the center.")
    print(f"Reversing the sign fails in {reversed_signs} cases.")

    # Known true cases, including each type of repeated inner index.
    for n, j, d, b, c in [(6, 3, 3, 2, 1), (7, 3, 2, 1, 1),
                          (19, 7, 3, 1, 1), (52, 21, 5, 2, 1)]:
        assert comb(n, j) + comb(n, j-d) == comb(n, j-b) + comb(n, j-c)
        if b+c == d:
            assert (n-2*j+2)**2 <= n+2
    # The 311 residual genuinely vanishes at the row 19 witness.
    n, t = 19, 5
    assert (n*n+10*n-t*t-4*n*t-6*t)*(t+7) == 72*n+24
    print("Known witnesses at rows 6, 7, 19 and 52 retained.")


if __name__ == "__main__":
    main()
