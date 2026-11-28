// SE-0462: Task Priority Escalation APIs — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0462-task-priority-escalation-apis.md
// Divergencia en Swift 6.4.2: el texto de la propuesta muestra `Task.escalatePriority(of: task, to: newPriority)`, pero la API implementada en `_Concurrency` es el método de instancia `task.escalatePriority(to: newPriority)`.
func runWithEscalation() async {
  let child = Task { 1 }
  await withTaskPriorityEscalationHandler {
    _ = await child.value
  } onPriorityEscalated: { _, newPriority in
    child.escalatePriority(to: newPriority)
  }
}
