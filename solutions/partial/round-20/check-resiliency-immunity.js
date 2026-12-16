'use strict';
const support5=[0,3,5,6,7,9,13,14,16,17,18,26,27,28,29,30];
const support6=[0,1,2,3,5,6,9,10,15,16,17,21,23,25,27,28,32,34,38,44,45,46,47,51,52,54,57,58,59,60,61,62];
const hex9="4df6e3066a1281fd56a2a695695dd92a8b4c74e2f1a31e1d1b59b09fa4bc4f6030a91e7997cdfc026fc8943da1631ad6f817479a0d78a2e5e0378fc05e86716b";
const hex11="788dc463135bf1b492b6538cae65a56a68ca5be5b5118e1ed2e93d4583e94b1aa7b41bb6cc58264b4d43ac797a895696573a9806a6e569e92d19e2b6543eb4d157c28a33ec1a9e8d8f963f66417460d9996a956d366f60b03c3128d2cd85f63e283df5c813ed9952f069c01db6a31fa6c5656a36aa9057c763ce9bc95a5a8529e35e2da56c268c391c15f6aa93a9595c9a073a9247fc69f03d66c037ec5043eb0b90d64cb4eb73c3f2f909934956a96664f9d17d9903960ec6862fc833aebc1574d283d592a9675a6869589a9fe6a315a5956ea152ca3d4d2d9bd6cc9236e10ba71e683e5d6168a5878e77615825acdaa95a598ace3592b6d270253739cd4ef0";

function check(n,f,e,k){
 const N=1<<n, pop=x=>{let c=0;for(;x;x&=x-1)c++;return c;};
 const w=f.map(x=>1-2*x), anf=f.slice();
 for(let s=1;s<N;s*=2) for(let i=0;i<N;i+=2*s) for(let j=i;j<i+s;j++){
   const a=w[j],b=w[j+s];w[j]=a+b;w[j+s]=a-b;
   anf[j+s]^=anf[j];
 }
 const res=Math.min(...w.flatMap((x,i)=>x?[pop(i)-1]:[]));
 const deg=Math.max(...anf.flatMap((x,i)=>x?[pop(i)]:[]));
 const masks=Array.from({length:N},(_,x)=>x).filter(x=>pop(x)<e);
 const bits=Array(N).fill(0n);masks.forEach((x,j)=>bits[x]=1n<<BigInt(j));
 const lowPivotRank=rows=>{
   const base=new Map();
   for(let row of rows)while(row){
     const lsb=row & -row;
     if(!base.has(lsb)){base.set(lsb,row);break;}
     row^=base.get(lsb);
   }
   return base.size;
 };
 const groups=[[],[]];
 for(let x=0;x<N;x++){
   let row=1n;
   for(let z=x;z;z=(z-1)&x)row|=bits[z];
   groups[f[x]].push(row);
 }
 const ranks=groups.map(lowPivotRank);
 if(res!==k||deg!==e||ranks.some(r=>r!==masks.length))throw Error('failed check for dimension '+n);
 const linearStructures=Array.from({length:N-1},(_,i)=>i+1)
   .filter(a=>f.every((v,x)=>(v^f[x^a])===(f[0]^f[a]))).length;
 console.log({n,res,deg,ranks,linearStructures});
}
const table=(n,h)=>Array.from({length:1<<n},(_,i)=>(parseInt(h[i>>2],16)>>(i&3))&1);
check(5,Array.from({length:32},(_,i)=>Number(support5.includes(i))),3,1);
check(7,Array.from({length:128},(_,i)=>Number(support6.includes(i&63))^(i>>6)),4,2);
check(9,table(9,hex9),5,3);
check(11,table(11,hex11),6,4);
