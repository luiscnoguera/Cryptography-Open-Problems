"use strict";
// Pure finite-field and Walsh certificate; run with Node.js.
const cases=[
 {n:13,poly:8219,from:1787,to:4097,x:6621,y:2811,basis:[1,3,28,84,111,121,169,187,256,534,1024,2048,4156]},
 {n:15,poly:32771,from:6711,to:16485,x:8430,y:24558,basis:[6707,6885,7072,8960,9021,9030,13771,14144,16414,18043,20894,23809,26633,28288,31091]}
];
const pop=x=>{let k=0;for(;x;x&=x-1)k++;return k};
function check({n,poly,from,to,x,y,basis}){
 const q=1<<n,M=q-1,k=q/2,log=new Int32Array(q).fill(-1),xp=new Int32Array(2*M);
 let v=1;for(let j=0;j<M;j++){if(!v||log[v]!==-1)throw Error("nonprimitive presentation");log[v]=j;xp[j]=xp[j+M]=v; v<<=1;if(v&q)v^=poly}if(v!==1)throw Error("bad period");
 if(from>=k||to<k||xp[from]!==x||xp[to]!==y)throw Error("bad exchange");
 // For a block with power index rising in a chosen direction, evaluate
 // a single row coefficient by reducing z^j modulo the nodal polynomial.
 function coefficient(exponents,reverse,j,row){
   const d=exponents.length,P=new Int32Array(d+1);
   let h=0;P[0]=1;
   for(const e of exponents){const u=reverse?(M-e)%M:e;for(let i=h+1;i>=0;i--)P[i]=(i?P[i-1]:0)^(P[i]?xp[log[P[i]]+u]:0);h++;}
   const lP=Int32Array.from(P.slice(0,d),c=>log[c]);const R=P.slice(0,d);
   for(let t=d;t<j;t++){if(R[d-1]){const top=log[R[d-1]];for(let i=d-1;i>=0;i--)R[i]=(i?R[i-1]:0)^(lP[i]>=0?xp[lP[i]+top]:0);}else{for(let i=d-1;i>0;i--)R[i]=R[i-1];R[0]=0;}}
   return R[row]
 }
 const E=Array.from({length:M},(_,j)=>j).filter(j=>pop(j)<=(n-1)/2);
 const u=coefficient(E,false,to,from), w=coefficient(E.slice(1),true,M-1-from,M-1-to);
 if(u!==1||w!==1)throw Error("immunity certificate failed");
 const F=new Uint8Array(q);for(let j=0;j<k;j++)F[xp[j]]=1;F[x]=0;F[y]=1;
 const W=Int32Array.from(F,f=>1-2*f);
 for(let s=1;s<q;s*=2)for(let i=0;i<q;i+=2*s)for(let j=i;j<i+s;j++){const a=W[j],b=W[j+s];W[j]=a+b;W[j+s]=a-b;}
 if(W[0]!==0)throw Error("not balanced");
 const piv=new Int32Array(n);
 for(let b of basis){if(W[b]!==0)throw Error("nonzero Walsh mask");while(b){const i=31-Math.clz32(b);if(!piv[i]){piv[i]=b;break}b^=piv[i];}}
 if(!piv.every(Boolean))throw Error("dependent masks");
 return {n,certificate:[u,w],immunity:(n+1)/2,resilientAtLeast:1};
}

console.table(cases.map(check));
