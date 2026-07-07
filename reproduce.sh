#!/bin/bash
# Полное воспроизведение всех замеров и доказательств из статьи.
# Требуется Swift 6.2+ (проверено на 6.2.4 / Xcode 26.3 / Apple M4 Pro / macOS 26).
set -e
cd "$(dirname "$0")"

echo "############ Окружение ############"
swift --version
uname -a
sysctl -n machdep.cpu.brand_string 2>/dev/null || true
echo

echo "############ 1. ns/op бенчмарки (release, перцентили) ############"
swift run -c release bench all

echo "############ 2. Аллокации: heap vs stack promotion (optimized asm) ############"
cd evidence
swiftc -O -S creation.swift  -o creation.s
swiftc -O -S escape_real.swift -o escape_real.s
python3 - <<'PY'
import re,subprocess
def analyze(sfile, prefix):
    lines=open(sfile).read().splitlines()
    labels=[(i,l[:-1]) for i,l in enumerate(lines) if l.endswith(':') and l.startswith('_$s')]
    labels.append((len(lines),''))
    dem=lambda s: subprocess.run(['swift','demangle',s],capture_output=True,text=True).stdout.strip()
    for (s,sym),(e,_) in zip(labels,labels[1:]):
        d=dem(sym); short=d.split('(')[0].split('.')[-1].split(' ')[0]
        if short in ('sink','escapeArray','blackHoleG','globalStore'): continue
        body='\n'.join(lines[s:e])
        heap='swift_allocObject' if re.search(r'bl\s+_swift_(allocObject|slowAlloc)',body) else '—'
        stack='swift_initStackObject' if 'initStackObject' in body else '—'
        print(f"  {short:18} heap={heap:18} stack={stack}")
analyze('creation.s','creation'); analyze('escape_real.s','escape_real')
PY

echo "############ 3. ARC + ObjC-bridge в read-only проходе (2.1) ############"
swiftc -O -S span_arc.swift -o span_arc.s
python3 - <<'PY'
import re,subprocess
lines=open('span_arc.s').read().splitlines()
labels=[(i,l[:-1]) for i,l in enumerate(lines) if l.endswith(':') and l.startswith('_$s8span_arc')]
labels.append((len(lines),''))
dem=lambda s: subprocess.run(['swift','demangle',s],capture_output=True,text=True).stdout.strip()
print(f"  {'function':16} {'instrs':>6} {'arc':>4} {'objc_bridge':>12}")
for (s,sym),(e,_) in zip(labels,labels[1:]):
    d=dem(sym)
    if not any(k in d for k in ['sumArray','sumSpan']): continue
    short=d.split('(')[0].split('.')[-1]
    body=lines[s:e]
    ninstr=sum(1 for l in body if re.match(r'\s+[a-z]',l))
    arc=sum(1 for l in body if re.search(r'bl\s+_swift_(retain|release|unknownObject(Retain|Release)|bridgeObject(Retain|Release))',l))
    br=any('_getElementSlowPath' in l or 'unknownObject' in l for l in body)
    print(f"  {short:16} {ninstr:6} {arc:4} {str(br):>12}")
PY

echo "############ 4. strict memory safety: диагностики ############"
echo "-- без флага --";  swiftc -O -typecheck strict.swift 2>&1 | grep -c warning || echo 0
echo "-- с -strict-memory-safety --"; swiftc -O -strict-memory-safety -typecheck strict.swift 2>&1 | grep -cE '^strict\.swift.*warning'
echo "-- после починки --"; swiftc -O -strict-memory-safety -typecheck strict_fixed.swift 2>&1 | grep -cE '^strict_fixed.*warning' || echo 0

echo "############ 5. Ошибки компилятора для non-escapable Span ############"
swiftc -O -typecheck broken_span.swift 2>&1 | grep -E 'error:' || true

echo "############ Готово ############"
