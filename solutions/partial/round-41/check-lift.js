"use strict";
const assert = require("node:assert/strict");
const leaves = [[4960,0,1,4,7,10,1,0,1],[4960,32,1,3,7,0,1,0,0],[5056,64,11,2,3,0,0,1,0],[5056,192,5,3,10,4,1,1,1],[6928,512,5,1,7,0,1,1,1],[6928,2560,1,2,3,0,0,1,1],[6928,528,0,2,6,7,0,0,1],[6928,2576,6,3,1,5,0,1,0],[4944,256,1,3,7,2,0,1,1],[4944,272,7,0,1,10,0,0,1],[6976,320,10,5,2,7,0,0,1],[6976,2368,7,3,5,0,0,1,0],[5952,768,0,5,7,4,0,0,0],[5952,1792,11,0,7,3,0,0,0],[4944,832,10,0,7,5,1,1,1],[4944,848,10,7,5,2,0,1,0],[5520,4096,1,6,0,2,0,1,0],[5520,4224,9,11,6,3,0,0,1],[5456,5120,0,5,2,11,0,0,0],[5456,5184,7,9,0,1,0,0,0],[4436,4112,9,10,1,11,1,0,0],[4436,4176,9,7,1,5,0,0,1],[4884,4116,10,11,7,0,1,1,1],[4884,4628,3,1,7,6,1,0,1],[6412,4352,6,10,7,5,0,1,1],[6412,4356,9,6,10,7,1,0,0],[7432,6400,6,5,7,0,0,1,1],[7432,7424,2,4,0,9,1,1,0],[4393,4360,7,6,10,1,0,1,0],[4393,4361,1,6,11,9,0,1,0],[4408,4392,2,11,10,1,1,0,1],[4408,4408,6,9,11,1,1,1,0]];
const pop = m => { let n=0; for (;m;m&=m-1) ++n; return n; };
const base = new Uint8Array(8192).fill(255);
for(const [fixed,value,a,b,c,d,s,u,v] of leaves) for(let x=0;x<8192;x++) if((x&fixed)===value){
    assert.equal(base[x],255);
    const p=x>>a&1, q=(x>>b&1)^s;
    base[x]=(pop(x)&1)^p^((p^q)?((x>>d&1)^v):((x>>c&1)^u));
}
assert(base.every(x=>x<2));
const perm=[7,1,8,12,4,0,3,9,2,6,11,5,10], translate=5077;
assert.equal(new Set(perm).size,13);
const h=Uint8Array.from({length:16384},(_,x)=>{
    if(x<8192)return base[x];
    let z=translate;
    for(let i=0;i<13;i++)z^=(x>>i&1)<<perm[i];
    return base[z];
});
const f=Uint8Array.from({length:32768},(_,x)=>h[x&16383]^(x>>14));
const w=Int32Array.from(f,b=>1-2*b);
for(let k=1;k<w.length;k*=2)for(let i=0;i<w.length;i+=2*k)
  for(let j=i;j<i+k;j++){const a=w[j], b=w[j+k]; w[j]=a+b;w[j+k]=a-b;}
assert.equal(Math.min(...[...w.keys()].filter(i=>w[i]).map(pop)),7);
const low=[...h.keys()].filter(i=>pop(i)<=6);
const high=[...h.keys()].filter(i=>pop(i)>=8);
assert.equal(low.length,6476);assert.equal(high.length,6476);
const pivot=new Map();
for(const t of high){
    const bits=[];for(let b=1;b<=t;b*=2)if(t&b)bits.push(b);
    const sz=1<<bits.length, subs=new Uint16Array(sz), z=new Uint8Array(sz);
    z[0]=h[0];
    for(let k=1;k<sz;k++){const b=k&-k;subs[k]=subs[k^b]^bits[31-Math.clz32(b)];z[k]=h[subs[k]];}
    for(let b=1;b<sz;b*=2)for(let i=0;i<sz;i+=2*b)for(let j=i;j<i+b;j++)z[j]^=z[j+b];
    let row=0n, col=0n;
    // Bitset positions are ordinary monomial masks; gaps are harmless.
    for(let k=0;k<sz;k++)if(z[k] && pop(subs[k])<=6){col=1n<<BigInt(subs[k]);row|=col;}
    while(row){const p=row&-row;if(!pivot.has(p)){pivot.set(p,row);break;}row^=pivot.get(p);}
}
assert.equal(pivot.size,6476);
console.log("15 inputs; minimum nonzero Walsh weight 7; quotient rank 6476.");
