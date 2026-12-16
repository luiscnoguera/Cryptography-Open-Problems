'use strict';
const assert = require('node:assert/strict');
let comparisons = 0;
for (let n = 5; n <= 24; n++) {
  const M = 2 ** n - 1;
  const mod = x => (x % M + M) % M;
  const p = Array.from({length:n}, (_, i) => 2 ** i);
  const endpoints = new Map();
  for (let u = 0; u < n; u++) for (let v = 0; v < n; v++) {
    if (u === v) continue;
    const r = mod(p[u] - p[v]);
    assert(!endpoints.has(r));
    endpoints.set(r, [u,v]);
  }
  for (let j = 0; j < n; j++) for (let k = 0; k < n; k++) {
    if (j === k) continue;
    const endpointsFound = endpoints.get(mod(3 * (p[k] - p[j])));
    const next = (j + 1) % n === k;
    const prev = (k + 1) % n === j;
    assert.deepEqual(endpointsFound, next ? [(j+2)%n,j] : prev ? [k,(k+2)%n] : undefined);
    comparisons++;
  }
}
assert.equal(comparisons, 4580);
console.log(`${comparisons} ordered cyclic adjacency checks passed, dimensions 5–24.`);
