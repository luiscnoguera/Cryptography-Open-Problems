// Replays the finite constrained search, not needed to verify the witness.
const H=[...'024d0e050adc42a7037f87047c33e92e0fd9301916843822c29c756ff9490a89'].map(s=>parseInt(s,16)),q=256;
let seed=0x35a297;
const rnd=()=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0;};
const R=n=>rnd()%n;
const phi=Array.from({length:129},(_,i)=>Math.max(0,i-3)**2);
const F=new Uint8Array(q);
const pool=Array.from({length:16},(_,i)=>Array.from({length:16},(_,j)=>16*i+j));
for(let x=0;x<64;x++){const p=pool[H[x]];F[x]=p.splice(R(p.length),1)[0];}
const remaining=pool.flat();
for(let j=remaining.length-1;j>0;j--){const z=R(j+1);[remaining[j],remaining[z]]=[remaining[z],remaining[j]];}
F.set(remaining,64);
const D=new Uint8Array(q*q);
let e=0;
for(let a=1;a<q;a++)for(let x=0;x<q;x++)if(x<(x^a)){
  const k=(a<<8)|(F[x]^F[x^a]),p=D[k]++;
  e+=phi[p+1]-phi[p];
}
function move(x,y){
  let dif=0;
  const fx=F[x],fy=F[y];
  for(let a=1;a<q;a++)if(a!==(x^y)){
    const b=a<<8,l=F[x^a],r=F[y^a];
    if(l===r)continue;
    const i=b|(fx^l),j=b|(fy^r),k=b|(fy^l),m=b|(fx^r);
    let z=D[i]--;dif+=phi[z-1]-phi[z];
    z=D[j]--;dif+=phi[z-1]-phi[z];
    z=D[k]++;dif+=phi[z+1]-phi[z];
    z=D[m]++;dif+=phi[z+1]-phi[z];
  }
  F[x]=fy;F[y]=fx;
  return dif;
}
let temp=1.5;
for(let it=0;it<300000;it++){
  const x=R(256);
  let y;
  if(x<64){
    let tries=0;
    do{y=R(256);}while((F[y]>>4)!==H[x]&&++tries<50);
    if((F[y]>>4)!==H[x])continue;
  }else y=64+R(192);
  if(x===y)continue;
  const de=move(x,y);
  if(de<=0||rnd()/4294967296<Math.exp(-de/temp))e+=de;
  else move(x,y);
  if(!e){
    console.log(Array.from(F,v=>v.toString(16).padStart(2,'0')).join('').match(/.{32}/g).join('\n'));
    process.exit(0);
  }
  if(it%5000===0)temp=1.35*(1-it/300000)+0.12;
}
throw Error('No zero-penalty witness in the replay budget');
