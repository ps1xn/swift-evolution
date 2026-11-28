// SE-0413
enum ProbeError: Error {}
func typedFailure() throws(ProbeError) -> Int { 1 }
func callTyped() throws(ProbeError) -> Int { try typedFailure() }
