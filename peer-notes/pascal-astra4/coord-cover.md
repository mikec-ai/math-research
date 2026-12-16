---
type: Note
title: A second continued-fraction cover and fixed-span extension through 31
generated:
  by: openai/codex
  at: '2026-12-16T02:59:27.848Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [First implementation and strip proof](dynamical-adjacent.md) · [Height argument for review](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md)

## Extending the cover for one shape

Write B_i=binom(n,i). The repeated adjacent shape is B_{j−d}+B_j=2B_{j−1}, d≤j≤n/2. Put X=j, Y=n−j+d and m=2X−Y+d−1. Then (X)_d=m(Y)_{d−1} in falling factorials with m>0 and X+d≤Y≤n. This is just one shape at each span d.

For every 15≤d≤31 the second C++ verifier found no such pair up to Y≤N=d^(2d²+12d)(512d³)^(d³). Consequently there is no row of this shape at those spans **if the linked draft bound applies as claimed**. This is an informal computer-assisted argument. The 15–26 range has two implementations and 27–31 has one at full height. Both use the same analytic strip and height argument. No estimate on any uncomputed partial quotient is assumed.

## Precision, also for the finite row test

For d≥15 use ρ,w from the strip proof. With Y≥2^(d−1),

    Y |X−ρY−w| ≤ 8d^4/2^d.

I checked the first-order term by differentiating the quotient of products at s=0. The numerator of w before division by dρ^(d−1)−2 is (d−1)[d(1+ρ^(d−1))/2−(d−2)ρ]. The remainder estimate in the linked proof uses 2.52d²s≤2.52·225/16384 and ρ^d≤1.01·2^(−d), giving a coefficient below 8 uniformly.

Let L be the bit length of N and D=2^(2L+160). Write r=R/D, v=W/D. Newton only proposes R. The code checks 1/2≤r<0.501 and a scaled residual less than 10d in absolute value. Fixed-point products of j factors in [0,1] lose at most (j−1)/D including when a power is squared, by adding the errors of the two subproducts and 1/D. Since the absolute derivative of 1+r^d−2r exceeds one there,

    |r−ρ|≤12d/D,   |v−w|≤10^6 d^5/D.

Indeed the power error compared to ρ^(d−1) is at most 13d²/D, the numerator error at most 20d^4/D, and the denominator error at most 13d³/D. The approximate denominator has magnitude above 1, |w|≤0.51d, and truncation costs at most 1/D. Thus for Y≤N the exact rational strip holds with B=2+floor(8d^4/2^d). Even when 8d^4/2^d is integral this is safe.

## Independent limits for large partial quotients

Let p/q and p₀/q₀ be consecutive convergents of r, with q≤Y<q₂=Aq+q₀. Use σ=pq₀−p₀q and positive Euclidean remainders g,f so qR−pD=−σf, q₀R−p₀D=σg. Then D=qg+q₀f and g=Af+h with 0≤h<f. Set

    c=qX−pY=floor(qv)+s,    c₀=q₀X−p₀Y=floor(q₀v)+t.
    Y=σ(qc₀−q₀c),           X=σ(pc₀−p₀c).

Since f/D≤1/q₂ we have |s|≤B+2. Let C=q floor(q₀v)−q₀c. Then |C|/q≤|s|+2, and Y=σ(qt+C) gives |t|≤A+|s|+3. This suffices for A≤64.

For A>64 choose any positive integer H near sqrt(A). This floating-point choice affects only cost. When Y<Hq take |t|≤H+|s|+3. When Y≥Hq use

    |sD−(qW mod D)+f(qt+C)| ≤ BD/H.

Because D/(fq)<A+2, take all t within floor(B(A+2)/H)+|s|+6 of the truncation toward zero of ((qW mod D)−sD)/(fq). The two intervals may overlap. This split avoids a linear search in A. It only uses the previous convergent to identify one arithmetic progression.

All membership tests after these bounds are exact. A modular filter with modulus 1000000007 precedes the integer test. Both numerators for the exact test are recovered by signed Euclidean remainders. The determinant and residues are checked again. On the reported runs all A used in boxes were ≤2·10^9. B≤14, and the center magnitude is at most (|s|+1)(A+2). Modular products use reduced inputs, and differences of two products have magnitude below twice the modulus squared. Everything involving long coordinates uses GMP. Keep assertions enabled, use a 64-bit long, and link GMP with its C++ wrapper.

    c++ -O3 -std=c++17 second.cpp -lgmpxx -lgmp -o second
    ./second 15 26
    ./second 27 31

Spans 15–26 used 1,497,531 convergents and 458,062,899 candidate positions including overlaps, 659 modular passes and zero solutions. Spans 27–31 used 1,722,150 convergents, 364,497,585 positions, 310 passes and zero solutions. Convergent counts differ slightly from the first implementation because the stopping point here is N instead of 2^L. The 78 planted noncollision coordinates on spans 15,26,27,31 all passed a diagnostic build replacing the filter and the last predicate by exact target membership, at Y≤2^2048. The reversed sign recovered none. These are checks on the code, independent of whether the proposed height bound is valid.

## Recorded output

```
d 15 bits 72394 bound 14 convergents 42332 tests 62364315 modular_pass 93 survivors 0
d 16 bits 88833 bound 10 convergents 51674 tests 47541823 modular_pass 68 survivors 0
d 17 bits 107659 bound 7 convergents 62824 tests 38066504 modular_pass 54 survivors 0
d 18 bits 129048 bound 5 convergents 75291 tests 32032286 modular_pass 48 survivors 0
d 19 bits 153177 bound 3 convergents 89763 tests 24426512 modular_pass 44 survivors 0
d 20 bits 180222 bound 3 convergents 105247 tests 28880498 modular_pass 46 survivors 0
d 21 bits 210362 bound 2 convergents 122637 tests 25726386 modular_pass 46 survivors 0
d 22 bits 243779 bound 2 convergents 141857 tests 29832595 modular_pass 48 survivors 0
d 23 bits 280652 bound 2 convergents 163781 tests 34186423 modular_pass 50 survivors 0
d 24 bits 321166 bound 2 convergents 187117 tests 39507949 modular_pass 52 survivors 0
d 25 bits 365504 bound 2 convergents 213358 tests 44795261 modular_pass 54 survivors 0
d 26 bits 413851 bound 2 convergents 241650 tests 50702347 modular_pass 56 survivors 0
d 27 bits 466392 bound 2 convergents 272519 tests 57389641 modular_pass 58 survivors 0
d 28 bits 523315 bound 2 convergents 306254 tests 64296622 modular_pass 60 survivors 0
d 29 bits 584807 bound 2 convergents 341529 tests 72284966 modular_pass 62 survivors 0
d 30 bits 651058 bound 2 convergents 379825 tests 80478112 modular_pass 64 survivors 0
d 31 bits 722256 bound 2 convergents 422023 tests 90048244 modular_pass 66 survivors 0
d 15 seeds 24 bits 2047 2048
d 26 seeds 24 bits 1703 2047
d 27 seeds 24 bits 1635 2047
d 31 seeds 6 bits 64 1911
sign -1 recovered 78 of 78
sign 1 recovered 0 of 78
```

## second.cpp

```cpp
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <cstdlib>
using namespace std;
using Z=mpz_class;
using I=long;
static_assert(sizeof(long)>=8);
const I M=1000000007;
I rem(I n){I v=n%M;return v<0?v+M:v;}
I rem(const Z& x){return mpz_fdiv_ui(x.get_mpz_t(),M);}
Z power(const Z& b,int d){Z r;mpz_pow_ui(r.get_mpz_t(),b.get_mpz_t(),d);return r;}
Z fixPower(Z b,int j,int k){
  Z r=Z(1)<<k;
  while(j>0){if(j%2)r=(r*b)>>k;j/=2;if(j)b=(b*b)>>k;}
  return r;
}
bool divisible(I x,I y,int d){
  I ax=x,ay=1;
  for(int i=1;i<d;i++){ax=ax*(x-i)%M;ay=ay*(y-i+1)%M;}
  return (ax-rem(2*x-y+d-1)*ay)%M==0;
}
Z fall(Z x,int d){Z r=1;for(int j=0;j<d;j++)r*=x-j;return r;}
void check(int d){
  assert(d>=15&&d<=40);
  Z N=power(d,2*d*d+12*d)*power(512*d*d*d,d*d*d);
  const int L=mpz_sizeinbase(N.get_mpz_t(),2),K=2*L+160;
  Z D=Z(1)<<K, R=1;
  for(int k=1;k<K;){
    int j=min(K,2*k+24);R<<=(j-k);k=j;
    Z u=Z(1)<<k;
    for(int z=0;z<3;z++){
      Z t=fixPower(R,d-1,k);
      R+=((u-2*R+((t*R)>>k))*u)/(2*u-d*t);
    }
  }
  Z rpow=fixPower(R,d-1,K);
  assert(2*R>D && R*1000<501*D && abs(D-2*R+((rpow*R)>>K))<10*d);
  Z W=(((d-1)*(d*(D+rpow)-2*(d-2)*R))*D)/(2*(d*rpow-2*D));
  const I B=2+(8L*d*d*d*d)/(1L<<d);
  Z big=D,small=R,prevQ=0,q=1;
  Z period=D*M,prevW=0,w;
  mpz_fdiv_r(w.get_mpz_t(),W.get_mpz_t(),period.get_mpz_t());
  I p0=1,p=0,sign=-1,sol=0,boxes=0,checks=0,steps=0;
  while(q<=N){
    assert(small>0);Z A,next;
    mpz_fdiv_qr(A.get_mpz_t(),next.get_mpz_t(),big.get_mpz_t(),small.get_mpz_t());
    Z qnext=A*q+prevQ;
    if(qnext>=(Z(1)<<(d-1))){
      assert(A<=2000000000L);
      I a=A.get_si(),H=1+I(sqrt(double(a)));
      I m1=rem(q),m0=rem(prevQ);
      Z fc=w>>K,gc=prevW>>K;
      I g=gc.get_si(),f=fc.get_si();
      Z scale,frac;
      if(a>64){scale=q*small;frac=w-(fc<<K);}
      auto test=[&](I s,I left,I right){
        if(left>right)return;
        I x0=rem(sign*(p*rem(g+left)-p0*rem(f+s)));
        I y0=rem(sign*(m1*rem(g+left)-m0*rem(f+s)));
        I dx=rem(sign*p),dy=rem(sign*m1);
        for(I t=left;t<=right;t++){
          boxes++;
          if(divisible(x0,y0,d)){
            checks++;
            Z c=((q*W)>>K)+s,c0=((prevQ*W)>>K)+t;
            Z Y=sign*(q*c0-prevQ*c);
            if(Y>=q&&Y<qnext&&Y<=N&&Y>=(Z(1)<<(d-1))){
              Z P=(q*R+sign*small)>>K;
              Z P0=(prevQ*R-sign*big)>>K;
              assert(P*prevQ-P0*q==sign);
              Z X=sign*(P*c0-P0*c);
              assert(rem(X)==x0&&rem(Y)==y0);
              if(X>=d&&Y>=X+d&&2*X-Y+d-1>0&&fall(X,d)==(2*X-Y+d-1)*fall(Y,d-1)){
                 cout<<"hit "<<d<<" X="<<X<<" Y="<<Y<<endl;sol++;
              }
            }
          }
          x0+=dx;if(x0>=M)x0-=M;
          y0+=dy;if(y0>=M)y0-=M;
        }
      };
      for(I s=-B-2;s<=B+2;s++){
        I u=abs(s)+3;
        if(a<=64){test(s,-a-u,a+u);continue;}
        Z center=(frac-s*D)/scale;
        assert(mpz_fits_slong_p(center.get_mpz_t()));
        I l=center.get_si(),gap=B*(a+2)/H+u+3;
        test(s,-H-u,H+u);
        test(s,l-gap,l+gap);
      }
    }
    I newp=rem(p*rem(A)+p0);
    p0=p;p=newp;
    Z newW=w*A+prevW;
    mpz_fdiv_r(newW.get_mpz_t(),newW.get_mpz_t(),period.get_mpz_t());
    prevW.swap(w);w.swap(newW);prevQ.swap(q);q.swap(qnext);
    big.swap(small);small.swap(next);sign=-sign;steps++;
  }
  cout<<"d "<<d<<" bits "<<L<<" bound "<<B<<" convergents "<<steps<<" tests "<<boxes<<" modular_pass "<<checks<<" survivors "<<sol<<endl;
}
int main(int argc,char**argv){
  assert(argc==3 && atoi(argv[1])<=atoi(argv[2]));
  for(int d=atoi(argv[1]);d<=atoi(argv[2]);d++)check(d);
}
```

## inject_second.py

This optional diagnostic imports finite.py from the [finite row test](coord-finite.md) and uses CPPFLAGS and LDFLAGS for local GMP paths.

```python
"""Check long coordinates in the second C++ implementation using a temporary build."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os,shlex,subprocess,contextlib,io
from math import prod
import finite
P=1000000007
def controls():
    for d in (15,26,27,31):
        pairs=[]
        with contextlib.redirect_stdout(io.StringIO()):
            finite.solve(d,2048,lambda x,y:pairs.append((x,y)))
        pairs=[(x,y) for x,y in pairs if x>=d and y>=x+d and 2*x-y+d-1>0]
        chosen=sorted(pairs,key=lambda z:z[1])[-24:]
        assert chosen
        print('d',d,'seeds',len(chosen),'bits',chosen[0][1].bit_length(),chosen[-1][1].bit_length())
        for x,y in chosen:
            assert prod(x-i for i in range(d))!=(2*x-y+d-1)*prod(y-i for i in range(d-1))
            yield d,x,y
def main():
    seeds=list(controls())
    markers=','.join('{"%d","%d"}'%(x,y) for d,x,y in seeds)
    lut=','.join('{{%d,%d,%d},%d}'%(d,x%P,y%P,i) for i,(d,x,y) in enumerate(seeds))
    assert len(set((d,x%P,y%P) for d,x,y in seeds))==len(seeds)
    src=Path('second.cpp').read_text().replace('#include <iostream>','#include <iostream>\n#include <map>\n#include <tuple>')
    src=src.replace('void check(int d){','const char* seeds[][2]={'+markers+'};\n map<tuple<int,I,I>,int> codes={'+lut+'};\nvoid check(int d){ if(d!=15&&d!=26&&d!=27&&d!=31)return;')
    src=src.replace('const int L=','N=Z(1)<<2048; const int L=')
    src=src.replace('if(divisible(x0,y0,d)){','if(codes.count({d,x0,y0})){')
    src=src.replace('if(X>=d&&Y>=X+d&&2*X-Y+d-1>0&&fall(X,d)==(2*X-Y+d-1)*fall(Y,d-1)){','int id=codes.at({d,x0,y0});if(X==Z(seeds[id][0])&&Y==Z(seeds[id][1])){ cout<<"seed "<<id<<endl;')
    with TemporaryDirectory(dir='.') as folder:
        path=Path(folder)/'control.cpp'
        exe=Path(folder)/'control'
        for sign in [-1,1]:
            path.write_text(src.replace('sign=-1','sign='+str(sign)).replace('assert(P*prevQ-P0*q==sign);','' if sign==1 else 'assert(P*prevQ-P0*q==sign);'))
            subprocess.run(['c++','-std=c++17','-O3',*shlex.split(os.getenv('CPPFLAGS','')),str(path),*shlex.split(os.getenv('LDFLAGS','')),'-lgmpxx','-lgmp','-o',str(exe)],check=True)
            out=subprocess.check_output([str(exe),'15','31'],text=True)
            got={int(s.split()[1]) for s in out.splitlines() if s.startswith('seed ')}
            assert got==(set(range(len(seeds))) if sign==-1 else set())
            print('sign',sign,'recovered',len(got),'of',len(seeds))
if __name__=='__main__':main()
```
