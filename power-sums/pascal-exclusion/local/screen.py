"""Monotone bounds on the three-odd crossing at n+2 prime."""
from math import isqrt, comb, perm
from functools import lru_cache

Q=256
TABLE=[(k**Q).bit_length()-1 for k in range(2049)]
def lo(x):
    assert x > 0
    h=max(0,x.bit_length()-11)
    return TABLE[x>>h]+h*Q
def hi(x):
    assert x > 0
    h=max(0,x.bit_length()-11)
    return TABLE[(x>>h)+int(h>0)]+1+h*Q

CAP=200000
theta=[0]*(CAP+1)
fhi=[0]*(CAP+1)
sieve=bytearray(CAP+1)
for i in range(1,CAP+1):
    theta[i]=theta[i-1]
    if i>1 and not sieve[i]:
        theta[i]+=hi(i)
        for k in range(i*i,CAP+1,i):
            sieve[k]=1
    fhi[i]=fhi[i-1]+hi(i)
def th(x):
    return theta[x] if x<=CAP else 2*Q*x

@lru_cache(50000)
def tail(Y):
    # Sum of theta for cube and higher roots of Y, rounded upward.
    n=Y.bit_length()
    z=0
    for i in range(3,n):
        k=(n+i-1)//i
        if k>9 or n>27:
            r=1<<k
        else:
            p=1
            r=1<<k
            while p+1<r:
                u=(p+r)//2
                if u**i>Y: r=u
                else: p=u
            r=p
        z+=th(r)
    return z

BOUND=13000000
composite=bytearray(BOUND+1)
composite[0]=composite[1]=1
for i in range(2,isqrt(BOUND)+1):
    if not composite[i]:
        composite[i*i::i]=bytes([1])*((BOUND-i*i)//i+1)
assert composite.find(bytes([1])*192)==-1
for exponent in range(1,10):
    top=(2<<exponent)-1
    M=3*top*top+2*top
    marker=bytearray(M+1)
    for q in range(3*top+1,M+1):
        if not composite[q]:
            marker[q::q]=bytes([1])*(M//q)
    assert marker.find(bytes(34),3*top+1)==-1
def hit(u,v,K):
    if u>=v or u>=4*BOUND or v<=K: return False
    for m in range(1,5):
        l=max(K,u//m)
        h=min(BOUND,v//m)
        if l<h and composite.find(0,l+1,h+1)>=0:
            return True
    return False

def check(box):
    d,D,b,B,c,C,j,J=box
    D=min(D,J-int(J%2==0))
    B=min(B,D-c-1)
    C=min(C,B,D-b-1)
    b=max(b,c)
    d=max(d,b+c+1)
    j=max(j,d)
    J=min(J,3*D*D)
    if b>B or c>C or d>D or j>J: return
    a=max(d-B,c+1)
    A=D-b
    r=max(d-C,b+1)
    if J*J<=a*b*c*r: return
    if d>C and max(0,j-D)* (lo(2*d-C)-hi(C))*69 > 100*Q*(D+A-c)*(D-1): return
    if b*(lo(J+r)-hi(J))>=hi(J+c*a)-lo(c*a): return
    Y=J+D+A-c
    if d*(lo(J+d+a-C)-hi(J))>B*hi(Y): return
    # A prime in a common endpoint block survives no reduction.
    if Y<=BOUND and a>=192 and j>=D+192: return
    if D<=1023 and a>=34 and j+d+a-C>=3*((1<<D.bit_length())-1)+34: return
    if hit(J+D-c,j+d+a-C,2*D+A-c): return
    if hit(J-c,j,D+A): return
    st=tail(Y)
    k=min(D,isqrt(Y))
    e=th(k)
    # possible large square factors in any block of length D
    cut=max(1,isqrt(Y//50))
    if k>cut:
        m=Y//((cut+1)**2)
        count=m+(D*(1+m.bit_length()))//(2*cut)
        e=min(e,th(cut)+count*hi(k))
    st+=e
    u=j+r
    cost=a*lo(u)-(fhi[a] if a<=CAP else a*hi(a)-360*(a-1)+hi(a))
    if cost>th(2*D+A-c)+st: return
    v=max(1,j-B+1,a+1)
    if v>B and b>C:
        cost=(b-C)*(lo(v)-hi(B))-C*(hi(v+D)-lo(v))
        if cost>th(2*D-c)+st: return
    return d,D,b,B,c,C,j,J

def boxes(L,H):
    stack=[(L,H,1,H,1,H,L,3*H*H)]
    while stack:
        x=check(stack.pop())
        if not x: continue
        d,D,b,B,c,C,j,J=x
        if (d==D and b==B and c==C) and J-j < max(D-B, c)//2+1:
            yield x
            continue
        # Select a variable for bisection
        scores=[(D-d)*5*J,(B-b)*3*J,(C-c)*2*J,(J-j)*D]
        i=2*scores.index(max(scores))
        r,R=x[i:i+2]
        assert R>r
        mid=(r+R)//2
        if i<6:
            mid-=int(mid%2==0)
            adj=2
        else:
            adj=1
        stack.append(x[:i]+(r,mid)+x[i+2:])
        stack.append(x[:i]+(mid+adj,R)+x[i+2:])

def delta(j,t,d,b,c):
    y=j+t+d
    return (perm(j,d)+perm(y,d)-perm(j,b)*perm(y,d-b)-perm(j,c)*perm(y,d-c))

def controls():
    # Both sporadic hits and accepted square witnesses.
    hits=[(19,7,3,1,1),(52,21,5,2,1)]
    hits += [(z*z-d,z*(z-1)//2,d,b,c)
             for d,b,c in [(2,1,1),(3,2,1),(4,2,2)]
             for z in range(3,51) if z*(z-1)//2>=d]
    for n,j,d,b,c in hits:
        t=n-2*j
        assert delta(j,t,d,b,c)==0
        assert comb(n,j)+comb(n,j-d)==comb(n,j-b)+comb(n,j-c)
        assert perm(j,d)%perm(j+t+d,d-b)==0
        assert perm(j+t+d,d)%perm(j,c)==0
        assert (perm(j+t+d,d-c)*(perm(j+t+c,c)-perm(j,c)))%perm(j,b)==0
        signed=sum((j+1-k)*s*(-1)**k for k,s in [(0,1),(d,1),(b,-1),(c,-1)])
        if not composite[n+2]:
            assert signed%(n+2)==0 and (d,b,c)==(4,2,2)
        if n in (19,52):
            assert signed%(n+2)!=0
    # Matching the signed residue is insufficient even for a prime.
    assert not composite[11] and delta(4,1,3,1,1)!=0
    print('Checked',len(hits),'positive controls and the false positive at n=9.')

def replay():
    controls()
    counts=[]
    for z in range(1,40):
        n_boxes=0
        n_checked=0
        for d,D,b,B,c,C,j,J in boxes((1<<z)+1,(2<<z)-1):
            assert d==D and b==B and c==C
            assert d%2 and b%2 and c%2 and 0<c<=b and b+c<d
            n_boxes+=1
            n_checked+=J-j+1
            for x in range(j,J+1):
                assert delta(x,d-b-c,d,b,c)!=0,(x,d,b,c)
        counts.append((n_boxes,n_checked))
        if n_boxes:
            print('d in', (1<<z)+1, 'to', (2<<z)-1, 'boxes',n_boxes,'exact checks',n_checked)
    print('Verified all 39 odd-span bands with',sum(s for _,s in counts),'direct equation checks.')

if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Run without -O, all primality gap tests and equation checks require assertions.')
    replay()
