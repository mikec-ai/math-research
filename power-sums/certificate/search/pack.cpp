#include <array>
#include <iostream>
#include <vector>
#include <queue>
#include <algorithm>
using namespace std;
using Edge=array<int,4>;
int main(int argc,char**argv){
 if(argc!=2)return 1;
 int steps=stoi(argv[1]);if(steps!=40 && steps!=60)return 2;
 vector<Edge>E;
 Edge e;while(cin>>e[0]>>e[1]>>e[2]>>e[3])E.push_back(e);
 for(int h=12;;h=min(100000,h+max(1,h/steps))){
   vector<vector<int>> adj(h+1);
   int n=0;
   while(n<(int)E.size()&&E[n][3]<=h){for(int x:E[n])adj[x].push_back(n);n++;}
   vector<int>d(n),out;
   vector<vector<int>> buckets(1);
   int low=10000000;
   auto add=[&](int i){
    if(d[i]>=(int)buckets.size())buckets.resize(d[i]+1);
    buckets[d[i]].push_back(i); low=min(low,d[i]);
   };
   for(int j=0;j<n;j++){int i=steps==40?n-1-j:j;for(int x:E[i])d[i]+=adj[x].size();add(i);}
   while(low<(int)buckets.size()){
    if(buckets[low].empty()){low++;continue;}
    int i=buckets[low].back();buckets[low].pop_back();
    if(d[i]!=low)continue;
    out.push_back(i);
    for(int x:E[i])for(int j:adj[x])if(d[j]){
     d[j]=0;
     for(int y:E[j])for(int k:adj[y])if(d[k]){d[k]--;add(k);}
    }
   }
   sort(out.begin(),out.end());cout<<h;for(int i:out)cout<<" "<<i;cout<<"\n";
   if(h==100000)break;
 }
}
