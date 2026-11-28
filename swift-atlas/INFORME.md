# INFORME

## Resultado

El atlas cubre **570 propuestas** del directorio fuente y las organiza en **12 lotes** de 50, salvo el último lote que contiene 20 registros.

El corpus fue fijado al SHA completo [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060). Cada registro conserva una URL de blob y anclas de título, estado y secciones cuando existen.

## Cobertura

- Propuestas con resumen extraído: **553**.
- Propuestas con motivación extraída: **534**.
- Propuestas sin estado declarable por el extractor: **1**.
- Estados normalizados: accepted=24, active_review=9, expired=2, implemented=466, metadata_missing=1, previewing=1, rejected=37, returned_for_revision=23, withdrawn=7.

## Incertidumbres

- La extracción de autores/review managers depende de los metadatos Markdown iniciales y no completa datos ausentes.
- La clasificación por áreas usa palabras clave reproducibles; es orientativa y no sustituye clasificación semántica manual.
- Los estados activos o aceptados no prueban disponibilidad en una versión concreta.
- Los anclas de línea se calculan sobre la versión fuente del SHA fijado.

## Contradicciones verificadas

- Algunas propuestas muestran variantes de estado parcialmente implementado o notas posteriores al estado principal.
- Varias propuestas carecen de una sección equivalente a `Summary of changes` o `Introduction`; no se inventó contenido para esos casos.
- El corpus contiene una excepción de identificación: los archivos `0519-borrow-inout-types.md` y `0519-ref-mutableref-types.md` producen el mismo prefijo SE-0519. Ambos son registros distintos y conservan sus nombres de archivo originales; no se descartó uno del corpus.

## SHAs y fuentes

- Snapshot del repositorio: [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060)
- Proceso de Evolution: [`process.md`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/process.md#L1)
- Propuestas: [`proposals/`](https://github.com/swiftlang/swift-evolution/tree/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals)

## Entregables destacados

- [20 propuestas Swift 6.4 para systems frameworks](docs/systems-frameworks.md)
- [Timelines por versión](docs/timelines.md)
- [Inventario de banderas](docs/flags-inventory.md)
- [Proceso y gobernanza](docs/process-governance.md)

## Limitaciones del toolchain

La validez de los datos no presupone que Swift o SwiftPM estén instalados. Los probes ejecutables incluidos validan estructura JSON y cobertura; no afirma que se hayan compilado snippets Swift a menos que el probe imprima esa ejecución.
