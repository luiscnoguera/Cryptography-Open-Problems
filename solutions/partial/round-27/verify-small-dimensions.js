// Pure finite mathematics. Run: node verify-small-dimensions.js
"use strict";
const reps=["123","123 145","123 456","162 243 135","123 456 147","152 174 163 243","146 157 245 367","123 145 167","123 456 147 257 367","126 153 234 156 345 426","126 153 234 156 345 426 147"];
const N=128, pc=(x)=>{let j=0;while(x){x&=x-1;j++}return j};
const C=Array.from({length:N},(_,i)=>i).filter(i=>pc(i)===3),bit=1n<<35n;
const planes=[];for(let a=1;a<N;a++)for(let b=a+1;b<N;b++){let c=a^b;if(b<c)planes.push([a,b,c])}
function reduce(x,rows){for(let i=34;i>=0;i--)if(rows[i]&&(x&(1n<<BigInt(i))))x^=rows[i];return x}
function add(x,rows){x=reduce(x,rows);if(!x)return true;if(x===bit)return false;let i=(x&(bit-1n)).toString(2).length-1;rows[i]=x;return true}
function verify(rep){const mon=rep.split(" ").map(t=>127^Array.from(t).reduce((m,j)=>m|(1<<(Number(j)-1)),0));
 const f=Array.from({length:N},(_,x)=>mon.reduce((p,y)=>p^Number((x&y)===y),0));const clauses=[];
 for(const [a,b,c] of planes){const T=f.map((v,x)=>v^f[x^a]^f[x^b]^f[x^c]),forms=[];
 for(let x=1;x<N;x++){if(x>=Math.min(x^a,x^b,x^c))continue;let good=true;for(let j=1;j<N;j*=2)if(T[x^j]^T[x]^T[j]^T[0]){good=false;break}if(!good)continue;let row=T[x]^T[0]?bit:0n;
 for(let j=0;j<C.length;j++){const M=C[j];let val=0;for(const y of [0,a,b,c,x,x^a,x^b,x^c])val^=Number((M&y)===M);if(val)row^=1n<<BigInt(j)} forms.push(row)}clauses.push(forms)}
 let nodes=0;let rows=new Array(35).fill(0n);
 for(const c of clauses)if(c.length===1&&!add(c[0]^bit,rows))return {satisfiable:false,nodes,rank:rows.filter(Boolean).length};
 function search(rows,remaining){nodes++;let next=[],best=null;for(const c of remaining){const d=[...new Set(c.map(x=>reduce(x,rows)))];if(d.includes(bit))continue;const e=d.filter(x=>x!==0n);if(!e.length)return false;if(best===null||e.length<best.length)best=e;next.push(e)}
 if(best===null)return true;for(const f of best){const r=rows.slice();if(add(f^bit,r)&&search(r,next))return true}return false}
 return {satisfiable:search(rows,clauses),nodes,rank:rows.filter(Boolean).length}}
const rows=reps.map((r,i)=>i===0?{rep:r,method:"Pfaffian proof in the note"}:{rep:r,...verify(r)});
if(rows.some(x=>x.satisfiable))throw Error("surviving quartic normal form");
console.table(rows);

function make(n,poly){let N=1<<n;function mul(a,b){let x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&N)a^=poly}return x}function pow(x,k){let y=1;while(k){if(k&1)y=mul(y,x);x=mul(x,x);k>>=1}return y}const tr=Array.from({length:N},(_,x)=>{let s=0;for(let j=0;j<n;j++){s^=x;x=mul(x,x)}return s});const F=Array.from({length:N},(_,x)=>x?pow(x,N-2):0);return {N,n,mul,pow,tr,F}}
function searchGraphing(F){const N=F.length,L=N*N,n=Math.log2(N);const D=new Uint8Array(L);for(let x=0;x<N;x++)for(let y=x+1;y<N;y++)D[((x^y)*N)^(F[x]^F[y])]=1; const bad=new Uint8Array(L), Pop=[];for(let h=1;h<L;h++)if(!D[h]){let t=0;for(let u=0;u<L;u++)t+=D[u]&D[u^h];bad[h]=(t!==N*(N-2)/4);if(bad[h])Pop.push([h,t])}
const counts=[],wins=[],misses=[];const bases=[];function rec(W,last,m,hasBad){const dep=bases.length;counts[dep]=(counts[dep]||0)+1;if(dep===n){if(hasBad)misses.push(bases.slice());else wins.push(bases.slice());return} for(let p=last+1;p<=2*n-(n-dep);p++){for(let r=0;r<(1<<p);r++){if(r&m)continue;const v=(1<<p)|r;let good=true, b=hasBad;const U=[];for(const s of W){const h=s^v;if(D[h]){good=false;break}b||=!!bad[h];U.push(h)}if(good){bases.push(v);rec(W.concat(U),p,m|(1<<p),b);bases.pop()}}}} rec([0],-1,0,false);return{counts,good:wins.length,bad:misses.length,first:misses[0],badentries:Pop.length}}

const a=make(5,37), summary=[];for(let e=1;e<a.N-1;e++){const F=Array.from({length:a.N},(_,x)=>a.pow(x,e));let isAPN=true;for(let h=1;h<a.N;h++){const outputs=new Set();for(let x=0;x<a.N;x++)if(x<(x^h)){const b=F[x]^F[x^h];if(outputs.has(b)){isAPN=false;break}outputs.add(b)}if(!isAPN)break}if(isAPN)summary.push({exponent:e,...searchGraphing(F)})}
if(summary.length!==25||summary.some(x=>x.bad||!x.good))throw Error("unexpected graphing-complement result");
console.table(summary.map(({exponent,good,bad})=>({exponent,good,bad})));
