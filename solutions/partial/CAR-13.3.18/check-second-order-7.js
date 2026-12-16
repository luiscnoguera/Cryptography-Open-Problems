// Exact finite check for the rank cases of second-order bentness on F_2^7.
// Usage: node check-second-order-7.js
const reps = [
  "123","125 134","126 135 234","126 345","135 146 235 236 245",
  "127 136 145","127 136 145 234","123 247 356",
  "125 134 135 167 247 357","127 146 236 345","147 156 237 246 345",
];
const n=7, N=128;
const pop=x=>x ? 1+pop(x&(x-1)) : 0;
const mono=s=>[...s].reduce((a,b)=>a | (1<<(Number(b)-1)),0);
const cubic=Array.from({length:N},(_,i)=>i).filter(x=>pop(x)===3);
const cubicMask=Array.from({length:N},(_,x)=>cubic.reduce(
  (a,m,j)=>a | (BigInt((x&m)===m)<<BigInt(j)),0n));
const sig=(f,a,b,r)=>f[0]^f[a]^f[b]^f[a^b]^f[r]^f[a^r]^f[b^r]^f[a^b^r];
const pairs=[];
for(let a=1;a<N;a++) for(let b=a+1;b<N;b++) if(b<(a^b)) pairs.push([a,b]);
function add(B,r){
  while(r>>1n){
    const p=r.toString(2).length-1;
    if(!B[p]) { B[p]=r; return true; }
    r^=B[p];
  }
  return r===0n;
}
let solved=0;
for(let idx=2;idx<=reps.length;idx++){
  const masks=reps[idx-1].split(" ").map(s=>127^mono(s));
  const f=Array.from({length:N},(_,x)=>masks.reduce((a,b)=>a^Number((x&b)===b),0));
  const B=[], clauses=[];
  let bad=false;
  for(const [a,b] of pairs){
    const q=Array.from({length:N},(_,r)=>sig(f,a,b,r));
    const R=[];
    for(let r=0;r<N;r++){
      let ok=true;
      for(let e=1;e<N;e<<=1) if((q[r]^q[e]^q[r^e])!==0){ok=false;break;}
      if(ok) R.push(r);
    }
    const span=new Set([0,a,b,a^b]), rows=[];
    for(const r of R) if(!span.has(r)){
      rows.push((sig(cubicMask,a,b,r)<<1n)|BigInt(q[r]));
      for(const x of [...span]) span.add(x^r);
    }
    if(rows.length===1){ if(!add(B,rows[0]^1n)) bad=true; }
    else clauses.push(rows);
  }
  const rank=B.filter(Boolean).length;
  if(!bad){
    const axes=Array.from({length:35},(_,i)=>i+1).filter(i=>!B[i]);
    if(axes.length>20) throw Error("unexpected residual size");
    function residue(w){
      for(let j=35;j>=1;j--) if(B[j]&&((w>>BigInt(j))&1n)) w^=B[j];
      return w;
    }
    function word(w){return axes.reduce((a,j,i)=>a|((Number(w>>BigInt(j)&1n))<<(i+1)),Number(w&1n));}
    const normal=clauses.map(row=>row.map(w=>word(residue(w))))
                          .filter(row=>!row.includes(1));
    let good=0;
    for(let key=0;key<1<<axes.length;key++){
      const assignment=(key<<1)|1;
      if(normal.every(row=>row.some(w=>(pop(w&assignment)&1)===1))) good++;
    }
    if(good!==0) throw Error("candidate survived: "+idx);
    console.log(idx,rank,"no residual solution among "+(1<<axes.length)+" free assignments");
  }else console.log(idx,rank,"inconsistent linear equations");
  solved++;
}
if(solved!==10||pairs.length!==2667) throw Error("incomplete coverage");
