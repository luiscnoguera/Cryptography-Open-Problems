const fs=require('node:fs');
const path=require('node:path');
const assert=require('node:assert/strict');
const bytes=fs.readFileSync(path.join(__dirname,'permutation.hex'),'utf8').replace(/\s+/g,'');
assert.match(bytes,/^[a-f0-9]{512}$/);
const P=bytes.match(/../g).map(s=>parseInt(s,16));
const H=[...'024d0e050adc42a7037f87047c33e92e0fd9301916843822c29c756ff9490a89'].map(s=>parseInt(s,16));
assert.equal(new Set(P).size,256);
assert(H.every((b,x)=>(P[x]>>4)===b));
const hist=Array(7).fill(0);
for(let a=1;a<256;a++){
  const row=new Uint16Array(256);
  for(let x=0;x<256;x++)row[P[x]^P[x^a]]++;
  for(const count of row){assert(count<=6 && !(count&1));hist[count]++;}
}
assert.deepEqual(hist,[39164,0,20364,0,4980,0,772]);
assert.deepEqual(P.map((_,i)=>i).filter(x=>(P[x]^P[x^1])===140),[70,71,222,223,252,253]);
const parity=x=>{let p=0;for(;x;x&=x-1)p^=1;return p;};
let peak=0;
for(let b=1;b<256;b++){
  const W=Int16Array.from(P,v=>1-2*parity(v&b));
  for(let h=1;h<256;h*=2)for(let i=0;i<256;i+=2*h)for(let j=i;j<i+h;j++){
    const x=W[j],y=W[j+h];W[j]=x+y;W[j+h]=x-y;
  }
  for(const c of W)peak=Math.max(peak,Math.abs(c));
}
assert.equal(peak,60);
console.log({permutation:true,restriction:true,maximum:6,nonlinearity:128-peak/2,hist});
