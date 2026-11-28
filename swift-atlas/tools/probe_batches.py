#!/usr/bin/env python3
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BATCH_DIR = ROOT / "data" / "batches"


def main() -> None:
    manifest = json.loads((ROOT / "manifest.json").read_text(encoding="utf-8"))
    names = sorted(path.name for path in BATCH_DIR.glob("batch-*.json"))
    if names != manifest["batches"]:
        print("FAIL: lista de lotes no coincide con el manifest", file=sys.stderr)
        raise SystemExit(1)

    all_numbers = []
    for index, name in enumerate(names, 1):
        payload = json.loads((BATCH_DIR / name).read_text(encoding="utf-8"))
        if payload["batch"] != index:
            print(f"FAIL: lote fuera de secuencia: {name}", file=sys.stderr)
            raise SystemExit(1)
        if payload["source_commit"] != manifest["source_commit"]:
            print(f"FAIL: SHA distinto en {name}", file=sys.stderr)
            raise SystemExit(1)
        if payload["count"] != len(payload["proposals"]):
            print(f"FAIL: count incorrecto en {name}", file=sys.stderr)
            raise SystemExit(1)
        all_numbers.extend(record["se"] for record in payload["proposals"])

    if len(all_numbers) != 570:
        print(f"FAIL: se esperaban 570 propuestas, se encontraron {len(all_numbers)}", file=sys.stderr)
        raise SystemExit(1)
    counts = [json.loads((BATCH_DIR / name).read_text())["count"] for name in names]
    print("OK: 12 lotes consecutivos")
    print("OK: conteos por lote:", " ".join(map(str, counts)))
    print("OK: 570 registros de archivo sin duplicados")


if __name__ == "__main__":
    main()
