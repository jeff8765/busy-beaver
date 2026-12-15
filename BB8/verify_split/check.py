"""Check G12-8S. Add --comparison for the joined proof against G12-8."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB1RG_1RC0LB_1LD1LB_1RE0LC_0LC0RF_0RG1RH_1RA1RF_1RE1RZ'
THEOREMS = (
    'Split.GNorm.champion_table',
    'Split.UResult.exact_split',
    'Split.UResult.BB8_lower172',
    'Split.Digits.split_digits',
)
COMPARISON = (
    'Split.Compare.compare_direct',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE.parent / 'verify_g12' / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS, comparison=COMPARISON)
