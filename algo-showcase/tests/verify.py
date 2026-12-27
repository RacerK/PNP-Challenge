#!/usr/bin/env python3
"""Cross-check every shipped solution (7 problems x 5 languages) against independent
brute-force / exact references plus large 10^18 / 10^5 stress tests.

Usage: python3 tests/verify.py <1|2|3|4|5|6|7|all>   (numbers are narrative Stage 1..7)
Binaries are expected in $SHOWCASE_BIN (set by run_all_tests.sh).
"""
import itertools
import math
import os
import random
import subprocess
import sys
from fractions import Fraction

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BIN = os.environ.get("SHOWCASE_BIN", os.path.join(ROOT, ".build"))
random.seed(20261227)
FAILURES = []


def run(cmd, data: str) -> str:
    p = subprocess.run(cmd, input=data.encode(), capture_output=True, timeout=600)
    if p.returncode != 0:
        raise RuntimeError(f"{cmd} failed: {p.stderr.decode()[:400]}")
    return p.stdout.decode()


def check(label, got, want):
    if got != want:
        FAILURES.append(label)
        print(f"  [FAIL] {label}\n    got : {str(got)[:300]}\n    want: {str(want)[:300]}")
    else:
        print(f"  [PASS] {label}")


# ---------------------------------------------------------------- Stage 1
def p1_reference(n):
    A = [0] * (n + 1)
    for i in range(1, n + 1):
        best, l = None, 1
        while l <= n:
            if A[l] == 0:
                r = l
                while r + 1 <= n and A[r + 1] == 0:
                    r += 1
                if best is None or r - l > best[1] - best[0]:
                    best = (l, r)
                l = r + 1
            else:
                l += 1
        l, r = best
        A[(l + r) // 2] = i
    return A[1:]


def problem1():
    print("Stage 1 - Seals of the Silent Cloister (O(log n) time, O(1) space)")
    S = os.path.join(ROOT, "problems/stage-01-silent-cloister/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p1_cpp")],
        "Rust": [os.path.join(BIN, "p1_rs")],
        "Python 3": [sys.executable, os.path.join(S, "01-silent_cloister.py")],
        "Go": [os.path.join(BIN, "p1_go")],
        "Node.js": ["node", os.path.join(S, "01-silent_cloister.js")],
    }
    ns = list(range(1, 201)) + [255, 256, 257, 511, 512, 1000, 4097, 100000]
    ref = {n: p1_reference(n) for n in ns if n <= 1000}

    def bucket(n):
        b = [[] for _ in range(n + 1)]
        out = []
        def rec(l, r):
            if l > r:
                return
            m = (l + r) // 2
            rec(l, m - 1)
            out.append((r - l + 1, m))
            rec(m + 1, r)
        sys.setrecursionlimit(100000)
        rec(1, n)
        for length, m in out:
            b[length].append(m)
        res = [0] * (n + 1)
        lab = 1
        for length in range(n, 0, -1):
            for m in b[length]:
                res[m] = lab
                lab += 1
        return res[1:]

    for n in ns:
        if n > 1000:
            ref[n] = bucket(n)
    check("n=6 example equals [3, 4, 1, 5, 2, 6]", p1_reference(6), [3, 4, 1, 5, 2, 6])
    orig = os.path.join(BIN, "p1_orig")
    bad = [n for n in range(1, 1001) if list(map(int, run([orig], f"{n}\n").split())) != p1_reference(n)]
    check("Commemorative original 01-silent_cloister_archive.c matches direct simulation for n = 1..1000", bad, [])
    for name, cmd in impls.items():
        bad = [n for n in ns if list(map(int, run(cmd, f"{n}\n").split())) != ref[n]]
        check(f"{name} Level 1 matches reference on {len(ns)} values of n (up to 100000)", bad, [])

    queries, expected = [], []
    for n in range(1, 501):
        A = p1_reference(n)
        inv = [0] * (n + 1)
        for pp in range(1, n + 1):
            inv[A[pp - 1]] = pp
        for pp in range(1, n + 1):
            queries.append(f"VAL {n} {pp}")
            expected.append(A[pp - 1])
        for t in range(1, n + 1):
            queries.append(f"POS {n} {t}")
            expected.append(inv[t])
    small_count = len(queries)
    huge_q = []
    for n in [10**6 + 3, 10**9 + 7, 10**12 + 39, 10**18, 10**18 - 1, 999999999999999937]:
        for _ in range(60):
            huge_q.append(("VAL", n, random.randint(1, n)))
            huge_q.append(("POS", n, random.randint(1, n)))
        huge_q += [("VAL", n, 1), ("VAL", n, n), ("POS", n, 1), ("POS", n, n)]
    data_small = "\n".join(queries) + "\n"
    data_huge = "\n".join(f"{k} {n} {x}" for k, n, x in huge_q) + "\n"
    huge_outputs = {}
    for name, cmd in impls.items():
        got = list(map(int, run(cmd, data_small).split()))
        check(f"{name} Level 2 VAL/POS agree with simulation, n=1..500 ({small_count} queries)", got, expected)
        hg = list(map(int, run(cmd, data_huge).split()))
        huge_outputs[name] = hg
        inv_lines = [f"POS {n} {ans}" if k == "VAL" else f"VAL {n} {ans}" for (k, n, x), ans in zip(huge_q, hg)]
        back = list(map(int, run(cmd, "\n".join(inv_lines) + "\n").split()))
        check(f"{name} Level 2 inverse identities on huge n (~10^18)", back, [x for _, _, x in huge_q])
    first = huge_outputs["C++20"]
    for name, hg in huge_outputs.items():
        check(f"{name} Level 2 huge-n answers agree with C++20 ({len(huge_q)} queries)", hg, first)


# ---------------------------------------------------------------- Stage 2
DIGS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"


def parse_literal(lit, base):
    s = lit
    sign = 1
    if s[0] in "+-":
        sign = -1 if s[0] == "-" else 1
        s = s[1:]
    rep = ""
    if s.endswith(")"):
        o = s.index("(")
        rep, s = s[o + 1:-1], s[:o]
    ip, _, fp = s.partition(".")
    x = Fraction(0)
    for c in ip:
        x = x * base + int(c, 36)
    for i, c in enumerate(fp, 1):
        x += Fraction(int(c, 36), base ** i)
    if rep:
        blk = 0
        for c in rep:
            blk = blk * base + int(c, 36)
        x += Fraction(blk, base ** len(fp) * (base ** len(rep) - 1))
    return sign * x


def round_ref(x, base, d):
    neg = x < 0
    y = abs(x) * base ** d
    q, rem = divmod(y.numerator, y.denominator)
    if 2 * rem > y.denominator or (2 * rem == y.denominator and q % 2 == 1):
        q += 1
    body = "0" if q == 0 else ""
    qq = q
    while qq:
        body = DIGS[qq % base] + body
        qq //= base
    if d > 0:
        body = body.rjust(d + 1, "0")
        body = body[:-d] + "." + body[-d:]
    if neg and q != 0:
        body = "-" + body
    return body


def rand_digits(base, k):
    return "".join(random.choice(DIGS[:base]) for _ in range(k))


def problem2():
    print("Stage 2 - The Even-Handed Balance of Gringotts (Zero-BigInt O(|S|+d) streaming)")
    S = os.path.join(ROOT, "problems/stage-02-gringotts-balance/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p2_cpp")],
        "Rust": [os.path.join(BIN, "p2_rs")],
        "Python 3": [sys.executable, os.path.join(S, "02-gringotts_balance.py")],
        "Go": [os.path.join(BIN, "p2_go")],
        "Node.js": ["node", os.path.join(S, "02-gringotts_balance.js")],
    }
    cases = []
    for lit, d in [("1.25", 1), ("1.35", 1), ("2.5", 0), ("3.5", 0), ("0.125", 2), ("9.999", 2),
                   ("0.5", 0), ("-1.25", 1), ("1.2500", 1), ("1.2501", 1), ("-0.4", 0), ("-2.5", 0),
                   ("0.045", 2), ("0.055", 2), ("99.995", 2), ("-9.9999", 3), ("123.456789", 3),
                   ("0.0005", 3), ("7", 0), ("2.675", 2), (".5", 0), ("5.", 0), ("+1.5", 0)]:
        cases.append((10, d, lit, "A"))
    for _ in range(400):
        ip = str(random.randint(0, 10 ** random.randint(1, 6)))
        fp = rand_digits(10, random.randint(0, 12))
        lit = random.choice(["", "-", ""]) + ip + ("." + fp if fp else "")
        cases.append((10, random.randint(0, 10), lit, "A"))
    for _ in range(100):
        d = random.randint(0, 6)
        k = random.randint(0, 10 ** 5)
        x = Fraction(2 * k + 1, 2 * 10 ** d)
        lit = f"{x.numerator // x.denominator}.{str((x.numerator % x.denominator) * 10 ** 20 // x.denominator).zfill(20)}"
        cases.append((10, d, random.choice(["", "-"]) + lit, "A"))
    for _ in range(20):
        lit = rand_digits(10, 60).lstrip("0") or "0"
        lit += "." + rand_digits(10, 80)
        cases.append((10, random.randint(0, 70), lit, "A"))
    for base, d, lit in [(3, 0, "0.(1)"), (3, 0, "0.2"), (3, 1, "1.0(1)"), (3, 2, "1.1(1)"),
                         (5, 0, "1.(2)"), (5, 0, "2.(2)"), (7, 2, "6.(6)"), (10, 0, "0.(9)"),
                         (10, 5, "1.2(3)"), (10, 3, "0.(142857)"), (2, 3, "1.1(01)"), (16, 2, "FF.F8"),
                         (16, 1, "-A.8"), (10, 2, "0.24(9)"), (36, 3, "Z.ZZ(Z)"), (11, 2, "A.5(5)")]:
        cases.append((base, d, lit, "B"))
    for _ in range(500):
        base = random.randint(2, 36)
        ip = rand_digits(base, random.randint(1, 5))
        fp = rand_digits(base, random.randint(0, 5))
        rep = rand_digits(base, random.randint(1, 4)) if random.random() < 0.7 else ""
        lit = random.choice(["", "-", ""]) + ip + "." + fp + (f"({rep})" if rep else "")
        cases.append((base, random.randint(0, 8), lit, "B"))

    data = str(len(cases)) + "\n" + "".join(f"{b} {d} {lit}\n" for b, d, lit, _ in cases)
    want = [round_ref(parse_literal(lit, b), b, d) for b, d, lit, _ in cases]
    nA = sum(1 for c in cases if c[3] == "A")
    for name, cmd in impls.items():
        got = run(cmd, data).split()
        badA = [i for i in range(len(cases)) if cases[i][3] == "A" and (i >= len(got) or got[i] != want[i])]
        badB = [i for i in range(len(cases)) if cases[i][3] == "B" and (i >= len(got) or got[i] != want[i])]
        check(f"{name} Part A: {nA} decimal cases vs exact Fraction oracle", badA[:5], [])
        check(f"{name} Part B: {len(cases) - nA} base-2..36 repeating cases vs exact Fraction oracle", badB[:5], [])

    # Long repeating stress test (5000-digit period & d=3000) - would blow up BigInt Fraction!
    long_cases = [
        (10, 3000, "9." + "4" * 2999 + "5" + "(" + "0" * 5000 + ")"),
        (3, 2500, "10." + "1" * 1000 + "(" + "1" * 5000 + ")"),
        (35, 2000, "1Y." + "H" * 500 + "(" + "H" * 4999 + "I)"),
    ]
    ldata = str(len(long_cases)) + "\n" + "".join(f"{b} {d} {lit}\n" for b, d, lit in long_cases)
    lout = {name: run(cmd, ldata).split() for name, cmd in impls.items()}
    for name, got in lout.items():
        check(f"{name} streaming 5000-digit cycle stress test agrees with C++20", got, lout["C++20"])



# ---------------------------------------------------------------- Stage 3
def p3_brute_power(a, k):
    n = len(a)
    res = []
    for i in range(n):
        s = 0
        for L in range(i + 1):
            for R in range(i, n):
                rank = sum(1 for j in range(L, R + 1) if a[j] <= a[i])
                s += ((R - L + 1) ** k) * rank
        res.append(s)
    return res


def problem3():
    print("Stage 3 - Weights of the Tidal Astrolabe Scroll (Binomial Moment BITs, arbitrary k)")
    S = os.path.join(ROOT, "problems/stage-03-tidal-astrolabe/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p3_cpp")],
        "Rust": [os.path.join(BIN, "p3_rs")],
        "Python 3": [sys.executable, os.path.join(S, "03-tidal_astrolabe.py")],
        "Go": [os.path.join(BIN, "p3_go")],
        "Node.js": ["node", os.path.join(S, "03-tidal_astrolabe.js")],
    }
    check("example [2,3,4,1,5] (k=0) -> [7,16,24,8,15]", p3_brute_power([2, 3, 4, 1, 5], 0), [7, 16, 24, 8, 15])

    # Level 1 (k = 0) permutations
    l1_cases = [list(p) for n in range(1, 7) for p in itertools.permutations(range(1, n + 1))]
    for _ in range(30):
        n = random.randint(7, 40)
        l1_cases.append(random.sample(range(1, n + 1), n))
    l1_refs = [p3_brute_power(c, 0) for c in l1_cases]

    # Level 2 (k = 1) + General k in {0, 1, 2, 3, 4, 5} with ties & negatives
    gen_cases = []
    for k in range(0, 6):
        for _ in range(25):
            n = random.randint(1, 18)
            arr = [random.randint(-6, 6) for _ in range(n)]
            gen_cases.append((k, arr))
    gen_refs = [p3_brute_power(arr, k) for k, arr in gen_cases]

    P = 998244353
    gen_exact_in = "".join(f"3 {len(arr)} {k} 0\n" + " ".join(map(str, arr)) + "\n" for k, arr in gen_cases)
    gen_mod_in = "".join(f"3 {len(arr)} {k} {P}\n" + " ".join(map(str, arr)) + "\n" for k, arr in gen_cases)
    want_gen_exact = [x for ref in gen_refs for x in ref]
    want_gen_mod = [x % P for x in want_gen_exact]

    # Large n = 2000, k = 4 cross-language agreement
    big_arr = [random.randint(-10**9, 10**9) for _ in range(2000)]
    big_in = f"3 {len(big_arr)} 4 {P}\n" + " ".join(map(str, big_arr)) + "\n"
    big_k1_in = f"2 {len(big_arr)} 0\n" + " ".join(map(str, big_arr)) + "\n"
    big_out_k4, big_out_k1 = {}, {}

    for name, cmd in impls.items():
        bad = 0
        for c, ref in zip(l1_cases, l1_refs):
            if list(map(int, run(cmd, f"{len(c)}\n" + " ".join(map(str, c)) + "\n").split())) != ref:
                bad += 1
        check(f"{name} Level 1 (k=0) vs O(n^3) brute force ({len(l1_cases)} permutations)", bad, 0)
        got_ex = list(map(int, run(cmd, gen_exact_in).split()))
        got_md = list(map(int, run(cmd, gen_mod_in).split()))
        check(f"{name} General k=0..5 exact vs O(n^3) brute force ({len(gen_cases)} arrays incl. ties)", got_ex, want_gen_exact)
        check(f"{name} General k=0..5 mod 998244353 vs O(n^3) brute force ({len(gen_cases)} arrays)", got_md, want_gen_mod)
        big_out_k4[name] = run(cmd, big_in).split()
        big_out_k1[name] = run(cmd, big_k1_in).split()

    for name in impls:
        check(f"{name} large n=2000 k=4 mod 998244353 agrees with C++20", big_out_k4[name], big_out_k4["C++20"])
        check(f"{name} large n=2000 k=1 exact agrees with C++20", big_out_k1[name], big_out_k1["C++20"])


# ---------------------------------------------------------------- Stage 4
def feat(f, v):
    return {1: v, 2: v * v, 3: v ** 3, 4: int(v % 2 == 0)}[f]


def p4_brute(n, l, r, mods, feats, targets):
    cnt = 0
    for arr in itertools.product(range(l, r + 1), repeat=n):
        if all(sum(feat(f, v) for v in arr) % m == t for m, f, t in zip(mods, feats, targets)):
            cnt += 1
    return cnt


def fmt_query(level, n, l, r, mod, mods=None, feats=None, targets=None):
    s = f"{level} {n} {l} {r} {mod}"
    if level != 1:
        s += f" {len(mods)} " + " ".join(map(str, mods)) + " " + " ".join(map(str, feats)) + " " + " ".join(map(str, targets))
    return s + "\n"


def independent_matrix_folded(n, l, r, mods, feats, targets, P):
    stride = [1] * len(mods)
    for j in range(len(mods) - 2, -1, -1):
        stride[j] = stride[j + 1] * mods[j + 1]
    S = stride[0] * mods[0]
    L = 2
    for m in mods:
        L = math.lcm(L, m)
    length = r - l + 1
    full, rem = divmod(length, L)
    base_v = l % L
    dist = {}
    for t in range(L):
        mult = full + (1 if t < rem else 0)
        if not mult:
            continue
        v = (base_v + t) % L
        key = tuple(feat(f, v) % m for f, m in zip(feats, mods))
        dist[key] = (dist.get(key, 0) + mult) % P
    T = [[0] * S for _ in range(S)]
    for s in range(S):
        cur = [(s // stride[j]) % mods[j] for j in range(len(mods))]
        for key, mult in dist.items():
            nxt = tuple((c + k) % m for c, k, m in zip(cur, key, mods))
            T[sum(x * st for x, st in zip(nxt, stride))][s] = (T[sum(x * st for x, st in zip(nxt, stride))][s] + mult) % P
    vec = [0] * S
    vec[0] = 1
    def apply(M, v):
        return [sum(M[i][j] * v[j] for j in range(S)) % P for i in range(S)]
    def sq(M):
        return [[sum(M[i][k] * M[k][j] for k in range(S)) % P for j in range(S)] for i in range(S)]
    e = n
    while e:
        if e & 1:
            vec = apply(T, vec)
        e >>= 1
        if e:
            T = sq(T)
    tgt = sum(t * st for t, st in zip(targets, stride))
    return vec[tgt] % P


def problem4():
    print("Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer (O(S^2 log n) conv + O(L) folding)")
    S = os.path.join(ROOT, "problems/stage-04-scriptorium-coffer/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p4_cpp")],
        "Rust": [os.path.join(BIN, "p4_rs")],
        "Python 3": [sys.executable, os.path.join(S, "04-scriptorium_coffer.py")],
        "Go": [os.path.join(BIN, "p4_go")],
        "Node.js": ["node", os.path.join(S, "04-scriptorium_coffer.js")],
    }
    q1 = [(n, l, r) for n in range(0, 6) for l, r in [(1, 3), (3, 4), (-2, 3), (0, 0), (5, 5)]]
    refs1 = [p4_brute(n, l, r, [3], [1], [0]) for n, l, r in q1]
    check("Level 1 example n=2, l=1, r=3 -> 3", p4_brute(2, 1, 3, [3], [1], [0]), 3)

    q23 = []
    for _ in range(60):
        n = random.randint(0, 5)
        l = random.randint(-3, 2)
        r = l + random.randint(0, 4)
        d = random.randint(1, 3)
        mods = [random.randint(1, 5) for _ in range(d)]
        feats = [random.randint(1, 4) for _ in range(d)]
        targets = [random.randrange(m) for m in mods]
        while (r - l + 1) ** n > 20000:
            n -= 1
        q23.append((n, l, r, mods, feats, targets))
    refs23 = [p4_brute(n, l, r, m, f, t) for n, l, r, m, f, t in q23]

    orig = os.path.join(BIN, "p4_orig")
    p = subprocess.run([orig], capture_output=True)
    check("Commemorative original 04-scriptorium_coffer_archive.c compiles and runs", p.returncode, 0)

    P = 1000000007
    huge = [
        (10**18, 3, 4, [3], [1], [0]),
        (10**18 + 7, -10**18, 10**18, [4, 5], [2, 4], [1, 3]),
        (999999999999999999, -987654321012345678, 876543210987654321, [7, 3, 2], [1, 3, 4], [0, 2, 1]),
    ]
    dh = "".join(fmt_query(3, n, l, r, P, m, f, t) for n, l, r, m, f, t in huge)
    exp_huge = [str(independent_matrix_folded(n, l, r, m, f, t, P)) for n, l, r, m, f, t in huge]

    for name, cmd in impls.items():
        got1 = list(map(int, run(cmd, "".join(fmt_query(1, n, l, r, 0) for n, l, r in q1)).split()))
        check(f"{name} Level 1 vs brute force ({len(q1)} queries, exact)", got1, refs1)
        for level in (2, 3):
            got = list(map(int, run(cmd, "".join(fmt_query(level, n, l, r, 0, m, f, t) for n, l, r, m, f, t in q23)).split()))
            check(f"{name} Level {level} vs brute force ({len(q23)} multidimensional queries, exact)", got, refs23)
        # n <= 400 exact & modular agreement between Level 2 and Level 3
        data2, data3 = "", ""
        for _ in range(25):
            n = random.randint(0, 350)
            l = random.randint(-5, 5)
            r = l + random.randint(0, 9)
            d = random.randint(1, 3)
            mods = [random.randint(1, 6) for _ in range(d)]
            feats = [random.randint(1, 4) for _ in range(d)]
            targets = [random.randrange(m) for m in mods]
            mod = random.choice([0, 1000000007, 998244353, 10])
            data2 += fmt_query(2, n, l, r, mod, mods, feats, targets)
            data3 += fmt_query(3, n, l, r, mod, mods, feats, targets)
        check(f"{name} Level 2 DP agrees with Level 3 conv-pow (25 queries, n<=350)", run(cmd, data2).split(), run(cmd, data3).split())
        check(f"{name} Level 3 huge n, l, r (~+-10^18) vs independent folded matrix power", run(cmd, dh).split(), exp_huge)


# ---------------------------------------------------------------- Stage 7
def p7_disjoint_backtrack(H, A, B):
    """Explicit vertex-disjoint lattice path enumeration oracle for small grids."""
    k = len(A)
    used = set()
    total = 0

    def dfs_path(idx, x, y):
        nonlocal total
        if x > B[idx] or y > H:
            return
        if (x, y) in used:
            return
        used.add((x, y))
        if x == B[idx] and y == H:
            if idx + 1 == k:
                total += 1
            else:
                dfs_path(idx + 1, A[idx + 1], 0)
        else:
            dfs_path(idx, x + 1, y)
            dfs_path(idx, x, y + 1)
        used.remove((x, y))

    if k == 0:
        return 1
    dfs_path(0, A[0], 0)
    return total


def p7_perm_brute(H, A, B, mod):
    k = len(A)
    M = [[math.comb(b - a + H, H) if b >= a else 0 for b in B] for a in A]
    ans = 0
    for perm in itertools.permutations(range(k)):
        prod = 1
        for i in range(k):
            prod = (prod * M[i][perm[i]]) % mod
        ans = (ans + prod) % mod
    return ans


def problem7():
    print("Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns (LGV / Lucas+F_2 / Ryser+Gray)")
    S = os.path.join(ROOT, "problems/stage-07-bronze-eagle/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p7_cpp")],
        "Rust": [os.path.join(BIN, "p7_rs")],
        "Python 3": [sys.executable, os.path.join(S, "07-bronze_eagle.py")],
        "Go": [os.path.join(BIN, "p7_go")],
        "Node.js": ["node", os.path.join(S, "07-bronze_eagle.js")],
    }
    MOD = 998244353

    # Small grids: explicit vertex-disjoint backtracking verifies Level 1 (LGV)
    l1_small = [
        (2, [0, 1], [1, 2]),
        (3, [0, 1], [2, 3]),
        (3, [0, 2, 4], [2, 4, 6]),
        (2, [0, 1, 2], [0, 2, 3]),
        (4, [0, 1], [1, 3]),
        (2, [0, 2, 3], [1, 2, 4]),
    ]
    l1_refs = [p7_disjoint_backtrack(H, A, B) % MOD for H, A, B in l1_small]
    l1_in = "".join(f"1 {len(A)} {H} " + " ".join(map(str, A)) + " " + " ".join(map(str, B)) + "\n" for H, A, B in l1_small)

    # Small k <= 7: k! brute-force permanent verifies BOTH Level 2A (mod 2) and Level 2B (mod 998244353)
    perm_cases = []
    for k in range(1, 8):
        for _ in range(5):
            H = random.randint(1, 15)
            A = sorted(random.sample(range(0, 25), k))
            B = sorted(random.sample(range(0, 30), k))
            perm_cases.append((H, A, B))
    ref_2a = [p7_perm_brute(H, A, B, 2) for H, A, B in perm_cases]
    ref_2b = [p7_perm_brute(H, A, B, MOD) for H, A, B in perm_cases]
    in_2a = "".join(f"2A {len(A)} {H} " + " ".join(map(str, A)) + " " + " ".join(map(str, B)) + "\n" for H, A, B in perm_cases)
    in_2b = "".join(f"2B {len(A)} {H} " + " ".join(map(str, A)) + " " + " ".join(map(str, B)) + "\n" for H, A, B in perm_cases)

    # Large stress tests across all 5 languages
    k_big = 80
    A_big = sorted(random.sample(range(0, 20000), k_big))
    B_big = sorted(random.sample(range(10000, 40000), k_big))
    in_l1_big = f"1 {k_big} 30000 " + " ".join(map(str, A_big)) + " " + " ".join(map(str, B_big)) + "\n"

    k_2a = 120
    H_2a = 10**18 - 1234567
    A_2a = sorted(random.sample(range(0, 10**17), k_2a))
    B_2a = sorted(random.sample(range(10**17, 9 * 10**17), k_2a))
    in_2a_huge = f"2A {k_2a} {H_2a} " + " ".join(map(str, A_2a)) + " " + " ".join(map(str, B_2a)) + "\n"

    k_2b = 15
    A_2b = sorted(random.sample(range(0, 500), k_2b))
    B_2b = sorted(random.sample(range(200, 1000), k_2b))
    in_2b_big = f"2B {k_2b} 5000 " + " ".join(map(str, A_2b)) + " " + " ".join(map(str, B_2b)) + "\n"

    stress_out = {}
    stress_in = in_l1_big + in_2a_huge + in_2b_big

    for name, cmd in impls.items():
        check(f"{name} Level 1 (LGV) vs explicit vertex-disjoint path backtracking ({len(l1_small)} grids)",
              list(map(int, run(cmd, l1_in).split())), l1_refs)
        check(f"{name} Level 2A (Lucas+F_2) vs k! permutation brute force ({len(perm_cases)} cases, k<=7)",
              list(map(int, run(cmd, in_2a).split())), ref_2a)
        check(f"{name} Level 2B (Ryser+Gray) vs k! permutation brute force ({len(perm_cases)} cases, k<=7)",
              list(map(int, run(cmd, in_2b).split())), ref_2b)
        stress_out[name] = run(cmd, stress_in).split()

    for name in impls:
        check(f"{name} stress (L1 k=80, L2A k=120 H~10^18, L2B k=15) agrees with C++20",
              stress_out[name], stress_out["C++20"])


# ---------------------------------------------------------------- Stage 5
def p5_brute(coins, L, R):
    MOD = 998244353
    n = len(coins)
    probs = [(u % MOD) * pow(v % MOD, MOD - 2, MOD) % MOD for u, v in coins]
    ans = 0
    for mask in range(1 << n):
        cnt = mask.bit_count()
        if L <= cnt <= R:
            p = 1
            for i in range(n):
                p = p * (probs[i] if (mask >> i) & 1 else (1 - probs[i]) % MOD) % MOD
            ans = (ans + p) % MOD
    return ans


def problem5():
    print("Stage 5 - The Weighted Galleons of the Star-Etched Dish (DP + Divide-and-Conquer NTT)")
    S = os.path.join(ROOT, "problems/stage-05-weighted-galleons/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p5_cpp")],
        "Rust": [os.path.join(BIN, "p5_rs")],
        "Python 3": [sys.executable, os.path.join(S, "05-weighted_galleons.py")],
        "Go": [os.path.join(BIN, "p5_go")],
        "Node.js": ["node", os.path.join(S, "05-weighted_galleons.js")],
    }
    small_cases = []
    for n in range(1, 11):
        for _ in range(3):
            coins = [(random.randint(0, 20), random.randint(1, 25)) for _ in range(n)]
            L = random.randint(0, n)
            R = random.randint(L, n)
            small_cases.append((coins, L, R))
    ref_l1 = [p5_brute(c, len(c) // 2 + 1, len(c)) for c, _, _ in small_cases]
    ref_l2 = [p5_brute(c, L, R) for c, L, R in small_cases]
    in_l1 = "".join(f"1 {len(c)} " + " ".join(f"{u} {v}" for u, v in c) + "\n" for c, _, _ in small_cases)
    in_l2 = "".join(f"2 {len(c)} {L} {R} " + " ".join(f"{u} {v}" for u, v in c) + "\n" for c, L, R in small_cases)

    # Medium n = 250: Level 1 DP vs Level 2 D&C NTT
    med_coins = [(random.randint(1, 1000), random.randint(1001, 5000)) for _ in range(250)]
    med_body = " ".join(f"{u} {v}" for u, v in med_coins)
    med_in = f"1 250 {med_body}\n2 250 126 250 {med_body}\n"

    # Large n = 4096 across all 5 languages
    big_coins = [(random.randint(1, 10**6), random.randint(1, 10**6)) for _ in range(4096)]
    big_in = f"2 4096 1000 3000 " + " ".join(f"{u} {v}" for u, v in big_coins) + "\n"
    big_out = {}

    for name, cmd in impls.items():
        check(f"{name} Level 1 DP vs 2^n brute force ({len(small_cases)} cases)",
              list(map(int, run(cmd, in_l1).split())), ref_l1)
        check(f"{name} Level 2 D&C NTT vs 2^n brute force ({len(small_cases)} cases)",
              list(map(int, run(cmd, in_l2).split())), ref_l2)
        m_res = run(cmd, med_in).split()
        check(f"{name} n=250 Level 1 DP equals Level 2 D&C NTT", m_res[0], m_res[1])
        big_out[name] = run(cmd, big_in).strip()

    for name in impls:
        check(f"{name} Level 2 D&C NTT n=4096 agrees with C++20", big_out[name], big_out["C++20"])

    # n = 50000 stress test on compiled languages
    huge_coins = [(random.randint(1, 10**6), random.randint(1, 10**6)) for _ in range(50000)]
    huge_in = f"2 50000 12345 34567 " + " ".join(f"{u} {v}" for u, v in huge_coins) + "\n"
    h_cpp = run(impls["C++20"], huge_in).strip()
    h_rs = run(impls["Rust"], huge_in).strip()
    h_go = run(impls["Go"], huge_in).strip()
    check("C++20 / Rust / Go Level 2 D&C NTT n=50000 agree", [h_rs, h_go], [h_cpp, h_cpp])


# ---------------------------------------------------------------- Stage 6
def p6_brute_unfold(period, m):
    def fc(c): return "V" if c == "L" else "M"
    def oc(c): return "M" if c == "V" else "V"
    w = ""
    T = len(period)
    for step in range(1, m + 1):
        ch = fc(period[(step - 1) % T])
        nxt = []
        for j, x in enumerate(w):
            nxt.append(ch if (j & 1) == 0 else oc(ch))
            nxt.append(x)
        nxt.append(ch if (len(w) & 1) == 0 else oc(ch))
        w = "".join(nxt)
    return w


def problem6():
    print("Stage 6 - The Unfolded Creases of the Hidden Parchment (O(1) L1 + O(|P|) halving L2)")
    S = os.path.join(ROOT, "problems/stage-06-hidden-parchment/solutions")
    impls = {
        "C++20": [os.path.join(BIN, "p6_cpp")],
        "Rust": [os.path.join(BIN, "p6_rs")],
        "Python 3": [sys.executable, os.path.join(S, "06-hidden_parchment.py")],
        "Go": [os.path.join(BIN, "p6_go")],
        "Node.js": ["node", os.path.join(S, "06-hidden_parchment.js")],
    }
    l1_q, l1_want = [], []
    l2_q, l2_want = [], []
    for per in ["L", "R", "LR", "RL", "LLR", "RLL", "LRRL", "LLRLR"]:
        for m in range(1, 9):
            w = p6_brute_unfold(per, m)
            full_seq = (per * ((m // len(per)) + 1))[:m]
            for k in random.sample(range(1, len(w) + 1), min(len(w), 15)):
                l1_q.append(f"1 {full_seq} {k}")
                l1_want.append(w[k - 1])
            pats = {"M", "V", "MM", "MV", "VM", "VV", "VVM", "MVV", "MVMV"}
            for _ in range(12):
                ln = random.randint(1, min(12, len(w)))
                st = random.randint(0, len(w) - ln)
                pats.add(w[st:st + ln])
            for pat in sorted(pats):
                cnt = sum(1 for i in range(len(w) - len(pat) + 1) if w[i:i + len(pat)] == pat)
                l2_q.append(f"2 {per} {m} {pat}")
                l2_want.append(str(cnt))

    l1_in = "\n".join(l1_q) + "\n"
    l2_in = "\n".join(l2_q) + "\n"

    # Huge m = 10^18, |P| = 50000 valid substring from W_18
    w18 = p6_brute_unfold("LRRLL", 17)
    pat_big = w18[1000:51000]
    huge_in = (
        f"2 LRRLL {10**18} {pat_big}\n"
        f"2 L {10**18} VVMVVMMVVM\n"
        f"2 RLR {10**18 - 7} M\n"
        f"1 {'LRRL' * 15} {2**59 - 12345}\n"
    )
    huge_out = {}

    for name, cmd in impls.items():
        check(f"{name} Level 1 vs unfolded brute force ({len(l1_q)} queries)",
              run(cmd, l1_in).split(), l1_want)
        check(f"{name} Level 2 vs unfolded brute force ({len(l2_q)} queries)",
              run(cmd, l2_in).split(), l2_want)
        huge_out[name] = run(cmd, huge_in).split()

    for name in impls:
        check(f"{name} huge m=10^18 |P|=50000 stress test agrees with C++20",
              huge_out[name], huge_out["C++20"])


def main():
    which = sys.argv[1] if len(sys.argv) > 1 else "all"
    mapping = {
        "1": [problem1], "2": [problem2], "3": [problem3], "4": [problem4],
        "5": [problem5], "6": [problem6], "7": [problem7],
    }
    todo = mapping.get(which, [problem1, problem2, problem3, problem4, problem5, problem6, problem7])
    for f in todo:
        f()
    if FAILURES:
        print(f"\nRESULT: {len(FAILURES)} FAILED: {FAILURES}")
        sys.exit(1)
    print("\nRESULT: all checks passed")


if __name__ == "__main__":
    main()
