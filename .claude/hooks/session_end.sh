#!/bin/bash
# Session end hook
# 会话结束时记录活动

echo "👋 会话结束"
echo "记录会话活动..."

# 记录到会话日志
log_file=".claude/session-logs/session-$(date +%Y%m%d-%H%M%S).md"
mkdir -p .claude/session-logs

cat > "$log_file" << EOF
# Session Log - $(date)

## End Time
$(date)

## Git Status
$(git status --short 2>/dev/null || echo "Not a git repo")

## Recent Activity
$(git log --oneline -3 2>/dev/null || echo "No git history")
EOF

echo "会话已记录到 $log_file"