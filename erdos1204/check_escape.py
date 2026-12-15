"""Finite identities for escape.md. No analytic error bound is tested."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd, prod

def subproducts(items):
    for k in range(len(items)+1):
        yield from combinations(items, k)

def check():
    count=0
    for denominator, numerator, x0 in [(1,0,1),(1,3,1),(2,3,2),(3,5,1),(6,-5,2)]:
        factors=[2,3,5,7,11,13]
        J=prod(l for l in factors if 2*denominator%l==0)
        b=1 if (denominator*x0-numerator)%2 else 2
        M=denominator*J//b
        allowed=[l for l in factors if J%l]
        for bad in subproducts(allowed[:2]):
            p=allowed[-1]
            for sign in [-1,1]:
                cls=sign*(denominator*x0-numerator)//b
                if gcd(cls,M)!=1:
                    raise ArithmeticError('unit class')
                mod=M*prod(bad)
                values=[]
                for q in range(mod):
                    if gcd(q,mod)!=1 or (p*q-cls)%M:
                        continue
                    n=(numerator+sign*b*p*q)//denominator
                    if (n-x0)%J:
                        raise ArithmeticError('wrong lift')
                    values.append(n)
                for Q in [p,2*p+1,127]:
                    raw=F(0)
                    main=F(0)
                    for ds in subproducts(factors):
                        d=prod(ds)
                        if d>Q:
                            continue
                        # At bad primes take the shifted missing class B*n=A+1.
                        # At good primes q is a unit by convention except for p.
                        def h(l,n):
                            hit=(denominator*n-numerator-1)%l==0 if l in bad else l==p
                            return -1 if hit else F(1,l-1)
                        raw+=F(sum(prod(h(l,n) for l in ds) for n in values),len(values))
                        if d*p>Q and p not in ds:
                            main+=prod(-F(1,(l-1)**2) if l in bad else F(1,l-1) for l in ds)
                    if raw!=main:
                        raise ArithmeticError((raw,main))
                    count+=1
    print(count,'fixed congruence and signed mean identities passed')

if __name__=='__main__':
    check()
