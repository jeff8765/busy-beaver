"""Check the correspondence of the unreflected and reflected tables.
Each of the sixteen entries, including the halt hole, must agree.
"""
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parent
NAMES='ABCDEFGH'
REFLECTED='EGFDABCH'


def compare(directory,expected):
    source=(ROOT/directory/'GMachine.v').read_text(encoding='utf-8')
    body=source.split('Definition gm : TM :=',1)[1].split('end.',1)[0]
    table={}
    for q,b,w,d,n in re.findall(r'\| (stH|[A-G]),S([01]) => (?:None|Some \(S([01]),([LR]),(stH|[A-G])\))',body):
        name=lambda x:NAMES[REFLECTED.index(x[-1])]
        key=name(q)+b
        assert key not in table
        table[key]=w+('L' if d=='R' else 'R')+name(n) if n else '1RZ'
    assert len(table)==16
    actual='_'.join(table[x+'0']+table[x+'1'] for x in NAMES)
    assert actual==expected,(actual,expected)
    print(directory,actual,'matched all 16 entries')


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable Python assertions')
    compare('FourTM','1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RA1RZ')
