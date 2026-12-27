#!/usr/bin/env python3
"""Stage 1 - Seals of the Silent Cloister (Interval Binary Tree).

Level 1: a single integer n (1 <= n <= 10^6)
         -> the final array A[1..n], space separated, in O(n) time.
Level 2: any number of queries, one per line (n <= 10^18):
         "VAL n p"  -> A[p], the step at which cell p is written
         "POS n t"  -> the cell written at step t
         (tagged forms "2 VAL n p" / "2 POS n t" are also accepted)

Optimal Level 2 structure: strict O(log n) time, O(1) space (zero hash maps / caches).
Under S -> (floor((S-1)/2), floor(S/2)), every depth d contains at most two adjacent
interval lengths L_d and L_d + 1, yielding O(1) closed-form subtree counts count_eq(S, K)
and O(log n) per-depth band location via (L, cnt_L, cnt_{L+1}).
"""
import sys


def fill_in(n: int) -> list[int]:
    bucket: list[list[int]] = [[] for _ in range(n + 1)]
    stack: list[tuple[int, int, bool]] = [(1, n, False)]
    while stack:
        l, r, seen = stack.pop()
        if l > r:
            continue
        m = (l + r) // 2
        if not seen:
            stack.append((l, r, True))
            stack.append((l, m - 1, False))
        else:
            bucket[r - l + 1].append(m)
            stack.append((m + 1, r, False))

    result = [0] * (n + 1)
    label = 1
    for length in range(n, 0, -1):
        for m in bucket[length]:
            result[m] = label
            label += 1
    return result[1:]


def count_eq(S: int, K: int) -> int:
    """Exact number of intervals of length K inside a subtree of size S in O(1) time."""
    if K <= 0 or K > S:
        return 0
    d0 = (S // K).bit_length() - 1
    ans = 0
    for d in (d0 - 1, d0, d0 + 1):
        if d < 0:
            continue
        P = 1 << d
        if P > S + 1:
            break
        hi, rem = divmod(S + 1, P)
        lo = hi - 1
        if rem == 0:
            if lo == K:
                ans += P
        else:
            if hi == K:
                ans += rem
            if lo == K:
                ans += P - rem
    return ans


def count_gt(S: int, K: int) -> int:
    """Number of intervals of length strictly greater than K in O(log S) time, O(1) space."""
    lo, c0, c1 = S, 1, 0
    total = 0
    while lo >= 1 or c1 > 0:
        if lo + 1 <= K:
            break
        if lo + 1 > K:
            total += c1
        if lo > K:
            total += c0
        if lo == 0:
            break
        if lo % 2 == 0:
            lo = lo // 2 - 1
            c1 = c0 + 2 * c1
        else:
            lo = lo // 2
            c0 = 2 * c0 + c1
    return total


def val_query(n: int, p: int) -> int:
    l, r = 1, n
    K = 0
    while l <= r:
        m = (l + r) // 2
        if p == m:
            K = r - l + 1
            break
        elif p < m:
            r = m - 1
        else:
            l = m + 1

    ans = count_gt(n, K)
    l, r = 1, n
    while l <= r:
        m = (l + r) // 2
        left_len = m - l
        if p == m:
            ans += count_eq(left_len, K) + 1
            break
        elif p < m:
            r = m - 1
        else:
            ans += count_eq(left_len, K)
            l = m + 1
    return ans


def pos_query(n: int, t: int) -> int:
    lo, c0, c1 = n, 1, 0
    rem = t
    K = 1
    while lo >= 1 or c1 > 0:
        if c1 > 0:
            if rem <= c1:
                K = lo + 1
                break
            rem -= c1
        if lo >= 2:
            if c0 > 0:
                if rem <= c0:
                    K = lo
                    break
                rem -= c0
        elif lo == 1:
            K = 1
            break
        if lo == 0:
            K = 1
            break
        if lo % 2 == 0:
            lo = lo // 2 - 1
            c1 = c0 + 2 * c1
        else:
            lo = lo // 2
            c0 = 2 * c0 + c1

    l, r = 1, n
    while l <= r:
        m = (l + r) // 2
        left_cnt = count_eq(m - l, K)
        if rem <= left_cnt:
            r = m - 1
        else:
            rem -= left_cnt
            if r - l + 1 == K and rem == 1:
                return m
            l = m + 1
    return -1


def main() -> None:
    tokens = sys.stdin.read().split()
    if not tokens:
        return
    if len(tokens) == 1 and tokens[0].isdigit():
        n = int(tokens[0])
        sys.stdout.write(" ".join(map(str, fill_in(n))) + "\n")
        return

    out = []
    i = 0
    while i < len(tokens):
        if tokens[i] == "2":
            i += 1
        cmd = tokens[i].upper()
        n = int(tokens[i + 1])
        x = int(tokens[i + 2])
        i += 3
        if cmd == "VAL":
            out.append(str(val_query(n, x)))
        elif cmd == "POS":
            out.append(str(pos_query(n, x)))
        else:
            raise ValueError(f"Unknown command: {cmd}")
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
