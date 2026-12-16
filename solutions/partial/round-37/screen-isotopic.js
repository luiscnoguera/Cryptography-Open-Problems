const N=128,M=127,E=new Uint8Array(2*M),L=new Uint8Array(N);let v=1;for(let e=0;e<M;e++){E[e]=E[e+M]=v;L[v]=e;v<<=1;if(v&N)v^=0x83;}if(L.slice(1).some((x,i)=>i&&!x))throw Error('field');
let mult=Array.from({length:N},(_,a)=>Uint8Array.from({length:N},(_,b)=>a&&b?E[L[a]+L[b]]:0));
const pow=(a,e)=>a?E[L[a]*e%M]:0;
const found=[];let tested=0;
for(let k=1;k<=3;k++){const q=1<<k;let fr=Uint8Array.from({length:N},(_,x)=>pow(x,q));let p0=Array.from({length:N},(_,x)=>Array.from({length:N},(_,y)=>pow(x,y)));p0[0].fill(0);
let T=Array.from({length:N},(_,e)=>Uint8Array.from({length:N},(_,x)=>mult[fr[x]][p0[x][e]]^mult[x][fr[p0[x][e]]]));
let terms=Array.from({length:N},(_,e)=>Array.from({length:N},(_,c)=>Uint8Array.from({length:N},(_,x)=>mult[c][mult[fr[x]][p0[x][e]]]^mult[fr[c]][mult[x][fr[p0[x][e]]]])));
let seen=new Int32Array(N),tag=0;
function apn(a,b){for(let t=1;t<N;t++){tag++;for(let x=0;x<N;x++)if((x^t)>x){let v=a[x]^a[x^t]^b[x]^b[x^t];if(seen[v]===tag)return false;seen[v]=tag;}}return true;}
const par=x=>{x^=x>>4;return (0x6996>>>(x&15))&1;};
function invariants(F){let peak=0;for(let v=1;v<N;v++){let w=Int16Array.from(F,x=>1-2*par(x&v));for(let z=1;z<N;z*=2)for(let i=0;i<N;i+=2*z)for(let j=i;j<i+z;j++){let x=w[j],y=w[j+z];w[j]=x+y;w[j+z]=x-y;}for(const x of w)peak=Math.max(peak,Math.abs(x));}
const basis=[];let rank=0;
for(let x=0;x<N;x++){let z=x|(F[x]<<7),b=1n,j=1;for(let i=0;i<14;i++)if(z>>i&1)b|=1n<<BigInt(j+i);j+=14;for(let i=0;i<14;i++)for(let h=i+1;h<14;h++,j++)if((z>>i&1)&&(z>>h&1))b|=1n<<BigInt(j);for(let h=105;h>=0;h--)if(b>>BigInt(h)&1n){if(basis[h])b^=basis[h];else{basis[h]=b;rank++;break;}}}return {peak,rank};}
let hist={};
for(let i=2;i<N;i++)for(let j=0;j<N;j++){if(j>=2&&j<=i)continue;for(let c=1;c<N;c++){tested++;if(!apn(T[i],terms[j][c]))continue;let a=Uint8Array.from(T[i],(x,y)=>x^terms[j][c][y]);let v=invariants(a),key=v.peak+'/'+v.rank;hist[key]=(hist[key]||0)+1;if(v.peak===16&&v.rank>99)found.push({k,i,j,c,...v,table:[...a]});}}
console.log({k,hist});
} console.log({tested,candidates:found.map(({table,...a})=>a).slice(0,15)});
