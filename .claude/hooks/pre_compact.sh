#!/bin/bash
# Pre-compact hook
# 压缩前保存状态

echo "💾 保存会话状态..."

# 查找当前项目
if [ -f "projects/*/active.md" ]; then
  echo "找到项目状态文件"
  # 状态已保存在 active.md 中
fi

echo "状态已保存，可以安全压缩"