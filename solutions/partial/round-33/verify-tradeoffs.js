"use strict";
const assert=require("node:assert/strict");
const pop=x=>{let t=0;for(;x;x&=x-1)t++;return t;};
const range=n=>Array.from({length:n},(_,x)=>x);

function walsh(f){
 const w=Int32Array.from(f,x=>1-2*x);
 for(let b=1;b<w.length;b*=2)for(let i=0;i<w.length;i+=2*b)for(let j=i;j<i+b;j++){
   const x=w[j],y=w[j+b];w[j]=x+y;w[j+b]=x-y;
 }
 return w;
}

const leaves13=[[4960,0,1,4,7,10,1,0,1],[4960,32,1,3,7,0,1,0,0],[5056,64,11,2,3,0,0,1,0],[5056,192,5,3,10,4,1,1,1],[6928,512,5,1,7,0,1,1,1],[6928,2560,1,2,3,0,0,1,1],[6928,528,0,2,6,7,0,0,1],[6928,2576,6,3,1,5,0,1,0],[4944,256,1,3,7,2,0,1,1],[4944,272,7,0,1,10,0,0,1],[6976,320,10,5,2,7,0,0,1],[6976,2368,7,3,5,0,0,1,0],[5952,768,0,5,7,4,0,0,0],[5952,1792,11,0,7,3,0,0,0],[4944,832,10,0,7,5,1,1,1],[4944,848,10,7,5,2,0,1,0],[5520,4096,1,6,0,2,0,1,0],[5520,4224,9,11,6,3,0,0,1],[5456,5120,0,5,2,11,0,0,0],[5456,5184,7,9,0,1,0,0,0],[4436,4112,9,10,1,11,1,0,0],[4436,4176,9,7,1,5,0,0,1],[4884,4116,10,11,7,0,1,1,1],[4884,4628,3,1,7,6,1,0,1],[6412,4352,6,10,7,5,0,1,1],[6412,4356,9,6,10,7,1,0,0],[7432,6400,6,5,7,0,0,1,1],[7432,7424,2,4,0,9,1,1,0],[4393,4360,7,6,10,1,0,1,0],[4393,4361,1,6,11,9,0,1,0],[4408,4392,2,11,10,1,1,0,1],[4408,4408,6,9,11,1,1,1,0]];
function treeCertificate(n,e,leaves){
 const N=1<<n,f=new Uint8Array(N).fill(255);
 for(const [fixed,value,a,b,c,d,s,u,v] of leaves){
  assert.equal(pop(fixed),e-2);
  assert.equal(value&fixed,value);
  const local=[a,b,c,d];
  assert.equal(new Set(local).size,4);
  assert(local.every(i=>i<n&&!(fixed&(1<<i))));
  assert([s,u,v].every(x=>x===0||x===1));
  const free=(N-1)^fixed;
  for(let k=free;;k=(k-1)&free){
   const x=value|k,p=(x>>a)&1,q=(x>>b)&1;
   assert.equal(f[x],255);
   f[x]=(pop(x)&1)^((p^q^s)?(p^((x>>d)&1)^v):(p^((x>>c)&1)^u));
   if(k===0)break;
  }
 }
 assert(f.every(x=>x<=1));
 const w=walsh(f);
 let minimum=n;for(let x=0;x<N;x++)if(w[x])minimum=Math.min(minimum,pop(x));
 assert.equal(minimum,e-1);
 const anf=f.slice();
 for(let b=1;b<N;b*=2)for(let x=0;x<N;x++)if(x&b)anf[x]^=anf[x^b];
 let degree=0;for(let x=0;x<N;x++)if(anf[x])degree=Math.max(degree,pop(x));
 assert.equal(degree,e);
 const masks=range(N).filter(x=>pop(x)<e), unit=Array(N).fill(0n);
 masks.forEach((x,i)=>unit[x]=1n<<BigInt(i));
 const rank=(part)=>{
  const basis=new Map();
  for(let x=0;x<N;x++)if(f[x]===part){
   let row=unit[0];
   for(let y=x;y;y=(y-1)&x)row^=unit[y];
   while(row){
    const p=row&-row;
    if(basis.has(p))row^=basis.get(p);else{basis.set(p,row);break;}
   }
  }
  return basis.size;
 };
 const ranks=[rank(0),rank(1)];
 assert.deepEqual(ranks,[masks.length,masks.length]);
 console.log(JSON.stringify({n,resiliency:minimum-1,immunity:e,degree,ranks}));
}

const swaps=[{"n":17,"poly":131081,"z":130564,"viable":16258,"best":{"j":56244,"l":65536,"x":130048,"y":516,"basis":[826,1212,1506,1907,2414,2425,3012,3305,3550,3814,4289,4829,4850,8536,16920,32974,65912]}},{"n":19,"poly":524327,"z":175094,"viable":65380,"best":{"j":81854,"l":262155,"x":170882,"y":12404,"basis":[871,1461,3186,5401,7027,8544,9935,10802,11226,12533,13043,13357,14799,16172,17088,33583,65788,132828,263468]}}];
function oneSwap({n,poly,best:{j,l,x,y,basis}}){
 const N=1<<n,m=N/2,M=N-1,log=new Int32Array(N).fill(-1),powers=new Int32Array(2*M);
 let a=1; for(let i=0;i<M;i++){
  assert(a!==0&&log[a]<0);
  log[a]=i;powers[i]=powers[i+M]=a;a<<=1;if(a&N)a^=poly;
 }
 assert.equal(a,1);assert(j<m&&l>=m);
 assert.equal(powers[j],x);assert.equal(powers[l],y);
 function polynomial(reverse){
  let P=1n,degree=0;
  const seen=new Uint8Array(M);
  for(let i=reverse?1:0;i<M;i++)if(!seen[i]&&pop(i)<=(n-1)/2){
   let orbit=[],v=i;
   do{orbit.push(reverse?(M-v)%M:v);seen[v]=1;v=2*v%M;}while(v!==i);
   let coeff=[1];
   for(const h of orbit){
    const Q=Array(coeff.length+1).fill(0);
    coeff.forEach((c,b)=>{Q[b+1]^=c;if(c)Q[b]^=powers[log[c]+h];});
    coeff=Q;
   }
   assert(coeff.every(x=>x===0||x===1));
   P=coeff.reduce((p,c,i)=>c?p^(P<<BigInt(i)):p,0n);
   degree+=orbit.length;
  }
  assert.equal(degree,m-Number(reverse));
  return {P,degree};
 }
 function coefficient({P,degree},power,which){
  const lead=1n<<BigInt(degree), near=lead>>1n;
  let x=P^lead;
  for(let i=degree;i<power;i++)x=(x<<1n)^(x&near?P:0n);
  return Number((x>>BigInt(which))&1n);
 }
 const f=new Uint8Array(N); for(let k=0;k<m;k++)f[powers[k]]=1;
 f[x]=0;f[y]=1;
 const w=walsh(f),pivot=new Uint32Array(n);
 assert.equal(w[0],0);
 assert.equal(basis.length,n);
 for(let u of basis){
  assert.equal(w[u],0);
  while(u){
   const k=31-Math.clz32(u);if(pivot[k])u^=pivot[k];else{pivot[k]=u;break;}
  }
  assert(u!==0);
 }
 const coeff=[coefficient(polynomial(false),l,j),coefficient(polynomial(true),M-1-j,M-1-l)];
 assert.deepEqual(coeff,[1,1]);
 console.log(JSON.stringify({n,resiliencyAtLeast:1,immunity:(n+1)/2,rowCoefficients:coeff,basisRank:basis.length}));
}
treeCertificate(13,7,leaves13);
for(const x of swaps)oneSwap(x);
