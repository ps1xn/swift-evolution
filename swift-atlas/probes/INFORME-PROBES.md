# Informe de verificación de probes — Atlas de Swift Evolution (Swift 6.4.2)

- **Compilador juez:** `swift-driver version: 1.168.6 Apple Swift version 6.4.2 (swiftlang-6.4.2.1.9 clang-2100.4.1.1)`
- **Target:** `arm64-apple-macosx27.2.0`
- **Commit fuente de propuestas:** `58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060`
- **Verificación de regresión:** `run-probes.sh` ejecutado sobre los 154 archivos en `probes/` con salida guardada en `RUN-6.4.2.tsv` (código de salida `0`, 154/154 coincidencias con `manifest.json`).

---

## 1. Conteo por estado

| Estado | Cantidad | % | Descripción |
|---|---:|---:|---|
| `pass` | 113 | 73.4% | Compila con `swiftc -typecheck -swift-version 6` sin banderas adicionales. |
| `pass-flag` | 6 | 3.9% | Compila únicamente pasando una bandera explícita del compilador. |
| `diverge` | 5 | 3.2% | La feature existe en 6.4.2, pero con otro nombre, ubicación o cobertura parcial respecto a la propuesta. |
| `missing` | 4 | 2.6% | No existe en Swift 6.4.2 tras probar al menos 2 formas razonables e inspeccionar diagnósticos/SDK. |
| `blocked` | 3 | 1.9% | Bloqueado por el sandbox externo al invocar `swift-plugin-server` para expandir macros del SDK. |
| `not-probeable` | 23 | 14.9% | No verificable mediante un `swiftc -typecheck` aislado (SwiftPM/`Package.swift`, CLI, ClangImporter con header externo, prueba negativa, documentación o valor en ejecución). |
| **Total** | **154** | **100.0%** | **131 verificados con `swiftc` (`verified: true`), 23 no probables por typecheck.** |

---

## 2. Lista completa de `diverge` (5 propuestas)

Estos casos son prioritarios para actualizar el atlas y revisar divergencias entre el texto de `swift-evolution` y la implementación real en Swift 6.4.2:

1. **`SE-0462` — Task Priority Escalation APIs** (`concurrency`, Swift 6.2)
   - **Propuesta:** en `proposed_solution` muestra `Task.escalatePriority(of: task, to: newPriority)` (método estático).
   - **Swift 6.4.2 real:** falla con `error: extra argument 'to' in call`. En `_Concurrency` solo existe el método de instancia `task.escalatePriority(to: newPriority)` (verificado en `_Concurrency.swiftmodule/arm64e-apple-macos.swiftinterface` líneas 3123 y 3128).
   - **Probe:** `probes/concurrency/SE-0462-task-priority-escalation-apis.swift` (compila usando `child.escalatePriority(to: newPriority)`).

2. **`SE-0499` — Support ~Copyable, ~Escapable in simple standard library protocols** (`nonescapable`, Swift 6.4)
   - **Propuesta:** relaja `Copyable`/`Escapable` en `Equatable`, `Comparable`, `Hashable`, `CustomStringConvertible`, `CustomDebugStringConvertible`, `TextOutputStream`, `TextOutputStreamable`, `LosslessStringConvertible`, así como `Optional: Equatable`/`Hashable` y `Result: Equatable`/`Hashable`.
   - **Swift 6.4.2 real:** implementación parcial. `Equatable`, `Hashable` y `Comparable` aceptan tipos `~Copyable`, pero:
     - `CustomStringConvertible`, `CustomDebugStringConvertible`, `TextOutputStream`, `TextOutputStreamable` y `LosslessStringConvertible` aún fallan con `error: type 'T' does not conform to protocol 'Copyable'`.
     - `Optional<Token> == Optional<Token>` con `Token: ~Copyable, Equatable` aún falla con `error: operator function '==' requires that 'Token' conform to 'Copyable'`.
   - **Probe:** `probes/nonescapable/SE-0499-support-copyable-escapable-in-simple-standard-library-protocols.swift` (ejercita `Equatable`, `Hashable` y `Comparable` sobre `~Copyable`).

3. **`SE-0506` — Advanced Observation Tracking** (`macros`, Swift 6.4)
   - **Propuesta:** define `withObservationTracking(options:_:onChange:)` y `withContinuousObservationTracking(options:apply:)`.
   - **Swift 6.4.2 real:** `withContinuousObservationTracking` falla con `error: cannot find 'withContinuousObservationTracking' in scope`. En `Observation.swiftmodule/arm64e-apple-macos.swiftinterface` (línea 11) la función pública se llama **`withContinuousObservation(options:apply:)`**.
   - **Probe:** `probes/macros/SE-0506-advanced-observation-tracking.swift` (compila usando `withContinuousObservation`).

4. **`SE-0527` — UniqueArray** (`stdlib`, Swift 6.4)
   - **Propuesta:** introduce `RigidArray` y `UniqueArray` dentro de un módulo nuevo `Containers`.
   - **Swift 6.4.2 real:** `import Containers` falla con `error: no such module 'Containers'` y `RigidArray<Int>()` falla con `error: cannot find 'RigidArray' in scope`. En cambio, `UniqueArray` sí existe directamente en la biblioteca estándar `Swift` sin ningún `import`.
   - **Probe:** `probes/stdlib/SE-0527-uniquearray.swift` (consume `UniqueArray` directamente sin `import`).

5. **`SE-0537` — Section Placement Control for Functions** (`syntax`, marcada Swift 6.5)
   - **Propuesta:** permite `@section("...")` en funciones, inicializadores, deinitializers, cierres y accesores, e introduce `@section(default)`.
   - **Swift 6.4.2 real:** implementación parcial ya adelantada a 6.4.2: `@section("__TEXT,__boot")` sobre `func` compila sin banderas, pero `@section(default)` aún falla con `error: expected string literal in 'section' attribute`.
   - **Probe:** `probes/syntax/SE-0537-section-placement-control-for-functions.swift`.

---

## 3. Lista completa de `missing` (4 propuestas)

Todas las propuestas marcadas `missing` están etiquetadas como `Swift 6.5` en `proposals.json` y se probaron con al menos 2 formas razonables:

1. **`SE-0484` — Allow Additional Arguments to `@dynamicMemberLookup` Subscripts** (`syntax`, Swift 6.5)
   - **Formas probadas:** (1) `subscript(dynamicMember key: String, scale: Int = 1)`, (2) `subscript<T>(dynamicMember kp: KeyPath<Inner, T>, tag: String = "a")`, (3) `subscript(dynamicMember key: String, extra: Int...)`.
   - **Diagnóstico exacto:** `error: '@dynamicMemberLookup' requires 'Lookup' to have a 'subscript(dynamicMember:)' method that accepts either 'ExpressibleByStringLiteral' or a key path`
   - **Probe:** `probes/syntax/SE-0484-allow-additional-arguments-to-dynamicmemberlookup-subscripts.swift`.

2. **`SE-0543` — InlineArray: Hashable** (`stdlib`, Swift 6.5)
   - **Formas probadas:** (1) `Set<[2 of Int]>` + `==`, (2) `InlineArray<2, Int>` explícito con `==` y `Hasher.combine(_:)`.
   - **Diagnóstico exacto:** `error: type '[2 of Int]' does not conform to protocol 'Hashable'` (y `binary operator '==' cannot be applied to two 'InlineArray<2, Int>' operands`).
   - **Probe:** `probes/stdlib/SE-0543-inlinearray-hashable.swift`.

3. **`SE-0548` — resignRemoteID for remote distributed actor references** (`concurrency`, Swift 6.5)
   - **Formas probadas:** (1) genérico `<S: DistributedActorSystem>` llamando `system.resignRemoteID(id)`, (2) concreto `LocalTestingDistributedActorSystem.resignRemoteID(_:)`, (3) inspección de `Distributed.swiftmodule/arm64e-apple-macos.swiftinterface` (solo existe `resignID`).
   - **Diagnóstico exacto:** `error: value of type 'S' has no member 'resignRemoteID'`
   - **Probe:** `probes/concurrency/SE-0548-resignremoteid-for-remote-distributed-actor-references.swift`.

4. **`SE-0551` — `Span` over a single value** (`span`, Swift 6.5)
   - **Formas probadas:** (1) `Span(ofOne: value)` y `MutableSpan(ofOne: &mutable)`, (2) `Span(viewing: value)` y `MutableSpan(viewing: &mutable)`, (3) `RawSpan(bytesOf: value)`, (4) inspección completa de todos los `init(` de `Span`, `MutableSpan`, `RawSpan` y `MutableRawSpan` en `Swift.swiftmodule/arm64e-apple-macos.swiftinterface`.
   - **Hallazgo importante (corrección de supuesto previo):** el error del compilador `incorrect argument label in call (have 'ofOne:', expected 'viewing:')` es un **falso amigo**. `Span.init(viewing:)` existe únicamente como `public init(viewing bytes: RawSpan)` (de SE-0525), no como constructor de un `Span` sobre un solo valor (`cannot convert value of type 'Int' to expected argument type 'RawSpan'`). No existe ningún inicializador sobre un valor individual en Swift 6.4.2; la propuesta es genuinamente `missing`.
   - **Diagnóstico exacto:** `error: incorrect argument label in call (have 'ofOne:', expected 'viewing:')`
   - **Probe:** `probes/span/SE-0551-span-over-a-single-value.swift`.

---

## 4. Propuestas `pass-flag` (6) y `blocked` (3)

### `pass-flag` (6)
| Propuesta | Área | Bandera exacta |
|---|---|---|
| `SE-0386` | `package-manager` | `-package-name ProbePkg` |
| `SE-0443` | `other` | `-warnings-as-errors -Wwarning DeprecatedDeclaration` |
| `SE-0444` | `package-manager` | `-enable-upcoming-feature MemberImportVisibility` |
| `SE-0458` | `memory-safety` | `-strict-memory-safety` |
| `SE-0466` | `concurrency` | `-default-isolation MainActor` |
| `SE-0486` | `other` | `-enable-upcoming-feature InternalImportsByDefault:migrate` |

### `blocked` (3 — no son fallos de la feature; repetir fuera del sandbox)
Todas fallan por `sandbox-exec: sandbox_apply: Operation not permitted` al lanzar `swift-plugin-server`:

| Propuesta | Área | Macro bloqueada | Comando exacto para repetir fuera del sandbox |
|---|---|---|---|
| `SE-0395` | `other` | `@Observable` | `swiftc -typecheck -swift-version 6 probes/other/SE-0395-observation.swift` |
| `SE-0428` | `concurrency` | `@Resolvable` | `swiftc -typecheck -swift-version 6 probes/concurrency/SE-0428-resolve-distributedactor-protocols.swift` |
| `SE-0440` | `macros` | `@DebugDescription` | `swiftc -typecheck -swift-version 6 probes/macros/SE-0440-debugdescription-macro.swift` |

---

## 5. Casos dudosos que necesitan revisión humana

1. **`SE-0551` (`missing` vs supuesto `diverge`):** la descripción del encargo mencionaba `Span(ofOne:)` -> `Span(viewing:)` como ejemplo conocido de `diverge`, pero la verificación directa en `swiftc 6.4.2` y `Swift.swiftinterface` demuestra que `Span(viewing:)` solo acepta `RawSpan` (`init(viewing bytes: RawSpan)`), no un valor `Element`. Conviene revisar y corregir esa nota en el atlas.
2. **`SE-0462` (`diverge` vs `pass`):** la diferencia entre `Task.escalatePriority(of:to:)` y `task.escalatePriority(to:)` está en `proposed_solution` del markdown en `proposals.json` (commit `58a97fab`), aunque posiblemente la revisión final de la propuesta haya adoptado el método de instancia en otra sección o PR posterior. Conviene confirmar si `0462-task-priority-escalation-apis.md` en `swift-evolution` quedó desactualizado en `proposed_solution` (candidato a PR de corrección editorial).
3. **`SE-0537` (`diverge` vs `pass`):** `@section("__TEXT,__boot")` sobre `func` ya compila en Swift 6.4.2, pero `@section(default)` no. Se clasificó `diverge` para reflejar el soporte parcial en 6.4.2; al migrar a Swift 6.5 debería añadirse `@section(default)` al probe para verificar la implementación completa.
4. **`SE-0499` (`diverge`):** solo `Equatable`, `Hashable` y `Comparable` aceptan `~Copyable` en 6.4.2; falta `Optional`/`Result` y los 5 protocolos de cadena/stream (`CustomStringConvertible`, `CustomDebugStringConvertible`, `TextOutputStream`, `TextOutputStreamable`, `LosslessStringConvertible`). Conviene vigilar si completan el resto en 6.5 o si requieren disponibilidad específica de stdlib.
5. **Macros declarativas (`SE-0382`, `SE-0389`, `SE-0397`, `SE-0402`, `SE-0407`, `SE-0415`, `SE-0422`):** los probes verifican la declaración sintáctica y de tipos de cada rol de macro (`@freestanding(expression)`, `@freestanding(declaration)`, `@attached(peer)`, `@attached(extension)`, `@attached(member, conformances:)`, `@attached(body)`, y uso como valor por defecto `#callerLine`) sin invocar `swift-plugin-server`. Una verificación de expansión completa requeriría compilar y cargar un plugin ejecutable en un paquete SwiftPM fuera del sandbox.
6. **`SE-0463` (`pass` vía `#if hasFeature(SendableCompletionHandlers)`):** comprueba que el compilador activa `SendableCompletionHandlers` por defecto en Swift 6.4.2 (`-swift-version 6`), pero la semántica real sobre una firma Objective-C sin anotar requeriría un header `.h` externo pasado con `-import-objc-header`.
7. **`SE-0383` (`not-probeable` — deprecación/error negativo):** `@NSApplicationMain` y `@UIApplicationMain` son errores duros en `-swift-version 6`. Si el harness de regresión incorporara soporte para probes negativos (`expect-fail`), podría verificarse automáticamente que el compilador los rechaza.
8. **Áreas del manifest original:** se conservaron las áreas exactas del `manifest.json` original para compatibilidad 1:1, aunque varias propuestas están clasificadas de forma curiosa en el atlas de origen (p. ej., `SE-0220` en `interop-c`, `SE-0410`/`SE-0453`/`SE-0480` en `interop-cxx`, `SE-0492` en `testing`, `SE-0389`/`SE-0404`/`SE-0545` en `concurrency`, `SE-0439`/`SE-0442` en `stdlib`). Conviene reasignarlas al actualizar el atlas.
