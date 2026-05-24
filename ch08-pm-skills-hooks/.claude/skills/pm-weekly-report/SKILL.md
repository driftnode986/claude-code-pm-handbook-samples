---
name: pm-weekly-report
description: Generates the weekly PM report from GitHub Issues and PRs. Use when the user asks for a weekly status, sprint review prep, or wants to share progress with stakeholders.
allowed-tools: Bash(gh:*) Read Write
model: sonnet
---

## 週次レポート生成手順

1. `gh issue list --milestone "Sprint $WEEK" --state all --json number,title,state,labels` で sprint Issue を取得
2. `gh pr list --search "merged:>=$LAST_FRIDAY" --json number,title,mergedAt` で今週マージ PR を取得
3. `references/weekly-template.md` のテンプレを埋めて `reports/weekly-$DATE.md` に保存
4. ステークホルダー (PM / EM / CTO) 向けの要約を冒頭 3 行に追加
5. 完了したら保存先パスをユーザーに返し、Slack 投稿の確認を求める
