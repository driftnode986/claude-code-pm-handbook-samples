#!/bin/bash
# 第 5 章: GitHub Issues = SoT — 個別コマンド集
# 本書 5.5-5.11 で使う gh CLI コマンドの実行例
set -euo pipefail

# === 1. gh-sub-issue extension のインストール (5.5) ===
gh extension install yahsan2/gh-sub-issue

# === 2. 7 種類のラベルを作成 (5.6) ===
gh label create pm:epic --color 1d76db --description "Epic Issue"
gh label create pm:task --color 0e8a16 --description "Task Issue"
gh label create pm:blocked --color d93f0b --description "Blocked by dependencies"
gh label create pm:in-progress --color fbca04 --description "Currently in progress"
gh label create pm:review --color 6f42c1 --description "Waiting for PR review"
gh label create pm:done --color bfd4f2 --description "Closed and verified"
gh label create pm:stale --color ff9500 --description "Auto-marked as stale"

# === 3. ラベルを別 repo にコピー (5.7) ===
# gh label clone driftnode986/sample-app --repo driftnode986/another-app --force

# === 4. Milestone を作成 (5.10) ===
gh api repos/driftnode986/sample-app/milestones \
  --method POST \
  -f title='Sprint 2026-W21' \
  -f due_on='2026-05-25T23:59:59Z' \
  -f description='Week 21 sprint'

# === 5. Milestone 付きで Issue を作成 (5.10) ===
gh issue create \
  --title "API endpoint /api/billing/calc" \
  --body-file 1234.md \
  --milestone "Sprint 2026-W21" \
  --label "pm:task"

# === 6. Milestone の進捗を取得 (5.10) ===
gh api repos/driftnode986/sample-app/milestones/12 \
  --jq '{open: .open_issues, closed: .closed_issues, due: .due_on}'

# === 7. 子 Issue (Sub-issue) を作成 (5.5) ===
# gh sub-issue create \
#     --parent 1233 \
#     --title "API endpoint /api/billing/calc を実装する" \
#     --body-file 001.md \
#     --label "pm:task"
# ローカルファイルを Issue 番号にリネーム
# mv 001.md 1234.md

# === 8. 外部クライアントを triage 権限で追加 (5.17) ===
# gh api repos/driftnode986/sample-app/collaborators/<client-user> \
#   --method PUT \
#   -f permission=triage

# === 9. Org の Issue 関連 audit log を抽出 (5.17) ===
# gh api orgs/{org}/audit-log \
#   --jq '.[] | select(.action | startswith("issue.")) |
#         {time: .created_at, user: .actor, action: .action, repo: .repo}'
