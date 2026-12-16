"""Exact transport and division controls with polynomial identity tests by evaluation."""
from functools import cache
from math import prod


def assignment(cost):
    """Unit matching after duplicating columns by their degrees."""
    d = len(cost)

    @cache
    def score(mask):
        h = mask.bit_count()
        if h == d:
            return 0
        return min(cost[h][j] + score(mask | 1 << j)
                   for j in range(d) if not mask & (1 << j))

    return score(0)


def ff(x, r):
    return prod(x-i for i in range(r))


def test(d, b, c):
    # Omit the last row and the first column. The dual potentials
    # are u=(1,...,1,0), k=(1,0,...,0). All other costs are one.
    a = d-b
    cost = [[int(h < d-1 and j != 0) for j in range(d)] for h in range(d)]
    assert assignment(cost) == d-2
    # Degree in either variable is at most d. A (d+1)-square suffices.
    for x in range(d+1):
        for y in range(d+1):
            f = ff(x, d)+ff(y, d)-ff(x, b)*ff(y, a)-ff(x, c)*ff(y, d-c)
            last = ff(x, b)+ff(x, c)*ff(y-a, b-c)-ff(y-a, b)
            columns = ff(y-1, a-1)*last
            rows = ff(x, d-1)
            p = columns+rows
            row = x-d+1
            q = row+y
            # The witness E=x-d+1 is a unit on each retained row.
            assert row*p-columns*q == f
            # Elimination recovers Q=x-d+1+y of degree one.
            assert rows*q-y*p == f
            if x == y == 0:
                # An extra charge for y on row zero would require P(0,0)=0.
                assert f == 0 and p != 0
            if b == c == 1 and x == y:
                assert f == -2*(d-1)*rows
    if b == c == 1:
        diag = [[int(h < d-1 and h != j) for j in range(d)] for h in range(d)]
        assert sum(map(sum, diag)) - d*(d-2) == 1
        assert assignment(diag) == 0


if __name__ == "__main__":
    cases = [(d, b, c) for d in range(3, 12) for b in range(1, d)
             for c in range(1, min(d-b, b+1))]
    for args in cases:
        test(*args)
    print(f"Transport: {len(cases)} shapes, 9 false uniform wins, "
          "nonconstant quotient and failed extra charge checked.")
