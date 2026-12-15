"""Exact upper bound on the simplex series in smooth4.md."""
from math import comb, factorial
from fractions import Fraction as F

total = F(0)
for n in range(3, 15):
    v = sum(F((1+k%2)*comb(2*k,k), factorial(k)*factorial(n-k))
            for k in range(n+1))
    total += F(2*(2**n-1), n*(n+1)*4**n)*v
# nth summand < 4(5/2)^n/n!, successive ratios at most 5/32 for n >=15
bound = total + 4 * F(5,2)**15 / factorial(15) / (1-F(5,32))
if bound >= F(32,100):
    raise ArithmeticError(bound)
print("Simplex bound < 0.32")
