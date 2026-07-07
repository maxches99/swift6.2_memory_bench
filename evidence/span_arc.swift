public final class Box { public var v: Int; public init(_ v: Int){ self.v = v } }

// Проход по Array нетривиальных элементов.
@inline(never)
public func sumArray(_ a: [Box]) -> Int {
    var acc = 0
    for x in a { acc += x.v }
    return acc
}

// Тот же проход через Span — заимствование, без владения.
@inline(never)
public func sumSpan(_ s: Span<Box>) -> Int {
    var acc = 0
    for i in 0..<s.count { acc += s[i].v }
    return acc
}

// Для сравнения: тривиальный элемент.
@inline(never)
public func sumArrayInt(_ a: [Int]) -> Int {
    var acc = 0
    for x in a { acc += x }
    return acc
}
@inline(never)
public func sumSpanInt(_ s: Span<Int>) -> Int {
    var acc = 0
    for i in 0..<s.count { acc += s[i] }
    return acc
}
