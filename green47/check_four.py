"""Exact controls for rational recovery from the first four moments."""
from fractions import Fraction as Q

def mean(values):
    vals=list(values)
    return sum(vals,Q(0))/len(vals)

def check(n):
    U=[Q(2*i-n-1,n) for i in range(1,n+1)]
    m=mean(x*x for x in U)
    Z=[x*x-m for x in U]
    V=mean(z*z for z in Z)
    R=mean(z*z*(z+m) for z in Z)
    w=mean(x**4 for x in U)/m**2
    alpha=mean(z**3 for z in Z)-3*V**2/m
    beta=3*V/m
    v=(mean(z**4 for z in Z)-6*V*R/m+V**2*w)/alpha
    u=6*R/m-2*V*w-beta*v
    if w-u*beta/alpha>=1:
        raise ValueError(n)
    cases=[]
    for A,B in [(1,2*n),(4,4),(1,3),(-2,7),(1,0)]:
        values=[A*(n*x)**2+B*n*x+17 for x in U]
        mu=mean(values)
        s,t,l=[mean((x-mu)**i for x in values) for i in [2,3,4]]
        a=A*n*n
        q=v*t/(u*s)
        r=(w*s*s-l)/(u*s)
        slope=alpha*(q*q-r)+beta*s
        intercept=alpha*q*r-t
        if slope:
            roots=[-intercept/slope]
        else:
            if intercept or not t:
                raise ValueError((n,A,B))
            roots=[-q/5,-4*q/5]
        if a not in roots or any(mu-x*m-(s-V*x*x)/(4*m*x)!=17-Q(B*B,4*A) for x in roots):
            raise ValueError((n,A,B,a,roots))
        cases.append(len(roots))
    return cases

if __name__=="__main__":
    counts=[i for n in range(8,85) for i in check(n)]
    print(counts.count(1),"linear and",counts.count(2),"singular fits passed")
