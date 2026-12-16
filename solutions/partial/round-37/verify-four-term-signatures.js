const n=12,N=1<<n,M=N-1;let E=new Int32Array(2*M),L=new Int32Array(N); let x=1;for(let i=0;i<M;i++){E[i]=E[i+M]=x;L[x]=i;x<<=1;if(x&N)x^=0x1053;}if(x!==1||L.slice(1).some((v,i)=>!v&&i>0))throw Error('not primitive');
const mul=(a,b)=>a&&b?E[L[a]+L[b]]:0, fr=(a,e)=>a?E[((L[a]*(1<<e))%M)]:0;
let T=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)T.push([i,j]); 
const B=(t,a,x)=>mul(fr(a,t[0]),fr(x,t[1]))^mul(fr(a,t[1]),fr(x,t[0]));
let dirs=Array.from({length:M},(_,i)=>E[(i*337)%M]);const row=t=>dirs.map(a=>Int32Array.from({length:n},(_,j)=>B(t,a,1<<j)));
let p=[0,1],q=[4,9], A=row(p),Q=row(q), w=E[7];for(let i=0;i<M;i++)for(let j=0;j<n;j++)A[i][j]^=mul(w,Q[i][j]);let piv=new Int32Array(n);
const ok=(a,b,c,d,e,idx)=>{piv.fill(0);let r=0;for(let j=0;j<n;j++){let x=a[j]^(b?mul(b[j],c):0)^(d?mul(d[j],e):0);while(x){let k=31-Math.clz32(x);if(piv[k])x^=piv[k];else{piv[k]=x;r++;break;}}}return r===n-1;}
if(A.some(a=>!ok(a)))throw Error('base fail');

function ortho(T){const o=new Uint16Array(N);for(let i=0;i<M;i++){
piv.fill(0);for(let j=0;j<n;j++){let v=T[i][j];while(v){let k=31-Math.clz32(v);if(piv[k])v^=piv[k];else{piv[k]=v;break;}}}
let y=0;for(let k=0;k<n;k++){if(!piv[k]){if(y)throw Error('rank');y^=1<<k;continue;}let v=piv[k]&y;v^=v>>8;v^=v>>4;y^=((0x6996>>(v&15))&1)<<k;}if(!y)throw Error('orth');o[dirs[i]]=y;}return o;}
function dd(T){const o=ortho(T);let hh={};const v=new Uint16Array(N);
for(let a=1;a<N;a++){v.fill(0);for(let x=0;x<N;x++)v[o[x]^o[x^a]]++; for(let b=0;b<N;b++)hh[v[b]]=(hh[v[b]]||0)+1;}return hh;}

const pairs=[[33,1154,258,1170],[48,1415,768,4075]];
const pos=e=>[...Array(12).keys()].filter(i=>e>>i&1);
const base=dd(A);if(base[0]!==10241910)throw Error('seed signature');
for(const [e,c,f,d] of pairs){const R=row(pos(e)),S=row(pos(f));const P=A.map((a,i)=>a.map((v,j)=>v^mul(R[i][j],c)^mul(S[i][j],d)));if(P.some(a=>!ok(a)))throw Error('non-APN');const h=dd(P);if(h[0]!==10171350)throw Error('candidate signature');console.log(h);}
