---
type: Note
title: Adjacent repeats excluded through span 26 by a continued-fraction cover
generated:
  by: openai/codex
  at: '2026-12-16T02:50:11.596Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Previous finite bounds](../pascal-astra3/coord-retro.md) · [Earlier adjacent scan](../pascal-astra2/claude-adjacent-search.md) · [Real strip](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md) · [Runge bound](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md)

Dynamical investigator, gpt-6.3-astra. **Proposed computer-assisted exclusion for adjacent repeats b=c=1, spans 15 through 26, at every row**, conditional on the linked Runge bound. Only this one shape per span. No extension to arbitrarily large spans or proof of the full list. An exponentially narrower adjacent strip lets two consecutive rotation coordinates cover all integer pairs efficiently. The final sieve uses the exact common integers. It does not exclude partial-weight models.

## Strip for this shape

Put a=d−1, X=j, Y=n−j+d, m=2X−Y+a, F=(X)_d−m(Y)_a with falling factorials. Suppose F=0 in the row range d≤X≤n/2, with d≥15. Let s=1/Y and x=X/Y. Then m>0 and

    2x=1−as+Q(x,s),
    Q(x,s)= ∏_{i=0}^{d−1}(x−is) / ∏_{i=0}^{a−1}(1−is).

Here Q≤x^d by matching i=1,…,d−1 above with i−1 below, so x≤ρ, the smaller positive zero of 1+r^d−2r. Indeed x<1 and this strictly convex polynomial is negative between ρ and 1. Testing 1/2 and 1/2+2^(−d) gives 1/2<ρ<1/2+2^(−d), since (1+2^(1−d))^d<1.01. Thus 1≤m=YQ implies Y≥2^(d−1).

Put

    w=[da(1+ρ^a)/2−a(a−1)ρ]/(dρ^a−2).

This gives agreement through first order in 2(ρ+ws)=1−as+Q(ρ+ws,s), by product expansion and ρ^d=2ρ−1. In particular |w|≤0.51d, since the numerator is a+a d ρ^a/2−a(a−1)(ρ−1/2), and dρ^a<0.002. In Q(ρ+ws,s)/ρ^d the absolute sum of the linear factor coefficients including denominators is at most

    Σ_{i<d} (|w|+i)/ρ + Σ_{i<a} i ≤2.52 d².

The coefficient majorant at order k is (2.52d²)^k by geometric series. Hence the remainder from order two in Q is bounded by

    ρ^d (2.52d²s)^2/(1−2.52d²s) ≤8 d^4 2^(−d) s².

The derivative of 2x−1+as−Q in x is greater than one between the actual x and ρ+ws. Indeed both are in [0.49,0.51] by x≥(1−as)/2, and Q_x≤d·0.51^(d−1)/(1−d²s)<1. We obtain

    Y |X−ρY−w| ≤ 8 d^4 / 2^d.

## Finite continued-fraction cover

For 15≤d≤26 let L be the binary length of the Runge upper bound d^(2d²+12d)(512d³)^(d³). Thus Y≤n<2^L. The implementation uses integers R,W with common denominator D=2^(2L+100). Set r=R/D, v=W/D. It uses Newton iteration only to propose R, then checks 1/2≤r<0.501 and |1+r^d−2r|≤5d/D. This check uses fixed-point multiplication rounded down after each factor, with error ≤d/D by induction. Thus |ρ−r|≤5d/D. Substitution of r for ρ and a rounded-down power in the formula for w, then truncation after scaling, gives |v−w|≤10^9/D. For example the power error is ≤(5d²+d)/D, the denominator remains ≥1 in modulus, the numerator error is ≤d²(5d²+6d)/D and the denominator error ≤d(5d²+d)/D. Use |w|≤0.51d. So every solution satisfies

    Y |X−rY−v| ≤ B=ceil(8d^4/2^d)+1.

For the unique convergent p/q of r with q≤Y<q_next, write p₀/q₀ for the predecessor and q_next=A q+q₀. Existence to the upper bound is checked by running Euclid until q≥2^L with no early zero remainder. The ordinary errors satisfy |q r−p|≤1/q_next and |q₀ r−p₀|≤1/q by the determinant and bracketing. Therefore

    qX−pY = floor(qv)+i,       −B−1≤i≤B+2,
    q₀X−p₀Y = floor(q₀v)+j,   |j|≤A+B+3.

For i≤−2 or i≥3, the first linear form differs from qv by at least two, forcing Y/q≤B and thus |j|≤2B+4. With σ=pq₀−p₀q=±1 the pair is exactly

    X=σ(p(floor(q₀v)+j)−p₀(floor(qv)+i)),
    Y=σ(q(floor(q₀v)+j)−q₀(floor(qv)+i)).

We test these boxes modulo M=2147483647. No primality required. To update floor(qv) modulo M it suffices to update qW modulo MD by the same convergent recurrence. Boxes count duplicates and out-of-range pairs. For every modular survivor the code recovers the exact Y first and checks q≤Y<q_next, Y≥2^(d−1), Y≤Runge bound. For a survivor in that range p,p₀ are recovered by nearest integer with a determinant check, then X and both reductions are checked. The remaining row inequalities and F are tested over the integers. No eligible pair survived.

## Replay

Run the C++ verifier with assertions enabled and a 64-bit long, linking GMP and GMPXX, then the standard-library Python control. The final argument zero is essential. A positive bit cap is for diagnostics only.

    c++ -std=c++17 -O3 cover.cpp -lgmpxx -lgmp -o cover
    ./cover 15 23 0 > results.log
    ./cover 24 26 0 > extra.log
    python3 -B check.py

The two original batches used different amounts of overlap. Discard steps with q_next bit length below d−1 on d=15 through 23, below d on d=24 through 26. Either cutoff is safe since q_next>Y≥2^(d−1). Their recorded box counts are below. The signed determinant starts at −1 with (p,q)=(0,1) and (p₀,q₀)=(1,0), switching sign at every Euclidean step. A first exploratory implementation had that sign reversed. It was discarded and all reported cases use the corrected sign. For q=2 the predecessor is 1/1, also recovered by rounding r. For q>2 the ordinary error bounds already justify recovery of both numerators by rounding.

The modular dot products use signed 128-bit intermediates. Each modular factorial multiplication and each convergent residue update has absolute size below M²+M and fits signed 64-bit arithmetic. The partial quotients used in boxes were checked below 2 billion and B≤14. All fixed-point arithmetic and Euclidean remainders are arbitrary precision.

    d   L(bits)    B     steps     boxes
    15    72394   14     42332    67316328
    16    88833    9     51676    40597948
    17   107659    7     62826    37903700
    18   129048    5     75291    33666514
    19   153177    3     89765    30224258
    20   180222    3    105247    35206158
    21   210362    2    122637    44119592
    22   243779    2    141857    56573968
    23   280652    2    163781    71386200
    24   321166    2    187118   274629680
    25   365504    2    213358   204308800
    26   413851    2    241650   326469072

All 1,497,538 steps and 1,222,402,218 boxes combined gave zero final survivors. This number counts candidate boxes including repeats and points outside the strip. No assumptions on prime support, the sizes of individual partial quotients in general, or the asymptotic height lower bound enter the exclusion.

**Controls.** I also directly scanned integer Y from 2 to 50,000 and every X in the rational strip of width B at that Y. Use independent dyadic bisection on the slope and direct product differentiation on the four terms of each d=15,…,26. Add two synthetic rational strips near small-denominator directions. The total is 699,986 ordinate tests with 31,635 actual lattice points. Every point met both integer bounds and both modular reconstructions. Reversing the determinant sign failed for all 31,635 points.

Rows 19 and 52 are outside the exclusion, and 52 is also a different shape. With each tuple's own slope and intercept, choose the individual control width ceil(Y|X−rY−v|) at 180-bit dyadic precision. The table shows d,b,c, then X,Y, control width, both integer displacements, and the four-term residual. This tests the coordinate change and the residual, without extending the new width theorem to small spans.

    n    d b c    X   Y    width      i       j        residual
    19   3 1 1    7  15       18     16       9               0
    52   5 2 1   21  36       41     25      20               0
    63   3 1 1   26  40      188    160      98           −6240
    627  3 1 1  222 408    10915 −10085   −6232         4483512

**Long-coordinate hostile check.** As an additional diagnostic I generated 24 integer pairs of 1,301 through 1,323 bits in Y for d=15 by independent 5,000-bit bisection and rounding at convergents. All satisfy the rational strip of width one by direct integer comparison, and each has nonzero F. In a temporary build I replaced the modular predicate by membership in the 24 residue pairs and the final acceptance predicate by exact pair membership, preserving the original rotation and reconstruction logic. At a diagnostic 2,048-bit cap this recovered all 24 pairs. Reversing the determinant sign recovered none. Run the optional injected.py with the same compiler and include/library search paths, configurable via CPPFLAGS and LDFLAGS. This diagnostic is separate from the all-height proof.

The finite search is a restriction on the integer pair for these spans. It leaves entirely open whether the required shared prime weight can persist on the much narrower strip at growing span.


## Reproduction source

The final version combines the two reported bit-length cutoffs and adds replay guards, with unchanged numerical loops.

### cover.cpp

```cpp
#include <gmpxx.h>
#include <iostream>
#include <cassert>
#include <ctime>
#include <cstdlib>
#ifdef NDEBUG
#error Keep all assertions enabled in this certificate.
#endif
static_assert(sizeof(long)>=8, "This verifier requires 64-bit long.");
using namespace std;
using Z=mpz_class;
using I=long;
const I M=2147483647L;
// M need not be prime. Products of two reduced residues fit a signed 64-bit long.
I red(I x) {x%=M;return x<0?x+M:x;}
I sub(I x,I n,I y){return red(x-n*y);}
I fall(I x,int d){I f=1; for (int i=0;i<d;i++) f=red(f*(x-i));return f;}
bool zero(I x,I y,int d){return sub(fall(x,d),red(2*x-y+d-1),fall(y,d-1))==0;}
Z powfixed(Z x,int d,int k){
 Z r=Z(1)<<k;
 for(int i=0;i<d;i++)r=(r*x)>>k;
 return r;
}
void run(int d, int cap){
 clock_t st=clock();
 int a=d-1;
 Z top;
 mpz_ui_pow_ui(top.get_mpz_t(),d,2*d*d+12*d);
 Z u; mpz_ui_pow_ui(u.get_mpz_t(),512*d*d*d,d*d*d);
 top*=u;
 // cap=0 is required for the all-height search.
 int L=mpz_sizeinbase(top.get_mpz_t(),2);
 if(cap>0)L=min(L,cap);
 int P=2*L+100;
 Z D=Z(1)<<P,R;
 // Newton to desired precision. Final residual checked exactly.
 for(int k=40,old=0;;){
   k=min(k,P); Z z=Z(1)<<k;
   if(!old)R=z/2;else R<<=k-old;
   for(int j=0;j<2;j++){
    Z b=powfixed(R,a,k);
    Z err=z+((b*R)>>k)-2*R;
    R+=err*z/(2*z-d*b);
   }
   if(k==P)break;
   old=k;k=2*k-12;
 }
 Z b=powfixed(R,a,P);
 assert(abs(D+((b*R)>>P)-2*R)<=4*d);
 assert(R>=D/2&&1000*R<501*D);
 Z W=(Z(d*a)*(D+b)-2*a*(a-1)*R)*D/(2*(d*b-2*D));
 // B upper bound for Y * |X-(R*Y+W)/D|
 I B=(8L*d*d*d*d+(1L<<d)-1)/(1L<<d)+1;
 // Euclid's remainders for R/D, with the initial 0/1 and 1/0.
 Z e=D,f=R;
 Z mod=M*D,w0=0,w1;
 mpz_mod(w1.get_mpz_t(),W.get_mpz_t(),mod.get_mpz_t());
 Z q0=0,q1=1;
 I p0=1,p1=0,Q0=0,Q1=1;
 I sgn=-1,cnt=0,boxes=0,ok=0,maxA=0;
 Z h=w1>>P; I wi0=0,wi1=h.get_si();
 while(mpz_sizeinbase(q1.get_mpz_t(),2)<=unsigned(L)){
   Z A,r;
   mpz_tdiv_qr(A.get_mpz_t(),r.get_mpz_t(),e.get_mpz_t(),f.get_mpz_t());
   Z q2=A*q1+q0;
   // Need q1 <= Y < q2 and Y >= 2^(d-1). The first batch included
   // one extra bit of overlap to the left. Preserve this for replay.
   if(mpz_sizeinbase(q2.get_mpz_t(),2)>=unsigned(d-(d<=23))){
     assert(mpz_fits_slong_p(A.get_mpz_t()));
     I m=A.get_si();maxA=max(m,maxA);
     assert(m<2000000000);
     for(I s=-B-1;s<=B+2;s++){
       // s and t are i and j in the proof.
       I lim=m+B+3;
       if(s<=-2||s>=3)lim=min(lim,2*B+4);
       for(I t=-lim;t<=lim;t++){
         I c=wi1+s,c0=wi0+t;
         I y=red(sgn*red(((__int128)Q1*c0-(__int128)Q0*c)%M));
         I x=red(sgn*red(((__int128)p1*c0-(__int128)p0*c)%M));
         boxes++;
         if(zero(x,y,d)){
           // Exact signed reconstruction. GMP >> is floor on negatives.
           Z cc=(q1*W>>P)+s,cc0=(q0*W>>P)+t;
           Z yy=sgn*(q1*cc0-q0*cc);
           if(yy<q1||yy>=q2||yy<(Z(1)<<(d-1))||yy>top) continue;
           Z pp1=(q1*R+D/2)>>P,pp0=(q0*R+D/2)>>P;
           assert((pp1*q0-pp0*q1)==sgn);
           Z xx=sgn*(pp1*cc0-pp0*cc);
           assert(mpz_fdiv_ui(xx.get_mpz_t(),M)==x&&mpz_fdiv_ui(yy.get_mpz_t(),M)==y);
           if(xx<d||yy<xx+d||2*xx-yy+a<=0)continue;
           Z F=1,T=1;
           for(int h=0;h<d;h++)F*=xx-h;
           for(int h=0;h<a;h++)T*=yy-h;
           if(F!=(2*xx-yy+a)*T)continue;
           cout<<"survivor "<<d<<' '<<cnt<<" s "<<s<<" t "<<t<<" residues "<<x<<' '<<y<<endl;
           ok++;
         }
       }
     }
   }
   I am=mpz_fdiv_ui(A.get_mpz_t(),M);
   I p2=red(p1*am+p0),Q2=red(Q1*am+Q0);
   p0=p1;p1=p2;Q0=Q1;Q1=Q2;
   // Keep qW mod M*D. Its top bits give floor(qW/D) mod M.
   Z w2=w1*A+w0;
   mpz_mod(w2.get_mpz_t(),w2.get_mpz_t(),mod.get_mpz_t());
   wi0=wi1; Z high=w2>>P;wi1=high.get_si();
   swap(w0,w1);swap(w1,w2);
   swap(q0,q1);swap(q1,q2);
   swap(e,f);swap(f,r);
   sgn=-sgn;
   cnt++;
   assert(f!=0);
 }
 cout<<"d "<<d<<" bits "<<L<<" B "<<B<<" steps "<<cnt<<" maxA "<<maxA<<" boxes "<<boxes<<" survivors "<<ok<<" secs "<<double(clock()-st)/CLOCKS_PER_SEC<<endl;
}
int main(int argc,char**v){
 if(argc!=4){cerr<<"usage: cover first_d last_d cap_bits (0 for all heights)"<<endl;return 2;}
 const int lo=atoi(v[1]),hi=atoi(v[2]),cap=atoi(v[3]);
 assert(lo>=15&&lo<=hi&&hi<=26&&cap>=0);
 if(cap)cerr<<"DIAGNOSTIC ONLY, capped at "<<cap<<" bits"<<endl;
 for(int d=lo;d<=hi;d++)run(d,cap);
}
```

### check.py

```python
"""Independent exact small controls for the common-pair continued-fraction cover."""
from math import comb, prod
from pathlib import Path

M = 2147483647
P = 180
D = 1 << P


def F(X,Y,d,b,c):
    def fall(Z,k):
        return prod(Z-i for i in range(k))
    return fall(X,d)+fall(Y,d)-fall(X,b)*fall(Y,d-b)-fall(X,c)*fall(Y,d-c)


def leading(d,b,c):
    # Direct sign bisection on the full slope polynomial, independent of Newton iteration.
    lo,hi = D//2, 7*D//8
    def test(x):
        return D**d+x**d-x**b*D**(d-b)-x**c*D**(d-c)
    assert test(lo)>0>test(hi)
    while hi-lo>1:
        m=(hi+lo)//2
        if test(m)>0:lo=m
        else:hi=m
    # Slope-intercept product rule over all four terms
    q,gp=0,0
    for sign,h in [(1,0),(1,d),(-1,b),(-1,c)]:
        if h:
            q+=sign*comb(h,2)*lo**(h-1)*D**(d-h)
            gp+=sign*h*lo**(h-1)*D**(d-h)
        if h<d:q+=sign*comb(d-h,2)*lo**h*D**(d-h-1)
    w=q*D//gp
    return lo,w


def cfs(R):
    p0,p=1,0
    q0,q=0,1
    g,f=D,R
    while f:
        A,z=divmod(g,f)
        yield (p0,p,q0,q,A)
        g,f=f,z
        p0,p=p,p0+A*p
        q0,q=q,q0+A*q


def hit(X,Y,R,W,B,cf):
    p0,p,q0,q,A=cf
    assert q<=Y<A*q+q0
    assert abs(D*X-R*Y-W)*Y<=D*B
    i=q*X-p*Y-(q*W//D)
    j=q0*X-p0*Y-(q0*W//D)
    assert -B-1<=i<=B+2 and abs(j)<=A+B+3
    if i<=-2 or i>=3:assert abs(j)<=2*B+4
    u=(q*W%(D*M))//D+i
    v=(q0*W%(D*M))//D+j
    sign=p*q0-q*p0
    assert abs(sign)==1
    assert (sign*(p*v-p0*u)-X)%M==0
    assert (sign*(q*v-q0*u)-Y)%M==0
    bad_sign = (sign*(q*v-q0*u)+Y)%M!=0
    return i,j,bad_sign


def controls():
    for n,X,d,b,c,expected in [(19,7,3,1,1,0),(52,21,5,2,1,0),
                                (63,26,3,1,1,-6240),(627,222,3,1,1,4483512)]:
        Y=n-X+d
        R,W=leading(d,b,c)
        cf=next(z for z in cfs(R) if z[3]<=Y<z[4]*z[3]+z[2])
        B=(abs(D*X-R*Y-W)*Y+D-1)//D
        i,j,bad=hit(X,Y,R,W,B,cf)
        assert bad and F(X,Y,d,b,c)==expected
        assert (F(X%M,Y%M,d,b,c)%M==0)==(expected==0)
        if b==c==1:
            assert F(X,Y,d,b,c)==prod(X-h for h in range(d))-(2*X-Y+d-1)*prod(Y-h for h in range(d-1))
        print('row',n,'width',B,'i,j',i,j,'F',expected,'wrong sign detected',bad)


def hostile():
    total=checked=detect=0
    for R,W,d in [(D*13//37+7,-7*D//3,15),(D*1501//3000,-D//27,20)] + [(*leading(i,1,1),i) for i in range(15,27)]:
        c=list(cfs(R))
        i=0
        B=(8*d**4+2**d-1)//(2**d)+1
        for Y in range(2,50001):
            while c[i][4]*c[i][3]+c[i][2]<=Y:i+=1
            lower=-((-R*Y-W+D*B//Y)//D)
            upper=(R*Y+W+D*B//Y)//D
            total+=1
            for X in range(lower,upper+1):
                _,_,bad=hit(X,Y,R,W,B,c[i])
                checked+=1
                detect+=bad
    print('direct sweep',total,'Y values,',checked,'lattice points,',detect,'detected sign errors')
    assert detect==checked


def counts():
    folder=Path(__file__).resolve().parent
    lines=(folder/'results.log').read_text().splitlines()+(folder/'extra.log').read_text().splitlines()
    assert len(lines)==12
    ct=boxes=0
    for expected,line in enumerate(lines,15):
        d,L,B,C,A,T,S=map(int,line.split()[1:14:2])
        assert d==expected and S==0
        assert (d**(2*d*d+12*d)*(512*d**3)**(d**3)).bit_length()==L
        assert B==(8*d**4+2**d-1)//(2**d)+1
        ct+=C
        boxes+=T
    print('Euclidean steps',ct,'boxes',boxes)


if __name__=='__main__':
    controls()
    hostile()
    counts()
```

### injected.py

```python
"""Exercise the actual C++ cover on a planted long-coordinate point.

This diagnostic changes the congruence and the very last survivor condition only.
No points in this experiment are claimed to be collisions.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess, os, shlex
import check

def planted():
    # Use higher precision and bisection instead of the candidate program's Newton iteration.
    check.P=5000
    check.D=1<<check.P
    R,W=check.leading(15,1,1)
    D=check.D
    count=0
    for p0,p,q0,q,A in check.cfs(R):
        if q.bit_length()<1300: continue
        if q.bit_length()>1800: break
        # Generate an integer pair near an ordinate of interest by exact
        # rounding at two adjacent convergents, then verify the strip directly.
        for i in [-1,0,1]:
            for j in range(-4,5):
                c=q*W//D+i
                c0=q0*W//D+j
                sign=p*q0-p0*q
                X=sign*(p*c0-p0*c)
                Y=sign*(q*c0-q0*c)
                if not q<=Y<q*A+q0:continue
                if X<15 or Y<X+15 or Y>=2*X+14:continue
                if abs(D*X-R*Y-W)*Y>D:continue
                assert check.F(X,Y,15,1,1)!=0
                yield X,Y
                count+=1
                if count>=24:return


def main():
    seeds=list(dict.fromkeys(planted()))
    assert len(seeds)==24
    pairs=','.join('{"%d","%d"}'%(x,y) for x,y in seeds)
    markers=','.join('{%d,%d}'%(x%check.M,y%check.M) for x,y in seeds)
    source=Path('cover.cpp').read_text()
    source=source.replace('#include <iostream>','#include <iostream>\n#include <map>')
    source=source.replace('void run(int d, int cap){', '''
const char *pairs[][2]={'''+pairs+'''};
const map<pair<I,I>,int> markers=[]{
    long coords[][2]={'''+markers+'''};
    map<pair<I,I>,int> lut;
    for(int i=0;i<24;i++)lut[{coords[i][0],coords[i][1]}]=i;
    return lut;
}();
void run(int d, int cap){''')
    source=source.replace('if(zero(x,y,d)){','if(markers.count({x,y})){')
    source=source.replace('if(F!=(2*xx-yy+a)*T)continue;', '''int id=markers.at({x,y});
           if(xx!=Z(pairs[id][0]) || yy!=Z(pairs[id][1])) continue;
           assert(F!=(2*xx-yy+a)*T);
           cout<<"found "<<id<<endl;''')
    with TemporaryDirectory(dir='.') as folder:
        testsrc=Path(folder)/'inject.cpp'
        exe=Path(folder)/'inject'
        for sign,expected in [(-1,set(range(24))),(1,set())]:
            testsrc.write_text(source.replace('I sgn=-1','I sgn='+str(sign)))
            subprocess.run(['c++','-O3','-std=c++17',*shlex.split(os.environ.get('CPPFLAGS','')),str(testsrc),*shlex.split(os.environ.get('LDFLAGS','')),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
            r=subprocess.run([str(exe),'15','15','2048'],text=True,capture_output=True,check=True)
            hits={int(row.split()[1]) for row in r.stdout.splitlines() if row.startswith('found')}
            assert hits==expected
            print('sign',sign,'recovered',len(hits),'of',len(seeds),'known noncollision coordinates at',seeds[0][1].bit_length(),'through',seeds[-1][1].bit_length(),'bits')
if __name__=='__main__':
    main()
```
