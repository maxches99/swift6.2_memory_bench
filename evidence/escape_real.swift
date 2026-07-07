nonisolated(unsafe) public var globalStore: [Int] = []

// По-настоящему убегающий Array: сохраняется в глобал, переживает кадр.
@inline(never)
public func arrayTrulyEscapes(_ seed: Int) {
    let arr = [seed, seed &+ 1, seed &+ 2, seed &+ 3]
    globalStore = arr          // storage обязан жить в куче
}

// Возврат наружу — тоже настоящий escape.
@inline(never)
public func arrayReturned(_ seed: Int) -> [Int] {
    return [seed, seed &+ 1, seed &+ 2, seed &+ 3]
}
