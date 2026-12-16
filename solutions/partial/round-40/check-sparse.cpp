#include <array>
#include <bit>
#include <cstdlib>
#include <iostream>
#include <numeric>

constexpr int N = 4096, M = N-1, modulus = 0x1053;
using Table = std::array<int,N>;
std::array<int,2*M> power{};
Table logarithm{}, trace{};

void require(bool test) { if (!test) std::exit(1); }

int rank(const Table& f, int a) {
    std::array<unsigned,12> piv{};
    int r = 0;
    for (int j=0;j<12;++j) {
        unsigned v = f[a]^f[1<<j]^f[a^(1<<j)];
        while (v) {
            const int k = std::bit_width(v)-1;
            if (!piv[k]) { piv[k]=v; ++r; break; }
            v ^= piv[k];
        }
    }
    return r;
}
bool apn(const Table& f) {
    for (int a=1;a<N;++a) if (rank(f,a)!=11) return false;
    return true;
}
int main() {
    logarithm.fill(-1);
    int a=1;
    for (int j=0;j<M;++j) {
        require(logarithm[a] < 0);
        power[j]=power[M+j]=a; logarithm[a]=j;
        a <<= 1; if (a&N) a ^= modulus;
    }
    require(a==1);
    for (int z=1;z<N;++z)
        for(int t:{1,8,64,512}) trace[z] ^= power[logarithm[z]*t%M];

    int supports=0, traces=0;
    for (int s:{1,5,7,11}) for(int w:{7,49}) {
        const int i=3*s%4;
        const int e1=1+(1<<s), e2=(1<<(3*i))+(1<<((3*(4-i)+s)%12));
        require(std::gcd(M,e2-e1)==105);
        Table u{},v{},f{};
        for (int x=1;x<N;++x) {
            u[x]=power[e1*logarithm[x]%M];
            v[x]=power[(w+e2*logarithm[x])%M];
            f[x]=u[x]^v[x];
        }
        require(apn(f));
        for(int j=0;j<12;++j) for(int k=j+1;k<12;++k) {
            const int e=(1<<j)+(1<<k);
            if(e==e1 || e==e2) continue;
            ++supports;
            Table g{}, seen{};
            for(int x=1;x<N;++x) g[x]=power[e*logarithm[x]%M];
            int missing=M;
            for (int x=1;x<N && missing;++x) for(int y=x+1;y<N && missing;++y) {
                const int t=g[x]^g[y]^g[x^y];
                if(!t) continue;
                const int r=f[x]^f[y]^f[x^y];
                require(r!=0);
                const int c=(logarithm[r]-logarithm[t]+M)%M;
                if(!seen[c]) {seen[c]=1;--missing;}
            }
            require(missing==0);
        }
        for (int side:{0,1}) for(int c=0;c<M;++c) {
            ++traces;
            const auto &g = side ? v : u;
            Table perturb{};
            for(int x=1;x<N;++x) {
                const int t=trace[power[c+logarithm[g[x]]]];
                perturb[x]=f[x]^(t?power[M-c+logarithm[t]]:0);
            }
            require(!apn(perturb));
        }
    }
    require(supports==512 && traces==65520);
    std::cout << supports << " third-monomial supports: all 2096640 nonzero coefficients excluded.\n"
              << traces << " one-sided trace replacements: none APN.\n";
}
