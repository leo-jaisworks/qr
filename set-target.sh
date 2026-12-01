#!/usr/bin/env bash
# QR 넘김 페이지의 연결할 곳을 바꿈: bash set-target.sh https://새주소
# index.html의 세 곳(meta refresh, TARGET, 링크)을 바꾸고 커밋 · 푸시 → GitHub Pages가 1~2분 뒤 반영(휴대폰 캐시로 최대 10분)
set -euo pipefail
cd "$(dirname "$0")"
NEW="${1:?새 주소를 주세요}"
OLD=$(grep -o 'const TARGET = "[^"]*"' index.html | sed 's/const TARGET = "\(.*\)"/\1/')
python3 - "$OLD" "$NEW" <<'PY'
import sys; o, n = sys.argv[1], sys.argv[2]
s = open("index.html", encoding="utf-8").read(); c = s.count(o); assert c == 3, c
open("index.html", "w", encoding="utf-8").write(s.replace(o, n))
PY
git commit -qam "QR 넘김 페이지: 연결할 곳 $NEW

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q origin main
echo "바꿈: $OLD → $NEW"
