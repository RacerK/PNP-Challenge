// Stage 1 - Seals of the Silent Cloister (Interval Binary Tree), C++20.
// Level 1: O(n) in-order bucket sort.
// Level 2: strict O(log n) time, O(1) space (zero hash maps / memoization).
#include <algorithm>
#include <bit>
#include <cctype>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using u64 = uint64_t;
using i64 = int64_t;

static std::vector<int> fill_in(int n) {
    std::vector<std::vector<int>> bucket(n + 1);
    struct Frame { int l, r; bool seen; };
    std::vector<Frame> st;
    st.push_back({1, n, false});
    while (!st.empty()) {
        auto [l, r, seen] = st.back();
        st.pop_back();
        if (l > r) continue;
        int m = l + (r - l) / 2;
        if (!seen) {
            st.push_back({l, r, true});
            st.push_back({l, m - 1, false});
        } else {
            bucket[r - l + 1].push_back(m);
            st.push_back({m + 1, r, false});
        }
    }
    std::vector<int> res(n + 1, 0);
    int label = 1;
    for (int len = n; len >= 1; --len) {
        for (int m : bucket[len]) res[m] = label++;
    }
    res.erase(res.begin());
    return res;
}

static u64 count_eq(u64 S, u64 K) {
    if (K == 0 || K > S) return 0;
    u64 q = S / K;
    int d0 = static_cast<int>(std::bit_width(q)) - 1;
    u64 ans = 0;
    for (int d = std::max(0, d0 - 1); d <= d0 + 1; ++d) {
        if (d >= 63) break;
        u64 P = u64(1) << d;
        if (P > S + 1) break;
        u64 hi = (S + 1) / P;
        u64 rem = (S + 1) % P;
        u64 lo = hi - 1;
        if (rem == 0) {
            if (lo == K) ans += P;
        } else {
            if (hi == K) ans += rem;
            if (lo == K) ans += P - rem;
        }
    }
    return ans;
}

static u64 count_gt(u64 S, u64 K) {
    u64 lo = S, c0 = 1, c1 = 0, total = 0;
    while (lo >= 1 || c1 > 0) {
        if (lo + 1 <= K) break;
        if (lo + 1 > K) total += c1;
        if (lo > K) total += c0;
        if (lo == 0) break;
        if ((lo & 1ULL) == 0) {
            lo = lo / 2 - 1;
            c1 = c0 + 2 * c1;
        } else {
            lo = lo / 2;
            c0 = 2 * c0 + c1;
        }
    }
    return total;
}

static u64 val_query(u64 n, u64 p) {
    u64 l = 1, r = n, K = 0;
    while (l <= r) {
        u64 m = l + (r - l) / 2;
        if (p == m) { K = r - l + 1; break; }
        if (p < m) r = m - 1;
        else l = m + 1;
    }
    u64 ans = count_gt(n, K);
    l = 1; r = n;
    while (l <= r) {
        u64 m = l + (r - l) / 2;
        u64 left_len = m - l;
        if (p == m) {
            ans += count_eq(left_len, K) + 1;
            break;
        } else if (p < m) {
            r = m - 1;
        } else {
            ans += count_eq(left_len, K);
            l = m + 1;
        }
    }
    return ans;
}

static u64 pos_query(u64 n, u64 t) {
    u64 lo = n, c0 = 1, c1 = 0, rem = t, K = 1;
    while (lo >= 1 || c1 > 0) {
        if (c1 > 0) {
            if (rem <= c1) { K = lo + 1; break; }
            rem -= c1;
        }
        if (lo >= 2) {
            if (c0 > 0) {
                if (rem <= c0) { K = lo; break; }
                rem -= c0;
            }
        } else {
            K = 1;
            break;
        }
        if ((lo & 1ULL) == 0) {
            lo = lo / 2 - 1;
            c1 = c0 + 2 * c1;
        } else {
            lo = lo / 2;
            c0 = 2 * c0 + c1;
        }
    }
    u64 l = 1, r = n;
    while (l <= r) {
        u64 m = l + (r - l) / 2;
        u64 left_cnt = count_eq(m - l, K);
        if (rem <= left_cnt) {
            r = m - 1;
        } else {
            rem -= left_cnt;
            if (r - l + 1 == K && rem == 1) return m;
            l = m + 1;
        }
    }
    return 0;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);

    std::vector<std::string> tokens;
    std::string tok;
    while (std::cin >> tok) tokens.push_back(tok);
    if (tokens.empty()) return 0;

    if (tokens.size() == 1 && std::isdigit(static_cast<unsigned char>(tokens[0][0]))) {
        int n = std::stoi(tokens[0]);
        auto res = fill_in(n);
        for (int i = 0; i < n; ++i) {
            if (i) std::cout << ' ';
            std::cout << res[i];
        }
        std::cout << '\n';
        return 0;
    }

    for (size_t i = 0; i < tokens.size(); ) {
        if (tokens[i] == "2") ++i;
        std::string cmd = tokens[i];
        for (char& c : cmd) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
        u64 n = std::stoull(tokens[i + 1]);
        u64 x = std::stoull(tokens[i + 2]);
        i += 3;
        if (cmd == "VAL") std::cout << val_query(n, x) << '\n';
        else if (cmd == "POS") std::cout << pos_query(n, x) << '\n';
    }
    return 0;
}
