"use strict";
const assert = require("node:assert/strict");

function intGcd(a,b) { while(b){[a,b]=[b,a%b];} return a; }
function degree(p){return p===0n?-1:p.toString(2).length-1;}
function polyGcd(a,b){while(b){const d=degree(b);while(degree(a)>=d)a^=b<<BigInt(degree(a)-d);[a,b]=[b,a];}return a;}
function bitCount(x){let k=0;while(x){x&=x-1;k++;}return k;}
function sign(mask,i){return (mask>>i)&1?-1:1;}
function units(d){return Array.from({length:d},(_,i)=>i).filter(i=>intGcd(i,d)===1);}

function run(n, modulus, small, makePatterns, expectedOrders) {
  const q=1<<(n/2), size=q*q, N=size-1, ell=q+1, H=(q-1)/small;
  function mul(x,y){let r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&size)x^=modulus;}return r;}
  const E=[1];for(let j=1;j<N;j++)E.push(mul(E[j-1],2));
  assert.equal(new Set(E).size,N);
  assert(E.every(x=>x!==0));
  assert.equal(mul(E[N-1],2),1);
  function character(t){
    let x=E[(t%N+N)%N], z=0;
    for(let j=0;j<n;j++){z^=x;x=mul(x,x);}
    assert(z===0||z===1);
    return 1-2*z;
  }
  const ords=[];
  for(let d=2;d<=N;d++)if(N%d===0&&units(d).every(a=>bitCount(a*(N/d))===n/2))ords.push(d);
  assert.deepEqual(ords,expectedOrders);

  // The exponent for a representative b is ell*i + (q-1)*t.
  const rows=Array.from({length:small},(_,i)=>
    Array.from({length:ell},(_,u)=>
      Array.from({length:small},(_,j)=>{
        let a=0;
        for(let k=0;k<H;k++)a+=character(ell*(i+j+small*k)+(q-1)*u);
        return a;
      })));
  const target=[q-1,-q-1].filter(x=>x%H===0).map(x=>x/H);
  const XP=(1n<<BigInt(ell))|1n, counts={}; let remaining=0;
  for(const g of makePatterns()) {
    const s=g.reduce((a,b)=>a+b);
    if(Math.abs(s)===small)continue;
    const t=target.filter(x=>x%s===0 && Math.abs(x/s)<=ell).map(x=>x/s);
    if(!t.length)continue;
    let Q=XP;
    outer: for(const z of units(small)) for(const R of rows) {
      const vals=R.map(row=>row.reduce((a,b,j)=>a+b*g[(j*z)%small],0));
      let diffs=vals.map(x=>x-vals[0]), e=0;
      while(e<n/2-1&&diffs.every(x=>x%2===0)){diffs=diffs.map(x=>x/2);e++;}
      if(e>=n/2-1)continue;
      for(const w of units(ell)){
        let p=0n;
        for(let j=0;j<ell;j++)if(diffs[j]&1)p^=1n<<BigInt((j*w)%ell);
        Q=polyGcd(Q,p^(p<<1n));
        if(Q===3n)break outer;
      }
    }
    const d=degree(Q);
    counts[d]=(counts[d]||0)+1;
    if(Q!==((1n<<BigInt(d))|1n)||ell%d!==0||t.some(x=>x%(ell/d)===0))remaining++;
  }
  return {n,target,counts,remaining};
}

const twelve=run(12,0x1053,9,function*(){
  for(let a=0;a<256;a++)yield Array.from({length:9},(_,i)=>sign(a,i));
},[3,5,9,13,65]);
assert.deepEqual(twelve.counts,{1:153,5:54,13:3});
assert.equal(twelve.remaining,0);
console.log("12 variables: all 210 nonconstant candidates excluded by the periodicity certificate.");

function replayEight() {
  const E=[1];
  for(let j=1;j<255;j++){
    let x=E[j-1]<<1; if(x&256)x^=0x11d;
    E.push(x);
  }
  assert.equal(new Set(E).size,255);
  function bent(a,b,h,p){
    const W=new Int16Array(256); W[0]=1;
    for(let j=0;j<255;j++){
      const k=p*j;
      W[E[j]]=sign(a,k%3)*sign(b,k%5)*sign(h,k%17);
    }
    for(let t=1;t<256;t*=2)for(let x=0;x<256;x+=2*t)for(let y=x;y<x+t;y++){
      const u=W[y],v=W[y+t]; W[y]=u+v; W[y+t]=u-v;
    }
    return W.every(x=>Math.abs(x)===16);
  }
  const orders=[];
  for(let d=2;d<=255;d++)if(255%d===0&&units(d).every(a=>bitCount(a*(255/d))===4))orders.push(d);
  assert.deepEqual(orders,[3,5,17]);
  const masks=Array.from({length:18},()=>[]);
  for(let h=0;h<(1<<17);h++){
    let j=h, minimal=true;
    for(let k=1;k<17;k++){j=(j>>1)|((j&1)<<16);if(j<h){minimal=false;break;}}
    if(minimal)masks[bitCount(h)].push(h);
  }
  let candidates=0,bentCount=0, survive=0;
  for(let a=0;a<4;a++)for(let b=0;b<16;b++){
    if(!a&&!b)continue;
    const G=(3-2*bitCount(a))*(5-2*bitCount(b));
    for(const v of [15,-17])if(v%G===0&&Math.abs(v/G)<=17){
      for(const h of masks[(17-v/G)/2]){
        candidates++;
        if(bent(a,b,h,1)){
          bentCount++;
          if(bent(a,b,h,7))survive++;
        }
      }
    }
  }
  assert.deepEqual([candidates,bentCount,survive],[21692,12,0]);
  console.log("8 variables: 21,692 normalized candidates; all 12 bent at power 1 fail at power 7.");
}
replayEight();
