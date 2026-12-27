// Stage 3 - Weights of the Tidal Astrolabe Scroll, Rust.
// Binomial moment decomposition + lean Fenwick trees (BITs) in O((k + 1) n log n).
use std::io::{self, Read, Write};

#[inline]
fn norm_mod(x: i128, m: i128) -> i128 {
    if m == 0 { return x; }
    let r = x % m;
    if r < 0 { r + m } else { r }
}

struct Bit {
    n: usize,
    m: i128,
    tree: Vec<i128>,
}

impl Bit {
    fn new(n: usize, m: i128) -> Self {
        Self { n, m, tree: vec![0; n + 1] }
    }
    fn add(&mut self, mut i: usize, delta: i128) {
        let d = norm_mod(delta, self.m);
        if self.m != 0 {
            while i <= self.n {
                self.tree[i] += d;
                if self.tree[i] >= self.m { self.tree[i] -= self.m; }
                i += i & i.wrapping_neg();
            }
        } else {
            while i <= self.n {
                self.tree[i] += d;
                i += i & i.wrapping_neg();
            }
        }
    }
    fn prefix(&self, mut i: usize) -> i128 {
        let mut s = 0i128;
        while i > 0 {
            s += self.tree[i];
            i -= i & i.wrapping_neg();
        }
        norm_mod(s, self.m)
    }
}

fn moment_rank_sums(a: &[i64], k: usize, outmod: i128) -> Vec<i128> {
    let n = a.len();
    let mut p_tab = vec![vec![0i128; n + 1]; k + 1];
    let mut q_tab = vec![vec![0i128; n + 2]; k + 1];

    for u in 1..=n {
        let mut pw = 1i128;
        for r in 0..=k {
            p_tab[r][u] = norm_mod(p_tab[r][u - 1] + pw, outmod);
            pw = norm_mod(pw * (u as i128), outmod);
        }
    }
    for v in (1..=n).rev() {
        let base = (v + 1) as i128;
        let mut pw = 1i128;
        for m in 0..=k {
            q_tab[m][v] = norm_mod(q_tab[m][v + 1] + pw, outmod);
            pw = norm_mod(pw * base, outmod);
        }
    }

    let mut comb = vec![vec![0i128; k + 1]; k + 1];
    for i in 0..=k {
        comb[i][0] = 1;
        comb[i][i] = 1;
        for j in 1..i {
            comb[i][j] = norm_mod(comb[i - 1][j - 1] + comb[i - 1][j], outmod);
        }
    }
    let mut coeff = vec![0i128; k + 1];
    for m in 0..=k {
        let mut c = comb[k][m];
        if (k - m) & 1 == 1 { c = -c; }
        coeff[m] = norm_mod(c, outmod);
    }

    let mut bit_p: Vec<Bit> = (0..=k).map(|_| Bit::new(n, outmod)).collect();
    let mut bit_q: Vec<Bit> = (0..=k).map(|_| Bit::new(n, outmod)).collect();
    let mut total_q = vec![0i128; k + 1];

    let mut order: Vec<usize> = (1..=n).collect();
    order.sort_by_key(|&i| a[i - 1]);

    let mut ans = vec![0i128; n + 1];
    let mut idx = 0;
    while idx < n {
        let mut j = idx;
        let val = a[order[idx] - 1];
        while j < n && a[order[j] - 1] == val { j += 1; }
        for &p in &order[idx..j] {
            for r in 0..=k {
                bit_p[r].add(p, p_tab[r][p]);
                bit_q[r].add(p, q_tab[r][p]);
                total_q[r] = norm_mod(total_q[r] + q_tab[r][p], outmod);
            }
        }
        for &p in &order[idx..j] {
            let mut s = 0i128;
            for m in 0..=k {
                let r = k - m;
                let lp = bit_p[r].prefix(p);
                let rq = norm_mod(total_q[m] - bit_q[m].prefix(p), outmod);
                let term = norm_mod(
                    norm_mod(q_tab[m][p] * lp, outmod) + norm_mod(p_tab[r][p] * rq, outmod),
                    outmod,
                );
                s = norm_mod(s + norm_mod(coeff[m] * term, outmod), outmod);
            }
            ans[p] = norm_mod(s, outmod);
        }
        idx = j;
    }
    ans[1..].to_vec()
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let data: Vec<i64> = input.split_whitespace().map(|s| s.parse().unwrap()).collect();
    if data.is_empty() { return; }

    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());

    if data[0] >= 1 && (1 + data[0] as usize) == data.len() {
        let n = data[0] as usize;
        for v in moment_rank_sums(&data[1..1 + n], 0, 0) {
            writeln!(out, "{}", v).unwrap();
        }
        return;
    }

    let mut pos = 0;
    while pos < data.len() {
        let tag = data[pos];
        let (n, k, outmod) = match tag {
            1 => {
                let n = data[pos + 1] as usize;
                pos += 2;
                (n, 0usize, 0i128)
            }
            2 => {
                let n = data[pos + 1] as usize;
                let om = data[pos + 2] as i128;
                pos += 3;
                (n, 1usize, om)
            }
            3 => {
                let n = data[pos + 1] as usize;
                let k = data[pos + 2] as usize;
                let om = data[pos + 3] as i128;
                pos += 4;
                (n, k, om)
            }
            _ => panic!("Unknown tag: {}", tag),
        };
        for v in moment_rank_sums(&data[pos..pos + n], k, outmod) {
            writeln!(out, "{}", v).unwrap();
        }
        pos += n;
    }
}
