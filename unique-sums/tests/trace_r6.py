"""Rational check for the frequency commutator in trace-r6.md."""
from fractions import Fraction as F
from math import comb, lcm
from packing_r4 import gram, witness


def moment(knots, j, power):
    """Integral on [0,1] of x^j q0(x)^power, power 1 or 2; unscaled."""
    # knots are unit-cell interpolant values, grid index used as coordinate
    scale = lcm(*range(1, j + power + 2))
    coeff = [[comb(j,k)*(scale//(i+k+1)) for k in range(j+1)]
             for i in range(power+1)]
    acc = 0
    for h,(a,b) in enumerate(zip(knots,knots[1:])):
        row = (a,b-a) if power == 1 else (a*a,2*a*(b-a),(b-a)**2)
        acc += sum(v*sum(c*h**(j-k) for k,c in enumerate(co))
                   for v,co in zip(row,coeff))
    return F(acc,scale)


def zentry(j, n, step, base, data):
    """Compress (x-y)^2 R0(x,y) against the hat centered at j*step/n."""
    s=0
    for i in range(j*step-step,j*step+step):
        a=data[n+i]
        c=step-abs(i-j*step)
        b1=data[n+i+1]-a
        d=1 if i<j*step else -1
        # Integrate (i+u)^2(a+b1*u)(c+d*u) in u from 0 to 1
        s += a*c*(60*i*i+60*i+20)+(a*d+b1*c)*(30*i*i+40*i+15)+b1*d*(20*i*i+30*i+12)
    return F(s,60*n*n*step*base)


def controls():
    for n in (1,2,4,16):
        # Uniform law gives q0=1-|x|. Test both powers against beta integrals.
        knots=gram([1]*n)[n-1:]+[0]
        for j in range(6):
            assert moment(knots,j,1)/n**(j+2)==F(1,(j+1)*(j+2))
            assert moment(knots,j,2)/n**(j+3)==F(2,(j+1)*(j+2)*(j+3))
        for k in (1,n):
            for j in range(k):
                # Integrate x^2(1-|x|) under a normalized triangular kernel.
                c=F(j,k)
                h=F(1,k)
                third=c**3+c*h*h/2 if j else h**3/10
                assert zentry(j,n,n//k,n**2,knots[:0:-1]+knots)==h*(c*c+h*h/6-third)
    print("Uniform-law weighted hats and moments checked at four resolutions.")


def check():
    n, k = 65536,128
    w = witness(n)
    base = sum(w)**2
    knots = gram(w)[n-1:]+[0]
    d0,m0,t0 = [2*moment(knots,j,1)/(base*n**j) for j in (1,2,3)]
    e,loss = [2*moment(knots,j,2)*n/(base**2*n**j) for j in (0,1)]
    b = F(94,100)
    radius = F('0.00163')
    assert 0 <= e - F('0.57463960') < radius**2
    step = n//k
    data = knots[:0:-1]+knots
    tab = []
    for j in range(k):
        i = n+j*step
        tab.append(6*sum(data[i+r]*(step-abs(r)) for r in range(1-step,step))
                   +data[i-step]+data[i+step]-2*data[i])
    den = 6*step*base
    v = [[tab[abs(i-j)] for j in range(k)] for i in range(k)]
    v2 = [[sum(a*b for a,b in zip(r,s)) for s in v] for r in v]
    def pair(left,right,j=0):
        return sum(a*b*abs(x-y)**j for x,(r,s) in enumerate(zip(left,right))
                   for y,(a,b) in enumerate(zip(r,s)))
    err2 = e-loss-F(pair(v,v),den**2)
    hs2 = e-loss
    zz2 = F(pair(v,v,4),den**2*k**4)
    w22 = F(pair(v2,v2,4),den**4*k**4)
    cross = F(pair(v,v2,2),den**3*k**2)
    L = F(pair(v,v2),den**3)
    y=1-d0
    res2 = sum((F(z,den**2)-y**2/k)**2 for r in v2 for z in r)
    print("Residual, HS, W, weighted square, tangent norms",*[float(x)**.5 for x in (err2,hs2,zz2,w22,res2)])
    zhs = 2*sum((-1)**(j-4)*moment(knots,j,2)*n/(base**2*n**j) for j in (4,5))
    print("Witness D, m, t, compressed C and L",*map(float,(d0,m0,t0,cross,L)))
    # Compress Z0(x,y) = (x-y)^2 R0(x,y), using exact cell integration.
    zw = sum((k-j)*(1 if not j else 2)*zentry(j,n,step,base,data)*F(j*j*tab[j],k*k*den)
             for j in range(k))
    print("Z residual",float(zhs+zz2-2*zw)**.5)
    assert 0<=err2<F('.025')**2 and hs2<F('.635')**2 and res2<F('.0422')**2
    assert zz2 < F('.099')**2 and w22<F('.077')**2
    assert zhs<F('.099')**2 and 0<=zhs+zz2-2*zw<F('.001')**2
    h,vh,w0,w2=map(F,('.025','.635','.099','.077'))
    step_error=F(2,k)
    C = (cross-step_error*h*vh**2-radius*(w2+step_error*vh**2)
         -2*w0*vh*radius-2*(F('.001')+radius)*vh*(radius+h)
         -(w0+radius)*(radius+h)**2)
    dr,mr,tr = map(F,('.000666','.000688','.000654'))
    for j,r in enumerate((dr,mr,tr),1):
        assert radius**2*2*(F(1,2*j+1)-F(1,(j+1)**2))<r**2
    d_lo,m_hi,t_lo = d0-dr,m0+mr,t0-tr
    gain=((2*b*d_lo-1)*m_hi+(1-b)*t_lo+2*b*C/e)/4
    cost=(1+2*(1-3*d_lo+6*m_hi-4*t_lo))*m_hi/24-6*((m0-mr)/12)**2
    assert gain>F('.00537') and C>0 and 2*b*d_lo<1
    assert F('.4') < d_lo < d0+dr < F('.41')
    for u in (-dr,dr):
        assert 2*(y+u)-2*(L+3*y*y*u-3*F('.0422')*radius)/e < F('.44')
    base_bound=max(1-2*b*(d0-u)+b*b*(2*(y+u)-2*(L+3*y*y*u-3*F('.0422')*radius)/e)
                   for u in (-dr,dr))
    assert 0<cost<F('.01971') and m0>mr and base_bound/2>F('.3106')
    assert (base_bound-gain**2/cost)/2<F('.30997')
    print("C, gain, cost, old and new endpoints",*map(float,(C,gain,cost,base_bound/2,(base_bound-gain**2/cost)/2)))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    controls()
    check()
