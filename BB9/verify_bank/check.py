"""Rebuild and check G12-9B. Run python3 -B check.py --busy /path/to/busycoq/verify."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB1LF_0LC1LI_1LD1LB_1LE1LA_1LF0RE_1RG1RE_1LH0RF_1RZ0LB_1LH1RF'
THEOREMS = (
    'Bank.GNorm.champion_table',
    'Bank.BFinish.bank_result',
    'Bank.BFinish.bank_explicit',
    'Bank.BFinish.BB9_lower',
    'Bank.BCompare.compare_countdowns',
    'Bank.BCompare.bank_graham',
    'R4.RLink.r4_table',
    'R4.RResult.r4_records',
    'R4.RLink.compare_r4',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE.parents[1] / 'BB8' / 'verify_g12' / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS)
