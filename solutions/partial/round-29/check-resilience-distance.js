// Node.js. Exact arithmetic on Boolean truth tables.
function cf(n,poly){const N=1<<n,mask=N-1;let x=1;const F=new Uint8Array(N),seen=new Uint8Array(N);for(let i=0;i<N-1;i++){if(seen[x])return null;seen[x]=1;if(i<N/2)F[x]=1;x<<=1;if(x&N)x^=poly}if(x!==1)return null;const W=Int32Array.from(F,x=>1-2*x);for(let k=1;k<N;k*=2)for(let j=0;j<N;j+=2*k)for(let i=j;i<j+k;i++){const v=W[i],w=W[i+k];W[i]=v+w;W[i+k]=v-w}let zero=[];for(let x=1;x<N;x++)if(W[x]===0)zero.push(x);const p=new Int32Array(n),basis=[];for(const x of zero){let v=x;while(v){const j=31-Math.clz32(v);if(!p[j]){p[j]=v;basis.push(x);break}v^=p[j]}}return{n,poly,zero,basis,W,F}}
function test(n,poly,H,limit){
 const s=cf(n,poly),N=1<<n;if(!s)throw Error("bad generator");
 const v=[];for(let x=1;x<N;x++)if(Math.abs(s.W[x])<=2*H)v.push(x);const d=v.length,words=Math.ceil(d/32);
 const adj=v.map(x=>Uint32Array.from({length:words},(_,i)=>{let r=0;for(let j=32*i;j<Math.min(d,32*i+32);j++)if(v[j]!==x&&Math.abs(s.W[x^v[j]])<=2*H)r|=1<<(j&31);return r}));
 const P=new Uint32Array(words);for(let i=0;i<d;i++)P[i>>>5]|=1<<(i&31);
 const stk=[];let nodes=0,result=null;function rec(P,basis,r){
 if(++nodes>limit)return null;
 const order=[],colour=[],Q=P.slice();
 let c=0,j=0;
 while(true){
  while(j<words&&!Q[j])j++;if(j===words)break;
  c++;const free=Q.slice();
  for(let w=j;w<words;w++)while(free[w]){
   const k=31-Math.clz32(free[w]&-free[w]),z=32*w+k;order.push(z);colour.push(c);
   Q[w]&=~(1<<k);
   for(let u=w;u<words;u++)free[u]&=~adj[z][u];
   free[w]&=~(1<<k);
  }
  
 }
 for(let i=order.length-1;i>=0;i--){if(colour[i]+r<n)return false;const y=order[i],m=v[y];let b=m;
   while(b){const j=31-Math.clz32(b);if(!basis[j])break;b^=basis[j];}
   if(b){const j=31-Math.clz32(b);basis[j]=b;stk.push(m);
    if(r+1===n){result=stk.slice();return true}
    const Q=Uint32Array.from(P,(p,t)=>p&adj[y][t]);const ok=rec(Q,basis,r+1);
    stk.pop();basis[j]=0;if(ok!==false)return ok;}
   P[y>>>5]&=~(1<<(y&31));
 }
 return false
 }
 const status=rec(P,new Int32Array(n),0);return {n,poly,H,vertices:d,required:n,nodes,status,result};
}
const cases=[test(13,8219,14,300000),test(15,32771,32,300000)];
if(cases.some(r=>r.status!==false))throw Error("unverified exclusion");
console.table(cases);
