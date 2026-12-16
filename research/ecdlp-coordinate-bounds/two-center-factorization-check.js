// Finite certificates for the two-fiber model, not curve key recovery.
function verify(){
  const mod=(a,n)=>((a%n)+n)%n;
  const assert=(z,m)=>{if(!z)throw Error(m)};
  const key=(a,c,n)=>Math.min(a,mod(2*c-a,n));
  let trees=0,signals=0,explicit=0;
  for(const n of [3,5,7,11,13,17,19,23,29,31,37,41,43,47])for(let c=0;c<n;c++)for(let d=c+1;d<n;d++){
    const adj=new Map();
    function add(a,b,i){if(!adj.has(a))adj.set(a,[]);adj.get(a).push([b,i]);}
    for(let i=0;i<n;i++){let l="L"+key(i,c,n),r="R"+key(i,d,n);add(l,r,i);add(r,l,i);}
    assert(adj.size===n+1,"vertex count");
    const traverse=(target)=>{const root=adj.keys().next().value, queue=[root], sol=new Map([[root,1]]);
      for(let i=0;i<queue.length;i++)for(const [w,a] of adj.get(queue[i])){
        const s=target(a)*sol.get(queue[i]);if(sol.has(w))assert(sol.get(w)===s,"tree constraints");
        else {sol.set(w,s);queue.push(w);}
      }
      assert(queue.length===n+1,"connection");
      for(let a=0;a<n;a++)assert(sol.get("L"+key(a,c,n))*sol.get("R"+key(a,d,n))===target(a),"edge label");
    };
    traverse(a=>a%2?-1:1);trees++;
    if(n<=7)for(let mask=0;mask<(1<<n);mask++){traverse(a=>((mask>>a)&1)?-1:1);signals++;}
  }
  for(let n=3;n<=1001;n+=2){
    const r=(n-1)/2,f=a=>a%2===0?(a===0?1:(a/2-1)%2===0?1:-1):((a-1)/2+r-1)%2===0?1:-1;
    const g=a=>f(a)*(a%2?-1:1);let sf=0,sg=0;
    for(let a=0;a<n;a++){assert(f(a)===f(mod(-a,n)),"center zero");assert(g(a)===g(mod(2-a,n)),"center one");sf+=f(a);sg+=g(a);}
    assert(sf===1+2*(r%2)&&sg===1,"exact means");explicit++;
  }
  return {trees,signals,explicitOddOrders:explicit};
}
console.log(JSON.stringify(verify(), null, 2));
