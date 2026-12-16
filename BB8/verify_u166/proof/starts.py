"""Check alternate blank starts and the loss of one leading P on every turn.

The main verifier enables both comparisons on every direct and body turn.
"""
from functools import lru_cache
import replay as R

X,Y,Z,P = R.X,R.Y,R.Z,R.P
long_walk, old_layout = R.walk, R.layout
seen = set()

def literal(q,steps):
    i = 0
    tape = set()
    for _ in range(steps):
        assert q not in 'HZ'
        q,b,d = R.rules[q,str(int(i in tape))]
        (tape.add if b=='1' else tape.discard)(i)
        i += d
    return q,{k-i for k in tape}


def rename(order):
    translate = dict(zip(order,'ABCDEFGH',strict=True))
    flip = R.table.split('_')[ord(order[0])-65][1] == 'L'
    def slot(q,bit,short):
        p,b,d = R.rules[q,bit]
        if q=='H' and bit=='0' and not short:
            p,b,d = 'F','0',1
        if p=='Z':
            return '1RZ'
        return b+('L' if (d>0)^flip else 'R')+translate[p]
    for short in [False,True]:
        yield '_'.join(slot(q,'0',short)+slot(q,'1',short) for q in order)


def tag_trace(w):
    q,i,d,tape = 'F',len(w)-1,-1,list(w)
    tags = []
    count = 0
    for _ in range(65000):
        if i==len(tape):
            assert q=='C' and d==1
            return ''.join(tape).lstrip('0'),tags,count
        if i<0:
            assert i==-1
            tape[:0]=['0']*16
            i=15
        c=tape[i]
        if c in '01':
            q,tape[i],d = R.rules[q,c]
            count+=1
        else:
            tags.append((q,d,c,sum(x not in '01' for x in tape[:i])))
            tape[i]=R.cross[q,c,d]
        i+=d
    raise AssertionError('turn limit')


@lru_cache(None)
def paired(word):
    assert word.startswith(P),word
    result,cuts=long_walk(word)
    other,ocuts=long_walk(word[len(P):])
    assert result==P+other and cuts==ocuts,(word,result,other)
    out,tags,n=tag_trace(word)
    short,tags2,m=tag_trace(word[len(P):])
    assert out==result and short==other and tags==tags2 and n>=m
    seen.add(n-m)
    return result,cuts


def trim(w):
    assert w.startswith(P),w
    return old_layout(w)


def opening():
    assert list(rename('GABCDEFH'))==[
        '1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_0RH0RG_0RA1RE_0LG1RZ',
        '1RB1RG_1RC1RA_1RD0LC_1LE1LC_1RF0LD_0RH0RG_0RA1RE_1RB1RZ']
    assert list(rename('CDEFGABH'))==[
        '1RB1RG_1LC0RA_0LH0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG_0RD1RZ',
        '1RB1RG_1LC0RA_0LH0LD_0LE1LB_1LF1LD_1LG1LE_1LA0RG_1LF1RZ']
    assert literal('G',5)==literal('A',6)==('C',{-2,0,1})
    w=P*2+X+Y*2+X*2+(Y+X*4)*5+Y*2+X*12
    assert literal('C',1912)==('C',{i-len(w) for i,c in enumerate(w) if c=='1'})
    # The seven leaf paths in FourTM/GEntry.v.
    w=P*3+X+Y*3
    for j,k in enumerate([0,0,2,2,3,1,0]):
        if j==2:
            w+=R.W
        w,cuts=paired(w)
        assert not cuts and w.endswith(X*k)
        w=w[:len(w)-2*k]
        assert w.startswith(P)
    assert w==P*3+X+Y+X*3+Z


def enable():
    if not __debug__:
        raise RuntimeError('Enable Python assertions')
    R.local_checks()
    opening()
    R.walk=paired
    R.layout=trim
