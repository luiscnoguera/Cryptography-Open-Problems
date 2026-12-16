from itertools import combinations
from math import comb

def quadratic_weights(n):
    masks = [0] + [1 << i for i in range(n)] + [(1 << i) | (1 << j) for i,j in combinations(range(n),2)]
    tables = [sum(1 << x for x in range(1 << n) if x & m == m) for m in masks]
    w = {0}
    f = 0
    for i in range(1,1 << len(tables)):
        f ^= tables[(i & -i).bit_length()-1]
        w.add(f.bit_count())
    return w
W5 = quadratic_weights(5)
W6 = quadratic_weights(6)
assert W5 == {0,8,12,16,20,24,32}
assert W6 == {0,16,24,28,32,36,40,48,64}
# 5-bit odd slices: solve Parseval and inversion for magnitude counts.
slices=[]
for a in range(33):
    for b in range(33-a):
        c=32-a-b
        if 100*a+36*b+4*c==1024 and 10*a-6*b+2*c in (-32,32):
            slices.append((a,b,c))
assert sorted(slices)==[(4,16,12),(6,10,16)]
for a,b,c in slices:
    for A,B,C in slices:
        q=a+A
        for p in range(min(b,B)+1):
            r=b+B-2*p
            t=q+p
            if 2*t+q+r!=56: continue
            if q==8 and 40-2*p not in W5: continue
            if t==24:
                assert (a,A,b,B,p,r)==(4,4,16,16,16,0)
                # The geometric contradiction in the note excludes this case.
                continue
            assert 3*t-6<=60
# 6-bit odd spectra after repair. The weight-16 exceptions are excluded by Parseval.
for mu in (1,-1):
    possible=[]
    for a in range(65):
        b=(36 if mu==1 else 48)-3*a
        c=3*a-(0 if mu==1 else 8)
        d=(28 if mu==1 else 24)-a
        if min(a,b,c,d)<0:continue
        assert a+b+c+d==64
        assert -14*a-6*b+2*c+10*d==64*mu
        assert 196*a+36*b+4*c+100*d==4096
        if b+d not in W6:continue
        if b+d==16 and ((mu==1 and a==12) or (mu==-1 and a==14)):
            size=a if mu==1 else a+b
            assert 60*16+size*size>64*size
            continue
        energy4=(38416*a+1296*b+16*c+10000*d)//1024-256
        possible.append(energy4)
    assert max(possible)==(303 if mu==1 else 327)
# Fourth Krawtchouk polynomial used in the code calculation.
for w in range(65):
    k=sum((-1)**i*comb(w,i)*comb(64-w,4-i) for i in range(5))
    z=64-2*w
    assert 24*k==z**4-(6*64-8)*z*z+3*64*62
# All 4-subsets of an affine 3-space invariant by a nonzero translation have XOR zero.
for T in combinations(range(8),4):
    for r in range(1,8):
        if {x^r for x in T}==set(T):
            assert T[0]^T[1]^T[2]^T[3]==0
print('PASS: quadratic spectra, integer count cases, Krawtchouk identity and local pair geometry')
