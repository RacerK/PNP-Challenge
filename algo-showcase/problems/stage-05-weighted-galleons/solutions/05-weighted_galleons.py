#!/usr/bin/env python3
"""Stage 5 - The Weighted Galleons of the Star-Etched Dish (Poisson Binomial via D&C NTT).

n independent coins; coin i lands heads with exact rational probability p_i = u_i / v_i (mod 998244353).
  Level 1 (tag 1): 1 n  u_1 v_1 .. u_n v_n
                   O(n^2) DP for Pr[heads > floor(n/2)] mod 998244353.
  Level 2 (tag 2): 2 n L R  u_1 v_1 .. u_n v_n
                   O(n log^2 n) Divide-and-Conquer NTT on F(x) = prod ((1 - p_i) + p_i x)
                   for Pr[L <= heads <= R] mod 998244353.
"""
import sys

MOD = 998244353
G = 3


def ntt(a: list[int], invert: bool) -> None:
    n = len(a)
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            a[i], a[j] = a[j], a[i]

    length = 2
    while length <= n:
        wlen = pow(G, (MOD - 1) // length, MOD)
        if invert:
            wlen = pow(wlen, MOD - 2, MOD)
        half = length >> 1
        for i in range(0, n, length):
            w = 1
            for k in range(half):
                u = a[i + k]
                v = (a[i + k + half] * w) % MOD
                s = u + v
                a[i + k] = s - MOD if s >= MOD else s
                d = u - v
                a[i + k + half] = d + MOD if d < 0 else d
                w = (w * wlen) % MOD
        length <<= 1

    if invert:
        inv_n = pow(n, MOD - 2, MOD)
        for i in range(n):
            a[i] = (a[i] * inv_n) % MOD


def poly_mul(a: list[int], b: list[int]) -> list[int]:
    na, nb = len(a), len(b)
    need = na + nb - 1
    if min(na, nb) <= 32:
        res = [0] * need
        for i, ai in enumerate(a):
            if ai:
                for j, bj in enumerate(b):
                    res[i + j] = (res[i + j] + ai * bj) % MOD
        return res
    sz = 1
    while sz < need:
        sz <<= 1
    fa = a + [0] * (sz - na)
    fb = b + [0] * (sz - nb)
    ntt(fa, False)
    ntt(fb, False)
    for i in range(sz):
        fa[i] = (fa[i] * fb[i]) % MOD
    ntt(fa, True)
    return fa[:need]


def solve_dp(probs: list[int], L: int, R: int) -> int:
    n = len(probs)
    dp = [0] * (n + 1)
    dp[0] = 1
    for i, p in enumerate(probs):
        q = (1 - p) % MOD
        for j in range(i + 1, 0, -1):
            dp[j] = (dp[j] * q + dp[j - 1] * p) % MOD
        dp[0] = (dp[0] * q) % MOD
    lo = max(0, L)
    hi = min(n, R)
    return sum(dp[lo:hi + 1]) % MOD if lo <= hi else 0


def solve_dc_ntt(probs: list[int], L: int, R: int) -> int:
    n = len(probs)
    if n == 0:
        return 1 if L <= 0 <= R else 0
    polys = [[(1 - p) % MOD, p] for p in probs]
    while len(polys) > 1:
        nxt = []
        for i in range(0, len(polys), 2):
            if i + 1 < len(polys):
                nxt.append(poly_mul(polys[i], polys[i + 1]))
            else:
                nxt.append(polys[i])
        polys = nxt
    F = polys[0]
    lo = max(0, L)
    hi = min(n, R)
    return sum(F[lo:hi + 1]) % MOD if lo <= hi else 0


def main() -> None:
    tokens = sys.stdin.read().split()
    if not tokens:
        return
    out = []
    pos = 0
    while pos < len(tokens):
        tag = int(tokens[pos])
        pos += 1
        if tag == 1:
            n = int(tokens[pos]); pos += 1
            L, R = n // 2 + 1, n
        elif tag == 2:
            n = int(tokens[pos])
            L = int(tokens[pos + 1])
            R = int(tokens[pos + 2])
            pos += 3
        else:
            raise ValueError(f"Unknown tag: {tag}")
        probs = []
        for _ in range(n):
            u = int(tokens[pos]) % MOD
            v = int(tokens[pos + 1]) % MOD
            pos += 2
            probs.append(u * pow(v, MOD - 2, MOD) % MOD)
        if tag == 1:
            out.append(str(solve_dp(probs, L, R)))
        else:
            out.append(str(solve_dc_ntt(probs, L, R)))
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
