// Stage 6 - The Unfolded Creases of the Hidden Parchment, C++20.
// Level 1: O(1) trailing-zero lookup for the k-th crease ('M' or 'V').
// Level 2: O(|P| + log m) odd/even alternating halving recursion mod 10^9 + 7 (m <= 10^18).
#include <bit>
#include <cctype>
#include <cstdint>
#include <iostream>
#include <string>

using u64 = uint64_t;
static constexpr u64 MOD = 1000000007ULL;

static inline char fold_char(char c) { return c == 'L' ? 'V' : 'M'; }
static inline char opp_char(char c) { return c == 'V' ? 'M' : 'V'; }

static u64 mod_pow2(u64 e) {
    u64 r = 1, a = 2;
    while (e > 0) {
        if (e & 1ULL) r = r * a % MOD;
        a = a * a % MOD;
        e >>= 1;
    }
    return r;
}

static char level1_crease(const std::string& seq, u64 k) {
    size_t m = seq.size();
    int a = std::countr_zero(k);
    u64 b = k >> (a + 1);
    char base = fold_char(seq[m - 1 - a]);
    return (b & 1ULL) ? opp_char(base) : base;
}

static u64 level2_count(const std::string& period, u64 m, const std::string& P, int parity = -1) {
    if (m == 0) return 0;
    u64 T = period.size();
    char s1 = fold_char(period[0]);
    if (P.size() == 1) {
        char x = P[0];
        if (m == 1) {
            if (parity == 0) return 0;
            return x == s1 ? 1 : 0;
        }
        if (parity == -1) {
            u64 p2 = mod_pow2(m - 1);
            return x == s1 ? p2 : (p2 + MOD - 1) % MOD;
        }
        if (parity == 1) {
            return mod_pow2(m - 2);
        }
        u64 p2 = mod_pow2(m - 2);
        return x == s1 ? p2 : (p2 + MOD - 1) % MOD;
    }
    if (m == 1) return 0;

    char ch = fold_char(period[(m - 1) % T]);
    u64 ans = 0;

    if (parity == -1 || parity == 1) {
        char p0 = P[0], op0 = opp_char(p0);
        bool ok = true;
        for (size_t i = 0, idx = 0; i < P.size(); i += 2, ++idx) {
            if (P[i] != ((idx & 1) ? op0 : p0)) { ok = false; break; }
        }
        if (ok) {
            int req_j_par = (p0 == ch) ? 0 : 1;
            std::string p_even;
            p_even.reserve(P.size() / 2);
            for (size_t i = 1; i < P.size(); i += 2) p_even.push_back(P[i]);
            ans = (ans + level2_count(period, m - 1, p_even, 1 - req_j_par)) % MOD;
        }
    }

    if (parity == -1 || parity == 0) {
        char p1 = P[1], op1 = opp_char(p1);
        bool ok = true;
        for (size_t i = 1, idx = 0; i < P.size(); i += 2, ++idx) {
            if (P[i] != ((idx & 1) ? op1 : p1)) { ok = false; break; }
        }
        if (ok) {
            int req_j_par = (p1 == ch) ? 0 : 1;
            std::string p_odd;
            p_odd.reserve((P.size() + 1) / 2);
            for (size_t i = 0; i < P.size(); i += 2) p_odd.push_back(P[i]);
            ans = (ans + level2_count(period, m - 1, p_odd, req_j_par)) % MOD;
        }
    }
    return ans;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    int tag;
    while (std::cin >> tag) {
        if (tag == 1) {
            std::string seq;
            u64 k;
            std::cin >> seq >> k;
            for (char& c : seq) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            std::cout << level1_crease(seq, k) << '\n';
        } else if (tag == 2) {
            std::string period, P;
            u64 m;
            std::cin >> period >> m >> P;
            for (char& c : period) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            for (char& c : P) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            std::cout << level2_count(period, m, P) << '\n';
        }
    }
    return 0;
}
