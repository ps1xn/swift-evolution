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
    schema = json.loads((ROOT / "data" / "proposals.schema.json").read_text(encoding="utf-8"))
    manifest = json.loads((ROOT / "manifest.json").read_text(encoding="utf-8"))
    required = {
        "id", "number", "title", "filename", "status", "status_original",
        "status_normalized", "implementedIn", "swift_versions", "flags",
        "area", "areas", "relations", "authors", "review_manager",
        "summary", "motivation", "proposed_solution", "source_url",
        "source_urls", "source", "upcomingFeatureFlag", "experimentalFlag",
        "featuresDefEntry", "stdlibAvailability", "supersedes",
        "supersededBy", "dependsOn", "reviewThreads", "decisionNotes", "sources",
    }
    if len(records) != 569:
        fail(f"se esperaban 569 propuestas canónicas, se encontraron {len(records)}")
    if manifest["proposal_count"] != 569:
        fail("manifest proposal_count no coincide")
    if "0519-borrow-inout-types.md" not in manifest["excluded_redirects"]:
        fail("el redireccionamiento SE-0519 no está documentado")
    allowed_statuses = {
        "implemented", "accepted", "accepted-with-modifications", "rejected",
        "returned", "deferred", "active-review", "withdrawn",
    }
    allowed_areas = {
        "ownership", "nonescapable", "span", "concurrency", "memory-safety",
        "interop-c", "interop-cxx", "generics", "macros", "typed-throws",
        "syntax", "stdlib", "package-manager", "testing", "embedded", "other",
    }
    if set(schema["properties"]["status"]["enum"]) != allowed_statuses:
        fail("schema status enum no coincide con los valores exactos permitidos")
    if set(schema["required"]) != required:
        fail("schema required no coincide con los campos obligatorios")
    if set(schema["properties"]["area"]["enum"]) != allowed_areas:
        fail("schema area enum no coincide con las 16 áreas solicitadas")
    if schema["properties"]["implementedIn"]["type"] != ["string", "null"]:
        fail("implementedIn debe ser string|null")
    if schema["properties"]["implementedIn"]["pattern"] != r"^Swift [0-9]+\.[0-9]+(?:\.[0-9]+)?$":
        fail("implementedIn pattern no coincide")
    if schema["properties"]["stdlibAvailability"]["type"] != ["string", "null"]:
        fail("stdlibAvailability debe ser string|null")
    if schema["properties"]["stdlibAvailability"]["pattern"] != r"^SwiftStdlib [0-9]+\.[0-9]+$":
        fail("stdlibAvailability pattern no coincide")
    if schema["properties"]["upcomingFeatureFlag"]["type"] != ["string", "null"]:
        fail("upcomingFeatureFlag debe permitir null")
    if schema["properties"]["experimentalFlag"]["type"] != ["string", "null"]:
        fail("experimentalFlag debe permitir null")
    feature_kinds = {
        "BASELINE_LANGUAGE_FEATURE",
        "EXPERIMENTAL_FEATURE_EXCLUDED_FROM_MODULE_INTERFACE",
        "EXPERIMENTAL_FEATURE",
        "LANGUAGE_FEATURE",
        "MIGRATABLE_OPTIONAL_LANGUAGE_FEATURE",
        "MIGRATABLE_UPCOMING_FEATURE",
        "OPTIONAL_LANGUAGE_FEATURE",
        "SUPPRESSIBLE_EXPERIMENTAL_FEATURE",
        "SUPPRESSIBLE_LANGUAGE_FEATURE",
        "UPCOMING_FEATURE",
    }
    if set(schema["properties"]["featuresDefEntry"]["properties"]["kind"]["enum"]) != feature_kinds:
        fail("featuresDefEntry kind enum no coincide")

    numbers = [record["number"] for record in records]
    duplicates = [number for number, count in Counter(numbers).items() if count > 1]
    ids = [record["id"] for record in records]
    duplicate_ids = [id for id, count in Counter(ids).items() if count > 1]
    if duplicate_ids:
        fail(f"IDs duplicados: {duplicate_ids}")
    if duplicates:
        fail(f"números duplicados: {duplicates}")
    for record in records:
        missing = required - record.keys()
        if missing:
            fail(f"SE-{record['number']:04d}: faltan {sorted(missing)}")
        if record["id"] != f"SE-{record['number']:04d}":
            fail(f"SE-{record['number']:04d}: id no coincide")
        if record["status"] not in allowed_statuses:
            fail(f"SE-{record['number']:04d}: status no permitido: {record['status']}")
        if record["status_normalized"] != record["status"]:
            fail(f"SE-{record['number']:04d}: status y status_normalized difieren")
        implemented_in = record["implementedIn"]
        if implemented_in is not None and not re.fullmatch(r"Swift \d+\.\d+(?:\.\d+)?", implemented_in):
            fail(f"SE-{record['number']:04d}: implementedIn no es string Swift x.y")
        expected_implemented = f"Swift {record['swift_versions'][-1]}" if record["status"] == "implemented" and record["swift_versions"] else None
        if implemented_in != expected_implemented:
            fail(f"SE-{record['number']:04d}: implementedIn no refleja la versión de estado fuente")
        stdlib_availability = record["stdlibAvailability"]
        if stdlib_availability is not None and not re.fullmatch(r"SwiftStdlib \d+\.\d+", stdlib_availability):
            fail(f"SE-{record['number']:04d}: stdlibAvailability inválido")
        entry = record["featuresDefEntry"]
        if entry is not None and (entry.get("kind") not in feature_kinds or not isinstance(entry.get("name"), str)):
            fail(f"SE-{record['number']:04d}: featuresDefEntry inválido")
        for field in ("upcomingFeatureFlag", "experimentalFlag"):
            if record[field] is not None and not isinstance(record[field], str):
                fail(f"SE-{record['number']:04d}: {field} debe ser string|null")
        if record["status_original"] is not None and not isinstance(record["status_original"], str):
            fail(f"SE-{record['number']:04d}: status_original inválido")
        if record["area"] not in allowed_areas:
            fail(f"SE-{record['number']:04d}: area no permitido: {record['area']}")
        if not isinstance(record["areas"], list) or not set(record["areas"]).issubset(allowed_areas):
            fail(f"SE-{record['number']:04d}: areas contiene valores no permitidos")
        for field in ("supersedes", "supersededBy", "dependsOn", "reviewThreads", "decisionNotes", "sources"):
            if not isinstance(record[field], list):
                fail(f"SE-{record['number']:04d}: {field} debe ser array")
        if record["source_url"] not in record["source_urls"]:
            fail(f"SE-{record['number']:04d}: source_url no aparece en source_urls")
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
        "ownership", "nonescapable", "span", "concurrency", "memory-safety",
        "interop-c", "interop-cxx", "generics", "macros", "typed-throws",
        "syntax", "stdlib", "package-manager", "testing", "embedded", "other",
    )]
    exact_files += [ROOT / "probes" / "qualifying-implemented-features.json"]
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

    probe_manifest = json.loads((ROOT / "probes" / "manifest.json").read_text(encoding="utf-8"))
    qualifying = json.loads((ROOT / "probes" / "qualifying-implemented-features.json").read_text(encoding="utf-8"))
    probe_ids = [probe["proposal"] for probe in probe_manifest["probes"]]
    if len(set(probe_ids)) != len(probe_ids):
        fail("el manifest de probes contiene propuestas duplicadas")
    qualifying_ids = {proposal["id"] for proposal in qualifying["proposals"]}
    if not qualifying_ids.issubset(set(probe_ids)):
        fail("falta una entrada de probe para alguna propuesta elegible")
    if len(qualifying["proposals"]) != qualifying["count"]:
        fail("qualifying-implemented-features count no coincide")
    if len(probe_ids) != 154:
        fail(f"se esperan 154 entradas de probe elegibles, se encontraron {len(probe_ids)}")
    record_by_id = {record["id"]: record for record in records}
    for probe in probe_manifest["probes"]:
        for field in ("fragment", "fragment_status", "fragment_kind", "verified", "compile_attempted", "verification_note"):
            if field not in probe:
                fail(f"{probe['proposal']}: falta {field}")
        if probe["fragment"] is None:
            fail(f"{probe['proposal']}: cada feature requiere archivo .swift")
        fragment = ROOT / "probes" / probe["fragment"].removeprefix("swift-atlas/")
        if not fragment.is_file() or fragment.suffix != ".swift":
            fail(f"{probe['proposal']}: archivo Swift declarado no existe")
        expected_prefix = f"SE-{record_by_id[probe['proposal']]['number']:04d}-"
        if not fragment.name.startswith(expected_prefix) or fragment.parent.name != probe["area"]:
            fail(f"{probe['proposal']}: ruta no usa SE-XXXX-slug.swift agrupado por área")
        if probe["area"] != record_by_id[probe["proposal"]]["area"]:
            fail(f"{probe['proposal']}: área del probe no coincide con la propuesta")
        if probe.get("status") not in ("pass", "pass-flag", "diverge", "missing", "not-probeable", "blocked"):
            fail(f"{probe['proposal']}: status inválido")
        if probe["verified"] != (probe["status"] != "not-probeable"):
            fail(f"{probe['proposal']}: verified debe indicar que se ejecutó el compilador")
    if probe_manifest["fragment_count"] != len(probe_manifest["probes"]):
        fail("fragment_count no coincide con manifest")
    if probe_manifest["verified_fragment_count"] != sum(probe["verified"] for probe in probe_manifest["probes"]):
        fail("verified_fragment_count no coincide con pruebas marcadas")
    if any(probe["verified"] for probe in probe_manifest["probes"] if probe["status"] == "not-probeable"):
        fail("fragmento no ejecutado marcado como verificado")

    print("OK: 569 propuestas canónicas; 0 números SE duplicados")
    print("OK: campos obligatorios, SHAs fuente y rutas exactas")
    print("OK: lotes, timelines, áreas, proceso y probes presentes")
    print(f"OK: {qualifying['count']} propuestas elegibles tienen entradas de probe; el manifest contiene {len(probe_ids)} entradas totales")


if __name__ == "__main__":
    main()
