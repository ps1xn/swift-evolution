// SE-0296
func load() async -> Int { 1 }
func mainProbe() async { let value = await load(); _ = value }
