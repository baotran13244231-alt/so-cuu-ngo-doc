#!/usr/bin/env bash
# Kiểm tra nhanh toàn repo trước khi commit/nộp bài.
set -uo pipefail
source /d/Applications/task/env.sh
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1

fail=0
step() { echo; echo "=== $1 ==="; }

step "flutter analyze"
flutter analyze 2>&1 | tail -5 || fail=1

step "flutter test"
flutter test 2>&1 | tail -6 || fail=1

step "wiki JSON schema"
python - <<'PY' || fail=1
import json, glob, sys
bad = []
for f in glob.glob('assets/poisons/*.json'):
    d = json.load(open(f, encoding='utf-8'))
    for t in d.get('toxins', []):
        for k in ('id','name','category','firstAid','source'):
            if not t.get(k):
                bad.append(f"{f}: {t.get('id','?')} thiếu {k}")
print("\n".join(bad) if bad else "schema ok")
sys.exit(1 if bad else 0)
PY

step "kết quả"
if [ "$fail" -eq 0 ]; then echo "PASS"; else echo "FAIL"; fi
exit "$fail"
