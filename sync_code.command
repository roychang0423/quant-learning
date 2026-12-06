#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "错误：当前目录不是 Git 仓库。"
  exit 1
fi

if [[ -z "$(git status --porcelain)" ]]; then
  echo "没有需要提交的改动。"
  echo "提示：如果刚修改了代码，请先在 VS Code 中按 Cmd + S 保存。"
  exit 0
fi

echo "=== 将要提交的改动 ==="
git status --short

git add -A

while IFS= read -r file; do
  case "$file" in
    .env|.env.*|*.pem|*.key|id_rsa*)
      echo ""
      echo "已停止：检测到可能的敏感文件 $file"
      echo "请检查 .gitignore，确认安全后再手动提交。"
      git reset --quiet
      exit 1
      ;;
  esac
done < <(git diff --cached --name-only)

message="${1:-Update learning code $(date '+%Y-%m-%d %H:%M:%S')}"

echo ""
echo "=== 提交说明：$message ==="
git commit -m "$message"

echo ""
echo "=== 推送到 GitHub ==="
git push

echo ""
echo "=== 完成 ==="
git log -1 --oneline
git status --short --branch

if [[ "${SKIP_PAUSE:-0}" != "1" ]]; then
  echo ""
  echo "按回车键关闭窗口。"
  read -r
fi
