#!/usr/bin/env python3
"""Stage 6 - The Unfolded Creases of the Hidden Parchment (Paperfolding Halving Recursion).

Unfolded crease sequence W(s_1 .. s_m) of length 2^m - 1 ('L' -> 'V', 'R' -> 'M'):
  - Odd 1-based positions alternate starting with f(s_m): f(s_m), opp(f(s_m)), f(s_m), ...
  - Even 1-based positions are identically W(s_1 .. s_{m-1}).

  Level 1 (tag 1): 1 <fold_seq> <k>
                   O(1) trailing-zero lookup for the k-th crease ('M' or 'V').
  Level 2 (tag 2): 2 <period_str> <m> <pattern_P>
                   O(|P| + log m) odd/even alternating halving recursion for exact substring
                   count of P in W_m (m <= 10^18, |P| <= 10^5) modulo 10^9 + 7.
"""
import sys

MOD = 1000000007


def fold_char(c: str) -> str:
    return "V" if c == "L" else "M"


def opp_char(c: str) -> str:
    return "M" if c == "V" else "V"


def level1_crease(seq: str, k: int) -> str:
    m = len(seq)
    lsb = k & -k
    a = lsb.bit_length() - 1
    b = k >> (a + 1)
    base = fold_char(seq[m - 1 - a])
    return opp_char(base) if (b & 1) else base


def level2_count(period: str, m: int, P: str, parity: int = -1) -> int:
    if m == 0:
        return 0
    T = len(period)
    s1 = fold_char(period[0])
    if len(P) == 1:
        x = P[0]
        if m == 1:
            if parity == 0:
                return 0
            return 1 if x == s1 else 0
        if parity == -1:
            p2 = pow(2, m - 1, MOD)
            return p2 if x == s1 else (p2 - 1) % MOD
        if parity == 1:
            return pow(2, m - 2, MOD)
        p2 = pow(2, m - 2, MOD)
        return p2 if x == s1 else (p2 - 1) % MOD
    if m == 1:
        return 0

    ch = fold_char(period[(m - 1) % T])
    ans = 0

    # Branch 1: 1-based start position is ODD (pos = 2*j + 1)
    if parity == -1 or parity == 1:
        p0 = P[0]
        op0 = opp_char(p0)
        ok = True
        for idx, i in enumerate(range(0, len(P), 2)):
            if P[i] != (op0 if (idx & 1) else p0):
                ok = False
                break
        if ok:
            req_j_par = 0 if p0 == ch else 1
            ans = (ans + level2_count(period, m - 1, P[1::2], 1 - req_j_par)) % MOD

    # Branch 2: 1-based start position is EVEN (pos = 2*j)
    if parity == -1 or parity == 0:
        p1 = P[1]
        op1 = opp_char(p1)
        ok = True
        for idx, i in enumerate(range(1, len(P), 2)):
            if P[i] != (op1 if (idx & 1) else p1):
                ok = False
                break
        if ok:
            req_j_par = 0 if p1 == ch else 1
            ans = (ans + level2_count(period, m - 1, P[0::2], req_j_par)) % MOD

    return ans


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
            seq = tokens[pos].upper()
            k = int(tokens[pos + 1])
            pos += 2
            out.append(level1_crease(seq, k))
        elif tag == 2:
            period = tokens[pos].upper()
            m = int(tokens[pos + 1])
            P = tokens[pos + 2].upper()
            pos += 3
            out.append(str(level2_count(period, m, P)))
        else:
            raise ValueError(f"Unknown tag: {tag}")
    sys.stdout.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
