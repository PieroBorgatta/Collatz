#!/usr/bin/env python3
"""Validate or explicitly replay the isolated post-v7 Lean sources.

Default is read-only validation. --run compiles sequentially, once per source,
from the canonical research paths into a fresh work/ overlay. No canonical
source/package is modified and no cached-import/cold-build claim is made.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
REPOSITORY = HERE.parents[2]
LEAN_PROJECT = REPOSITORY / 'lean'
MANIFEST = HERE / 'A_formal_replay_manifest.json'
WORK = REPOSITORY / 'work/post_v7_research_2026-11-17'
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run_read(command: list[str]) -> str:
    return subprocess.run(command, cwd=LEAN_PROJECT, check=True, text=True,
                          capture_output=True).stdout.strip()


def checked_path(relative: str, expected: str) -> Path:
    path = (REPOSITORY / relative).resolve()
    if not path.is_relative_to(REPOSITORY.resolve()):
        raise ValueError(f'Path leaves repository: {relative}')
    if digest(path) != expected:
        raise ValueError(f'Hash mismatch: {relative}')
    return path


def parse_axioms(text: str) -> dict[str, list[str]]:
    pairs = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S)
    pairs += re.findall(r'POST_V7_ROOT_AUDIT_OK\|([^|\s]+)\|\[([^\]]*)\]', text, re.S)
    return {name: sorted(part.strip() for part in axioms.split(',') if part.strip())
            for name, axioms in pairs}


def validate(manifest: dict) -> None:
    if (LEAN_PROJECT / 'lean-toolchain').read_text().strip() != manifest['lean_toolchain']:
        raise ValueError('Lean toolchain pin mismatch')
    if run_read(['git', '-C', '.lake/packages/mathlib', 'rev-parse', 'HEAD']) != manifest['mathlib_revision']:
        raise ValueError('Mathlib revision pin mismatch')
    for relative, expected in manifest['pinned_files'].items():
        checked_path(relative, expected)
    for entry in manifest['sources']:
        checked_path(entry['path'], entry['source_sha256'])
        checked_path(entry['receipt_path'], entry['receipt_sha256'])
        historical_log = checked_path(entry['historical_log_path'], entry['historical_log_sha256'])
        text = historical_log.read_text()
        roots = parse_axioms(text)
        if (set(roots) != set(entry['audit_roots']) or 'sorryAx' in text
                or any(set(axioms) - ALLOWED_AXIOMS for axioms in roots.values())):
            raise ValueError(f"Historical root/axiom audit mismatch: {entry['module']}")
    names = [entry['module'] for entry in manifest['sources']]
    if len(names) != len(set(names)):
        raise ValueError('Duplicate replay module')
    earlier: set[str] = set()
    for entry in manifest['sources']:
        if not set(entry['session_imports']).issubset(earlier):
            raise ValueError(f"Non-topological imports for {entry['module']}")
        earlier.add(entry['module'])
    print(f"Validated {len(names)} isolated sources, source/log/receipt hashes, "
          f"and {len(manifest['pinned_files'])} pinned source/cache files.", flush=True)
    print('Cached imports are fingerprinted, not rebuilt or independently replayed.', flush=True)


def selected_entries(manifest: dict, selected: list[str] | None) -> list[dict]:
    by_name = {entry['module']: entry for entry in manifest['sources']}
    wanted = set(selected or by_name)
    unknown = wanted - by_name.keys()
    if unknown:
        raise ValueError(f'Unknown modules: {sorted(unknown)}')
    todo = list(wanted)
    while todo:
        name = todo.pop()
        for dependency in by_name[name]['session_imports']:
            if dependency not in wanted:
                wanted.add(dependency)
                todo.append(dependency)
    return [entry for entry in manifest['sources'] if entry['module'] in wanted]


def replay(manifest: dict, entries: list[dict], output: Path) -> int:
    output = output.resolve()
    if not output.is_relative_to(WORK.resolve()) or output == WORK.resolve():
        raise ValueError('Replay output must be a proper subdirectory of session work/')
    if output.exists():
        raise ValueError('Replay output already exists; choose a new directory')
    # Resolve the pinned compiler and the normal project search path through Lake.
    prefix = Path(run_read(['lake', 'env', 'lean', '--print-prefix']))
    compiler = prefix / 'bin/lean'
    version = run_read([str(compiler), '--version'])
    if manifest['lean_version_fragment'] not in version:
        raise ValueError(f'Unexpected compiler: {version}')
    base_search_path = run_read(['lake', 'env', 'printenv', 'LEAN_PATH'])
    environment = os.environ.copy()
    overlay = output / 'overlay'
    overlay.mkdir(parents=True)
    environment['LEAN_PATH'] = str(overlay) + os.pathsep + base_search_path
    result = {
        'started_at_utc': datetime.now(timezone.utc).isoformat(),
        'manifest_sha256': digest(MANIFEST),
        'toolchain': version,
        'mathlib_revision': manifest['mathlib_revision'],
        'cached_imports_rebuilt': False,
        'independent_kernel_replay': False,
        'canonical_source_mutations': False,
        'compiler_memory_limit_MiB': 4096,
        'compiler_threads': 1,
        'sources': [],
    }
    exit_code = 0
    for entry in entries:
        source = checked_path(entry['path'], entry['source_sha256'])
        module = entry['module']
        log = output / (module + '.log')
        olean = overlay / (module + '.olean')
        command = [str(compiler), '--memory=4096', '--threads=1',
                   '--root=' + str(HERE), '-o', str(olean), str(source)]
        print(f'Checking {module} once ...', flush=True)
        with log.open('w') as stream:
            completed = subprocess.run(command, cwd=LEAN_PROJECT, env=environment,
                                       stdout=stream, stderr=subprocess.STDOUT)
        text = log.read_text()
        roots = parse_axioms(text)
        good_roots = set(roots) == set(entry['audit_roots'])
        good_axioms = all(set(axioms) <= ALLOWED_AXIOMS for axioms in roots.values())
        passed = (completed.returncode == 0 and 'error:' not in text
                  and 'sorryAx' not in text and good_roots and good_axioms)
        row = {'module': module, 'command': command, 'compiler_exit_code': completed.returncode,
               'source_sha256': digest(source), 'log_sha256': digest(log),
               'audited_roots': roots, 'passed': passed}
        if olean.exists():
            row['olean_sha256'] = digest(olean)
        result['sources'].append(row)
        print(f"{module}: {'PASS' if passed else 'FAIL'}", flush=True)
        if not passed:
            exit_code = completed.returncode or 1
            print('Stopped after this failure; no automatic retry.', flush=True)
            break
    result['completed_at_utc'] = datetime.now(timezone.utc).isoformat()
    result['passed'] = exit_code == 0
    result['requested_modules'] = [entry['module'] for entry in entries]
    (output / 'replay_result.json').write_text(json.dumps(result, indent=2, sort_keys=True) + '\n')
    print(f'Replay evidence: {output / "replay_result.json"}', flush=True)
    return exit_code


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--run', action='store_true', help='Explicitly compile the selected sources once')
    parser.add_argument('--select', action='append', metavar='MODULE', help='Select a module; session dependencies are included')
    parser.add_argument('--output', type=Path, help='New output directory under session work/')
    args = parser.parse_args()
    manifest = json.loads(MANIFEST.read_text())
    validate(manifest)
    entries = selected_entries(manifest, args.select)
    print('Selected order: ' + ', '.join(entry['module'] for entry in entries), flush=True)
    if not args.run:
        print('Validation only; no Lean compiler check was launched.', flush=True)
        return 0
    output = args.output or WORK / ('formal_replay_' + datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ'))
    return replay(manifest, entries, output)


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (ValueError, OSError, subprocess.CalledProcessError) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        raise SystemExit(1)
