"""Rebuild the comparison of two ten-state runs with Coq 8.20.1."""
import argparse
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from hashlib import sha256
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from time import monotonic

from certificates import tape_files
from u_certificates import tape_files as u_tapes
from itertools import chain

HERE = Path(__file__).resolve().parent
PROBES = {
    'Probe/Statements.v':64,
    'UProbe/Statements.v':60, 'Evidence/Ranking.v':8,
}


def inputs():
    manifest = (HERE / 'sources.sha256').read_bytes()
    expected = {}
    for line in manifest.decode('ascii').splitlines():
        digest, name = line.split()
        if not re.fullmatch(r'[A-Za-z0-9_]+/[A-Za-z0-9_]+\.v', name) or name in expected:
            raise ValueError(f'Invalid or duplicate module {name}')
        expected[name] = digest
    files = {p.relative_to(HERE).as_posix(): p.read_bytes() for p in HERE.glob('*/*.v')}
    for name, data in chain(tape_files(),u_tapes()):
        if name in files:
            raise ValueError('Duplicate module ' + name)
        files[name] = data
    if set(files) != set(expected):
        raise ValueError(f'Unexpected or missing files: {sorted(set(files) ^ set(expected))}')
    for name, digest in expected.items():
        if sha256(files[name]).hexdigest() != digest:
            raise ValueError('SHA-256 mismatch for ' + name)
    for path, count in PROBES.items():
        if files[path].count(b'Print Assumptions ') != count:
            raise ValueError('Wrong number of assumption checks in '+path)
    print(f'Verified {len(files)} sources. Manifest SHA-256 {sha256(manifest).hexdigest()}.', flush=True)
    return {name: files[name] for name in expected}


def command(args, work, log):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open('wb') as output:
        code = subprocess.call(args, cwd=work, stdout=output, stderr=subprocess.STDOUT)
    if code:
        tail = log.read_bytes()[-2800:].decode('utf-8', errors='replace')
        raise RuntimeError(f'{args[0]} failed ({code}). See {log}\n{tail}')


def dependencies(work, files, load):
    project = '\n'.join([*load, *files]) + '\n'
    (work / '_CoqProject').write_text(project, encoding='ascii')
    path = work / 'dependencies.txt'
    command(['coqdep', '-f', '_CoqProject'], work, path)
    deps = {}
    for line in path.read_text(encoding='utf-8').replace('\\', '/').splitlines():
        targets, sep, needed = line.partition(':')
        for obj in targets.split():
            if sep and obj.endswith('.vo') and obj[:-1] in files:
                deps[obj[:-1]] = {x[:-1] for x in needed.split()
                                  if x.endswith('.vo') and x[:-1] in files}
    if set(deps) != set(files):
        raise RuntimeError(f'Incomplete coqdep output in {path}. Try --jobs 1.')
    return deps


def build(work, files, jobs, kernel):
    start = monotonic()
    dirs = sorted({name.split('/')[0] for name in files})
    load = [arg for name in dirs for arg in ('-Q', name, name)]
    if any(work.iterdir()):
        raise ValueError(f'Please select a new or empty build directory. {work} already has files.')
    print('Build directory', work, flush=True)
    for name, data in files.items():
        path = work / name
        path.parent.mkdir(exist_ok=True)
        path.write_bytes(data)
    # A serial build uses the checked-in topological order directly.
    deps = (dependencies(work, files, load) if jobs > 1 else {f: set() for f in files})
    done, running = set(), {}
    with ThreadPoolExecutor(jobs) as pool:
        while len(done) < len(files):
            for name in list(deps):
                if len(running) == jobs:
                    break
                if deps[name] <= done:
                    log = (work / name).with_suffix('.log')
                    future = pool.submit(command, ['coqc', '-q', *load, name], work, log)
                    running[future] = name
                    del deps[name]
            if not running:
                raise RuntimeError('Unresolved dependencies ' + str(deps))
            for future in wait(running, return_when=FIRST_COMPLETED)[0]:
                name = running.pop(future)
                future.result()
                done.add(name)
                print(f'{len(done):3d}/{len(files)} {monotonic()-start:8.1f}s  {name}', flush=True)
    for path,count in PROBES.items():
        log=(work/path).with_suffix('.log')
        report=log.read_text(encoding='utf-8',errors='replace')
        closed=report.count('Closed under the global context')
        if closed!=count or re.search(r'(?m)^\s*(Axioms:|Assumptions:)',report):
            raise RuntimeError(f'Expected {count} closed statements in {path}, saw {closed}.')
        print(f'{closed} closed checks in {log}',flush=True)
    if kernel:
        print('Starting coqchk with bytecode enabled.', flush=True)
        log = work / 'coqchk.log'
        command(['coqchk', '-bytecode-compiler', 'yes', *load, 'Evidence.Ranking'], work, log)
        if b'Modules were successfully checked' not in log.read_bytes()[-8192:]:
            raise RuntimeError('Missing coqchk success report. See ' + str(log))
        print('coqchk passed.', flush=True)
    else:
        print('Separate coqchk pass skipped at caller request.', flush=True)
    print(f'Two ten-state runs and their comparison passed in {monotonic()-start:.1f}s.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, help='New or empty build directory. Default is temporary.')
    parser.add_argument('--hashes-only', action='store_true')
    parser.add_argument('--no-kernel', action='store_true', help='Skip the independent coqchk pass.')
    parser.add_argument('--jobs', type=int, default=1, help='Number of parallel coqc processes.')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    checked = inputs()
    if not args.hashes_only:
        for exe in ['coqc'] + (['coqdep'] if args.jobs > 1 else []) + ([] if args.no_kernel else ['coqchk']):
            if shutil.which(exe) is None:
                parser.error('Could not find ' + exe + ' on PATH')
        if args.out:
            args.out.mkdir(parents=True, exist_ok=True)
            build(args.out.resolve(), checked, args.jobs, not args.no_kernel)
        else:
            with tempfile.TemporaryDirectory(prefix='bb10_b19027_') as tmp:
                build(Path(tmp), checked, args.jobs, not args.no_kernel)
