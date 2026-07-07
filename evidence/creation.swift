// Файлы в evidence/ компилируются по отдельности для чистого SIL/asm.
// Все функции @inline(never) и public, чтобы оптимизатор их не стёр.

import Foundation

@inline(never)
public func sink(_ x: Int) { blackHoleG = blackHoleG &+ x }
nonisolated(unsafe) public var blackHoleG = 0

@inline(never)
public func escapeArray(_ a: [Int]) { blackHoleG &+= a[0] }

// (A) Локальный Array, константный литерал — кандидат на static/stack.
@inline(never)
public func arrayLocalConst() {
    let arr = [0, 0, 0, 0]
    sink(arr[0])
}

// (B) Локальный Array, содержимое зависит от рантайма — константу не подставить.
@inline(never)
public func arrayLocalRuntime(_ seed: Int) {
    let arr = [seed, seed &+ 1, seed &+ 2, seed &+ 3]
    sink(arr[0] &+ arr[3])
}

// (C) Escaping Array — уходит в opaque-функцию.
@inline(never)
public func arrayEscape(_ seed: Int) {
    let arr = [seed, seed &+ 1, seed &+ 2, seed &+ 3]
    escapeArray(arr)
}

// (D) InlineArray с рантайм-содержимым.
@inline(never)
public func inlineRuntime(_ seed: Int) {
    var arr: InlineArray<4, Int> = .init(repeating: 0)
    arr[0] = seed; arr[1] = seed &+ 1; arr[2] = seed &+ 2; arr[3] = seed &+ 3
    sink(arr[0] &+ arr[3])
}
