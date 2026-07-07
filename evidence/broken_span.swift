// (1) Возврат Span наружу.
func brokenSpan() -> Span<Int> {
    let local = [1, 2, 3]
    return local.span
}

// (2) Сохранение Span в свойство.
struct Holder {
    var s: Span<Int>
}
func storeSpan() -> Holder {
    let local = [1, 2, 3]
    return Holder(s: local.span)
}
