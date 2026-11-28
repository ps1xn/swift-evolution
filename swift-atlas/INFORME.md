# INFORME

## Resultado

El atlas cubre **569 propuestas canónicas** y las organiza en **12 lotes** de 50 registros, salvo el último lote que contiene 19 registros.

El corpus fuente quedó fijado al SHA principal [`58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`](https://github.com/swiftlang/swift-evolution/commit/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060). Cada registro conserva `id`, URL de blob, SHA, anclas de línea, `status_original` y `status` normalizado.

## Cobertura

- Propuestas con resumen extraído: **552**.
- Propuestas con motivación extraída: **520**.
- Propuestas sin estado declarable por el extractor: **0**.
- Estados normalizados con valores con guiones: accepted=24, active-review=9, expired=2, implemented=466, previewing=1, rejected=37, returned-for-revision=23, withdrawn=7.
- Campos nuevos validados: `id`, `implementedIn`, `flags`, `area`, `areas`, `relations`, `source_url` y `source_urls`.
- Propuestas implementadas desde Swift 5.9: **154**. El manifest contiene una entrada por cada una.
- Entradas de probe elegibles: **154**. Solo **3** contienen fragmentos Swift ejecutados: SE-0413 pasa, SE-0447 pasa y SE-0446 falla. Las otras **151** no tienen fragmento verificable ni toolchain correspondiente y quedan como limitaciones explícitas, no como probes ejecutados.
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
- El probe SE-0446 falla con Swift 6.4.2 al construir un struct vacío `~Escapable`, aunque la sintaxis proviene del documento fuente; el resultado se registra como `failed`, no como compatibilidad probada.
- Los probes SE-0296, SE-0304, SE-0335, SE-0413 y SE-0447 pasan en el Swift 6.4.2 instalado.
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

Solo está instalado Swift 6.4.2. No se afirma compatibilidad de ramas 6.0–6.3 o 6.5 sin toolchains disponibles; sus SHAs remotos se fijaron desde `git ls-remote` del repositorio primario `swiftlang/swift`.
