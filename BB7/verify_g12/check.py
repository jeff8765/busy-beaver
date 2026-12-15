"""Rebuild the seven-state proof from source and run the Coq kernel checker.

From this directory run
    python3 -B check.py --busy /path/to/busycoq/verify

Alternatively set BUSYCOQ to the verify directory. The BB7 dependencies
come from ../verify. Only the standard Python library and coqc/coqchk
are required.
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

HERE = Path(__file__).resolve().parent
LIBS = ('BusyCoq', 'BB7', 'G12', 'GCert')
TARGET = 'G12/GSeven.v'
OBJECT = 'G12.GSeven'
REQUIRED = {
    'G12/GThirty.v': ('time30', 'BB7_lower30', 'champion_strong30',
                     'champion_Z30', 'three_starts30'),
    'G12/GFour.v': ('four_starts',),
    'G12/GForever.v': ('g_forever', 'returning_forever'),
    'G12/GSeven.v': ('seven_starts',),
}
FLAGS = (getattr(subprocess, 'IDLE_PRIORITY_CLASS', 0) |
         getattr(subprocess, 'CREATE_NO_WINDOW', 0))
CLOSED = 'Closed under the global context'


def need(ok, reason):
    if not ok:
        raise RuntimeError(reason)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def manifest(files):
    return ''.join(f'{sha(data)}  {name}\n' for name, data in files.items()).encode('ascii')


def sources(busy, bb7):
    """The manifest records every source in compilation order."""
    base = {'BusyCoq': busy, 'BB7': bb7, 'G12': HERE/'G12', 'GCert': HERE/'GCert'}
    result = {}
    for line in (HERE/'sources.sha256').read_text(encoding='ascii').splitlines():
        digest, name = line.split()
        need(re.fullmatch(r'(BusyCoq|BB7|G12|GCert)/[A-Za-z0-9_]+\.v', name),
             'Invalid source name')
        need(name not in result, f'Duplicate {name}')
        lib, fname = name.split('/')
        path = base[lib]/fname
        need(path.is_file(), f'Missing {name}. Please check --busy and --bb7.')
        data = path.read_bytes()
        if sha(data) != digest:
            lf = data.replace(b'\r\n', b'\n')
            data = lf if sha(lf) == digest else lf.replace(b'\n', b'\r\n')
        need(sha(data) == digest, f'Source digest mismatch for {name}')
        result[name] = data
    for lib in ('G12', 'GCert'):
        names = {f'{lib}/{p.name}' for p in base[lib].glob('*.v')}
        listed = {n for n in result if n.startswith(lib + '/')}
        need(names == listed, f'Unlisted or missing {lib} sources: {sorted(names ^ listed)}')
    return result


def compiler():
    name = 'coqc.exe' if os.name == 'nt' else 'coqc'
    direct = Path(os.environ['COQBIN'])/name if 'COQBIN' in os.environ else None
    path = direct or shutil.which(name)
    need(path and Path(path).is_file(), 'Set COQBIN to the directory containing coqc and coqchk.')
    return Path(path).absolute()


def verify(files, parent, coqc, gate=lambda: None):
    """Build in a fresh private directory. No pre-existing project objects are used."""
    coqc = Path(coqc).absolute()
    coqchk = coqc.with_name('coqchk.exe' if os.name == 'nt' else 'coqchk')
    need(coqchk.is_file(), 'Cannot locate coqchk beside coqc.')
    need(list(files)[-1:] == [TARGET], 'The final source must be G12/GSeven.v.')
    for path, theorems in REQUIRED.items():
        for name in theorems:
            need(f'Print Assumptions {name}.'.encode() in files[path],
                 f'Missing assumption check on {name}')
    parent = Path(parent).resolve()
    parent.mkdir(exist_ok=True, parents=True)
    work = Path(tempfile.mkdtemp(prefix='replay_', dir=parent))
    print(f'Working directory: {work}', flush=True)
    report = work/'report.txt'
    logs = work/'logs'
    logs.mkdir()
    env = os.environ.copy()
    env.pop('COQPATH', None)
    load = []
    for name in LIBS:
        (work/name).mkdir()
        load += ['-Q', str(work/name), name]
    for name, data in files.items():
        (work/name).write_bytes(data)
    digests = manifest(files)
    (work/'sources.sha256').write_bytes(digests)

    def say(message):
        print(message, flush=True)
        with report.open('a', encoding='utf-8', newline='\n') as out:
            print(message, file=out)

    def run(label, cmd, limit=2400):
        gate()
        start = time.monotonic()
        result = subprocess.run(cmd, cwd=work, env=env, creationflags=FLAGS,
                                capture_output=True, timeout=limit)
        elapsed = time.monotonic()-start
        text = (result.stdout+result.stderr).decode('utf-8', 'replace').replace('\r', '')
        (logs/(label+'.log')).write_text(text, encoding='utf-8')
        say(f'{label} exit {result.returncode} seconds {elapsed:.2f}')
        if result.returncode:
            print(text[-3000:].encode('ascii', 'backslashreplace').decode(), flush=True)
            raise RuntimeError(f'{label} failed. See logs/{label}.log.')
        return text

    started = time.monotonic()
    say(f'Manifest SHA-256 {sha(digests)}')
    say(run('coqc-version', [coqc, '--version']).strip())
    checks = 0
    for name, data in files.items():
        module = name[:-2].replace('/', '.')
        text = run(module, [coqc, '-q', *load, str(work/name)])
        need((work/name).with_suffix('.vo').is_file(), f'No object for {module}')
        if name.startswith(('G12/', 'GCert/')):
            count = len(re.findall(rb'(?m)^\s*Print Assumptions\s+\w+\.', data))
            need('Axioms:' not in text and text.count(CLOSED) == count,
                 f'Unexpected assumptions in {module}. See logs/{module}.log.')
            if count:
                say(f'{module} closed checks {count}')
            checks += count
        if name == TARGET:
            need('1RB1RG_1RC0LB_1LD1LB_1RE0LC_1RZ0RF_0RG1RD_1RA1RF' in text,
                 'Unexpected machine in the final theorem')
            print(text.strip(), flush=True)
    need(checks == 43, f'Expected 43 closed assumption checks, got {checks}.')
    # Write the kernel transcript directly so a long check can be inspected.
    gate()
    start = time.monotonic()
    with (logs/'coqchk.log').open('wb') as transcript:
        # coqchk leaves the vm_compute machine off by default, which is much slower here.
        chk = subprocess.run([coqchk, '-bytecode-compiler', 'yes', *load, OBJECT],
                             cwd=work, env=env, creationflags=FLAGS,
                             stdout=transcript, stderr=subprocess.STDOUT, timeout=14400)
    say(f'coqchk exit {chk.returncode} seconds {time.monotonic()-start:.2f}')
    need(chk.returncode == 0, 'Kernel check failed. See logs/coqchk.log.')
    for name, data in files.items():
        need((work/name).read_bytes() == data, f'Source changed during replay: {name}')
    elapsed = time.monotonic()-started
    say(f'PASS {len(files)} sources, {checks} closed checks, coqchk {OBJECT}, seconds {elapsed:.2f}')
    return work


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--busy', type=Path, default=os.environ.get('BUSYCOQ'),
                   help='Directory containing TM.v, Individual.v and other BusyCoq modules')
    p.add_argument('--bb7', type=Path, default=HERE.parent/'verify',
                   help='Directory containing BB72.v, Individual72.v, Defs.v and Uniq.v')
    p.add_argument('--out', type=Path, default=HERE/'recheck',
                   help='Parent folder for a new replay directory')
    a = p.parse_args()
    if a.busy is None:
        p.error('set BUSYCOQ or supply --busy /path/to/busycoq/verify')
    verify(sources(a.busy, a.bb7), a.out, compiler())
