#!/bin/bash
# .claude/hooks/post-standup.sh
# 第 8 章 8.10: Stop Hook — セッション終了時に Standup を Slack に投稿 (async)
#
# 本書ではテンプレのみ提示。Webhook URL とフォーマットは各チームの慣習に合わせる
set -euo pipefail

if [ -z "${SLACK_WEBHOOK:-}" ]; then
  exit 0  # webhook 未設定なら何もしない
fi

STANDUP=$(claude --headless -p "/pm:standup" 2>/dev/null || echo "Standup 生成失敗")

curl -sS -X POST -H 'Content-type: application/json' \
  --data "{\"text\": $(echo "$STANDUP" | jq -Rs .)}" \
  "$SLACK_WEBHOOK" >/dev/null 2>&1 || true

exit 0
