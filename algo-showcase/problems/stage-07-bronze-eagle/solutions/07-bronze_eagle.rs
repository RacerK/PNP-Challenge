// Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns, Rust.
// Level 1  (1 ): LGV determinant mod 998244353, O(H + W + k^3).
// Level 2A (2A): Lucas ((dx & H) == 0) + u64 bitset F_2 elimination, O(k^3 / 64), H,W <= 10^18.
// Level 2B (2B): Ryser inclusion-exclusion + Gray code permanent mod 998244353, O(k * 2^k).
use std::io::{self, Read, Write};

const MOD: u64 = 998_244_353;

fn mod_pow(mut a: u64, mut e: u64) -> u64 {
    let mut r = 1u64;
    a %= MOD;
    while e > 0 {
        if e & 1 == 1 { r = r * a % MOD; }
        a = a * a % MOD;
        e >>= 1;
    }
    r
}

fn build_matrix_mod(h: usize, a: &[i64], b: &[i64]) -> Vec<Vec<u64>> {
    let k = a.len();
    let mut max_dx = 0i64;
    for &x in a { for &y in b { if y - x > max_dx { max_dx = y - x; } } }
    let max_n = h + max_dx as usize;
    let mut fact = vec![1u64; max_n + 1];
    for i in 1..=max_n { fact[i] = fact[i - 1] * (i as u64) % MOD; }
    let mut inv_fact = vec![1u64; max_n + 1];
    inv_fact[max_n] = mod_pow(fact[max_n], MOD - 2);
    for i in (1..=max_n).rev() { inv_fact[i - 1] = inv_fact[i] * (i as u64) % MOD; }

    let inv_h = inv_fact[h];
    let mut m = vec![vec![0u64; k]; k];
    for i in 0..k {
        for j in 0..k {
            if b[j] >= a[i] {
                let dx = (b[j] - a[i]) as usize;
                m[i][j] = fact[dx + h] * inv_h % MOD * inv_fact[dx] % MOD;
            }
        }
    }
    m
}

fn det_mod(mut m: Vec<Vec<u64>>) -> u64 {
    let k = m.len();
    let mut det = 1u64;
    for col in 0..k {
        let mut piv = None;
        for r in col..k {
            if m[r][col] != 0 { piv = Some(r); break; }
        }
        let piv = match piv { Some(p) => p, None => return 0 };
        if piv != col {
            m.swap(col, piv);
            det = (MOD - det) % MOD;
        }
        let pv = m[col][col];
        det = det * pv % MOD;
        let inv_pv = mod_pow(pv, MOD - 2);
        for r in (col + 1)..k {
            if m[r][col] != 0 {
                let factor = m[r][col] * inv_pv % MOD;
                for c in col..k {
                    let sub = factor * m[col][c] % MOD;
                    m[r][c] = if m[r][c] >= sub { m[r][c] - sub } else { m[r][c] + MOD - sub };
                }
            }
        }
    }
    det
}

fn det_f2_lucas(h: u64, a: &[i64], b: &[i64]) -> u64 {
    let k = a.len();
    let words = (k + 63) / 64;
    let mut rows = vec![vec![0u64; words]; k];
    for i in 0..k {
        for j in 0..k {
            if b[j] >= a[i] {
                let dx = (b[j] - a[i]) as u64;
                if (dx & h) == 0 {
                    rows[i][j >> 6] |= 1u64 << (j & 63);
                }
            }
        }
    }
    for col in 0..k {
        let w = col >> 6;
        let bit = 1u64 << (col & 63);
        let mut piv = None;
        for r in col..k {
            if rows[r][w] & bit != 0 { piv = Some(r); break; }
        }
        let piv = match piv { Some(p) => p, None => return 0 };
        if piv != col { rows.swap(col, piv); }
        for r in (col + 1)..k {
            if rows[r][w] & bit != 0 {
                for t in w..words {
                    rows[r][t] ^= rows[col][t];
                }
            }
        }
    }
    1
}

fn perm_ryser_gray(m: &[Vec<u64>]) -> u64 {
    let k = m.len();
    if k == 0 { return 1; }
    let mut row_sum = vec![0u64; k];
    let mut ans = 0u64;
    let mut pop: usize = 0;
    let total: u32 = 1u32 << k;
    for mask in 1..total {
        let bit = mask.trailing_zeros() as usize;
        let gray = mask ^ (mask >> 1);
        if (gray >> bit) & 1 == 1 {
            pop += 1;
            for i in 0..k {
                row_sum[i] += m[i][bit];
                if row_sum[i] >= MOD { row_sum[i] -= MOD; }
            }
        } else {
            pop -= 1;
            for i in 0..k {
                let sub = m[i][bit];
                row_sum[i] = if row_sum[i] >= sub { row_sum[i] - sub } else { row_sum[i] + MOD - sub };
            }
        }
        let mut prod = 1u64;
        for i in 0..k { prod = prod * row_sum[i] % MOD; }
        if (k - pop) & 1 == 0 {
            ans += prod;
            if ans >= MOD { ans -= MOD; }
        } else {
            ans = if ans >= prod { ans - prod } else { ans + MOD - prod };
        }
    }
    ans
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let mut it = input.split_whitespace();
    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());

    while let Some(tag_raw) = it.next() {
        let tag = tag_raw.to_ascii_uppercase();
        let k: usize = it.next().unwrap().parse().unwrap();
        let h: u64 = it.next().unwrap().parse().unwrap();
        let a: Vec<i64> = (0..k).map(|_| it.next().unwrap().parse().unwrap()).collect();
        let b: Vec<i64> = (0..k).map(|_| it.next().unwrap().parse().unwrap()).collect();
        let ans = match tag.as_str() {
            "1" => det_mod(build_matrix_mod(h as usize, &a, &b)),
            "2A" => det_f2_lucas(h, &a, &b),
            "2B" => perm_ryser_gray(&build_matrix_mod(h as usize, &a, &b)),
            _ => panic!("Unknown tag: {}", tag),
        };
        writeln!(out, "{}", ans).unwrap();
    }
}
