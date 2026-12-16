"use strict";
const pc=x=>{let p=0;while(x){x&=x-1;p++}return p};
const nCases=[[3,11],[4,19],[5,37],[6,67],[7,131],[8,285],[9,529],[10,1033],[11,2053],[12,4179],[13,8219],[15,32771],[17,131081]];
function checkDegreeDrop(n,poly){
 const q=1<<n,F=new Uint8Array(q),seen=new Uint8Array(q),M=new Int32Array(n);
 let u=1;for(let j=0;j<q-1;j++){if(!u||seen[u])throw Error('field generator');seen[u]=1;if(j<q/2){F[u]=1;for(let i=0;i<n;i++)if((u>>>i)&1)M[i]^=u}u<<=1;if(u&q)u^=poly;}if(u!==1)throw Error('period');
 function apply(x){let y=0;for(let i=0;i<n;i++)if((x>>>i)&1)y^=M[i];return y}
 function pair(x,y){return pc(apply(x)&y)&1}
 let V=Array.from({length:n},(_,i)=>1<<i),U=[];
 while(V.length){
   const k=V.findIndex(x=>pair(x,x));
   if(k>=0){const [x]=V.splice(k,1);U.push(x);V=V.map(y=>pair(x,y)?x^y:y);}
   else {const x=V.shift(),i=V.findIndex(y=>pair(x,y));if(i<0||!U.length)throw Error('singular or alternating');
     const [y]=V.splice(i,1),z=U.pop();U.push(z^x,z^y,z^x^y);
     V=V.map(v=>v^(pair(v,y)?x:0)^(pair(v,x)?y:0));
   }
 }
 const Delta=U.map(apply);if(n&1)Delta.push(0);
 if(new Set(Delta).size!==Delta.length)throw Error('repeated point');
 const w0=q/2;for(const x of Delta)F[x]^=1;
 const weight=F.reduce((s,x)=>s+x,0);
 for(let k=1;k<q;k*=2)for(let x=0;x<q;x++)if(x&k)F[x]^=F[x^k];
 let d=0;for(let x=0;x<q;x++)if(F[x])d=Math.max(d,pc(x));
 if(d>n-3||Delta.length!==2*Math.ceil(n/2))throw Error('failed distance witness');
 return {n,changes:Delta.length,degree:d,weightChange:weight-w0,Delta}
}

console.table(nCases.map(([n,p])=>{const {Delta,...r}=checkDegreeDrop(n,p);return r;}));
