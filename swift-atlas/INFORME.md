# INFORME

## Resultado

El atlas cubre **569 propuestas canónicas** y las organiza en **12 lotes** de 50 registros, salvo el último lote que contiene 19 registros.

El corpus fuente quedó fijado al SHA principal [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060). Cada registro conserva `id`, URL de blob, SHA, anclas de línea, `status_original` y `status` normalizado.

## Cobertura

- Propuestas con resumen extraído: **552**.
- Propuestas con motivación extraída: **520**.
- Propuestas sin estado declarable por el extractor: **0**.
- Estados normalizados según el enum contractual: accepted=20, accepted-with-modifications=4, active-review=9, deferred=3, implemented=466, rejected=37, returned=23, withdrawn=7. `status_original` conserva el literal de la fuente para estados expirados o de preview clasificados como `deferred`.
- Campos nuevos validados: `id`, `implementedIn`, `flags`, `area`, `areas`, `relations`, `source_url` y `source_urls`.
- Propuestas implementadas desde Swift 5.9: **154**. El manifest contiene una entrada por cada una.
- Entradas de probe elegibles: **154**, cada una con `probes/<area>/SE-XXXX-slug.swift`. Contienen 139 bloques Swift extraídos de fuentes, 12 archivos con citas API en comentario por no haber bloque Swift independiente, y 3 probes representativos escritos para ejecución. Solo esos 3 se compilaron con Swift 6.4.2: 2 pasan y SE-0446 falla. Los otros 151 fragmentos son `verified: false`; no se afirma que compilen.
- Campos solicitados incorporados: `upcomingFeatureFlag`, `experimentalFlag`, `featuresDefEntry`, `stdlibAvailability`, `supersedes`, `supersededBy`, `dependsOn`, `reviewThreads`, `decisionNotes` y `sources`.
- Enum exacto de área incorporado: ownership, nonescapable, span, concurrency, memory-safety, interop-c, interop-cxx, generics, macros, typed-throws, syntax, stdlib, package-manager, testing, embedded y other.

## Incertidumbres

- La extracción de autores/review managers depende de los metadatos Markdown iniciales y no completa datos ausentes.
- La clasificación por áreas usa palabras clave reproducibles; es orientativa y no sustituye clasificación semántica manual.
- Los estados activos o aceptados no prueban disponibilidad en una versión concreta.
- Los anclas de línea se calculan sobre la versión fuente del SHA fijado.

## Contradicciones verificadas

- Algunas propuestas muestran variantes de estado parcialmente implementado o notas posteriores al estado principal.
- Varias propuestas carecen de una sección equivalente a `Summary of changes` o `Introduction`; no se inventó contenido para esos casos.
- `0519-borrow-inout-types.md` es una página de redirección que remite a `0519-ref-mutableref-types.md`, no una propuesta independiente. Se excluyó del conjunto canónico. No se creó ningún objeto SE-0519 duplicado ni se inventó un número alternativo.
- El probe SE-0446 falla con Swift 6.4.2 al construir un struct vacío `~Escapable`; el resultado se registra como intento fallido, no como compatibilidad.
- Los probes SE-0413 y SE-0447 pasan en Swift 6.4.2.
- La lista completa y el estado de cada propuesta elegible están en [`probes/qualifying-implemented-features.json`](probes/qualifying-implemented-features.json) y [`probes/manifest.json`](probes/manifest.json).

## SHAs y fuentes

- Snapshot de Swift Evolution: [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060)
- SHAs de ramas 6.0–6.5/main: [`data/source-shas.json`](data/source-shas.json)
- Proceso de Evolution: [`process.md`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/process.md#L1)
- Propuestas: [`proposals/`](https://github.com/swiftlang/swift-evolution/tree/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals)

## Entregables destacados

- [20 propuestas Swift 6.4 para systems frameworks](docs/systems-frameworks.md)
- [Timelines por versión](docs/timelines.md)
- [Inventario de banderas](docs/flags-inventory.md)
- [Proceso y gobernanza](docs/process-governance.md)

## Limitaciones del toolchain

Solo está instalado Swift 6.4.2. Los 151 fragmentos marcados `verified: false` requieren revisión individual y, en muchos casos, toolchains históricos no instalados. Los 12 archivos de comentario documentan que la propuesta fuente no contiene un bloque Swift autónomo adecuado; no equivalen a ejemplos ejecutables.
