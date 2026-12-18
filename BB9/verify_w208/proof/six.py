"""Five-round finite arithmetic replay for W208-I. Run with Python 3.10+.

This uses the public four-stage engine with the W208 tape rules. Each
completed turn is checked for the two required zeroes at every E0. The
fifth switch ends immediately before the first failed probe.
See PROOF.md for the inductions and ../CREDITS.md for attribution.
"""
from functools import lru_cache
from math import gcd, lcm
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "BB8" / "verify_u166" / "proof"))

import verify as V
from verify import (BASIS, ETA, LOSS, ORDINARY, PERIOD, Replay, F, P, R,
                    SEED, dc, demand, dot, isolate, mark, note, pulse, r,
                    rank_one, raw, renew, starts, top, vals, vmin, word)
from pulse import M, B, Q, vp, mod, pulse_unit

CORE = "1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_"
TABLE = CORE + "0LB1RZ"
MACHINE = CORE + "1RI0LB_0LB1RZ"
FINAL = ("101101011010110p101101011010110001101101010101010x101010101010110"
         "1010101010x101010101010110101101011010110p101101011010110")

# Each row specifies the ordinary folds, leading slot, valuation of its
# coefficient, K - loss*N, eta, unit modulo 5^23, actions on the switch
# and new leading slot. These are indices local to the finite replay.
PLAN = [
    (55, 2006, -66, 117, 52, 1751527301214242, 320998, 4758),
    (46, 4758, -53, 110, 58, 361967101706932,   47387, 5356),
    (46, 5356, -19,  70, 52, 5571292087455564, 393173, 8277),
    (46, 8277, -33, 110, 78, 7459497142552676, 172460, 9064),
    (95, 9064,-163, 322,160, 6516377294882511, 322753, None),
]
VALS = {55:(-56,-2,-41), 46:(-67,2,-40), 95:(-104,8,-82)}
FORMS = {55:BASIS[0], 46:BASIS[1], 95:BASIS[3]}
STEPS = {55:28654, 46:22650, 95:47777}
PROBES = {55:4, 46:2, 95:1}
SWITCH_PROBES = (39, 5, 34, 11, 23)


@lru_cache(2048)
def sense(w):
    # Compare every E0 encountered on this word, including the opaque powers.
    q,d,i='F',-1,len(w)-1
    tape=list(w)
    probes=[]
    for step in range(65000):
        if i==len(tape):
            assert q=='C' and d==1
            return tuple(probes)
        if i<2:
            tape[:0]=['0']*16
            i+=16
        c=tape[i]
        if q=='E' and c=='0':
            assert tape[i-1]=='0' and tape[i-2] in '01',(w,i,tape[i-2:i+1])
            probes.append((tape[i-2],len(tape)-i,step))
        if c in '01':
            q,tape[i],d=R.rules[q,c]
        else:
            tape[i]=R.cross[q,c,d]
        i+=d
    raise AssertionError('turn length exceeded')


def walk(w):
    result, cuts = starts.long_walk(w)
    if cuts:
        probes = sense(w)
        assert len(probes) == len(cuts) and all(bit == '0' for bit, _, _ in probes)
    return result, cuts


def setup():
    # As long as both extra cells are blank, the probe is simulated by
    # the eight-state table. The exact step comparison is in Five/Compare.v.
    assert MACHINE == TABLE[:-6] + "1RI0LB_0LB1RZ"
    V.MACHINE = r.table = R.table = P.table = TABLE
    r.rules = {q+str(b):row[3*b:3*b+3]
               for q,row in zip("ABCDEFGH", TABLE.split("_"), strict=True)
               for b in (0,1)}
    R.rules = {(q,b):R.decode(v) for (q,b),v in r.rules.items()}
    assert R.rules["E","0"] == ("H","0",-1) and R.rules["H","0"] == ("B","0",1)
    assert R.rules["B","1"] == ("B","0",1)
    assert [q for q,v in R.rules.items() if v[0] == "H"] == [("E","0")]
    r.cross = r.crossings()
    r.sweep.cache_clear()
    R.walk.cache_clear()
    R.local_checks()
    R.walk = walk


def terminal(w, ns, st, low):
    assert st[1] and st[0] > low and top(st[0]) == 12842
    pieces = []
    it = iter(ns)
    for c in w:
        if c in "01":
            pieces.append(c)
        else:
            v = next(it)
            if v <= 15:
                from operator import index
                assert 0 <= index(v) <= 15
                pieces.append(R.units[c]*index(v))
            else:
                pieces.extend((R.units[c]*3, c, R.units[c]*3))
    assert next(it, None) is None and "".join(pieces) == FINAL
    assert sense(FINAL)[0] == ("1",91,90)
    note("First failed probe at switch 5, action 322753, height above input")


def center(m,depth=0):
    """Compute the eventual pulse residue by descending Euler moduli."""
    assert 1<=m<=460 and depth<=20
    if m==1:return 0
    odd=m
    while odd%2==0:
        odd//=2
    if odd==1:return -8%m
    phi=sum(gcd(i,odd)==1 for i in range(1,odd+1))
    assert 1<=phi<m
    e=center(phi,depth+1)
    return (40*pow(2,e+16*phi,m)-8)%m


def variant(spec, lam, alpha, first):
    assert B == 2**1803*3**351*5**1051 and 4096 <= Q < B
    loss = -vp(lam,5)
    val = vp(first,5)
    ell, expected, offset, eta, check = spec
    assert (loss, val) == (ell, expected) and eta == offset+1+val
    a = 4*loss
    b = M
    while a%5 == 0:
        a //= 5
        b *= 5
    low=(center(a)-2)%a
    k=low+a*((Q-10-low)*pow(a,-1,b)%b)
    assert (k-Q+10)%b==0 and k%a==low
    n, r = divmod(k-offset,loss)
    assert r == 0 and n >= 0
    j,u,rate = pulse_unit()
    assert k%2 == 0 and k//2+1 >= j
    unit = u * pow(rate, k//2+1-j, M) % M
    unit = unit * mod(first/F(5)**val) % M
    unit = unit * pow(mod(lam*5**loss),n,M) % M
    assert unit%5**23 == check

    # The lift and the opposite change of reference cancel over Q.
    den = lcm(*(a.denominator for a in alpha))
    den //= 5**vp(den,5)
    scale = 2**1803 * 3**351 * den
    t = 5**eta * scale * (unit*pow(scale,-1,M)%M)
    assert (t//5**eta)%M == unit
    assert vp(t,2)>=1803 and vp(t,3)>=351 and vp(t,5)==eta
    direct = [a*t for a in alpha]
    assert all(x.denominator == 1 for x in direct)
    print("K =",loss,"N +",offset,"valuation",eta,"unit checksum",check,flush=True)
    return list(map(int,direct)), [x/lam for x in direct]


class Loop(Replay):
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
            begin=V.start(f)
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
        if stage == 'prefix':
            assert len(R.events) == 36
        elif stage in ('base','ordinary'):
            assert len(R.events) == PROBES[PERIOD[f.which]]
        else:
            assert stage == 'bridge' and len(R.events) == SWITCH_PROBES[f.number-1]
        if f.entry:
            u,t,w5=lo
            assert u>=-1750 and t>=-330 and w5>=-1000
            tail=2*LOSS[f.which] if stage=='ordinary' else LOSS[f.which]+pulse.DIGITS
            assert w5+ETA[f.which]+tail>=0
        assert i==steps and not f.stopped
        if stage == 'bridge' and f.number == 5:
            assert i == 322753 and r.ledger.nvar == 12842
            terminal(w,n,st,f.low)
            return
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

    def seed(f,xs):
        k=SEED[f.which]
        assert f.wanted==k
        assert list(map(P.base,xs))==BASIS[f.which]
        assert f.producer[k]<=f.peak and xs[-1]>f.peak+2
        assert all(min(dc(x))>=k for x in xs)
        # Do these comparisons in the producing pass. In particular its
        # older coordinate references still apply to the levels here.
        assert xs[-1]>raw(k)
        later={i for i in f.producer if i>k and f.producer[i]>f.peak}
        assert all(i in f.producer for x in xs for i in dc(x))
        f.producer.clear()
        return later

    def cycle(f,number,row,xs):
        period,k,val,offset,eta,check,steps,target=row
        which=0
        SEED[which]=k
        ETA[which]=eta
        LOSS[which]=-VALS[period][2]
        spec=(LOSS[which],val,offset,eta,check)
        PERIOD[which]=period
        ORDINARY[which]=STEPS[period]
        BASIS[which]=FORMS[period]
        note('Round',number,period,k,steps,target)
        f.which=which
        k=SEED[which]
        later=f.seed(xs)
        f.number=number
        v0,e0=r.ledger.nvar,f.epoch
        f.entry=f.cut=0
        f.origins={}
        m=mark(xs)
        ys,template=f.perform('base',m,ORDINARY[which])
        v1,e1=r.ledger.nvar,f.epoch
        A=[P.eachrow(y,len(xs)) for y in ys]
        lam,s,alpha=rank_one(A)
        f.srow=s
        assert vals(lam)==VALS[period]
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
        print('Round',number,'primitive row',s,'lambda',lam,'column',alpha)
        print('Seed',k,'terms',len(d),'first',d[k],'valuations',vals(d[k]),
              'minima',vmin(d.values()),'fresh terms',len(g),'minima',vmin(g.values()))
        ep=f.ep.copy()
        for stage in ('ordinary','bridge'):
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
                delta,back=variant(spec,lam,alpha,d[k])
                assert [dot(row,back) for row in A]==delta
            f.origins={-i:x.c+b for i,(x,b) in enumerate(zip(xs,back,strict=True),1)}
            inp=isolate(ys,v0,delta)
            if stage=='ordinary':
                out,second=f.perform(stage,inp,ORDINARY[which])
                assert second==template
                renew(inp,out,A,clean,v1-v0)
                note('Ordinary itinerary, residues and translated map checked')
            else:
                return f.perform(stage,inp,steps,target)


def run():
    if not __debug__:
        raise RuntimeError("Enable assertions")
    setup()
    note(MACHINE)
    f = Loop()
    f.engine = P.running()
    f.attach()
    x = f.perform("prefix",[],287088,PLAN[0][1])
    for number, row in enumerate(PLAN,1):
        x = f.cycle(number,row,x)
    assert x is None
    note("All five finite checks passed for W208-I")


if __name__ == "__main__":
    run()
