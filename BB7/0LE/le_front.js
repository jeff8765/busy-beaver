"use strict"
/*
 * Exact arithmetic for the 0LE tape calculation.
 * Nonconstant counters are (a + sum(b_i M_i))/d, with positive d.
 * The monomials M_i use powers of two and their exponents.
 * H_i = 40*2^x from the actual exposure in README.md, in increasing order.
 * Only the proved spacing and common residue enter the computations.
 */
function demand(ok,what="assertion failed"){ if(!ok)throw Error(what) }
function gcd(a,b){ if(a<0n)a=-a; if(b<0n)b=-b; while(b){const t=a%b;a=b;b=t}return a }
function power2(n,m){
    let t=1n, a=2n
    for(;n;n>>=1n){ if(n&1n)t=t*a%m; a=a*a%m }
    return t
}
const GAP=10n**400n, MOD=(1n<<480n)*3n**160n*5n**200n
function stable(){
    let h=0n
    // Adding MOD here keeps the representative exponent above 480.
    for(let n=0;n<205;++n)h=40n*power2(h+MOD-8n,MOD)%MOD
    demand(40n*power2(h+MOD-8n,MOD)%MOD===h)
    return h
}
const RES=stable()
const checker={h:0, atoms:[], worst:0n, needed:1n, divisions:new Set(), proof:0, passed:0, steps:0}
function atom(name){
    checker.atoms.push(name)
    return form(0n,[monomial(exponentPair(++checker.h)),40n],1n)
}
function magnitude(n){return n<0n?-n:n}
class Counter{
    constructor(a,v,d){
        this.a=a;this.v=v;this.d=d
        this.odd=null
    }
}
// v has alternating monomials and bigint coefficients in increasing order.
function form(a,v,d){
    if(!v.length){
        demand(a%d===0n,"inexact constant")
        return a/d
    }
    return new Counter(a,v,d)
}
function sum(x,y){
    if(typeof x==="bigint"){
        if(typeof y==="bigint")return x+y
        const t=x;x=y;y=t
    }
    if(typeof y==="bigint")
        return !y?x:new Counter(x.a+y*x.d,x.v,x.d)
    const g=gcd(x.d,y.d),s=y.d/g,t=x.d/g
    const a=x.v,b=y.v,v=[]
    for(let i=0,j=0;i<a.length||j<b.length;){
        if(j===b.length||i<a.length&&compareKey(a[i],b[j])<0){
            v.push(a[i],a[i+1]*s);i+=2
        }else if(i===a.length||compareKey(a[i],b[j])>0){
            v.push(b[j],b[j+1]*t);j+=2
        }else{
            const c=a[i+1]*s+b[j+1]*t
            if(c)v.push(a[i],c)
            i+=2;j+=2
        }
    }
    return form(s*x.a+t*y.a,v,x.d*s)
}
function mul(x,k){
    demand(typeof k==="bigint")
    if(!k)return 0n
    if(k===1n)return x
    if(typeof x==="bigint")return x*k
    let t=gcd(x.d,k);k/=t
    const v=x.v.slice()
    for(let i=1;i<v.length;i+=2)v[i]*=k
    return new Counter(x.a*k,v,x.d/t)
}
function sub(a,b){return a===b?0n:sum(a,mul(b,-1n))}
function rem(x,k){
    demand(k>0n)
    if(typeof x==="bigint"){ const r=x%k;return r<0n?r+k:r }
    if(k===2n&&x.odd!==null)return x.odd
    const m=x.d*k
    demand(MOD%m===0n,"unavailable modulus "+m)
    if(m>checker.needed)checker.needed=m
    let c=0n
    for(let i=1;i<x.v.length;i+=2)c+=x.v[i]*(x.v[i-1].mod%m)
    const p=(x.a+c)%m
    demand(p%x.d===0n,"invalid denominator")
    const a=(p<0n?p+m:p)/x.d
    if(k===2n)x.odd=a
    return a
}
function divide(x,k){
    demand(k>0n&&rem(x,k)===0n,"inexact quotient "+k)
    if(typeof x==="bigint")return x/k
    checker.divisions.add(String(k))
    let g=gcd(x.a,k*x.d)
    for(let i=1;g>1n&&i<x.v.length;i+=2)g=gcd(g,x.v[i])
    const v=x.v.slice()
    if(g!==1n)for(let i=1;i<v.length;i+=2)v[i]/=g
    return form(x.a/g,v,x.d*k/g)
}
function quotient(x,k){return divide(sum(x,-rem(x,k)),k)}
function sign(x){
    if(typeof x==="bigint")return x>0n?1:x<0n?-1:0
    if(x.sgn)return x.sgn
    let low=magnitude(x.a)
    const v=x.v
    for(let i=1;i<v.length-1;i+=2)low+=magnitude(v[i])
    const q=low/magnitude(v[v.length-1])
    if(q>=GAP)throw Error('spacing insufficient '+q.toString().length+' digits')
    if(q>checker.worst)checker.worst=q
    return x.sgn=v[v.length-1]>0n?1:-1
}
function top(x){return typeof x==="bigint"?0:x.v[x.v.length-2].rank}
function short(x){
    return typeof x==="bigint"?String(x):"H"+top(x)+"%"+rem(x,10000n)
}
// A Range holds the first and last values of an affine progression.
// Its slope is an even integer. Inside a tape move only + and - occur.
const SPLIT=Symbol("split")
class Range{ constructor(a,b){this.a=a;this.b=b} }
function plus(a,b){
    if(typeof a==="bigint"&&typeof b==="bigint")return a+b
    if(a instanceof Form||b instanceof Form)return combine(a,b)
    if(a instanceof Range){
        if(b instanceof Range)return new Range(sum(a.a,b.a),sum(a.b,b.b))
        return new Range(sum(a.a,b),sum(a.b,b))
    }
    if(b instanceof Range)return new Range(sum(b.a,a),sum(b.b,a))
    return sum(a,b)
}
function cmp(a,k=0n){
    if(typeof a==="bigint")return a>k?1:a<k?-1:0
    if(a instanceof Form)return a.test(k)
    if(a instanceof Range){
        const x=cmp(a.a,k),y=cmp(a.b,k)
        if(x!==y)throw SPLIT
        return x
    }
    return sign(k===0n?a:sum(a,-k))
}
function odd(a){
    if(typeof a==="bigint")return (a&1n)===1n
    if(a instanceof Form)return a.parity()
    if(a instanceof Range)return odd(a.a)
    return rem(a,2n)===1n
}
function fixed(a){
    if(typeof a==="bigint")return a
    if(a instanceof Range&&typeof a.a==="bigint"&&a.a===a.b)return a.a
    throw SPLIT
}
function endpoint(x,b){return x instanceof Range?(b?x.b:x.a):x}


// Lexicographically ordered monomials. H_i = 40*2^e_i. A monomial
// is 2^(sum m_i e_i), times a product of some e_j. The e_i
// in this part of the computation are separated as in README.md.
const powers=new Map(),monos=new Map()
function exponentPair(i){return [i,1]}
function mergeP(a,b,scale=1){
    const m=a.slice()
    for(let j=0;j<b.length;j+=2){
        let i=0
        while(i<m.length&&m[i]<b[j])i+=2
        if(i===m.length||m[i]!==b[j])m.splice(i,0,b[j],b[j+1]*scale)
        else{
            m[i+1]+=b[j+1]*scale
            if(m[i+1]===0)m.splice(i,2)
        }
    }
    return m
}
function monomial(ex,log=[]){
    if(typeof log==="number")log=log?[log]:[]
    demand(log.length<=12,"too high log degree")
    const key=ex.join(",")+"/"+log
    let z=monos.get(key)
    if(z)return z
    const rank=Math.max(ex.length?ex[ex.length-2]:0,...log)
    demand(rank>=1&&rank<=50&&Number.isInteger(rank))
    demand(!ex.length||ex[ex.length-1]>0,"negative leading exponent")
    let n=0
    const lex=Array(2*rank).fill(0)
    for(let j=0;j<ex.length;j+=2){
        demand(Math.abs(ex[j+1])<100000,"exponent bound")
        n+=ex[j+1]
        lex[2*ex[j]-1]=ex[j+1]
    }
    for(const x of log)lex[2*x-2]++
    let mod=1n
    if(ex.length){
        if(!powers.has(n)){
            const a=(BigInt(n)*(RES-8n))%MOD
            powers.set(n,power2((a+MOD)%MOD+MOD,MOD))
        }
        mod=powers.get(n)
    }
    for(const x of log)mod=mod*(RES-8n)%MOD
    z={ex,log,rank,lex,mod}
    monos.set(key,z)
    return z
}
function compareKey(a,b){
    if(a===b)return 0
    if(a.rank!==b.rank)return a.rank-b.rank
    for(let i=a.lex.length-1;i>=0;i--)if(a.lex[i]!==b.lex[i])return a.lex[i]-b.lex[i]
    throw Error("duplicate monomial")
}
function logValue(ex){
    let t=0n
    for(let j=0;j<ex.length;j+=2)t=sum(t,form(0n,[monomial([],ex[j]),BigInt(ex[j+1])],1n))
    return t
}
function shift(t,ex,d){
    // Multiply by 2^(sum m_i e_i + d).
    demand(typeof d==="bigint"&&d>-170n&&d<170n)
    if(typeof t==="bigint")t=new Counter(t,[],1n)
    const v=[]
    if(t.a)v.push(monomial(ex),t.a)
    for(let j=0;j<t.v.length;j+=2){
        const a=t.v[j]
        v.push(monomial(mergeP(ex,a.ex),a.log),t.v[j+1])
    }
    for(let j=2;j<v.length;j+=2)demand(compareKey(v[j-2],v[j])<0)
    const r=form(0n,v,t.d)
    return d<0n?divide(r,1n<<(-d)):mul(r,1n<<d)
}
function leading(x){
    demand(x instanceof Counter&&sign(x)>0)
    const t=x.v[x.v.length-2]
    demand(!t.log.length&&t.ex.length>0)
    return t.ex
}

function product(a,b){
    if(typeof a==="bigint")return mul(b,a)
    if(typeof b==="bigint")return mul(a,b)
    const d=a.d*b.d
    let u=form(a.a*b.a,[],1n)
    for(let i=0;i<a.v.length;i+=2){
        const k=a.v[i]
        if(b.a!==0n)u=sum(u,form(0n,[k,a.v[i+1]*b.a],1n))
        for(let j=0;j<b.v.length;j+=2){
            const h=b.v[j]
            const m=monomial(mergeP(k.ex,h.ex),[...k.log,...h.log].sort((l,r)=>l-r))
            u=sum(u,form(0n,[m,a.v[i+1]*b.v[j+1]],1n))
        }
    }
    if(a.a!==0n)for(let j=0;j<b.v.length;j+=2)
        u=sum(u,form(0n,[b.v[j],a.a*b.v[j+1]],1n))
    return divide(u,d)
}


// The relabeled and reflected 0LE machine. A0 is the unique halt.
const MACHINE="---0LB_0LC1LD_1LE1LB_1LA0RF_1LG0LE_1RD1RG_1LF0RG"
const actions=MACHINE.split("_").map(s=>[s.slice(0,3),s.slice(3)])
const bits={X:"10",P:"10110",Z:"110",0:"0",1:"1"}
const X=bits.X,P=bits.P,Z=bits.Z
const memo=new Map()
function literal(src,q="B",x=src.length-1,left=false){
    const ones=new Set()
    for(let i=0;i<src.length;i++)if(src[i]==="1")ones.add(i)
    let a=0,n=0
    while(x<src.length&&(x>=0||left)){
        demand(++n<4000,"unproved local move")
        const w=actions[q.charCodeAt(0)-65][Number(ones.has(x))]
        if(w==="---"){ q="halt"; break }
        if(w[0]==="1")ones.add(x);else ones.delete(x)
        x+=w[1]==="R"?1:-1
        a=Math.min(x,a);q=w[2]
    }
    let out=""
    for(let i=left?a:0;i<src.length;i++)out+=ones.has(i)?1:0
    if(left)out=out.replace(/^0+/,"")
    return {q,x,out}
}
function arc(src,q,out,to,x=q==="B"?src.length-1:0,left=false){
    const a=literal(src,q,x,left)
    demand(a.out===out&&a.q===to&&a.x===(to==="B"?-1:src.length),
           "bad arc "+src+" "+q+" "+JSON.stringify(a))
}
function primitive(){
    arc("","B",P,"F",-1,true)
    arc(X,"B",X,"B")
    arc(X,"F",X,"G")
    arc(X,"G",X,"F")
    arc("00000","B",P,"F")
    arc(P+"0","B","010101","D")
    arc(X,"D","01","D")
    arc("10","D","01","B",1)
    arc("01","F",X,"F")
    arc("100","F",Z,"F")
    arc("1","F","1","G")
    arc("1","G","0","G")
    arc(Z,"F",Z,"F")
    arc("1110","F",X+X,"F")
}
const tests=new Set()
function band(i){
    if(tests.has(i))return
    demand(i>=1&&i<=32&&Number.isInteger(i))
    const src=P+Z.repeat(i-1),o="0"+Z.repeat(i-1)+"1110"
    arc(src,"B",o,"B")
    arc(X+o,"G",Z.repeat(i)+X+X,"F",2)
    if(i===1)arc(o,"F",P,"F")
    else if(i===2)arc(o,"F",X+X+"00"+X,"F")
    else arc(o,"F",X+X+"0"+X+Z.repeat(i-3)+X+X,"F")
    tests.add(i)
}
// Words are arrays of [letter, positive multiplicity]. K denotes a stored
// word on P and XX with P on both ends, regenerated only while passive.
const OPEN=Symbol("reopen"), FENCE=9999999n
function last(w,c){return w.length&&w[w.length-1][0]===c?w[w.length-1][1]:0n}
function take(w,c,n=1n){
    const t=plus(last(w,c),-n),d=cmp(t)
    demand(d>=0,"cannot take "+c)
    if(!d)w.pop()
    else w[w.length-1]=[c,t]
}
function push(w,c,n=1n){
    if(n===0n)return
    const t=cmp(n)
    demand(t>=0,"negative run "+c)
    if(!t)return
    if(c==="K"){w.push([c,n]);return}
    const a=w.length?w[w.length-1][0]:""
    if(c===a){w[w.length-1]=[c,plus(n,last(w,c))];return}
    if(a==="1"&&(c==="0"||c==="X"||c==="P")){
        take(w,"1")
        push(w,c==="0"?"X":"Z")
        if(c==="P")push(w,"Z")
        push(w,c,plus(n,-1n));return
    }
    if(c==="Z"&&a==="X"){
        take(w,"X")
        push(w,"P");push(w,c,plus(n,-1n));return
    }
    w.push([c,n])
}
function append(w,...terms){
    for(const t of terms){
        if(typeof t==="string"){ for(const c of t)push(w,c) }
        else if(t.length&&typeof t[0]==="string")push(w,t[0],t[1])
        else for(const [c,n] of t)push(w,c,n)
    }
    return w
}
function word(...terms){return append([],...terms)}
function parse(s){
    const w=[]
    for(let j=0;j<s.length;){
        const c=s.startsWith(P,j)?"P":s.startsWith(X,j)?"X":s.startsWith(Z,j)?"Z":s[j]
        push(w,c)
        j+=bits[c].length
    }
    return w
}
function display(w){
    return w.map(([c,n])=>c+(n===1n?"":"("+short(endpoint(n,0))+")")).join(".")
}
function cut(w,count){
    let s=""
    while(w.length&&s.length<count){
        const [c,n]=w[w.length-1]
        if(c==="K")break
        const unit=bits[c]
        let t=BigInt(Math.ceil((count-s.length)/unit.length))
        if(cmp(n,t)<0)t=fixed(n)
        take(w,c,t)
        s=unit.repeat(Number(t))+s
    }
    if(s.length>count){
        append(w,parse(s.slice(0,-count)))
        s=s.slice(-count)
    }
    return s
}
function base(w){
    if(!w.length){push(w,"P");return "F"}
    if(cmp(last(w,"0"),5n)>=0){
        take(w,"0",5n);push(w,"P");return "F"
    }
    const s=cut(w,16),left=w.length===0,key=(left?"L":"A")+s
    let r=memo.get(key)
    if(!r){
        const a=literal(s,"B",s.length-1,left)
        r={q:a.q,x:a.x,output:parse(a.out)}
        memo.set(key,r)
    }
    if(r.q==="halt")return r.q
    if(r.x<0){
        if(w.length&&last(w,"K")!==0n)throw OPEN
        throw Error("long left excursion "+s+" "+r.q)
    }
    demand(r.q==="F"||r.q==="G","unexpected local end "+r.q+" "+s)
    append(w,r.output)
    return r.q
}
function move(src){
    checker.steps++
    let w=src.slice()
    const right=[]
    while(w.length){
        const [c,n]=w[w.length-1]
        if(c==="K"&&n===FENCE)throw Error("passed the left boundary")
        if(c==="K"||c==="P"||c==="X"){
            w.pop();right.push([c==="K"?-1:c==="X"?0:1,n]);continue
        }
        if(c==="Z"&&w.length>1){
            const pre=w[w.length-2][0]
            if(pre==="K")throw OPEN
            if(pre==="P"){
                const z=fixed(n)
                demand(z<=31n)
                w.pop();take(w,"P")
                right.push([Number(z)+1,1n]);continue
            }
        }
        break
    }

    let p=0n
    if(cmp(last(w,"0"),1n)===0){
        take(w,"0")
        p=last(w,"P")
        if(p!==0n)w.pop()
        if(last(w,"K")!==0n)throw OPEN
        // A final P may also straddle a run of Z's.
        if(last(w,"Z")!==0n){
            const t=cut(w,5)
            if(t.length<5&&w.length)throw OPEN
            if(t===P)p=plus(p,1n)
            else append(w,parse(t))
        }
        push(w,"0")
    }
    function consume(){
        if(!right.length)return 0
        let [i,n]=right[right.length-1]
        if(i<0)throw OPEN
        demand(i>0)
        take(right,i)
        band(i)
        return i
    }
    let q
    if(p!==0n){
        // Pass across P^p 0 and X^k 0. Rejoin the right part
        // at X^(k+2p) 0 1^p Z^(i-1) 1110.
        let k=right.length&&right[right.length-1][0]===0?right.pop()[1]:0n
        const i=consume()
        if(!i)return {q:"D"}
        k=plus(k,plus(p,p))
        const a=move(w)
        if(a.q==="halt")return a
        demand(a.q==="G"||a.q==="F","unresolved inner call "+a.q)
        w=a.w
        if(a.q==="G"){push(w,"X");k=plus(k,-1n)}
        if(odd(k)){
            append(w,["X",plus(k,-1n)],"Z")
            if(i===1)append(w,"X",["0",p],"X")
            else append(w,"X",["0",plus(p,-1n)],"X",["Z",BigInt(i-2)],"XX")
        }else{
            push(w,"X",k)
            if(i===1)append(w,"XX",["0",plus(p,-1n)],"X")
            else if(cmp(p,1n)===0)append(w,"X",["Z",BigInt(i-1)],"XX")
            else append(w,"XX",["0",plus(p,-2n)],"X",["Z",BigInt(i-2)],"XX")
        }
        q="F"
    }else q=base(w)
    if(q==="halt")return {q}
    while(right.length){
        const [i,n]=right[right.length-1]
        if(i===-1){
            if(q!=="F")throw OPEN
            right.pop();push(w,"K",n);continue
        }
        if(i===0){
            right.pop();push(w,"X",n)
            if(odd(n))q=q==="F"?"G":"F"
        }else if(q==="G"){
            consume()
            demand(last(w,"X")!==0n,"G not preceded by X")
            take(w,"X");append(w,["Z",BigInt(i)],"XX");q="F"
        }else if(i===1){
            band(1);right.pop();push(w,"P",n)
        }else if(consume()===2)append(w,"XX00X")
        else append(w,"XX0X",["Z",BigInt(i-3)],"XX")
    }
    return {w,q}
}

// A growing left part. For Q>=100 its prefix
// P X^(20Q-34) 0^(5Q-38) has an autonomous run of 31Q-7 passes.
// It doubles Q and inserts X^6 P X^20 P^(Q-15) before the suffix.
// The right suffix need only admit that many independent F traversals.
const FROZEN=10000000n
const records=[],protectedBands=new Map(),sweeps=[]
function header(q){
    return word("P",["X",sum(mul(q,20n),-34n)],["0",sum(mul(q,5n),-38n)])
}
function bandQ(q){
    return word(["X",6n],"P",["X",20n],["P",sum(q,-15n)])
}
function crossing(start,goal,unit=31n,adjust=7n){
    if(!top(goal))return null
    const small=typeof start==='bigint'
    const ex=mergeP(leading(goal),small?[]:leading(start),-1)
    if(!ex.length||ex[ex.length-1]<0)return null
    const logarithm=logValue(ex)
    let d=0n
    let A=(small?start:start.v[start.v.length-1])*unit*goal.d
    let B=goal.v[goal.v.length-1]*(small?1n:start.d)
    while(A>B){B*=2n;d--}
    while(2n*A<=B){A*=2n;d++}
    for(let j=0;j<2;j++,d--){
        const k=sum(logarithm,d),next=shift(start,ex,d)
        const elapsed=sub(mul(sub(next,start),unit),mul(k,adjust))
        if(sign(sub(elapsed,goal))>0)continue
        demand(cmp(k,500n)>0&&sign(elapsed)>0)
        demand(sign(sub(sum(elapsed,sum(mul(next,unit),-adjust)),goal))>0)
        return {k,next,d,ex,elapsed}
    }
    throw Error("power boundary")
}
function doubleIf(all,left,options){
    const idx=all.findLastIndex(([c])=>c==='0')
    if(idx<2)return
    const v=all.slice(idx-2)
    const anchor=idx>2?all[idx-3]:null
    if(anchor&&anchor[0]!=='0')return
    if(anchor&&!top(anchor[1]))return
    if(v.length<4||v[0][0]!=="P"||v[0][1]!==1n||v[1][0]!=="X"||v[2][0]!=="0")return
    const z=v[2][1]
    if(rem(z,5n)!==2n||sub(v[1][1],sum(mul(z,4n),118n))!==0n)return
    const q=divide(sum(z,38n),5n)
    if(cmp(q,100n)<0)return
    let goal=left
    const oddRuns=[]
    for(let i=3;i<v.length;i++){
        const [c,n]=v[i]
        if(passive(c,n))continue
        if(c!=="X"||v[i+1]?.[0]!=="P"||v[i+1][1]!==1n||v[i+2]?.[0]!=="X"||odd(v[i+2][1]))return
        const h=divide(sum(n,-1n),2n)
        if(sign(sub(h,goal))<0)goal=h
        oddRuns.push(i)
    }
    let cross=crossing(q,goal)
    if(!cross)return
    if(anchor){
        const b=crossing(q,sum(anchor[1],-5n),50n,18n)
        if(!b)return
        if(sign(sub(b.k,cross.k))<0)cross=b
    }
    const {next,k}=cross
    const elapsed=sub(mul(sub(next,q),31n),mul(k,7n))
    demand(sign(sub(goal,elapsed))>=0)
    let depth=options.wings||8
    demand(depth%4===0)
    if(rem(q,5n)===1n)depth+=2
    const front=depth+Number(rem(sub(k,2n*BigInt(depth)),4n))
    demand(depth>=1&&depth<=75&&cmp(k,BigInt(2*depth+2))>=0)
    const word1=anchor?all.slice(0,idx-3):[]
    if(anchor){
        const cost=sub(mul(sub(next,q),50n),mul(k,18n))
        const z1=sub(anchor[1],cost)
        demand(cmp(z1,5n)>=0)
        push(word1,"0",z1)
    }
    append(word1,header(next))
    for(let i=1;i<=front;i++)append(word1,bandQ(divide(next,1n<<BigInt(i))))
    // All the omitted terms consist of P and XX. Expose the very first
    // X^6 so the passive segment starts and ends with P.
    const marker=FROZEN+BigInt(protectedBands.size)
    append(word1,["X",6n],["K",marker])
    protectedBands.set(marker,{kind:"bands",q0:mul(q,1n<<BigInt(depth)),
        q1:divide(next,1n<<BigInt(front)),b:divide(sum(k,BigInt(-depth-front)),4n)})
    for(let i=depth-1;i>=0;i--)append(word1,bandQ(mul(q,1n<<BigInt(i))))
    const rest=v.slice()
    for(const i of oddRuns){
        const a=sub(rest[i][1],mul(elapsed,2n)),b=sum(rest[i+2][1],mul(elapsed,2n))
        demand(cmp(a)>0)
        rest[i]=["X",a];rest[i+2]=["X",b]
    }
    append(word1,rest.slice(3))
    const result={v:word1,left:sub(left,elapsed)}
    records.push([top(q),top(goal),cross.ex.join(","),Number(cross.d),oddRuns.length,short(result.left),v.length])
    if(options.onDouble)options.onDouble(result,records[records.length-1])
    return result
}

function fbar(q){
    demand(rem(q,5n)===4n)
    function p(m,d,n){return ["P",sum(divide(sum(mul(q,m),-d),5n),-n)]}
    return word(p(8n,2n,8n),["X",24n],p(4n,1n,13n),["X",24n],p(2n,3n,7n),["X",26n],p(1n,4n,2n),["X",26n])
}
function sweepSum(v,left,options){
    const i=v.findLastIndex(([c],a)=>c==="K"&&["0","Z","1"].includes(v[a+1]?.[0]))
    if(i>0&&protectedBands.get(v[i][1]).kind!=="bands")return closer(v,left,i,options)
    demand(i>=2&&v[i-1][0]==="X"&&v[i-1][1]===6n)
    const item=protectedBands.get(v[i][1])
    demand(item?.kind==="bands","unreadable sweep "+item?.kind)
    const {q0,q1,b}=item
    demand(rem(q0,5n)===rem(q1,5n)&&cmp(q0,3000n)>=0&&cmp(b,50n)>0&&cmp(b,BigInt(2*(options.edges||2)+4))>0)
    const gap=sub(q1,q0),w=v.slice(0,i-1)
    const u=v[i+2][1]
    demand(v[i+1][0]==="0"&&v[i+1][1]===1n&&v[i+2][0]==="X"&&!odd(u)&&cmp(u,100n)>=0)
    let spent
    if(rem(q0,5n)===4n){
        demand(matches(v.slice(i+3,i+7),word("PXP",["X",24n])))
        spent=sum(divide(gap,5n),mul(b,66n))
        const z=sub(sum(u,mul(gap,2n)),mul(b,56n))
        append(w,"0",["X",z],"PXP",["X",24n])
        const n=options.edges||2
        for(let j=1;j<=n;j++)append(w,fbar(divide(q1,1n<<BigInt(4*j))))
        const m=FROZEN+BigInt(protectedBands.size)
        protectedBands.set(m,{kind:"F-bars",q0,q1,b,n})
        append(w,["K",m],["X",26n])
        for(let j=n-1;j>=0;j--)append(w,fbar(mul(q0,1n<<BigInt(4*j))))
        append(w,passSuffix(v.slice(i+7),spent))
    }else if(rem(q0,5n)===2n){
        demand(matches(v.slice(i+3,i+5),word("P",["X",26n]))&&v[i+5][0]==="P")
        const r=v[i+5][1]
        demand(cmp(r,50n)>=0)
        const a=product(b,sum(sub(u,mul(q0,2n)),311n))
        const c=mul(product(b,sum(b,-1n)),24n)
        spent=sub(sum(a,divide(mul(gap,11n),15n)),c)
        const z=sub(sum(u,mul(gap,2n)),mul(b,48n))
        append(w,"0",["X",z],"P",["X",26n],["P",8n])
        const n=options.edges||2
        for(let j=1;j<=n;j++)append(w,cbar(divide(q1,1n<<BigInt(4*j))))
        const m=FROZEN+BigInt(protectedBands.size)
        protectedBands.set(m,{kind:"CE-bars",q0,q1,b,n})
        append(w,["K",m],["X",170n])
        for(let j=n-1;j>=0;j--)append(w,cbar(mul(q0,1n<<BigInt(4*j))))
        push(w,"P",sum(r,-8n))
        append(w,passSuffix(v.slice(i+6),spent))
    }else if(rem(q0,5n)===0n&&matches(v.slice(i+3,i+7),word("PXP",["X",24n]))){
        spent=sum(divide(gap,5n),mul(b,314n))
        const z=sub(sum(u,mul(gap,2n)),mul(b,108n))
        append(w,"0",["X",z],"PXP",["X",24n])
        const n=options.edges||2
        for(let j=1;j<=n;j++)append(w,abar(divide(q1,1n<<BigInt(2*j))))
        const m=FROZEN+BigInt(protectedBands.size)
        protectedBands.set(m,{kind:"A-bars",q0,q1,b,n})
        append(w,["K",m],["X",26n])
        for(let j=n-1;j>=0;j--)append(w,abar(mul(q0,1n<<BigInt(2*j))))
        append(w,passSuffix(v.slice(i+7),spent))
    }else if(rem(q0,5n)===0n){
        demand(matches(v.slice(i+3,i+5),word("P",["X",26n]))&&v[i+5][0]==="P")
        const r=v[i+5][1]
        demand(cmp(r,50n)>=0)
        spent=sum(divide(gap,5n),mul(b,314n))
        const z=sub(sum(u,mul(gap,2n)),mul(b,108n))
        append(w,"0",["X",z],"P",["X",26n],["P",8n])
        const n=options.edges||2
        for(let j=1;j<=n;j++)append(w,zbar(divide(q1,1n<<BigInt(2*j))))
        const m=FROZEN+BigInt(protectedBands.size)
        protectedBands.set(m,{kind:"Z-bars",q0,q1,b,n})
        append(w,["K",m],["X",170n])
        for(let j=n-1;j>=0;j--)append(w,zbar(mul(q0,1n<<BigInt(2*j))))
        push(w,"P",sum(r,-8n))
        append(w,passSuffix(v.slice(i+6),spent))
    }else throw Error("unknown family "+rem(q0,5n))
    demand(sign(spent)>0&&sign(sub(left,spent))>0)
    sweeps.push([short(q0),short(q1),short(spent)])
    return {v:w,left:sub(left,spent)}
}
function passSuffix(tail,t){
    const w=tail.slice()
    for(let i=0;i<w.length;i++){
        const [c,n]=w[i]
        if(passive(c,n))continue
        demand(c==="X"&&w[i+1]?.[0]==="P"&&w[i+1][1]===1n&&w[i+2]?.[0]==="X"&&!odd(w[i+2][1]),"complex suffix")
        w[i]=["X",sub(n,mul(t,2n))]
        w[i+2]=["X",sum(w[i+2][1],mul(t,2n))]
        demand(cmp(w[i][1])>0,"interrupted traversals")
    }
    return w
}
function cbar(q){
    demand(rem(q,5n)===2n)
    function p(m,d,n){return ["P",sum(divide(sum(mul(q,m),-d),5n),-n)]}
    return word(p(8n,1n,61n),["X",170n],p(4n,3n,16n),["X",24n],p(2n,4n,10n),["X",2n],"P",["X",6n],p(1n,2n,56n),["X",170n])
}
function zbar(q){
    const p=divide(q,5n)
    return word(["P",sum(mul(p,2n),-11n)],["X",26n],["P",sum(p,-53n)],["X",170n])
}
const entered=[]
function closer(v,left,i,options){
    const m=v[i][1],obj=protectedBands.get(m)
    const {n,q0,q1,b,kind}=obj
    const q=(kind==="Z-bars"||kind==="A-bars")?2n:4n
    const at=obj.entered||n
    const next=mul(q0,1n<<BigInt(at)*q)
    const out=kind==="A-bars"?abar(next):kind==="Z-bars"?zbar(next):kind==="F-bars"?fbar(next):cbar(next)
    const end=out.at(-1)
    const steps=checker.steps
    const special=v.slice(i+1).filter(([c,n])=>!passive(c,n))
    const seen=[at,steps,v.length,special.length,display(v.slice(i+1,i+7))]
    entered.push(seen)
    if(options.stopAt&&at>=options.stopAt||cmp(b,BigInt(2*at+2))<=0)throw Error("stop expansion")
    obj.entered=at+1
    return {v:word(v.slice(0,i+1),end,out.slice(0,-1),v.slice(i+1)),left}
}
function abar(q){
    const p=divide(q,5n)
    return word(["P",sum(mul(p,2n),-53n)],["X",170n],["P",sum(p,-11n)],["X",26n])
}

// Hide restored subwords in long stretches of P and XX. A K can be
// peeled in B and traversed in F. If touched in any other way it is
// expanded. Markers persist unchanged throughout a loop proof.
function passive(c,n){return c==="K"||c==="P"||c==="X"&&!odd(n)}
function pack(v,depth){
    const w=[],blocks=[]
    let i=0
    const right=2+3*depth,left=5+4*depth
    while(i<v.length){
        let j=i
        while(j<v.length&&passive(v[j][0],v[j][1]))j++
        if(depth<3&&j-i>left+right+9){
            let a=i+(i?right:1),b=j-(j<v.length?left:0)-1
            while(a<b&&v[a][0]!=="P")a++
            while(b>a&&v[b][0]!=="P")b--
            demand(a<=b&&v[a][0]==="P"&&v[b][0]==="P")
            w.push(...v.slice(i,a))
            const id=blocks.push(v.slice(a,b+1))
            w.push(["K",BigInt(id)])
            w.push(...v.slice(b+1,j))
        }else w.push(...v.slice(i,j))
        if(j<v.length)w.push(v[j])
        i=j+1
    }
    function unpack(out){
        const v=[]
        let id=0
        for(const [c,n] of out){
            if(c==="K"&&n<FROZEN){
                demand(n===BigInt(id+1))
                append(v,blocks[id++])
            }else push(v,c,n)
        }
        demand(id===blocks.length)
        return v
    }
    return {w,unpack}
}
function matches(w,target,b){
    if(w.length!==target.length)return false
    for(let i=0;i<w.length;i++){
        if(w[i][0]!==target[i][0]||sub(endpoint(w[i][1],b),target[i][1])!==0n)return false
    }
    return true
}
function diff(a,b){
    const d=[]
    if(a.length!==b.length)return null
    for(let i=0;i<a.length;i++){
        if(a[i][0]!==b[i][0])return null
        const t=sub(b[i][1],a[i][1])
        if(typeof t!=="bigint"||t%2n)return null
        if(a[i][0]==="K"&&t!==0n)return null
        d.push(t)
    }
    return d
}
function skipRuns(a,d,n,range=false){
    return a.map(([c,x],i)=>{
        if(d[i]===0n)return [c,x]
        const b=sum(x,mul(n,d[i]))
        if(sign(b)<=0)throw SPLIT
        return [c,range?new Range(x,b):b]
    })
}
function boundCycles(a,d,left,k,cut){
    let n=null
    for(let i=0;i<d.length;i++){
        if(d[i]>=0n)continue
        const t=quotient(sum(a[i][1],-cut),-d[i])
        if(n===null||sign(sub(t,n))<0)n=t
    }
    if(n===null)return null
    if(sign(sub(mul(n,k),left))>0)n=quotient(left,k)
    return n
}
function jump(a,w,left,period,cut){
    const d=diff(a,w)
    if(!d)return null
    const k=BigInt(period),p=sum(left,k)
    const n=boundCycles(a,d,p,k,cut)
    if(n===null||cmp(n,4n)<0)return null
    // With a fixed parity in each position, follow all copies of a period
    // simultaneously, checking every conditional branch at both endpoints.
    checker.proof++
    try{
        const end=skipRuns(a,d,n)
        let v=skipRuns(a,d,sum(n,-1n),true)
        for(let i=0;i<period;i++){
            const t=move(v)
            if(t.q!=="F")return null
            v=t.w
        }
        if(!matches(v,w,false)||!matches(v,end,true))return null
        checker.passed++
        return {w:end,spent:mul(sum(n,-1n),k)}
    }catch(e){
        if(e===SPLIT||e===OPEN)return null
        throw e
    }
}
function shape(w,cut){
    let s=""
    for(const [c,n] of w){
        s+=c
        if(typeof n==="bigint"&&n<=cut)s+=n
        else s+=odd(n)?"o":"e"
    }
    return s
}
function runEven(v,left,options={}){
    const cut=BigInt(options.cut||8n),limit=options.limit||900000
    let depth=0,count=0,jumps=0
    while(cmp(left)>0){
        const p=pack(v,depth)
        const seen=new Map()
        let i=0,w=p.w,renew=null
        for(;i<600;i++){
            if(cmp(left)===0)return {v:p.unpack(w),left,count,jumps,q:"empty"}
            if(w.every(([c,n])=>passive(c,n))){
                v=p.unpack(w)
                v=word(["P",left],v)
                return {v,left:0n,count,jumps,q:"bare"}
            }
            demand(count++<limit,"orbit unfinished at "+count)
            const r0=w.findLastIndex(([c])=>c==="0")
            if(r0>=2&&w[r0-2][0]==="P"&&w[r0-2][1]===1n&&w[r0-1][0]==="X"&&(top(w[r0][1])||w[r0][1]>4500n)){
                renew=doubleIf(p.unpack(w),left,options)
                if(renew)break
            }
            const key=shape(w,cut),old=seen.get(key)
            if(old){
                const a=jump(old.w,w,left,i-old.i,cut)
                if(a){
                    w=a.w;left=sub(left,a.spent);jumps++;seen.clear()
                    demand(sign(left)>=0)
                    continue
                }
            }
            seen.set(key,{w,i})
            let t
            try{t=move(w)}catch(e){
                if(e===OPEN)break
                throw e
            }
            if(t.q!=="F"){
                return {v:p.unpack(w),left,count,jumps,q:t.q}
            }
            left=sum(left,-1n)
            w=t.w
        }
        if(renew){ v=renew.v;left=renew.left;depth=0;continue }
        v=p.unpack(w)
        depth=i?0:depth+1
        if(depth>3){
            const z=sweepSum(v,left,options)
            v=z.v;left=z.left;depth=0
        }
    }
    return {v,left,count,jumps,q:"empty"}
}

function vector(level,first=0,born=0){
    return Array.from({length:7-first},(_,i)=>({level,born,off:BigInt(2*(first+i)-6)}))
}
const sources=[],birth=[],work=[]
function height(item,note){
    demand(item!==undefined,"untracked entry")
    const x=atom([note,short(item.level),String(item.off)])
    sources[checker.h]=item.level;birth[checker.h]=item.born
    return sum(sub(x,mul(item.level,2n)),item.off)
}
function init(which){
    const s={z:0,y:0n,folds:0,groups:0,events:[],line:0,which}
    if(which==="F"){
        const D=sum(atom("D"),-10n),g=sum(atom("g"),-10n),e=sum(atom("e"),-8n)
        const J=sum(divide(sum(g,2n),4n),divide(sum(D,2n),4n))
        const N=sum(sum(e,g),6n)
        const b=height(vector(J)[0],"b"),c=height(vector(J)[0],"c")
        demand(odd(divide(c,2n))&&odd(J)===false)
        s.j=sum(sum(J,divide(N,4n)),divide(sum(c,-2n),4n))
        s.v=word(["P",sum(divide(c,2n),1n)],["X",b],"P")
        s.V=vector(J,1)
    }else{
        demand(which==="CE")
        const C=sum(atom("C"),-10n),a=sum(atom("a"),-18n)
        const b=sum(atom("b"),-16n),c=sum(atom("c"),-14n)
        const p=sum(divide(a,2n),2n)
        const N=sum(sum(b,mul(p,2n)),2n)
        s.j=sum(10n,sum(divide(sum(a,-2n),4n),divide(sum(C,2n),4n)))
        s.v=word("P",["X",N],["0",sum(p,-2n)])
        s.y=sum(c,1n)
        s.V=vector(6n,3).slice(0,3)
    }
    return s
}
function record(s,kind,data=[]){
    if(["F","R","R4","XY"].includes(kind)){
        const level=kind==="R4"?sum(s.j,-1n):s.j
        work.push([s.line,kind,level])
    }
    s.events.push([s.line,kind,short(s.y),short(s.j),s.z,top(s.j),checker.h,s.v.length,...data])
}
function fold(s){
    append(s.v,["X",s.y],"ZZ")
    s.y=height(s.V.shift(),"fold")
    s.j=sum(s.j,-1n)
    s.folds++
    record(s,"W")
}
function evens(s,n){
    demand(cmp(n)>=0)
    s.j=sum(s.j,quotient(sum(n,BigInt(1-s.z)),2n))
    if(odd(n))s.z^=1
}
function direct(s){
    if(!sign(s.y))fold(s)
    for(let t=0;t<10;t++){
        demand(cmp(s.j,10n)>0&&cmp(s.y,0n)>0)
        const a=move(s.v)
        if(a.q==="halt")return true
        if(a.q==="D"||(a.q==="G"&&cmp(s.y,1n)===0)){
            fold(s)
            continue
        }
        if(a.q==="G"){
            push(a.w,"X")
            s.y=sum(s.y,-1n)
        }else demand(a.q==="F")
        s.v=a.w
        if(!odd(s.y)){
            demand(cmp(s.y,2n)>=0)
            s.y=sum(s.y,-2n)
            evens(s,1n)
            record(s,"E")
        }else if(s.z===0){
            const b=s.V[1]
            demand(!!b&&s.V.length>=3)
            s.V=[{level:b.level,born:b.born,off:b.off-2n},...vector(s.j,1,s.line)]
            s.y=sum(s.y,-1n)
            s.groups++;s.lastF=s.j
            record(s,"F")
        }else{
            demand(cmp(s.y,3n)>=0&&s.V.length>=3)
            s.y=sum(height(s.V[0],"reset"),-1n)
            s.j=sum(s.j,-1n);s.z=0
            s.V=vector(s.j,0,s.line)
            append(s.v,"00")
            s.groups++
            record(s,"R")
        }
        return false
    }
    throw Error("fold limit")
}
function next(s,options){
    s.line++
    if(last(s.v,"X")!==0n)s.y=sum(s.y,s.v.pop()[1])
    demand(cmp(s.j,10n)>0&&sign(s.y)>=0)
    if(!sign(s.y)||odd(s.y)){
        const n=last(s.v,"0"),a=s.v[s.v.length-2]
        if(odd(s.y)&&a&&a[0]==="X"&&cmp(n,2n)===0&&s.z===0&&cmp(a[1],4n)>=0){
            // Repeat XY -> YX. The h shift cancels the extra X each time.
            demand(s.V.length>=3)
            s.v.splice(-2,1)
            s.V=vector(s.j,0,s.line)
            s.groups++
            record(s,"XY",[short(a[1])])
            return false
        }
        if(odd(s.y)&&a&&a[0]==="X"&&cmp(n,1n)===0&&cmp(a[1],2n)>=0&&cmp(s.y,3n)>=0){
            const k=quotient(a[1],2n)
            s.v.length-=2
            if(odd(a[1]))push(s.v,"X")
            push(s.v,"0")
            evens(s,k)
            record(s,"UX",[short(k)])
            return false
        }
        if(odd(s.y)&&s.z===1&&cmp(n,21n)>=0){
            demand(cmp(s.y,3n)>=0&&s.V.length>=3)
            const k=quotient(sum(n,-1n),4n)
            s.v.pop()
            push(s.v,"0",sum(n,mul(k,-4n)))
            const j=sum(s.j,-1n)
            s.y=sum(height(vector(j,0,s.line)[0],"four"),-1n)
            s.V=vector(j,0,s.line)
            s.groups++
            record(s,"R4",[short(k)])
            return false
        }
        return direct(s)
    }
    const left=divide(s.y,2n)
    const a=runEven(s.v,left,options)
    s.v=a.v
    const t=sub(left,a.left)
    s.y=mul(a.left,2n)
    evens(s,t)
    record(s,"T"+a.q,[a.count,a.jumps])
    if(a.q==="halt")return true
    if(sign(t))return false
    return direct(s)
}
function advance(s,steps,options={}){
    for(let i=0;i<steps;i++){
        const end=next(s,options)
        if(options.report)options.report(s)
        if(end){
            s.halt=true
            record(s,"halt")
            break
        }
    }
    return s
}
function summary(s){
    return [s.which,s.line,!!s.halt,s.folds,s.groups,checker.steps,checker.passed,checker.proof,checker.h,
            String(checker.worst).length,String(checker.needed),checker.divisions.size,s.events.slice(-1)]
}


// Universal small trace checks. A parameter belongs to N and each
// multiplicity is affine. Branches must hold at every nonnegative input.
class Form{
    constructor(a,b,c,d){this.v=[a,b,c,d]}
    test(k=0n){
        const [a,...v]=this.v
        if(a>k&&v.every(x=>x>=0n))return 1
        if(a<k&&v.every(x=>x<=0n))return -1
        throw Error("nonuniform comparison "+this.v+" :"+k)
    }
    parity(){
        demand(this.v.slice(1).every(x=>x%2n===0n),"varying parity "+this.v)
        return (this.v[0]&1n)===1n
    }
}
function affine(a,b=0n,c=0n,d=0n){
    if(!(b||c||d))return a
    return new Form(a,b,c,d)
}
function combine(a,b,s=1n){
    const x=a instanceof Form?a.v:[a,0n,0n,0n]
    const y=b instanceof Form?b.v:[b,0n,0n,0n]
    return affine(...x.map((v,i)=>v+s*y[i]))
}
function scale(a,k){
    return a instanceof Form?affine(...a.v.map(v=>v*k)):a*k
}
function less(a,b){return combine(a,b,-1n)}
function sameSize(a,b){return less(a,b)===0n}
function fmt(w){
    return w.map(([c,n])=>c+(n===1n?"":"{"+(n instanceof Form?n.v:n)+"}")).join(".")
}
function expect(a,b){
    const good=a.length===b.length&&a.every(([c,n],i)=>b[i][0]===c&&sameSize(n,b[i][1]))
    demand(good,"expected "+fmt(b)+" got "+fmt(a))
}
function passes(w,n){
    demand(typeof n==="bigint"&&n>=0n&&n<2000n)
    for(let i=0n;i<n;i++){
        let z
        try{z=move(w)}catch(e){throw Error("step "+i+" on "+fmt(w)+" "+String(e))}
        demand(z.q==="F","wrong return "+fmt(w)+" "+z.q)
        w=z.w
    }
    return w
}
function zeros(w,n){
    const i=w.findLastIndex(([c])=>c==="0")
    demand(i>=0&&cmp(n)>0)
    // Each remaining group of five writes P and the existing passive
    // suffix is restored, including all P's added on previous passes.
    demand(w.slice(i+1).every(([c,n])=>passive(c,n)),fmt(w))
    const a=w[i][1],b=less(a,scale(n,5n))
    demand(cmp(b)>0)
    return word(w.slice(0,i),["0",b],["P",n],w.slice(i+1))
}
function pairs(w,t){
    // X^(n+2) Y P X^v S -> X^n Y P X^(v+2) S in two passes.
    const i=w.findLastIndex(([c])=>c==="0")
    demand(i>=1&&w[i][1]===2n&&w[i-1][0]==="X"&&w[i+1][0]==="P"&&w[i+1][1]===1n&&w[i+2][0]==="X",fmt(w))
    demand(w.slice(i+2).every(([c,n])=>passive(c,n))&&cmp(t)>0&&!odd(t))
    const left=less(w[i-1][1],t)
    demand(cmp(left)>0)
    return word(w.slice(0,i-1),["X",left],"00P",["X",combine(w[i+2][1],t)],w.slice(i+3))
}
function caseSweep(mode,x,par,mod){
    const n=affine(420n+par,2n)
    const q=combine(scale(n,5n),x)
    const u=affine(mode==="D"?101n:100n,0n,2n)
    const r=affine(50n+mod,0n,0n,2n)
    const m=(label,k)=>[label,k]
    const xx=v=>m("X",v),pp=v=>m("P",v)
    const k=["K",FENCE]
    function start(mode,u,r){
        if(mode==="A")return word("0",xx(u),"PXP",xx(24n))
        if(mode==="B")return word("0",xx(u),"P",xx(4n),pp(r))
        if(mode==="C")return word("0",xx(u),"P",xx(26n),pp(r))
        if(mode==="D")return word("0",xx(u),pp(r))
        throw Error("unknown mode")
    }
    const entered=word(k,xx(6n),"P",xx(20n),pp(less(q,15n)),start(mode,u,r))
    let w=passes(entered,200n)

    w=zeros(w,less(n,300n))
    let time=less(n,100n)
    const a=combine(u,scale(q,2n))
    if(mode==="D"){
        w=passes(w,113n);time=combine(time,113n)

        const t=less(a,101n)
        w=pairs(w,t);time=combine(time,t)
    }
    let out,dt
    switch(mode+x){
        case "A4":dt=11n;out=word(start("A",less(a,28n)),pp(less(n,2n)),xx(26n));break
        case "A3":dt=12n;out=word(start("B",a,less(n,4n)),xx(26n));break
        case "A0":dt=11n;out=word(start("C",less(a,26n),less(n,3n)),xx(26n));break
        case "B1":dt=23n;out=word(start("B",a,less(n,10n)),xx(24n),pp(less(r,3n)));break
        case "B2":dt=22n;out=word(start("A",less(a,28n)),pp(less(n,8n)),xx(24n),pp(less(r,3n)));break
        case "B3":dt=23n;out=word(start("C",less(a,26n),less(n,8n)),xx(24n),pp(less(r,3n)));break
        case "C0":dt=146n;out=word(start("A",less(a,28n)),pp(less(n,53n)),xx(170n),pp(less(r,8n)));break
        case "C1":dt=147n;out=word(start("C",less(a,26n),less(n,53n)),xx(170n),pp(less(r,8n)));break
        case "C2":dt=148n;out=word(start("D",combine(a,3n),less(n,53n)),xx(170n),pp(less(r,8n)));break
        case "D4":dt=less(a,8n);out=word(start("B",combine(a,1n),less(n,7n)),xx(2n),"P",xx(6n),pp(less(r,3n)));break
        default:throw Error("unproved case")
    }
    w=passes(w,less(combine(n,dt),time))
    expect(w,word(k,out))
}
function testFamilies(){
    const list=["A4","A3","B1","B2","C2","D4","B3","C1","C0","A0"]
    for(const [m,a] of list)for(let p=0n;p<=1n;p++)for(let r=0n;r<=1n;r++){
        try{caseSweep(m,BigInt(a),p,r)}
        catch(e){throw Error(m+a+" "+p+" "+r+" "+String(e))}
    }
}

function growingChecks(){
    const x=n=>["X",n],p=n=>["P",n],z=n=>["0",n],k=["K",FENCE]
    for(const i of [0n,1n]){
        const Q=affine(100n+i,2n),M=less(scale(Q,20n),34n),d=less(scale(Q,10n),10n)
        for(const a of [null,affine(24n,0n,2n),affine(25n,0n,2n)]){
            const early=a===null?[]:word(k,z(a))
            const debit=r=>a===null?[]:word(k,z(less(a,r)))
            expect(passes(word(early,"P00P",x(M),p(less(Q,9n))),10n),
                word(debit(18n),"P",x(combine(M,15n)),p(less(Q,10n))))
            expect(passes(word(early,p(combine(d,1n)),"XP",x(scale(d,2n)),p(less(Q,11n))),35n),
                word(debit(14n),"P",x(less(scale(Q,40n),34n)),z(less(scale(Q,10n),38n)),
                     x(6n),"P",x(20n),p(less(Q,15n))))
        }
    }
    // At the last round bringing the zero supply down to at least five,
    // there are at least nineteen before the last block of 35.
    for(let n=19n;n<24n;n++){
        const Q=affine(100n,2n),d=less(scale(Q,10n),10n)
        expect(passes(word(k,z(n),p(combine(d,1n)),"XP",x(scale(d,2n)),p(less(Q,11n))),35n),
            word(k,z(n-14n),"P",x(less(scale(Q,40n),34n)),z(less(scale(Q,10n),38n)),
                 x(6n),"P",x(20n),p(less(Q,15n))))
    }
    for(const a of [0n,1n,2n,3n,4n,5n,6n,7n,affine(8n,2n),affine(9n,2n)]){
        for(const b of [0n,affine(2n,0n,2n)]){
            const start=word(k,x(a),"XX00P",x(b))
            expect(passes(start,2n),word(k,x(a),"00P",x(combine(b,2n))))
        }
    }
}

function witness(i){
    demand(i>0&&i<=checker.h)
    return form(0n,[monomial(exponentPair(i)),40n],1n)
}
// Verify the inequalities used in the quantitative argument and the
// provenance of the counters used as level caps. Time indices refer to
// calls of next(), not to individual machine transitions.
function bounds(s){
    const common=s.which==="CE"
    const chain=common?[2,6,10,13,20,31,39]:[2,5,9,16,22]
    const caps=common?[[6,4],[16,8],[32,10],[55,17],[76,29],[85,36],[103,42]]:
                      [[9,7],[26,11],[41,16],[51,24]]
    function strong(level,i){
        demand(sign(sub(mul(level,8n),witness(i)))>0,"level too small for H"+i)
    }
    for(let i=1;i<chain.length;i++)strong(sources[chain[i]],chain[i-1])
    demand(work.length===s.groups&&work.at(-1)[0]===s.line-1&&work.at(-1)[1]==="F")
    strong(s.lastF,chain.at(-1))
    demand(sub(s.V[1].level,s.lastF)===0n&&s.V[1].off===-4n&&s.V[1].born===s.line-1)
    let prior=0,count=0
    for(const [end,i] of caps){
        const start=count
        demand((i===4&&common||birth[i]<=prior),"late production H"+i+" at "+birth[i])
        for(;count<work.length&&work[count][0]<=end;count++){
            const [line,kind,level]=work[count]
            demand(sign(sub(witness(i),level))>0,"cap H"+i+" failed on "+line+kind)
        }
        demand(start<count)
        prior=end
    }
    demand(count===work.length)
    return chain.length
}

function terminal(s){
    const common=s.which==="CE"
    demand(s.halt&&s.line===(common?104:52)&&s.folds===(common?27:16))
    demand(s.groups===(common?36:18)&&checker.h===(common?47:26))
    demand(records.length===(common?3:2)&&sweeps.length===records.length)
    demand(s.events.at(-2)[1]==="Thalt"&&s.z===0&&cmp(s.y,2n)>=0&&!odd(s.y))
    const i=s.v.findLastIndex(([c])=>!["P","K","X"].includes(c))
    demand(matches(s.v.slice(i-2,i+2),word(["X",common?1n:967570367n],"0Z",["X",common?236n:36n])))
    // B traverses the remaining X, P words to the right of 00Z. No K
    // is to the right of the final active suffix.
    demand(s.v.slice(i+1).every(([c])=>c==="P"||c==="X"))
    const a=literal("00"+Z)
    demand(a.q==="halt"&&a.out==="01110"&&a.x===0)
    demand(move(s.v).q==="halt")
    return bounds(s)
}
function describe(k,book){
    const obj=book.get(k),{kind,q0,q1,n}=obj
    const group={"F-bars":fbar,"CE-bars":cbar,"A-bars":abar,"Z-bars":zbar}[kind]
    demand(group!==undefined)
    const factor=group===abar||group===zbar?4n:16n
    const lo=mul(q0,factor**BigInt(obj.entered||n)),hi=divide(q1,factor**BigInt(n))
    demand(sign(sub(hi,mul(lo,1000000n)))>0)
    return {kind,lo,hi,factor,group}
}
function align(a,b){
    // Reduce both opaque intervals to their common part. Reinsert all
    // terms that were stored in only one of the two opaque intervals.
    const result=[]
    for(const [c,k] of a.s.v){
        if(c!=="K"){ push(result,c,k);continue }
        let {kind,lo,hi,factor,group}=describe(k,a.book)
        const z=describe(k,b.book)
        demand(z.kind===kind)
        const carry=[]
        while(sign(sub(hi,z.hi))>0){
            hi=divide(hi,factor)
            append(result,group(hi))
            demand(sign(sub(hi,z.hi))>=0)
        }
        while(sign(sub(lo,z.lo))<0){
            const piece=group(lo)
            carry.push([piece.at(-1),...piece.slice(0,-1)])
            lo=mul(lo,factor)
            demand(sign(sub(lo,z.lo))<=0)
        }
        demand(sign(sub(hi,lo))>0)
        push(result,"K",k)
        for(const t of carry.reverse())append(result,t)
    }
    return result
}
function sameRun(a,b){
    demand(matches(align(a,b),align(b,a)))
    const s=a.s,t=b.s
    demand(s.z===t.z&&sub(s.j,t.j)===0n&&sub(s.y,t.y)===0n)
    demand(s.V.length===t.V.length&&s.V.every(({off,level,born},i)=>
        off===t.V[i].off&&born===t.V[i].born&&sub(level,t.V[i].level)===0n))
    demand(a.origins.length===b.origins.length)
    for(let i=1;i<a.origins.length;i++){
        if(a.origins[i]!==undefined)demand(sub(a.origins[i],b.origins[i])===0n)
    }
    demand(a.groups.length===b.groups.length&&a.groups.every(([i,c,j],k)=>
        i===b.groups[k][0]&&c===b.groups[k][1]&&sub(j,b.groups[k][2])===0n))
}
function differential(){
    let count=0
    for(let n=1;n<=8;n++)for(let j=0;j<3**n;j++){
        const src=j.toString(3).padStart(n,'0').split('').map(c=>["0",P,X][c]).join("")
        const actual=literal(src,"B",src.length-1,true)
        const prediction=move(parse(src))
        demand(prediction.q===actual.q)
        if(prediction.q==="F"||prediction.q==="G"){
            const out=prediction.w.map(([c,r])=>bits[c].repeat(Number(r))).join("").replace(/^0+/,"")
            demand(out===actual.out)
        }
        count++
    }
    demand(count===9840)
}
function prove(which,cut,wings,edges,output){
    checker.h=0;checker.atoms=[];checker.worst=0n;checker.needed=1n
    checker.proof=0;checker.passed=0;checker.steps=0
    sources.length=0;birth.length=0;work.length=0
    protectedBands.clear();entered.length=0;records.length=0;sweeps.length=0
    const s=advance(init(which),110,{cut,wings,edges})
    const depth=terminal(s)
    output(which+" halt on call "+s.line+", cut "+cut+", "+checker.passed+
        " verified loops, "+s.folds+" folds, "+checker.h+" exposed powers, "+
        records.length+" doubling sequences. Score above t_"+depth+", time below t_"+(depth+1)+".")
    return {s,book:new Map(protectedBands),origins:sources.slice(),groups:work.slice()}
}
function verify(output){
    primitive();differential();growingChecks();testFamilies()
    for(const which of ["CE","F"]){
        const a=prove(which,8n,8,2,output),b=prove(which,12n,12,5,output)
        sameRun(a,b)
    }
    output("Both replays agree, including all represented runs and the final active suffix.")
}
verify(console.log)
