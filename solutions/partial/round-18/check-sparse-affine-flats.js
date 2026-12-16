'use strict';
// Exhaustive Walsh and affine-flat check for Corollary in ROUND-18.md.

function run(){
const reps=["","123","123 145","123 456","123 245 346","123 145 246 356 456"];
const pop=x=>x===0?0:1+pop(x&(x-1));
const mono=s=>[...s].reduce((a,b)=>a|(1<<(Number(b)-1)),0);
const pairs=Array.from({length:64},(_,i)=>i).filter(x=>pop(x)===2);
const qm=Array.from({length:64},(_,x)=>pairs.reduce((r,j,i)=>r|(((x&j)===j?1:0)<<i),0));
const p=Array.from({length:32768},(_,i)=>pop(i)&1);
const dots=Array.from({length:64},(_,i)=>Array.from({length:64},(_,j)=>p[i&j]));
const flats=[];
for(let a=1;a<64;a++)for(let b=a+1;b<64;b++)if(b<(a^b)){
 const fibers=[[],[],[],[]];
 for(let x=0;x<64;x++)fibers[dots[a][x]+2*dots[b][x]].push(x);
 for(const xs of fibers){
  const x0=xs[0],basis=[],map=[x0],seen=new Set(map);
  for(const x of xs)if(!seen.has(x)){let v=x^x0;basis.push(v);
   for(const z of [...map]){map.push(z^v);seen.add(z^v);}
  }
  if(basis.length!==4||map.length!==16)throw Error('bad flat');
  flats.push(map);
 }
}
if(flats.length!==2604)throw Error('flat count');
const W=new Int16Array(64), f=new Uint8Array(64);
const out=[];
for(const rep of reps){
 const terms=rep?rep.split(" ").map(mono):[];
 const cubic=Array.from({length:64},(_,x)=>terms.reduce((v,m)=>v^Number((x&m)===m),0));
 let plateaued=0,witnessed=0;
 for(let q=0;q<32768;q++){
  for(let x=0;x<64;x++){ f[x]=cubic[x]^p[q&qm[x]];W[x]=1-2*f[x];}
  for(let j=1;j<64;j*=2)for(let k=0;k<64;k+=2*j)for(let m=k;m<k+j;m++){let u=W[m],v=W[m+j];W[m]=u+v;W[m+j]=u-v;}
  let count=0,bad=false;
  for(const w of W)if(w){if(Math.abs(w)!==16){bad=true;break;}count++;}
  if(bad||count!==16)continue;
  plateaued++;
  for(const xs of flats){
   const c=f[xs[0]],a=(c^f[xs[1]])|((c^f[xs[2]])<<1)|((c^f[xs[4]])<<2)|((c^f[xs[8]])<<3);
   let good=true;for(let i=0;i<16;i++)if(f[xs[i]]!==(c^p[i&a])){good=false;break;}
   if(good){witnessed++;break;}
  }
  if(plateaued!==witnessed)throw Error('no affine 4-flat '+rep+' '+q);
 }
 out.push({rep,plateaued,witnessed});
}
return out;
}

const results=run();
const expected=[18228,2352,512,0,448,0];
if(results.some((r,i)=>r.plateaued!==expected[i]||r.witnessed!==expected[i])) throw Error('Unexpected count');
console.table(results);
