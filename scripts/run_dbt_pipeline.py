"""Run the portfolio pipeline with structured, auditable execution logs."""
from __future__ import annotations

import json
import subprocess
import sys
import time
from datetime import datetime, timezone
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
LOG_DIR = ROOT / "artifacts"
LOG_DIR.mkdir(exist_ok=True)


def main() -> int:
    started = time.perf_counter()
    run_id = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    command = ["dbt", "build", "--profiles-dir", str(ROOT)]
    result = subprocess.run(command, cwd=ROOT, text=True, capture_output=True)
    record = {
        "run_id": run_id,
        "started_at_utc": run_id,
        "duration_seconds": round(time.perf_counter() - started, 3),
        "command": command,
        "status": "passed" if result.returncode == 0 else "failed",
        "return_code": result.returncode,
        "stdout_tail": result.stdout[-4000:],
        "stderr_tail": result.stderr[-4000:],
    }
    output = LOG_DIR / f"pipeline_run_{run_id}.json"
    output.write_text(json.dumps(record, indent=2), encoding="utf-8")
    print(json.dumps({k: record[k] for k in ("run_id", "status", "duration_seconds")}, indent=2))
    print(f"Execution record: {output.relative_to(ROOT)}")
    return result.returncode


if __name__ == "__main__":
    sys.exit(main())
