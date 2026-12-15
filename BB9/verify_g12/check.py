"""Rebuild and check G12-9. Run python3 -B check.py --busy /path/to/busycoq/verify."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB0LF_1RC0LB_1LD1LB_1RE0LC_1RH0RF_0RG1RD_1RA1RF_1RZ0RI_0LB0RD'
THEOREMS = (
    'G12.GNorm.champion_table',
    'G12.ZResult.countdown_halts',
    'G12.ZResult.BB9_lower',
    'G12.ZResult.exact_rounds_Z',
    'G12.ZCeiling.countdown_scale',
    'G12.ZCeiling.level_ten',
    'G12.ZCeiling.explicit_nine',
    'G12.ZNine.exact_countdown',
    'G12.ZNine.score_and_time',
    'Compare.Scores.q9_upper',
    'Compare.Faster.both_records',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE.parents[1] / 'BB8' / 'verify_g12' / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS)
