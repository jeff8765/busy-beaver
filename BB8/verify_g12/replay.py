"""Fresh builds for the eight- and nine-state G12 extensions.

Each sources.sha256 lists the complete input in dependency order, including
the external BusyCoq files. Only these sources are copied into the build.
"""
from __future__ import annotations

import argparse
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time

CLOSED = 'Closed under the global context'
PROBE = 'Probe/Statements.v'
FLAGS = (getattr(subprocess, 'BELOW_NORMAL_PRIORITY_CLASS', 0) |
         getattr(subprocess, 'CREATE_NO_WINDOW', 0))


def check(ok, reason):
    if not ok:
        raise RuntimeError(reason)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def source_path(here, busy, name):
    """Map logical source names to the shared and machine-specific files."""
    lib, filename = name.split('/')
    if here.name == 'comparison' and here.parent.name == 'verify_split' and not (here / name).is_file():
        here = here.parent
    if here.name == 'verify_detour' and lib in ('BB8', 'G12', 'GCert', 'Split', 'SplitCert'):
        here = here.parent / 'verify_split'
    if here.name == 'verify_split' and lib in ('BB8', 'G12', 'GCert'):
        here = here.parent / 'verify_g12'
    if here.name == 'verify_relay' and lib in ('BB9', 'G12', 'GCert', 'Bank'):
        here = here.parent / 'verify_bank'
    if here.name == 'verify_bank' and lib in ('BB9', 'G12', 'GCert', 'Compare'):
        here = here.parent / 'verify_g12'
    root = here.parents[1]
    if lib == 'BusyCoq':
        return busy / filename
    if lib in ('G12', 'GCert'):
        if (here / name).is_file():
            return here / name
        if name == 'GCert/Graham.v':
            return root / 'BB8' / 'verify_g12' / name
        return root / 'BB7' / 'verify_g12' / name
    if name == 'Roro/Q9AbsMath.v' or lib == 'Q9':
        return root / 'BB9' / 'verify_q9' / 'q9' / filename
    if lib == 'BB8' and here.parent.name == 'BB9':
        return root / 'BB9' / 'verify_q9' / 'lib' / filename
    return here / name


def sources(here, busy):
    files = {}
    manifest = (here / 'sources.sha256').read_text(encoding='ascii')
    for line in manifest.splitlines():
        expected, name = line.split()
        check(re.fullmatch(r'[A-Za-z0-9_]+/[A-Za-z0-9_]+\.v', name),
              f'Invalid source name {name!r}')
        check(name not in files, f'Duplicate input {name}')
        src = source_path(here, busy, name)
        check(src.is_file(), f'Missing {src}')
        data = src.read_bytes().replace(b'\r\n', b'\n')
        check(digest(data) == expected, f'Source digest mismatch for {src}')
        files[name] = data
    check(list(files)[-1:] == [PROBE], f'Last input must be {PROBE}')
    unlisted = {f.relative_to(here).as_posix() for f in here.glob('*/*.v')} - set(files)
    check(not unlisted, f'Unlisted proof files {sorted(unlisted)}')
    return files


def executable(program):
    name = program + ('.exe' if os.name == 'nt' else '')
    home = os.environ.get('COQBIN')
    path = str(Path(home) / name) if home else shutil.which(name)
    check(path and Path(path).is_file(), f'Put {name} on PATH or set COQBIN.')
    return str(Path(path).resolve())


def kernel_progress(log):
    """Show the most recent constant or library in a bounded tail of the log."""
    try:
        with log.open('rb') as stream:
            stream.seek(max(0, log.stat().st_size - 16384))
            tail = stream.read(16384)
    except OSError:
        return ''
    for line in reversed(tail.splitlines()):
        line = line.strip()
        if line.lower().startswith((b'checking cst:', b'checking library:')):
            return ', ' + line[:180].decode('utf8', 'replace')
    return ''


def run_coqchk(command, **kwargs):
    log = Path(kwargs['stdout'].name)
    start = time.monotonic()
    with subprocess.Popen(command, **kwargs) as process:
        try:
            while True:
                try:
                    process.wait(timeout=120)
                    return process
                except subprocess.TimeoutExpired:
                    elapsed = int(time.monotonic() - start)
                    print(f'coqchk running for {elapsed} seconds{kernel_progress(log)}', flush=True)
        except BaseException:
            process.kill()
            raise


def verify(here, files, out, machine, theorems, kernel):
    proof = files[PROBE].decode('utf8')
    selected = re.findall(r'(?m)^Print Assumptions ([a-zA-Z0-9_.]+)\.$', proof)
    check(selected == list(theorems), f'Unexpected probe list in {PROBE}')
    coqc = executable('coqc')
    coqchk = executable('coqchk') if kernel else None
    out = out.resolve()
    out.mkdir(parents=True, exist_ok=True)
    work = Path(tempfile.mkdtemp(prefix='replay_', dir=out))
    logs = work / 'logs'
    logs.mkdir()
    report = work / 'report.txt'
    print(f'Working directory: {work}', flush=True)
    env = os.environ.copy()
    env.pop('COQPATH', None)
    load = []
    for lib in sorted({f.split('/')[0] for f in files}):
        (work / lib).mkdir()
        load += ['-Q', lib, lib]
    for name, data in files.items():
        (work / name).write_bytes(data)
    manifest = ''.join(f'{digest(v)}  {k}\n' for k, v in files.items()).encode('ascii')
    (work / 'sources.sha256').write_bytes(manifest)

    def say(line):
        print(line, flush=True)
        with report.open('a', encoding='utf8', newline='\n') as log:
            print(line, file=log)

    def run(label, command, retain=True):
        start = time.monotonic()
        log = logs / (label + '.log')
        with log.open('wb') as stream:
            runner = run_coqchk if label == 'coqchk' else subprocess.run
            r = runner(command, cwd=work, env=env, creationflags=FLAGS,
                       stdout=stream, stderr=subprocess.STDOUT)
        say(f'{label} exit {r.returncode} seconds {time.monotonic()-start:.2f}')
        if r.returncode:
            with log.open('rb') as stream:
                stream.seek(max(0, log.stat().st_size - 4000))
                print(stream.read().decode('utf8', 'replace'), flush=True)
            raise RuntimeError(f'{label} failed. See {log}')
        if retain:
            return log.read_text(encoding='utf8', errors='replace')

    started = time.monotonic()
    say(f'Manifest SHA-256 {digest(manifest)}')
    say(run('version', [coqc, '--version']).strip())
    for name in files:
        module = name[:-2].replace('/', '.')
        text = run(module, [coqc, '-q', *load, name])
        check((work / name).with_suffix('.vo').is_file(), f'Missing object for {module}')
        check('Axioms:' not in text, f'Unexpected assumptions in {module}')
        if name == PROBE:
            print(text.strip(), flush=True)
            check(machine in text, 'The printed machine differs from the published table.')
            check(text.count(CLOSED) == len(theorems), 'Not every conclusion is closed.')
    if kernel:
        say('Checking Probe.Statements and its dependencies with coqchk.')
        # coqchk leaves the vm_compute machine off by default. Without it the route and
        # residue computations of G12-8 take over 90 minutes to recheck.
        run('coqchk', [coqchk, '-bytecode-compiler', 'yes', *load, 'Probe.Statements'],
            retain=False)
    for name, data in files.items():
        check((work / name).read_bytes() == data, f'Source changed during replay: {name}')
    checked = 'coqchk Probe.Statements' if kernel else 'coqchk skipped'
    say(f'PASS {len(files)} sources, {len(theorems)} closed checks, {checked}, '
        f'seconds {time.monotonic()-started:.2f}')


def main(here, machine, theorems, comparison=None):
    p = argparse.ArgumentParser(description=f'Check the {here.parent.name} G12 extension')
    p.add_argument('--busy', type=Path, default=os.environ.get('BUSYCOQ'),
                   help='Pinned BusyCoq verify directory')
    p.add_argument('--out', type=Path, default=here / 'recheck',
                   help='Parent directory for a fresh build')
    mode = p.add_mutually_exclusive_group()
    mode.add_argument('--hashes-only', action='store_true', help='Only validate the sources')
    mode.add_argument('--no-kernel', action='store_true', help='Skip the separate coqchk pass')
    if comparison:
        p.add_argument('--comparison', action='store_true',
                       help='Check the separate proof comparing G12-8S with G12-8')
    args = p.parse_args()
    if comparison and args.comparison:
        here = here / 'comparison'
        theorems = comparison
    if args.busy is None:
        p.error('set BUSYCOQ or supply --busy /path/to/busycoq/verify')
    files = sources(here, args.busy)
    print(f'Verified {len(files)} source digests.', flush=True)
    if not args.hashes_only:
        verify(here, files, args.out, machine, theorems, not args.no_kernel)
