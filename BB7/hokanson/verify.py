"""Clean build of the Hokanson proof, including the Kropitz comparisons.

Use Coq 8.20.1 and pass the pinned BusyCoq verify directory via --busy
or BUSYCOQ. The build only reads source files from the three projects.
"""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
BUSY = 'LibTactics Helper TM Compute Flip Permute Individual'.split()
SHARED = 'BB72 Individual72 Defs Uniq'.split()
HOKANSON = (
    'HMachine HMask HRules HReady HGrowth HVector HLevel HPrepare HPath '
    'HRound HStart HOriginal HFast HBound HUpper HStatement HBoost HSeven '
    'HComparison HBridge'
).split()
PROBES = {
    'HStatement': 'ranked december normalized_exact extended_exact alternate_b_exact '
                  'alternate_c_exact alternate_f_exact',
    'HComparison': 'standings',
    'HBridge': 'eight',
    'HSeven': 'all_starts',
    'HBoost': 'strict_upgrade stronger',
}
ROOTS = ['H7.HBridge', 'H7.HBoost', 'H7.HSeven']
FLAGS = (getattr(subprocess, 'IDLE_PRIORITY_CLASS', 0) |
         getattr(subprocess, 'CREATE_NO_WINDOW', 0))


def kropitz():
    """Use the same BB7 library as ../kropitz/check.py, in serial order."""
    yield from ('KFun', 'KBound', 'KArrow')
    for suffix in ('', '2', '3'):
        yield 'KDefs' + suffix
        for rule in 'base PQa Ca PQc Cb_yz PQb_in PQb_yz Hb RB_in YR'.split():
            yield 'K' + suffix + '_' + rule
        for stem in ('KAbs', 'KRun', 'KInit', 'KMain', 'KStatement'):
            yield stem + suffix


def need(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def replay(busy, parent):
    exe = 'coqc.exe' if os.name == 'nt' else 'coqc'
    bin_dir = os.environ.get('COQBIN')
    path = str(Path(bin_dir) / exe) if bin_dir else shutil.which(exe)
    need(path and Path(path).is_file(), 'Missing coqc. Check PATH or COQBIN.')
    coqc = Path(path).absolute()
    coqchk = coqc.with_name('coqchk' + coqc.suffix)
    need(coqchk.is_file(), 'Missing coqchk beside coqc.')
    parent.mkdir(parents=True, exist_ok=True)
    root = Path(tempfile.mkdtemp(dir=parent.resolve(), prefix='h7_'))
    print(f'Build and logs in {root}', flush=True)
    env = os.environ.copy()
    env.pop('COQPATH', None)
    flags = []
    for lib in ('BusyCoq', 'BB7', 'H7'):
        (root / lib).mkdir()
        flags.extend(['-Q', str(root / lib), lib])

    def run(label, cmd):
        result = subprocess.run(cmd, cwd=root, env=env, creationflags=FLAGS,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                timeout=2400)
        (root / (label + '.log')).write_bytes(result.stdout)
        log = result.stdout.decode('utf-8', errors='replace')
        need(result.returncode == 0, f'{label} failed\n{log[-3500:]}')
        return log

    print(run('version', [coqc, '--version']).strip())
    sources = {}
    for lib, folder, modules in [
        ('BusyCoq', busy, BUSY),
        ('BB7', HERE.parent / 'verify', SHARED),
        ('BB7', HERE.parent / 'kropitz', kropitz()),
        ('H7', HERE / 'coq', HOKANSON),
    ]:
        for stem in modules:
            data = (folder / (stem + '.v')).read_bytes()
            target = root / lib / (stem + '.v')
            need(target not in sources, f'Duplicate module {stem}')
            target.write_bytes(data)
            sources[target] = data
    need(len(sources) == 82, 'Wrong number of sources')
    need({p.stem for p in (HERE / 'coq').glob('*.v')} == set(HOKANSON),
         'H7 source list has changed')

    checks = 0
    for source, data in sources.items():
        lib = source.parent.name
        stem = source.stem
        module = lib + '.' + stem
        print(module, flush=True)
        log = run(module, [coqc, '-q', *flags, str(source)])
        need(source.with_suffix('.vo').is_file(), f'No object for {module}')
        if lib == 'H7':
            expected = PROBES.get(stem, '').split()
            probes = re.findall(r'(?m)^\s*Print Assumptions\s+(\w+)\.', data.decode('utf-8'))
            need(probes == expected, f'Unexpected probes in {module}')
            need('Axioms:' not in log and
                 log.count('Closed under the global context') == len(expected),
                 f'Unexpected assumptions in {module}\n{log[-2500:]}')
            checks += len(expected)
    need(checks == 12, 'Expected 12 closed assumption checks')
    # coqchk leaves the vm_compute machine off by default.
    run('coqchk', [coqchk, '-silent', '-bytecode-compiler', 'yes', *flags, *ROOTS])
    for path, original in sources.items():
        need(path.read_bytes() == original, f'Modified source {path}')
    print(f'PASS {len(sources)} sources, {checks} closed checks, coqchk {" ".join(ROOTS)}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--busy', type=Path, default=os.environ.get('BUSYCOQ'))
    parser.add_argument('--out', type=Path, default=HERE / 'recheck')
    args = parser.parse_args()
    if args.busy is None:
        parser.error('Set BUSYCOQ or use --busy /path/to/busycoq/verify')
    replay(args.busy, args.out)
