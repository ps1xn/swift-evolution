#!/usr/bin/env python3
from __future__ import annotations

import json
import re
import subprocess
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def fail(message: str) -> None:
    print(f"FAIL: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> None:
    records = json.loads((ROOT / "data" / "proposals.json").read_text(encoding="utf-8"))
    manifest = json.loads((ROOT / "manifest.json").read_text(encoding="utf-8"))
    required = {
        "number", "title", "filename", "status", "status_normalized",
        "swift_versions", "authors", "review_manager", "summary",
        "motivation", "proposed_solution", "source",
    }
    if len(records) != 569:
        fail(f"se esperaban 569 propuestas canónicas, se encontraron {len(records)}")
    if manifest["proposal_count"] != 569:
        fail("manifest proposal_count no coincide")
    if "0519-borrow-inout-types.md" not in manifest["excluded_redirects"]:
        fail("el redireccionamiento SE-0519 no está documentado")

    numbers = [record["number"] for record in records]
    duplicates = [number for number, count in Counter(numbers).items() if count > 1]
    if duplicates:
        fail(f"números duplicados: {duplicates}")
    for record in records:
        missing = required - record.keys()
        if missing:
            fail(f"SE-{record['number']:04d}: faltan {sorted(missing)}")
        source = record["source"]
        if source["commit"] != manifest["source_commit"]:
            fail(f"SE-{record['number']:04d}: SHA no coincide")
        expected = f"https://github.com/swiftlang/swift-evolution/blob/{source['commit']}/proposals/{record['filename']}"
        if source["url"] != expected:
            fail(f"SE-{record['number']:04d}: URL no coincide")
        if not re.fullmatch(r"[0-9a-f]{40}", source["commit"]):
            fail(f"SE-{record['number']:04d}: SHA incompleto")

    exact_files = [
        ROOT / "data" / "proposals.schema.json",
        ROOT / "timeline" / "5.x-resumen.md",
        ROOT / "flags.md",
        ROOT / "process" / "index.md",
        ROOT / "process" / "governanza.md",
        ROOT / "process" / "revision.md",
        ROOT / "probes" / "manifest.json",
    ]
    exact_files += [ROOT / "timeline" / f"{version}.md" for version in ("6.0", "6.1", "6.2", "6.3", "6.4", "6.5")]
    exact_files += [ROOT / "areas" / f"{area}.md" for area in (
        "systems-frameworks", "standard-library", "language-compiler", "swiftpm-tooling", "interop-platform",
    )]
    missing = [str(path.relative_to(ROOT)) for path in exact_files if not path.is_file()]
    if missing:
        fail(f"faltan rutas exactas: {missing}")

    source_shas = json.loads((ROOT / "data" / "source-shas.json").read_text(encoding="utf-8"))
    compiler = source_shas["swift_compiler"]
    for version in ("main", "6.0", "6.1", "6.2", "6.3", "6.4", "6.5"):
        entry = compiler[version]
        if not re.fullmatch(r"[0-9a-f]{40}", entry["commit"] or ""):
            fail(f"SHA de Swift {version} ausente o inválido")

    all_numbers = []
    batch_dir = ROOT / "data" / "batches"
    for index, name in enumerate(manifest["batches"], 1):
        payload = json.loads((batch_dir / name).read_text(encoding="utf-8"))
        if payload["batch"] != index or payload["count"] != len(payload["proposals"]):
            fail(f"lote inválido: {name}")
        all_numbers.extend(record["number"] for record in payload["proposals"])
    if len(all_numbers) != 569 or len(set(all_numbers)) != 569:
        fail("los lotes no cubren exactamente las 569 propuestas")

    print("OK: 569 propuestas canónicas; 0 números SE duplicados")
    print("OK: campos obligatorios, SHAs fuente y rutas exactas")
    print("OK: lotes, timelines, áreas, proceso y probes presentes")


if __name__ == "__main__":
    main()
