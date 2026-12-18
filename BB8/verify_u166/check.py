"""Check the four returns and the U166 score and runtime from blank."""
import argparse
import os
from pathlib import Path
import runpy
import shutil
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SHARED = HERE.parent / 'verify_g12'
W208 = ROOT / 'BB9' / 'verify_w208'
MACHINE = '0RB0RC_0LC1RZ_0RD1RH_1RE1RC_1RF1RD_1RG0LF_1LH1LF_1RA0LG'
THEOREMS = (
    'Four.More.u166_slots',
    'Four.More.visits_all',
    'Four.More.same_tape',
    'Four.More.extra_two',
    'Four.More.exact_transfer',
    'Four.Opening.from_blank',
    'Seven.GEntry.common_path',
    'Four.Columns.next_column',
    'Four.Stable.stable_long',
    'Four.Growth4.four_stages',
    'Four.Terminal.terminal211',
    'Four.Finish.detour_score',
    'Four.Finish.conditional_pair',
    'Four.More.conditional_166',
    'Four.More.four_stage_u166',
    'Return.Join.checked_run',
    'Return.Pulse5.defect5',
    'Return.Pulse23.common_mod',
    'Round.RoundTrip.first_round',
    'Round.RoundTrip.next_round',
    'FourExtra.Verified.four_programs',
    'FourExtra.Combine.four_returns',
    'FourExtra.U166.middle_closed',
    'FourExtra.U166.exact_times',
    'FourExtra.U166.three_machines',
    'FourExtra.U166.prior_ceiling',
    'FourExtra.U166.five_iterates',
)


def tape_files():
    # These six transcripts coincide with the nine-state computation.
    generate = runpy.run_path(str(W208 / 'certificates.py'))['generate_phase']
    reuse = {
        'Prefix': 'Prefix', 'Base1': 'Base1', 'Base2': 'Base2',
        'Bridge2': 'Bridge3', 'Bridge3': 'Bridge4', 'Base4': 'Base5',
    }
    for phase, source in reuse.items():
        yield from generate(211, phase, W208 / 'hints' / f'{source}.jsonl.gz', compact=True)
    for phase in ('Bridge1', 'Exit'):
        yield from generate(211, phase, HERE / 'hints' / f'{phase}.jsonl.gz', compact=True)


def inputs(replay, busy):
    # Use the existing G12 verifier's manifest rules. Overlay only the
    # listed shared sources, keeping the checkout free of build products.
    with TemporaryDirectory(prefix='sources_u166_') as tmp:
        root = Path(tmp) / 'BB8' / 'verify_u166'
        root.mkdir(parents=True)
        manifest = HERE / 'sources.sha256'
        shutil.copyfile(manifest, root / manifest.name)
        selected = {line.split()[1] for line in manifest.read_text(encoding='ascii').splitlines()}
        local = {p.relative_to(HERE).as_posix() for p in HERE.glob('*/*.v')}
        if local - selected:
            raise ValueError('Unlisted Coq files: ' + str(sorted(local - selected)))
        for folder in (HERE, W208, SHARED, ROOT / 'BB7' / 'verify_g12'):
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
