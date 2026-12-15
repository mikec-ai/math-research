"""Exact certificates for periodic-r6.md. Run with assertions, Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from math import comb

from packing_r4 import gram, witness


def splines(w):
    # Hat coefficients c/s and cubic spline coefficients C/s^2.
    n = len(w)
    assert n >= 4
    w = [x+y for x,y in zip(w,w[::-1])]
    s = sum(w)**2
    c = gram(w)
    C = gram(c)
    assert sum(c) == s and sum(C) == s*s
    q = [0] + c + [0]
    e = F(n*sum(a*a+a*b+b*b for a,b in zip(q, q[1:])), 3*s*s)
    d = F(sum(abs(i-n)*v for i,v in enumerate(q))*3 + q[n], 3*n*s)
    v = F(sum((6*(i-n)**2+1)*u for i,u in enumerate(q)), 12*n*n*s)
    mid = 2*n-2
    # Centered cardinal B-spline of degree 5, sampled at integer knots.
    weights = [1, 26, 66, 26, 1]
    cube = F(n*sum(u*sum(t*b for t,b in zip(weights,C[mid+i-n-2:mid+i-n+3]))
                   for i,u in enumerate(q)), 120*s**3)
    # Jensen for the centered cubic B-splines intersecting [-1,1].
    err = F(sum((50*n*u-21*s*s)**2 for u in C[mid-n-1:mid+n+2]),2500*n*s**4)
    affine = F(sum((200*n*n*u-(117*n-66*abs(j))*s*s)**2
                   for j,u in enumerate(C[mid-n-1:mid+n+2],-n-1)),40000*n**3*s**4)
    return e,d,v,cube,err,affine


def profile():
    for n in (4,7,16):
        assert splines([1]*n)[:4] == (F(2,3), F(1,3), F(1,12), F(11,20))
    # Uniform density has h=2/3-x^2+x^3/2 for 0<=x<=1. No plateau.
    weighted = 2*(F(2,3)*F(1,6)-F(1,20)+F(1,60))
    assert weighted == F(7,45) != F(4,27)
    e,d,v,cube,err,affine = splines(witness(65536))
    beta = F('.57463960')
    r = F('.00163')
    assert beta <= e < beta+r*r
    assert (d-F('.4032')) > 0 and (F('.4048')-d) > 0
    assert min(d-F('.4032'),F('.4048')-d)**2 > r*r/6
    assert F('.12379') < v < F('.1245')
    assert min(v-F('.12379'),F('.1245')-v)**2 > r*r*2/45
    assert err < F('.14')**2
    delta = 3*r*F('.14')+3*r*r+2*r**3
    assert 2-2*(cube+delta)/beta > F('.427')
    assert 2-2*(cube-delta)/e < F('.433')
    # Also project the distance test off the energy direction.
    t = F(9,7)
    error2 = F(1,6)+2*t*(d-F(1,2))+t*t*(e-F(1,2))
    rd = F('.000344')
    assert rd > t*r*r and error2*r*r < (rd-t*r*r)**2
    assert F('.40369') < d-rd < d+rd < F('.40439')
    # Cubic spline approximation to h0 with an affine correction.
    assert affine < F('.0119')**2
    assert F('.0119')+F(1,65536) < F('.012')
    extra = 3*r*F('.012')+3*r*r+2*r**3
    for u in (-rd,rd):
        m = cube-3*F('.33')*u
        al,ah = 2-2*(m+extra)/beta,2-2*(m-extra)/e
        assert F('.4287') < al < ah < F('.4317')
        b = F('.94')
        assert (1-2*b*(d+u)+b*b*ah)/2 < F('.31055')
    print('Profile enclosed in the target box.')


# n, inner coefficients of G up to reflection, two coefficients of B
seeds = [
    (8,'3.20017077013432 -.84975544300053 2.72274362549758 .02765140429022 -.16448538048455'),
    (8,'.01869549525266 .50247938166497 -.33942725249167 -.05463926838006 -.63960384964348'),
    (7,'-2.16795878403686 3.10896554107508 -3.46967399471154 .21403789774084 .28814517579055'),
    (4,'1.89533775482809 -.53328168708647 .32496297036900'),
    (7,'2.76592735644606 4.00863554832697 1.24919294227281 .27153845761115 -.19586854937204'),
    (6,'.89445716902363 .84354278804043 -.64998766502665 .87821660713119'),
    (8,'-.40136115818248 -1.10813575237254 .86056110415376 .32238888061955 .02911008753257')
]


def inverse(a):
    n = len(a)
    assert all(len(row) == n for row in a)
    b = [list(row)+[F(j == i) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        assert b[i][i]
        b[i] = [x/b[i][i] for x in b[i]]
        for j in range(n):
            if i != j:
                b[j] = [x-b[j][i]*y for x,y in zip(b[j], b[i])]
    return [row[n:] for row in b]


def apply(a,x):
    return [sum(t*b for t,b in zip(row,x)) for row in a]


def norm(a):
    return max(sum(map(abs,row)) for row in a)


def mul(a,b):
    c = [F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c


def factors(n,x,outer):
    g = [F(outer)] + x[:-2]
    return (g + g[:n-len(g)][::-1], x[-2:])


def equation(n,x):
    g,b = factors(n,x,1)
    a = mul(g,b)
    u = mul(a,a[::-1])
    q = u.copy()
    q[n] -= 2
    part = slice(n-1,n+(n-1)//2+1)
    gap = mul(g,q)[part]
    cols = []
    for j in range(len(x)):
        h,c = factors(n,[F(i == j) for i in range(len(x))],0)
        da = list(map(sum,zip(mul(g,c),mul(h,b))))
        t = mul(da,a[::-1])
        du = list(map(sum,zip(t,t[::-1])))
        cols.append(list(map(sum,zip(mul(g,du),mul(h,q))))[part])
    return g,b,a,u,gap,inverse(list(zip(*cols)))


def real_zeros(g):
    d = len(g)-1
    h = [sum((-1)**(j+k)*comb(i,k)*comb(d-i,2*j-k)*t
             for i,t in enumerate(g) for k in range(2*j+1)) for j in range(1+d//2)]
    probes = [0,F(1,10),F(1,4),F(1,2),1,2,4,10]
    values = [sum(t*z**j for j,t in enumerate(h)) for z in probes]
    assert min(map(abs,h+values)) > F('.0001')
    assert 8*128*(1+10+100+1000)*F(1,10**23) < F('.0001')

    def changes(row):
        return sum(a*b < 0 for a,b in zip(row,row[1:]))

    assert changes(h) == changes(values)
    return d%2+2*changes(h)


def certify(n,seed):
    x = list(map(F,seed.split()))
    for _ in range(2):
        *_,gap,J = equation(n,x)
        x = [round(t-z,40) for t,z in zip(x,apply(J,gap))]
    g,b,a,u,gap,J = equation(n,x)
    radius = F(1,10**23)
    assert sum(map(abs,g)) < 31 and sum(map(abs,b)) < F('1.99')
    assert max(map(abs,apply(J,gap))) < radius/2
    assert norm(J)*20*32**3*2**2*radius < F(1,2)
    assert min(map(abs,b)) > F('.01') and abs(abs(b[0])-abs(b[1])) > F('.01')
    # At most 4*64^2*radius change in the coefficient l1 norm of U.
    du = 4*64**2*radius
    assert 2*sum(j*j*abs(u[n+j]) for j in range(1,n+1)) < 100
    for j in range(-128,129):
        z = F(j,128)
        ts = [F(1),z]
        for _ in range(2,n+1):
            ts.append(2*z*ts[-1]-ts[-2])
        assert u[n]+2*sum(x*y for x,y in zip(u[n+1:],ts[1:])) < 3
    assert 3+F(100,256)+du < 4
    minor = [[u[n+i-j]-2*(i==j) for j in range(n-1)] for i in range(n-1)]
    assert norm(inverse(minor))*du < 1
    m = u[n]
    d = sum(F(abs(j-n),n)*t*t for j,t in enumerate(u))
    r = mul(mul(u,u),u)[3*n]-4*m
    k = ((b[0]**2-b[1]**2)*sum(t*t for t in g))**2/n
    v = sum((F(j,n)-F(1,2))**2*t*t for j,t in enumerate(a))
    w = sum(F(j-n,n)**2*t*t for j,t in enumerate(u))
    assert abs(m-1) > F('.01')
    assert (6*64**6+16*64**2)*radius < F(1,10**11)
    return [F(1),m,d,r,k,v,w],real_zeros(g)


def mixture():
    cols,zeros = zip(*(certify(*seed) for seed in seeds))
    assert zeros == (5,7,6,3,2,5,7)
    J = inverse(list(zip(*cols)))
    assert norm(J) < 400
    # The infinity norm of the matrix perturbation is at most 7*10^-11.
    assert 400*7*F(1,10**11) < F(1,10**7)
    for d,r,v in product(('.4032','.4048'),('.427','.433'),('.12379','.1245')):
        d,r,v = map(F,(d,r,v))
        weights = apply(J,[1,1,d,r,d,v,2*v])
        assert min(weights) > F('.037') and sum(weights) == 1
        p = sum(t/n for t,(n,_) in zip(weights,seeds))
        real = sum(t*z/n for t,z,(n,_) in zip(weights,zeros,seeds))
        assert F('.7621') < real < F('.7749')
        assert F('.1751') < p < F('.1799')
    print('Seven full-band templates and eight corners certified. 0.175 < p < 0.180.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    mixture()
    profile()
