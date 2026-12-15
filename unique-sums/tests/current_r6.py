"""Rational checks for the phase commutator and real zero restrictions."""
from fractions import Fraction as F
from packing_r4 import gram, witness
from poles import add, mul, product, value


def profile_moments(n):
    w = witness(n)
    c = [0] + gram(w) + [0]
    total = sum(w)**2
    energy = F(n*sum(a*a+a*b+b*b for a,b in zip(c,c[1:])), 3*total**2)
    # Integrate |x|^j against the linear interpolant of the autocorrelation.
    def moment(j):
        num = c[n]+sum(c[n+i]*((i+1)**(j+2)-2*i**(j+2)+(i-1)**(j+2))
                      for i in range(1,n+1))
        return F(2*num,(j+1)*(j+2)*total*n**j)
    return energy, [moment(j) for j in range(1,5)]


def certify():
    energy, moments = profile_moments(262144)
    radius = F('0.00082')
    assert 0 <= energy-F('0.57463960') < radius**2
    endpoints = [('0.40370','0.40439'), ('0.24793','0.24864'),
                 ('0.17802','0.17868'), ('0.13860','0.13923')]
    for j,(m,(lo,hi)) in enumerate(zip(moments,endpoints),1):
        assert min(m-F(lo),F(hi)-m)>0
        assert min(m-F(lo),F(hi)-m)**2 > radius**2*(F(2,2*j+1)-F(2,(j+1)**2))

    d, dmax = map(F,endpoints[0])
    v, vmax = [F(x)/2 for x in endpoints[1]]
    d3 = F(endpoints[2][1])
    fourth = (F(endpoints[3][0])-6*vmax**2)/2
    h = (F(1,4)-vmax)/4-(F(1,16)-fourth)/2
    assert h > 0
    a = d/4-F(1,12)+60*h*h
    offset = v*d-d3/3
    assert a > -offset > 0
    z = (a+offset)**2/a
    t = F('0.00244')
    mmax = (F(endpoints[3][1])-6*v*v)/2
    assert mmax < F(1,16)
    a4 = F(1,160)-F(3,2)*(F(1,16)-mmax)**2
    residual = a4-a/8+dmax/256
    assert z > F("0.01020") > F(35,16)*t
    assert (z-F(35,16)*t)**2 > 4*residual*t > 0
    assert d/4+t/16 > F('0.101077')
    assert d/4 < F('0.101')  # The profile enclosure alone misses this target.
    print('Conditional lower bounds for gradient energy and leakage',float(z),float(t))
    print('Conditional unmatched intensity exceeds 0.101077')

    # At the real zero of the mixed three-tone control (period two),
    # A = -(Lambda U)/2, B = |X prime/(2 pi)|^2, H = |R_+|^2.
    x = {-1:(0,1), 0:(1,0), 1:(1,-1)}
    u = product(x,{-j:a for j,a in x.items()})
    assert value({j+1:a for j,a in x.items()},(-1,0)) == (0,0)
    def sign(j):
        return -1 if j%2 else 1
    def rational(y):
        assert y[1] == 0
        return y[0]
    A = -F(2,5)*sum(F(abs(j),4)*sign(j)*rational(a) for j,a in u.items())
    derivative = add(*(mul((j*sign(j),0),a) for j,a in x.items()))
    B = F(2,5)*rational(mul(derivative,derivative))/4
    u[0] = add(u[0],(-5,0))
    exterior = value({j:a for j,a in product(u,x).items() if j>0},(-1,0))
    H = F(2,5)**3*rational(mul(exterior,exterior))
    assert (A,B,H) == (F(3,5),F(1,2),F(8,25))
    assert B*H == F(4,9)*A*A
    assert A/9 <= B <= A
    assert B*H != A*A


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled')
    assert profile_moments(1) == (F(2,3),[F(2,(j+1)*(j+2)) for j in range(1,5)])
    certify()
