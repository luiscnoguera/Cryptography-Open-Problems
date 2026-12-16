'use strict';
const assert=require('node:assert/strict');
function check(n,coefficients){
  const N=1<<n, r=(n-1)/2, triples=[];
  for(let i=0;i<n;i++) for(let j=i+1;j<n;j++) for(let k=j+1;k<n;k++) triples.push([i,j,k]);
  let bad=0;
  for(let a=1;a<N;a++){
    const rows=Array(n).fill(0);
    const add=(i,j)=>{rows[i]^=1<<j;rows[j]^=1<<i;};
    triples.forEach(([i,j,k],t)=>{
      if ((coefficients>>BigInt(t)&1n)===0n) return;
      if (a>>i&1) add(j,k);
      if (a>>j&1) add(i,k);
      if (a>>k&1) add(i,j);
    });
    let rank=0;
    for(let k=0;k<n;k++){
      const p=rows.findIndex((v,i)=>i>=rank&&(v>>k&1));
      if(p<0) continue;
      [rows[p],rows[rank]]=[rows[rank],rows[p]];
      for(let j=rank+1;j<n;j++) if(rows[j]>>k&1) rows[j]^=rows[rank];
      rank++;
    }
    if(rank<n-1) bad++;
  }
  assert(bad>=2**(n-r+1)-1);
  return bad;
}
let min5=32;
for(let c=0n;c<1024n;c++) min5=Math.min(min5,check(5,c));
let seed=76543,min7=128;
function rng(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0;}
for(let i=0;i<128;i++) min7=Math.min(min7,check(7,BigInt(rng())+(BigInt(rng()&7)<<32n)));
console.log('PASS: 1024 forms in n=5, minimum='+min5+'; 128 sampled forms in n=7, minimum='+min7+'.');
