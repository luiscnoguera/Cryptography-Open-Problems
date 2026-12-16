"use strict";
const assert=require("node:assert/strict");
function isqrt(n){
 if(n<2n)return n;
 let a=1n<<BigInt(Math.ceil(n.toString(2).length/2));
 for(;;){const b=(a+n/a)>>1n;if(b>=a)return a;a=b;}
}
function test(n,m){
 assert(n>=5&&n%2===1&&1<=m&&m<n);
 const N=1n<<BigInt(n);
 let L=(isqrt(N)/4n)*4n;if(L*L<N)L+=4n;
 for(let j=2;j<n;j++){
  const h=1n<<BigInt(j);
  if(L%h!==0n||(L*L-N)*(h>>1n)>=L*L-(L-h)**2n)break;
  if(L&h){
   const increment=m>=j+2?4n:m===j+1?2n:0n;
   return {n,m,j,baselineNL:String((N-L)/2n),upperNL:String((N-L-increment)/2n)};
  }
 }
 return {n,m,baselineNL:String((N-L)/2n),upperNL:String((N-L)/2n)};
}
assert.equal(test(13,2).upperNL,"4050");
assert.equal(test(13,3).upperNL,"4049");
assert.equal(test(13,4).upperNL,"4048");
for(const n of [7,9,13,17,29,35,37,39,41,47,49,55,57]){
 const r=test(n,n-1);assert(BigInt(r.upperNL)<BigInt(r.baselineNL));console.log(JSON.stringify(r));
}
