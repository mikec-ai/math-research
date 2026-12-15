"""Rational upper sums for the composite integral in symmetric2.md."""
from fractions import Fraction as F
from math import factorial

w = F(512,1000)
if w + sum((-w)**i/factorial(i) for i in range(8)) - 1 <= F(1,9):
    raise ArithmeticError("reciprocal mass threshold")
if (8*w + F(4,9))*F(88,100) >= 4:
    raise ArithmeticError("second moment")
N = 1200
total = 0
for i in range(N//5,N//2):
    u, v = F(i,N), F(i+1,N)
    if i < N//4:
        top = 2
    elif i < N//3:
        # log z = 2 atanh(t), t=(z-1)/(z+1) in [0,1/3].
        t = (1-3*u)/(1-u)
        top = 1 + 2*(t+t**3/3+t**5/(5*(1-t*t)))
    else:
        top = 1
    total += max(0, top/(1-v) - F(24,5)*(1-2*v))/i
if total >= F(363,1000) or F(363,1000)+(F(24,5)-F(88,100))/9 >= F(4,5):
    raise ArithmeticError("upper integral")
print("Certified upper integral < 0.363 and final coefficient < 1.80 in the small T case.")
