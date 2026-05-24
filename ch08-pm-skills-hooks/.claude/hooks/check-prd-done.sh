#!/bin/bash
# .claude/hooks/check-prd-done.sh
# 第 8 章 8.13: PreToolUse Hook — Issue close 前に PRD 完了条件が満たされているか確認
# fail-close 設計 (未充足ならブロック)
#
# 本書ではテンプレのみ提示。実装は各チームの PRD 配置規約に合わせてカスタマイズする
set -euo pipefail

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

# gh issue close <N> から N を抽出
ISSUE_NUM=$(echo "$COMMAND" | grep -oE 'gh issue close [0-9]+' | awk '{print $4}')

if [ -z "$ISSUE_NUM" ]; then
  exit 0  # 番号が取れなければ素通し
fi

# Issue 本文から PRD パスを取得 (例: PRD: .claude/prds/oauth-login.md)
PRD_PATH=$(gh issue view "$ISSUE_NUM" --json body --jq '.body' | grep -oE '\.claude/prds/[^[:space:]]+\.md' | head -1)

if [ -z "$PRD_PATH" ] || [ ! -f "$PRD_PATH" ]; then
  exit 0  # PRD 未設定なら素通し
fi

# Definition of Done セクションのチェックボックス未充足数
PENDING=$(awk '/## Definition of Done/,/^## /' "$PRD_PATH" | grep -cE '^- \[ \]' || true)

if [ "$PENDING" -gt 0 ]; then
  # ブロック (permissionDecision: deny)
  jq -n --arg path "$PRD_PATH" --argjson pending "$PENDING" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "PRD \($path) の完了条件が未充足です。チェックボックス \($pending) 件残っています。"
    }
  }'
  exit 0
fi

exit 0
