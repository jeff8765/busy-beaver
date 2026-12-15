"""Rebuild and check G12-8. Run python3 -B check.py --busy /path/to/busycoq/verify."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_0LD1RZ'
THEOREMS = (
    'G12.GNorm.champion_table',
    'G12.GEight.champion_strong97',
    'G12.GEight.BB8_lower97',
    'G12.GEight.champion_Z_anchor',
    'G12.UResult.exact_eight',
    'Tail.TailDigits.eight_digits',
    'Roro.RBound.december_run',
    'Roro.Compare.december_records',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS)
