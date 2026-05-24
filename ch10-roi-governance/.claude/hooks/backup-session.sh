#!/usr/bin/env bash
# .claude/hooks/backup-session.sh
# SessionEnd 時に jsonl ログを S3 にアップロード

SESSION_DIR="$HOME/.claude/projects/$(basename $CLAUDE_PROJECT_DIR)"
DATE=$(date +%Y-%m-%d)

aws s3 sync "$SESSION_DIR" \
  "s3://my-org-claude-audit/$DATE/$(whoami)/" \
  --storage-class STANDARD_IA \
  --metadata "uploaded-at=$(date -Iseconds)"
