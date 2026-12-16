const n=12,N=1<<n,M=N-1;let E=new Int32Array(2*M),L=new Int32Array(N); let x=1;for(let i=0;i<M;i++){E[i]=E[i+M]=x;L[x]=i;x<<=1;if(x&N)x^=0x1053;}if(x!==1||L.slice(1).some((v,i)=>!v&&i>0))throw Error('not primitive');
const mul=(a,b)=>a&&b?E[L[a]+L[b]]:0, fr=(a,e)=>a?E[((L[a]*(1<<e))%M)]:0;
let T=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)T.push([i,j]); 
const B=(t,a,x)=>mul(fr(a,t[0]),fr(x,t[1]))^mul(fr(a,t[1]),fr(x,t[0]));
let dirs=Array.from({length:M},(_,i)=>E[(i*337)%M]);const row=t=>dirs.map(a=>Int32Array.from({length:n},(_,j)=>B(t,a,1<<j)));
let p=[0,1],q=[4,9], A=row(p),Q=row(q), w=E[7];for(let i=0;i<M;i++)for(let j=0;j<n;j++)A[i][j]^=mul(w,Q[i][j]);let piv=new Int32Array(n);
const ok=(a,b,c,d,e,idx)=>{piv.fill(0);let r=0;for(let j=0;j<n;j++){let x=a[j]^(b?mul(b[j],c):0)^(d?mul(d[j],e):0);while(x){let k=31-Math.clz32(x);if(piv[k])x^=piv[k];else{piv[k]=x;r++;break;}}}return r===n-1;}
if(A.some(a=>!ok(a)))throw Error('base fail');

const es=t=>2**t[0]+2**t[1],gcd=(a,b)=>b?gcd(b,a%b):a;
const extra=T.filter(t=>es(t)%15===3&&es(t)!==3&&es(t)!==528);
const D=48; const dirs2=dirs.slice(0,D);
let wins=[],checks=0;
for(let ii=0;ii<extra.length;ii++)for(let jj=ii+1;jj<extra.length;jj++){
 const [t,u]=[extra[ii],extra[jj]],lstep=gcd(M, (M/105)*(es(t)-3));
 let R=row(t),S=row(u);
 let stab=[];
 for(let c=1;c<N;c++){let d=new Uint16Array(D*n);for(let i=0;i<D;i++)for(let j=0;j<n;j++)d[i*n+j]=mul(c,S[i][j]);stab[c]=d;}
 function fast(a,b,c,i){piv.fill(0);let r=0,off=i*n;for(let j=0;j<n;j++){let v=a[j]^b[off+j]^c[off+j];while(v){let k=31-Math.clz32(v);if(piv[k])v^=piv[k];else{piv[k]=v;r++;break;}}}return r===n-1;}
 for(let k=0;k<lstep;k++){let c=E[k];let b=new Uint16Array(D*n); for(let i=0;i<D;i++)for(let j=0;j<n;j++)b[i*n+j]=mul(c,R[i][j]);for(let d=1;d<N;d++){checks++;const z=stab[d];let i=0;while(i<D&&fast(A[i],b,z,i))i++;if(i===D){while(i<M&&ok(A[i],R[i],c,S[i],d))i++;if(i===M)wins.push([es(t),c,es(u),d,L[c],L[d]]);}}}
}
if(checks!==50307075)throw Error('unexpected count');
const essential=wins.filter(([a,c,b,d,i,j])=>!(a===33&&b===768&&(j-i+4095)%4095===2303)&&!(a===258&&b===48&&(j-i+4095)%4095===3983));
console.log({extra:extra.map(es),checks,essential});