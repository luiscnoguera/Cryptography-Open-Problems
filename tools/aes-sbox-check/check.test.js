'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

// Independently generate FIPS 197 SubBytes from section 5.1.1 rather than copying the table.
function mul(a, b) {
  let r = 0;
  for (; b; b >>= 1) {
    if (b & 1) r ^= a;
    a <<= 1;
    if (a & 256) a ^= 0x11b;
  }
  return r;
}
function inv(x) {
  if (x === 0) return 0;
  for (let y = 1; y < 256; y++) if (mul(x, y) === 1) return y;
  throw new Error('No inverse in the test field');
}
const rol = (x, s) => ((x << s) | (x >> (8 - s))) & 255;
const aes = Buffer.from(Array.from({length: 256}, (_, i) => {
  const v = inv(i);
  return v ^ rol(v, 1) ^ rol(v, 2) ^ rol(v, 3) ^ rol(v, 4) ^ 99;
}));
const inverse = Buffer.alloc(256);
for (let i = 0; i < 256; i++) inverse[aes[i]] = i;
assert.equal(aes[0x53], 0xed);

const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'aes-sbox-check-'));
let tests = 0;
try {
  const cli = path.join(__dirname, 'check.js');
  const fixture = path.join(dir, 'table');
  function run(contents, code, args = ['--json']) {
    fs.writeFileSync(fixture, contents);
    const r = spawnSync(process.execPath, [cli, ...args, fixture], {encoding: 'utf8'});
    assert.equal(r.status, code, r.stderr || r.stdout);
    tests++;
    return args.includes('--json') && code !== 2 ? JSON.parse(r.stdout) : r.stdout;
  }
  const prettyHex = aes.toString('hex').match(/.{32}/g).join('\n');
  const exact = run(prettyHex, 0);
  assert.equal(exact.checkedEntries, 256);
  assert.equal(exact.observedSha256, exact.referenceSha256);
  const oneByte = Buffer.from(aes);
  oneByte[0x53] ^= 1;
  const mismatch = run(oneByte.toString('hex'), 1);
  assert.equal(mismatch.mismatchCount, 1);
  assert.deepEqual(mismatch.firstMismatch, {input:'0x53', expected:'0xed', observed:'0xec'});
  assert.notEqual(mismatch.observedSha256, mismatch.referenceSha256);
  function spectrum(f) {
    const hist = [];
    for (let a = 1; a < 256; a++) {
      const row = Array(256).fill(0);
      for (let x = 0; x < 256; x++) row[f[x] ^ f[x ^ a]]++;
      for (const k of row) hist[k] = (hist[k] ?? 0) + 1;
    }
    return hist;
  }
  const translated = Buffer.from(Array.from(aes, x => x ^ 1));
  assert.deepEqual(spectrum(aes), spectrum(translated));
  assert.equal(run(translated.toString('hex'), 1).mismatchCount, 256);
  assert.equal(run(inverse.toString('hex'), 0, ['--json', '--inverse']).reference, 'AES InvSubBytes');
  run(inverse.toString('hex'), 1);
  run(aes, 0, ['--format', 'raw']);
  run(JSON.stringify([...aes]), 0, ['--format', 'json']);
  run(JSON.stringify([...aes.slice(0, -1), 256]), 2, ['--format', 'json']);
  run(JSON.stringify([...aes.slice(0, -1), 1.25]), 2, ['--format', 'json']);
  run(prettyHex.slice(0, -1), 2);
  run(prettyHex + '#', 2);
  run(Buffer.alloc(16385), 2, ['--format', 'raw']);
  run(prettyHex, 2, ['--format', 'unknown']);
  run(fs.readFileSync(path.join(__dirname, '../../research/eight-bit-extension/permutation.hex')), 1);
  const bad = spawnSync(process.execPath, [cli, path.join(dir, 'does-not-exist')], {encoding:'utf8'});
  assert.equal(bad.status, 2);
  tests++;

  const manifest = path.join(dir, 'manifest.txt');
  const badPath = path.join(dir, 'missing table');
  fs.writeFileSync(path.join(dir, 'good table'), prettyHex);
  fs.writeFileSync(path.join(dir, 'bad table'), oneByte.toString('hex'));
  function batchRun(list, code, args = ['--json']) {
    fs.writeFileSync(manifest, list);
    const r = spawnSync(process.execPath, [cli, '--batch', manifest, ...args],
      {encoding:'utf8', cwd:os.tmpdir(), maxBuffer:2 ** 21});
    assert.equal(r.status, code, r.error || r.stderr || r.stdout);
    tests++;
    return r;
  }
  function records(r) { return r.stdout.trim().split('\n').map(JSON.parse); }
  assert.deepEqual(records(batchRun('good table', 0)).at(-1),
    {type:'summary', total:1, match:1, mismatch:0, invalid:0});
  const mixed = records(batchRun('good table\r\n\r\nbad table\r\nmissing table', 2));
  assert.deepEqual(mixed.map(r => r.status), ['match', 'mismatch', 'invalid', undefined]);
  assert.equal(mixed[1].line, 3);
  assert.equal(mixed[1].firstMismatch.input, '0x53');
  assert.equal(mixed[2].file, badPath);
  assert.deepEqual(mixed[3], {type:'summary', total:3, match:1, mismatch:1, invalid:1});
  assert.match(batchRun('bad table\n', 1, []).stdout, /TOTAL: 1; matched: 0; mismatched: 1; invalid: 0/);
  batchRun('\n', 2);
  batchRun('x'.repeat(65537), 2);
  fs.writeFileSync(path.join(dir, 'táble'), prettyHex);
  assert.equal(records(batchRun('\n'.repeat(16382) + 'táble\n', 0))[0].line, 16383);
  batchRun('good table\n', 2, ['--format', 'unknown']);
  batchRun('good table\n', 2, [fixture]);
  fs.writeFileSync(path.join(dir, 'inverse'), inverse);
  assert.equal(records(batchRun('inverse\n', 0, ['--json', '--inverse', '--format', 'raw']))[0].reference,
    'AES InvSubBytes');
  const large = records(batchRun('good table\n'.repeat(999) + 'bad table\n', 1));
  assert.equal(large.length, 1001);
  assert.deepEqual(large.at(-1), {type:'summary', total:1000, match:999, mismatch:1, invalid:0});

  console.log(`PASS: ${tests} CLI cases, including an altered table with identical differential spectrum.`);
} finally {
  fs.rmSync(dir, {recursive:true, force:true});
}
