#!/bin/bash
# .claude/hooks/post-session-summary.sh
# 直近セッションのトークン使用量を取得 (簡易版、本書サンプル repo に完全版あり)
LATEST=$(ls -t ~/.claude/projects/$(basename $PWD)/sessions/*.jsonl 2>/dev/null | head -1)
if [ -f "$LATEST" ]; then
  TOKENS=$(jq -s 'map(.usage.total_tokens // 0) | add' "$LATEST")
  echo "Session tokens: $TOKENS" >> .claude/worktree-token-log.txt
fi
