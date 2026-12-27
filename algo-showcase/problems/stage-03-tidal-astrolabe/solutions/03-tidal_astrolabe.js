#!/usr/bin/env node
'use strict';
// Stage 3 - Weights of the Tidal Astrolabe Scroll, Node.js.
// Binomial moment decomposition + lean Fenwick trees (BITs) in O((k + 1) n log n).
const fs = require('fs');

function normMod(x, mod) {
  if (mod === 0n) return x;
  const r = x % mod;
  return r < 0n ? r + mod : r;
}

class BIT {
  constructor(n, mod) {
    this.n = n;
    this.mod = mod;
    this.tree = new Array(n + 1).fill(0n);
  }
  add(i, delta) {
    const { n, tree, mod } = this;
    const d = normMod(delta, mod);
    if (mod !== 0n) {
      for (; i <= n; i += i & -i) {
        let v = tree[i] + d;
        if (v >= mod) v -= mod;
        tree[i] = v;
      }
    } else {
      for (; i <= n; i += i & -i) tree[i] += d;
    }
  }
  prefix(i) {
    const { tree, mod } = this;
    let s = 0n;
    for (; i > 0; i -= i & -i) s += tree[i];
    return normMod(s, mod);
  }
}

function momentRankSums(a, k, outmod) {
  const n = a.length;
  const P = Array.from({ length: k + 1 }, () => new Array(n + 1).fill(0n));
  const Q = Array.from({ length: k + 1 }, () => new Array(n + 2).fill(0n));

  for (let u = 1; u <= n; u++) {
    const bu = BigInt(u);
    let pw = 1n;
    for (let r = 0; r <= k; r++) {
      P[r][u] = normMod(P[r][u - 1] + pw, outmod);
      pw = normMod(pw * bu, outmod);
    }
  }
  for (let v = n; v >= 1; v--) {
    const bv = BigInt(v + 1);
    let pw = 1n;
    for (let m = 0; m <= k; m++) {
      Q[m][v] = normMod(Q[m][v + 1] + pw, outmod);
      pw = normMod(pw * bv, outmod);
    }
  }

  const C = Array.from({ length: k + 1 }, () => new Array(k + 1).fill(0n));
  for (let i = 0; i <= k; i++) {
    C[i][0] = C[i][i] = 1n;
    for (let j = 1; j < i; j++) C[i][j] = normMod(C[i - 1][j - 1] + C[i - 1][j], outmod);
  }
  const coeff = new Array(k + 1);
  for (let m = 0; m <= k; m++) {
    let c = C[k][m];
    if ((k - m) & 1) c = -c;
    coeff[m] = normMod(c, outmod);
  }

  const bitP = Array.from({ length: k + 1 }, () => new BIT(n, outmod));
  const bitQ = Array.from({ length: k + 1 }, () => new BIT(n, outmod));
  const totalQ = new Array(k + 1).fill(0n);

  const order = Array.from({ length: n }, (_, i) => i + 1);
  order.sort((i, j) => (a[i - 1] < a[j - 1] ? -1 : a[i - 1] > a[j - 1] ? 1 : 0));

  const ans = new Array(n + 1).fill(0n);
  for (let idx = 0; idx < n; ) {
    let j = idx;
    const val = a[order[idx] - 1];
    while (j < n && a[order[j] - 1] === val) j++;
    for (let t = idx; t < j; t++) {
      const p = order[t];
      for (let r = 0; r <= k; r++) {
        bitP[r].add(p, P[r][p]);
        bitQ[r].add(p, Q[r][p]);
        totalQ[r] = normMod(totalQ[r] + Q[r][p], outmod);
      }
    }
    for (let t = idx; t < j; t++) {
      const p = order[t];
      let s = 0n;
      for (let m = 0; m <= k; m++) {
        const r = k - m;
        const lp = bitP[r].prefix(p);
        const rq = normMod(totalQ[m] - bitQ[m].prefix(p), outmod);
        const term = normMod(Q[m][p] * lp + P[r][p] * rq, outmod);
        s = normMod(s + coeff[m] * term, outmod);
      }
      ans[p] = normMod(s, outmod);
    }
    idx = j;
  }
  return ans.slice(1);
}

const raw = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
if (raw.length === 0) process.exit(0);
const data = raw.map(Number);
const out = [];

if (data[0] >= 1 && 1 + data[0] === data.length) {
  const n = data[0];
  for (const v of momentRankSums(data.slice(1, 1 + n), 0, 0n)) out.push(v.toString());
} else {
  let pos = 0;
  while (pos < data.length) {
    const tag = data[pos];
    let n = 0, k = 0, outmod = 0n;
    if (tag === 1) {
      n = data[pos + 1];
      pos += 2;
    } else if (tag === 2) {
      n = data[pos + 1];
      outmod = BigInt(raw[pos + 2]);
      k = 1;
      pos += 3;
    } else if (tag === 3) {
      n = data[pos + 1];
      k = data[pos + 2];
      outmod = BigInt(raw[pos + 3]);
      pos += 4;
    } else {
      throw new Error('Unknown tag: ' + tag);
    }
    for (const v of momentRankSums(data.slice(pos, pos + n), k, outmod)) out.push(v.toString());
    pos += n;
  }
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
