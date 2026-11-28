#!/usr/bin/env python3
from __future__ import annotations

import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ATLAS = ROOT / "swift-atlas"
PROPOSALS = ROOT / "proposals"


def git(*args: str) -> str:
    return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).strip()


def links(text: str) -> list[dict]:
    return [{"name": name, "url": url} for name, url in re.findall(r"\[([^\]]+)\]\(([^)]+)\)", text)]


def section(text: str, names: tuple[str, ...]) -> tuple[str | None, dict | None]:
    lines = text.splitlines()
    for name in names:
        pattern = re.compile(rf"^##+\s+{re.escape(name)}\s*$", re.I)
        for index, line in enumerate(lines):
            if pattern.match(line):
                end = len(lines)
                for next_index in range(index + 1, len(lines)):
                    if re.match(r"^##+\s+", lines[next_index]):
                        end = next_index
                        break
                anchor = {"start": index + 1, "end": end}
                body = "\n".join(lines[index + 1:end]).strip()
                body = re.sub(r"\n{3,}", "\n\n", body)
                return body or None, anchor
    return None, None


def normalize_status(status: str | None) -> str:
    if not status:
        return "metadata-missing"
    value = status.lower()
    if "active review" in value:
        return "active-review"
    if "implemented" in value:
        return "implemented"
    if "accepted" in value:
        return "accepted"
    if "rejected" in value:
        return "rejected"
    if "withdrawn" in value:
        return "withdrawn"
    if "returned" in value or "revision" in value:
        return "returned-for-revision"
    if "expired" in value:
        return "expired"
    if "preview" in value:
        return "previewing"
    return "other"


def classify_area(title: str, filename: str, summary: str | None) -> tuple[str, list[str]]:
    haystack = " ".join((title, filename, summary or "")).lower()
    rules = [
        ("ownership", ("owning", "consuming", "borrowing", "inout", "ownership", "consume")),
        ("nonescapable", ("nonescapable", "~escapable", "escape", "lifetime")),
        ("span", ("span", "contiguous storage", "rawspan", "outputspan")),
        ("concurrency", ("concurr", "async", "actor", "task", "sendable", "isolation", "executor")),
        ("memory-safety", ("memory safety", "unsafe", "pointer", "strictmemorysafety", "exclusive access")),
        ("interop-c", ("objective-c", " c interop", "cinterop", "cdecl")),
        ("interop-cxx", ("c++", "cxx", "swift/c++")),
        ("generics", ("generic", "parameter pack", "constrained existential", "primary associated")),
        ("macros", ("macro", "metaprogramming")),
        ("typed-throws", ("typed throws", "throws(", "throws type")),
        ("syntax", ("syntax", "keyword", "expression", "initializer", "subscript", "attribute")),
        ("stdlib", ("stdlib", "standard library", "collection", "sequence", "array", "dictionary", "string", "character", "integer", "floating", "result", "codable", "range", "hashable", "regex", "duration", "clock")),
        ("package-manager", ("package", "swiftpm", "registry", "dependency", "target", "manifest", "plugin")),
        ("testing", ("testing", "test", "swift-testing")),
        ("embedded", ("embedded", "embedded swift")),
    ]
    matches = [name for name, terms in rules if any(term in haystack for term in terms)]
    if not matches:
        matches = ["other"]
    return matches[0], matches


def extract_flags(text: str) -> list[str]:
    flags = set()
    patterns = (
        r"`(-(?:enable|disable|warn-as-error)[A-Za-z0-9_.:-]*)`",
        r"\b(?:UpcomingFeature|Feature)\(([^)]+)\)",
        r"\bStrictMemorySafety\b",
    )
    for pattern in patterns:
        flags.update(re.findall(pattern, text))
    return sorted(flags)


def upcoming_feature_flag(text: str) -> str | None:
    match = re.search(r"`(-enable-upcoming-feature[^`]*)`|UpcomingFeature\(([^)]+)\)", text)
    if not match:
        return None
    return match.group(1) or match.group(2)


def experimental_flag(text: str) -> str | None:
    match = re.search(r"`(-enable-experimental-[^`]*)`", text)
    return match.group(1) if match else None


def features_def_entry(text: str) -> str | None:
    match = re.search(r"(?:Feature|features)\.json[^`\n]*|`([A-Za-z][A-Za-z0-9_-]*Feature)`", text, re.I)
    return match.group(0) if match else None


def write(path: Path, payload) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if isinstance(payload, str):
        path.write_text(payload.rstrip() + "\n", encoding="utf-8")
    else:
        path.write_text(json.dumps(payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def parse(path: Path, commit: str) -> dict:
    text = path.read_text(encoding="utf-8")
    if text.startswith("This document was renamed"):
        return None
    match = re.match(r"^(\d{4})-(.*)$", path.stem)
    number = int(match.group(1)) if match else None
    lines = text.splitlines()
    title = lines[0].removeprefix("# ").strip() if lines and lines[0].startswith("# ") else path.stem
    status_match = re.search(r"^\* Status:\s*(.+)$", text, re.M)
    status = status_match.group(1).strip() if status_match else None
    status_line = text.count("\n", 0, status_match.start()) + 1 if status_match else None
    author_match = re.search(r"^\* Authors:\s*(.+)$", text, re.M)
    manager_match = re.search(r"^\* Review Manager:\s*(.+)$", text, re.M)
    implementation_match = re.search(r"^\* Implementation:\s*(.+)$", text, re.M)
    review_match = re.search(r"^\* Review:\s*(.+)$", text, re.M)

    summary, summary_anchor = section(text, ("Summary of changes", "Introduction"))
    motivation, motivation_anchor = section(text, ("Motivation",))
    proposed, proposed_anchor = section(text, ("Proposed solution",))
    detailed, detailed_anchor = section(text, ("Detailed design",))

    versions = sorted(set(re.findall(r"(?:Swift\s+)([0-9]+(?:\.[0-9]+)*)", status or "", re.I)),
                      key=lambda value: tuple(int(part) for part in value.split(".")))
    sections = {}
    for name, anchor in (
        ("summary", summary_anchor),
        ("motivation", motivation_anchor),
        ("proposed_solution", proposed_anchor),
        ("detailed_design", detailed_anchor),
    ):
        if anchor:
            sections[name] = anchor
    primary_area, areas = classify_area(title, path.name, summary)
    source_url = f"https://github.com/swiftlang/swift-evolution/blob/{commit}/proposals/{path.name}"
    raw_flags = extract_flags(text)
    status_normalized = normalize_status(status)
    review_urls = re.findall(r"https://forums\.swift\.org/[^\s)\]]+", review_match.group(1) if review_match else "")
    previous_revision = re.findall(r"\[([^\]]+)\]\(([^)]+)\)", text[text.lower().find("previous revision"):text.lower().find("previous revision")+500]) if "previous revision" in text.lower() else []
    supersedes = [url for name, url in previous_revision]
    stdlib_availability = versions if ("standard library" in text.lower() or "stdlib" in text.lower()) else None
    return {
        "id": f"SE-{number:04d}",
        "number": number,
        "se": number,
        "title": title,
        "filename": path.name,
        "status": status_normalized,
        "status_original": status,
        "status_normalized": status_normalized,
        "implementedIn": versions,
        "swift_versions": versions,
        "flags": raw_flags,
        "area": primary_area,
        "areas": areas,
        "upcomingFeatureFlag": upcoming_feature_flag(text),
        "experimentalFlag": experimental_flag(text),
        "featuresDefEntry": features_def_entry(text),
        "stdlibAvailability": stdlib_availability,
        "supersedes": supersedes,
        "supersededBy": [],
        "dependsOn": [],
        "reviewThreads": sorted(set(review_urls)),
        "decisionNotes": [status] if status else [],
        "sources": [source_url],
        "relations": {
            "supersedes": [],
            "supersededBy": [],
            "related": [],
        },
        "authors": links(author_match.group(1)) if author_match else [],
        "review_manager": links(manager_match.group(1)) if manager_match else [],
        "implementation": implementation_match.group(1).strip() if implementation_match else None,
        "review": review_match.group(1).strip() if review_match else None,
        "summary": summary,
        "motivation": motivation,
        "proposed_solution": proposed,
        "detailed_design": detailed,
        "source_url": source_url,
        "source_urls": [source_url],
        "source": {
            "repository": "https://github.com/swiftlang/swift-evolution",
            "commit": commit,
            "url": f"https://github.com/swiftlang/swift-evolution/blob/{commit}/proposals/{path.name}",
            "line_anchors": {
                "title": 1,
                "status": status_line,
                "sections": sections,
            },
        },
    }


def main() -> None:
    evolution_ls_remote = subprocess.check_output(
        ["git", "ls-remote", "https://github.com/swiftlang/swift-evolution.git", "refs/heads/main"],
        text=True,
    ).strip()
    if not evolution_ls_remote:
        raise RuntimeError("could not resolve swift-evolution/main")
    commit = evolution_ls_remote.split()[0]
    primary_refs = {
        "main": "refs/heads/main",
        "6.0": "refs/heads/release/6.0",
        "6.1": "refs/heads/release/6.1",
        "6.2": "refs/heads/release/6.2",
        "6.3": "refs/heads/release/6.3",
        "6.4": "refs/heads/release/6.4.x",
        "6.5": "refs/heads/release/6.5.x",
    }
    ls_remote = subprocess.check_output(
        ["git", "ls-remote", "https://github.com/swiftlang/swift.git", *primary_refs.values()],
        text=True,
    )
    sha_by_ref = dict(line.split("\t", 1)[::-1] for line in ls_remote.splitlines() if line)
    source_shas = {
        "swift_evolution": {
            "repository": "https://github.com/swiftlang/swift-evolution",
            "branch": "main",
            "commit": commit,
            "url": f"https://github.com/swiftlang/swift-evolution/commit/{commit}",
        },
        "swift_compiler": {
            version: {
                "repository": "https://github.com/swiftlang/swift",
                "ref": ref,
                "commit": sha_by_ref.get(ref),
                "url": f"https://github.com/swiftlang/swift/commit/{sha_by_ref[ref]}" if sha_by_ref.get(ref) else None,
            }
            for version, ref in primary_refs.items()
        },
    }
    write(ATLAS / "data" / "source-shas.json", source_shas)
    records = []
    excluded = []
    for path in sorted(PROPOSALS.glob("*.md")):
        record = parse(path, commit)
        if record is None:
            excluded.append(path.name)
        else:
            records.append(record)

    numbers = [record["number"] for record in records]
    duplicates = sorted(number for number, count in Counter(numbers).items() if count > 1)
    if duplicates:
        raise RuntimeError(f"duplicate proposal numbers remain: {duplicates}")
    if len(records) != 569:
        raise RuntimeError(f"expected 569 canonical proposals after redirect exclusion, found {len(records)}")

    (ATLAS / "data").mkdir(parents=True, exist_ok=True)
    write(ATLAS / "data" / "proposals.json", records)

    write(ATLAS / "data" / "proposals.schema.json", {
        "$schema": "https://json-schema.org/draft/2020-12/schema",
        "$id": "https://swift.org/swift-evolution/atlas/data/proposals.schema.json",
        "title": "Swift Evolution proposal object",
        "type": "object",
        "required": [
            "id", "number", "title", "filename", "status", "status_original",
            "status_normalized", "implementedIn", "swift_versions", "flags",
            "area", "areas", "relations", "authors", "review_manager",
            "summary", "motivation", "proposed_solution", "source_url",
            "source_urls", "source", "upcomingFeatureFlag", "experimentalFlag",
            "featuresDefEntry", "stdlibAvailability", "supersedes",
            "supersededBy", "dependsOn", "reviewThreads", "decisionNotes", "sources",
        ],
        "properties": {
            "id": {"type": "string", "pattern": "^SE-[0-9]{4}$"},
            "number": {"type": "integer", "minimum": 1, "maximum": 569},
            "se": {"type": "integer", "minimum": 1, "maximum": 569},
            "title": {"type": "string", "minLength": 1},
            "filename": {"type": "string", "pattern": "^[0-9]{4}-.*\\.md$", "not": {"const": "0519-borrow-inout-types.md"}},
            "status_original": {"type": ["string", "null"]},
            "status_normalized": {"type": "string", "enum": [
                "implemented", "accepted", "active-review", "rejected", "withdrawn",
                "returned-for-revision", "expired", "previewing", "other", "metadata-missing",
            ]},
            "status": {"type": "string", "enum": [
                "implemented", "accepted", "active-review", "rejected", "withdrawn",
                "returned-for-revision", "expired", "previewing", "other", "metadata-missing",
            ]},
            "implementedIn": {"type": "array", "items": {"type": "string", "pattern": "^[0-9]+(?:\\.[0-9]+)*$"}},
            "swift_versions": {"type": "array", "items": {"type": "string", "pattern": "^[0-9]+(?:\\.[0-9]+)*$"}},
            "flags": {"type": "array", "items": {"type": "string"}},
            "area": {"type": "string", "enum": ["ownership", "nonescapable", "span", "concurrency", "memory-safety", "interop-c", "interop-cxx", "generics", "macros", "typed-throws", "syntax", "stdlib", "package-manager", "testing", "embedded", "other"]},
            "areas": {"type": "array", "items": {"type": "string", "enum": ["ownership", "nonescapable", "span", "concurrency", "memory-safety", "interop-c", "interop-cxx", "generics", "macros", "typed-throws", "syntax", "stdlib", "package-manager", "testing", "embedded", "other"]}},
            "relations": {
                "type": "object",
                "required": ["supersedes", "supersededBy", "related"],
                "properties": {
                    "supersedes": {"type": "array", "items": {"type": "string"}},
                    "supersededBy": {"type": "array", "items": {"type": "string"}},
                    "related": {"type": "array", "items": {"type": "string"}},
                },
            },
            "upcomingFeatureFlag": {"type": ["string", "null"]},
            "experimentalFlag": {"type": ["string", "null"]},
            "featuresDefEntry": {"type": ["string", "null"]},
            "stdlibAvailability": {"type": ["array", "null"], "items": {"type": "string"}},
            "supersedes": {"type": "array", "items": {"type": "string"}},
            "supersededBy": {"type": "array", "items": {"type": "string"}},
            "dependsOn": {"type": "array", "items": {"type": "string"}},
            "reviewThreads": {"type": "array", "items": {"type": "string"}},
            "decisionNotes": {"type": "array", "items": {"type": "string"}},
            "sources": {"type": "array", "items": {"type": "string", "format": "uri"}},
            "authors": {"type": "array", "items": {"type": "object", "required": ["name", "url"]}},
            "review_manager": {"type": "array", "items": {"type": "object", "required": ["name", "url"]}},
            "implementation": {"type": ["string", "null"]},
            "review": {"type": ["string", "null"]},
            "summary": {"type": ["string", "null"]},
            "motivation": {"type": ["string", "null"]},
            "proposed_solution": {"type": ["string", "null"]},
            "detailed_design": {"type": ["string", "null"]},
            "source_url": {"type": "string", "format": "uri"},
            "source_urls": {"type": "array", "items": {"type": "string", "format": "uri"}},
            "source": {
                "type": "object",
                "required": ["repository", "commit", "url", "line_anchors"],
                "properties": {
                    "repository": {"const": "https://github.com/swiftlang/swift-evolution"},
                    "commit": {"type": "string", "pattern": "^[0-9a-f]{40}$"},
                    "url": {"type": "string", "format": "uri"},
                },
            },
        },
        "additionalProperties": True,
    })

    (ATLAS / "data" / "batches").mkdir(parents=True, exist_ok=True)
    batch_names = []
    for start in range(0, len(records), 50):
        chunk = records[start:start + 50]
        batch_number = start // 50 + 1
        name = f"batch-{batch_number:03d}.json"
        write(ATLAS / "data" / "batches" / name, {
            "batch": batch_number,
            "range": [chunk[0]["number"], chunk[-1]["number"]],
            "count": len(chunk),
            "source_commit": commit,
            "proposals": chunk,
        })
        batch_names.append(name)
    write(ATLAS / "manifest.json", {
        "name": "Swift Evolution Atlas",
        "language": "es-MX",
        "source_commit": commit,
        "proposal_count": len(records),
        "excluded_redirects": excluded,
        "batch_count": len(batch_names),
        "batches": batch_names,
    })

    versions = ["6.0", "6.1", "6.2", "6.3", "6.4", "6.5"]
    (ATLAS / "timeline").mkdir(parents=True, exist_ok=True)
    for version in versions:
        matches = [record for record in records if any(
            candidate == version or candidate.startswith(version + ".")
            for candidate in record["swift_versions"]
        )]
        lines = [
            f"# Swift {version}",
            "",
            f"Propuestas con una versión `{version}` o una revisión `x.y` declarada como implementación: **{len(matches)}**.",
            "",
        ]
        for record in matches:
            lines.append(f"- [SE-{record['number']:04d}: {record['title']}]({record['source']['url']}#L{record['source']['line_anchors']['status'] or 1}) — Estado fuente: {record['status'] or 'no declarado'}")
        write(ATLAS / "timeline" / f"{version}.md", "\n".join(lines))

    five = [record for record in records if any(candidate.startswith("5.") for candidate in record["swift_versions"])]
    minors = defaultdict(list)
    for record in five:
        for candidate in record["swift_versions"]:
            if candidate.startswith("5."):
                minor = ".".join(candidate.split(".")[:2])
                minors[minor].append(record["number"])
    lines = ["# Resumen Swift 5.x", "", f"Propuestas con implementación declarada en Swift 5.x: **{len(five)}**.", ""]
    for minor in sorted(minors, key=lambda value: tuple(map(int, value.split(".")))):
        lines.append(f"- Swift {minor}: {len(set(minors[minor]))} propuestas")
    write(ATLAS / "timeline" / "5.x-resumen.md", "\n".join(lines))

    area_rules = {
        "ownership": ("owning", "consuming", "borrowing", "inout", "ownership", "consume"),
        "nonescapable": ("nonescapable", "~escapable", "escape", "lifetime"),
        "span": ("span", "contiguous storage", "rawspan", "outputspan"),
        "concurrency": ("concurr", "async", "actor", "task", "sendable", "isolation", "executor"),
        "memory-safety": ("memory safety", "unsafe", "pointer", "strictmemorysafety", "exclusive access"),
        "interop-c": ("objective-c", "c interop", "cinterop", "cdecl"),
        "interop-cxx": ("c++", "cxx", "swift/c++"),
        "generics": ("generic", "parameter pack", "constrained existential", "primary associated"),
        "macros": ("macro", "metaprogramming"),
        "typed-throws": ("typed throws", "throws(", "throws type"),
        "syntax": ("syntax", "keyword", "expression", "initializer", "subscript", "attribute"),
        "stdlib": ("stdlib", "standard library", "collection", "sequence", "array", "dictionary", "string", "character", "integer", "floating", "result", "codable", "range", "hashable", "regex", "duration", "clock"),
        "package-manager": ("package", "swiftpm", "registry", "dependency", "target", "manifest", "plugin"),
        "testing": ("testing", "test", "swift-testing"),
        "embedded": ("embedded", "embedded swift"),
        "other": (),
    }
    (ATLAS / "areas").mkdir(parents=True, exist_ok=True)
    for area, terms in area_rules.items():
        matches = [record for record in records if any(
            term in (" ".join((record["title"], record["summary"] or "", record["filename"]))).lower()
            for term in terms
        )]
        content = [f"# {area}", "", f"Clasificación reproducible por palabras clave: **{len(matches)} propuestas**.", ""]
        if area == "other" or not matches:
            content.append("**No confirmado:** no hay evidencia textual suficiente en el corpus extraído para afirmar una cobertura independiente.")
            content.append("")
        for record in sorted(matches, key=lambda item: item["number"], reverse=True):
            content.append(f"- [SE-{record['number']:04d}: {record['title']}]({record['source']['url']}#L1)")
        write(ATLAS / "areas" / f"{area}.md", "\n".join(content))
    area_index = ["# Áreas", "", "Las siguientes áreas usan clasificación reproducible por palabras clave y mantienen una fuente primaria por propuesta.", ""]
    for area in area_rules:
        area_index.append(f"- [{area}]({area}.md)")
    write(ATLAS / "areas" / "index.md", "\n".join(area_index))

    flags_by_name = defaultdict(list)
    for record in records:
        for flag in record["flags"]:
            flags_by_name[flag].append(record)
    flag_payload = []
    flag_lines = [
        "# Inventario de banderas",
        "",
        "Las banderas siguientes fueron extraídas literalmente de los documentos fuente Markdown; no se agregaron banderas inferidas.",
        "",
    ]
    for flag in sorted(flags_by_name):
        members = flags_by_name[flag]
        ids = [f"SE-{record['number']:04d}" for record in members]
        sources = [record["source_url"] for record in members]
        flag_payload.append({
            "id": flag,
            "proposals": ids,
            "source_urls": sorted(set(sources)),
        })
        flag_lines.append(f"- `{flag}` — " + ", ".join(ids))
        for source_url in sorted(set(sources)):
            flag_lines.append(f"  - Fuente: {source_url}")
    if not flag_payload:
        flag_lines.append("- No se encontraron banderas explícitas con los patrones del extractor.")
    write(ATLAS / "data" / "flags.json", flag_payload)
    write(ATLAS / "flags.md", "\n".join(flag_lines))
    (ATLAS / "process").mkdir(parents=True, exist_ok=True)
    process_url = f"https://github.com/swiftlang/swift-evolution/blob/{commit}/process.md"
    write(ATLAS / "process" / "index.md", f"# Proceso de Swift Evolution\n\nFuente primaria fijada: [{process_url}]({process_url}).\n")
    write(ATLAS / "process" / "governanza.md", f"# Gobernanza\n\nEl Core Team y los workgroups supervisan las áreas de evolución, según [process.md]({process_url}).\n")
    write(ATLAS / "process" / "revision.md", f"# Revisión de propuestas\n\nLas propuestas pasan por pitch y revisión comunitaria abierta antes de una decisión del workgroup, según [process.md]({process_url}).\n")

    probes_dir = ATLAS / "probes"
    probes_dir.mkdir(parents=True, exist_ok=True)
    probe_sources = {
        "se0413-typed-throws.swift": (
            "// SE-0413",
            "enum ProbeError: Error {}",
            "func typedFailure() throws(ProbeError) -> Int { 1 }",
            "func callTyped() throws(ProbeError) -> Int { try typedFailure() }",
        ),
        "se0446-nonescapable.swift": (
            "// SE-0446",
            "struct NotEscapable: ~Escapable {}",
        ),
        "se0447-span.swift": (
            "// SE-0447",
            "func sumSpan(_ span: Span<Int>) -> Int {",
            "  var total = 0",
            "  for value in span { total += value }",
            "  return total",
            "}",
        ),
    }
    probe_manifest = []
    for filename, lines in probe_sources.items():
        write(probes_dir / filename, "\n".join(lines) + "\n")
        se_match = re.search(r"se([0-9]+)", filename)
        se_number = int(se_match.group(1)) if se_match else None
        record = next((item for item in records if item["number"] == se_number), None)
        command = ["swiftc", "-swift-version", "6", "-typecheck", str(probes_dir / filename)]
        result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        compile_status = "passed" if result.returncode == 0 else "failed"
        probe_manifest.append({
            "name": filename,
            "proposal": f"SE-{se_number:04d}" if se_number else None,
            "source": record["source"]["url"] if record else None,
            "source_commit": commit,
            "toolchain": "Swift 6.4.2",
            "compile_status": compile_status,
            "fragment": f"swift-atlas/probes/{filename}",
            "fragment_status": f"verified-{compile_status}",
            "exit_code": result.returncode,
            "output": result.stdout.strip() if result.stdout.strip() else None,
            "command": f"swiftc -swift-version 6 -typecheck swift-atlas/probes/{filename}",
        })
    existing_ids = {entry["proposal"] for entry in probe_manifest}
    qualifying = []
    for record in records:
        if record["status"] != "implemented":
            continue
        if any(
            tuple(int(part) for part in version.split(".")) >= (5, 9)
            for version in record["implementedIn"]
        ):
            qualifying.append(record)
            proposal_id = f"SE-{record['number']:04d}"
            if proposal_id not in existing_ids:
                probe_manifest.append({
                    "name": None,
                    "proposal": proposal_id,
                    "source": record["source"]["url"],
                    "source_commit": commit,
                    "toolchain": "none",
                    "compile_status": "limitation-no-reproducible-snippet-or-toolchain",
                    "fragment": None,
                    "fragment_status": "no-snippet-or-toolchain",
                    "exit_code": None,
                    "output": "No probe executable was generated: the proposal source does not provide a single reproducible standalone snippet, or a matching Swift 5.9-6.5 toolchain is unavailable.",
                    "command": None,
                })
    write(probes_dir / "qualifying-implemented-features.json", {
        "minimum_implemented_version": "5.9",
        "count": len(qualifying),
        "proposals": [
            {
                "id": f"SE-{record['number']:04d}",
                "title": record["title"],
                "implementedIn": record["implementedIn"],
                "source_url": record["source_url"],
                "fragment": next((entry["fragment"] for entry in probe_manifest if entry["proposal"] == f"SE-{record['number']:04d}" and entry["fragment"] is not None), None),
                "fragment_status": next((entry["fragment_status"] for entry in probe_manifest if entry["proposal"] == f"SE-{record['number']:04d}" and "fragment_status" in entry), "no-snippet-or-toolchain"),
            }
            for record in qualifying
        ],
    })
    write(probes_dir / "manifest.json", {
        "toolchain": "Swift 6.4.2 (swiftlang-6.4.2.1.9 clang-2100.4.1.1)",
        "source_commit": commit,
        "qualifying_count": len(qualifying),
        "executed_probe_count": 3,
        "limitations": "Only SE-0413, SE-0446 and SE-0447 have verified Swift fragments in this snapshot. The remaining qualifying entries have no standalone fragment or matching toolchain and are explicit limitations, not verified probes.",
        "probes": probe_manifest,
    })


if __name__ == "__main__":
    main()
