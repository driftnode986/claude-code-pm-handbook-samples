#!/usr/bin/env bash
# scripts/aggregate-claude-logs.sh
# 今月の Claude Code セッション数と総トークン数を集計

PROJECT_DIR="$HOME/.claude/projects"
THIS_MONTH=$(date +%Y-%m)

find "$PROJECT_DIR" -name "*.jsonl" \
  -newermt "$THIS_MONTH-01" \
  | while read -r f; do
      jq -s '{
        session_id: .[0].session_id,
        total_input_tokens: ([.[] | .message.usage.input_tokens // 0] | add),
        total_output_tokens: ([.[] | .message.usage.output_tokens // 0] | add),
        tool_calls: ([.[] | select(.type == "tool_use")] | length)
      }' "$f"
    done | jq -s '{
      sessions: length,
      total_input: ([.[].total_input_tokens] | add),
      total_output: ([.[].total_output_tokens] | add),
      total_tool_calls: ([.[].tool_calls] | add)
    }'
