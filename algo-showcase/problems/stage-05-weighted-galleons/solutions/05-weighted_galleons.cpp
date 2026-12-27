// Stage 5 - The Weighted Galleons of the Star-Etched Dish, C++20.
// Level 1: O(n^2) DP.
// Level 2: O(n log^2 n) Divide-and-Conquer NTT mod 998244353.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>

using u64 = uint64_t;
static constexpr u64 MOD = 998244353ULL;
static constexpr u64 G = 3ULL;

static u64 mod_pow(u64 a, u64 e) {
    u64 r = 1;
    a %= MOD;
    while (e > 0) {
        if (e & 1) r = r * a % MOD;
        a = a * a % MOD;
        e >>= 1;
    }
    return r;
}

static void ntt(std::vector<u64>& a, bool invert) {
    int n = static_cast<int>(a.size());
    for (int i = 1, j = 0; i < n; ++i) {
        int bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) std::swap(a[i], a[j]);
    }
    for (int len = 2; len <= n; len <<= 1) {
        u64 wlen = mod_pow(G, (MOD - 1) / len);
        if (invert) wlen = mod_pow(wlen, MOD - 2);
        int half = len >> 1;
        for (int i = 0; i < n; i += len) {
            u64 w = 1;
            for (int k = 0; k < half; ++k) {
                u64 u = a[i + k];
                u64 v = a[i + k + half] * w % MOD;
                a[i + k] = (u + v >= MOD) ? (u + v - MOD) : (u + v);
                a[i + k + half] = (u >= v) ? (u - v) : (u + MOD - v);
                w = w * wlen % MOD;
            }
        }
    }
    if (invert) {
        u64 inv_n = mod_pow(n, MOD - 2);
        for (u64& x : a) x = x * inv_n % MOD;
    }
}

static std::vector<u64> poly_mul(const std::vector<u64>& a, const std::vector<u64>& b) {
    int na = static_cast<int>(a.size()), nb = static_cast<int>(b.size());
    int need = na + nb - 1;
    if (std::min(na, nb) <= 32) {
        std::vector<u64> res(need, 0);
        for (int i = 0; i < na; ++i) {
            if (!a[i]) continue;
            for (int j = 0; j < nb; ++j) {
                res[i + j] = (res[i + j] + a[i] * b[j]) % MOD;
            }
        }
        return res;
    }
    int sz = 1;
    while (sz < need) sz <<= 1;
    std::vector<u64> fa(a.begin(), a.end()), fb(b.begin(), b.end());
    fa.resize(sz, 0);
    fb.resize(sz, 0);
    ntt(fa, false);
    ntt(fb, false);
    for (int i = 0; i < sz; ++i) fa[i] = fa[i] * fb[i] % MOD;
    ntt(fa, true);
    fa.resize(need);
    return fa;
}

static u64 solve_dp(const std::vector<u64>& probs, int L, int R) {
    int n = static_cast<int>(probs.size());
    std::vector<u64> dp(n + 1, 0);
    dp[0] = 1;
    for (int i = 0; i < n; ++i) {
        u64 p = probs[i];
        u64 q = (MOD + 1 - p) % MOD;
        for (int j = i + 1; j >= 1; --j) {
            dp[j] = (dp[j] * q + dp[j - 1] * p) % MOD;
        }
        dp[0] = dp[0] * q % MOD;
    }
    u64 ans = 0;
    for (int k = std::max(0, L); k <= std::min(n, R); ++k) ans = (ans + dp[k]) % MOD;
    return ans;
}

static u64 solve_dc_ntt(const std::vector<u64>& probs, int L, int R) {
    int n = static_cast<int>(probs.size());
    if (n == 0) return (L <= 0 && 0 <= R) ? 1 : 0;
    std::vector<std::vector<u64>> polys(n);
    for (int i = 0; i < n; ++i) {
        u64 p = probs[i];
        polys[i] = {(MOD + 1 - p) % MOD, p};
    }
    while (polys.size() > 1) {
        std::vector<std::vector<u64>> nxt;
        nxt.reserve((polys.size() + 1) / 2);
        for (size_t i = 0; i < polys.size(); i += 2) {
            if (i + 1 < polys.size()) nxt.push_back(poly_mul(polys[i], polys[i + 1]));
            else nxt.push_back(std::move(polys[i]));
        }
        polys = std::move(nxt);
    }
    const auto& F = polys[0];
    u64 ans = 0;
    for (int k = std::max(0, L); k <= std::min(n, R); ++k) ans = (ans + F[k]) % MOD;
    return ans;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    int tag;
    while (std::cin >> tag) {
        int n, L, R;
        if (tag == 1) {
            std::cin >> n;
            L = n / 2 + 1;
            R = n;
        } else {
            std::cin >> n >> L >> R;
        }
        std::vector<u64> probs(n);
        for (int i = 0; i < n; ++i) {
            int64_t u_raw, v_raw;
            std::cin >> u_raw >> v_raw;
            u64 u = u64((u_raw % int64_t(MOD) + int64_t(MOD)) % int64_t(MOD));
            u64 v = u64((v_raw % int64_t(MOD) + int64_t(MOD)) % int64_t(MOD));
            probs[i] = u * mod_pow(v, MOD - 2) % MOD;
        }
        std::cout << (tag == 1 ? solve_dp(probs, L, R) : solve_dc_ntt(probs, L, R)) << '\n';
    }
    return 0;
}
