// c++ -O3 -std=c++17 pools.cpp -o pools && ./pools 10000
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <queue>
#include <set>
#include <vector>
using namespace std;
using Edge=array<int,4>;
using Pair=pair<int,int>;
long long cube(int n){return 1LL*n*n*n;}
struct Row {
    int a,b;
    long long value() const {return cube(a)+cube(b);}
    bool operator<(const Row &s)const{return value()>s.value();}
};
vector<Edge> edges(int n){
    priority_queue<Row> heap;
    for(int a=1;a<=n;++a)heap.push({a,a});
    vector<Edge> out;
    vector<Row> bucket;
    long long previous=0;
    while(!heap.empty()){
        auto r=heap.top(); heap.pop();
        if(r.value()!=previous)bucket.clear();
        previous=r.value();
        for(auto s:bucket){
            Edge e{r.a,r.b,s.a,s.b};
            sort(e.begin(),e.end());
            assert(adjacent_find(e.begin(),e.end())==e.end());
            out.push_back(e);
        }
        bucket.push_back(r);
        if(++r.b<=n)heap.push(r);
    }
    sort(out.begin(),out.end());
    return out;
}
int main(int argc,char**argv){
    if(argc!=2)return 1;
    int n=stoi(argv[1]);
    if(n<1||n>100000)return 2;
    vector<int> p(n+1,1),omega(n+1);
    for(int i=2;i<=n;i++)if(p[i]==1)
        for(int j=i;j<=n;j+=i)p[j]=i;
    for(int i=2;i<=n;i++)omega[i]=1+omega[i/p[i]];
    auto all=edges(n);
    cout<<"N,pool,roots,collisions,pair_packing,shared_large_prime,greedy_survivors\n";
    for(int k=0;k<4;k++){
        auto keep=[&](int a){
            bool large=1LL*p[a]*p[a]>n;
            return k==0||(k==1&&large)||(k==2&&!large)||(k==3&&omega[a]%2==0);
        };
        int size=0,count=0,packed=0,shared=0;
        for(int i=1;i<=n;i++)size+=keep(i);
        set<Pair> used;
        vector<bool> removed(n+1);
        int survivors=size;
        for(auto e:all)if(all_of(e.begin(),e.end(),keep)){
            count++;
            shared+=all_of(e.begin(),e.end(),[&](int a){return p[a]==p[e[0]]&&1LL*p[a]*p[a]>n;});
            vector<Pair> ps;
            for(int a:e)for(int b:e)if(a<b)ps.push_back({a,b});
            if(none_of(ps.begin(),ps.end(),[&](Pair x){return used.count(x);})){
                used.insert(ps.begin(),ps.end());packed++;
            }
            if(none_of(e.begin(),e.end(),[&](int a){return removed[a];})){
                removed[e[0]]=true;survivors--;
            }
        }
        for(auto e:all)assert(any_of(e.begin(),e.end(),[&](int a){return !keep(a)||removed[a];}));
        cout<<n<<','<<array<const char*,4>{"all","large","smooth","evenOmega"}[k]<<','<<size<<','<<count<<','<<packed<<','<<shared<<','<<survivors<<'\n';
    }
}
