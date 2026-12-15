"""Rebuild and check G12-8D. Run python3 -B check.py --busy /path/to/busycoq/verify."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB1RH_1RC0LB_1LD1LB_1RF0RE_1RZ1LF_0LC0RG_0RH1RD_1RA1RG'
THEOREMS = (
    'Detour.DTable.detour_table',
    'Split.GNorm.champion_table',
    'Detour.DCredit.counted_simulation',
    'Detour.DTrace.at_halt',
    'Detour.DResult.detour_link',
    'Detour.DResult.detour_result',
    'Split.UResult.BB8_lower172',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE.parent / 'verify_g12' / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS)
