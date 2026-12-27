// Stage 1 - Seals of the Silent Cloister (Interval Binary Tree), Rust.
// Level 1: O(n) in-order bucket sort.
// Level 2: strict O(log n) time, O(1) space (zero hash maps / memoization).
use std::io::{self, Read, Write};

fn fill_in(n: usize) -> Vec<usize> {
    let mut bucket: Vec<Vec<usize>> = vec![Vec::new(); n + 1];
    let mut stack: Vec<(usize, usize, bool)> = vec![(1, n, false)];
    while let Some((l, r, seen)) = stack.pop() {
        if l > r { continue; }
        let m = l + (r - l) / 2;
        if !seen {
            stack.push((l, r, true));
            if m > 0 { stack.push((l, m - 1, false)); }
        } else {
            bucket[r - l + 1].push(m);
            stack.push((m + 1, r, false));
        }
    }
    let mut res = vec![0usize; n + 1];
    let mut label = 1usize;
    for len in (1..=n).rev() {
        for &m in &bucket[len] {
            res[m] = label;
            label += 1;
        }
    }
    res[1..].to_vec()
}

fn count_eq(s: u64, k: u64) -> u64 {
    if k == 0 || k > s { return 0; }
    let q = s / k;
    let d0 = (63 - q.leading_zeros()) as i32;
    let mut ans = 0u64;
    for d in (d0 - 1).max(0)..=(d0 + 1) {
        if d >= 63 { break; }
        let p = 1u64 << (d as u32);
        if p > s + 1 { break; }
        let hi = (s + 1) / p;
        let rem = (s + 1) % p;
        let lo = hi - 1;
        if rem == 0 {
            if lo == k { ans += p; }
        } else {
            if hi == k { ans += rem; }
            if lo == k { ans += p - rem; }
        }
    }
    ans
}

fn count_gt(s: u64, k: u64) -> u64 {
    let (mut lo, mut c0, mut c1, mut total) = (s, 1u64, 0u64, 0u64);
    while lo >= 1 || c1 > 0 {
        if lo + 1 <= k { break; }
        if lo + 1 > k { total += c1; }
        if lo > k { total += c0; }
        if lo == 0 { break; }
        if lo % 2 == 0 {
            lo = lo / 2 - 1;
            c1 = c0 + 2 * c1;
        } else {
            lo /= 2;
            c0 = 2 * c0 + c1;
        }
    }
    total
}

fn val_query(n: u64, p: u64) -> u64 {
    let (mut l, mut r, mut k) = (1u64, n, 0u64);
    while l <= r {
        let m = l + (r - l) / 2;
        if p == m { k = r - l + 1; break; }
        if p < m { r = m - 1; } else { l = m + 1; }
    }
    let mut ans = count_gt(n, k);
    l = 1; r = n;
    while l <= r {
        let m = l + (r - l) / 2;
        let left_len = m - l;
        if p == m {
            ans += count_eq(left_len, k) + 1;
            break;
        } else if p < m {
            r = m - 1;
        } else {
            ans += count_eq(left_len, k);
            l = m + 1;
        }
    }
    ans
}

fn pos_query(n: u64, t: u64) -> u64 {
    let (mut lo, mut c0, mut c1, mut rem, mut k) = (n, 1u64, 0u64, t, 1u64);
    while lo >= 1 || c1 > 0 {
        if c1 > 0 {
            if rem <= c1 { k = lo + 1; break; }
            rem -= c1;
        }
        if lo >= 2 {
            if c0 > 0 {
                if rem <= c0 { k = lo; break; }
                rem -= c0;
            }
        } else {
            k = 1;
            break;
        }
        if lo % 2 == 0 {
            lo = lo / 2 - 1;
            c1 = c0 + 2 * c1;
        } else {
            lo /= 2;
            c0 = 2 * c0 + c1;
        }
    }
    let (mut l, mut r) = (1u64, n);
    while l <= r {
        let m = l + (r - l) / 2;
        let left_cnt = count_eq(m - l, k);
        if rem <= left_cnt {
            r = m - 1;
        } else {
            rem -= left_cnt;
            if r - l + 1 == k && rem == 1 { return m; }
            l = m + 1;
        }
    }
    0
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let tokens: Vec<&str> = input.split_whitespace().collect();
    if tokens.is_empty() { return; }

    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());
    if tokens.len() == 1 && tokens[0].chars().all(|c| c.is_ascii_digit()) {
        let n: usize = tokens[0].parse().unwrap();
        let res = fill_in(n);
        for (i, v) in res.iter().enumerate() {
            if i > 0 { write!(out, " ").unwrap(); }
            write!(out, "{}", v).unwrap();
        }
        writeln!(out).unwrap();
        return;
    }

    let mut i = 0;
    while i < tokens.len() {
        if tokens[i] == "2" { i += 1; }
        let cmd = tokens[i].to_ascii_uppercase();
        let n: u64 = tokens[i + 1].parse().unwrap();
        let x: u64 = tokens[i + 2].parse().unwrap();
        i += 3;
        let ans = match cmd.as_str() {
            "VAL" => val_query(n, x),
            "POS" => pos_query(n, x),
            _ => panic!("Unknown command: {}", cmd),
        };
        writeln!(out, "{}", ans).unwrap();
    }
}
