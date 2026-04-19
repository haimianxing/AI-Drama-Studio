#!/bin/bash
# Post-write validation for assets
# 检查写入文件后的问题

# 只在写入 assets/ 目录时运行
if [[ "$1" != assets/* ]]; then
  exit 0
fi

file="$1"

# 检查文件大小
if [ -f "$file" ]; then
  size=$(stat -c%s "$file" 2>/dev/null || stat -f%z "$file" 2>/dev/null)
  if [ "$size" -gt 52428800 ]; then
    echo "⚠️  警告: 文件超过 50MB: $file"
  fi
fi

exit 0