// Stage 3 - Weights of the Tidal Astrolabe Scroll, C++20.
// Binomial moment decomposition + lean Fenwick trees (BITs) in O((k + 1) n log n).
// Supports Level 1 (k = 0), Level 2 (k = 1), and general k-th power (tag 3).
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

using i64 = int64_t;
using i128 = __int128_t;

static std::string to_string_i128(i128 x) {
    if (x == 0) return "0";
    bool neg = x < 0;
    if (neg) x = -x;
    std::string s;
    while (x > 0) {
        s.push_back(static_cast<char>('0' + static_cast<int>(x % 10)));
        x /= 10;
    }
    if (neg) s.push_back('-');
    std::reverse(s.begin(), s.end());
    return s;
}

static inline i128 norm_mod(i128 x, i64 mod) {
    if (mod == 0) return x;
    i128 r = x % mod;
    return r < 0 ? r + mod : r;
}

struct BIT {
    int n;
    i64 mod;
    std::vector<i128> tree;
    BIT(int n_, i64 mod_) : n(n_), mod(mod_), tree(n_ + 1, 0) {}

    void add(int i, i128 delta) {
        if (mod) {
            delta = norm_mod(delta, mod);
            for (; i <= n; i += i & -i) {
                tree[i] += delta;
                if (tree[i] >= mod) tree[i] -= mod;
            }
        } else {
            for (; i <= n; i += i & -i) tree[i] += delta;
        }
    }

    i128 prefix(int i) const {
        i128 s = 0;
        for (; i > 0; i -= i & -i) s += tree[i];
        return mod ? norm_mod(s, mod) : s;
    }
};

static std::vector<i128> moment_rank_sums(const std::vector<i64>& a, int k, i64 outmod) {
    int n = static_cast<int>(a.size());
    std::vector<std::vector<i128>> P(k + 1, std::vector<i128>(n + 1, 0));
    std::vector<std::vector<i128>> Q(k + 1, std::vector<i128>(n + 2, 0));

    for (int u = 1; u <= n; ++u) {
        i128 pw = 1;
        for (int r = 0; r <= k; ++r) {
            P[r][u] = norm_mod(P[r][u - 1] + pw, outmod);
            pw = norm_mod(pw * u, outmod);
        }
    }
    for (int v = n; v >= 1; --v) {
        i128 base = v + 1, pw = 1;
        for (int m = 0; m <= k; ++m) {
            Q[m][v] = norm_mod(Q[m][v + 1] + pw, outmod);
            pw = norm_mod(pw * base, outmod);
        }
    }

    // Binomial coefficients C(k, m) via Pascal's triangle.
    std::vector<std::vector<i128>> C(k + 1, std::vector<i128>(k + 1, 0));
    for (int i = 0; i <= k; ++i) {
        C[i][0] = C[i][i] = 1;
        for (int j = 1; j < i; ++j) {
            C[i][j] = norm_mod(C[i - 1][j - 1] + C[i - 1][j], outmod);
        }
    }
    std::vector<i128> coeff(k + 1);
    for (int m = 0; m <= k; ++m) {
        i128 c = C[k][m];
        if ((k - m) & 1) c = -c;
        coeff[m] = norm_mod(c, outmod);
    }

    std::vector<BIT> bitP, bitQ;
    bitP.reserve(k + 1);
    bitQ.reserve(k + 1);
    for (int r = 0; r <= k; ++r) {
        bitP.emplace_back(n, outmod);
        bitQ.emplace_back(n, outmod);
    }
    std::vector<i128> totalQ(k + 1, 0);

    std::vector<int> order(n);
    std::iota(order.begin(), order.end(), 1);
    std::sort(order.begin(), order.end(), [&](int i, int j) {
        return a[i - 1] < a[j - 1];
    });

    std::vector<i128> ans(n + 1, 0);
    for (int idx = 0; idx < n; ) {
        int j = idx;
        while (j < n && a[order[j] - 1] == a[order[idx] - 1]) ++j;
        for (int t = idx; t < j; ++t) {
            int p = order[t];
            for (int r = 0; r <= k; ++r) {
                bitP[r].add(p, P[r][p]);
                bitQ[r].add(p, Q[r][p]);
                totalQ[r] = norm_mod(totalQ[r] + Q[r][p], outmod);
            }
        }
        for (int t = idx; t < j; ++t) {
            int p = order[t];
            i128 s = 0;
            for (int m = 0; m <= k; ++m) {
                int r = k - m;
                i128 lp = bitP[r].prefix(p);
                i128 rq = norm_mod(totalQ[m] - bitQ[m].prefix(p), outmod);
                i128 term = norm_mod(norm_mod(Q[m][p] * lp, outmod) + norm_mod(P[r][p] * rq, outmod), outmod);
                s = norm_mod(s + norm_mod(coeff[m] * term, outmod), outmod);
            }
            ans[p] = norm_mod(s, outmod);
        }
        idx = j;
    }
    ans.erase(ans.begin());
    return ans;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    std::vector<i64> data;
    i64 x;
    while (std::cin >> x) data.push_back(x);
    if (data.empty()) return 0;

    if (data[0] >= 1 && static_cast<size_t>(1 + data[0]) == data.size()) {
        int n = static_cast<int>(data[0]);
        std::vector<i64> a(data.begin() + 1, data.begin() + 1 + n);
        for (i128 v : moment_rank_sums(a, 0, 0)) std::cout << to_string_i128(v) << '\n';
        return 0;
    }

    size_t pos = 0;
    while (pos < data.size()) {
        i64 tag = data[pos];
        int n = 0, k = 0;
        i64 outmod = 0;
        if (tag == 1) {
            n = static_cast<int>(data[pos + 1]);
            pos += 2;
        } else if (tag == 2) {
            n = static_cast<int>(data[pos + 1]);
            outmod = data[pos + 2];
            k = 1;
            pos += 3;
        } else if (tag == 3) {
            n = static_cast<int>(data[pos + 1]);
            k = static_cast<int>(data[pos + 2]);
            outmod = data[pos + 3];
            pos += 4;
        } else {
            break;
        }
        std::vector<i64> a(data.begin() + pos, data.begin() + pos + n);
        pos += n;
        for (i128 v : moment_rank_sums(a, k, outmod)) std::cout << to_string_i128(v) << '\n';
    }
    return 0;
}
