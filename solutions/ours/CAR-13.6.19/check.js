// Finite graph and direct derivative checks for a mathematical witness.
const assert = require('node:assert/strict');
const table = '024d0e050adc42a7037f87047c33e92e0fd9301916843822c29c756ff9490a89';
const H = [...table].map(x => parseInt(x,16));
const F = '000000080004283400200a251a3c3e07000213190107322c042e1d381f3320130010071f02162d2106360b341e283d14081a1c060b1d3f310a301421132f2b08'.match(/../g).map(x => parseInt(x,16));
const basis = [224,2107,1,6,8,16,2,32,64,256,512,1024];
// Compute the coordinates of a vector in the new ordered basis.
function expand(bits) { return basis.reduce((s,v,i)=>s^((bits>>i&1)?v:0),0); }
const coords=new Map();
for(let i=0;i<4096;i++) coords.set(expand(i),i);
assert.equal(coords.size,4096);
const D=new Set();
for(let x=0;x<64;x++)for(let y=x+1;y<64;y++){
  const z=((x^y)<<6)|(F[x]^F[y]); assert(!D.has(z)); D.add(z);
}
const diff=Array(1024).fill(0);
for(const z of D){
  const k=coords.get(z); assert(k>>6); diff[k>>2]++;
}
assert.equal(Math.max(...diff),3);
const graph=Array(64);
for(let x=0;x<64;x++){
  const k=coords.get((x<<6)|F[x]); assert.equal(graph[k>>6],undefined);
  graph[k>>6]=(k>>2)&15;
}
assert.deepEqual(graph,H);
const hist=Array(7).fill(0);
for(let a=1;a<64;a++)for(let b=0;b<16;b++){
  let d=0;
  for(let x=0;x<64;x++)d+=Number((H[x]^H[x^a])===b);
  assert(d>=2&&d<=6&&d%2===0);
  assert.equal(d,2*diff[(a<<4)|b]); hist[d]++;
}
assert.deepEqual(hist,[0,0,288,0,432,0,288]);
assert.deepEqual(H.map((_,x)=>x).filter(x=>H[x]===H[x^4]),[0,4,35,39,59,63]);
console.log({distribution:hist,witness:[4,0,[0,4,35,39,59,63]]});
