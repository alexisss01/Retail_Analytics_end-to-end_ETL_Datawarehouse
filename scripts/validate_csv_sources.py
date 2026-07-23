"""Lightweight source checks that run before warehouse transformations."""
from __future__ import annotations

import csv
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
EXPECTED = {
    "datasets/source_crm/cust_info.csv": {"cst_id", "cst_key"},
    "datasets/source_crm/prd_info.csv": {"prd_id", "prd_key"},
    "datasets/source_crm/sales_details.csv": {"sls_ord_num", "sls_prd_key", "sls_cust_id"},
    "datasets/source_erp/CUST_AZ12.csv": {"CID", "BDATE", "GEN"},
    "datasets/source_erp/LOC_A101.csv": {"CID", "CNTRY"},
    "datasets/source_erp/PX_CAT_G1V2.csv": {"ID", "CAT", "SUBCAT", "MAINTENANCE"},
}


def main() -> int:
    errors: list[str] = []
    for relative, required in EXPECTED.items():
        path = ROOT / relative
        if not path.exists():
            errors.append(f"missing source: {relative}")
            continue
        with path.open(newline="", encoding="utf-8-sig") as handle:
            reader = csv.reader(handle)
            header = set(next(reader, []))
            missing = required - header
            if missing:
                errors.append(f"{relative}: missing columns {sorted(missing)}")
            if not next(reader, None):
                errors.append(f"{relative}: no data rows")
    if errors:
        print("Source validation failed:")
        print("\n".join(f"- {error}" for error in errors))
        return 1
    print(f"Validated {len(EXPECTED)} source extracts and required headers.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
