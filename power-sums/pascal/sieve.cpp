// c++ -std=c++17 -O3 sieve.cpp -o /tmp/pascal-sieve
#include <iostream>
#include <vector>
using namespace std;
using I = long long;
int mod(I x,int p){ return (x%p+p)%p; }
struct Table {
    int p;
    vector<vector<int>> roots;
    vector<vector<bool>> ok;
    Table(int p,int d,int a):p(p),roots(p),ok(p,vector<bool>(p)){
        for(int u=0;u<p;u++) for(int z=0;z<p;z++){
            int m=mod(z*z-u,p), j=mod((m-z)*((p+1)/2),p);
            int L[65]={1},R[65]={1};
            for(int k=1;k<=d;k++){
                L[k]=L[k-1]*mod(j-k+1,p)%p;
                R[k]=R[k-1]*mod(m-j-k+1,p)%p;
            }
            if(mod(R[d]+L[d]-L[a]*R[d-a]-L[d-a]*R[a],p)==0){
                roots[u].push_back(z);
                ok[u][z]=true;
            }
        }
    }
};
int main(int argc,char**){
    bool control = argc>1;
    for(int d=control?2:4;d<=(control?4:32);d++){
        I count=0;
        for(int a=1;a<=d/2;a++){
            if((d-a<=2)!=control) continue;
            vector<Table> T;
            for(int p:{101,103,107,109,113,127,131,137,139,149,151,157}) T.emplace_back(p,d,a);
            for(int u=-2*d*d;u<=25*d*d;u+=2){
                const Table *base=&T[0];
                for(auto &t:T)
                    if(t.roots[mod(u,t.p)].size()<base->roots[mod(u,base->p)].size()) base=&t;
                for(int r:base->roots[mod(u,base->p)]){
                    for(I z=r;z<=101*d*d;z+=base->p){
                        I m=z*z-u, j=(m-z)/2;
                        if(z<d || j<d || m>=10000LL*d*d*d*d) continue;
                        bool hit=true;
                        for(auto &t:T) if(!t.ok[mod(u,t.p)][z%t.p]){hit=false;break;}
                        if(hit){cout<<a<<" "<<d-a<<" "<<m-d<<" "<<j<<"\n";count++;}
                    }
                }
            }
        }
        cerr<<d<<" "<<count<<endl;
    }
}
