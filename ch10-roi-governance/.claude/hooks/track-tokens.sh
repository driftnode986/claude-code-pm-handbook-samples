#!/usr/bin/env bash
# .claude/hooks/track-tokens.sh
# トークン使用量を SQLite に蓄積し、月次閾値超過で Slack 通知

DB="$HOME/.claude/usage.db"
SLACK_WEBHOOK="${SLACK_WEBHOOK_URL:-}"
THRESHOLD_USD=200

INPUT=$(jq -r '.tool_response.usage.input_tokens // 0')
OUTPUT=$(jq -r '.tool_response.usage.output_tokens // 0')
DATE=$(date +%Y-%m)

sqlite3 "$DB" "
  INSERT INTO usage (month, user, input_tokens, output_tokens)
  VALUES ('$DATE', '$(whoami)', $INPUT, $OUTPUT);
"

MONTHLY_USD=$(sqlite3 "$DB" "
  SELECT SUM(input_tokens * 0.000015 + output_tokens * 0.000075)
  FROM usage WHERE month = '$DATE' AND user = '$(whoami)';
")

if (( $(echo "$MONTHLY_USD > $THRESHOLD_USD" | bc -l) )); then
  curl -X POST "$SLACK_WEBHOOK" -d "{
    \"text\": \"⚠️ Claude Code monthly cost exceeded \$$THRESHOLD_USD (current: \$$MONTHLY_USD)\"
  }"
fi
