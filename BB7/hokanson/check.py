"""Literal-window checks for the four normalized Hokanson starts and all basic moves.
Run using python -B check.py. The level inductions are in PROOF.md.
"""
from itertools import product

H='1RB0LD_1RC1RE_1LA1LD_1RG0LC_1RF---_1RD1RE_0RA0LA'
HPLUS='0RB0LB_1RC0LE_1RD1RF_1LB1LE_1RA0LD_1RG---_1RE1RF'
X='01'
ST='ABCDEFG'

def table(m):
    return {(q,str(i)):r[3*i:3*i+3] for q,r in zip(ST,m.split('_')) for i in range(2)}

def W(v):
    return ''.join(X*i+'0' for i in v)

def mask(v):
    return ''.join('11'*i+'0' for i in v)

def local(inp,head,q,cost,out,goal,state):
    assert len(inp)==len(out)
    w=list(inp)
    t=table(H)
    for i in range(cost):
        assert 0<=head<len(w),(inp,head,i)
        b,d,q=t[q,w[head]]
        assert q!='-'
        w[head]=b
        head+=1 if d=='R' else -1
    assert (q,head,''.join(w))==(state,goal,out),(inp,w,q,head)

def rules():
    for q,a,b,p,t in [
        ('A','01','11','E',2),('E','01','11','E',2),('E','00001','11110','A',7)]:
        local(a,0,q,t,b,len(a),p)
    for q,a,b,p,t in [
        ('A','000','001','C',5),('A','001','101','D',5),
        ('E','001','010','C',5),('E','0001','1000','D',7),
        ('E','0000000','1001001','D',13),
        ('E','0000010000000','0100001001001','C',27),
        ('E','000001001001','100101010001','D',17)]:
        local(a,0,q,t,b,-1,p)
    local('0000011',0,'E',6,'1110111',6,'E')
    assert table(H)['E','1']=='---'
    local('11',1,'C',2,'01',-1,'C')
    local('110',2,'C',3,'001',-1,'C')
    local('00',1,'C',1,X,0,'A')
    local('111',1,'D',2,'101',-1,'D')
    local('1101',2,'D',5,'1000',-1,'D')
    local('0000101',3,'D',15,'0100001',0,'A')
    print('All 17 elementary tape identities and the unique undefined instruction passed')
    assert [q for q,c in table(H).items() if c=='---']==[('E','1')]

def actual(m,st,word,cut):
    p,q=0,st
    t=table(m)
    ones={i for i,c in enumerate(word) if c=='1'}
    for _ in range(cut):
        b,d,r=t[q,str(int(p in ones))]
        assert r!='-'
        if b=='1':ones.add(p)
        else:ones.discard(p)
        p+=1 if d=='R' else -1
        q=r
    return q,{k-p for k in ones}

def same_graph(m,start):
    a,b=table(H),table(m)
    for refl in (False,True):
        labels={start:'A'}
        try:
            for i in range(7):
                for q,u in list(labels.items()):
                    for v in '01':
                        x,y=a[q,v],b[u,v]
                        if refl:y=y.translate(str.maketrans('LR','RL'))
                        if x[:2]!=y[:2]:raise ValueError
                        if x[2]!='-' and labels.setdefault(x[2],y[2])!=y[2]:raise ValueError
            if set(labels)==set(labels.values())==set(ST):
                return labels,refl
        except ValueError:pass
    raise AssertionError(m)

STARTS = {
    'A': H,
    'B': '1RB1RF_1LC1LD_1RA0LD_1RE0LB_0RC0LC_1RG---_1RD1RF',
    'C': '1RB1RF_1LC0RF_1LA1LD_1LE---_1LF1LD_1LG0RA_0LB0RB',
    'F': '1RB1RG_1RC0LF_0RD0LD_1RE0LB_1RF1RG_1LD1LB_1RA---',
}


def check_starts():
    assert table(HPLUS)['A', '0'] == '0RB'
    labels = dict(zip(ST, 'BCDEFGA'))
    for (q, b), value in table(H).items():
        assert table(HPLUS)[labels[q], b] == value[:2] + labels.get(value[2], '-')
    tests = {'A': (1174, 10, 13), 'B': (1899, 24, 8),
             'C': (2983, 24, 22), 'F': (1894, 24, 8)}
    for start, m in STARTS.items():
        n, t, d = tests[start]
        lab, refl = same_graph(m, start)
        dest = W([3, 3, 3, t]) + X*d + '0001'
        want = {i for i, c in enumerate(dest) if c == '1'}
        assert actual(H, start, '', n) == ('A', want)
        assert actual(m, 'A', '', n) == (lab['A'], {-x for x in want} if refl else want)
        if start == 'A':
            assert actual(HPLUS, 'A', '', n+1) == ('B', want)
        print(start, n, t, d, ''.join(lab[s] for s in ST), 'mirror' if refl else 'direct')


def terminal(z,tail,limit=20000):
    """Literal run from a configuration ready for a carry. Stop on an exact return."""
    k=[3]*(len(z)-1)+z[:-1]
    t=z[-1]-1
    src=mask(k)+X*t+'00'+tail
    m=table(H)
    ones={i for i,c in enumerate(src) if c=='1'}
    p,q=len(mask(k)),'A'
    for step in range(limit):
        b,d,r=m[q,str(int(p in ones))]
        if r=='-':
            assert (q,p in ones)==('E',True)
            return len(ones)
        if b=='1':ones.add(p)
        else:ones.discard(p)
        p+=1 if d=='R' else -1
        q=r
        if q=='A' and p==min(ones)-1 and p+3 in ones and p+5 in ones:
            return ''.join(str(int(i in ones)) for i in range(p,max(ones)+1))
    raise TimeoutError

def examples():
    N=0
    for n,q in product((1,2,3,5,9,12),(3,4,13)):
        z=[4+2*i for i in range(n-1)]+[q]
        P=W([3]*n+z)
        for tail,dst in [
            (X*5+'0001',W([3,3]+[3]*n+z)+X*3+'0001'),
            (X*11+'0001',W([3,3]+[3]*n+z)+X*9+'0001'),
            (X*3+'0001',W([3])+P+'01001'),
            (X*4+'0001',W([3]*4)+P+'01001'),
            ('01001',P+'0001001001'),
            ('0001001001',P+X*2+'0001'),
            (X*2+'0001',P+'010011'),
            ('010011',6*n+2*sum(z)+2),
            (X*3+'00'+X,W([3])+P+X+'0'+X),
            (X*3+'0'+X*2,P+X*3+'0'+X)]:
            got=terminal(z,tail)
            assert got==dst,(n,z,tail,got,dst)
            N+=1
    print(N,'independent literal carry tests passed')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without -O')
    check_starts()
    rules()
    examples()
