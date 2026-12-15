#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <cmath>
#include <sstream>
using namespace std;
struct Row{int b,n,x[12];};
using I=long long;
const I S=100000000000000LL;
int main(){
 vector<Row>A;
 string line;
 while(getline(cin,line)){
    Row r{}; istringstream row(line);row>>r.b;int x;
    while(row>>x){if(r.n>=12)return 2;r.x[r.n++]=x;}
    if(r.n!=2*(r.b+1))return 3;
    A.push_back(r);
 }
 int h=100000,m=A.size();
 vector<double> y(m), u(h+1,.25),v(u),l(h+1),step(h+1),q(m);
 for(int i=0;i<m;i++){
    auto&r=A[i];q[i]=1./r.x[r.n-1];
    for(int j=0;j<r.n;j++)step[r.x[j]]+=q[i];
 }
 for(double &f:step) f=1.4/max(1e-12,f);
 vector<I> best;I top=0;
 for(int t=1;t<=4000;t++){
    fill(l.begin(),l.end(),0.);
    for(int i=0;i<m;i++){
        auto &r=A[i]; double z=r.b;
        for(int j=0;j<r.n;j++)z-=v[r.x[j]];
        double w=y[i]=max(0.,y[i]+.68*q[i]*z/r.n);
        for(int j=0;j<r.n;j++)l[r.x[j]]+=w;
    }
    for(int j=1;j<=h;j++){
        double f=clamp(u[j]+step[j]*(l[j]-1./j),0.,1.);
        v[j]=2*f-u[j];u[j]=f;
    }
    if(t%200==0){
        vector<I>left(h+1),val(m);
        for(int j=1;j<=h;j++)left[j]=S/j;
        I total=0;
        for(int pass=0;pass<2;pass++)for(int i=0;i<m;i++){
            auto&r=A[i];double f=1;
            for(int j=0;j<r.n;j++)f=max(f,l[r.x[j]]*r.x[j]);
            I w=pass?S:I(S*y[i]/f);
            for(int j=0;j<r.n;j++)w=min(w,left[r.x[j]]);
            for(int j=0;j<r.n;j++)left[r.x[j]]-=w;
            val[i]+=w;total+=r.b*w;
        }
        if(total>top){top=total;best.swap(val);}
        cout<<t<<" "<<top<<endl;
    }
 }
 ofstream out("harmonic.txt");
 for(int i=0;i<m;i++)if(best[i])out<<i<<" "<<best[i]<<"\n";
}
