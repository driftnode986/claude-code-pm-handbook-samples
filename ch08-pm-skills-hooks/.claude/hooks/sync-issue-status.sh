#!/bin/bash
# .claude/hooks/sync-issue-status.sh
# 第 8 章 8.7: PostToolUse Hook — PR 作成時に対応 Issue を status:in-review に自動同期
# fail-open 設計 (失敗しても処理を止めない)
set -euo pipefail

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

# PR body から Closes #N を抽出
if echo "$COMMAND" | grep -qE 'gh pr create.*--body'; then
  ISSUE_NUMS=$(echo "$COMMAND" | grep -oE 'Closes #[0-9]+' | grep -oE '[0-9]+' || true)
  for N in $ISSUE_NUMS; do
    gh issue edit "$N" --add-label "status:in-review" >/dev/null 2>&1 || true
    gh issue comment "$N" --body "PR を作成しました。レビュー待ちです。" >/dev/null 2>&1 || true
  done
fi

exit 0
