from itertools import combinations

def mul(a,b,m,mod):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a>>m:a^=mod
    return c

def sq(a,m,mod):return mul(a,a,m,mod)
def tr(a,m,mod):
    t=0
    for _ in range(m):t^=a;a=sq(a,m,mod)
    assert t in (0,1)
    return t
def q(a,m,mod):
    z=a;t=0
    for _ in range((m-1)//2):
        z=sq(z,m,mod);t^=tr(mul(a,z,m,mod),m,mod)
    return t

def run(n,mod):
    m=n-1;N=1<<n;d=(N-(1<<(n//2)))//2
    full=(1<<N)-1
    aff=[sum(((x&v).bit_count()&1)<<x for x in range(N)) for v in range(N)]
    bases=[]
    for u in range(N//2):
        f=0
        for x in range(N):
            z=mul(u,x&((1<<m)-1),m,mod)
            f|=(q(z,m,mod)^((x>>m)*tr(z,m,mod)))<<x
        bases.append([f^a for a in aff])
    C=[w^(full if s else 0) for B in bases for w in B for s in range(2)]
    assert len(C)==len(set(C))==N*N
    for i in range(len(bases)):
        for j in range(i):
            h=bases[i][0]^bases[j][0]
            assert all((h^a).bit_count() in (d,N-d) for a in aff)
    for c in range(N):
        A,B=([w^(full if w>>c&1 else 0) for w in b] for b in bases[:2])
        rows=[sum(((a^b).bit_count()==N-d)<<i for i,b in enumerate(B)) for a in A]
        assert all(r.bit_count()==d for r in rows)
        assert all(sum(r>>i&1 for r in rows)==d for i in range(N))
        assert all((a&b).bit_count()==d-N//4 for a,b in combinations(rows,2))
    parents=list(range(len(C)))
    def root(i):
        while parents[i]!=i:
            parents[i]=parents[parents[i]];i=parents[i]
        return i
    edges=0
    zeros=[i for i,w in enumerate(C) if w&1==0];ones=[i for i,w in enumerate(C) if w&1]
    for i in zeros:
        for j in ones:
            if (C[i]^C[j]).bit_count()==d:
                edges+=1;parents[root(i)]=root(j)
    assert len({root(i) for i in range(len(C))})==1
    print(f'n={n}: {len(C)} codewords, d={d}, {edges} graph edges, one component, {N} local coordinate checks')

if __name__=='__main__':
    run(4,0b1011)
    run(6,0b100101)
