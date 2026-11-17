#!/usr/bin/env python3
"""One sequential, source-pinned external atom-floor closure build.

This script builds only local imports needed by AtomFloorBridge. It reuses
the isolated checkout's pinned Mathlib cache, never the main project's cache.
It does not run a package installation, an independent checker or a publication.
"""

from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("checkout", type=Path)
    parser.add_argument("receipt_dir", type=Path)
    parser.add_argument("--total-seconds", type=int, default=7200)
    parser.add_argument("--module-seconds", type=int, default=600)
    parser.add_argument("--resume", action="store_true",
                        help="Verify and skip the recorded successful prefix; no unchecked object reuse")
    args = parser.parse_args()
    checkout = args.checkout.resolve()
    receipts = args.receipt_dir.resolve()
    receipts.mkdir(parents=True, exist_ok=True)
    commit = subprocess.check_output(
        ["git", "rev-parse", "HEAD"], cwd=checkout, text=True
    ).strip()
    expected_commit = "17e43a340f22ccc0cbd7063a0862a93f72373979"
    if commit != expected_commit:
        raise SystemExit(f"Unexpected checkout commit: {commit}")
    if subprocess.check_output(
        ["git", "status", "--porcelain", "--untracked-files=no"], cwd=checkout, text=True
    ).strip():
        raise SystemExit("External tracked sources differ from the pinned checkout")
    if (checkout / "lean-toolchain").read_text().strip() != "leanprover/lean4:v4.30.0-rc2":
        raise SystemExit("Unexpected external toolchain")
    manifest = json.loads((checkout / "lake-manifest.json").read_text())
    mathlib = next(p for p in manifest["packages"] if p["name"] == "mathlib")
    expected_mathlib = "5450b53e5ddc75d46418fabb605edbf36bd0beb6"
    if mathlib["rev"] != expected_mathlib:
        raise SystemExit("Unexpected Mathlib pin")
    actual_mathlib = subprocess.check_output(
        ["git", "rev-parse", "HEAD"], cwd=checkout / ".lake/packages/mathlib", text=True
    ).strip()
    if actual_mathlib != expected_mathlib:
        raise SystemExit("Mathlib checkout does not match manifest")

    modules = {
        path.relative_to(checkout).with_suffix("").as_posix().replace("/", "."): path
        for path in checkout.rglob("*.lean")
        if ".lake" not in path.relative_to(checkout).parts
        and ".git" not in path.relative_to(checkout).parts
    }
    visited: set[str] = set()
    order: list[str] = []

    def visit(module: str) -> None:
        if module in visited:
            return
        visited.add(module)
        path = modules.get(module)
        if path is None:
            return
        for line in path.read_text().splitlines():
            if line.startswith("import "):
                for dep in line.removeprefix("import ").split():
                    visit(dep)
        order.append(module)

    visit("AtomFloorBridge")
    env = os.environ.copy()
    lean_path = subprocess.check_output(
        ["lake", "env", "printenv", "LEAN_PATH"], cwd=checkout, text=True
    ).strip()
    env["LEAN_PATH"] = lean_path
    lean = subprocess.check_output(["elan", "which", "lean"], cwd=checkout, text=True).strip()
    version = subprocess.check_output([lean, "--version"], cwd=checkout, text=True).strip()
    start = time.monotonic()
    receipt = {
        "started_at_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "commit": commit,
        "mathlib_commit": actual_mathlib,
        "lean": version,
        "checker_binary_sha256": digest(Path(lean)),
        "local_module_count": len(order),
        "concurrency": 1,
        "memory_limit_mb_per_module": 3072,
        "independent_kernel_replay": False,
        "mathlib_rebuilt": False,
        "complete": False,
        "modules": [],
    }
    receipt_path = receipts / "receipt.json"

    if args.resume:
        previous = json.loads(receipt_path.read_text())
        if (previous.get("commit"), previous.get("mathlib_commit"), previous.get("lean")) != (
            commit, actual_mathlib, version
        ):
            raise SystemExit("Resume pins/checker version do not match previous receipt")
        checker_hash = digest(Path(lean))
        if previous.get("checker_binary_sha256") != checker_hash:
            raise SystemExit("Resume checker binary hash does not match stopped receipt")
        accepted = previous.get("modules", [])
        if len(accepted) > len(order):
            raise SystemExit("Resume receipt is longer than target closure")
        for index, item in enumerate(accepted):
            module = order[index]
            output = checkout / ".lake/build/lib/lean" / Path(*module.split(".")).with_suffix(".olean")
            log = receipts / (module + ".log")
            if (item.get("module") != module or item.get("returncode") != 0
                    or digest(modules[module]) != item.get("source_sha256")
                    or digest(output) != item.get("olean_sha256")
                    or digest(log) != item.get("log_sha256")):
                raise SystemExit(f"Resume accepted-prefix validation failed at {module}")
        stamp = dt.datetime.now(dt.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
        snapshot = receipts / ("receipt_before_resume_" + stamp + ".json")
        snapshot.write_bytes(receipt_path.read_bytes())
        receipt = previous
        receipt.setdefault("resume_segments", []).append({
            "started_at_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
            "previous_receipt": str(snapshot),
            "previous_receipt_sha256": digest(snapshot),
            "verified_successful_prefix_length": len(accepted),
            "total_seconds_for_new_segment": args.total_seconds,
            "checker_binary_sha256": checker_hash,
        })
        receipt["complete"] = False
        receipt.pop("stop_reason", None)
        receipt.pop("stopped_at_utc", None)

    def save() -> None:
        receipt["elapsed_seconds"] = round(time.monotonic() - start, 3)
        receipt_path.write_text(json.dumps(receipt, indent=2) + "\n")

    save()
    for index, module in enumerate(order, 1):
        if index <= len(receipt["modules"]):
            continue
        source = modules[module]
        module_path = Path(*module.split("."))
        output = checkout / ".lake/build/lib/lean" / module_path.with_suffix(".olean")
        output.parent.mkdir(parents=True, exist_ok=True)
        log = receipts / (module + ".log")
        remaining = args.total_seconds - (time.monotonic() - start)
        if remaining <= 0:
            receipt["stop_reason"] = "Targeted build wall-time budget exhausted"
            save()
            return 2
        options = [
            "--threads=1", "--tstack=65536", "-M3072", "-DElab.async=false",
            "-DautoImplicit=" + ("true" if module.startswith("Erdos1135") else "false"),
            "-DrelaxedAutoImplicit=" + ("true" if module.startswith("Erdos1135") else "false"),
        ]
        if module.startswith("Erdos1135"):
            options.append("-Dbackward.isDefEq.respectTransparency=false")
        command = [lean, *options, "-o", str(output), "-i", str(output.with_suffix(".ilean")),
                   str(source.relative_to(checkout))]
        stamp = time.monotonic()
        try:
            with log.open("w") as handle:
                run = subprocess.run(command, cwd=checkout, env=env, stdout=handle,
                                     stderr=subprocess.STDOUT,
                                     timeout=min(args.module_seconds, remaining))
            code = run.returncode
        except subprocess.TimeoutExpired:
            code = "timeout"
        item = {
            "module": module,
            "source_sha256": digest(source),
            "returncode": code,
            "elapsed_seconds": round(time.monotonic() - stamp, 3),
            "log_sha256": digest(log),
            "command": command,
        }
        if code == 0:
            item["olean_sha256"] = digest(output)
        receipt["modules"].append(item)
        print(f"[{index}/{len(order)}] {module}: {code}, {item['elapsed_seconds']} s", flush=True)
        if code != 0:
            receipt["stop_reason"] = f"First failing or resource-limited module: {module}"
            save()
            return 1
        save()
    receipt["complete"] = True
    receipt["finished_at_utc"] = dt.datetime.now(dt.timezone.utc).isoformat()
    save()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
