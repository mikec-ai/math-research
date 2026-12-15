"""Exact cutoff for a fixed a>c shape. Example: uv run --with sympy python runge.py 7 4 2"""
import sys
import sympy as S

X,Y,s,z = S.symbols('X Y s z')


def norm(p):
    return sum(abs(v)*4**j for (i,j),v in S.Poly(p,s,z).terms())


def scaled(p,m):
    return sum(v*s**(m-i-j)*z**j for (i,j),v in S.Poly(p,X,Y).terms())


def cutoff(d,a,c, *, certificate=False):
    if not (a>c>=1 and a+c<=d):
        raise ValueError('require a>c>=1 and a+c<=d')
    def fall(x,k):
        return S.prod(x-i for i in range(k))
    F=S.expand(fall(X,d)+fall(Y,d)-fall(X,c)*fall(Y,d-c)-fall(X,d-a)*fall(Y,a))
    f=scaled(F,d)
    D=d*(d-1)//2
    # Formal division at the simple slope 1. Arrays are coefficients of s.
    coeff=[[0]*(D+1) for _ in range(d+1)]
    for (i,j),v in S.Poly(f,s,z).terms():
        coeff[j][i]=v
    L=[S.Integer(1)]+[0]*D
    Q=[[0]*(D+1) for _ in range(d)]
    for k in range(D+1):
        for j in range(d-1,-1,-1):
            Q[j][k]=coeff[j+1][k]
            if j+1<d:
                Q[j][k]+=sum(L[i]*Q[j+1][k-i] for i in range(k+1))
        if k:
            err=coeff[0][k]+sum(L[i]*Q[0][k-i] for i in range(k+1))
            L[k]=S.Rational(err,a-c)
            for j in range(d-2,-1,-1):
                Q[j][k]=coeff[j+1][k]+sum(L[i]*Q[j+1][k-i] for i in range(k+1))
    Bmax=D-d+1
    rows=[[Q[j][k-i] if i<=k else 0 for i in range(Bmax+1)]
          for j in range(d) for k in range(D-j+1,D+1)]
    B=list(S.Matrix(rows).nullspace()[0])
    while not B[0]:
        B.pop(0)
        D-=1
    terms={(k,j):sum(B[i]*Q[j][k-i] for i in range(min(k,len(B)-1)+1))
           for j in range(d) for k in range(D-j+1)}
    mult=S.ilcm(*(S.denom(v) for v in terms.values()))
    H=sum(mult*v*X**(D-k-j)*Y**j for (k,j),v in terms.items())
    h=scaled(H,D)
    assert h.subs({s:0,z:1})!=0 and S.Poly(H,X,Y).domain==S.ZZ
    lam=sum(v*s**i for i,v in enumerate(L[:D+1]))
    b=sum(mult*v*s**i for i,v in enumerate(B))
    rem=S.Poly(b*f-(z-lam)*h,s,z)
    assert all(i>D for (i,j),v in rem.terms())
    # Bound the small nonzero values of H, then handle its zeros.
    df=S.diff(f,z)
    eps=1/(2*(1+norm(S.diff(df,s))+norm(S.diff(df,z))))
    # Each Taylor term of order i-order >= 1 pays at most eps/(2*count).
    def tail(poly,order):
        terms=poly.terms()
        return max((1+S.integer_nthroot(int(S.ceiling(2*len(terms)*abs(v)*4**j/eps)),i-order)[0]
                    for (i,j),v in terms if v),default=0)
    bound=max(d,S.ceiling(1/eps),tail(S.Poly(lam-1,s,z),0),tail(rem,D))
    squarefree=S.sqf_part(F,X,Y)
    G=S.gcd(squarefree,H)
    if S.Poly(G,X,Y).total_degree():
        g=scaled(G,S.Poly(G,X,Y).total_degree())
        g0=g.subs(s,0)
        # Certify a uniform gap from zero by a rational mesh.
        lipschitz=norm(S.diff(g0,z))
        steps=1
        while True:
            gap=min(abs(g0.subs(z,1+S.Rational(3*k,steps))) for k in range(steps+1))-3*lipschitz/steps
            if gap>0:
                break
            steps*=2
        bound=max(bound,norm(g-g0)/gap)
    R=S.Poly(S.resultant(S.exquo(squarefree,G,X,Y),H,Y),X)
    assert not R.is_zero
    # Beyond twice the largest coefficient root, the leading term dominates
    # by the geometric series. Round each root upward using integers.
    root_bound=2*max((1+S.integer_nthroot(int(S.ceiling(abs(v/R.LC()))),i)[0]
                      for i,v in enumerate(R.all_coeffs()[1:],1)),default=0)
    N=int(S.ceiling(max(bound,root_bound)))
    if certificate:
        V=S.expand(rem.as_expr()/s**(D+1))
        A,B,r=S.gcdex(f.subs(s,0),V.subs(s,0),z)
        return N,D,int(1/eps),lam,b,h,A,B,r
    return N


if __name__=='__main__':
    d,a,c=map(int,sys.argv[1:])
    print('j <=',cutoff(d,a,c))
