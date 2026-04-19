#!/bin/bash
# Pre-push validation
# 检查推送前的问题

# 只在 git push 时运行
if [[ "$@" != *"git push"* ]]; then
  exit 0
fi

# 获取当前分支
current_branch=$(git rev-parse --abbrev-ref HEAD)

# 检查是否推送 protected 分支
if [ "$current_branch" = "main" ] || [ "$current_branch" = "master" ]; then
  echo "⚠️  警告: 直接推送到主分支"
  echo "   建议使用分支流程"
fi

exit 0