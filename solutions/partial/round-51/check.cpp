#include <bits/stdc++.h>
using namespace std;
// F16, X^4+X+1.
int mt[16][16],inv[16],pw[15];
int mul(int x,int y){int z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&16)x^=19;}return z;}
struct Rank{
 int k,B,R=0,ord,root,deg; vector<int> pos; vector<vector<uint64_t>> piv; vector<int> val;vector<uint64_t> w;
 Rank(int rt,int d,int o,const vector<vector<int>>&orb,int N):ord(o),root(rt),deg(d),pos(N,-1){
 k=0; for(auto &cy:orb)if((int)cy.size()%ord==0){for(int x:cy)pos[x]=k;k++;}
 B=(k+63)/64; piv.resize(k);val.resize(k);w.resize(4*B);
 cerr<<"factor "<<root<<" degree "<<deg<<" order "<<ord<<" columns "<<k<<" target "<<k-2<<endl;
 }
 int get(int p){int v=0;for(int i=0;i<4;i++)v|=((w[i*B+(p>>6)]>>(p&63))&1)<<i;return v;}
 void add(const array<int,4>& xs,const vector<int>&index){if(R==k-2)return;fill(w.begin(),w.end(),0);for(int x:xs){int p=pos[x];if(p<0)continue;int v=1;for(int i=0;i<index[x];i++)v=mt[v][root];for(int j=0;j<4;j++)if(v>>j&1)w[j*B+(p>>6)]^=1ull<<(p&63);}
 for(int j=B-1;j>=0;j--){while(true){uint64_t mask=w[j]|w[B+j]|w[2*B+j]|w[3*B+j];if(!mask)break;int p=j*64+63-__builtin_clzll(mask);int a=get(p);if(!val[p]){val[p]=a;piv[p]=w;R++;return;}
 int c=mt[a][inv[val[p]]];auto &v=piv[p];for(int b=0;b<4;b++){int r=mt[c][1<<b];for(int l=0;l<4;l++)if(r>>l&1)for(int h=0;h<=j;h++)w[l*B+h]^=v[b*B+h];}
 }}
 }
};
int main(int argc,char**argv){int n=15,N=1<<n,M=N-1,e=argc>1?atoi(argv[1]):4679;int mod=0x8003;
 for(int i=0;i<16;i++)for(int j=0;j<16;j++)mt[i][j]=mul(i,j);for(int i=1;i<16;i++)for(int j=1;j<16;j++)if(mt[i][j]==1)inv[i]=j;pw[0]=1;for(int i=1;i<15;i++)pw[i]=mul(pw[i-1],2);
 vector<int>E(M),L(N,-1),F(N),sq(N),ix(N),orb_id(N,-1);int x=1;for(int i=0;i<M;i++){assert(L[x]==-1);E[i]=x;L[x]=i;x<<=1;if(x&N)x^=mod;}assert(x==1);assert(gcd(e,M)==1);for(int i=1;i<N;i++){F[i]=E[(long long)L[i]*e%M];sq[i]=E[2*L[i]%M];}
 vector<vector<int>>orb;for(int i=0;i<N;i++)if(orb_id[i]<0){vector<int>cy;int y=i;do{orb_id[y]=orb.size();ix[y]=cy.size();cy.push_back(y);y=sq[y];}while(y!=i);orb.push_back(cy);}
 vector<Rank>rs;bool seen[15]={};for(int j=0;j<15;j++)if(!seen[j]){int l=j,d=0;do{seen[l]=true;d++;l=l*2%15;}while(l!=j);rs.emplace_back(pw[j],d,15/gcd(j,15),orb,N);}
 vector<int>D(N,-1);int rows=0;mt19937 rng(123);vector<int>dirs(M);iota(dirs.begin(),dirs.end(),1);shuffle(dirs.begin(),dirs.end(),rng);
 for(int a:dirs){fill(D.begin(),D.end(),-1);for(int i=0;i<N;i++)if(i<(i^a)){int b=F[i]^F[i^a];assert(D[b]<0);D[b]=i;}
 vector<array<int,4>>rr;for(int b=0;b<N;b+=2)if(D[b]>=0&&D[b+1]>=0){int i=D[b],j=D[b+1];rr.push_back({i,i^a,j,j^a});}shuffle(rr.begin(),rr.end(),rng);
 for(auto &p:rr){for(auto &r:rs)r.add(p,ix);rows++;if(rows%10000==0){cerr<<"rows "<<rows;for(auto &r:rs)cerr<<" "<<r.R;cerr<<endl;}bool done=1;for(auto &r:rs)if(r.R!=r.k-2)done=0;if(done){int rank=0;for(auto &r:rs)rank+=r.deg*r.R;assert(rank==32738);cout<<"exponent "<<e<<" rows "<<rows<<" rank "<<rank<<" nullity "<<N-rank<<endl;return 0;}}
 if(rows>150000)break;
 }
 int rank=0;for(auto&r:rs)rank+=r.deg*r.R;cout<<"not reached: "<<rows<<" rank "<<rank<<endl;return 1;
}
