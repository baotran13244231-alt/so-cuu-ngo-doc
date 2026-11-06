#!/usr/bin/env bash
# Pipeline wiki PoisonHelp: pull (Google Doc) -> sync (txt -> json) -> publish --check.
#
# KHÔNG deploy. KHÔNG git add/commit. Người duyệt phải xem nội dung y tế trước
# khi phát hành bundle.
#
# Dùng: bash tools/wiki_pipeline.sh
# Env: PYTHON_BIN=python3   (mặc định tự dò python3 -> python)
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

RAW=tools/raw
step() { printf '\n=== %s ===\n' "$1"; }

echo "pipeline: $(date '+%Y-%m-%d %H:%M:%S %z') · python: $("$PY" --version 2>&1)"

step "1/3 pull_wiki.py — tải Google Doc"
# Doc là 1 file thô; sync_wiki.py bỏ qua mọi tên bắt đầu bằng "_",
# nên bản dump này không lẫn vào dữ liệu chất.
"$PY" tools/pull_wiki.py

step "2/3 sync_wiki.py — txt -> assets/poisons/*.json"
if ! compgen -G "$RAW/[!_]*.txt" >/dev/null; then
  echo "[FAIL] $RAW không có file .txt nguồn nào — cần tách doc thủ công theo tools/template_wiki.md" >&2
  exit 1
fi
"$PY" tools/sync_wiki.py

step "3/3 publish_wiki.py --check — kiểm tra bundle"
"$PY" tools/publish_wiki.py --check

printf '\n[PIPELINE OK] Không deploy, không commit — chờ người duyệt nội dung y tế.\n'
