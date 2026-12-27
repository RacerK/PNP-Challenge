#!/usr/bin/env node
'use strict';
// Stage 5 - The Weighted Galleons of the Star-Etched Dish, Node.js.
// Level 1: O(n^2) DP.
// Level 2: O(n log^2 n) Divide-and-Conquer NTT mod 998244353.
const fs = require('fs');

const MOD = 998244353n;
const MOD_NUM = 998244353;
const G = 3n;

function modPow(a, e) {
  let r = 1n;
  a %= MOD;
  while (e > 0n) {
    if (e & 1n) r = (r * a) % MOD;
    a = (a * a) % MOD;
    e >>= 1n;
  }
  return r;
}

function ntt(a, invert) {
  const n = a.length;
  for (let i = 1, j = 0; i < n; i++) {
    let bit = n >> 1;
    for (; j & bit; bit >>= 1) j ^= bit;
    j ^= bit;
    if (i < j) { const t = a[i]; a[i] = a[j]; a[j] = t; }
  }
  for (let len = 2; len <= n; len <<= 1) {
    let wlen = modPow(G, (MOD - 1n) / BigInt(len));
    if (invert) wlen = modPow(wlen, MOD - 2n);
    const half = len >> 1;
    for (let i = 0; i < n; i += len) {
      let w = 1n;
      for (let k = 0; k < half; k++) {
        const u = a[i + k];
        const v = Number((BigInt(a[i + k + half]) * w) % MOD);
        let s = u + v;
        if (s >= MOD_NUM) s -= MOD_NUM;
        a[i + k] = s;
        let d = u - v;
        if (d < 0) d += MOD_NUM;
        a[i + k + half] = d;
        w = (w * wlen) % MOD;
      }
    }
  }
  if (invert) {
    const invN = modPow(BigInt(n), MOD - 2n);
    for (let i = 0; i < n; i++) a[i] = Number((BigInt(a[i]) * invN) % MOD);
  }
}

function polyMul(a, b) {
  const na = a.length, nb = b.length;
  const need = na + nb - 1;
  if (Math.min(na, nb) <= 32) {
    const res = new Int32Array(need);
    for (let i = 0; i < na; i++) {
      const ai = BigInt(a[i]);
      if (ai === 0n) continue;
      for (let j = 0; j < nb; j++) {
        res[i + j] = Number((BigInt(res[i + j]) + ai * BigInt(b[j])) % MOD);
      }
    }
    return res;
  }
  let sz = 1;
  while (sz < need) sz <<= 1;
  const fa = new Int32Array(sz);
  const fb = new Int32Array(sz);
  fa.set(a);
  fb.set(b);
  ntt(fa, false);
  ntt(fb, false);
  for (let i = 0; i < sz; i++) fa[i] = Number((BigInt(fa[i]) * BigInt(fb[i])) % MOD);
  ntt(fa, true);
  return fa.subarray(0, need);
}

function solveDP(probs, L, R) {
  const n = probs.length;
  const dp = new Int32Array(n + 1);
  dp[0] = 1;
  for (let i = 0; i < n; i++) {
    const p = BigInt(probs[i]);
    const q = (MOD + 1n - p) % MOD;
    for (let j = i + 1; j >= 1; j--) {
      dp[j] = Number((BigInt(dp[j]) * q + BigInt(dp[j - 1]) * p) % MOD);
    }
    dp[0] = Number((BigInt(dp[0]) * q) % MOD);
  }
  let ans = 0;
  for (let k = Math.max(0, L); k <= Math.min(n, R); k++) {
    ans += dp[k];
    if (ans >= MOD_NUM) ans -= MOD_NUM;
  }
  return ans;
}

function solveDCNTT(probs, L, R) {
  const n = probs.length;
  if (n === 0) return (L <= 0 && 0 <= R) ? 1 : 0;
  let polys = probs.map(p => Int32Array.from([(MOD_NUM + 1 - p) % MOD_NUM, p]));
  while (polys.length > 1) {
    const nxt = [];
    for (let i = 0; i < polys.length; i += 2) {
      if (i + 1 < polys.length) nxt.push(polyMul(polys[i], polys[i + 1]));
      else nxt.push(polys[i]);
    }
    polys = nxt;
  }
  const F = polys[0];
  let ans = 0;
  for (let k = Math.max(0, L); k <= Math.min(n, R); k++) {
    ans += F[k];
    if (ans >= MOD_NUM) ans -= MOD_NUM;
  }
  return ans;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
const out = [];
let pos = 0;
while (pos < tokens.length) {
  const tag = Number(tokens[pos++]);
  let n, L, R;
  if (tag === 1) {
    n = Number(tokens[pos++]);
    L = (n >> 1) + 1;
    R = n;
  } else {
    n = Number(tokens[pos++]);
    L = Number(tokens[pos++]);
    R = Number(tokens[pos++]);
  }
  const probs = new Array(n);
  for (let i = 0; i < n; i++) {
    const u = ((BigInt(tokens[pos++]) % MOD) + MOD) % MOD;
    const v = ((BigInt(tokens[pos++]) % MOD) + MOD) % MOD;
    probs[i] = Number((u * modPow(v, MOD - 2n)) % MOD);
  }
  out.push(String(tag === 1 ? solveDP(probs, L, R) : solveDCNTT(probs, L, R)));
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
