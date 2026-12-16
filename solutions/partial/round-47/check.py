from itertools import combinations
from collections import defaultdict

def mul(a,b,m,mod):
    c=0
    while b:
        if b&1: c^=a
        b>>=1; a<<=1
        if a>>m:a^=mod
    return c

def tr(a,m,mod):
    t=0
    for _ in range(m):t^=a;a=mul(a,a,m,mod)
    assert t in (0,1)
    return t

def quad(a,m,mod):
    t=0;z=a
    for _ in range((m-1)//2):
        z=mul(z,z,m,mod);t^=tr(mul(a,z,m,mod),m,mod)
    return t

def bases(n,mod):
    N=1<<n;m=n-1
    aff=[sum(((x&v).bit_count()&1)<<x for x in range(N)) for v in range(N)]
    out=[]
    for u in range(N//2):
        f=0
        for x in range(N):
            z=mul(u,x&((1<<m)-1),m,mod)
            f|=(quad(z,m,mod)^((x>>m)*tr(z,m,mod)))<<x
        out.append([f^a for a in aff])
    return out

def partition(B,coords,N):
    out=defaultdict(list); full=(1<<N)-1
    for w in B:
        for z in (w,w^full):
            p=sum(((z>>c)&1)<<i for i,c in enumerate(coords))
            out[p].append(z)
    return out

def check(n,mod,r):
    N=1<<n;d=(N-(1<<(n//2)))//2; C=bases(n,mod)
    full=(1<<N)-1
    assert len({z for B in C for w in B for z in (w,w^full)})==N*N
    for j in range(1,len(C)):
        for i in range(j):
            assert all((C[i][0]^z).bit_count() in (d,N-d) for z in C[j])
    P=[partition(B,[0]+[1<<i for i in range(r-1)],N) for B in C]
    s=N//2**(r-1);assert all(len(S)==2**r and all(len(v)==s for v in S.values()) for S in P)
    min_degree=s;pair_count=0
    for j in range(1,len(P)):
        for p,A in P[0].items():
            for q,B in P[j].items():
                adj=[[k for k,b in enumerate(B) if (a^b).bit_count()==d] for a in A]
                inv=[[] for _ in B]
                for i,ks in enumerate(adj):
                    for k in ks: inv[k].append(i)
                low=min(map(len,adj+inv));min_degree=min(min_degree,low)
                assert low>=(s-(1<<(n//2)))//2
                if p^q==(1<<r)-1:
                    seen={0};Q=[0]
                    for t in Q:
                        nxt=[s+k for k in adj[t]] if t<s else inv[t-s]
                        for u in nxt:
                            if u not in seen:seen.add(u);Q.append(u)
                    assert len(seen)==2*s
                pair_count+=1
    print(n,r,len(C),pair_count,min_degree)
if __name__=='__main__':
    check(6,0b100101,2)
    check(8,0b10000011,3)
