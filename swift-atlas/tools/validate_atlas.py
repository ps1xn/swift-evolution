#!/usr/bin/env python3
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def fail(message: str) -> None:
    print(f"FAIL: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    manifest = json.loads((ROOT / "manifest.json").read_text(encoding="utf-8"))
    records = json.loads((ROOT / "data" / "proposals.json").read_text(encoding="utf-8"))
    commit = manifest["source_commit"]
    if not re.fullmatch(r"[0-9a-f]{40}", commit):
        fail("manifest source_commit no es un SHA completo")
    if len(records) != manifest["proposal_count"]:
        fail("proposal_count del manifest no coincide")

    required = {"se", "title", "status", "status_normalized", "implemented_versions",
                "authors", "review_managers", "filename", "source"}
    seen_numbers: set[int] = set()
    seen_filenames: set[str] = set()
    for record in records:
        missing = required - record.keys()
        if missing:
            fail(f"SE-{record.get('se', '?')}: faltan campos {sorted(missing)}")
        number = record["se"]
        seen_numbers.add(number)
        if record["filename"] in seen_filenames:
            fail(f"{record['filename']}: nombre de archivo duplicado")
        seen_filenames.add(record["filename"])
        if not isinstance(record["title"], str) or not record["title"]:
            fail(f"SE-{number}: título inválido")
        if record["source"]["commit"] != commit:
            fail(f"SE-{number}: SHA de fuente distinto")
        if record["source"]["url"] != (
            f"https://github.com/swiftlang/swift-evolution/blob/{commit}/proposals/{record['filename']}"
        ):
            fail(f"SE-{number}: URL de fuente no coincide")

    if len(records) != 570:
        fail(f"se esperaban 570 propuestas, se encontraron {len(records)}")
    print(f"OK: {len(records)} propuestas; SHA {commit}")
    print("OK: campos obligatorios, unicidad y anclas de fuente")


if __name__ == "__main__":
    main()
