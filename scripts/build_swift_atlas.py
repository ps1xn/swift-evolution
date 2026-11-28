#!/usr/bin/env python3
from __future__ import annotations

import json
import re
import subprocess
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ATLAS = ROOT / "swift-atlas"
PROPOSALS = ROOT / "proposals"


def git(*args: str) -> str:
    return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).strip()


def markdown_links(text: str) -> list[str]:
    return re.findall(r"\[([^\]]+)\]\(([^)]+)\)", text)


def section_lines(text: str, heading: str) -> tuple[int, int] | None:
    lines = text.splitlines()
    pattern = re.compile(rf"^##+\s+{re.escape(heading)}\s*$", re.I)
    for index, line in enumerate(lines):
        if pattern.match(line):
            end = len(lines)
            for next_index in range(index + 1, len(lines)):
                if re.match(r"^##+\s+", lines[next_index]):
                    end = next_index
                    break
            return index + 1, end
    return None


def section_text(text: str, headings: tuple[str, ...]) -> str | None:
    lines = text.splitlines()
    for heading in headings:
        match = section_lines(text, heading)
        if match:
            start, end = match
            body = "\n".join(lines[start:end]).strip()
            body = re.sub(r"\n{3,}", "\n\n", body)
            return body
    return None


def parse_proposal(path: Path, commit: str) -> dict:
    text = path.read_text(encoding="utf-8")
    lines = text.splitlines()
    title = lines[0].removeprefix("# ").strip() if lines and lines[0].startswith("# ") else path.stem
    se_match = re.match(r"^(\d{4})-(.*)$", path.stem)
    se_number = int(se_match.group(1)) if se_match else None

    status_match = re.search(r"^\* Status:\s*(.+)$", text, re.M)
    status_raw = status_match.group(1).strip() if status_match else None
    status_line = status_match.start() if status_match else None
    status_line = text.count("\n", 0, status_line) + 1 if status_line is not None else None

    author_match = re.search(r"^\* Authors:\s*(.+)$", text, re.M)
    authors = markdown_links(author_match.group(1)) if author_match else []
    manager_match = re.search(r"^\* Review Manager:\s*(.+)$", text, re.M)
    review_managers = markdown_links(manager_match.group(1)) if manager_match else []

    implementation = re.search(r"^\* Implementation:\s*(.+)$", text, re.M)
    review = re.search(r"^\* Review:\s*(.+)$", text, re.M)
    line_by_section = {}
    for heading in ("Summary of changes", "Motivation", "Proposed solution", "Detailed design",
                    "Source compatibility", "ABI compatibility", "Alternatives considered"):
        found = section_lines(text, heading)
        if found:
            line_by_section[heading] = {"start": found[0], "end": found[1]}

    implemented_versions = sorted(set(re.findall(
        r"Implemented\s+(?:with Modifications\s+)?\(?Swift\s+([0-9]+(?:\.[0-9]+)*)",
        status_raw or "", re.I,
    )), key=lambda x: tuple(int(part) for part in x.split(".")))

    source_url = f"https://github.com/swiftlang/swift-evolution/blob/{commit}/proposals/{path.name}"
    source = {
        "url": source_url,
        "commit": commit,
        "line_anchors": {
            "title": 1,
            "status": status_line,
            "sections": line_by_section,
        },
    }

    return {
        "se": se_number,
        "title": title,
        "status": status_raw,
        "status_normalized": normalize_status(status_raw),
        "implemented_versions": implemented_versions,
        "authors": [{"name": name, "url": url} for name, url in authors],
        "review_managers": [{"name": name, "url": url} for name, url in review_managers],
        "implementation": implementation.group(1).strip() if implementation else None,
        "review": review.group(1).strip() if review else None,
        "summary": section_text(text, ("Summary of changes", "Introduction")),
        "motivation": section_text(text, ("Motivation",)),
        "proposed_solution": section_text(text, ("Proposed solution",)),
        "filename": path.name,
        "source": source,
    }


def normalize_status(status: str | None) -> str:
    if not status:
        return "metadata_missing"
    lower = status.lower()
    if "active review" in lower:
        return "active_review"
    if "implemented" in lower:
        return "implemented"
    if "accepted" in lower:
        return "accepted"
    if "rejected" in lower:
        return "rejected"
    if "withdrawn" in lower:
        return "withdrawn"
    if "returned" in lower or "revision" in lower:
        return "returned_for_revision"
    if "expired" in lower:
        return "expired"
    if "preview" in lower:
        return "previewing"
    return "other"


AREA_RULES = {
    "systems_frameworks": [
        "concurr", "distributed", "actor", "sendable", "isolation", "executor",
        "memory", "unsafe", "pointer", "span", "nonescapable", "noncopyable",
        "embedded", "c interoperability", "objective-c", "cinterop", "cdecl",
        "macros", "runtime", "binary", "abi", "atomic", "mutex",
    ],
    "standard_library": [
        "stdlib", "collection", "sequence", "array", "dictionary", "string",
        "character", "integer", "floating", "result", "codec", "codable",
        "range", "hashable", "equatable", "regex", "duration", "clock",
        "protocol", "type", "collection", "span",
    ],
    "compiler_language": [
        "compiler", "syntax", "generic", "type", "property", "subscript",
        "closure", "function", "enum", "struct", "protocol", "keyword",
        "parameter", "result builder", "macro", "concurrency", "opaque",
        "existential", "access", "availability", "attribute",
    ],
    "swiftpm_tooling": [
        "package", "swiftpm", "build", "plugin", "registry", "dependency",
        "target", "compilation", "command", "binary", "module", "manifest",
        "toolchain", "testing", "sandbox",
    ],
    "interop_platform": [
        "objective-c", "foundation", "c ", "c++", "interop", "import",
        "platform", "availability", "deployment", "application",
        "cross-compilation", "windows", "linux", "apple",
    ],
}


def classify(record: dict) -> list[str]:
    haystack = " ".join([
        record["title"].lower(),
        record["filename"].lower(),
        (record["summary"] or "").lower(),
        (record["motivation"] or "").lower(),
    ])
    matches = []
    for area, terms in AREA_RULES.items():
        if any(term in haystack for term in terms):
            matches.append(area)
    return matches or ["other"]


def timeline(records: list[dict]) -> dict:
    result: dict[str, list[int]] = defaultdict(list)
    for record in records:
        for version in record["implemented_versions"]:
            result[version].append(record["se"])
    return {version: sorted(se_numbers) for version, se_numbers in sorted(
        result.items(), key=lambda item: tuple(int(part) for part in item[0].split("."))
    )}


def area_dossiers(records: list[dict]) -> dict:
    dossiers = {}
    for area in AREA_RULES:
        proposals = [record for record in records if area in classify(record)]
        dossiers[area] = {
            "count": len(proposals),
            "proposal_numbers": [record["se"] for record in proposals],
        }
    return dossiers


def extract_flags(records: list[dict]) -> list[dict]:
    flags: dict[str, dict] = {}
    patterns = [
        re.compile(r"`(-(?:enable|disable|warn-as-error|Xfrontend)[A-Za-z0-9_.:-]*)`"),
        re.compile(r"\bFeature=[A-Za-z0-9_.:-]+\b"),
        re.compile(r"\bStrictMemorySafety\b"),
        re.compile(r"\bExperimental[A-Za-z0-9_.:-]*\b"),
    ]
    for record in records:
        text = "\n".join(
            value for value in (
                record["summary"], record["motivation"], record["proposed_solution"],
            ) if value
        )
        source_file = PROPOSALS / record["filename"]
        full_text = source_file.read_text(encoding="utf-8")
        found = set()
        for pattern in patterns:
            found.update(pattern.findall(full_text))
        for flag in sorted(found):
            item = flags.setdefault(flag, {
                "identifier": flag,
                "proposal_numbers": [],
                "source_urls": [],
            })
            if record["se"] not in item["proposal_numbers"]:
                item["proposal_numbers"].append(record["se"])
            item["source_urls"].append(record["source"]["url"])
    for item in flags.values():
        item["proposal_numbers"].sort()
        item["source_urls"] = sorted(set(item["source_urls"]))
    return sorted(flags.values(), key=lambda item: item["identifier"])


def write_json(path: Path, payload) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main() -> None:
    commit = git("rev-parse", "HEAD")
    files = sorted(PROPOSALS.glob("*.md"))
    records = [parse_proposal(path, commit) for path in files]
    if len(records) != 570:
        raise RuntimeError(f"expected 570 proposal files, found {len(records)}")

    ATLAS.mkdir(parents=True, exist_ok=True)
    (ATLAS / "data" / "batches").mkdir(parents=True, exist_ok=True)

    batch_names = []
    for start in range(0, len(records), 50):
        batch_records = records[start:start + 50]
        batch_number = start // 50 + 1
        name = f"batch-{batch_number:03d}.json"
        write_json(ATLAS / "data" / "batches" / name, {
            "batch": batch_number,
            "range": [batch_records[0]["se"], batch_records[-1]["se"]],
            "count": len(batch_records),
            "source_commit": commit,
            "proposals": batch_records,
        })
        batch_names.append(name)

    write_json(ATLAS / "data" / "proposals.json", records)
    write_json(ATLAS / "data" / "timeline-by-version.json", timeline(records))
    write_json(ATLAS / "data" / "area-dossiers.json", area_dossiers(records))
    write_json(ATLAS / "data" / "flags.json", extract_flags(records))
    write_json(ATLAS / "manifest.json", {
        "name": "Swift Evolution Atlas",
        "language": "es-MX",
        "source_commit": commit,
        "proposal_count": len(records),
        "batch_count": len(batch_names),
        "batches": batch_names,
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "probes": [
            {"name": "stdlib-validator", "path": "tools/validate_atlas.py", "claim": "validated", "run": False},
            {"name": "proposal-batch-integrity", "path": "tools/probe_batches.py", "claim": "not_run", "run": False},
        ],
    })


if __name__ == "__main__":
    main()
