"""Exact constants and small matrix tests. These do not certify asymptotics."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product


def require(test):
    if not test:
        raise ArithmeticError('failed level proof check')


def margins():
    m=Q('.49')
    for u,r,a,ell in [('0','.421','.4697','0'),('.421','.39','.4629','.238'),('.39','.35','.4543','.286')]:
        u,r,a,ell=map(Q,(u,r,a,ell))
        t=m-r
        require(a*(1-a)<r-r*r+t*r*(1-2*r)/(1-2*t))
        if not u:
            require((1-a)**2+(1/r-1)/Q('3.14159')**2<r)
        else:
            d=2*m-u
            j=4 if r==Q('.39') else 3
            require((1-d)*(j+1)<d*j and d/2<r)
            require(ell<=d/j+sum((2*d-1)/i for i in range(2,j)))
            require(4*r*r>r/a-ell)
    q=Q('.26')
    require(4*q*q/(q/2+Q('.005'))>2)
    k=Q('.025')
    f=Q('.52')-Q('.0002')/(k+Q('.01'))
    require(4*Q('.0002')/(k+Q('.01'))**2<1)
    require((4*f-k+5*m)/3<Q('1.495')==k+3*m)
    require(Q('2.08')-7*Q('.255')==Q('.295'))
    k=Q('.06')
    require((4*(Q('.52')-Q('.0002')/(k+Q('.01')))-k+5*m)/3<Q('1.49'))
    require(Q('.214')**2*Q('.055')>Q('.0025'))
    for z,gap in [('.25','.067'),('.252','.055')]:
        z=Q(z)
        require(8*z*z/(z+Q('.01'))+Q(gap)/Q('.714')>2)
    D=Q('.04')/3
    require(Q('2.71')*(Q('.47')-3*D)*(Q('.02')+2*D)**2>D*(Q('.10')+6*D))
    z,d,k=Q(469,600),Q(73,1750),Q(1157,42000)
    require(0<k<d and 8*d<m and 7*d>z-m)
    require(16*d==2*z-Q('1.45')+max(8*d+8*k,32*d-z))
    require(max((21*d-m-7*k)/2,7*d-7*k)==m-z/2)
    for row in [('.49','1.49','.204','.286','.184','.776'),
                ('.50','1.50','.200','.300','.200','.800')]:
        a,c,t,b,alpha,growth=map(Q,row)
        d=4*b-2*a
        require(4*b>1 and t==a-b and growth==2*a-t)
        require(max((3*b-a-alpha)/2,b-alpha)==b-alpha)
        require(c-2*a-2*t+b+alpha==2*b)
        require(a-t+(d+t)/2+b-alpha==2*b)
        tail=Q('.25')-t
        require(t>=c-2*a+d-2*b+2*tail)
        require(min(a-tail,2*a-Q('.25')-tail)>b)


def check(A,B):
    M=len(A)
    r=Counter(x+y for x in A for y in B)
    diff=lambda S: Counter(x-y for x in S for y in S)
    ra,rb=diff(A),diff(B)
    moment=sum(ra[g]*rb[g]**2 for g in ra)
    require(sum(x*x for x in r.values())==sum(ra[g]*rb[g] for g in ra))
    for m in (1,2,4):
        G=[h for h in r if m<=r[h]<2*m]
        gram={(x,y):sum((Q(1,M*r[h]) for h in G if h-x in B and h-y in B),Q(0))
              for x in A for y in A}
        require(sum(gram[x,x] for x in A)==Q(len(G),M))
        require(sum(v*v for v in gram.values())<=Q(moment,(M*m)**2))
        for (x,y),v in gram.items():
            require(v<=Q(rb[x-y],M*m))


if __name__=='__main__':
    margins()
    count=0
    for a,b in product(combinations(range(7),4),repeat=2):
        check(a,b)
        count+=1
    print(count,'ordered set pairs passed. Exact sieve margins and .776 and .800 endpoints checked.')
