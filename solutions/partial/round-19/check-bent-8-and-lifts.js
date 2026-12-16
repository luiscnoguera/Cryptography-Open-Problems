'use strict';
// Polujan et al., Example 2.2: reconstruct and verify the published witness.

function* flats(n,k) {
 function* pivots(start,list){
  if(list.length===k){yield list;return;}
  for(let i=start;i<=n-(k-list.length);i++)yield* pivots(i+1,[...list,i]);
 }
 for(const piv of pivots(0,[])){
  const free=Array.from({length:n},(_,i)=>i).filter(i=>!piv.includes(i));
  const cells=[];for(let j=0;j<k;j++)for(const i of free)if(i>piv[j])cells.push([j,i]);
  for(let mask=0;mask<(1<<cells.length);mask++){
   const rows=piv.map(i=>1<<i);
   cells.forEach(([r,c],j)=>{if(mask>>j&1)rows[r]|=1<<c;});
   const points=[0];
   for(const r of rows)for(const x of [...points])points.push(x^r);
   const shifts=[0];for(const c of free)for(const x of [...shifts])shifts.push(x^(1<<c));
   yield {points,shifts};
  }
 }
}
function inspect(f,n,k){
 let total=0,constants=0,affine=0,firstConst=null;
 const p=Array.from({length:1<<k},(_,i)=>{let v=0;while(i){v^=1;i&=i-1;}return v;});
 for(const {points,shifts} of flats(n,k)) for(const t of shifts){
  total++;
  const base=f[t];let a=0;
  for(let j=0;j<k;j++)a|=(base^f[t^points[1<<j]])<<j;
  if(points.every((x,i)=>f[t^x]===(base^p[a&i]))){
   affine++;
   if(!a){constants++;if(!firstConst)firstConst=points.map(x=>t^x);}
  }
 }
 return {total,constants,affine,firstConst};
}
function find(f,n,key,cache) {
 for(let k=0;k<=n;k++){
  if(!cache[k])cache[k]=[...flats(n,k)];
 }
 for(let k=n;k>=0;k--)for(const {points,shifts} of cache[k])for(const t of shifts){
  if(key==='constants'&&points.every(x=>f[t^x]===f[t]))return k;
  if(key==='affine'){
   const base=f[t], slope=Array.from({length:k},(_,j)=>base^f[t^points[1<<j]]);
   if(points.every((x,i)=>{let v=base;for(let j=0;j<k;j++)if(i>>j&1)v^=slope[j];return f[t^x]===v;})) return k;
  }
 }
 throw Error('no points');
}
function main(){
 const mats=['0000 0000 0000 0000','1000 0100 0010 0001','0001 0010 0110 1001','0100 1101 0101 0111','0101 1011 0111 1111','1010 0111 1110 1011','1101 0110 0100 1000'].map(m=>m.split(' ').map(s=>[...s].reduce((a,b,i)=>a+(Number(b)<<i),0)));
 const f=Array(256).fill(0);
 for(let y=1;y<16;y++)f[y<<4]=1;
 for(const rows of mats)for(let x=1;x<16;x++){
  const y=rows.reduce((a,r,i)=>a^((x>>i&1)?r:0),0), z=x|(y<<4);
  if(f[z])throw Error('spread intersection');
  f[z]=1;
 }
 const w=f.map(v=>1-2*v);
 for(let j=1;j<256;j*=2)for(let k=0;k<256;k+=2*j)for(let m=k;m<k+j;m++){let u=w[m],v=w[m+j];w[m]=u+v;w[m+j]=u-v;}
 if(w.some(a=>Math.abs(a)!==16))throw Error('not bent');
 const four=inspect(f,8,4),three=inspect(f,8,3);
 if(four.total!==3212592||four.constants!==0||four.affine===0||three.constants===0)throw Error('unexpected flat count');
 let liftChecks=0;
 for(let n=0;n<=3;n++){
  const cache1=[],cache2=[],N=1<<n;
  for(let table=0;table<(1<<N);table++){
   const f=Array.from({length:N},(_,i)=>table>>i&1);
   const F=Array.from({length:4*N},(_,i)=>f[i%N]^Number((i>>n)===3));
   for(const key of ['constants','affine']){
    if(find(F,n+2,key,cache2)!==find(f,n,key,cache1)+1)throw Error('failed lift');
    liftChecks++;
   }
  }
 }
 return {four,three,liftChecks};
}

console.log(JSON.stringify(main(),null,2));
