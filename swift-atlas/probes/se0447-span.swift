// SE-0447
func sumSpan(_ span: Span<Int>) -> Int {
  var total = 0
  for value in span { total += value }
  return total
}
