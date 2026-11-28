// SE-0401: Remove Actor Isolation Inference caused by Property Wrappers
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0401-remove-property-wrapper-isolation.md
// Implemented in: Swift 5.9
>   @propertyWrapper
>   struct UIUpdating<Wrapped> {
>     @MainActor var wrappedValue: Wrapped
>   }
> 
>   struct CounterView { // infers @MainActor from use of @UIUpdating
>     @UIUpdating var intValue: Int = 0
>   }
>
