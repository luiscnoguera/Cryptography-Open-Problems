"""Exact finite certificate for the norm-perturbation exclusion (Round 43)."""
import numpy as np
from math import gcd

n = 12
N = 1 << n
m = N - 1
q = 8
poly = 0x1053
exp = np.empty(m, dtype=np.int32)
log = np.full(N, -1, dtype=np.int32)
x = 1
for i in range(m):
    assert log[x] == -1
    exp[i] = x
    log[x] = i
    x <<= 1
    if x & N:
        x ^= poly
assert x == 1 and np.all(log[1:] >= 0)

T = np.arange(2, N, dtype=np.int32)
L = log[T]
C = T ^ exp[(q*q*L) % m]
sel = C != 0
T, L, C = T[sel], L[sel], C[sel]
lc = log[C]
Z = sorted(set(exp[(q*q+1)*np.arange(q*q-1)]))
assert len(Z) == 63 and len(T) == 4032
index = np.full(N, -1, dtype=np.int32)
index[Z] = np.arange(63)
cases = 0
for s in [1, 5, 7, 11]:
    r = 1 << s
    j = 3*s % 4
    p = 1 << (3*j)
    h = 1 << ((3*(4-j)+s) % 12)
    assert gcd(p+h-r-1, m) == 105
    A = T ^ exp[(r*L) % m]
    B = exp[(p*L) % m] ^ exp[(h*L) % m]
    assert np.all(A != 0) and np.all(B != 0)
    la, lb = log[A], log[B]
    for e in range(7, 105, 7):
        if gcd(e, 15) != 1:
            continue
        found = np.zeros((63, N), dtype=bool)
        for i in range(m):
            vals = exp[(la+i*(r+1)) % m] ^ exp[(lb+e+i*(p+h)) % m]
            assert np.all(vals != 0)
            z = exp[(lc+i*(q*q+1)) % m]
            idx = index[z]
            assert np.all(idx >= 0)
            found[idx, vals] = True
            if found[:, 1:].all():
                break
        assert found[:, 1:].all() and not found[:, 0].any()
        cases += 1
        print(s, e, i+1, 4095, 4095, flush=True)
assert cases == 32
print("All 32 representatives: every nonzero norm-polar value covers all 4095 nonzero parent-polar values.")
