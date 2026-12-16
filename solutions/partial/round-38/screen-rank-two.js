const N=128, M=127, E=new Uint8Array(2*M),L=new Uint8Array(N);
let x=1;for(let i=0;i<M;i++){E[i]=E[i+M]=x;L[x]=i;x<<=1;if(x&128)x^=131;}if(L.slice(1).some((x,i)=>i&&!x))throw Error('field');
const pow=(x,e)=>x?E[L[x]*e%M]:0;
function trace(x){let t=0;for(let i=0;i<7;i++){t^=x;x=pow(x,2);}return t;}
const F=[3,5,9].map(e=>Uint8Array.from({length:N},(_,x)=>pow(x,e)));F.push(Uint8Array.from({length:N},(_,x)=>pow(x,3)^trace(pow(x,9))));
let y=72649851;function rnd(){y^=y<<13;y^=y>>>17;y^=y<<5;return y>>>0;}
const par=x=>{x^=x>>>16;x^=x>>>8;x^=x>>>4;return (0x6996>>>(x&15))&1;};
const bit=Array.from({length:N},(_,i)=>1n<<BigInt(i));
const pop=x=>{let ans=0;while(x){x&=x-1;ans++;}return ans;};
function degree(a){let c=a.slice();for(let s=1;s<N;s*=2)for(let x=0;x<N;x++)if(x&s)c[x]^=c[x^s];return Math.max(...c.flatMap((p,i)=>p?[pop(i)]:[]));}
const sets=F.map(f=>{let ls=Array.from({length:N},()=>[]);
for(let a=1;a<N;a++)for(let b=a+1;b<N;b++)if((a^b)>b){let c=f[a]^f[b]^f[a^b];if(!c)throw Error('not APN');for(let x=0;x<N;x++)if(x<(x^a)&&x<(x^b)&&x<(x^a^b)){
const pts=[x,x^a,x^b,x^a^b];ls[c].push([pts,pts.reduce((a,x)=>a|bit[x],0n)]);}}
return ls;});
function solve(ls,c,d,h){
 const A=[];let rank=0;
 for(const [i,j,t] of [[1,0,c],[0,1,d],[1,1,c^d]])for(const [p,m] of ls[t]){
 const v=h[p[0]]^h[p[1]]^h[p[2]]^h[p[3]];if(v!==i)continue;let row=m,r=1^j;
 while(row){let k=row.toString(2).length-1;const z=A[k];if(z){row^=z[0];r^=z[1];}else{A[k]=[row,r];rank++;break;}}
 if(!row&&r)return null;
 }
 const z=new Uint8Array(N);let m=0n;
 for(let i=0;i<N;i++){const a=A[i];let v=a?a[1]:0;if(a){let z=a[0]&m;while(z){v^=1;z&=z-1n;}}if(v){z[i]=1;m|=bit[i];}}
 return {z:[...z],rank};
}
let tested=0,out=[];
for(let j=0;j<sets.length;j++)for(let k=0;k<6000;k++){
 let c=1+rnd()%M,d=1+rnd()%M;if(c===d)continue;let h=new Array(N).fill(0);
 let a=1+rnd()%M,b=1+rnd()%M,e=1+rnd()%M;if(a===b||e===a||e===b||e===(a^b))continue;const z=rnd()%8;
 for(let x=0;x<N;x++)h[x]=(par(a&x)|(par(b&x)<<1)|(par(e&x)<<2))===z?1:0;
 if(k&1){let f=rnd()%M+1;for(let x=0;x<N;x++)h[x]^=par(F[j][x]&f);}
 tested++;const v=solve(sets[j],c,d,h);if(v){out.push({j,c,d,a,b,e,z,rank:v.rank,d1:degree(h),d2:degree(v.z),h,g:v.z});if(out.length>=5)break;}
}
if(tested!==23076||out.length)throw Error('unexpected result');console.log({tested,out:out.map(({h,g,...v})=>v)});
