"""Exact boundary check for the written CAR-13.3.18 theorem."""
n = 3
N = 1 << n
tested = 0

def parity(a, b):
    return (a & b).bit_count() & 1

for table in range(1 << N):
    s = [1 - 2 * ((table >> x) & 1) for x in range(N)]
    if not all(sum(s[x]*s[x^a]*s[x^b]*s[x^a^b] for x in range(N)) == 0
               for a in range(1, N) for b in range(a+1, N)):
        continue
    tested += 1
    W = [sum(s[x]*(-1)**parity(v, x) for x in range(N)) for v in range(N)]
    assert all(z % 4 == 2 for z in W)
    w = [z//2 for z in W]
    r = [1 if z % 4 == 1 else -1 for z in w]
    assert all(r[v]*r[v^u] == r[0]*r[u] for v in range(N) for u in range(N))
    w = [z*t for z, t in zip(w, r)]
    assert all(z % 4 == 1 for z in w)
    c = w[:]
    for i in range(n):
        for j in range(N):
            if j >> i & 1:
                c[j] -= c[j ^ (1 << i)]
    assert all(c[j] % (1 << j.bit_count()) == 0 for j in range(1, N-1))
    assert abs(c[-1]) == 1 << (n-1)
assert tested == 128
print("n=3 second-order bent tables:", tested)
