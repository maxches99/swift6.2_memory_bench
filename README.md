# swift6.2-memory-bench

Воспроизводимые замеры к статье «Swift 6.2 против вашего оптимизатора: `InlineArray`, `Span` и строгая memory safety».

## Окружение (эталон)

| Параметр | Значение |
|---|---|
| Swift | Apple Swift 6.2.4 (swiftlang-6.2.4.1.4 clang-1700.6.4.2) |
| Xcode | 26.3 (17C529) |
| ОС | macOS 26 (Darwin 25.3.0), arm64 |
| Чип | Apple M4 Pro |
| Флаги | `-O` (release) |
| Харнесс | собственный, перцентили по 200 образцам (см. `Sources/bench/Harness.swift`) |

## Как воспроизвести всё

```bash
./reproduce.sh        # окружение + ns/op + asm/SIL + strict + ошибки компилятора
```

Или по отдельности:

```bash
swift run -c release bench all          # все ns/op бенчмарки с p50/p90/p99
swift run -c release bench creation     # только Часть 1.1
```

## Что где

```
Sources/bench/            самодостаточный харнесс + бенчмарки (без внешних зависимостей)
  Harness.swift           blackHole + перцентильный bench()
  Benchmarks.swift        тела бенчмарков Частей 1–2
evidence/                 файлы для доказательств (asm/SIL/диагностики)
  creation.swift          создание Array (const/runtime/escape) + InlineArray
  escape_real.swift       по-настоящему убегающий Array (→ heap)
  span_arc.swift          read-only проход Array vs Span (тривиальный/классовый элемент)
  strict.swift            «грязный» код для -strict-memory-safety
  strict_fixed.swift      он же, починенный (0 предупреждений)
  broken_span.swift       возврат/сохранение Span → ошибки компилятора
  *_analysis.txt          сохранённые выводы анализа
```

## Методика (кратко)

- Только `-O`. Debug-числа бессмысленны.
- `blackHole` глушит оптимизатор: `@inline(never)` + запись в global sink. Санити-чек:
  пустое тело ≈ 0.7 ns, работа масштабируется линейно (×10 → 31.7, ×100 → 320, ×1000 → 3074 ns).
- Перцентили p50/p90/p99, а не среднее.
- ns/op показывает «сколько»; `-O -S` (ассемблер) и `-O -emit-sil` показывают «почему»:
  `swift_allocObject` = heap, `swift_initStackObject` = stack promotion, `swift_retain/release` = ARC.
