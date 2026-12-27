#!/usr/bin/env node
'use strict';
// Stage 6 - The Unfolded Creases of the Hidden Parchment, Node.js.
// Level 1: O(1) trailing-zero lookup for the k-th crease ('M' or 'V').
// Level 2: O(|P| + log m) odd/even alternating halving recursion mod 10^9 + 7 (m <= 10^18).
const fs = require('fs');

const MOD = 1000000007n;

function foldChar(c) { return c === 'L' ? 'V' : 'M'; }
function oppChar(c) { return c === 'V' ? 'M' : 'V'; }

function modPow2(e) {
  let r = 1n, a = 2n;
  while (e > 0n) {
    if (e & 1n) r = (r * a) % MOD;
    a = (a * a) % MOD;
    e >>= 1n;
  }
  return r;
}

function level1Crease(seq, k) {
  const m = seq.length;
  let a = 0;
  let tmp = k;
  while ((tmp & 1n) === 0n) {
    tmp >>= 1n;
    a++;
  }
  const b = tmp >> 1n;
  const base = foldChar(seq[m - 1 - a]);
  return (b & 1n) === 1n ? oppChar(base) : base;
}

function level2Count(period, m, P, parity = -1) {
  if (m === 0n) return 0n;
  const T = BigInt(period.length);
  const s1 = foldChar(period[0]);
  if (P.length === 1) {
    const x = P[0];
    if (m === 1n) {
      if (parity === 0) return 0n;
      return x === s1 ? 1n : 0n;
    }
    if (parity === -1) {
      const p2 = modPow2(m - 1n);
      return x === s1 ? p2 : (p2 + MOD - 1n) % MOD;
    }
    if (parity === 1) return modPow2(m - 2n);
    const p2 = modPow2(m - 2n);
    return x === s1 ? p2 : (p2 + MOD - 1n) % MOD;
  }
  if (m === 1n) return 0n;

  const ch = foldChar(period[Number((m - 1n) % T)]);
  let ans = 0n;

  if (parity === -1 || parity === 1) {
    const p0 = P[0], op0 = oppChar(p0);
    let ok = true;
    for (let i = 0, idx = 0; i < P.length; i += 2, idx++) {
      if (P[i] !== ((idx & 1) ? op0 : p0)) { ok = false; break; }
    }
    if (ok) {
      const reqJPar = (p0 === ch) ? 0 : 1;
      const pEven = [];
      for (let i = 1; i < P.length; i += 2) pEven.push(P[i]);
      ans = (ans + level2Count(period, m - 1n, pEven.join(''), 1 - reqJPar)) % MOD;
    }
  }

  if (parity === -1 || parity === 0) {
    const p1 = P[1], op1 = oppChar(p1);
    let ok = true;
    for (let i = 1, idx = 0; i < P.length; i += 2, idx++) {
      if (P[i] !== ((idx & 1) ? op1 : p1)) { ok = false; break; }
    }
    if (ok) {
      const reqJPar = (p1 === ch) ? 0 : 1;
      const pOdd = [];
      for (let i = 0; i < P.length; i += 2) pOdd.push(P[i]);
      ans = (ans + level2Count(period, m - 1n, pOdd.join(''), reqJPar)) % MOD;
    }
  }

  return ans;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
const out = [];
let pos = 0;
while (pos < tokens.length) {
  const tag = Number(tokens[pos++]);
  if (tag === 1) {
    const seq = tokens[pos++].toUpperCase();
    const k = BigInt(tokens[pos++]);
    out.push(level1Crease(seq, k));
  } else if (tag === 2) {
    const period = tokens[pos++].toUpperCase();
    const m = BigInt(tokens[pos++]);
    const P = tokens[pos++].toUpperCase();
    out.push(level2Count(period, m, P).toString());
  }
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
