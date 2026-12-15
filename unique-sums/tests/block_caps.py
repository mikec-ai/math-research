"""Lower bounds from the unperturbed labels, no quadruple materialization."""
from collections import Counter

def check(p):
    M=p//2
    n=p+len([i for i in range(M) if M<6*i<2*M])
    residual=[i*i%p for i in range(p)]
    counts=Counter()
    for k in range(1,p//2+1):
        ordered=sorted(residual[i+k]-residual[i] for i in range(p-k))
        gaps=[b-a for a,b in zip(ordered,ordered[1:])]
        assert min(gaps)>0
        counts.update(d for d in gaps if d<=8)
    s,c=counts.most_common(1)[0]
    assert 8*c >= (p//2)*(p/4-1)
    assert c>2*n-2 and (2*p**3+s*M)*c>4*p**3*n
    print(p,n,s*M,c,2*n-2)
if __name__=='__main__':
    for p in [31,61,127,251,521,1031]:
        check(p)
