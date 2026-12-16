"use strict";
const assert = require("node:assert/strict");

// K = F2[t]/(t^6+t+1); integers encode polynomial-basis coefficients.
function mul(x,y) {
  let out=0;
  while(y) {
    if(y&1) out^=x;
    y>>=1; x<<=1;
    if(x&64) x^=67;
  }
  return out;
}
function trace(x) {
  let z=0;
  for(let i=0;i<6;i++){z^=x; x=mul(x,x);}
  assert(z===0 || z===1);
  return z;
}
const inverse=[0];
for(let a=1;a<64;a++){
  const units=Array.from({length:64},(_,x)=>x).filter(x=>mul(a,x)===1);
  assert.equal(units.length,1);
  inverse[a]=units[0];
}
const P=[2,11,12,28,33,36,46,55,56,60], M=[5,18,20,26,43,51];
const s=Array(64).fill(0);
for(const a of P)s[a]=1;
for(const a of M)s[a]=-1;
assert(s.every((v,a)=>v===s[inverse[a]]));
for(let d=1;d<64;d++) {
  let like=0, opposite=0;
  for(let a=0;a<64;a++) if(a<(a^d)){
    const p=s[a]*s[a^d]; if(p===1)like++; if(p===-1)opposite++;
  }
  const expected=[14,15,22,23,24,25].includes(d)?2:
      [1,2,3,12,13,20,21,26,27].includes(d)?0:1;
  assert.equal(like,expected); assert.equal(opposite,expected);
}
const g=Array.from({length:64},(_,x)=>{
  const sum=s.reduce((z,v,a)=>z+v*(trace(mul(a,x))?-1:1),0);
  assert.equal(Math.abs(sum),4);
  return Number(sum<0);
});
assert.equal(g[0],0);
assert.equal(g.reduce((a,b)=>a+b),32);
function anf(values) {
  const a=values.slice();
  for(let b=1;b<a.length;b*=2)for(let x=0;x<a.length;x++)if(x&b)a[x]^=a[x^b];
  return a.flatMap((b,x)=>b?[x]:[]);
}
const degree = support=>Math.max(...support.map(x=>x.toString(2).replace(/0/g,"").length));
assert.deepEqual(anf(g),[1,3,4,5,6,8,10,18,22,24,26,28,32,34,37,40,41,42,48,49,56]);

// L=K[theta]/(theta^2+theta+32), irreducible since Tr(32)=1.
// Norm(x+y*theta)=x^2+x*y+32*y^2.
assert.equal(trace(32),1);
const f=Array.from({length:4096},(_,i)=>{
  const x=i&63,y=i>>6;
  return g[mul(x,x)^mul(x,y)^mul(32,mul(y,y))];
});
assert.equal(degree(anf(f)),6);
const w=f.map(x=>1-2*x);
for(let h=1;h<w.length;h*=2)for(let j=0;j<w.length;j+=2*h)for(let k=j;k<j+h;k++){
  const a=w[k],b=w[k+h]; w[k]=a+b; w[k+h]=a-b;
}
assert(w.every(a=>Math.abs(a)===64));
console.log("Verified: 4096 Walsh magnitudes equal 64; algebraic degree 6.");
