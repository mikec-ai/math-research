"""Certify the conditional boundary energy bound with the R4 step density."""
from fractions import Fraction as F
from packing_r4 import witness, certify

w = witness(65536)
m = len(w)
# First and second raw moments of the step density on [0,1].
mean = F(sum((2*i+1)*x for i,x in enumerate(w)), 2*m*sum(w))
second = F(sum((3*i*i+3*i+1)*x for i,x in enumerate(w)), 3*m*m*sum(w))
v0 = second - mean**2
lo, hi, r = map(F, ('0.57463960', '0.574643', '0.00163'))
e = certify(w,64)[0]
assert lo <= e < hi and e-lo < r*r
v = F('0.1245')
assert v0 < v and r*r*F(2,45) < (v-v0)**2
# Project P on the exterior onto 1 and x^2-13/12.
l, h = F(1,2), F(3,2)
a = (h**3-l**3)/3
s = 2*((h**5-l**5)/5-a*a)
d = a-hi-3*v
assert a == F(13,12) and d > 0
mass = lo**2+(1-hi)**2/2+d*d/s
assert 2-2*mass/hi < F('0.4421') < F(4,9)
print('R5 conditional residual energy < 0.4421 < 4/9')
