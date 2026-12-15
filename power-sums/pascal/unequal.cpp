// Exact sign brackets for a<c. Requires GMP and C++17.
#include <gmpxx.h>
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
using namespace std;
using U=unsigned long;
static_assert(sizeof(U)>=8);
struct Shape {
    U d,a,c,t;
    // Three segments of factors, separated at c and d-a.
    int sign(U j) const {
        mpz_class lo[3]={1,1,1},hi[3]={1,1,1};
        for(U k=0;k<d;k++){
            int i=(k>=c)+(k>=d-a);
            lo[i]*=j-k;
            hi[i]*=j+t+1+k;
        }
        mpz_class D=lo[0]*lo[1]*(hi[2]-lo[2])-(hi[0]-lo[0])*hi[1]*hi[2];
        return sgn(D);
    }
    bool guess(U j) const {
        double p[3]={1,1,1};
        for(U k=0;k<d;k++)
            p[(k>=c)+(k>=d-a)]*=double(j-k)/(j+t+1+k);
        return p[0]*p[1]*(1-p[2])>1-p[0];
    }
    U search() const {
        U l=d,h=1UL<<55;
        while(h-l>1){
            U m=(l+h)/2;
            if(guess(m)) h=m; else l=m;
        }
        // Only exact signs certify the bracket. Repair either endpoint.
        int L=sign(l),H=sign(h);
        if(L>0){l=d;L=sign(l);}
        if(H<0){h=1UL<<55;H=sign(h);}
        if(L==0) return l;
        if(L>0) return 0;
        if(H<0) throw runtime_error("no bracket");
        if(H==0) return h;
        while(h-l>1){
            U m=(l+h)/2;
            int s=sign(m);
            if(!s) return m;
            if(s<0) l=m; else h=m;
        }
        return 0;
    }
};
int main(int argc,char**argv){
    int start=argc>1?atoi(argv[1]):3, end=argc>2?atoi(argv[2]):48;
    if(start<3 || end>256 || start>end) return 2;
    for(U a=1;a<=2;a++) for(U b=a;b<=2;b++) for(U t=0;t<100;t++){
        U d=a+b,z=t+d,j=z*(z-1)/2;
        if(Shape{d,a,a,t}.search()!=(j<d?0:j)) return 3;
    }
    for(int d=start;d<=end;d++){
        U count=0;
        for(int a=1;2*a<d;a++) for(int c=a+1;c<=d-a;c++){
            int bound=2*a*d-a*a-c*c;
            for(int t=0;(c-a)*t<bound;t++){
                Shape s{U(d),U(a),U(c),U(t)};
                U j=s.search();
                if(j){cout<<"HIT "<<d<<" "<<a<<" "<<c<<" "<<t<<" "<<j<<endl;return 1;}
                count++;
            }
        }
        cout<<d<<" "<<count<<endl;
    }
}
