"""Regression for the pure binomial threshold in CAR-13.7.7."""

from math import comb, log, sqrt


def threshold(n, k):
    s = min(k, n - k)
    p = q = 1
    for d in range(1, s + 1):
        p *= n - s + d
        q *= s - d + 1
        if p >= 2 * q:
            return s - d + 1
    return 0


cases = 0
for n in range(1, 161):
    for k in range(1, n + 1):
        e = threshold(n, k)
        exact = comb(n, k)
        assert 2 * comb(n, e) > exact
        assert e == 0 or 2 * comb(n, e - 1) <= exact
        s = min(k, n - k)
        h = n / 2 - s
        assert s - e < sqrt(h*h + (n + 1) * log(2) / 2) - h
        cases += 1
print(f"Exact binomial threshold and uniform gap checked in {cases} cases.")
