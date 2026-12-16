from collections import Counter, defaultdict

assert 240*99**1024 < 2*100**1024
assert 240*19**1024*2**30 < 20**1024

def sums(cols, dim):
    s=[(0,)*dim]
    for col in cols:
        s += [tuple(a+b for a,b in zip(x,col)) for x in s]
    return s

for t in (1,2,3):
    p=16; h=p//2; a=[1]+[0]*(p-1); bad=defaultdict(set)
    for L in range(1,1025):
        a=[a[i]+a[(i-1)%p] for i in range(p)]
        cols=[tuple(a[(j-i)%p] for i in range(t+1)) for j in range(p)]
        left=sums(cols[:h],t+1); right=sums(cols[h:],t+1)
        target=(1<<(L-1),)*(t+1)
        lookup=defaultdict(list)
        for j,v in enumerate(right): lookup[v].append(j)
        for i,v in enumerate(left):
            for j in lookup.get(tuple(x-y for x,y in zip(target,v)),[]):
                mask=i|(j<<h); n=L+t
                if any(((mask>>(k%p))&1)!=((mask&1)^(k&1)) for k in range(n+1)):
                    assert n<16
                    bad[n].add(mask&((1<<(n+1))-1))
    expected={1:{14:{0x299a,0x2cca,0x5335,0x5665},15:{0x5335,0xacca}},2:{15:{0x5335,0xacca}},3:{}}
    assert dict(bad)==expected[t]
    print(t,{n:[hex(x) for x in sorted(v)] for n,v in bad.items()})
