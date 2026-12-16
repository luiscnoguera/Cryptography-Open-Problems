'use strict';
const assert = require('node:assert/strict');
// A changed even layer contributes +C(n,k); an odd one contributes -C(n,k).
function moments(n) {
  let binom = 1n;
  return Array.from({length:n+1}, (_, k) => {
    const x = BigInt(k);
    const v = [binom, binom*x, binom*x*x, binom*x*x*x];
    if (k < n) binom = binom * BigInt(n-k) / BigInt(k+1);
    return v;
  });
}
function find(n) {
  const m = moments(n), witnesses = [];
  let triples = 0;
  const pairSign = p => Array.from({length:n+1}, (_,i)=>i).filter(i=>i%2===p);
  for (let p=0; p<2; p++) {
    const pairs = new Map(), minority = pairSign(p), majority = pairSign(1-p);
    const key = (m0,m1) => m0 + ':' + m1;
    for (let i=0; i<minority.length; i++) for (let j=i+1; j<minority.length; j++) {
      const a=minority[i], b=minority[j], id=key(m[a][0]+m[b][0],m[a][1]+m[b][1]);
      if (!pairs.has(id)) pairs.set(id, []);
      pairs.get(id).push([a,b]);
    }
    for (let i=0; i<majority.length; i++) for (let j=i+1; j<majority.length; j++) for (let k=j+1; k<majority.length; k++) {
      triples++;
      const a=majority[i], b=majority[j], c=majority[k];
      const id=key(m[a][0]+m[b][0]+m[c][0],m[a][1]+m[b][1]+m[c][1]);
      for (const [x,y] of pairs.get(id) ?? []) {
        if ([2,3].every(l => m[a][l]+m[b][l]+m[c][l]===m[x][l]+m[y][l])) {
          witnesses.push([a,b,c,x,y].sort((u,v)=>u-v).join(','));
        }
      }
    }
  }
  return {triples,witnesses:witnesses.sort()};
}
function brute(n) {
  const m=moments(n), found=[];
  function visit(s,k) {
    if (s.length===5) {
      if ([0,1,2,3].every(j=>s.reduce((a,i)=>a+(i%2?-m[i][j]:m[i][j]),0n)===0n)) found.push(s.join(','));
      return;
    }
    for (;k<=n;k++) visit([...s,k],k+1);
  }
  visit([],0);
  return found.sort();
}
const max=Number(process.argv[2] ?? 256);
assert(Number.isSafeInteger(max) && max >= 5);
for (let n=4;n<=14;n++) assert.deepEqual(find(n).witnesses,brute(n));
let triples=0;
for (let n=5;n<=max;n++) {
  const r=find(n);
  triples+=r.triples;
  assert.deepEqual(r.witnesses, [], 'first exception in dimension ' + n);
}
console.log('PASS: n=5..'+max+', '+triples+' exact triple checks; independent brute comparison n=4..14.');
