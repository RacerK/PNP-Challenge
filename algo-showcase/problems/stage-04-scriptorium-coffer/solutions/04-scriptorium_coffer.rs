// Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer, Rust.
// Optimal Level 3: O(L) full-period folding modulo L = lcm(M_1, ..., M_d, 2) +
// O(S^2 log n) finite abelian group cyclic convolution exponentiation (n, l, r <= 10^18).
use std::io::{self, Read, Write};

const LIMB: u64 = 1_000_000_000;

#[derive(Clone, Default)]
struct Big {
    a: Vec<u32>,
}

impl Big {
    fn from_u128(mut v: u128) -> Self {
        let mut a = Vec::new();
        while v > 0 {
            a.push((v % LIMB as u128) as u32);
            v /= LIMB as u128;
        }
        Self { a }
    }
    fn is_zero(&self) -> bool { self.a.is_empty() }
    fn add_inplace(&mut self, o: &Big) {
        let mut carry = 0u64;
        let len = self.a.len().max(o.a.len());
        for i in 0..len {
            if i == self.a.len() { self.a.push(0); }
            let cur = self.a[i] as u64 + carry + if i < o.a.len() { o.a[i] as u64 } else { 0 };
            self.a[i] = (cur % LIMB) as u32;
            carry = cur / LIMB;
        }
        if carry > 0 { self.a.push(carry as u32); }
    }
    fn mul(&self, o: &Big) -> Big {
        if self.is_zero() || o.is_zero() { return Big::default(); }
        let mut tmp = vec![0u128; self.a.len() + o.a.len() + 1];
        for i in 0..self.a.len() {
            for j in 0..o.a.len() {
                tmp[i + j] += self.a[i] as u128 * o.a[j] as u128;
            }
        }
        let mut r = Big::default();
        let mut carry = 0u128;
        for x in tmp {
            let cur = x + carry;
            r.a.push((cur % LIMB as u128) as u32);
            carry = cur / LIMB as u128;
        }
        while let Some(&0) = r.a.last() { r.a.pop(); }
        r
    }
    fn to_string(&self) -> String {
        if self.a.is_empty() { return "0".into(); }
        let mut s = self.a.last().unwrap().to_string();
        for x in self.a.iter().rev().skip(1) {
            s.push_str(&format!("{:09}", x));
        }
        s
    }
}

#[derive(Clone, Default)]
struct Num {
    r: u64,
    b: Big,
}

struct Ctx {
    m: u64,
}

impl Ctx {
    fn from_u128(&self, v: u128) -> Num {
        if self.m != 0 {
            Num { r: (v % self.m as u128) as u64, b: Big::default() }
        } else {
            Num { r: 0, b: Big::from_u128(v) }
        }
    }
    fn is_zero(&self, x: &Num) -> bool {
        if self.m != 0 { x.r == 0 } else { x.b.is_zero() }
    }
    fn add_inplace(&self, x: &mut Num, y: &Num) {
        if self.m != 0 {
            x.r += y.r;
            if x.r >= self.m { x.r -= self.m; }
        } else {
            x.b.add_inplace(&y.b);
        }
    }
    fn mul(&self, x: &Num, y: &Num) -> Num {
        if self.m != 0 {
            Num { r: ((x.r as u128 * y.r as u128) % self.m as u128) as u64, b: Big::default() }
        } else {
            Num { r: 0, b: x.b.mul(&y.b) }
        }
    }
    fn to_string(&self, x: &Num) -> String {
        if self.m != 0 { (x.r % self.m).to_string() } else { x.b.to_string() }
    }
}

fn gcd(mut a: u64, mut b: u64) -> u64 {
    while b != 0 { let t = a % b; a = b; b = t; }
    a
}
fn lcm(a: u64, b: u64) -> u64 { a / gcd(a, b) * b }

fn feat_mod(f: usize, v: u64, m: usize) -> usize {
    if m == 1 { return 0; }
    let mu = m as u64;
    match f {
        1 => (v % mu) as usize,
        2 => { let vm = v % mu; ((vm * vm) % mu) as usize }
        3 => { let vm = v % mu; (((vm * vm % mu) * vm) % mu) as usize }
        4 => if v % 2 == 0 { 1 } else { 0 },
        _ => panic!("unknown feature"),
    }
}

fn compute_strides(mods: &[usize]) -> Vec<usize> {
    let d = mods.len();
    let mut st = vec![1usize; d];
    for j in (0..d - 1).rev() {
        st[j] = st[j + 1] * mods[j + 1];
    }
    st
}

fn folded_distribution(l: i64, r: i64, mods: &[usize], feats: &[usize], st: &[usize], ctx: &Ctx) -> Vec<Num> {
    let s = st[0] * mods[0];
    let mut dist = vec![ctx.from_u128(0); s];
    if r < l { return dist; }
    let mut period = 2u64;
    for &m in mods { period = lcm(period, m as u64); }
    let len = (r as i128 - l as i128 + 1) as u128;
    let full = len / period as u128;
    let rem = (len % period as u128) as u64;
    let mut l_mod = (l as i128) % (period as i128);
    if l_mod < 0 { l_mod += period as i128; }
    let base_v = l_mod as u64;

    for t in 0..period {
        let mult = full + if t < rem { 1 } else { 0 };
        if mult == 0 { continue; }
        let v = (base_v + t) % period;
        let mut idx = 0usize;
        for j in 0..mods.len() {
            idx += feat_mod(feats[j], v, mods[j]) * st[j];
        }
        let add_val = ctx.from_u128(mult);
        ctx.add_inplace(&mut dist[idx], &add_val);
    }
    dist
}

fn build_add_table(mods: &[usize], st: &[usize], s: usize) -> Vec<Vec<usize>> {
    let d = mods.len();
    let mut coords = vec![vec![0usize; d]; s];
    for x in 0..s {
        for j in 0..d {
            coords[x][j] = (x / st[j]) % mods[j];
        }
    }
    let mut tbl = vec![vec![0usize; s]; s];
    for a in 0..s {
        for b in 0..s {
            let mut idx = 0;
            for j in 0..d {
                idx += ((coords[a][j] + coords[b][j]) % mods[j]) * st[j];
            }
            tbl[a][b] = idx;
        }
    }
    tbl
}

fn convolve(u: &[Num], v: &[Num], add_tbl: &[Vec<usize>], ctx: &Ctx) -> Vec<Num> {
    let s = u.len();
    let mut w = vec![ctx.from_u128(0); s];
    for a in 0..s {
        if ctx.is_zero(&u[a]) { continue; }
        for b in 0..s {
            if ctx.is_zero(&v[b]) { continue; }
            let prod = ctx.mul(&u[a], &v[b]);
            ctx.add_inplace(&mut w[add_tbl[a][b]], &prod);
        }
    }
    w
}

fn main() {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input).unwrap();
    let mut it = input.split_whitespace();
    let stdout = io::stdout();
    let mut out = io::BufWriter::new(stdout.lock());

    while let Some(lvl_s) = it.next() {
        let level: usize = lvl_s.parse().unwrap();
        let n: u64 = it.next().unwrap().parse().unwrap();
        let l: i64 = it.next().unwrap().parse().unwrap();
        let r: i64 = it.next().unwrap().parse().unwrap();
        let outmod: u64 = it.next().unwrap().parse().unwrap();
        let ctx = Ctx { m: outmod };

        let (mods, feats, targets) = if level == 1 {
            (vec![3usize], vec![1usize], vec![0usize])
        } else {
            let d: usize = it.next().unwrap().parse().unwrap();
            let mods: Vec<usize> = (0..d).map(|_| it.next().unwrap().parse().unwrap()).collect();
            let feats: Vec<usize> = (0..d).map(|_| it.next().unwrap().parse().unwrap()).collect();
            let targets: Vec<usize> = (0..d).map(|j| {
                let t: i64 = it.next().unwrap().parse().unwrap();
                let m = mods[j] as i64;
                (((t % m) + m) % m) as usize
            }).collect();
            (mods, feats, targets)
        };

        let st = compute_strides(&mods);
        let s = st[0] * mods[0];
        let dist = folded_distribution(l, r, &mods, &feats, &st, &ctx);
        let add_tbl = build_add_table(&mods, &st, s);

        let mut res = vec![ctx.from_u128(0); s];
        res[0] = ctx.from_u128(1);

        if level == 1 || level == 2 {
            for _ in 0..n {
                res = convolve(&res, &dist, &add_tbl, &ctx);
            }
        } else {
            let mut base = dist;
            let mut e = n;
            while e > 0 {
                if e & 1 == 1 {
                    res = convolve(&res, &base, &add_tbl, &ctx);
                }
                e >>= 1;
                if e > 0 {
                    base = convolve(&base, &base, &add_tbl, &ctx);
                }
            }
        }

        let mut tgt = 0usize;
        for j in 0..mods.len() { tgt += targets[j] * st[j]; }
        writeln!(out, "{}", ctx.to_string(&res[tgt])).unwrap();
    }
}
