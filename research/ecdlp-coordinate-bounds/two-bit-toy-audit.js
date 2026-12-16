// Finite toy curves only; no claim about deployable groups.
function audit(){
 const cases=[];
 const primes=[29,43,59,83,101,127,149,181,211,257,307,401,503];
 for(const p of primes){
  const mod=x=>((x%p)+p)%p, inv=[0],sq=Array.from({length:p},()=>[]);
  for(let x=0;x<p;x++)sq[mod(x*x)].push(x);
  for(let x=1;x<p;x++)for(let y=1;y<p;y++)if(mod(x*y)===1){inv[x]=y;break;}
  const isprime=n=>{if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true};
  let curve;
  outer:for(let A=0;A<10;A++)for(let B=1;B<p;B++){
   if(!mod(4*A**3+27*B**2))continue;
   const v=Array.from({length:p},(_,x)=>mod(x**3+A*x+B)),N=1+v.reduce((a,z)=>a+sq[z].length,0);
   if(!isprime(N)||N===p)continue;
   const x=v.findIndex(z=>sq[z].length);curve={A,B,N,P:[x,sq[v[x]][0]]};break outer;
  }
  if(!curve)continue;
  const {A,B,N,P}=curve;
  function add(U,V){
   if(!U)return V;if(!V)return U;const [x,y]=U,[u,v]=V;
   if(x===u&&mod(y+v)===0)return null;
   const m=mod(x===u?(3*x*x+A)*inv[mod(2*y)]:(v-y)*inv[mod(u-x)]);
   const w=mod(m*m-x-u);return [w,mod(m*(x-w)-y)];
  }
  const points=[null];for(let a=1;a<N;a++)points.push(add(points[a-1],P));
  if(add(points[N-1],P)!==null)throw Error("wrong subgroup order");
  const bit=Int8Array.from(points,Q=>!Q||Q[0]%2===0?1:-1);
  const pf=new Int32Array(N+1),pg=new Int32Array(N+1),pfG=new Int32Array(N+1);
  for(let a=0;a<N;a++)pf[a+1]=pf[a]+(a%2?-1:1)*bit[a];
  let maxMixed=0,maxSuccessCount=0, enumerated=0, sampleChecks=0;
  for(let m=1;m<N;m++)for(let s=1;s<N;s++){
   let z=s;
   for(let a=0;a<N;a++){
    const e=a%2?-1:1, b=bit[z];
    pg[a+1]=pg[a]+e*b;
    pfG[a+1]=pfG[a]+e*bit[a]*b;
    z+=m;if(z>=N)z-=N;
   }
   for(let c=0;c<N;c++){
    const j=N-c, e=c%2?-1:1;
    const f=e*(2*pf[j]-pf[N]),g=e*(2*pg[j]-pg[N]),fg=e*(2*pfG[j]-pfG[N]);
    if(c===Math.floor(N/3)&&m===2&&s<5){
      let C=0,x=s;for(let a=0;a<N;a++){C+=((a+c)%N%2?-1:1)*bit[a]*bit[x];x=(x+m)%N;}
      if(C!==fg)throw Error("prefix/direct mismatch");sampleChecks++;
    }
    const abs4=Math.abs(1+f+g+fg)+Math.abs(1+f-g-fg)+Math.abs(1-f+g-fg)+Math.abs(1-f-g+fg);
    const nCorrect=(4*N+abs4)/8;
    if(!Number.isInteger(nCorrect))throw Error("not integral");
    if(nCorrect>maxSuccessCount)maxSuccessCount=nCorrect;
    if(Math.abs(fg)>maxMixed)maxMixed=Math.abs(fg);
    enumerated++;
   }
  }
  cases.push({p,A,B,N,maxMixedNumerator:maxMixed,maxCorrect:maxSuccessCount,enumerated,sampleChecks});
 }
 return cases;
}
console.log(JSON.stringify(audit(), null, 2));
