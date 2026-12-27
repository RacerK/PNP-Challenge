#!/usr/bin/env python3
"""Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer.

Level 1: count arrays of length n with entries in [l, r] whose sum is divisible by 3.
Level 2: d simultaneous congruences over features f_j in {v, v^2, v^3, [v even]} on
         the finite abelian group G = Z/M_1 x ... x Z/M_d.
Level 3: n, l, r ALL up to 10^18 via:
         1. Full-period folding modulo L = lcm(M_1, ..., M_d, 2) -> O(L) distribution build.
         2. Group-algebra cyclic convolution exponentiation -> O(S^2 log n) time, O(S) space
            (dropping full S x S matrix multiplication O(S^3 log n)).

Input (repeat until EOF):
  1  n l r outmod
  2  n l r outmod d   M_1..M_d   f_1..f_d   t_1..t_d
  3  n l r outmod d   M_1..M_d   f_1..f_d   t_1..t_d
outmod = 0 prints the exact count; otherwise prints count modulo outmod.
"""
import math
import sys


def feat_mod(f: int, v: int, m: int) -> int:
    if m == 1:
        return 0
    if f == 1:
        return v % m
    if f == 2:
        vm = v % m
        return (vm * vm) % m
    if f == 3:
        vm = v % m
        return (vm * vm % m) * vm % m
    if f == 4:
        return 1 if (v & 1) == 0 else 0
    raise ValueError(f"Unknown feature {f}")


def strides(mods: list[int]) -> list[int]:
    st = [1] * len(mods)
    for j in range(len(mods) - 2, -1, -1):
        st[j] = st[j + 1] * mods[j + 1]
    return st


def folded_distribution(l: int, r: int, mods: list[int], feats: list[int], mod: int) -> list[int]:
    """O(L) full-period folding of [l, r] modulo L = lcm(M_1, ..., M_d, 2)."""
    st = strides(mods)
    S = st[0] * mods[0]
    dist = [0] * S
    if r < l:
        return dist
    L = 2
    for m in mods:
        L = math.lcm(L, m)
    length = r - l + 1
    full, rem = divmod(length, L)
    base_v = l % L
    for t in range(L):
        mult = full + (1 if t < rem else 0)
        if mult == 0:
            continue
        v = (base_v + t) % L
        idx = 0
        for f, m, s in zip(feats, mods, st):
            idx += feat_mod(f, v, m) * s
        dist[idx] += mult
    if mod:
        dist = [x % mod for x in dist]
    return dist


def build_add_table(mods: list[int], st: list[int], S: int) -> list[list[int]]:
    coords = [[(s // st[j]) % mods[j] for j in range(len(mods))] for s in range(S)]
    tbl = [[0] * S for _ in range(S)]
    d = len(mods)
    for a in range(S):
        ca = coords[a]
        row = tbl[a]
        for b in range(S):
            cb = coords[b]
            idx = 0
            for j in range(d):
                idx += ((ca[j] + cb[j]) % mods[j]) * st[j]
            row[b] = idx
    return tbl


def convolve(u: list[int], v: list[int], add_tbl: list[list[int]], mod: int) -> list[int]:
    S = len(u)
    w = [0] * S
    for a in range(S):
        ua = u[a]
        if ua:
            row = add_tbl[a]
            for b in range(S):
                vb = v[b]
                if vb:
                    w[row[b]] += ua * vb
    if mod:
        w = [x % mod for x in w]
    return w


def count_dp(n: int, mods: list[int], targets: list[int], dist: list[int], mod: int) -> int:
    st = strides(mods)
    S = st[0] * mods[0]
    add_tbl = build_add_table(mods, st, S)
    dp = [0] * S
    dp[0] = 1
    for _ in range(n):
        dp = convolve(dp, dist, add_tbl, mod)
    tgt = sum(t * s for t, s in zip(targets, st))
    return dp[tgt] % mod if mod else dp[tgt]


def count_conv_pow(n: int, mods: list[int], targets: list[int], dist: list[int], mod: int) -> int:
    """O(S^2 log n) finite abelian group cyclic convolution exponentiation."""
    st = strides(mods)
    S = st[0] * mods[0]
    add_tbl = build_add_table(mods, st, S)
    res = [0] * S
    res[0] = 1
    base = dist[:]
    e = n
    while e:
        if e & 1:
            res = convolve(res, base, add_tbl, mod)
        e >>= 1
        if e:
            base = convolve(base, base, add_tbl, mod)
    tgt = sum(t * s for t, s in zip(targets, st))
    return res[tgt] % mod if mod else res[tgt]


def solve(tokens: list[str]) -> list[str]:
    it = iter(tokens)
    out = []
    for tok in it:
        level = int(tok)
        n, l, r, mod = (int(next(it)) for _ in range(4))
        if level == 1:
            mods, feats, targets = [3], [1], [0]
        else:
            d = int(next(it))
            mods = [int(next(it)) for _ in range(d)]
            feats = [int(next(it)) for _ in range(d)]
            targets = [int(next(it)) % m for m in mods]
        dist = folded_distribution(l, r, mods, feats, mod)
        if level in (1, 2):
            ans = count_dp(n, mods, targets, dist, mod)
        elif level == 3:
            ans = count_conv_pow(n, mods, targets, dist, mod)
        else:
            raise ValueError(f"Unknown level: {level}")
        out.append(str(ans % mod if mod else ans))
    return out


def main() -> None:
    tokens = sys.stdin.read().split()
    res = solve(tokens)
    sys.stdout.write("".join(x + "\n" for x in res))


if __name__ == "__main__":
    main()
