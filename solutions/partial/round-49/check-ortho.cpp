#include <bits/stdc++.h>
using namespace std;constexpr int N=4096,M=N-1;int E[2*M],L[N];
int mul(int a,int b){return a&&b?E[L[a]+L[b]]:0;}
int powf(int x,int p){return x?E[(long long)L[x]*p%M]:0;}
using P=pair<int,int>;
vector<int> ortho(vector<P> t){
 vector<int> f(N),o(N);
 for(int x=0;x<N;x++)for(auto [e,c]:t)f[x]^=mul(c,powf(x,e));
 for(int a=1;a<N;a++){
  int b[12]={};
  for(int j=0;j<12;j++){int z=f[a^(1<<j)]^f[a]^f[1<<j]^f[0];while(z){int p=31-__builtin_clz(z);if(b[p])z^=b[p];else{b[p]=z;break;}}}
  int count=0;for(int j=0;j<12;j++)count+=b[j]!=0;if(count!=11)throw runtime_error("not APN");
  for(int v=1;v<N;v++){bool ok=1;for(int j=0;j<12;j++)if(__builtin_parity(v&b[j])){ok=0;break;}if(ok){o[a]=v;break;}}
 }
 return o;
}
struct Sig{long long zeros;map<vector<pair<int,int>>,int> rows;map<int,long long> wal;};
Sig sig(vector<int> o,bool full){
 Sig s{};int c[N];
 for(int a=1;a<N;a++){fill(c,c+N,0);for(int x=0;x<N;x++)c[o[x]^o[x^a]]++;map<int,int> hist;for(int y=0;y<N;y++)hist[c[y]]++;s.zeros+=hist[0];if(full)s.rows[vector<P>(hist.begin(),hist.end())]++;}
 if(full)for(int v=1;v<N;v++){for(int x=0;x<N;x++)c[x]=1-2*__builtin_parity(v&o[x]);for(int h=1;h<N;h*=2)for(int i=0;i<N;i+=2*h)for(int j=0;j<h;j++){int a=c[i+j],b=c[i+j+h];c[i+j]=a+b;c[i+j+h]=a-b;}for(int x:c)s.wal[abs(x)]++;}
 return s;
}
int main(){
 int x=1;bool seen[N]={};for(int i=0;i<M;i++){assert(!seen[x]);seen[x]=true;E[i]=x;L[x]=i;x<<=1;if(x&N)x^=0x1053;}assert(x==1);
 for(int i=M;i<2*M;i++)E[i]=E[i-M];
 vector<vector<P>> candidates={{{3,1},{528,128},{33,1154},{258,1170}},{{3,1},{528,128},{48,1415},{768,4075}}};
 vector<Sig> cs;
 for(auto t:candidates){cs.push_back(sig(ortho(t),true));cout<<"candidate "<<cs.back().zeros<<" row types "<<cs.back().rows.size()<<" walsh types "<<cs.back().wal.size()<<endl;}
 int equal=0;
 for(int k:{1,5,7,11}){int j=(3*k)%4,p=1<<(3*j),h=1<<((3*(4-j)+k)%12);
  for(int e:{7,14,28,49,56,77,91,98}){
   vector<P> t={{(1<<k)+1,1},{p+h,E[e]}};auto o=ortho(t);auto z=sig(o,false);
   if(z.zeros==cs[0].zeros||z.zeros==cs[1].zeros){auto s=sig(o,true);equal++;cout<<"parent "<<k<<" "<<e<<" zeros "<<s.zeros<<" rows "<<s.rows.size()<<" walsh "<<s.wal.size();for(auto &a:cs){assert(s.rows==a.rows&&s.wal==a.wal);cout<<" "<<(s.rows==a.rows)<<"/"<<(s.wal==a.wal);}cout<<endl;}
  }
 }
 assert(equal==16);
}
