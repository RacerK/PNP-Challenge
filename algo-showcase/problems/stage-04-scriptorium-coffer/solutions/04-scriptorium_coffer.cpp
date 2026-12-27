// Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer, C++20.
// Optimal Level 3: O(L) full-period folding modulo L = lcm(M_1, ..., M_d, 2) +
// O(S^2 log n) finite abelian group cyclic convolution exponentiation (n, l, r <= 10^18).
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

using i64 = int64_t;
using u64 = uint64_t;
using i128 = __int128_t;
using u128 = __uint128_t;

struct Big {
    static constexpr uint32_t B = 1000000000u;
    std::vector<uint32_t> a;
    Big(u128 v = 0) { while (v) { a.push_back(uint32_t(v % B)); v /= B; } }
    bool is_zero() const { return a.empty(); }
    void trim() { while (!a.empty() && a.back() == 0) a.pop_back(); }
    Big& operator+=(const Big& o) {
        u64 carry = 0;
        for (size_t i = 0; i < std::max(a.size(), o.a.size()) || carry; ++i) {
            if (i == a.size()) a.push_back(0);
            u64 cur = carry + a[i] + (i < o.a.size() ? o.a[i] : 0);
            a[i] = uint32_t(cur % B);
            carry = cur / B;
        }
        return *this;
    }
    Big operator*(const Big& o) const {
        if (a.empty() || o.a.empty()) return Big(0);
        std::vector<u128> tmp(a.size() + o.a.size(), 0);
        for (size_t i = 0; i < a.size(); ++i)
            for (size_t j = 0; j < o.a.size(); ++j)
                tmp[i + j] += u128(a[i]) * o.a[j];
        Big r;
        u128 carry = 0;
        for (size_t i = 0; i < tmp.size(); ++i) {
            u128 cur = tmp[i] + carry;
            r.a.push_back(uint32_t(cur % B));
            carry = cur / B;
        }
        while (carry) { r.a.push_back(uint32_t(carry % B)); carry /= B; }
        r.trim();
        return r;
    }
    std::string str() const {
        if (a.empty()) return "0";
        std::string s = std::to_string(a.back());
        for (size_t i = a.size() - 1; i-- > 0;) {
            std::string p = std::to_string(a[i]);
            s += std::string(9 - p.size(), '0') + p;
        }
        return s;
    }
};

struct Num {
    u64 r = 0;
    Big b;
};

static u64 MOD = 0;

static Num from_u128(u128 v) {
    Num x;
    if (MOD) x.r = u64(v % MOD);
    else x.b = Big(v);
    return x;
}
static bool is_zero(const Num& x) { return MOD ? (x.r == 0) : x.b.is_zero(); }
static void add_inplace(Num& x, const Num& y) {
    if (MOD) {
        x.r += y.r;
        if (x.r >= MOD) x.r -= MOD;
    } else {
        x.b += y.b;
    }
}
static Num mul(const Num& x, const Num& y) {
    Num z;
    if (MOD) z.r = u64((u128(x.r) * y.r) % MOD);
    else z.b = x.b * y.b;
    return z;
}
static std::string to_str(const Num& x) {
    return MOD ? std::to_string(x.r % MOD) : x.b.str();
}

static int feat_mod(int f, u64 v, int m) {
    if (m == 1) return 0;
    if (f == 1) return int(v % m);
    if (f == 2) { u64 vm = v % m; return int((vm * vm) % m); }
    if (f == 3) { u64 vm = v % m; return int(((vm * vm % m) * vm) % m); }
    if (f == 4) return (v & 1ULL) == 0 ? 1 : 0;
    return 0;
}

static std::vector<int> compute_strides(const std::vector<int>& mods) {
    int d = static_cast<int>(mods.size());
    std::vector<int> st(d, 1);
    for (int j = d - 2; j >= 0; --j) st[j] = st[j + 1] * mods[j + 1];
    return st;
}

static std::vector<Num> folded_distribution(i64 l, i64 r, const std::vector<int>& mods,
                                            const std::vector<int>& feats, const std::vector<int>& st) {
    int S = st[0] * mods[0];
    std::vector<Num> dist(S, from_u128(0));
    if (r < l) return dist;

    u64 L = 2;
    for (int m : mods) L = std::lcm(L, u64(m));

    u128 len = u128(i128(r) - i128(l) + 1);
    u128 full = len / L;
    u64 rem = u64(len % L);
    i128 l_mod = i128(l) % i128(L);
    if (l_mod < 0) l_mod += i128(L);
    u64 base_v = u64(l_mod);

    for (u64 t = 0; t < L; ++t) {
        u128 mult = full + (t < rem ? 1 : 0);
        if (mult == 0) continue;
        u64 v = (base_v + t) % L;
        int idx = 0;
        for (size_t j = 0; j < mods.size(); ++j) {
            idx += feat_mod(feats[j], v, mods[j]) * st[j];
        }
        add_inplace(dist[idx], from_u128(mult));
    }
    return dist;
}

static std::vector<std::vector<int>> build_add_table(const std::vector<int>& mods,
                                                     const std::vector<int>& st, int S) {
    int d = static_cast<int>(mods.size());
    std::vector<std::vector<int>> coords(S, std::vector<int>(d));
    for (int s = 0; s < S; ++s)
        for (int j = 0; j < d; ++j)
            coords[s][j] = (s / st[j]) % mods[j];
    std::vector<std::vector<int>> tbl(S, std::vector<int>(S, 0));
    for (int a = 0; a < S; ++a) {
        for (int b = 0; b < S; ++b) {
            int idx = 0;
            for (int j = 0; j < d; ++j) idx += ((coords[a][j] + coords[b][j]) % mods[j]) * st[j];
            tbl[a][b] = idx;
        }
    }
    return tbl;
}

static std::vector<Num> convolve(const std::vector<Num>& u, const std::vector<Num>& v,
                                 const std::vector<std::vector<int>>& add_tbl) {
    int S = static_cast<int>(u.size());
    std::vector<Num> w(S, from_u128(0));
    for (int a = 0; a < S; ++a) {
        if (is_zero(u[a])) continue;
        for (int b = 0; b < S; ++b) {
            if (is_zero(v[b])) continue;
            add_inplace(w[add_tbl[a][b]], mul(u[a], v[b]));
        }
    }
    return w;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    int level;
    while (std::cin >> level) {
        u64 n;
        i64 l, r;
        u64 outmod;
        std::cin >> n >> l >> r >> outmod;
        MOD = outmod;

        std::vector<int> mods, feats, targets;
        if (level == 1) {
            mods = {3};
            feats = {1};
            targets = {0};
        } else {
            int d;
            std::cin >> d;
            mods.resize(d);
            feats.resize(d);
            targets.resize(d);
            for (int i = 0; i < d; ++i) std::cin >> mods[i];
            for (int i = 0; i < d; ++i) std::cin >> feats[i];
            for (int i = 0; i < d; ++i) {
                i64 t;
                std::cin >> t;
                int m = mods[i];
                targets[i] = int(((t % m) + m) % m);
            }
        }

        auto st = compute_strides(mods);
        int S = st[0] * mods[0];
        auto dist = folded_distribution(l, r, mods, feats, st);
        auto add_tbl = build_add_table(mods, st, S);

        std::vector<Num> res(S, from_u128(0));
        res[0] = from_u128(1);

        if (level == 1 || level == 2) {
            for (u64 step = 0; step < n; ++step) res = convolve(res, dist, add_tbl);
        } else {
            auto base = dist;
            u64 e = n;
            while (e > 0) {
                if (e & 1ULL) res = convolve(res, base, add_tbl);
                e >>= 1;
                if (e > 0) base = convolve(base, base, add_tbl);
            }
        }

        int tgt = 0;
        for (size_t j = 0; j < mods.size(); ++j) tgt += targets[j] * st[j];
        std::cout << to_str(res[tgt]) << '\n';
    }
    return 0;
}
