# Swift Evolution Atlas

Atlas reproducible del corpus local de Swift Evolution, generado desde el repositorio principal en el commit [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060).

- Cobertura: **569 propuestas canónicas** en 12 lotes de hasta 50.
- Idioma: **es-MX**.
- Datos: `data/proposals.json` y `data/batches/`.
- Contrato: `schema/proposal.schema.json`.
- Validación: `tools/validate_atlas.py` y `tools/probe_batches.py`.
- Fuente primaria: los archivos Markdown del directorio [`proposals/`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals).

## Regeneración

```sh
python3 scripts/build_swift_atlas.py
python3 scripts/build_swift_atlas_docs.py
python3 swift-atlas/tools/validate_atlas.py
python3 swift-atlas/tools/probe_batches.py
```

## Rutas exactas principales

- `data/proposals.json`
- `data/proposals.schema.json`
- `timeline/6.0.md` a `timeline/6.5.md`
- `timeline/5.x-resumen.md`
- `areas/*.md`
- `flags.md`
- `process/*.md`
- `probes/manifest.json`

## Entradas complementarias

- [Informe](INFORME.md)
- [Progreso](PROGRESO.md)
- [Proceso y gobernanza](docs/process-governance.md)
- [Inventario de banderas](docs/flags-inventory.md)
- [Línea de tiempo](docs/timelines.md)
- [Dossier prioritario](docs/systems-frameworks.md)

Cada registro conserva título, estado, autores, managers, resumen extraído, secciones y URL fuente con SHA y ancla de línea.
