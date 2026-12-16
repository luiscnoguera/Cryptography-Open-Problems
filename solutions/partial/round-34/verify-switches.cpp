#include <bits/stdc++.h>
using namespace std;using U=__uint128_t;
int low(U x){uint64_t y=x; return y?__builtin_ctzll(y):64+__builtin_ctzll(uint64_t(x>>64));}
void add(array<U,128>&B,U x){while(x){int p=low(x);if(B[p])x^=B[p];else {B[p]=x;break;}}}
int parity(U a){return __builtin_parityll(uint64_t(a))^__builtin_parityll(uint64_t(a>>64));}

int main(int argc,char** argv){
 if(argc!=2){cerr<<"usage: verify-switches QAPN-7-7\n";return 1;}
 ifstream fs(argv[1]);string line;int id=0;map<int,int> hist;
 while(getline(fs,line)){
  vector<int> F;stringstream t(line);string s;while(getline(t,s,','))if(!s.empty())F.push_back(stoi(s,nullptr,16)); if(F.size()!=128)abort();
  auto coeff=F;for(int k=1;k<128;k*=2)for(int x=0;x<128;x++)if(x&k)coeff[x]^=coeff[x^k];
  for(int x=0;x<128;x++)if(coeff[x]&&__builtin_popcount(unsigned(x))>2)abort();
  vector<pair<int,int>> P[128];for(int a=1;a<128;a++)for(int b=a+1;b<128;b++)if((a^b)>b)P[F[a]^F[b]^F[a^b]^F[0]].push_back({a,b});
  if(!P[0].empty())abort();
  for(int c=1;c<128;c++){
   array<U,128>B={};add(B,1);for(int j=0;j<7;j++)add(B,U(1)<<(1<<j));
   for(auto [a,b]:P[c])for(int x=0;x<128;x++)if(x<(x^a)&&x<(x^b)&&x<(x^a^b))add(B,(U(1)<<x)^(U(1)<<(x^a))^(U(1)<<(x^b))^(U(1)<<(x^a^b)));
   vector<U>K;for(int i=0;i<128;i++)if(!B[i]){U a=U(1)<<i;for(int p=127;p>=0;p--)if(B[p]&&parity(a&B[p]))a^=U(1)<<p;K.push_back(a);}
   hist[K.size()]++;
   if(P[c].size()!=21)abort();
   for(U h:K){
     vector<int>T(128); for(int x=0;x<128;x++)T[x]=int(h>>x&1);
     for(int k=1;k<128;k*=2)for(int x=0;x<128;x++)if(x&k)T[x]^=T[x^k];
     for(int x=0;x<128;x++)if(T[x]&&__builtin_popcount(unsigned(x))>2)abort();
   }
  }
  id++;
 }
 if(id!=488||hist.size()!=2||hist[6]!=61694||hist[7]!=282)abort();
 cout<<"Verified all "<<id<<" representatives and their "<<id*127<<" rank-one kernels."<<endl;
 for(auto [a,b]:hist)cout<<a<<":"<<b<<" ";cout<<endl;
}
