// Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns, C++20.
// Level 1  (1 ): LGV determinant mod 998244353, O(H + W + k^3).
// Level 2A (2A): Lucas ((dx & H) == 0) + u64 bitset F_2 elimination, O(k^3 / 64), H,W <= 10^18.
// Level 2B (2B): Ryser inclusion-exclusion + Gray code permanent mod 998244353, O(k * 2^k).
#include <algorithm>
#include <bit>
#include <cctype>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using i64 = int64_t;
using u64 = uint64_t;

static constexpr u64 MOD = 998244353ULL;

static u64 mod_pow(u64 a, u64 e) {
    u64 r = 1;
    a %= MOD;
    while (e > 0) {
        if (e & 1) r = (r * a) % MOD;
        a = (a * a) % MOD;
        e >>= 1;
    }
    return r;
}

static std::vector<std::vector<u64>> build_matrix_mod(int H, const std::vector<i64>& A, const std::vector<i64>& B) {
    int k = static_cast<int>(A.size());
    i64 max_dx = 0;
    for (i64 a : A) for (i64 b : B) max_dx = std::max(max_dx, b - a);
    int max_n = H + static_cast<int>(max_dx);

    std::vector<u64> fact(max_n + 1, 1), inv_fact(max_n + 1, 1);
    for (int i = 1; i <= max_n; ++i) fact[i] = fact[i - 1] * i % MOD;
    inv_fact[max_n] = mod_pow(fact[max_n], MOD - 2);
    for (int i = max_n; i >= 1; --i) inv_fact[i - 1] = inv_fact[i] * i % MOD;

    u64 inv_H = inv_fact[H];
    std::vector<std::vector<u64>> M(k, std::vector<u64>(k, 0));
    for (int i = 0; i < k; ++i) {
        for (int j = 0; j < k; ++j) {
            i64 dx = B[j] - A[i];
            if (dx >= 0) {
                M[i][j] = fact[dx + H] * inv_H % MOD * inv_fact[dx] % MOD;
            }
        }
    }
    return M;
}

static u64 det_mod(std::vector<std::vector<u64>> M) {
    int k = static_cast<int>(M.size());
    u64 det = 1;
    for (int col = 0; col < k; ++col) {
        int piv = -1;
        for (int r = col; r < k; ++r) {
            if (M[r][col] != 0) { piv = r; break; }
        }
        if (piv == -1) return 0;
        if (piv != col) {
            std::swap(M[col], M[piv]);
            det = (MOD - det) % MOD;
        }
        u64 pv = M[col][col];
        det = det * pv % MOD;
        u64 inv_pv = mod_pow(pv, MOD - 2);
        for (int r = col + 1; r < k; ++r) {
            if (M[r][col] != 0) {
                u64 factor = M[r][col] * inv_pv % MOD;
                for (int c = col; c < k; ++c) {
                    u64 sub = factor * M[col][c] % MOD;
                    M[r][c] = (M[r][c] >= sub) ? (M[r][c] - sub) : (M[r][c] + MOD - sub);
                }
            }
        }
    }
    return det;
}

static int det_f2_lucas(u64 H, const std::vector<i64>& A, const std::vector<i64>& B) {
    int k = static_cast<int>(A.size());
    int words = (k + 63) / 64;
    std::vector<std::vector<u64>> rows(k, std::vector<u64>(words, 0));
    for (int i = 0; i < k; ++i) {
        for (int j = 0; j < k; ++j) {
            if (B[j] >= A[i]) {
                u64 dx = static_cast<u64>(B[j] - A[i]);
                if ((dx & H) == 0) rows[i][j >> 6] |= (u64(1) << (j & 63));
            }
        }
    }
    for (int col = 0; col < k; ++col) {
        int w = col >> 6;
        u64 bit = u64(1) << (col & 63);
        int piv = -1;
        for (int r = col; r < k; ++r) {
            if (rows[r][w] & bit) { piv = r; break; }
        }
        if (piv == -1) return 0;
        if (piv != col) std::swap(rows[col], rows[piv]);
        for (int r = col + 1; r < k; ++r) {
            if (rows[r][w] & bit) {
                for (int t = w; t < words; ++t) rows[r][t] ^= rows[col][t];
            }
        }
    }
    return 1;
}

static u64 perm_ryser_gray(const std::vector<std::vector<u64>>& M) {
    int k = static_cast<int>(M.size());
    if (k == 0) return 1;
    std::vector<u64> row_sum(k, 0);
    u64 ans = 0;
    int pop = 0;
    uint32_t total = 1u << k;
    for (uint32_t mask = 1; mask < total; ++mask) {
        int bit = std::countr_zero(mask);
        uint32_t gray = mask ^ (mask >> 1);
        if ((gray >> bit) & 1u) {
            ++pop;
            for (int i = 0; i < k; ++i) {
                row_sum[i] += M[i][bit];
                if (row_sum[i] >= MOD) row_sum[i] -= MOD;
            }
        } else {
            --pop;
            for (int i = 0; i < k; ++i) {
                row_sum[i] = (row_sum[i] >= M[i][bit]) ? (row_sum[i] - M[i][bit]) : (row_sum[i] + MOD - M[i][bit]);
            }
        }
        u64 prod = 1;
        for (int i = 0; i < k; ++i) prod = prod * row_sum[i] % MOD;
        if (((k - pop) & 1) == 0) {
            ans += prod;
            if (ans >= MOD) ans -= MOD;
        } else {
            ans = (ans >= prod) ? (ans - prod) : (ans + MOD - prod);
        }
    }
    return ans;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    std::string tag;
    while (std::cin >> tag) {
        for (char& c : tag) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
        int k;
        u64 H;
        std::cin >> k >> H;
        std::vector<i64> A(k), B(k);
        for (int i = 0; i < k; ++i) std::cin >> A[i];
        for (int i = 0; i < k; ++i) std::cin >> B[i];

        if (tag == "1") {
            std::cout << det_mod(build_matrix_mod(static_cast<int>(H), A, B)) << '\n';
        } else if (tag == "2A") {
            std::cout << det_f2_lucas(H, A, B) << '\n';
        } else if (tag == "2B") {
            std::cout << perm_ryser_gray(build_matrix_mod(static_cast<int>(H), A, B)) << '\n';
        }
    }
    return 0;
}
