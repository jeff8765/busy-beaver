"""Rebuild and check G12-9R. Run python3 -B check.py --busy /path/to/busycoq/verify."""
from pathlib import Path
import runpy

HERE = Path(__file__).resolve().parent
MACHINE = '1RB1RG_1LC0RA_0LI0LD_0LE1LB_1LF1LD_1LG1LH_1LA0RG_0RB0RC_1RZ1RH'
THEOREMS = (
    'Relay.GNorm.champion_table',
    'Relay.RPhases.first_countdown',
    'Relay.RResult.relay_result',
    'Relay.RResult.relay_explicit',
    'Relay.RResult.BB9_lower',
    'Bank.GNorm.champion_table',
    'Meter.BCeiling.bank_time',
    'Meter.Compare.compare_relay',
)

if __name__ == '__main__':
    replay = runpy.run_path(str(HERE.parents[1] / 'BB8' / 'verify_g12' / 'replay.py'))
    replay['main'](HERE, MACHINE, THEOREMS)
