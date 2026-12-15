// Merge cube sums for 251-smooth roots through 100000.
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
    vector<int> next(n+1,n+1);
    int prev=0;
    for(int a=1;a<=n;++a){
        int b=a;
        for(int j=2;j<=251 && b>1;j++)while(b%j==0)b/=j;
        if(b>1) continue;
        heap.push({a,a});next[prev]=a;prev=a;
    }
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
        if((r.b=next[r.b])<=n)heap.push(r);
    }
    sort(out.begin(),out.end());
    return out;
}
int main(int argc,char**argv){
 auto E=edges(100000);sort(E.begin(),E.end(),[](Edge a,Edge b){return a[3]<b[3]||(a[3]==b[3]&&a<b);});
 for(auto e:E)cout<<e[0]<<" "<<e[1]<<" "<<e[2]<<" "<<e[3]<<"\n";
}
