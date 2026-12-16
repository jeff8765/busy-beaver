"""Four-stage finite checks for W211 and W205. Run with python -B verify.py.

The mathematical inductions are in PROOF.md. Parts are adapted from
maxilism's g12-return, CC BY 4.0. See ../CREDITS.md.
"""
from fractions import Fraction as F
from math import gcd,lcm
from time import monotonic

import induct as I
import phase as P
import replay as R
import pulse
import starts
from induct import Tag, raw, top
from phase import const, dc, fast, r
from pulse import vals, vmin

MACHINE = "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ"
DETOUR  = "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_0LF1RZ"
HALF = F(1,2)
BASIS = [
    [(1,0),(-4,HALF),(-4,HALF)],
    [(-1,HALF),(-3,HALF)],
    [(-1,HALF),(-3,HALF)],
    [(1,0),(-1,HALF),(-1,HALF)],
]
PERIOD = [55,46,46,95]
ORDINARY = [28654,22650,22650,47777]
EXCEPTION = [279351,393173,172460,551119]
SEED = [2006,4657,7578,8365]
LOSS = [41,40,40,82]
ETA = [52,52,78,160]
original_mod, original_divmod = I.Lin.__mod__, I.Lin.__divmod__
begin_time = monotonic()


def note(*args):
    print(round(monotonic()-begin_time,1),*args,flush=True)


def start(f):
    """Run the literal opening to TT. FourTM/GEntry.v continues to common_path."""
    q, p, ones, seen = 'A', 0, set(), {}
    for i in range(2019):
        seen.setdefault(q, i)
        q, b, d = R.rules[q, str(int(p in ones))]
        (ones.add if b == '1' else ones.discard)(p)
        p += d
    assert ''.join(seen) == 'ABCDEFG'
    assert list(seen.values()) == [0, 1, 2, 3, 13, 14, 15]
    assert P.table == R.table == MACHINE
    word = R.P*3+R.X+R.Y*2+R.X*2+(R.Y+R.X*4)*5+R.Y*2+R.X*12
    assert q == 'C' and p == 61 and p-len(word) == -42
    assert ones == {p-len(word)+i for i,c in enumerate(word) if c == '1'}
    print(MACHINE, "from blank, TT matched at 2019")
    return R.P*3+R.X+R.Y+R.X*3+R.Z, [], (f.fresh(10),False,3,None,None)


def checked_divmod(x, m):
    """The prescribed remainder must give an exact affine quotient."""
    q, r = original_divmod(x, m)
    assert m > 0 and 0 <= r < m
    assert P.const(x) == m*P.const(q)+r
    assert P.dc(x) == {k: m*v for k, v in P.dc(q).items()}
    return q, r


def word(xs, p, epoch):
    assert len(xs) in (2,3)
    name = "p1000000010101x110" if len(xs)==3 else "p100000001010110"
    j,a = xs[-2:]
    return name, [p,*xs[:-2]], (0,False,j,Tag((a,6),epoch),Tag((a,4),epoch))


def demand(w, ns, st, epoch):
    xs = [*ns[1:], st[2], st[3][0]]
    assert (w,ns,st)==word(xs,ns[0],epoch)
    assert st[3].e==st[4].e==epoch
    return xs


def mark(xs):
    return [x+fast.make(0,{-i:P.B}) for i,x in enumerate(xs,1)]


def isolate(ys,v,shift):
    return [fast.make(y.c+d,{k:t for k,t in dc(y).items() if k<0 or k>v})
            for y,d in zip(ys,shift,strict=True)]


def dot(x,y):
    return sum(a*b for a,b in zip(x,y,strict=True))


def rank_one(A):
    """Recover a primitive row from the first row. Verify all entries."""
    den = lcm(*(x.denominator for x in A[0]))
    col = [int(den*x) for x in A[0]]
    assert col[0]
    g = gcd(*col) * (1 if col[0]>0 else -1)
    s = [v//g for v in col]
    assert s[0] > 0 and gcd(*s)==1
    lam = sum(row[i] for i,row in enumerate(A))
    alpha = [row[0]/(lam*s[0]) for row in A]
    assert dot(s,alpha)==1
    assert A==[[x*lam*y for y in s] for x in alpha]
    return lam,s,alpha


def renew(xs,ys,A,clean,add):
    """Compare every coefficient, after clearing all denominators."""
    for y,u,row in zip(ys,clean,A,strict=True):
        den = lcm(*(t.denominator for t in row))
        nums = [int(t*den) for t in row]
        rem = y*den-dot(nums,xs)
        assert dc(rem)=={k+add:t*den for k,t in dc(u).items() if k>0}
        assert const(rem)==u.c*den-dot(nums,[x.c for x in clean])


def stop(w,n,state,low):
    assert w=='p1010011011010110' and len(n)==1 and n[0]>15
    assert state[1] and top(state[0])==13620 and state[0]>low
    tape = list(w[1:])
    i,q,reads = len(tape)-1,'F',[]
    while q!='Z':
        assert 0<=i<len(tape) and len(reads)<14
        reads.append(q+tape[i])
        q,tape[i],d = R.rules[q,tape[i]]
        assert d == -1
        i += d
    assert reads == 'F0 G1 F1 D0 E1 F0 G1 F1 D0 E1 F1 D0 E0 H1'.split()
    assert i==1 and ''.join(tape)=='1010110111001110'
    print('Terminal H1 checked, all 14 final transitions and the height bound.')


class Replay(I.Frame):
    def attach(self):
        super().attach()
        self.pending = None
        I.Lin.__mod__ = lambda x,m: self.remainder(x,m)
        I.Lin.__divmod__ = checked_divmod

    def one(self,state,fn):
        if fn in ('oz','ow'):
            assert self.pending is None
            self.pending = state[3]
        return super().one(state,fn)

    def batch(self, state, seq, n):
        if n != 1 and "oz" in seq:
            # The penultimate reset group supplies the surviving head.
            # Each pair of ov 2 actions raises the group level once.
            pairs = 0
            visits = []
            for op in seq:
                if op == "ov 2":
                    pairs += 1
                if op == "oz":
                    assert pairs % 2 == 0
                    visits.append(pairs//2)
            assert pairs % 2 == 0 and len(visits) >= 2
            penult = state[2] + (n-1)*(pairs//2) + visits[-2]
            self.pending = (penult, 6)
        return super().batch(state, seq, n)

    def fresh(self,b):
        x = super().fresh(b)
        i = top(x)
        assert i==r.ledger.nvar
        if i==1:
            assert b==10 and not self.pending
            return x
        j,d = self.pending
        self.pending = None
        assert 4<=j<=self.high and d in (4,6) and b==2*j+d
        if self.low is not None:
            assert j>=self.low
        self.producer[i] = j
        if i==self.wanted:
            self.peak = self.high
        if self.stage!='prefix':
            self.src.pop(i)
        return x

    def remainder(f,x,m):
        rem=original_mod(x,m)
        assert 0<=rem<m and 30**6%m==0
        f.s['mods']+=1
        if f.entry:
            coeff=x.t.d
            assert all(k>f.cut or -len(f.srow)<=k<0 for k in coeff)
            col=tuple(coeff.get(-j,0) for j in range(1,len(f.srow)+1))
            lead=f.srow[0]
            assert lead and all(v%m==0 and lead*v==col[0]*s for s,v in zip(f.srow,col,strict=True))
            if col[0]:
                assert col[0]%lead==0 and col[0]//lead%m==0
                f.g=gcd(f.g,col[0]//lead//m)
        return rem

    def hit(f,i,jumps,w,n,st):
        f.at=i
        h,z,j=st[:3]
        if i%100000==0 and i:
            note('at',i,jumps,f.folds,r.ledger.nvar,f.epoch,'ties',len(f.ties))
        if not h:f.folds+=1
        if f.stage in ('base','ordinary'):
            I.Frame.hit(f,i,jumps,w,n,st)
        else:
            assert h>=0 and j>=3 and all(x>=0 for x in n)
            if f.low is not None:
                assert w.startswith('p') and n[0]>15

    def guard(f,i,j,w,n,st,seq,q,k,d):
        I.Frame.guard(f,i,j,w,n,st,seq,q,k,d)
        R.guard(i,w,n,seq,q,d[1:])
        if f.stage in ('base','ordinary'):
            residues=tuple((p,x%-v) for p,(x,v) in enumerate(zip([st[0]]+n,d,strict=True)) if v<0)
            f.test.append((i,w,tuple(seq),tuple(d),k,residues))
        if f.low is not None and d[1]>0:f.s['boost']+=1

    def step(f,w,n,st,pad):
        status,y=f.engine.step(w,n,st,pad)
        if status=='halt':
            assert y=='H1' and st[0]>0 and f.stage=='exit'
            f.stopped=True
            stop(w,n,st,f.low)
            return status,y
        assert status=='ok'
        ww,nn,_,op=y
        if f.stage in ('base','ordinary'):f.ops.append(op)
        if op=='ow':
            assert st[0]==0 and st[3] and ww==w+R.W and nn==n
        else:
            assert st[0]>0
            if f.low is None:
                assert R.turn(f.at,w,n,op)==(ww,nn)
            else:
                assert ww[0]==w[0]=='p' and n[0]>15
                v=nn[0]-n[0]
                assert type(v) is int
                z=[R.Free(0,16),*n[1:]]
                assert R.turn(f.at,w,z,op)==(ww,[R.Free(0,16+v),*nn[1:]])
        return status,y

    def bound(f,xs):
        a=xs[-1]
        assert f.high==a and f.floor<=a and f.d==3 and f.lastoz is f.pending is None
        assert max(f.ep.values())<f.epoch
        assert xs[-2]>a>161
        for x in xs:
            assert x>161
            corr,norm=f.memo[x.t]
            assert norm+abs(P.B*x.c-corr)<P.B*2**32

    def perform(f,stage,inp,steps,wanted=None):
        f.clear(stage)
        f.folds=f.g=f.at=0
        f.stopped=False
        f.test=[];f.ops=[]
        f.producer={}
        f.wanted=wanted
        f.peak=None
        f.ties=set()
        R.stats.clear()
        R.events.clear()
        f.fresh_start=v=r.ledger.nvar
        e=f.epoch
        if stage=='prefix':
            f.low=None
            f.min_level=0
            begin=start(f)
        else:
            # Discard the earlier, stronger floor when restarting.
            f.low=f.high=f.floor=inp[-1]
            f.bound(inp)
            f.min_level=161
            begin=word(inp,120,f.epoch)
        note(stage,'start',v,e,'limit',steps)
        i,k,w,n,st=P.advance(f,*begin,steps,f.guard,f.hit)
        lo=vals(F(f.g,P.B)) if f.entry else ()
        note(stage,'result',i,k,f.folds,r.ledger.nvar,f.epoch,'min',lo,'operations',dict(R.stats),
             'events',len(R.events),'mods',f.s['mods'],'dips',f.s['dip'],'surges',f.s['surge'],
             'boosts',f.s['boost'],'ties',sorted(f.ties))
        assert f.pending is None
        assert R.stats['direct'] + k + f.folds == i
        assert R.stats['jumps']==k
        # Each E0 on a completed turn leads to H0. The last H1 is
        # accounted for separately by stop(). No repeated body uses H.
        if stage=='prefix':
            assert len(R.events)==36
        elif stage in ('base','ordinary'):
            assert len(R.events)==(4,2,2,1)[f.which]
        else:
            assert stage in ('bridge','exit')
            assert len(R.events)==(39,34,11,55)[f.which]
        if f.entry:
            u,t,w5=lo
            assert u>=-1750 and t>=-330 and w5>=-1000
            tail=2*LOSS[f.which] if stage=='ordinary' else LOSS[f.which]+pulse.DIGITS
            assert w5+ETA[f.which]+tail>=0
        if stage=='exit':
            assert i==551118 and k==5587 and f.stopped
            assert (r.ledger.nvar,f.epoch)==(13620,36219)
            return
        assert i==steps and not f.stopped
        xs=demand(w,n,st,f.epoch)
        assert n[0]>=120
        f.bound(xs)
        if stage in ('ordinary','base'):
            assert f.folds==PERIOD[f.which] and f.s['dip']==0
            a=xs[-1];idx=top(a)
            assert a>inp[-1] and idx>v
            assert f.producer[idx]>=inp[-1]+2 and 4*a>=raw(idx)
            epochs=[f.ep[t]-e for t in range(v+1,r.ledger.nvar+1)]
            assert min(epochs)>=0
            note("Growth slot",idx-v,"of",len(epochs),"epoch increment",f.epoch-e)
            return xs,(f.path,f.packet,f.ops,f.test,epochs,f.epoch-e)
        assert f.peak is not None
        if stage=='prefix':
            assert (k,r.ledger.nvar,f.epoch)==(2904,2390,5808)
            assert f.ep[1]==0 and min(f.ep[i] for i in f.ep if i>1)>0
            f.chain()
        else:
            assert stage=='bridge' and all(min(dc(x))>v for x in xs)
            assert f.producer[wanted]>=inp[-1]+2
        return xs

    def chain(f):
        chain=[SEED[0]]
        while top(f.src[chain[-1]]):
            k=chain[-1]
            b=f.src[k];prev=top(b)
            assert 0<prev<k and raw(prev)<=4*b
            assert b<=2*f.producer[k]+6
            chain.append(prev)
        assert len(chain)==274 and chain[-1]==3 and f.producer[3]==7 and chain[1]==2001
        print("Opening links",*reversed(chain))
        f.src.clear()

    def seed(f,xs):
        k=SEED[f.which]
        assert f.wanted==k
        assert list(map(P.base,xs))==BASIS[f.which]
        assert f.producer[k]<=f.peak and xs[-1]>f.peak+2
        assert all(min(dc(x))>=k and x>raw(k) for x in xs)
        # Do these comparisons in the producing pass. In particular its
        # older coordinate references still apply to the levels here.
        later={i for i in f.producer if i>k and f.producer[i]>f.peak}
        assert all(i in f.producer for x in xs for i in dc(x))
        f.producer.clear()
        return later

    def cycle(f,which,xs):
        f.which=which
        k=SEED[which]
        later=f.seed(xs)
        v0,e0=r.ledger.nvar,f.epoch
        f.entry=f.cut=0
        f.origins={}
        m=mark(xs)
        ys,template=f.perform('base',m,ORDINARY[which])
        v1,e1=r.ledger.nvar,f.epoch
        A=[P.eachrow(y,len(xs)) for y in ys]
        lam,s,alpha=rank_one(A)
        f.srow=s
        assert vals(lam)==[(-56,-2,-41),(-67,2,-40),(-67,2,-40),(-104,8,-82)][which]
        assert list(map(P.base,ys))==BASIS[which]
        zeros=[0]*len(xs)
        clean=isolate(ys,v0,zeros)
        renew(m,ys,A,clean,0)
        half=[d for _,d in BASIS[which]]
        for a,b,row in zip(xs,clean,A,strict=True):
            assert a.c==b.c and dot(row,half)+sum(P.old(b).values())==P.base(a)[1]
        d=P.old(dot(s,xs))
        g=P.old(dot(s,clean))
        assert min(d)==k and set(d)-{k}<=later
        assert min(g)>v0
        assert all(x>=-256 for x in vmin([*d.values(),*g.values()]))
        print('Round',which+1,'primitive row',s,'lambda',lam,'column',alpha)
        print('Seed',k,'terms',len(d),'first',d[k],'valuations',vals(d[k]),
              'minima',vmin(d.values()),'fresh terms',len(g),'minima',vmin(g.values()))
        ep=f.ep.copy()
        for stage in ('ordinary','bridge' if which<3 else 'exit'):
            # Both tests start from the same symbolic outgoing boundary.
            # The negative slots receive the indicated older coordinates.
            r.ledger.nvar=v1
            f.epoch=e1
            f.ep=ep.copy()
            f.entry=e0
            f.cut=v0
            f.d=3
            f.lastoz=None
            delta=back=zeros
            if stage!='ordinary':
                delta,back=pulse.deflection(which+1,lam,alpha,d[k])
                assert [dot(row,back) for row in A]==delta
            f.origins={-i:x.c+b for i,(x,b) in enumerate(zip(xs,back,strict=True),1)}
            inp=isolate(ys,v0,delta)
            if stage=='ordinary':
                out,second=f.perform(stage,inp,ORDINARY[which])
                assert second==template
                renew(inp,out,A,clean,v1-v0)
                note('Ordinary itinerary, residues and translated map checked')
            else:
                target=SEED[which+1] if which<3 else None
                return f.perform(stage,inp,EXCEPTION[which],target)


def run():
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    starts.enable()
    assert R.table == MACHINE and DETOUR == MACHINE[:-6]+'0LF1RZ'
    assert R.rules['E','0']==('H','0',-1) and R.rules['H','0']==('A','1',-1)
    assert R.rules['F','0']==('G','0',-1) and R.rules['G','0']==('A','1',-1)
    assert [q for q,v in R.rules.items() if v[0]=='H']==[('E','0')]
    f=Replay()
    f.engine=P.running()
    f.attach()
    xs=f.perform('prefix',[],287088,SEED[0])
    for j in range(4):
        xs=f.cycle(j,xs)
    assert f.stopped and xs is None
    print('Paired turns',starts.paired.cache_info().misses,'length differences',sorted(starts.seen))
    note('All four finite checks passed for W211, with W205 detour and shorter starts.')


if __name__=='__main__':
    run()
