# Las 20 propuestas Swift 6.4 relevantes a systems frameworks

Selección priorizada por implementación declarada en Swift 6.4 y pertinencia a concurrencia, seguridad de memoria, spans/referencias, interop, runtime, compilador o SwiftPM.

## SE-0498: Expose demangle function in Runtime module

Fuente: [SE-0498 — Expose demangle function in Runtime module](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0498-runtime-demangle.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Swift symbols are subject to name mangling. These mangled names then show up in backtraces and other profiling tools. Mangled names may look something like this `$sSS7cStringSSSPys4Int8VG_tcfC` and often end up visible to developers, unless they are demangled before displaying. 

## SE-0499: Support ~Copyable, ~Escapable in simple standard library protocols

Fuente: [SE-0499 — Support ~Copyable, ~Escapable in simple standard library protocols](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0499-support-non-copyable-simple-protocols.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

The following protocols will be marked as refining `~Copyable` and `~Escapable`:

## SE-0502: Exclude private initialized properties from memberwise initializer

Fuente: [SE-0502 — Exclude private initialized properties from memberwise initializer](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0502-exclude-private-from-memberwise-init.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

We propose changing the rules for the implicit memberwise initializer such that it does not include properties with initial values that are less accessible than the most accessible property in the initializer, up to `internal`. This ensures that the resulting memberwise initializer is not unnecessarily forced to be `private` when introducing a new `private` property with an initial value.

## SE-0503: Suppressed Default Conformances on Associated Types With Defaults

Fuente: [SE-0503 — Suppressed Default Conformances on Associated Types With Defaults](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0503-suppressed-associated-types.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

An associated type defines a generic type in a protocol. 

## SE-0504: Task Cancellation Shields

Fuente: [SE-0504 — Task Cancellation Shields](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0504-task-cancellation-shields.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

This proposal introduces a new mechanism to temporarily "ignore" task cancellation, called task cancellation shields.

## SE-0507: Borrow and Mutate Accessors

Fuente: [SE-0507 — Borrow and Mutate Accessors](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0507-borrow-accessors.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Borrowing accessors — introduced with the new keywords `borrow` and `mutate` — allow implementing computed properties and subscripts using *borrowing semantics*.  These augment the existing `get`, `set`, `yielding borrow`, and `yielding mutate` accessors to complete the design described in the “Prospective Vision for Accessors”:

## SE-0509: Software Bill of Materials (SBOM) Generation for Swift Package Manager

Fuente: [SE-0509 — Software Bill of Materials (SBOM) Generation for Swift Package Manager](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0509-swift-sboms-via-swiftpm.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

An SBOM (Software Bill of Materials) provides a detailed inventory of software components included in an artifact. SBOMs allow developers to improve and analyze the software supply chain security profile for their Swift projects (for example, determining whether a dependency that's being used has a vulnerability). Also, some companies, governments, and other regulatory bodies require SBOMs to be produced for auditing purposes.

## SE-0516: `Iterable`

Fuente: [SE-0516 — `Iterable`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0516-borrowing-sequence.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

We propose a new protocol for iteration, `Iterable`, 

## SE-0517: UniqueBox

Fuente: [SE-0517 — UniqueBox](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0517-uniquebox.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

We propose to introduce a new type in the standard library `UniqueBox` which is a

## SE-0518: `~Sendable` for explicitly marking non-`Sendable` types

Fuente: [SE-0518 — `~Sendable` for explicitly marking non-`Sendable` types](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0518-tilde-sendable.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Introduces `~Sendable` conformance syntax to explicitly suppress a conformance to `Sendable`, which would prevent automatic `Sendable` inference on types, and provide an alternative way to mark types as non-`Sendable` without inheritance impact.

## SE-0519: `Ref` and `MutableRef` types for safe, first-class references

Fuente: [SE-0519 — `Ref` and `MutableRef` types for safe, first-class references](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0519-ref-mutableref-types.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Two new standard library types, `Ref` and `MutableRef`, represent safe

## SE-0520: Discardable result use in Task initializers

Fuente: [SE-0520 — Discardable result use in Task initializers](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0520-discardableresult-task-initializers.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Previously, `@discardableResult` was applied universally to all Task initializers, making it too easy to accidentally miss that a thrown error was ignored. We propose to introduce a new warning that will be applied to throwing Task initializers, in order to help developers not "miss" handling errors thrown by tasks.

## SE-0521: Improved Syntax for Optionals of Opaque and Existential Types

Fuente: [SE-0521 — Improved Syntax for Optionals of Opaque and Existential Types](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0521-improved-optional-opaque-and-any.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Allows the types `some P?` and `any P?` to be written, having the same meaning as `(some P)?` and `(any P)?` respectively.

## SE-0522: Source-Level Control Over Compiler Warnings

Fuente: [SE-0522 — Source-Level Control Over Compiler Warnings](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0522-source-warning-control.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

This proposal introduces a new declaration attribute for controlling compiler warning behavior in specific code regions: to be emitted as warnings, errors, or suppressed.

## SE-0523: Hashable conformance for `UnownedTaskExecutor`

Fuente: [SE-0523 — Hashable conformance for `UnownedTaskExecutor`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0523-hashable-unownedtask-executor.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

This proposal adds `Hashable` conformance to `UnownedTaskExecutor`, enabling its use as a dictionary key and in sets. `UnownedTaskExecutor` already conforms to `Equatable`; this is a natural and source-compatible extension of that conformance.

## SE-0524: Add `withTemporaryAllocation` using `Output(Raw)Span`

Fuente: [SE-0524 — Add `withTemporaryAllocation` using `Output(Raw)Span`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0524-span-temporary-allocation.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

This proposal introduces new top-level functions that provide a temporary

## SE-0525: Safe loading API for `RawSpan`

Fuente: [SE-0525 — Safe loading API for `RawSpan`](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0525-rawspan-safe-loading-api.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

We introduce a set of safe API to load and store values of certain safe types from the memory represented by `RawSpan`, `MutableSpan`, `MutableRawSpan` and `OutputRawSpan` instances. This will bolster the value of Swift in contexts where a process needs the ability to send data to other running processes via untyped buffers, as well as provide a set of building blocks for parsing utilities.

## SE-0527: UniqueArray

Fuente: [SE-0527 — UniqueArray](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0527-rigidarray-uniquearray.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

We propose to introduce two new array types to the Swift Standard Library,

## SE-0528: `Continuation` — Safe and Performant Async Continuations

Fuente: [SE-0528 — `Continuation` — Safe and Performant Async Continuations](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0528-noncopyable-continuation.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

Resumen no disponible en el campo extraído.

## SE-0530: Async Result Support

Fuente: [SE-0530 — Async Result Support](https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0530-async-result-support.md#L1)

Estado fuente: **Implemented (Swift 6.4)**.

The `Result` type is a very useful tool for managing code that can throw. However, it is missing an initializer that makes using the type with asynchronous code inconvenient.
