from collections import Counter
n=15; N=1<<n; q=8; mod=0x8003; d=q**4+q**3+q*q+q-1
E=[]; L=[-1]*N; x=1
for i in range(N-1):
    assert L[x]==-1
    E.append(x); L[x]=i; x<<=1
    if x&N:x^=mod
assert x==1
for e,expected,rank in [(d,256,6),(pow(d,-1,N-1),344,5)]:
    F=[0]+[E[(L[x]*e)%(N-1)] for x in range(1,N)]
    assert len(set(F))==N
    S={F[x]^F[x^1] for x in range(N)}
    assert len(S)==N//2
    W=[int(x in S) for x in range(N)]
    h=1
    while h<N:
        for a in range(0,N,2*h):
            for b in range(a,a+h):
                u,v=W[b],W[b+h]; W[b]=u+v; W[b+h]=u-v
        h*=2
    peak=max(map(abs,W[1:]))
    r=max(r for r in range(1,n+1) if (2**r-1)*peak<N//2)
    assert (peak,r)==(expected,rank)
    print(e,peak,r,sorted(Counter(map(abs,W[1:])).items()))
