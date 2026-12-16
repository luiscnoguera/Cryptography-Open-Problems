'use strict';
const assert = require('node:assert/strict');
function gcd(a,b){return b?gcd(b,a%b):a;}
let tested=0;
for(let n=5;n<=24;n++){
 const M=2**n-1, mod=x=>(x%M+M)%M, bits=Array.from({length:n},(_,i)=>2**i);
 const ends=new Map();
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j)ends.set(mod(bits[i]-bits[j]),[i,j]);
 for(let k=1;k<n;k++)if(gcd(k,n)===1)for(let d=1;d<n;d++){
  const actual=ends.get(mod((1+bits[k])*(bits[d]-1)));
  const expected=d===k||d===n-k||(n%2===0&&d===n/2&&Math.abs(k-n/2)===1);
  assert.equal(!!actual,expected);
  if(n%2===0&&d===n/2&&k===n/2-1)assert.deepEqual(actual,[k,n-1]);
  tested++;
 }
}
const N=4096,M=N-1, exp=new Uint16Array(2*M),log=new Int16Array(N).fill(-1);
let x=1;
for(let i=0;i<M;i++){assert.equal(log[x],-1);exp[i]=exp[i+M]=x;log[x]=i;x<<=1;if(x&N)x^=0x1053;}
assert.equal(x,1);
const mul=(x,y)=>x&&y?exp[log[x]+log[y]]:0;
const pow=(x,j)=>x?exp[(log[x]*j)%M]:0;
const Q=x=>pow(x,3)^mul(128,pow(x,528));
const G=x=>Q(x)^mul(532,pow(x,513))^mul(3577,pow(x,18));
const A=x=>x^mul(997,pow(x,16));
const B=x=>mul(2037,x)^mul(856,pow(x,256));
const U=new Set(),V=new Set();
for(let x=0;x<N;x++){U.add(A(x));V.add(B(x));assert.equal(G(x),B(Q(A(x))));}
assert.equal(U.size,N);assert.equal(V.size,N);
console.log(tested+' Gold adjacency checks and '+N+' field identities passed.');