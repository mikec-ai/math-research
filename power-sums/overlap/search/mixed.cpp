#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <cmath>
#include <sstream>
using namespace std;
struct Row{int b,n,x[12];};
const int S=1000000;
int main(int argc,char**argv){
 vector<Row>A;
 string line;
 while(getline(cin,line)){
    Row r{}; istringstream row(line);row>>r.b;int x;
    while(row>>x){if(r.n>=12)return 2;r.x[r.n++]=x;}
    if(r.n!=2*(r.b+1))return 3;
    A.push_back(r);
 }
 vector<float> y(A.size());
 int m=0;
 for(int h=250;;h=min(100000,h+max(1,h/atoi(argv[1])))){
    while(m<A.size()&&A[m].x[A[m].n-1]<=h)m++;
    vector<float>u(h+1,.25f),v(u),l(h+1),step(h+1);
    for(int i=0;i<m;i++)for(int j=0;j<A[i].n;j++)step[A[i].x[j]]+=1;
    for(float &f:step) f=1.4f/max(1.f,f);
    vector<int> best;long long top=0;
    for(int t=1;t<=atoi(argv[2]);t++){
        fill(l.begin(),l.end(),0.f);
        for(int i=0;i<m;i++){
            auto &r=A[i]; float z=r.b;
            for(int j=0;j<r.n;j++)z-=v[r.x[j]];
            float w=y[i]=max(0.f,y[i]+.68f*z/r.n);
            for(int j=0;j<r.n;j++)l[r.x[j]]+=w;
        }
        for(int j=1;j<=h;j++){
            float f=clamp(u[j]+step[j]*(l[j]-1),0.f,1.f);
            v[j]=2*f-u[j];u[j]=f;
        }
        if(t%100==0){
            vector<int>left(h+1,S),val(m);
            long long total=0;
            for(int pass=0;pass<2;pass++)for(int i=0;i<m;i++){
                auto&r=A[i];float f=1;
                for(int j=0;j<r.n;j++)f=max(f,l[r.x[j]]);
                int w=pass?S:int(S*y[i]/f);
                for(int j=0;j<r.n;j++)w=min(w,left[r.x[j]]);
                for(int j=0;j<r.n;j++)left[r.x[j]]-=w;
                val[i]+=w;total+=1LL*r.b*w;
            }
            if(total>top){best.swap(val);top=total;}
        }
    }
    cout<<h<<" "<<m<<" "<<double(top)/S<<endl;
    ofstream out("mix/"+to_string(h));
    for(int i=0;i<m;i++)if(best[i])out<<i<<" "<<best[i]<<"\n";
    if(h==100000)break;
 }
}
