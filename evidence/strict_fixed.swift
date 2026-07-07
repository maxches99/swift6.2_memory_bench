import Foundation

// Починка A: заменить UnsafePointer-проход на безопасный Span.
func spanWalk(_ s: Span<Int>) -> Int {
    var acc = 0
    for i in 0..<s.count { acc += s[i] }     // безопасно, предупреждения нет
    return acc
}

// Починка B: осознанный unsafe помечаем явно через выражение `unsafe`.
func withBytesAck(_ a: [UInt8]) -> Int {
    return unsafe a.withUnsafeBytes { raw in
        var s = 0
        for unsafe b in unsafe raw { s += Int(b) }
        return s
    }
}

// Починка C: @unsafe на декларации + `unsafe` в теле.
@unsafe func documentedUnsafe(_ p: UnsafePointer<Int>) -> Int { unsafe p[0] }
