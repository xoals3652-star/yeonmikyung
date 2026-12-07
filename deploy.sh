#!/usr/bin/env bash
# 연미경 홈페이지 — 고친 내용을 라이브(GitHub Pages)에 반영
# 사용법: ./deploy.sh   (커밋은 미리 해 두세요)
set -euo pipefail
cd "$(dirname "$0")"

git push origin main
git push -f origin main:gh-pages

echo
echo "푸시 완료. 1~2분 뒤 https://xoals3652-star.github.io/yeonmikyung/ 에서 확인하세요."
