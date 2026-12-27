#!/usr/bin/env node
'use strict';
// Stage 2 - The Even-Handed Balance of Gringotts, Node.js.
// Zero BigInt / Fraction; linear O(|S| + d) streaming midpoint comparison.
const fs = require('fs');

const DIGITS = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';

function parseDigits(part, base) {
  const out = new Array(part.length);
  const up = part.toUpperCase();
  for (let i = 0; i < up.length; i++) {
    const v = DIGITS.indexOf(up[i]);
    if (v < 0 || v >= base) throw new Error('invalid digit');
    out[i] = v;
  }
  return out;
}

function addOne(intD, fracD, base) {
  let carry = 1;
  for (let i = fracD.length - 1; i >= 0 && carry; i--) {
    const s = fracD[i] + carry;
    if (s >= base) { fracD[i] = s - base; carry = 1; }
    else { fracD[i] = s; carry = 0; }
  }
  for (let i = intD.length - 1; i >= 0 && carry; i--) {
    const s = intD[i] + carry;
    if (s >= base) { intD[i] = s - base; carry = 1; }
    else { intD[i] = s; carry = 0; }
  }
  if (carry) intD.unshift(1);
}

function roundStreaming(lit, base, d) {
  let s = lit.trim();
  let negative = false;
  if (s[0] === '+' || s[0] === '-') {
    negative = s[0] === '-';
    s = s.slice(1);
  }
  let repStr = '';
  if (s.endsWith(')')) {
    const open = s.indexOf('(');
    if (open < 0) throw new Error('unbalanced parentheses');
    repStr = s.slice(open + 1, -1);
    s = s.slice(0, open);
  }
  const dot = s.indexOf('.');
  const ipStr = dot < 0 ? s : s.slice(0, dot);
  const fpStr = dot < 0 ? '' : s.slice(dot + 1);

  const intD = ipStr.length ? parseDigits(ipStr, base) : [0];
  const fracD = parseDigits(fpStr, base);
  let repD = parseDigits(repStr, base);

  if (repD.length > 0 && repD.every(v => v === base - 1)) {
    repD = [];
    addOne(intD, fracD, base);
  }

  const flen = fracD.length;
  const rlen = repD.length;
  const digitAt = (idx) => {
    if (idx < flen) return fracD[idx];
    if (rlen > 0) return repD[(idx - flen) % rlen];
    return 0;
  };

  let cmp = 0;
  if (base % 2 === 0) {
    const half = base >> 1;
    const first = digitAt(d);
    if (first < half) cmp = -1;
    else if (first > half) cmp = 1;
    else {
      let nonzero = false;
      for (let idx = d + 1; idx < flen; idx++) {
        if (fracD[idx] !== 0) { nonzero = true; break; }
      }
      if (!nonzero && rlen > 0) {
        for (let i = 0; i < rlen; i++) {
          if (repD[i] !== 0) { nonzero = true; break; }
        }
      }
      cmp = nonzero ? 1 : 0;
    }
  } else {
    const half = (base - 1) >> 1;
    for (let idx = d; idx < flen; idx++) {
      if (fracD[idx] !== half) {
        cmp = fracD[idx] < half ? -1 : 1;
        break;
      }
    }
    if (cmp === 0) {
      if (rlen === 0) {
        cmp = -1;
      } else {
        const start = Math.max(d, flen);
        const off = (start - flen) % rlen;
        for (let t = 0; t < rlen; t++) {
          const v = repD[(off + t) % rlen];
          if (v !== half) {
            cmp = v < half ? -1 : 1;
            break;
          }
        }
      }
    }
  }

  const keptFrac = new Array(d);
  for (let i = 0; i < d; i++) keptFrac[i] = digitAt(i);

  let qOdd = false;
  if (base % 2 === 0) {
    const last = d > 0 ? keptFrac[d - 1] : intD[intD.length - 1];
    qOdd = (last & 1) === 1;
  } else {
    let parity = 0;
    for (const v of intD) parity ^= (v & 1);
    for (const v of keptFrac) parity ^= (v & 1);
    qOdd = parity === 1;
  }

  if (cmp > 0 || (cmp === 0 && qOdd)) {
    addOne(intD, keptFrac, base);
  }

  let firstNZ = 0;
  while (firstNZ + 1 < intD.length && intD[firstNZ] === 0) firstNZ++;
  const intSlice = intD.slice(firstNZ);

  const isZero = intSlice.every(v => v === 0) && keptFrac.every(v => v === 0);
  let out = (negative && !isZero ? '-' : '') + intSlice.map(v => DIGITS[v]).join('');
  if (d > 0) out += '.' + keptFrac.map(v => DIGITS[v]).join('');
  return out;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
if (tokens.length === 0) process.exit(0);
const T = Number(tokens[0]);
const out = [];
let idx = 1;
for (let i = 0; i < T; i++) {
  const base = Number(tokens[idx]);
  const d = Number(tokens[idx + 1]);
  const lit = tokens[idx + 2];
  idx += 3;
  out.push(roundStreaming(lit, base, d));
}
process.stdout.write(out.join('\n') + (out.length ? '\n' : ''));
