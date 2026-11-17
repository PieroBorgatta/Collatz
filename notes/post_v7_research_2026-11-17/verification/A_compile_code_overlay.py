#!/usr/bin/env python3
"""Run from `lake env`; add only the session's hashed standalone olean overlay."""
import os
from pathlib import Path
import subprocess
import sys

repository = Path(__file__).resolve().parents[3]
overlay = repository / 'work/post_v7_research_2026-11-17/code_overlay'
environment = os.environ.copy()
environment['LEAN_PATH'] = str(overlay) + os.pathsep + environment.get('LEAN_PATH', '')
arguments = ['lean', '--memory=4096', '--threads=1', *sys.argv[1:]]
raise SystemExit(subprocess.run(arguments, env=environment).returncode)
