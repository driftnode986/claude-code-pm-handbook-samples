#!/bin/bash
# 第 5 章 5.16: gh CLI + jq で進捗集計
# まず issues.json を取得してから集計クエリを流す
set -euo pipefail

# 集計対象の Issue を JSON で一括取得
gh issue list \
  --state all \
  --limit 1000 \
  --json number,title,state,labels,assignees,createdAt,closedAt \
  > issues.json

# === 過去 30 日に close された pm:task の件数 ===
jq '[.[] | select(.state == "CLOSED" and
  .closedAt > "2026-04-24T00:00:00Z" and
  any(.labels[]; .name == "pm:task"))] | length' issues.json

# === 担当者別の open Task 数 ===
jq '[.[] | select(.state == "OPEN")] |
  group_by(.assignees[0].login) |
  map({assignee: .[0].assignees[0].login, count: length})' issues.json

# === 平均リードタイム (open → close の日数) ===
jq '[.[] | select(.state == "CLOSED") |
  {lead_days: (((.closedAt | fromdate) - (.createdAt | fromdate)) / 86400)}] |
  (map(.lead_days) | add / length)' issues.json
