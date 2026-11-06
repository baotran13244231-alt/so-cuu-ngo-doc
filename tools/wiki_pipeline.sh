#!/usr/bin/env bash
# Pipeline wiki PoisonHelp — doc -> app, tự động hoàn toàn:
#   1. pull   Google Doc  -> tools/raw/_google_doc.txt
#   2. split  tách theo "## danh mục" -> tools/raw/<stem>.txt
#   3. sync   txt -> assets/poisons/*.json (dừng nếu có lỗi)
#   4. publish --check (hoặc --publish DIR để ghi bundle)
#
# Dùng:
#   bash tools/wiki_pipeline.sh
#   bash tools/wiki_pipeline.sh --publish "D:/Applications/task/dist/site-deploy/wiki"
#
# KHÔNG deploy, KHÔNG git commit — nội dung y tế phải có người duyệt.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

if [[ -n "${PYTHON_BIN:-}" ]]; then
  PY="$PYTHON_BIN"
elif command -v python3 >/dev/null 2>&1; then
  PY=python3
elif command -v python >/dev/null 2>&1; then
  PY=python
else
  echo "[FAIL] không tìm thấy python3/python trong PATH" >&2
  exit 1
fi

PUBLISH_DIR=""
if [[ "${1:-}" == "--publish" ]]; then
  PUBLISH_DIR="${2:?thiếu thư mục đích sau --publish}"
fi

step() { printf '\n=== %s ===\n' "$1"; }

echo "pipeline: $(date '+%Y-%m-%d %H:%M:%S %z') · python: $("$PY" --version 2>&1)"

step "1/4 pull_wiki.py — tải Google Doc"
"$PY" tools/pull_wiki.py

step "2/4 split_doc.py — tách thành tools/raw/<danh mục>.txt"
"$PY" tools/split_doc.py

step "3/4 sync_wiki.py — txt -> assets/poisons/*.json"
"$PY" tools/sync_wiki.py

step "4/4 publish_wiki.py — kiểm tra / đóng gói"
if [[ -n "$PUBLISH_DIR" ]]; then
  "$PY" tools/publish_wiki.py --out "$PUBLISH_DIR" --min-app 1.1.0 --stamp
  echo "[ok] bundle ghi vào $PUBLISH_DIR"
else
  "$PY" tools/publish_wiki.py --check
fi

printf '\n[PIPELINE OK] Không deploy, không commit — chờ người duyệt nội dung y tế.\n'
