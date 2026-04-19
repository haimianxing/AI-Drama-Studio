#!/bin/bash
# Session start hook
# 会话开始时显示项目状态

echo "🎬 AI Drama Studio"
echo "=================="
echo ""

# 显示当前分支
current_branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ -n "$current_branch" ]; then
  echo "📍 当前分支: $current_branch"
fi

# 显示最近活动
echo ""
echo "📝 最近活动:"
git log --oneline -5 2>/dev/null || echo "无 git 历史"

echo ""
echo "💡 输入 /start 开始新项目，/help 查看帮助"