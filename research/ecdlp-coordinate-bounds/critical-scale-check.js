// Finite checks for the critical-scale and reflection note.
function verify() {
  const check=(x,m)=>{if(!x)throw Error(m)};
  const stats=[];
  for(const N of [61,241,1009]){
    const mod=x=>((x%N)+N)%N;
    const lambda=Array.from({length:N},(_,j)=>j).find(j=>mod(j*j+j+1)===0);
    check(lambda!==undefined,"Eisenstein reduction");
    const inverse=new Array(N);
    for(let a=1;a<N;a++)for(let b=1;b<N;b++)if(mod(a*b)===1){inverse[a]=b;break;}
    for(const D of [3,8,15]){
      const b=Math.ceil(Math.sqrt(2*D)),S=new Set();
      for(let u=-b;u<=b;u++)for(let v=-b;v<=b;v++){const n=u*u-u*v+v*v;if(n>0&&n<=D){check(mod(u+v*lambda)!==0,"small norm in kernel");S.add(mod(u+v*lambda));}}
      const r2=new Set(),r3=new Set();
      for(const a of S)for(const b of S){const x=mod(b*inverse[a]);r2.add(x);for(const c of S)r3.add(x+(N-1)*(mod(c*inverse[a])-1));}
      check(r2.size<=S.size**2&&r3.size<=S.size**3,"ratio cardinality bound");
      stats.push({N,D,lambda,residues:S.size,ratios:r2.size,ratioPairs:r3.size,allRatios:N-1,allRatioPairs:(N-1)**2});
    }
  }
  let reflections=0;
  for(let N=3;N<=101;N+=2)for(let c=0;c<N;c++){
    const k=(2*c)%N;let same=0;
    for(let a=0;a<N;a++){const paired=(k-a+N)%N;if(a%2===paired%2)same++;}
    check(same===(k%2?N-1-k:k+1),"exact reflection parity count");reflections++;
  }
  return {stats,reflections};
}
console.log(JSON.stringify(verify(), null, 2));
