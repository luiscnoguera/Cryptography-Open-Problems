"""Exact rank certificate for inverse rank-one switch kernels."""

def insert(piv, row):
    while row:
        p = row.bit_length() - 1
        if p not in piv:
            piv[p] = row
            return
        row ^= piv[p]

def check(n, mod):
    N = 1 << n
    E, L, x = [], [-1]*N, 1
    for i in range(N-1):
        assert x and L[x] == -1
        L[x] = i
        E.append(x)
        x <<= 1
        if x & N:
            x ^= mod
    assert x == 1
    F = [0] + [E[-L[x] % (N-1)] for x in range(1,N)]
    trivial = [(1<<N)-1]
    trivial += [sum(1<<x for x in range(N) if x>>j&1) for j in range(n)]
    trivial += [sum(1<<x for x in range(N) if F[x]>>j&1) for j in range(1,n)]
    independent = {}
    for v in trivial:
        insert(independent, v)
    assert len(independent) == 2*n
    piv, count = {}, 0
    for a in range(1,N):
        D = {}
        for x in range(N):
            y = x^a
            if x<y:
                b = F[x]^F[y]
                assert b not in D
                D[b] = (1<<x)|(1<<y)
        for b,w in D.items():
            if b&1 == 0 and b^1 in D:
                row = w^D[b^1]
                assert row.bit_count() == 4
                assert all((row&v).bit_count()%2==0 for v in trivial)
                insert(piv,row)
                count += 1
        if len(piv) == N-2*n:
            break
    assert len(piv) == N-2*n
    print(n, N-len(piv), a, count)

if __name__=='__main__':
    for n,p in [(5,0x25),(7,0x83),(9,0x211),(11,0x805)]:
        check(n,p)
