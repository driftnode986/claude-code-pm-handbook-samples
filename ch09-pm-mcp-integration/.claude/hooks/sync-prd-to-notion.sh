#!/bin/bash
# .claude/hooks/sync-prd-to-notion.sh
# 第 9 章 9.10: PRD 編集時に Notion へ自動同期 (PostToolUse Hook)

PRD_FILE=$(jq -r '.tool_input.file_path' <&0)

claude --headless -p "$PRD_FILE の内容を Notion MCP の 'PRD' データベースに同期してください。既存ページがあれば更新、なければ新規作成。タイトルは PRD の H1 を使ってください。" \
  --allowedTools "Read" "mcp__notion__*"
