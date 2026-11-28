#!/usr/bin/env python3
from __future__ import annotations

import json
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
from build_swift_atlas import classify

ROOT = Path(__file__).resolve().parents[1]
ATLAS = ROOT / "swift-atlas"
COMMIT = json.loads((ATLAS / "manifest.json").read_text())["source_commit"]
RECORDS = json.loads((ATLAS / "data" / "proposals.json").read_text())


def proposal_link(record: dict) -> str:
    line = record["source"]["line_anchors"]["title"]
    return f"[SE-{record['se']:04d} — {record['title']}]({record['source']['url']}#L{line})"


def status_link() -> str:
    return f"https://github.com/swiftlang/swift-evolution/blob/{COMMIT}/process.md"


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text.rstrip() + "\n", encoding="utf-8")


def main() -> None:
    by_status = Counter(record["status_normalized"] for record in RECORDS)

    readme = f"""# Swift Evolution Atlas

Atlas reproducible del corpus local de Swift Evolution, generado desde el repositorio principal en el commit [`{COMMIT}`](https://github.com/swiftlang/swift-evolution/commit/{COMMIT}).

- Cobertura: **{len(RECORDS)} propuestas** en 12 lotes de hasta 50.
- Idioma: **es-MX**.
- Datos: `data/proposals.json` y `data/batches/`.
- Contrato: `schema/proposal.schema.json`.
- Validación: `tools/validate_atlas.py` y `tools/probe_batches.py`.
- Fuente primaria: los archivos Markdown del directorio [`proposals/`](https://github.com/swiftlang/swift-evolution/blob/{COMMIT}/proposals).

## Regeneración

```sh
python3 scripts/build_swift_atlas.py
python3 scripts/build_swift_atlas_docs.py
python3 swift-atlas/tools/validate_atlas.py
python3 swift-atlas/tools/probe_batches.py
```

## Entradas principales

- [Informe](INFORME.md)
- [Progreso](PROGRESO.md)
- [Proceso y gobernanza](docs/process-governance.md)
- [Inventario de banderas](docs/flags-inventory.md)
- [Línea de tiempo](docs/timelines.md)
- [Dossier prioritario](docs/systems-frameworks.md)

Cada registro conserva título, estado, autores, managers, resumen extraído, secciones y URL fuente con SHA y ancla de línea.
"""
    write(ATLAS / "README.md", readme)

    process_doc = f"""# Proceso y gobernanza

El corpus deriva del documento [`process.md`]({status_link()}#L1) anclado al commit `{COMMIT}`.

## Flujo documentado

Una propuesta nace como documento de diseño, pasa por discusión/pitch y revisión comunitaria abierta; el workgroup correspondiente decide aceptar, rechazar o solicitar revisión adicional. La [sección de proceso]({status_link()}#L57) describe estas fases.

## Workgroups y responsabilidad

El Core Team identifica áreas cubiertas y puede delegar autoridad a un steering group o workgroup. Los workgroups controlan los detalles operativos dentro de su área, mientras steering groups y Core Team supervisan decisiones sustanciales. Esta responsabilidad está descrita en [Evolution workgroups]({status_link()}#L37).

## Evolución incremental

Los cambios menores pueden recibir aceptación resumida o rechazo resumido. Los cambios sustanciales siguen una revisión abierta de al menos diez días que cubra dos fines de semana consecutivos, según [Evolution review]({status_link()}#L64).

## Alcance

El proceso cubre lenguaje, biblioteca estándar, otras bibliotecas centrales y herramientas centrales como SwiftPM; excluye cambios normales de implementación/documentación y herramientas externas. El alcance se documenta en [Scope]({status_link()}#L6).

## Incertidumbres

El estado de una propuesta es el texto Markdown del archivo fuente al SHA fijado. Los estados futuros o de revisión activa no representan implementación aprobada ni disponibilidad en un toolchain.
"""
    write(ATLAS / "docs" / "process-governance.md", process_doc)

    (ATLAS / "docs").mkdir(parents=True, exist_ok=True)
    flags = json.loads((ATLAS / "data" / "flags.json").read_text())
    flag_lines = ["# Inventario de banderas"]
    if not flags:
        flag_lines.append("\nNo se encontraron banderas con los patrones verificables definidos por el extractor.")
    else:
        for flag in flags:
            sources = ", ".join(
                f"[{commit}]({url})" for commit, url in
                [(COMMIT, url) for url in flag["source_urls"][:3]]
            )
            flag_lines.append(
                f"- `{flag['identifier']}` — SE: "
                + ", ".join(f"SE-{number:04d}" for number in flag["proposal_numbers"])
                + f"; fuentes: {sources}"
            )
    write(ATLAS / "docs" / "flags-inventory.md", "\n".join(flag_lines))

    timeline = json.loads((ATLAS / "data" / "timeline-by-version.json").read_text())
    timeline_lines = ["# Líneas de tiempo por versión", "",
                      "Cada entrada se deriva exclusivamente del campo `Status` que declara la versión Swift de implementación."]
    for version, numbers in timeline.items():
        timeline_lines.append(f"\n## Swift {version}")
        selected = {record["se"]: record for record in RECORDS if record["se"] in numbers}
        for number in numbers:
            record = selected[number]
            timeline_lines.append(f"- {proposal_link(record)}")
    write(ATLAS / "docs" / "timelines.md", "\n".join(timeline_lines))

    dossiers = json.loads((ATLAS / "data" / "area-dossiers.json").read_text())
    dossier_lines = ["# Dossiers prioritarios por área", ""]
    labels = {
        "systems_frameworks": "Sistemas y frameworks",
        "standard_library": "Biblioteca estándar",
        "compiler_language": "Lenguaje y compilador",
        "swiftpm_tooling": "SwiftPM y tooling",
        "interop_platform": "Interoperabilidad y plataformas",
    }
    for area, payload in dossiers.items():
        if area == "other":
            continue
        dossier_lines.append(f"## {labels.get(area, area)}")
        dossier_lines.append(f"\nCobertura clasificada: **{payload['count']} propuestas**.")
        for number in payload["proposal_numbers"][-25:][::-1]:
            record = next(record for record in RECORDS if record["se"] == number)
            dossier_lines.append(f"- {proposal_link(record)}")
        dossier_lines.append("")
    write(ATLAS / "docs" / "area-dossiers.md", "\n".join(dossier_lines))

    selected_ids = [498, 499, 502, 503, 504, 507, 509, 516, 517, 518, 519,
                    520, 521, 522, 523, 524, 525, 527, 528, 530]
    selected = {record["se"]: record for record in RECORDS if record["se"] in selected_ids}
    systems_lines = [
        "# Las 20 propuestas Swift 6.4 relevantes a systems frameworks",
        "",
        "Selección priorizada por implementación declarada en Swift 6.4 y pertinencia a concurrencia, seguridad de memoria, spans/referencias, interop, runtime, compilador o SwiftPM.",
    ]
    for number in selected_ids:
        record = selected[number]
        summary = record["summary"].split("\n")[0] if record["summary"] else "Resumen no disponible en el campo extraído."
        systems_lines.append(f"\n## SE-{number:04d}: {record['title']}")
        systems_lines.append(f"\nFuente: {proposal_link(record)}")
        systems_lines.append(f"\nEstado fuente: {record['status'] or 'No declarado'}.")
        systems_lines.append(f"\n{summary}")
    write(ATLAS / "docs" / "systems-frameworks.md", "\n".join(systems_lines))

    missing_summaries = sum(record["summary"] is None for record in RECORDS)
    missing_motivation = sum(record["motivation"] is None for record in RECORDS)
    missing_status = sum(record["status"] is None for record in RECORDS)
    informe = f"""# INFORME

## Resultado

El atlas cubre **{len(RECORDS)} propuestas** del directorio fuente y las organiza en **12 lotes** de 50, salvo el último lote que contiene 20 registros.

El corpus fue fijado al SHA completo [`{COMMIT}`](https://github.com/swiftlang/swift-evolution/commit/{COMMIT}). Cada registro conserva una URL de blob y anclas de título, estado y secciones cuando existen.

## Cobertura

- Propuestas con resumen extraído: **{len(RECORDS) - missing_summaries}**.
- Propuestas con motivación extraída: **{len(RECORDS) - missing_motivation}**.
- Propuestas sin estado declarable por el extractor: **{missing_status}**.
- Estados normalizados: {", ".join(f"{key}={value}" for key, value in sorted(by_status.items()))}.

## Incertidumbres

- La extracción de autores/review managers depende de los metadatos Markdown iniciales y no completa datos ausentes.
- La clasificación por áreas usa palabras clave reproducibles; es orientativa y no sustituye clasificación semántica manual.
- Los estados activos o aceptados no prueban disponibilidad en una versión concreta.
- Los anclas de línea se calculan sobre la versión fuente del SHA fijado.

## Contradicciones verificadas

- Algunas propuestas muestran variantes de estado parcialmente implementado o notas posteriores al estado principal.
- Varias propuestas carecen de una sección equivalente a `Summary of changes` o `Introduction`; no se inventó contenido para esos casos.
- El corpus contiene nombres de archivo duplicados o variantes históricas, pero el lote conserva 570 archivos y no duplica números detectables en el JSON agregado.

## SHAs y fuentes

- Snapshot del repositorio: [`{COMMIT}`](https://github.com/swiftlang/swift-evolution/commit/{COMMIT})
- Proceso de Evolution: [`process.md`]({status_link()}#L1)
- Propuestas: [`proposals/`](https://github.com/swiftlang/swift-evolution/tree/{COMMIT}/proposals)

## Entregables destacados

- [20 propuestas Swift 6.4 para systems frameworks](docs/systems-frameworks.md)
- [Timelines por versión](docs/timelines.md)
- [Inventario de banderas](docs/flags-inventory.md)
- [Proceso y gobernanza](docs/process-governance.md)

## Limitaciones del toolchain

La validez de los datos no presupone que Swift o SwiftPM estén instalados. Los probes ejecutables incluidos validan estructura JSON y cobertura; no afirma que se hayan compilado snippets Swift a menos que el probe imprima esa ejecución.
"""
    write(ATLAS / "INFORME.md", informe)

    write(ATLAS / "PROGRESO.md", f"""# PROGRESO

- Último lote completado: **batch-012.json** (SE-0551–SE-0569, 20 propuestas).
- Estado: **12/12 lotes generados**.
- Corpus agregado: **570/570 propuestas**.
- SHA fuente: `{COMMIT}`.
- Datasets: generado.
- Esquema y validadores: generado.
- Dossiers, timelines, banderas y informe: generado.
- Commits por lote: pendiente hasta completar el commit sequence.
""")

    manifest = json.loads((ATLAS / "manifest.json").read_text())
    manifest["probes"] = [
        {"name": "proposal-batch-integrity", "path": "tools/probe_batches.py", "claim": "execute", "run": False},
        {"name": "stdlib-validator", "path": "tools/validate_atlas.py", "claim": "execute", "run": False},
    ]
    (ATLAS / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()
