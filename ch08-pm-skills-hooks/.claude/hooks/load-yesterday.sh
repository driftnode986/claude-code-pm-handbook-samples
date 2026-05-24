#!/bin/bash
# .claude/hooks/load-yesterday.sh
# 第 8 章 8.8: SessionStart Hook — 起動 / 再開時に「昨日の続き」を自動表示
set -euo pipefail

YESTERDAY=$(date -v-1d +%Y-%m-%d 2>/dev/null || date -d 'yesterday' +%Y-%m-%d)
LAST_COMMIT=$(git log -1 --format='%s (%cr)' 2>/dev/null || echo 'no commits')
IN_PROGRESS=$(gh issue list --assignee @me --state open --label "status:in-progress" --json number,title --jq '.[] | "- #\(.number) \(.title)"' 2>/dev/null || echo '')

cat <<EOF
## 昨日の続き ($YESTERDAY)

最終 commit: $LAST_COMMIT

進行中の Issue:
$IN_PROGRESS

このセッションでは上記の Issue を中心に作業してください。
EOF
