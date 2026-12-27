// Stage 2 - The Even-Handed Balance of Gringotts, C++20.
// Zero BigInt / Fraction; linear O(|S| + d) streaming midpoint comparison.
#include <algorithm>
#include <cctype>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

static const char DIGITS[] = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";

static int char_val(char ch, int base) {
    unsigned char u = static_cast<unsigned char>(std::toupper(static_cast<unsigned char>(ch)));
    int v = -1;
    if (u >= '0' && u <= '9') v = u - '0';
    else if (u >= 'A' && u <= 'Z') v = u - 'A' + 10;
    if (v < 0 || v >= base) throw std::invalid_argument("invalid digit");
    return v;
}

static void add_one(std::vector<int>& int_d, std::vector<int>& frac_d, int base) {
    int carry = 1;
    for (int i = static_cast<int>(frac_d.size()) - 1; i >= 0 && carry; --i) {
        int s = frac_d[i] + carry;
        if (s >= base) { frac_d[i] = s - base; carry = 1; }
        else { frac_d[i] = s; carry = 0; }
    }
    for (int i = static_cast<int>(int_d.size()) - 1; i >= 0 && carry; --i) {
        int s = int_d[i] + carry;
        if (s >= base) { int_d[i] = s - base; carry = 1; }
        else { int_d[i] = s; carry = 0; }
    }
    if (carry) int_d.insert(int_d.begin(), 1);
}

static std::string round_streaming(const std::string& lit, int base, int d) {
    std::string s = lit;
    bool negative = false;
    if (!s.empty() && (s[0] == '+' || s[0] == '-')) {
        negative = (s[0] == '-');
        s.erase(s.begin());
    }
    std::string rep_str;
    if (!s.empty() && s.back() == ')') {
        auto open_pos = s.find('(');
        if (open_pos == std::string::npos) throw std::invalid_argument("unbalanced parentheses");
        rep_str = s.substr(open_pos + 1, s.size() - open_pos - 2);
        s.resize(open_pos);
    }
    auto dot = s.find('.');
    std::string ip_str = (dot == std::string::npos) ? s : s.substr(0, dot);
    std::string fp_str = (dot == std::string::npos) ? "" : s.substr(dot + 1);

    std::vector<int> int_d, frac_d, rep_d;
    int_d.reserve(ip_str.size() + 1);
    for (char c : ip_str) int_d.push_back(char_val(c, base));
    if (int_d.empty()) int_d.push_back(0);
    frac_d.reserve(fp_str.size());
    for (char c : fp_str) frac_d.push_back(char_val(c, base));
    rep_d.reserve(rep_str.size());
    for (char c : rep_str) rep_d.push_back(char_val(c, base));

    if (!rep_d.empty() && std::all_of(rep_d.begin(), rep_d.end(), [&](int v) { return v == base - 1; })) {
        rep_d.clear();
        add_one(int_d, frac_d, base);
    }

    int flen = static_cast<int>(frac_d.size());
    int rlen = static_cast<int>(rep_d.size());
    auto digit_at = [&](int idx) -> int {
        if (idx < flen) return frac_d[idx];
        if (rlen > 0) return rep_d[(idx - flen) % rlen];
        return 0;
    };

    int cmp = 0;
    if (base % 2 == 0) {
        int half = base / 2;
        int first = digit_at(d);
        if (first < half) cmp = -1;
        else if (first > half) cmp = 1;
        else {
            bool nonzero = false;
            for (int idx = d + 1; idx < flen; ++idx) {
                if (frac_d[idx] != 0) { nonzero = true; break; }
            }
            if (!nonzero && rlen > 0) {
                for (int v : rep_d) {
                    if (v != 0) { nonzero = true; break; }
                }
            }
            cmp = nonzero ? 1 : 0;
        }
    } else {
        int half = (base - 1) / 2;
        for (int idx = d; idx < flen; ++idx) {
            if (frac_d[idx] != half) {
                cmp = (frac_d[idx] < half) ? -1 : 1;
                break;
            }
        }
        if (cmp == 0) {
            if (rlen == 0) {
                cmp = -1;
            } else {
                int start = std::max(d, flen);
                int off = (start - flen) % rlen;
                for (int t = 0; t < rlen; ++t) {
                    int v = rep_d[(off + t) % rlen];
                    if (v != half) {
                        cmp = (v < half) ? -1 : 1;
                        break;
                    }
                }
            }
        }
    }

    std::vector<int> kept_frac(d);
    for (int i = 0; i < d; ++i) kept_frac[i] = digit_at(i);

    bool q_odd = false;
    if (base % 2 == 0) {
        int last = (d > 0) ? kept_frac.back() : int_d.back();
        q_odd = ((last & 1) != 0);
    } else {
        int parity = 0;
        for (int v : int_d) parity ^= (v & 1);
        for (int v : kept_frac) parity ^= (v & 1);
        q_odd = (parity != 0);
    }

    if (cmp > 0 || (cmp == 0 && q_odd)) {
        add_one(int_d, kept_frac, base);
    }

    size_t first_nz = 0;
    while (first_nz + 1 < int_d.size() && int_d[first_nz] == 0) ++first_nz;

    bool is_zero = true;
    for (size_t i = first_nz; i < int_d.size(); ++i) if (int_d[i] != 0) is_zero = false;
    for (int v : kept_frac) if (v != 0) is_zero = false;

    std::string res;
    if (negative && !is_zero) res.push_back('-');
    for (size_t i = first_nz; i < int_d.size(); ++i) res.push_back(DIGITS[int_d[i]]);
    if (d > 0) {
        res.push_back('.');
        for (int v : kept_frac) res.push_back(DIGITS[v]);
    }
    return res;
}

int main() {
    std::ios::sync_with_stdio(false);
    std::cin.tie(nullptr);
    int T;
    if (!(std::cin >> T)) return 0;
    for (int i = 0; i < T; ++i) {
        int base, d;
        std::string lit;
        std::cin >> base >> d >> lit;
        std::cout << round_streaming(lit, base, d) << '\n';
    }
    return 0;
}
