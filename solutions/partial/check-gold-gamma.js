// Exact finite-field and binary row-reduction check; no external dependencies.
const assert = require('node:assert/strict');
const parity = v => {
  let r=0;
  for (const c of v.toString(16)) r ^= (0x6996 >> parseInt(c,16)) & 1;
  return r;
};
const degree = v => {
  const s=v.toString(16);
  return (s.length-1)*4+Math.floor(Math.log2(parseInt(s[0],16)));
};
for (const [n,poly,full,affine,hit] of [
  [3,11,6,6], [4,19,11,10,3], [5,37,10,10], [6,67,13,12,0],
  [7,131,14,14], [8,283,17,16,9], [9,529,18,18]
]) {
  const q=1<<n;
  const mul=(a,b)=>{let r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&q)a^=poly}return r};
  const pow=(a,k)=>{let r=1;for(;k;k>>=1){if(k&1)r=mul(r,a);a=mul(a,a)}return r};
  const trace=a=>{let t=0;for(let i=0;i<n;i++){t^=a;a=mul(a,a)}assert(t<=1);return t};
  const masks=Array(q).fill(0);
  const A=Array(n*n), T=Array(n*q);
  const add=(P,v)=>{while(v){const i=degree(v);if(P[i])v^=P[i];else{P[i]=v;return 1;}}return 0;};
  let arank=0,rank=0;
  for(let a=1;a<q;a++){
    const w=pow(a,q-4);
    assert.equal(mul(w,pow(a,3)),1);
    for(let j=0;j<n;j++)masks[a]|=trace(mul(w,1<<j))<<j;
    let v=0n;
    for(let j=0;j<n;j++)if((a>>j)&1)v^=BigInt(masks[a])<<BigInt(n*j);
    arank+=add(A,v);
    for(let x=0;x<q;x++)if(x<(x^a)){
      rank+=add(T,(BigInt(masks[a])<<BigInt(n*x))|(BigInt(masks[a])<<BigInt(n*(x^a))));
    }
  }
  assert.equal(n*q-rank,full);
  assert.equal(n*(n+1)-arank,affine);
  if(full!==affine){
    assert.equal(full,affine+1);
    let found=false;
    for(let j=0;j<n*q;j++)if(!T[j]){
      let sol=1n<<BigInt(j);
      for(let i=0;i<n*q;i++)if(T[i]&&parity(T[i]&sol))sol|=1n<<BigInt(i);
      const C=Array.from({length:q},(_,x)=>Number((sol>>BigInt(n*x))&BigInt(q-1)));
      if(C.every((v,x)=>{let b=C[0];for(let i=1;i<q;i*=2)if(x&i)b^=C[0]^C[i];return b===v;})) continue;
      for(let a=1;a<q;a++)for(let x=0;x<q;x++)assert.equal(parity(BigInt(masks[a]&(C[x]^C[x^a]))),0);
      assert.equal(C[0]^C[1]^pow(1,3),hit);
      assert.equal(C[2]^C[3]^pow(2,3)^pow(3,3),hit);
      found=true;
      break;
    }
    assert(found);
  }
  console.log({n,full,affine,hit});
}
