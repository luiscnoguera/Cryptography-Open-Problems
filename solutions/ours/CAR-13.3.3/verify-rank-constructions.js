'use strict';
const assert = require('node:assert/strict');
const parity=x=>{let p=0;for(;x;x&=x-1)p^=1;return p;};
function walsh(signs) {
 const a=Int32Array.from(signs);
 for(let w=1;w<a.length;w*=2)
   for(let i=0;i<a.length;i+=2*w)
     for(let j=i;j<i+w;j++){let v=a[j],u=a[j+w];a[j]=v+u;a[j+w]=v-u;}
 return a;
}
let count=0;
for(let m=2;m<=6;m++)for(let r=0;r<=Math.min(m-1,2);r++){
 const N=1<<m, u=(1<<(m-2))-1, S=Array.from({length:4},(_,j)=>u+(j<<(m-2)));
 const V=new Uint16Array(N),P=new Int16Array(N).fill(-1);
 for(let j=0;j<4;j++)V[S[j]]=1^((r>=1?(j&1):0)<<1)^((r>=2?(j>>1):0)<<2);
 if(r===0)for(let j=0;j<4;j++)P[S[j]]=j;
 else{
  let y=0;for(let j=0;j<4;j++){P[S[j]]=y;y^=V[S[j]];}assert.equal(y,0);
 }
 const used=new Set(S.map(s=>P[s]));assert.equal(used.size,4);
 const free=Array.from({length:N},(_,j)=>j).filter(j=>!used.has(j));
 for(let s=0;s<N;s++)if(P[s]<0)P[s]=free.pop();
 const a=[],b=[];
 for(let s=0;s<N;s++)for(let w=0;w<N;w++){
  a.push(1-2*parity(P[s]&w));b.push(1-2*parity((P[s]^V[s])&w));
  let product=(w&1)^((r>=1?(s>>(m-2))&1:0)&(w>>1&1))^((r>=2?(s>>(m-1))&1:0)&(w>>2&1));
  assert.equal(a.at(-1)!==b.at(-1),((s&u)===u)&&product===1);
 }
 for(const x of [...walsh(a),...walsh(b)]){assert.equal(Math.abs(x),N);count++;}
}
console.log(count+' exact Walsh checks of the constructive direction.');