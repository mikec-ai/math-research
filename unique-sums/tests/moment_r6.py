"""Rational degree-six checks for the conditional equality process."""
from fractions import Fraction as F
from packing_r4 import gram, witness


def coarse_integrals(ws):
    assert ws == ws[::-1] and len(ws) % 2 == 0
    k = len(ws)//2
    # q1*q1 is linear with these knot values up to a common factor.
    s = ([0]+gram(ws)+[0])[k:3*k+1]
    assert s == s[::-1]
    total = sum(ws)**3
    A1 = F(k*sum(h*(a+b) for h,a,b in zip(ws,s,s[1:])), 2*total)
    B1 = F(sum(h*((6*i*i+4*i+1)*a+(6*i*i+8*i+3)*b)
               for i,(h,a,b) in enumerate(zip(ws,s,s[1:]),-k)), 12*k*total)
    return A1, B1


def bounds(n=65536, k=4096):
    w = witness(n)
    t = [0] + gram(w) + [0]
    m = sum(w)**2
    assert n % k == 0 and t == t[::-1]
    cells = list(zip(t,t[1:]))
    p = [a*a+a*b+b*b for a,b in cells]
    e = F(n*sum(p),3*m*m)
    lo, hi, rad = map(F, ('0.57463960', '0.574643','0.00163'))
    assert lo < e < hi and e-lo < rad**2
    mean = F(sum((2*i+1)*x for i,x in enumerate(w)), 2*n*sum(w))
    v0 = F(sum((3*i*i+3*i+1)*x for i,x in enumerate(w)), 3*n*n*sum(w)) - mean**2
    vmin,vmax=map(F,('0.1237','0.1245'))
    assert vmin < v0 < vmax and rad**2*F(2,45) < min(v0-vmin,vmax-v0)**2
    rho = F('0.311')
    z2 = F(sum(max(i*i,(i+1)**2)*x for i,x in enumerate(p,-n)),3*n*m*m)
    assert z2 < (rho-rad)**2
    # L1 loss on averaging q0 within each coarse cell.
    d = n//k
    ws = [sum(a+b for a,b in cells[i:i+d]) for i in range(0,2*n,d)]
    assert sum(ws)==2*m and ws == ws[::-1]
    l1 = F(sum(abs(2*d*a-ws[i//d])+abs(2*d*b-ws[i//d]) for i,(a,b) in enumerate(cells)), 4*m*d)
    A1, B1 = coarse_integrals(ws)
    # Mixed convolutions are in [0,hi]. Pair with zero-mass errors.
    err = 3*hi*(F('.708')*rad+l1/2)
    assert 2*F('.708')**2>1
    Amax = (A1+err)/lo
    Amin = (A1-err)/hi
    Bmin = (B1-err)/(8*vmax*hi)
    Cmax = rho**2/(4*vmin*lo)
    assert F('.781') < Amin < Amax < F('.78881')
    assert Bmin > F('.14695') and Cmax < F('.34017')
    return Amin,Amax,Bmin,Cmax


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    # Uniform density on [-1,1] has convolution (2-|x|)/4 there.
    for k in (1,2,7,16):
        assert coarse_integrals([1]*(2*k)) == (F(3,8), F(5,48))
    lo, hi, b, c = bounds()
    a, t = F(4,5), F(3,20)
    num = a*a + 2*a + 3 - 2*hi + 4*t*b + t*t*(1-2*c)
    den = a*a + 1 + t*t
    eps = F(22,7)/10000
    assert num - (8*t + 8*t*t)*eps > F('2.26') * den
    print("Two-site obstruction to squared cap 2.26 at separations in (0,1/10000]")
    assert F('2.25') - F('.05') - t / F('.1237') > 0
    for level, prob in [('2.25', '0.00062'), ('2.26', '0.000018')]:
        assert num - F(level)*den > (4-F(level))*F('3.95')**2*F(prob)
        print(f"Certified conditional Pr(U > {level}) > {prob}")
    # Both one-site endpoint measures have first two moments 1 and 2.
    laws = [[(0,F(1,2)),(2,F(1,2))], [(F(1,5), F(25,41)),(F(9,4), F(16,41))]]
    for law, target in zip(laws,(4,F('4.45'))):
        assert [sum(p*x**j for x,p in law) for j in range(4)] == [1,1,2,target]
    assert 4 < 6 - 2*hi < 6 - 2*lo < F('4.45')
    # Single-cap determinant tests at the adverse endpoint.
    d, alpha = F(2,3), F(7,9)
    for gamma, lam in [(F(8,5),2),(F(1),1)]:
        assert d > gamma*(1-alpha)
        assert d*(d-gamma) + lam*(d-gamma+gamma*alpha) >= 0
    y = F(5,3)
    assert (1-y)**2 == 4*(y*y-y-1)
    print("One-site control at 9/4 and localizer inequalities at 8/3 checked")
