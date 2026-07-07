import Foundation

// Намеренно «грязный» файл: несколько мест с unsafe-конструкциями.
func rawPointerWalk(_ p: UnsafePointer<Int>, _ n: Int) -> Int {
    var acc = 0
    for i in 0..<n { acc += p[i] }          // доступ по сырому указателю
    return acc
}

func withBytes(_ a: [UInt8]) -> Int {
    return a.withUnsafeBytes { raw in        // работа с сырыми байтами
        var s = 0
        for b in raw { s += Int(b) }
        return s
    }
}

func rebind(_ p: UnsafeRawPointer, _ n: Int) -> Int {
    let ip = p.assumingMemoryBound(to: Int.self)   // переинтерпретация памяти
    return ip[0]
}

func mallocWorld() -> UnsafeMutablePointer<Int> {
    let p = UnsafeMutablePointer<Int>.allocate(capacity: 4)  // ручное выделение памяти
    p.initialize(repeating: 0, count: 4)
    return p
}

// Даже осознанный unsafe: @unsafe на функции не освобождает её тело.
@unsafe func documentedUnsafe(_ p: UnsafePointer<Int>) -> Int { p[0] }
