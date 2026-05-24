#!/bin/bash
# 第 5 章 5.18 ハンズオン: 既存 repo に SoT 運用を 30 分で実装
# 想定: cd /path/to/your/repo で実行
set -euo pipefail

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 1. gh-sub-issue extension を導入
gh extension install yahsan2/gh-sub-issue

# 2. 7 種類のラベルを作成 (本章 5.6 のコマンドをまとめて実行)
for label in \
  "pm:epic|1d76db|Epic Issue" \
  "pm:task|0e8a16|Task Issue" \
  "pm:blocked|d93f0b|Blocked by dependencies" \
  "pm:in-progress|fbca04|Currently in progress" \
  "pm:review|6f42c1|Waiting for PR review" \
  "pm:done|bfd4f2|Closed and verified" \
  "pm:stale|ff9500|Auto-marked as stale"; do
  IFS='|' read -r name color desc <<< "$label"
  gh label create "$name" --color "$color" --description "$desc" || true
done

# 3. Claude Code に Epic 同期を依頼
# (自然言語で「sync the billing-month-boundary epic to GitHub」)

# 4. GitHub Web UI で Epic Issue と Sub-issue を確認
gh issue list --label "pm:epic" --state open
gh issue list --label "pm:task" --state open

# 5. ローカルファイルが Issue 番号にリネームされたことを確認
# ls .claude/epics/billing-month-boundary/

# 6. stale.yml を追加 (本章 5.13 の YAML を .github/workflows/ に配置)
mkdir -p .github/workflows
cp "${SCRIPT_DIR}/.github/workflows/stale.yml" .github/workflows/

# 7. Issue Template 4 種を追加 (本章 5.14 + 付録 A)
mkdir -p .github/ISSUE_TEMPLATE
cp -r "${SCRIPT_DIR}/.github/ISSUE_TEMPLATE/"* .github/ISSUE_TEMPLATE/

echo "Setup 完了。git add .github/ && git commit してください。"
