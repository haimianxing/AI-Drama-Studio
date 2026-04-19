#!/bin/bash
# Pre-commit validation
# 检查提交前的问题

# 只在 git commit 时运行
if [[ "$@" != *"git commit"* ]]; then
  exit 0
fi

# 检查 TODO 格式
if git diff --cached | grep -q "TODO\|FIXME\|XXX"; then
  echo "⚠️  警告: 代码中包含 TODO/FIXME 标记"
  echo "   请确保已记录到项目跟踪系统中"
fi

# 检查大文件
large_files=$(git diff --cached --name-only | while read file; do
  if [ -f "$file" ]; then
    size=$(stat -c%s "$file" 2>/dev/null || stat -f%z "$file" 2>/dev/null)
    if [ "$size" -gt 10485760 ]; then
      echo "$file ($(echo "scale=1; $size/1048576" | bc)MB)"
    fi
  fi
done)

if [ -n "$large_files" ]; then
  echo "⚠️  警告: 以下大文件将被提交:"
  echo "$large_files"
  echo "   确认要继续吗？"
fi

exit 0
