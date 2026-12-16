"use strict";
function summary(f){const q=f.length,C=[];for(let a=1;a<q;a++){let x0=0;for(let x=0;x<q;x++)x0+=f[x]===f[x^a]?1:-1;C.push(x0)}const absoluteIndicator=Math.max(...C.map(Math.abs));return{n:Math.log2(q),absoluteIndicator,differentialUniformity:(q+absoluteIndicator)/2}}
const B=Array.from({length:32},(_,x)=>{const a=x&1,b=(x>>1)&1,c=(x>>2)&1,d=(x>>3)&1;return (x&16)?((a&d)^(b&(c^d))):((a&c)^(b&d));});
const hex="658f7f85bfb71951c9c03c2247e9c977";
const H=Array.from({length:128},(_,i)=>(parseInt(hex[i>>2],16)>>(i&3))&1);
const a=summary(B),b=summary(H);if(a.differentialUniformity!==20||b.differentialUniformity!==70)throw Error("wrong witness");
function quotient6(K){const signs=Array.from({length:16},(_,u)=>Array.from({length:16},(_,x)=>{let p=((x&1)*((x>>2)&1))^(((x>>1)&1)*((x>>3)&1));let z=u&x;while(z){z&=z-1;p^=1}return 1-2*p}));const R=signs.map(row=>{let s=Math.sign(row.reduce((a,b)=>a+b));return row.map(x=>x*s)});const r=new Int16Array(16),d=new Int8Array(16);let min=(K%2)?1:2;let cap=Math.min(4,Math.floor((K-4*min+min)/4));let nodes=0;function rec(i,left){nodes++;for(let u=0;u<16;u++)if(r[u]+left<min)return null;if(i===16)return left===0&&r[0]===8?Array.from(d):null;for(let v=Math.max(0,left-cap*(15-i));v<=Math.min(cap,left);v++){d[i]=v;for(let u=0;u<16;u++)r[u]+=v*R[u][i];const s=rec(i+1,left-v);for(let u=0;u<16;u++)r[u]-=v*R[u][i];if(s)return s}return null;}const w=rec(0,K);return {K,cap,nodes,w}}

const c=quotient6(14);if(c.w!==null)throw Error("unexpected quotient repair");
const flip=new Set([35,22,7,9,11,12,13,14,15]);
const f=Array.from({length:64},(_,x)=>1-2*((((x&1)*((x>>2)&1))^(((x>>1)&1)*((x>>3)&1)))^Number(flip.has(x))));
for(let s=1;s<64;s*=2)for(let i=0;i<64;i+=2*s)for(let j=i;j<i+s;j++){const x=f[j],y=f[j+s];f[j]=x+y;f[j+s]=x-y}
if(Math.max(...f.map(Math.abs))!==14)throw Error("wrong scalar threshold witness");

console.table([a,b,c]);
