#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

PASSWORD="${1:-${STATICRYPT_PASSWORD:-}}"
if [ -z "$PASSWORD" ]; then
  echo "用法: ./scripts/encrypt.sh <访问密码>"
  echo "或设置环境变量: STATICRYPT_PASSWORD=<密码> ./scripts/encrypt.sh"
  exit 1
fi

if [ ! -f "src/resume.html" ]; then
  echo "错误：未找到 src/resume.html"
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

cp "src/resume.html" "$TMP_DIR/index.html"

npx --yes staticrypt "$TMP_DIR/index.html" \
  -p "$PASSWORD" \
  --short \
  -d "$ROOT_DIR" \
  --remember 7 \
  --template-title "访问验证 | Curriculum Vitae" \
  --template-instructions "请输入访问密码查看个人简历。" \
  --template-placeholder "访问密码" \
  --template-button "进入" \
  --template-remember "7天内免重复输入" \
  --template-error "密码有误，请重试" \
  --template-color-primary "#164E87" \
  --template-color-secondary "#FFFFFF"

echo "✅ 已成功加密生成: $ROOT_DIR/index.html"
