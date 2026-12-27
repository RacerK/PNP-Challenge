#!/usr/bin/env python3
"""Stage 3 - Weights of the Tidal Astrolabe Scroll (Binomial Moment Decomposition + BIT).

Computes for every index p in 1..n:
    ans_k[p] = sum_{1 <= L <= p <= R <= n} (R - L + 1)^k * rank(p, L, R)
where rank(p, L, R) = |{j in [L, R] : a[j] <= a[p]}|.

Optimal structure: O((k + 1) n log n) time, O((k + 1) n) space using lean Fenwick trees (BITs),
eliminating redundant polynomial lazy segment trees:
    (R - L + 1)^k = ((R + 1) - L)^k = sum_{m=0}^k C(k, m) (-1)^{k-m} (R + 1)^m L^{k-m}.
With P_r(u) = sum_{L=1}^u L^r and Q_m(v) = sum_{R=v}^n (R + 1)^m:
    ans_k[p] = sum_{m=0}^k C(k, m) (-1)^{k-m}
               * (Q_m(p) * sum_{active j <= p} P_{k-m}(j)
                + P_{k-m}(p) * sum_{active j > p} Q_m(j)).

Input formats:
  Level 1:         n  a_1 .. a_n                    (k = 0, exact)
  Level 2 (k = 1): 2  n  outmod  a_1 .. a_n         (outmod = 0 -> exact)
  Level 2 (gen k): 3  n  k  outmod  a_1 .. a_n      (arbitrary k >= 0, outmod = 0 -> exact)
  (Multiple tagged queries may follow one another until EOF.)
"""
import math
import sys


class BIT:
    __slots__ = ("n", "tree", "mod")

    def __init__(self, n: int, mod: int) -> None:
        self.n = n
        self.tree = [0] * (n + 1)
        self.mod = mod

    def add(self, i: int, delta: int) -> None:
        n, tree, mod = self.n, self.tree, self.mod
        if mod:
            delta %= mod
            while i <= n:
                tree[i] = (tree[i] + delta) % mod
                i += i & -i
        else:
            while i <= n:
                tree[i] += delta
                i += i & -i

    def prefix(self, i: int) -> int:
        tree, mod = self.tree, self.mod
        s = 0
        if mod:
            while i > 0:
                s += tree[i]
                i -= i & -i
            return s % mod
        while i > 0:
            s += tree[i]
            i -= i & -i
        return s


def moment_rank_sums(a: list[int], k: int, outmod: int) -> list[int]:
    n = len(a)
    # Precompute prefix power sums P[r][u] = sum_{L=1}^u L^r and suffix Q[m][v] = sum_{R=v}^n (R+1)^m.
    P = [[0] * (n + 1) for _ in range(k + 1)]
    Q = [[0] * (n + 2) for _ in range(k + 1)]
    for u in range(1, n + 1):
        pw = 1
        for r in range(k + 1):
            if outmod:
                P[r][u] = (P[r][u - 1] + pw) % outmod
                pw = (pw * u) % outmod
            else:
                P[r][u] = P[r][u - 1] + pw
                pw *= u
    for v in range(n, 0, -1):
        base = v + 1
        pw = 1
        for m in range(k + 1):
            if outmod:
                Q[m][v] = (Q[m][v + 1] + pw) % outmod
                pw = (pw * base) % outmod
            else:
                Q[m][v] = Q[m][v + 1] + pw
                pw *= base

    # Signed binomial coefficients: coeff[m] = C(k, m) * (-1)^{k - m}
    coeff = []
    for m in range(k + 1):
        c = math.comb(k, m)
        if (k - m) & 1:
            c = -c
        coeff.append(c % outmod if outmod else c)

    bitP = [BIT(n, outmod) for _ in range(k + 1)]
    bitQ = [BIT(n, outmod) for _ in range(k + 1)]
    totalQ = [0] * (k + 1)

    order = sorted(range(1, n + 1), key=lambda i: a[i - 1])
    ans = [0] * (n + 1)
    idx = 0
    while idx < n:
        j = idx
        val = a[order[idx] - 1]
        while j < n and a[order[j] - 1] == val:
            j += 1
        group = order[idx:j]
        for p in group:
            for r in range(k + 1):
                bitP[r].add(p, P[r][p])
                bitQ[r].add(p, Q[r][p])
                if outmod:
                    totalQ[r] = (totalQ[r] + Q[r][p]) % outmod
                else:
                    totalQ[r] += Q[r][p]
        for p in group:
            s = 0
            for m in range(k + 1):
                r = k - m
                lp = bitP[r].prefix(p)
                rq = totalQ[m] - bitQ[m].prefix(p)
                if outmod:
                    rq %= outmod
                    term = (Q[m][p] * lp + P[r][p] * rq) % outmod
                    s = (s + coeff[m] * term) % outmod
                else:
                    s += coeff[m] * (Q[m][p] * lp + P[r][p] * rq)
            ans[p] = s % outmod if outmod else s
        idx = j
    return ans[1:]


def main() -> None:
    data = list(map(int, sys.stdin.read().split()))
    if not data:
        return
    out = []
    if data[0] >= 1 and len(data) == 1 + data[0]:
        n = data[0]
        res = moment_rank_sums(data[1:1 + n], 0, 0)
        out.extend(str(x) for x in res)
    else:
        pos = 0
        while pos < len(data):
            tag = data[pos]
            if tag == 1:
                n = data[pos + 1]
                res = moment_rank_sums(data[pos + 2:pos + 2 + n], 0, 0)
                pos += 2 + n
            elif tag == 2:
                n, outmod = data[pos + 1], data[pos + 2]
                res = moment_rank_sums(data[pos + 3:pos + 3 + n], 1, outmod)
                pos += 3 + n
            elif tag == 3:
                n, k, outmod = data[pos + 1], data[pos + 2], data[pos + 3]
                res = moment_rank_sums(data[pos + 4:pos + 4 + n], k, outmod)
                pos += 4 + n
            else:
                raise ValueError(f"Unknown tag: {tag}")
            out.extend(str(x) for x in res)
    sys.stdout.write("\n".join(out) + ("\n" if out else ""))


if __name__ == "__main__":
    main()
