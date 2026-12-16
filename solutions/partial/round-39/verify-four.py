"""Independent exact checks for the scalar theorem in ROUND-39.md."""
from itertools import product


def walsh(f):
    w = [1 - 2 * b for b in f]
    h = 1
    while h < len(w):
        for start in range(0, len(w), 2 * h):
            for i in range(start, start + h):
                a, b = w[i], w[i + h]
                w[i], w[i + h] = a + b, a - b
        h *= 2
    return w


def ac(f):
    return [sum(1 - 2 * (f[x] ^ f[x ^ a]) for x in range(len(f)))
            for a in range(1, len(f))]


def edited(f, i):
    return f[:i] + (1 - f[i],) + f[i + 1:]


def support_sum(f):
    s = 0
    for x, bit in enumerate(f):
        if bit:
            s ^= x
    return s


def check_small_ac(f):
    assert max(map(abs, ac(f))) <= 4
    if sum(f) % 2:
        s = support_sum(f)
        repaired = edited(f, s)
        assert all(w * w == len(f) for w in walsh(repaired))
        assert [i for i in range(len(f))
                if all(w * w == len(f) for w in walsh(edited(f, i)))] == [s]
        return True
    assert all(w * w == len(f) for w in walsh(f))
    return False


bent = repaired_count = 0
for f in product((0, 1), repeat=16):
    if max(map(abs, ac(f))) <= 4:
        if check_small_ac(f):
            repaired_count += 1
        else:
            bent += 1
assert (bent, repaired_count) == (896, 14336)

q = tuple(((x & (x >> 3)) & 7).bit_count() % 2 for x in range(64))
assert not check_small_ac(q)
for i in range(64):
    assert check_small_ac(edited(q, i))
print(f"65,536 tables checked: {bent} bent, {repaired_count} unique repairs; 64 six-variable edits.")
