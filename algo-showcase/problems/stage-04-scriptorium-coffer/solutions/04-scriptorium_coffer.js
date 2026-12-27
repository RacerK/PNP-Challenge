#!/usr/bin/env node
'use strict';
// Stage 4 - The Scriptorium's Threefold Wax-Seal Coffer, Node.js.
// Optimal Level 3: O(L) full-period folding modulo L = lcm(M_1, ..., M_d, 2) +
// O(S^2 log n) finite abelian group cyclic convolution exponentiation (n, l, r <= 10^18).
const fs = require('fs');

function gcd(a, b) {
  while (b !== 0n) { const t = a % b; a = b; b = t; }
  return a;
}
function lcm(a, b) { return (a / gcd(a, b)) * b; }

function featMod(f, v, m) {
  if (m === 1) return 0;
  const vm = v % m;
  if (f === 1) return vm;
  if (f === 2) return (vm * vm) % m;
  if (f === 3) return ((vm * vm % m) * vm) % m;
  if (f === 4) return (v & 1) === 0 ? 1 : 0;
  throw new Error('unknown feature');
}

function computeStrides(mods) {
  const d = mods.length;
  const st = new Array(d).fill(1);
  for (let j = d - 2; j >= 0; j--) st[j] = st[j + 1] * mods[j + 1];
  return st;
}

function buildAddTable(mods, st, S) {
  const d = mods.length;
  const coords = Array.from({ length: S }, (_, s) =>
    Array.from({ length: d }, (_, j) => Math.floor(s / st[j]) % mods[j])
  );
  const tbl = Array.from({ length: S }, () => new Int32Array(S));
  for (let a = 0; a < S; a++) {
    for (let b = 0; b < S; b++) {
      let idx = 0;
      for (let j = 0; j < d; j++) idx += ((coords[a][j] + coords[b][j]) % mods[j]) * st[j];
      tbl[a][b] = idx;
    }
  }
  return tbl;
}

function foldedDist(l, r, mods, feats, st, mod) {
  const S = st[0] * mods[0];
  const dist = new Array(S).fill(0n);
  if (r < l) return dist;
  let L = 2n;
  for (const m of mods) L = lcm(L, BigInt(m));
  const len = r - l + 1n;
  const full = len / L;
  const rem = Number(len % L);
  let baseV = l % L;
  if (baseV < 0n) baseV += L;
  const Lnum = Number(L);
  const bnum = Number(baseV);

  for (let t = 0; t < Lnum; t++) {
    const mult = full + (t < rem ? 1n : 0n);
    if (mult === 0n) continue;
    const v = (bnum + t) % Lnum;
    let idx = 0;
    for (let j = 0; j < mods.length; j++) idx += featMod(feats[j], v, mods[j]) * st[j];
    dist[idx] += mult;
  }
  if (mod > 0n) {
    for (let i = 0; i < S; i++) dist[i] %= mod;
  }
  return dist;
}

function convolve(u, v, addTbl, mod) {
  const S = u.length;
  const w = new Array(S).fill(0n);
  for (let a = 0; a < S; a++) {
    const ua = u[a];
    if (ua === 0n) continue;
    const row = addTbl[a];
    for (let b = 0; b < S; b++) {
      const vb = v[b];
      if (vb !== 0n) w[row[b]] += ua * vb;
    }
  }
  if (mod > 0n) {
    for (let i = 0; i < S; i++) w[i] %= mod;
  }
  return w;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
const out = [];
let pos = 0;
while (pos < tokens.length) {
  const level = Number(tokens[pos]);
  const n = BigInt(tokens[pos + 1]);
  const l = BigInt(tokens[pos + 2]);
  const r = BigInt(tokens[pos + 3]);
  const mod = BigInt(tokens[pos + 4]);
  pos += 5;

  let mods, feats, targets;
  if (level === 1) {
    mods = [3]; feats = [1]; targets = [0];
  } else {
    const d = Number(tokens[pos++]);
    mods = []; feats = []; targets = [];
    for (let i = 0; i < d; i++) mods.push(Number(tokens[pos++]));
    for (let i = 0; i < d; i++) feats.push(Number(tokens[pos++]));
    for (let i = 0; i < d; i++) {
      const t = BigInt(tokens[pos++]);
      const m = BigInt(mods[i]);
      targets.push(Number(((t % m) + m) % m));
    }
  }

  const st = computeStrides(mods);
  const S = st[0] * mods[0];
  const dist = foldedDist(l, r, mods, feats, st, mod);
  const addTbl = buildAddTable(mods, st, S);

  let res = new Array(S).fill(0n);
  res[0] = mod > 0n ? (1n % mod) : 1n;

  if (level === 1 || level === 2) {
    for (let step = 0n; step < n; step++) res = convolve(res, dist, addTbl, mod);
  } else {
    let base = dist;
    let e = n;
    while (e > 0n) {
      if ((e & 1n) === 1n) res = convolve(res, base, addTbl, mod);
      e >>= 1n;
      if (e > 0n) base = convolve(base, base, addTbl, mod);
    }
  }

  let tgt = 0;
  for (let j = 0; j < mods.length; j++) tgt += targets[j] * st[j];
  const ans = mod > 0n ? (res[tgt] % mod) : res[tgt];
  out.push(ans.toString());
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
