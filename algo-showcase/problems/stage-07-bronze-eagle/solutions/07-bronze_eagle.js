#!/usr/bin/env node
'use strict';
// Stage 7 - The Bronze Eagle's Riddle of Uncrossing Lanterns, Node.js.
// Level 1  (1 ): LGV determinant mod 998244353, O(H + W + k^3).
// Level 2A (2A): Lucas ((dx & H) == 0) + bitset F_2 elimination, O(k^3 / 64), H,W <= 10^18.
// Level 2B (2B): Ryser inclusion-exclusion + Gray code permanent mod 998244353, O(k * 2^k).
const fs = require('fs');

const MOD = 998244353n;
const MOD_NUM = 998244353;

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

function buildMatrixMod(H, A, B) {
  const k = A.length;
  let maxDx = 0;
  for (let i = 0; i < k; i++) {
    for (let j = 0; j < k; j++) {
      const dx = Number(B[j] - A[i]);
      if (dx > maxDx) maxDx = dx;
    }
  }
  const maxN = H + maxDx;
  const fact = new Array(maxN + 1);
  const invFact = new Array(maxN + 1);
  fact[0] = 1n;
  for (let i = 1; i <= maxN; i++) fact[i] = (fact[i - 1] * BigInt(i)) % MOD;
  invFact[maxN] = modPow(fact[maxN], MOD - 2n);
  for (let i = maxN; i >= 1; i--) invFact[i - 1] = (invFact[i] * BigInt(i)) % MOD;

  const invH = invFact[H];
  const M = Array.from({ length: k }, () => new Int32Array(k));
  for (let i = 0; i < k; i++) {
    for (let j = 0; j < k; j++) {
      const dx = Number(B[j] - A[i]);
      if (dx >= 0) {
        M[i][j] = Number((((fact[dx + H] * invH) % MOD) * invFact[dx]) % MOD);
      }
    }
  }
  return M;
}

function detMod(M) {
  const k = M.length;
  const A = M.map(r => Array.from(r, v => BigInt(v)));
  let det = 1n;
  for (let col = 0; col < k; col++) {
    let piv = -1;
    for (let r = col; r < k; r++) {
      if (A[r][col] !== 0n) { piv = r; break; }
    }
    if (piv === -1) return 0;
    if (piv !== col) {
      const tmp = A[col]; A[col] = A[piv]; A[piv] = tmp;
      det = (MOD - det) % MOD;
    }
    const pv = A[col][col];
    det = (det * pv) % MOD;
    const invPv = modPow(pv, MOD - 2n);
    for (let r = col + 1; r < k; r++) {
      if (A[r][col] !== 0n) {
        const factor = (A[r][col] * invPv) % MOD;
        for (let c = col; c < k; c++) {
          let v = (A[r][c] - factor * A[col][c]) % MOD;
          if (v < 0n) v += MOD;
          A[r][c] = v;
        }
      }
    }
  }
  return Number(det);
}

function detF2Lucas(H, A, B) {
  const k = A.length;
  const rows = new Array(k).fill(0n);
  for (let i = 0; i < k; i++) {
    let mask = 0n;
    for (let j = 0; j < k; j++) {
      if (B[j] >= A[i]) {
        const dx = B[j] - A[i];
        if ((dx & H) === 0n) mask |= (1n << BigInt(j));
      }
    }
    rows[i] = mask;
  }
  for (let col = 0; col < k; col++) {
    const bit = 1n << BigInt(col);
    let piv = -1;
    for (let r = col; r < k; r++) {
      if ((rows[r] & bit) !== 0n) { piv = r; break; }
    }
    if (piv === -1) return 0;
    if (piv !== col) {
      const tmp = rows[col]; rows[col] = rows[piv]; rows[piv] = tmp;
    }
    const prow = rows[col];
    for (let r = col + 1; r < k; r++) {
      if ((rows[r] & bit) !== 0n) rows[r] ^= prow;
    }
  }
  return 1;
}

function ctz32(x) {
  return 31 - Math.clz32(x & -x);
}

function permRyserGray(M) {
  const k = M.length;
  if (k === 0) return 1;
  const rowSum = new Int32Array(k);
  let ans = 0;
  let pop = 0;
  const total = 1 << k;
  for (let mask = 1; mask < total; mask++) {
    const bit = ctz32(mask);
    const gray = mask ^ (mask >>> 1);
    if ((gray >>> bit) & 1) {
      pop++;
      for (let i = 0; i < k; i++) {
        let v = rowSum[i] + M[i][bit];
        if (v >= MOD_NUM) v -= MOD_NUM;
        rowSum[i] = v;
      }
    } else {
      pop--;
      for (let i = 0; i < k; i++) {
        let v = rowSum[i] - M[i][bit];
        if (v < 0) v += MOD_NUM;
        rowSum[i] = v;
      }
    }
    let prod = 1n;
    for (let i = 0; i < k; i++) prod = (prod * BigInt(rowSum[i])) % MOD;
    const pnum = Number(prod);
    if (((k - pop) & 1) === 0) {
      ans += pnum;
      if (ans >= MOD_NUM) ans -= MOD_NUM;
    } else {
      ans -= pnum;
      if (ans < 0) ans += MOD_NUM;
    }
  }
  return ans;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
const out = [];
let pos = 0;
while (pos < tokens.length) {
  const tag = tokens[pos].toUpperCase();
  const k = Number(tokens[pos + 1]);
  const H = BigInt(tokens[pos + 2]);
  pos += 3;
  const A = [];
  const B = [];
  for (let i = 0; i < k; i++) A.push(BigInt(tokens[pos + i]));
  pos += k;
  for (let i = 0; i < k; i++) B.push(BigInt(tokens[pos + i]));
  pos += k;

  if (tag === '1') out.push(String(detMod(buildMatrixMod(Number(H), A, B))));
  else if (tag === '2A') out.push(String(detF2Lucas(H, A, B)));
  else if (tag === '2B') out.push(String(permRyserGray(buildMatrixMod(Number(H), A, B))));
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
