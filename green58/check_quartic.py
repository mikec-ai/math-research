"""Small-field controls for the quartic sign partition and budget."""
from fractions import Fraction as Q
from math import isqrt

def verify(p,a,b):
    # disc(u^4 + a u^2 + b u - y), evaluated modulo p
    def disc(y):
        c=-y
        return (256*c**3-128*a*a*c*c+144*a*b*b*c-27*b**4
                +16*a**4*c-4*a**3*b*b)%p
    square={x*x%p for x in range(p)}
    freq=[0]*p
    for x in range(p):
        freq[(x**4+a*x*x+b*x)%p]+=1
    checked=0
    for y,v in enumerate(freq):
        d=disc(y)
        if d and v:
            if v not in (1,2,4) or (d in square)!=(v in (1,4)):
                raise ArithmeticError((p,a,b,y,d,v))
            checked+=1
    for s in range(1,p):
        e=(-s*s-2*a-2*b*pow(s,-1,p))%p
        count=sum((x**4+a*x*x+b*x-((s-x)**4+a*(s-x)**2+b*(s-x)))%p==0
                  and (2*x-s)%p!=0 for x in range(p))
        if count != 2*int(e!=0 and e in square):
            raise ArithmeticError('pair formula')
    return checked

def main():
    n=0
    for p in range(5,38):
        if any(p%j==0 for j in range(2,isqrt(p)+1)):
            continue
        for a in range(p):
            for b in range(1,p):
                n+=verify(p,a,b)
    v=Q(1,4)
    t=Q(49,100)
    if 2*(1-2*t)*v*(1-v)/(1-t-2*v*(1-v))!=Q(1,18):
        raise ArithmeticError('bad prime budget')
    if Q(121,1000)-Q(2,1000)<=2*Q(57,1000):
        raise ArithmeticError('pair margin')
    print(n,'regular occupied fibers checked, budget and pair margin passed')

if __name__=='__main__':
    main()
