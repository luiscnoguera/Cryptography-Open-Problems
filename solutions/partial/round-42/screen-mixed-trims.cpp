#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <string>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
int pc(int x){return popcount((unsigned)x)&1;}
bool apn(vector<int> const&F){int N=F.size();vector<int>d(N);for(int a=1;a<N;a++){fill(d.begin(),d.end(),0);for(int x=0;x<N;x++)if(++d[F[x]^F[x^a]]>2)return false;}return true;}
int main(int argc,char**argv){
 for(auto [n,p]:(argc>1?vector<pair<int,int>>{{8,0x11d}}:vector<pair<int,int>>{{6,0x43},{8,0x11d},{10,0x409}})){
 int N=1<<n,M=N-1,K=N/2;
 vector<int> ex(M),lg(N,-1);
 int v=1;for(int i=0;i<M;i++){if(lg[v]>=0){cerr<<"bad "<<n<<"\n";return 1;}ex[i]=v;lg[v]=i;v<<=1;if(v&N)v^=p;}
 vector<vector<int>> seeds;
 for(int s=1;s<n/2;s++)if(gcd(s,n)==1){
    vector<int> f(N);for(int x=1;x<N;x++)f[x]=ex[lg[x]*(1+(1<<s))%M];seeds.push_back(f);
 }
 if(n==8){
  for(int i=1;i<=2;i++){vector<int> f(N);
   for(int x=1;x<N;x++){
    int w=ex[lg[x]*(i==1?9:3)%M];
    int t=0;for(int l=0;l<n;l++)t^=ex[(lg[w]<<l)%M];
    f[x]=ex[lg[x]*(i==1?3:9)%M]^t;
   }
   if(apn(f))seeds.push_back(f);
  }
 }
 if(argc>1){
   seeds.clear();
   ifstream src(argv[1]); if(!src)return 8;
   string line;
   while(getline(src,line)){
     for(char &c:line)if(c=='{'||c=='}'||c==',')c=' ';
     istringstream is(line); vector<int> f;int x;
     while(is>>x)f.push_back(x);
     if(f.size()!=256||f[0]!=0||any_of(f.begin(),f.end(),[](int b){return b<0||b>255;}))return 9;
     seeds.push_back(f);
   }
 }
 unsigned long long total=0, found=0, abtotal=0;
 vector<int> gen(K);iota(gen.begin(),gen.end(),0);
 mt19937 rng(20261216);
 shuffle(gen.begin(),gen.end(),rng);
 for(int seed=0;seed<(int)seeds.size();seed++){
  const auto &F=seeds[seed];
  unsigned long long attempts=0,apns=0,ab=0;
  vector<int> directions; if(argc>1)directions={1,128};else {directions.resize(seed<2?1:N-1);iota(directions.begin(),directions.end(),1);}
  for(int e:directions){
   int pivot=bit_width((unsigned)e)-1;
   auto expand=[&](int i){int lo=i&((1<<pivot)-1); return lo|((i^lo)<<1);};
   vector<int> all(K),diff(K);
   for(int i=0;i<K;i++){auto x=expand(i);all[i]=F[x];diff[i]=F[x]^F[x^e];}
   int v=1;while(v<N && any_of(diff.begin(),diff.end(),[&](int y){return pc(v&(y^F[e]));}))v++;
   if(v==N)return 2;
   for(int u=0;u<K;u++)for(int delta:{0}){
    vector<int> g(K);
    for(int i=0;i<K;i++)g[i]=all[i]^((pc(v&all[i])^pc(u&i)^delta)?diff[i]:0);
    ++attempts; bool valid=true;int todo=N-1;
    vector<int> seen(N), d(N,-1);
    for(int a:gen)if(a&&valid&&todo){
     fill(d.begin(),d.end(),-1); vector<int> occupied;
     for(int x:gen)if(x<(x^a)){
       int y=g[x]^g[x^a];
       if(d[y]>=0){valid=false;break;}
       d[y]=x;
       for(int w:occupied){
          int b=w^y;if(!seen[b]){seen[b]=1;todo--;}
       }
       occupied.push_back(y);
       if(!todo)break;
     }
    }
    if(!valid||!todo)continue;
    for(int b=1;b<N;b++)if(!seen[b]){
     apns++;bool ok=true,almost=true;
     for(int j=1;j<N;j++)if(!pc(j&b)){
      vector<int> w(K);for(int x=0;x<K;x++)w[x]=pc(j&g[x])?-1:1;
      for(int k=1;k<K;k*=2)for(int x=0;x<K;x+=2*k)for(int z=x;z<x+k;z++){int r=w[z],s=w[z+k];w[z]=r+s;w[z+k]=r-s;}
      uint64_t moment=0;for(int k:w){moment+=uint64_t(k*k)*uint64_t(k*k);almost&=!k||abs(k)==(1<<(n/2));}
      if(moment!=2ull*K*K*K)ok=false;
     }
     if(!ok||!almost){cout<<"candidate n="<<n<<" seed="<<seed<<" e="<<e<<" u="<<u<<" d="<<delta<<" b="<<b<<" CAPN="<<ok<<" AB="<<almost<<endl;}
     if(!ok)return 0;
     if(almost)ab++;
    }
   }
  }
  total+=attempts;found+=apns;abtotal+=ab; if(argc==1 || seed%1024==0)cout<<"n="<<n<<" through seed="<<seed<<" attempts="<<total<<" apns="<<found<<" ab="<<abtotal<<endl;
 }
 cout<<"total records="<<seeds.size()<<" attempts="<<total<<" apns="<<found<<" ab="<<abtotal<<endl;
}
}
