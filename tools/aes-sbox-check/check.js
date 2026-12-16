#!/usr/bin/env node
'use strict';

const fs = require('node:fs');
const path = require('node:path');
const {StringDecoder} = require('node:string_decoder');
const {once} = require('node:events');
const { createHash } = require('node:crypto');
const { parseArgs } = require('node:util');

// FIPS 197, SubBytes, byte inputs ordered 00..ff. See README for provenance.
const FORWARD = Buffer.from(
  '637c777bf26b6fc53001672bfed7ab76' +
  'ca82c97dfa5947f0add4a2af9ca472c0' +
  'b7fd9326363ff7cc34a5e5f171d83115' +
  '04c723c31896059a071280e2eb27b275' +
  '09832c1a1b6e5aa0523bd6b329e32f84' +
  '53d100ed20fcb15b6acbbe394a4c58cf' +
  'd0efaafb434d338545f9027f503c9fa8' +
  '51a3408f929d38f5bcb6da2110fff3d2' +
  'cd0c13ec5f974417c4a77e3d645d1973' +
  '60814fdc222a908846eeb814de5e0bdb' +
  'e0323a0a4906245cc2d3ac629195e479' +
  'e7c8376d8dd54ea96c56f4ea657aae08' +
  'ba78252e1ca6b4c6e8dd741f4bbd8b8a' +
  '703eb5664803f60e613557b986c11d9e' +
  'e1f8981169d98e949b1e87e9ce5528df' +
  '8ca1890dbfe6426841992d0fb054bb16', 'hex');
const INVERSE = Buffer.alloc(256);
for (let x = 0; x < 256; x++) INVERSE[FORWARD[x]] = x;
const sha = bytes => createHash('sha256').update(bytes).digest('hex');
const hexByte = value => '0x' + value.toString(16).padStart(2, '0');

function compare(bytes, inverse = false) {
  const expected = inverse ? INVERSE : FORWARD;
  if (!Buffer.isBuffer(bytes) || bytes.length !== 256) throw new Error('Expected exactly 256 bytes.');
  const differences = [];
  for (let i = 0; i < 256; i++) {
    if (bytes[i] !== expected[i]) differences.push({
      input: hexByte(i), expected: hexByte(expected[i]), observed: hexByte(bytes[i]),
    });
  }
  return {
    match: differences.length === 0,
    reference: inverse ? 'AES InvSubBytes' : 'AES SubBytes',
    checkedEntries: 256,
    mismatchCount: differences.length,
    observedSha256: sha(bytes),
    referenceSha256: sha(expected),
    firstMismatch: differences[0] ?? null,
  };
}

function parse(bytes, format) {
  if (format === 'raw') {
    if (bytes.length !== 256) throw new Error('Raw input must contain exactly 256 bytes.');
    return bytes;
  }
  const input = bytes.toString('utf8');
  if (format === 'hex') {
    const compact = input.replace(/[ \t\r\n]+/g, '');
    if (!/^[0-9a-f]{512}$/i.test(compact)) {
      throw new Error('Hex input must contain 512 hex digits, with optional whitespace only.');
    }
    return Buffer.from(compact, 'hex');
  }
  if (format === 'json') {
    const values = JSON.parse(input);
    if (!Array.isArray(values) || values.length !== 256 ||
        !values.every(x => Number.isInteger(x) && x >= 0 && x <= 255)) {
      throw new Error('JSON input must be an array of 256 integers from 0 to 255.');
    }
    return Buffer.from(values);
  }
  throw new Error('Use --format hex, json, or raw.');
}

function readFileBounded(file) {
  const fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NONBLOCK);
  try {
    const stat = fs.fstatSync(fd);
    if (!stat.isFile() || stat.size > 16384) throw new Error('Use a regular file of no more than 16 KiB.');
    const buffer = Buffer.alloc(16385);
    let used = 0;
    while (used < buffer.length) {
      const n = fs.readSync(fd, buffer, used, buffer.length - used, null);
      if (n === 0) break;
      used += n;
    }
    if (used > 16384) throw new Error('Input exceeded 16 KiB.');
    return buffer.subarray(0, used);
  } finally {
    fs.closeSync(fd);
  }
}

const usage = 'Usage: node check.js [--inverse] [--format hex|json|raw] [--json] TABLE_FILE\n' +
  '       node check.js [--inverse] [--format hex|json|raw] [--json] --batch MANIFEST';

function verify(file, options) {
  return compare(parse(readFileBounded(file), options.format), options.inverse);
}

function describe(result) {
  if (result.match) return 'MATCH: all 256 entries match ' + result.reference + '.';
  const x = result.firstMismatch;
  return 'MISMATCH: ' + result.mismatchCount + '/256 entries differ from ' + result.reference +
    '.\nFirst difference at ' + x.input + ': expected ' + x.expected + ', observed ' + x.observed + '.';
}

async function output(record, json, human) {
  if (!process.stdout.write((json ? JSON.stringify(record) : human) + '\n')) {
    await once(process.stdout, 'drain');
  }
}

function* manifestLines(fd) {
  const decode = new StringDecoder('utf8'), bytes = Buffer.alloc(16384);
  let rest = '';
  for (;;) {
    const size = fs.readSync(fd, bytes, 0, bytes.length, null);
    const lines = (rest + (size ? decode.write(bytes.subarray(0, size)) : decode.end())).split('\n');
    rest = lines.pop();
    if (!size && rest) lines.push(rest);
    for (const line of lines) {
      if (Buffer.byteLength(line) > 65536) throw new Error('Manifest line exceeded 64 KiB.');
      yield line.endsWith('\r') ? line.slice(0, -1) : line;
    }
    if (!size) return;
    if (Buffer.byteLength(rest) > 65536) throw new Error('Manifest line exceeded 64 KiB.');
  }
}

async function batch(manifest, options) {
  const counts = {match: 0, mismatch: 0, invalid: 0};
  const fd = fs.openSync(manifest, fs.constants.O_RDONLY | fs.constants.O_NONBLOCK);
  try {
    if (!fs.fstatSync(fd).isFile()) throw new Error('Use a regular manifest file.');
    let lineNumber = 0;
    for (const line of manifestLines(fd)) {
      lineNumber++;
      if (line === '') continue;
      const file = path.resolve(path.dirname(manifest), line);
      let record;
      try {
        const result = verify(file, options);
        record = {status: result.match ? 'match' : 'mismatch', ...result};
      } catch (error) {
        record = {status: 'invalid', error: error.message};
      }
      counts[record.status]++;
      await output({type: 'table', line: lineNumber, file, ...record}, options.json,
        JSON.stringify(file) + ': ' + (record.error ?? describe(record)));
    }
    const total = counts.match + counts.mismatch + counts.invalid;
    if (total === 0) throw new Error('The manifest lists no table files.');
    await output({type: 'summary', total, ...counts}, options.json,
      'TOTAL: ' + total + '; matched: ' + counts.match + '; mismatched: ' + counts.mismatch +
      '; invalid: ' + counts.invalid + '.');
    return counts.invalid ? 2 : counts.mismatch ? 1 : 0;
  } finally {
    fs.closeSync(fd);
  }
}

async function main() {
  const {values, positionals} = parseArgs({
    allowPositionals: true,
    options: {
      inverse: {type: 'boolean'}, format: {type: 'string', default: 'hex'},
      json: {type: 'boolean'}, help: {type: 'boolean', short: 'h'},
      batch: {type: 'string'},
    },
  });
  if (values.help) { console.log(usage); return 0; }
  if (!['hex', 'json', 'raw'].includes(values.format)) throw new Error('Use --format hex, json, or raw.');
  if (values.batch !== undefined) {
    if (positionals.length !== 0) throw new Error('Use --batch or a single table file, not both.');
    return batch(path.resolve(values.batch), values);
  }
  if (positionals.length !== 1) throw new Error('Provide one local table file.');
  const result = verify(positionals[0], values);
  await output(result, values.json, describe(result));
  return result.match ? 0 : 1;
}

if (require.main === module) {
  main().then(code => { process.exitCode = code; }).catch(err => {
    console.error(err.message);
    console.error(usage);
    process.exitCode = 2;
  });
}
