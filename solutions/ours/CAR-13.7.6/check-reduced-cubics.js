// Walsh check for the reduced cubic forms (c*pi + ell + d)*sigma_2.
const {deepStrictEqual}=require('node:assert/strict');
for(const n of [4,6,8,10]){
  const N=1<<n, target=1<<(n/2), cases=[];
  const wt=Uint8Array.from({length:N},(_,i)=>i.toString(2).split('1').length-1);
  for(let l=0;l<N;l++)for(let c=0;c<2;c++)for(let d=0;d<2;d++){
    const W=Int32Array.from(wt,(w,x)=>1-2*((w>>1&1)&((c&w)^wt[l&x]^d)&1));
    for(let h=1;h<N;h*=2)for(let i=0;i<N;i+=2*h)for(let j=i;j<i+h;j++){
      const x=W[j],y=W[j+h]; W[j]=x+y; W[j+h]=x-y;
    }
    if(W.every(a=>Math.abs(a)===target))cases.push([l,c,d]);
  }
  deepStrictEqual(cases,[[0,0,1],[N-1,1,1]]);
  console.log({n,formsChecked:4*N,bentForms:cases});
}
