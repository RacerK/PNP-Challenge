#!/usr/bin/env node
'use strict';
// Stage 1 - Seals of the Silent Cloister (Interval Binary Tree), Node.js.
// Level 1: O(n) in-order bucket sort.
// Level 2: strict O(log n) time, O(1) space (zero hash maps / memoization).
const fs = require('fs');

function fillIn(n) {
  const bucket = Array.from({ length: n + 1 }, () => []);
  const stack = [[1, n, false]];
  while (stack.length > 0) {
    const [l, r, seen] = stack.pop();
    if (l > r) continue;
    const m = (l + r) >> 1;
    if (!seen) {
      stack.push([l, r, true]);
      stack.push([l, m - 1, false]);
    } else {
      bucket[r - l + 1].push(m);
      stack.push([m + 1, r, false]);
    }
  }
  const res = new Array(n + 1).fill(0);
  let label = 1;
  for (let len = n; len >= 1; len--) {
    for (const m of bucket[len]) res[m] = label++;
  }
  return res.slice(1);
}

function bitLength(x) {
  let bits = 0;
  while (x > 0n) {
    x >>= 1n;
    bits++;
  }
  return bits;
}

function countEq(S, K) {
  if (K <= 0n || K > S) return 0n;
  const d0 = bitLength(S / K) - 1;
  let ans = 0n;
  for (let d = Math.max(0, d0 - 1); d <= d0 + 1; d++) {
    const P = 1n << BigInt(d);
    if (P > S + 1n) break;
    const hi = (S + 1n) / P;
    const rem = (S + 1n) % P;
    const lo = hi - 1n;
    if (rem === 0n) {
      if (lo === K) ans += P;
    } else {
      if (hi === K) ans += rem;
      if (lo === K) ans += P - rem;
    }
  }
  return ans;
}

function countGt(S, K) {
  let lo = S, c0 = 1n, c1 = 0n, total = 0n;
  while (lo >= 1n || c1 > 0n) {
    if (lo + 1n <= K) break;
    if (lo + 1n > K) total += c1;
    if (lo > K) total += c0;
    if (lo === 0n) break;
    if ((lo & 1n) === 0n) {
      lo = (lo >> 1n) - 1n;
      c1 = c0 + 2n * c1;
    } else {
      lo >>= 1n;
      c0 = 2n * c0 + c1;
    }
  }
  return total;
}

function valQuery(n, p) {
  let l = 1n, r = n, K = 0n;
  while (l <= r) {
    const m = (l + r) >> 1n;
    if (p === m) { K = r - l + 1n; break; }
    if (p < m) r = m - 1n;
    else l = m + 1n;
  }
  let ans = countGt(n, K);
  l = 1n; r = n;
  while (l <= r) {
    const m = (l + r) >> 1n;
    const leftLen = m - l;
    if (p === m) {
      ans += countEq(leftLen, K) + 1n;
      break;
    } else if (p < m) {
      r = m - 1n;
    } else {
      ans += countEq(leftLen, K);
      l = m + 1n;
    }
  }
  return ans;
}

function posQuery(n, t) {
  let lo = n, c0 = 1n, c1 = 0n, rem = t, K = 1n;
  while (lo >= 1n || c1 > 0n) {
    if (c1 > 0n) {
      if (rem <= c1) { K = lo + 1n; break; }
      rem -= c1;
    }
    if (lo >= 2n) {
      if (c0 > 0n) {
        if (rem <= c0) { K = lo; break; }
        rem -= c0;
      }
    } else {
      K = 1n;
      break;
    }
    if ((lo & 1n) === 0n) {
      lo = (lo >> 1n) - 1n;
      c1 = c0 + 2n * c1;
    } else {
      lo >>= 1n;
      c0 = 2n * c0 + c1;
    }
  }
  let l = 1n, r = n;
  while (l <= r) {
    const m = (l + r) >> 1n;
    const leftCnt = countEq(m - l, K);
    if (rem <= leftCnt) {
      r = m - 1n;
    } else {
      rem -= leftCnt;
      if (r - l + 1n === K && rem === 1n) return m;
      l = m + 1n;
    }
  }
  return 0n;
}

const tokens = fs.readFileSync(0, 'utf8').trim().split(/\s+/).filter(Boolean);
if (tokens.length === 0) process.exit(0);

if (tokens.length === 1 && /^\d+$/.test(tokens[0])) {
  const n = Number(tokens[0]);
  process.stdout.write(fillIn(n).join(' ') + '\n');
} else {
  const out = [];
  for (let i = 0; i < tokens.length; ) {
    if (tokens[i] === '2') i++;
    const cmd = tokens[i].toUpperCase();
    const n = BigInt(tokens[i + 1]);
    const x = BigInt(tokens[i + 2]);
    i += 3;
    if (cmd === 'VAL') out.push(valQuery(n, x).toString());
    else if (cmd === 'POS') out.push(posQuery(n, x).toString());
  }
  process.stdout.write(out.join('\n') + '\n');
}
