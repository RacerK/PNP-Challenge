#!/usr/bin/env python3
"""Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns.

Grid lattice paths from k sources A_1 < ... < A_k on y = 0 to k sinks B_1 < ... < B_k on y = H,
taking only right (+1, 0) or up (0, +1) steps.

  Level 1  (tag 1 ): Vertex-disjoint paths mod 998244353.
                     LGV Lemma -> det(M) in O(H + W + k^3).
  Level 2A (tag 2A): Arbitrary crossing bijective paths mod 2 (H, A_i, B_j <= 10^18).
                     -1 == +1 (mod 2) collapses permanent to determinant;
                     Lucas ((dx & H) == 0) + F_2 bitset elimination -> O(k^3 / 64).
  Level 2B (tag 2B): Arbitrary crossing bijective paths mod 998244353 (k <= 20).
                     Exact permanent(M) via Ryser inclusion-exclusion + Gray code -> O(k * 2^k).

Input (repeat until EOF):
  <tag> k H  A_1 .. A_k  B_1 .. B_k
"""
import sys

MOD = 998244353


def build_fact(max_n: int) -> tuple[list[int], list[int]]:
    fact = [1] * (max_n + 1)
    for i in range(1, max_n + 1):
        fact[i] = (fact[i - 1] * i) % MOD
    inv_fact = [1] * (max_n + 1)
    if max_n >= 1:
        inv_fact[max_n] = pow(fact[max_n], MOD - 2, MOD)
        for i in range(max_n, 0, -1):
            inv_fact[i - 1] = (inv_fact[i] * i) % MOD
    return fact, inv_fact


def build_matrix_mod(H: int, A: list[int], B: list[int]) -> list[list[int]]:
    k = len(A)
    max_dx = max((b - a for a in A for b in B), default=0)
    max_n = H + max(0, max_dx)
    fact, inv_fact = build_fact(max_n)
    inv_H = inv_fact[H]
    M = [[0] * k for _ in range(k)]
    for i, a in enumerate(A):
        row = M[i]
        for j, b in enumerate(B):
            dx = b - a
            if dx >= 0:
                row[j] = fact[dx + H] * inv_H % MOD * inv_fact[dx] % MOD
    return M


def det_mod(M: list[list[int]]) -> int:
    k = len(M)
    A = [row[:] for row in M]
    det = 1
    for col in range(k):
        piv = -1
        for r in range(col, k):
            if A[r][col] != 0:
                piv = r
                break
        if piv == -1:
            return 0
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
            det = (MOD - det) % MOD
        pv = A[col][col]
        det = (det * pv) % MOD
        inv_pv = pow(pv, MOD - 2, MOD)
        row_c = A[col]
        for r in range(col + 1, k):
            if A[r][col] != 0:
                factor = A[r][col] * inv_pv % MOD
                row_r = A[r]
                for c in range(col, k):
                    row_r[c] = (row_r[c] - factor * row_c[c]) % MOD
    return det


def det_f2_lucas(H: int, A: list[int], B: list[int]) -> int:
    """O(k^3 / 64) F_2 determinant via Lucas theorem + arbitrary-width bitmasks."""
    k = len(A)
    rows = [0] * k
    for i, a in enumerate(A):
        mask = 0
        for j, b in enumerate(B):
            dx = b - a
            if dx >= 0 and (dx & H) == 0:
                mask |= 1 << j
        rows[i] = mask

    for col in range(k):
        bit = 1 << col
        piv = -1
        for r in range(col, k):
            if rows[r] & bit:
                piv = r
                break
        if piv == -1:
            return 0
        if piv != col:
            rows[col], rows[piv] = rows[piv], rows[col]
        prow = rows[col]
        for r in range(col + 1, k):
            if rows[r] & bit:
                rows[r] ^= prow
    return 1


def perm_ryser_gray(M: list[list[int]]) -> int:
    """O(k * 2^k) permanent mod 998244353 via Ryser's formula + Gray code."""
    k = len(M)
    if k == 0:
        return 1
    row_sum = [0] * k
    ans = 0
    pop = 0
    total = 1 << k
    for mask in range(1, total):
        lsb = mask & -mask
        bit = lsb.bit_length() - 1
        gray = mask ^ (mask >> 1)
        if (gray >> bit) & 1:
            pop += 1
            for i in range(k):
                v = row_sum[i] + M[i][bit]
                row_sum[i] = v - MOD if v >= MOD else v
        else:
            pop -= 1
            for i in range(k):
                v = row_sum[i] - M[i][bit]
                row_sum[i] = v + MOD if v < 0 else v
        prod = 1
        for i in range(k):
            prod = (prod * row_sum[i]) % MOD
        if ((k - pop) & 1) == 0:
            ans += prod
            if ans >= MOD:
                ans -= MOD
        else:
            ans -= prod
            if ans < 0:
                ans += MOD
    return ans


def main() -> None:
    tokens = sys.stdin.read().split()
    if not tokens:
        return
    out = []
    pos = 0
    while pos < len(tokens):
        tag = tokens[pos].upper()
        k = int(tokens[pos + 1])
        H = int(tokens[pos + 2])
        pos += 3
        A = [int(tokens[pos + i]) for i in range(k)]
        pos += k
        B = [int(tokens[pos + i]) for i in range(k)]
        pos += k
        if tag == "1":
            out.append(str(det_mod(build_matrix_mod(H, A, B))))
        elif tag == "2A":
            out.append(str(det_f2_lucas(H, A, B)))
        elif tag == "2B":
            out.append(str(perm_ryser_gray(build_matrix_mod(H, A, B))))
        else:
            raise ValueError(f"Unknown tag: {tag}")
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
