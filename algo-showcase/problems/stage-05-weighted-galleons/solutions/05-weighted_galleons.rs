// Stage 5 - The Weighted Galleons of the Star-Etched Dish, Rust.
// Level 1: O(n^2) DP.
// Level 2: O(n log^2 n) Divide-and-Conquer NTT mod 998244353.
use std::io::{self, Read, Write};

const MOD: u64 = 998_244_353;
const G: u64 = 3;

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

fn ntt(a: &mut [u64], invert: bool) {
    let n = a.len();
    let mut j = 0usize;
    for i in 1..n {
        let mut bit = n >> 1;
        while j & bit != 0 {
            j ^= bit;
            bit >>= 1;
        }
        j ^= bit;
        if i < j { a.swap(i, j); }
    }
    let mut len = 2;
    while len <= n {
        let mut wlen = mod_pow(G, (MOD - 1) / (len as u64));
        if invert { wlen = mod_pow(wlen, MOD - 2); }
        let half = len >> 1;
        for i in (0..n).step_by(len) {
            let mut w = 1u64;
            for k in 0..half {
                let u = a[i + k];
                let v = a[i + k + half] * w % MOD;
                a[i + k] = if u + v >= MOD { u + v - MOD } else { u + v };
                a[i + k + half] = if u >= v { u - v } else { u + MOD - v };
                w = w * wlen % MOD;
            }
        }
        len <<= 1;
    }
    if invert {
        let inv_n = mod_pow(n as u64, MOD - 2);
        for x in a.iter_mut() { *x = *x * inv_n % MOD; }
    }
}

fn poly_mul(a: &[u64], b: &[u64]) -> Vec<u64> {
    let (na, nb) = (a.len(), b.len());
    let need = na + nb - 1;
    if na.min(nb) <= 32 {
        let mut res = vec![0u64; need];
        for (i, &ai) in a.iter().enumerate() {
            if ai == 0 { continue; }
            for (j, &bj) in b.iter().enumerate() {
                res[i + j] = (res[i + j] + ai * bj) % MOD;
            }
        }
        return res;
    }
    let mut sz = 1;
    while sz < need { sz <<= 1; }
    let mut fa = vec![0u64; sz];
    let mut fb = vec![0u64; sz];
    fa[..na].copy_from_slice(a);
    fb[..nb].copy_from_slice(b);
    ntt(&mut fa, false);
    ntt(&mut fb, false);
    for i in 0..sz { fa[i] = fa[i] * fb[i] % MOD; }
    ntt(&mut fa, true);
    fa.truncate(need);
    fa
}

fn solve_dp(probs: &[u64], l: usize, r: usize) -> u64 {
    let n = probs.len();
    let mut dp = vec![0u64; n + 1];
    dp[0] = 1;
    for (i, &p) in probs.iter().enumerate() {
        let q = (MOD + 1 - p) % MOD;
        for j in (1..=i + 1).rev() {
            dp[j] = (dp[j] * q + dp[j - 1] * p) % MOD;
        }
        dp[0] = dp[0] * q % MOD;
    }
    let hi = r.min(n);
    let mut ans = 0u64;
    if l <= hi {
        for k in l..=hi { ans = (ans + dp[k]) % MOD; }
    }
    ans
}

fn solve_dc_ntt(probs: &[u64], l: usize, r: usize) -> u64 {
    let n = probs.len();
    if n == 0 { return if l == 0 { 1 } else { 0 }; }
    let mut polys: Vec<Vec<u64>> = probs.iter().map(|&p| vec![(MOD + 1 - p) % MOD, p]).collect();
    while polys.len() > 1 {
        let mut nxt = Vec::with_capacity((polys.len() + 1) / 2);
        let mut i = 0;
        while i < polys.len() {
            if i + 1 < polys.len() {
                nxt.push(poly_mul(&polys[i], &polys[i + 1]));
            } else {
                nxt.push(polys[i].clone());
            }
            i += 2;
        }
        polys = nxt;
    }
    let f = &polys[0];
    let hi = r.min(n);
    let mut ans = 0u64;
    if l <= hi {
        for k in l..=hi { ans = (ans + f[k]) % MOD; }
    }
    ans
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let mut it = input.split_whitespace();
    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());

    while let Some(tag_s) = it.next() {
        let tag: usize = tag_s.parse().unwrap();
        let (n, l, r) = if tag == 1 {
            let n: usize = it.next().unwrap().parse().unwrap();
            (n, n / 2 + 1, n)
        } else {
            let n: usize = it.next().unwrap().parse().unwrap();
            let l: usize = it.next().unwrap().parse().unwrap();
            let r: usize = it.next().unwrap().parse().unwrap();
            (n, l, r)
        };
        let mut probs = Vec::with_capacity(n);
        for _ in 0..n {
            let u_raw: i64 = it.next().unwrap().parse().unwrap();
            let v_raw: i64 = it.next().unwrap().parse().unwrap();
            let u = ((u_raw % MOD as i64) + MOD as i64) as u64 % MOD;
            let v = ((v_raw % MOD as i64) + MOD as i64) as u64 % MOD;
            probs.push(u * mod_pow(v, MOD - 2) % MOD);
        }
        let ans = if tag == 1 { solve_dp(&probs, l, r) } else { solve_dc_ntt(&probs, l, r) };
        writeln!(out, "{}", ans).unwrap();
    }
}
