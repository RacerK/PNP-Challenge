// Stage 6 - The Unfolded Creases of the Hidden Parchment, Rust.
// Level 1: O(1) trailing-zero lookup for the k-th crease ('M' or 'V').
// Level 2: O(|P| + log m) odd/even alternating halving recursion mod 10^9 + 7 (m <= 10^18).
use std::io::{self, Read, Write};

const MOD: u64 = 1_000_000_007;

#[inline]
fn fold_char(c: u8) -> u8 { if c == b'L' { b'V' } else { b'M' } }
#[inline]
fn opp_char(c: u8) -> u8 { if c == b'V' { b'M' } else { b'V' } }

fn mod_pow2(mut e: u64) -> u64 {
    let (mut r, mut a) = (1u64, 2u64);
    while e > 0 {
        if e & 1 == 1 { r = r * a % MOD; }
        a = a * a % MOD;
        e >>= 1;
    }
    r
}

fn level1_crease(seq: &[u8], k: u64) -> char {
    let m = seq.len();
    let a = k.trailing_zeros() as usize;
    let b = k >> (a + 1);
    let base = fold_char(seq[m - 1 - a]);
    let ch = if b & 1 == 1 { opp_char(base) } else { base };
    ch as char
}

fn level2_count(period: &[u8], m: u64, p: &[u8], parity: i32) -> u64 {
    if m == 0 { return 0; }
    let t = period.len() as u64;
    let s1 = fold_char(period[0]);
    if p.len() == 1 {
        let x = p[0];
        if m == 1 {
            if parity == 0 { return 0; }
            return if x == s1 { 1 } else { 0 };
        }
        if parity == -1 {
            let p2 = mod_pow2(m - 1);
            return if x == s1 { p2 } else { (p2 + MOD - 1) % MOD };
        }
        if parity == 1 {
            return mod_pow2(m - 2);
        }
        let p2 = mod_pow2(m - 2);
        return if x == s1 { p2 } else { (p2 + MOD - 1) % MOD };
    }
    if m == 1 { return 0; }

    let ch = fold_char(period[((m - 1) % t) as usize]);
    let mut ans = 0u64;

    if parity == -1 || parity == 1 {
        let p0 = p[0];
        let op0 = opp_char(p0);
        let mut ok = true;
        for (idx, i) in (0..p.len()).step_by(2).enumerate() {
            if p[i] != if idx & 1 == 1 { op0 } else { p0 } {
                ok = false;
                break;
            }
        }
        if ok {
            let req_j_par = if p0 == ch { 0 } else { 1 };
            let p_even: Vec<u8> = p.iter().skip(1).step_by(2).copied().collect();
            ans = (ans + level2_count(period, m - 1, &p_even, 1 - req_j_par)) % MOD;
        }
    }

    if parity == -1 || parity == 0 {
        let p1 = p[1];
        let op1 = opp_char(p1);
        let mut ok = true;
        for (idx, i) in (1..p.len()).step_by(2).enumerate() {
            if p[i] != if idx & 1 == 1 { op1 } else { p1 } {
                ok = false;
                break;
            }
        }
        if ok {
            let req_j_par = if p1 == ch { 0 } else { 1 };
            let p_odd: Vec<u8> = p.iter().step_by(2).copied().collect();
            ans = (ans + level2_count(period, m - 1, &p_odd, req_j_par)) % MOD;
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

    while let Some(tag_s) = it.next() {
        let tag: usize = tag_s.parse().unwrap();
        if tag == 1 {
            let seq = it.next().unwrap().to_ascii_uppercase();
            let k: u64 = it.next().unwrap().parse().unwrap();
            writeln!(out, "{}", level1_crease(seq.as_bytes(), k)).unwrap();
        } else if tag == 2 {
            let period = it.next().unwrap().to_ascii_uppercase();
            let m: u64 = it.next().unwrap().parse().unwrap();
            let p = it.next().unwrap().to_ascii_uppercase();
            writeln!(out, "{}", level2_count(period.as_bytes(), m, p.as_bytes(), -1)).unwrap();
        }
    }
}
