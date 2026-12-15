"""Independent exact checks of the first round's small mathematical cases."""
from collections import Counter
from math import comb, prod


def gaussian(n, k):
    return prod(2**n - 2**i for i in range(k)) // prod(2**k - 2**i for i in range(k))


def rank_count(n, r):
    k = 2 * r
    gl = prod(2**k - 2**i for i in range(k))
    sp = 2 ** (r*r) * prod(2 ** (2*i) - 1 for i in range(1, r+1))
    assert gl % sp == 0
    return gaussian(n, k) * (gl // sp)


def rank_weights(n):
    mid = 2 ** (n - 1)
    result = Counter()
    for r in range(n//2 + 1):
        count = rank_count(n, r)
        result[mid] += count * 2 * (2**n - 2**(2*r))
        for s in (-1, 1):
            result[mid + s * 2 ** (n-r-1)] += count * 2**(2*r)
    return +result


def direct_rm(n, order):
    masks = [s for s in range(2**n) if s.bit_count() <= order]
    words = [sum(1 << x for x in range(2**n) if (x & s) == s) for s in masks]
    counts = Counter({0: 1})
    x = 0
    for i in range(1, 2**len(words)):
        x ^= words[(i & -i).bit_length() - 1]
        counts[x.bit_count()] += 1
    return counts


def transform(weights, length):
    size = sum(weights.values())
    result = Counter()
    for j in range(length + 1):
        numerator = 0
        for w, count in weights.items():
            k = sum((-1)**i * comb(w, i) * comb(length-w, j-i)
                    for i in range(max(0, j-length+w), min(w, j)+1))
            numerator += count*k
        assert numerator % size == 0 and numerator >= 0
        result[j] = numerator // size
    return +result


for n in (3, 4, 5):
    weights = rank_weights(n)
    assert weights == direct_rm(n, 2), n
    assert transform(weights, 2**n) == direct_rm(n, n-3), n
    print(f"RM(2,{n}) and its dual: all weight coefficients agree")


def check_bent(m, d):
    n = 2*m
    mask = 2**m - 1
    block = 2**d - 1
    vals = [((z & mask & (z >> m)).bit_count() % 2) ^
            int(((z >> m) & block) == block) for z in range(2**n)]
    walsh = [1-2*b for b in vals]
    for i in range(n):
        k = 2**i
        for t in range(0, 2**n, 2*k):
            for j in range(t, t+k):
                a,b = walsh[j],walsh[j+k]
                walsh[j],walsh[j+k] = a+b,a-b
    assert set(map(abs,walsh)) == {2**m}
    affine = []
    for a in range(2**n):
        values = [vals[x]^vals[x^a] for x in range(2**n)]
        linear = [values[0]^values[2**i] for i in range(n)]
        lin_mask = sum(v<<i for i,v in enumerate(linear))
        if all(v == values[0] ^ ((x & lin_mask).bit_count() % 2)
               for x,v in enumerate(values)):
            affine.append(a)
    assert affine == [a for a in range(2**n) if (a>>m)&block == 0]
    print(f"degree {d} in dimension {n}: {len(affine)} affine directions, as predicted")


for m,d in ((3,3),(4,3),(4,4),(5,5)):
    check_bent(m,d)
