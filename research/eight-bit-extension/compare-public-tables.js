// Defensive, offline benchmark: only two public substitutions, no cipher or keys.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const hex = fs.readFileSync(path.join(__dirname, 'permutation.hex'), 'utf8').replace(/\s+/g, '');
assert.match(hex, /^[0-9a-f]{512}$/);
const study = hex.match(/../g).map(x => parseInt(x, 16));
function mul(a, b) {
  let r = 0;
  while (b) {
    if (b & 1) r ^= a;
    b >>= 1;
    a <<= 1;
    if (a & 256) a ^= 0x11b;
  }
  return r;
}
function pow(a, exponent) {
  let r = 1;
  for (; exponent; exponent >>= 1) {
    if (exponent & 1) r = mul(r, a);
    a = mul(a, a);
  }
  return r;
}
const rotateByte = (x, k) => ((x << k) | (x >> (8 - k))) & 255;
const aes = Array.from({length: 256}, (_, x) => {
  const y = x === 0 ? 0 : pow(x, 254);
  return y ^ rotateByte(y, 1) ^ rotateByte(y, 2) ^ rotateByte(y, 3) ^ rotateByte(y, 4) ^ 0x63;
});
assert.equal(aes[0], 0x63);
assert.equal(aes[0x53], 0xed);
function parity(x) { let p = 0; for (; x; x &= x - 1) p ^= 1; return p; }
function measure(f) {
  assert.equal(new Set(f).size, 256);
  const counts = Array(257).fill(0);
  let du = 0;
  for (let a = 1; a < 256; a++) {
    const row = new Uint16Array(256);
    for (let x = 0; x < 256; x++) row[f[x] ^ f[x ^ a]]++;
    for (const value of row) { counts[value]++; du = Math.max(du, value); }
  }
  let peak = 0;
  for (let b = 1; b < 256; b++) {
    const W = Int16Array.from(f, x => 1 - 2 * parity(b & x));
    for (let h = 1; h < 256; h *= 2) for (let i = 0; i < 256; i += 2 * h) {
      for (let j = i; j < i + h; j++) {
        const u = W[j], v = W[j + h];
        W[j] = u + v; W[j + h] = u - v;
      }
    }
    for (const value of W) peak = Math.max(peak, Math.abs(value));
  }
  return { du, count4: counts[4], count6: counts[6], peak, agreement: (256 + peak) / 2, nonlinearity: 128 - peak / 2 };
}
const A = measure(aes), B = measure(study);
const same = aes.filter((x, i) => x === study[i]).length;
assert.deepEqual(A, {du: 4, count4: 255, count6: 0, peak: 32, agreement: 144, nonlinearity: 112});
assert.deepEqual(B, {du: 6, count4: 4980, count6: 772, peak: 60, agreement: 158, nonlinearity: 98});
assert.equal(same, 1);
console.log({aes: A, research: B, sameByteInputs: same});
