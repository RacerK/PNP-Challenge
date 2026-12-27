// Stage 2 - The Even-Handed Balance of Gringotts, Rust.
// Zero BigInt / Fraction; linear O(|S| + d) streaming midpoint comparison.
use std::io::{self, Read, Write};

const DIGITS: &[u8] = b"0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";

fn char_val(c: u8, base: usize) -> usize {
    let u = c.to_ascii_uppercase();
    let v = if u.is_ascii_digit() {
        (u - b'0') as usize
    } else if (b'A'..=b'Z').contains(&u) {
        (u - b'A' + 10) as usize
    } else {
        panic!("invalid digit");
    };
    assert!(v < base, "digit out of range for base");
    v
}

fn add_one(int_d: &mut Vec<usize>, frac_d: &mut [usize], base: usize) {
    let mut carry = 1usize;
    for v in frac_d.iter_mut().rev() {
        let s = *v + carry;
        if s >= base {
            *v = s - base;
            carry = 1;
        } else {
            *v = s;
            carry = 0;
            break;
        }
    }
    if carry > 0 {
        for v in int_d.iter_mut().rev() {
            let s = *v + carry;
            if s >= base {
                *v = s - base;
                carry = 1;
            } else {
                *v = s;
                carry = 0;
                break;
            }
        }
        if carry > 0 {
            int_d.insert(0, 1);
        }
    }
}

fn round_streaming(lit: &str, base: usize, d: usize) -> String {
    let mut s = lit.trim();
    let mut negative = false;
    if let Some(rest) = s.strip_prefix('-') {
        negative = true;
        s = rest;
    } else if let Some(rest) = s.strip_prefix('+') {
        s = rest;
    }
    let rep_str = if s.ends_with(')') {
        let open = s.find('(').expect("unbalanced parentheses");
        let r = &s[open + 1..s.len() - 1];
        s = &s[..open];
        r
    } else {
        ""
    };
    let (ip_str, fp_str) = match s.find('.') {
        Some(pos) => (&s[..pos], &s[pos + 1..]),
        None => (s, ""),
    };

    let mut int_d: Vec<usize> = ip_str.bytes().map(|c| char_val(c, base)).collect();
    if int_d.is_empty() { int_d.push(0); }
    let mut frac_d: Vec<usize> = fp_str.bytes().map(|c| char_val(c, base)).collect();
    let mut rep_d: Vec<usize> = rep_str.bytes().map(|c| char_val(c, base)).collect();

    if !rep_d.is_empty() && rep_d.iter().all(|&v| v == base - 1) {
        rep_d.clear();
        add_one(&mut int_d, &mut frac_d, base);
    }

    let flen = frac_d.len();
    let rlen = rep_d.len();
    let digit_at = |idx: usize| -> usize {
        if idx < flen { frac_d[idx] }
        else if rlen > 0 { rep_d[(idx - flen) % rlen] }
        else { 0 }
    };

    let mut cmp: i32 = 0;
    if base % 2 == 0 {
        let half = base / 2;
        let first = digit_at(d);
        if first < half { cmp = -1; }
        else if first > half { cmp = 1; }
        else {
            let mut nonzero = frac_d.get(d + 1..).map_or(false, |sl| sl.iter().any(|&v| v != 0));
            if !nonzero && rlen > 0 {
                nonzero = rep_d.iter().any(|&v| v != 0);
            }
            cmp = if nonzero { 1 } else { 0 };
        }
    } else {
        let half = (base - 1) / 2;
        if d < flen {
            for &v in &frac_d[d..] {
                if v != half {
                    cmp = if v < half { -1 } else { 1 };
                    break;
                }
            }
        }
        if cmp == 0 {
            if rlen == 0 {
                cmp = -1;
            } else {
                let start = d.max(flen);
                let off = (start - flen) % rlen;
                for t in 0..rlen {
                    let v = rep_d[(off + t) % rlen];
                    if v != half {
                        cmp = if v < half { -1 } else { 1 };
                        break;
                    }
                }
            }
        }
    }

    let mut kept_frac: Vec<usize> = (0..d).map(digit_at).collect();

    let q_odd = if base % 2 == 0 {
        let last = if d > 0 { kept_frac[d - 1] } else { *int_d.last().unwrap() };
        (last & 1) == 1
    } else {
        let mut parity = 0usize;
        for &v in &int_d { parity ^= v & 1; }
        for &v in &kept_frac { parity ^= v & 1; }
        parity == 1
    };

    if cmp > 0 || (cmp == 0 && q_odd) {
        add_one(&mut int_d, &mut kept_frac, base);
    }

    let mut first_nz = 0;
    while first_nz + 1 < int_d.len() && int_d[first_nz] == 0 {
        first_nz += 1;
    }
    let int_slice = &int_d[first_nz..];
    let is_zero = int_slice.iter().all(|&v| v == 0) && kept_frac.iter().all(|&v| v == 0);

    let mut res = String::with_capacity(int_slice.len() + d + 2);
    if negative && !is_zero { res.push('-'); }
    for &v in int_slice { res.push(DIGITS[v] as char); }
    if d > 0 {
        res.push('.');
        for &v in &kept_frac { res.push(DIGITS[v] as char); }
    }
    res
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let mut it = input.split_whitespace();
    let t: usize = match it.next() {
        Some(v) => v.parse().unwrap(),
        None => return,
    };
    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());
    for _ in 0..t {
        let base: usize = it.next().unwrap().parse().unwrap();
        let d: usize = it.next().unwrap().parse().unwrap();
        let lit = it.next().unwrap();
        writeln!(out, "{}", round_streaming(lit, base, d)).unwrap();
    }
}
