// Toy exact arithmetic only.
function verifyMultiplicity(){
  const params=[[43,7,31],[127,29,109],[181,18,163],[211,2,199]];
  const out=[];
  for(const [p,B,N] of params){
    const mod=x=>((x%p)+p)%p,inv=[0];
    for(let x=1;x<p;x++)for(let y=1;y<p;y++)if(mod(x*y)===1){inv[x]=y;break;}
    function add(A,B){
      if(!A)return B;if(!B)return A;const [x,y]=A,[z,w]=B;
      if(x===z&&mod(y+w)===0)return null;
      const m=mod(x===z?(3*x*x)*inv[mod(2*y)]:(w-y)*inv[mod(z-x)]);
      const t=mod(m*m-x-z);return [t,mod(m*(x-t)-y)];
    }
    let P=null; search:for(let x=0;x<p;x++)for(let y=0;y<p;y++)if(mod(y*y-x*x*x-B)===0){P=[x,y];break search;}
    const q=[null];for(let i=1;i<N;i++)q.push(add(q[i-1],P));
    if(!P||add(q[N-1],P)!==null||q.slice(1).some(x=>x===null))throw Error("subgroup fixture");
    const sign=a=>a===null||a[0]%2===0?1:-1;
    const rows=[];
    for(const center of [0,1,(N-1)/2]){
      const u=Array.from({length:N},(_,a)=>{const b=(a+center)%N;return (b%2?-1:1)*sign(q[b]);});
      const v=q.map(a=>p*sign(a)-1);
      let energy=0n,dual=0n;
      for(let m=1;m<N;m++){
        let c=0,au=0,av=0;
        for(let a=1;a<N;a++){const b=m*a%N;c+=u[a]*v[b];au+=u[a]*u[b];av+=v[a]*v[b];}
        energy+=BigInt(c)**2n;dual+=BigInt(au)*BigInt(av);
      }
      if(energy!==dual)throw Error("multiplicative Parseval identity");
      rows.push({center,energy:energy.toString()});
    }
    out.push({p,N,rows});
  }
  return out;
}
console.log(JSON.stringify(verifyMultiplicity(), null, 2));
