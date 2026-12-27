#!/usr/bin/env python3
"""Stage 2 - The Even-Handed Balance of Gringotts (Zero-BigInt Linear Streaming).

Input (whitespace separated tokens):
    T
    b d literal        (T lines)
  b       : base, 2 <= b <= 36
  d       : number of fractional digits to keep, d >= 0
  literal : [+|-] III [. FFF] [(RRR)]   digits 0-9, A-Z (case-insensitive), value < b

Optimal structure: ZERO BigInt / Fraction, O(|S| + d) streaming comparison against 1/2:
  - Normalize all-(b-1) repeating tails first so every number has a unique base-b expansion.
  - Even base b = 2k:   1/2 is k000...  (compare digit d with k, then check any nonzero tail).
  - Odd  base b = 2k+1: 1/2 is 0.(k)    (scan from digit d modulo cycle period for first != k).
  - Exact parity of scaled integer q without BigInt:
      even base -> last kept digit mod 2;
      odd  base -> XOR sum of all kept digits mod 2 (since b == 1 mod 2).
"""
import sys

DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"


def parse_digits(part: str, base: int) -> list[int]:
    out = []
    for ch in part.upper():
        v = DIGITS.find(ch)
        if v < 0 or v >= base:
            raise ValueError(f"digit {ch!r} invalid in base {base}")
        out.append(v)
    return out


def add_one(int_d: list[int], frac_d: list[int], base: int) -> None:
    carry = 1
    for i in range(len(frac_d) - 1, -1, -1):
        s = frac_d[i] + carry
        if s >= base:
            frac_d[i] = s - base
            carry = 1
        else:
            frac_d[i] = s
            carry = 0
            break
    if carry:
        for i in range(len(int_d) - 1, -1, -1):
            s = int_d[i] + carry
            if s >= base:
                int_d[i] = s - base
                carry = 1
            else:
                int_d[i] = s
                carry = 0
                break
        if carry:
            int_d.insert(0, 1)


def round_streaming(lit: str, base: int, d: int) -> str:
    s = lit.strip()
    negative = False
    if s[:1] in "+-":
        negative = (s[0] == "-")
        s = s[1:]
    rep_str = ""
    if s.endswith(")"):
        open_idx = s.find("(")
        if open_idx < 0:
            raise ValueError(f"unbalanced parentheses: {lit}")
        rep_str = s[open_idx + 1:-1]
        s = s[:open_idx]
        if not rep_str:
            raise ValueError(f"empty repeating block: {lit}")
    elif "(" in s or ")" in s:
        raise ValueError(f"misplaced parentheses: {lit}")
    if s.count(".") > 1:
        raise ValueError(f"two decimal points: {lit}")

    ip_str, _, fp_str = s.partition(".")
    if not (ip_str or fp_str or rep_str):
        raise ValueError(f"no digits: {lit}")

    int_d = parse_digits(ip_str, base) if ip_str else [0]
    frac_d = parse_digits(fp_str, base)
    rep_d = parse_digits(rep_str, base)

    # Canonicalize all-(b-1) repeating tail: 0.x(b-1) == 0.(x+1).
    if rep_d and all(v == base - 1 for v in rep_d):
        rep_d = []
        add_one(int_d, frac_d, base)

    flen = len(frac_d)
    rlen = len(rep_d)

    def digit_at(idx: int) -> int:
        if idx < flen:
            return frac_d[idx]
        if rlen > 0:
            return rep_d[(idx - flen) % rlen]
        return 0

    # Compare tail starting at fractional position d against 1/2.
    cmp = 0
    if base % 2 == 0:
        half = base // 2
        first = digit_at(d)
        if first < half:
            cmp = -1
        elif first > half:
            cmp = 1
        else:
            nonzero = False
            for idx in range(d + 1, flen):
                if frac_d[idx] != 0:
                    nonzero = True
                    break
            if not nonzero and rlen > 0:
                if any(v != 0 for v in rep_d):
                    nonzero = True
            cmp = 1 if nonzero else 0
    else:
        half = (base - 1) // 2
        for idx in range(d, flen):
            if frac_d[idx] != half:
                cmp = -1 if frac_d[idx] < half else 1
                break
        if cmp == 0:
            if rlen == 0:
                cmp = -1
            else:
                start = max(d, flen)
                off = (start - flen) % rlen
                for t in range(rlen):
                    v = rep_d[(off + t) % rlen]
                    if v != half:
                        cmp = -1 if v < half else 1
                        break

    kept_int = int_d
    kept_frac = [digit_at(i) for i in range(d)]

    if base % 2 == 0:
        last = kept_frac[-1] if d > 0 else kept_int[-1]
        q_odd = (last & 1) == 1
    else:
        parity = 0
        for v in kept_int:
            parity ^= (v & 1)
        for v in kept_frac:
            parity ^= (v & 1)
        q_odd = (parity == 1)

    if cmp > 0 or (cmp == 0 and q_odd):
        add_one(kept_int, kept_frac, base)

    # Strip leading zeros from integer part.
    first_nz = 0
    while first_nz + 1 < len(kept_int) and kept_int[first_nz] == 0:
        first_nz += 1
    kept_int = kept_int[first_nz:]

    is_zero = all(v == 0 for v in kept_int) and all(v == 0 for v in kept_frac)
    int_out = "".join(DIGITS[v] for v in kept_int)
    if d > 0:
        frac_out = "".join(DIGITS[v] for v in kept_frac)
        body = f"{int_out}.{frac_out}"
    else:
        body = int_out
    if negative and not is_zero:
        return "-" + body
    return body


def main() -> None:
    tokens = sys.stdin.read().split()
    if not tokens:
        return
    t = int(tokens[0])
    out = []
    idx = 1
    for _ in range(t):
        base, d, lit = int(tokens[idx]), int(tokens[idx + 1]), tokens[idx + 2]
        idx += 3
        out.append(round_streaming(lit, base, d))
    sys.stdout.write("\n".join(out) + ("\n" if out else ""))


if __name__ == "__main__":
    main()
