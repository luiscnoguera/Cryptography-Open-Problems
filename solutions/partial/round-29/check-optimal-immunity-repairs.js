"use strict";
 const pc=x=>{let s=0;for(;x;x&=x-1)s++;return s};
function verifyRepair(n,poly,D){
 const q=1<<n,M=q-1,k=q/2,xp=new Int32Array(2*M),log=new Int32Array(q).fill(-1);
 for(let j=0,x=1;j<M;j++){if(!x||log[x]>=0)throw Error("generator");log[x]=j;xp[j]=xp[j+M]=x;x<<=1;if(x&q)x^=poly;}
 const E=Array.from({length:M},(_,i)=>i).filter(i=>pc(i)<=(n-1)/2);
 function build(E,neg){
  const d=E.length,words=Math.ceil(d/32),P=new Int32Array(d+1);P[0]=1;let h=0;
  for(const e of E){const u=neg?(M-e)%M:e;for(let i=h+1;i>=0;i--)P[i]=(i?P[i-1]:0)^(P[i]?xp[log[P[i]]+u]:0);h++;}
  const lp=Int32Array.from(P.slice(0,d),c=>log[c]); const v=P.slice(0,d),tab=new Uint32Array((M-d)*words);
  for(let j=d;j<M;j++){for(let i=0;i<d;i++){if(v[i]){if(v[i]!==1)throw Error("Boolean coefficient expected");tab[(j-d)*words+(i>>>5)]|=1<<(i&31);}}
    let z=log[v[d-1]];if(z<0){for(let i=d-1;i>0;i--)v[i]=v[i-1];v[0]=0;}else for(let i=d-1;i>=0;i--)v[i]=(i?v[i-1]:0)^(lp[i]>=0?xp[lp[i]+z]:0);
  }
  return (e,j)=> (tab[(e-d)*words+(j>>>5)]>>>(j&31))&1
 }
 const A=build(E,false),B=build(E.slice(1),true);
 const F=Uint8Array.from(log,j=>Number(j>=0&&j<k));

 function nonsing(rows,m){let p=new Uint32Array(m);for(let r of rows){while(r){let j=31-Math.clz32(r);if(!p[j]){p[j]=r;break}r^=p[j]}if(!r)return false;}return true;}
 function immune(D){const I=D.filter(x=>F[x]),O=D.filter(x=>!F[x]);if(I.length!==O.length)return false; const d=I.length;
  if(!nonsing(O.map(y=>I.reduce((s,x,j)=>s|(A(log[y],log[x])<<j),0)),d))return false;
  function b(x,y){ // x is an inserted nonzero point, y is a removed point.
   if(!y){let s=1;for(let j=0;j<k-1;j++)s^=B(M-1-log[x],j);return s;}
   return B(M-1-log[x],M-1-log[y]);
  }
  return nonsing(I.map(x=>O.reduce((s,y,j)=>s|(b(x,y)<<j),0)),d)
 }

 if(new Set(D).size!==n+1||D.some(x=>!x)||!immune(D))throw Error('repair rank failed');
 for(const x of D)F[x]^=1;
 const weight=F.reduce((a,b)=>a+b,0);
 for(let s=1;s<q;s*=2)for(let i=0;i<q;i++)if(i&s)F[i]^=F[i^s];
 let deg=0;for(let i=0;i<q;i++)if(F[i])deg=Math.max(deg,pc(i));
 if(weight!==k||deg!==n-3)throw Error('repair failed');
 return {n,swaps:D.length/2,degree:deg,balanced:true,immunity:(n+1)/2}
}
const cases=[
 [13,8219,[3872,1909,7631,1795,4226,7971,7037,4284,3065,5987,5721,11,7217,4902]],
 [15,32771,[30293,22768,31916,16643,24147,9752,11765,23719,12415,7777,10488,13659,7178,32357,19393,32512]]
];

console.table(cases.map(a=>verifyRepair(...a)));
