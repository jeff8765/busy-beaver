"""Check all four W208-I tables, their six-iterate bound and their exact comparisons."""
import argparse
import os
from pathlib import Path
import runpy
import shutil
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
tape_files = runpy.run_path(str(HERE / 'certificates.py'))['tape_files']
ROOT = HERE.parents[1]
BB8 = ROOT / 'BB8'
SHARED = BB8 / 'verify_g12'
MACHINE = '1RB1RG_1RC0LB_1LD1LB_1RE0LC_0RH0RF_0RG1RD_1RA1RF_1RI0LB_0LB1RZ'
THEOREMS = (
    'Five.Tables.slots',
    'Five.Tables.start_all',
    'Five.Tables.successful',
    'Five.Tables.before_all',
    'Five.Compare.compare_runs',
    'Five.Final.terminal',
    'Five.Finish.from_blank',
    'Five.Five.five_stages',
    'Return.Join.checked_run',
    'Return.Join.checked_many',
    'Return.PulseFixed.small5',
    'Return.PulseFixed.K_class',
    'Return.Pulse5.defect5',
    'Return.Switches.swing1',
    'Return.Switches.swing2',
    'Return.Switches.swing3',
    'Return.Switches.swing4',
    'Return.Switches.swing5',
    'Return.Pulse23.raw2',
    'Return.Pulse23.raw3',
    'Return.Pulse23.common_mod',
    'Five.Passage.arithmetic_middle',
    'Five.Verified.five_programs',
    'Five.Verified.six_iterates',
    'Cross.Conventions.unique_counts',
    'Cross.Conventions.preceding_halt',
    'Round.RoundTrip.first_round',
    'Round.RoundTrip.next_round',
    'Cross.Assembly.arithmetic_from_rounds',
    'Cross.Complete.w208_arithmetic',
    'Cross.Complete.w208_and_relatives',
    'Cross.Complete.nine_state_bound',
    'Cross.Complete.BB9_lower',
    'Cross.Complete.order_of_runs',
    'Cross.Complete.stronger_than_bank_target',
)


def inputs(replay, busy):
    # The same digest checks apply to handwritten and generated modules.
    with TemporaryDirectory(prefix='sources_w208_') as tmp:
        root = Path(tmp) / 'BB9' / 'verify_w208'
        root.mkdir(parents=True)
        manifest = HERE / 'sources.sha256'
        shutil.copyfile(manifest, root / manifest.name)
        selected = {line.split()[1] for line in manifest.read_text(encoding='ascii').splitlines()}
        local = {p.relative_to(HERE).as_posix() for p in HERE.glob('*/*.v')}
        if local - selected:
            raise ValueError('Unlisted Coq files: ' + str(sorted(local - selected)))
        for folder in (HERE, BB8 / 'verify_u166', SHARED, ROOT / 'BB7' / 'verify_g12',
                       HERE.parent / 'verify_g12'):
            for p in folder.glob('*/*.v'):
                name = p.relative_to(folder).as_posix()
                if name in selected and not (root / name).exists():
                    (root / name).parent.mkdir(exist_ok=True)
                    shutil.copyfile(p, root / name)
        (root / 'Tape').mkdir()
        for name, data in tape_files():
            if name not in selected or (root / name).exists():
                raise ValueError(f'Unexpected or duplicate generated module {name}')
            (root / name).write_bytes(data)
        return replay['sources'](root, busy)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--busy', type=Path, default=os.environ.get('BUSYCOQ'))
    parser.add_argument('--out', type=Path, default=HERE / 'recheck')
    parser.add_argument('--hashes-only', action='store_true')
    args = parser.parse_args()
    if args.busy is None:
        parser.error('supply --busy /path/to/busycoq/verify or set BUSYCOQ')
    replay = runpy.run_path(str(SHARED / 'replay.py'))
    files = inputs(replay, args.busy)
    print(f'Verified {len(files)} source digests.', flush=True)
    if not args.hashes_only:
        replay['verify'](HERE, files, args.out, MACHINE, THEOREMS, kernel=True)
