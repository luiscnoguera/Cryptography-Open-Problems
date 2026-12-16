"""Exact checks of the two quotient endpoints; no external packages."""
from collections import Counter
from random import Random

def spaces(n,k):
    S={frozenset([0])}
    for _ in range(k):
        S={u|frozenset(x^a for x in u) for u in S
           for a in range(1,1<<n) if a not in u}
    return S

for n,k in [(3,2),(4,2),(4,3),(5,3),(5,4),(6,4),(6,5)]:
    N=1<<n; d=n-k; M=[]
    for u in spaces(n,k):
        rem=set(range(N)); masks=[]
        while rem:
            a=min(rem); c={a^x for x in u}; rem-=c
            masks.append(sum(1<<x for x in c))
        M.append((u,masks))
    rng=Random(732+n+k)
    tables=range(1<<N) if n<=4 else [rng.getrandbits(N) for _ in range(100)]
    C=Counter()
    for f in tables:
        wt=f.bit_count(); s=0
        for x in range(N):
            if f>>x&1: s^=x
        b=0; sq=0
        for u,ms in M:
            w=sum((f&m).bit_count()&1 for m in ms)
            b+=2*w!=len(ms)
            sq+=(len(ms)-2*w)**2
            assert (2*w==len(ms))==(wt%2==1 if d==1 else wt%2==0 and s not in u)
        if d==2:
            assert sq==(4*len(M) if wt%2 else 16*sum(s in u for u,_ in M))
        C[b]+=1
    if n==3: assert C=={0:128,7:128}
    if (n,k)==(4,2): assert C=={7:30720,35:34816}
    print(n,k,len(M),sum(C.values()),dict(sorted(C.items())))
    if d==2:
        count=sum(not ({1,2,3}&u) for u,_ in M)
        assert count==2**(2*k)
        print("two-output complement count",count)
