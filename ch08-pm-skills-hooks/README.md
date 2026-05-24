# 第 8 章: PM Skills と Hooks — 自動化で MTG を消す

『Claude Code プロジェクトマネジメント』第 8 章のサンプル。Skills (再利用可能な手順) と Hooks (イベント駆動の自動化) で PM 業務の MTG を 50% 削減する仕組み。

## 本書の該当節

- 8.4 Skills の例: 週次レポート — `.claude/skills/pm-weekly-report/SKILL.md`
- 8.6 PR 作成時に Issue を `status:in-review` に自動同期 — `.claude/hooks/sync-issue-status.sh` + `.claude/settings.json` (PostToolUse)
- 8.8 SessionStart で「昨日の続き」を自動表示 — `.claude/hooks/load-yesterday.sh` + `.claude/settings.json` (SessionStart)
- 8.10 Stop で Standup を Slack に投稿 — `.claude/hooks/post-standup.sh` (テンプレ) + `.claude/settings.json` (Stop)
- 8.11 GitHub Actions で平日朝に自動 Standup — `.github/workflows/daily-standup.yml`
- 8.12 Edit / Write を全部監査ログに記録 — `.claude/settings.json` (PostToolUse Edit|Write)
- 8.13 Issue close 前に PRD 完了条件チェック — `.claude/hooks/check-prd-done.sh` + `.claude/settings.json` (PreToolUse)

## 動作環境

- Claude Code (最新版、Hooks 機能対応)
- gh CLI 2.40 以上
- jq 1.6 以上 (Hook スクリプトで JSON 解析に使用)
- Bash 4 以上 (`set -euo pipefail` で `pipefail` を使うため)

## 構成

- `.claude/settings.json` — 全 Hook 設定をまとめた 1 ファイル (本書 8.6-8.13)
- `.claude/hooks/sync-issue-status.sh` — PR 作成時に Issue 同期 (fail-open)
- `.claude/hooks/load-yesterday.sh` — SessionStart で昨日の文脈を読み込む
- `.claude/hooks/check-prd-done.sh` — Issue close 前に PRD 完了確認 (fail-close、テンプレ)
- `.claude/skills/pm-weekly-report/SKILL.md` — 週次レポート生成 Skill
- `.github/workflows/daily-standup.yml` — 平日朝の自動 Standup を Slack 投稿

## 使い方

### 自分の repo に組み込む場合 (推奨ルート)

```bash
# .claude/ 一式を自分の repo にコピー
cp -r .claude /path/to/your/repo/

# Hook スクリプトに実行権限
chmod +x /path/to/your/repo/.claude/hooks/*.sh

# Claude Code を起動 → Hooks 自動有効化
cd /path/to/your/repo
claude
```

GitHub Actions で Standup 自動投稿したい場合は `.github/workflows/daily-standup.yml` も自分の repo にコピーし、リポジトリの Secrets に `ANTHROPIC_API_KEY` / `SLACK_WEBHOOK` を設定。

### 設計上の重要ポイント

- **fail-open vs fail-close** — `sync-issue-status.sh` は失敗してもブロックしない (`|| true` で fail-open)、`check-prd-done.sh` は失敗時に Issue close をブロック (fail-close)
- **`if` 条件** — `PostToolUse` の `matcher` で Bash 全般に絞った上で、`if: "Bash(gh pr create *)"` で特定サブコマンドのみに発火させる (オーバーヘッド最小化)
- **監査ログ** — Edit / Write は全件 jsonl で記録、後で grep / jq で監査可能

## トピック

- Hooks = Claude の判断に依存しない決定論的自動化、「忘れる」がない
- Skill = 再利用可能な手順書、`allowed-tools` で権限を絞れる
- Standup を GitHub Actions で Claude Code headless モード経由で投稿
- PostToolUse で副作用 (Issue 更新等)、PreToolUse でゲート (close 前チェック等)、Stop で後処理 (Standup 投稿等)

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
