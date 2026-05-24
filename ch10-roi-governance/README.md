# 第 10 章: ROI 測定とガバナンス

『Claude Code プロジェクトマネジメント』第 10 章のサンプル。ROI を継続測定し、AI 生成コードの品質保証とコスト管理を仕組み化する。

## 本書の該当節

- 10.3 月次トークン集計 — `scripts/aggregate-claude-logs.sh`
- 10.4 PostToolUse Hook で使用量を記録 — `.claude/settings.json` (PostToolUse)
- 10.6 secrets 読み取り禁止の permissions 設定 — `.claude/settings.json` (permissions.deny / ask)
- 10.7 SessionEnd で session ログを S3 にバックアップ — `.claude/hooks/backup-session.sh`
- 10.8 branch protection 設定 — `.github/settings.yml`
- 10.9 PR テンプレで AI 生成を申告 — `.github/pull_request_template.md`
- 10.10 月次閾値超過で Slack 通知 — `.claude/hooks/track-tokens.sh`

## 動作環境

- Claude Code (Hooks 機能対応版)
- jq 1.6 以上
- sqlite3 (`track-tokens.sh` で使用)
- AWS CLI (`backup-session.sh` で S3 アップロード、任意)
- Probot GitHub Settings (`.github/settings.yml` を読み込ませる場合)

## 構成

- `.claude/settings.json` — permissions (secrets deny + git push ask) + PostToolUse (使用量記録)
- `.claude/hooks/track-tokens.sh` — トークン使用量を SQLite に蓄積、月次閾値超過で Slack 通知
- `.claude/hooks/backup-session.sh` — SessionEnd で jsonl ログを S3 にアップロード
- `scripts/aggregate-claude-logs.sh` — 今月のセッション数 + 総トークン数を集計
- `.github/settings.yml` — branch protection 設定 (Probot Settings 用)
- `.github/pull_request_template.md` — AI 生成申告欄付き PR テンプレ

## 使い方

### 自分の repo に組み込む場合

```bash
cp -r .claude /path/to/your/repo/
cp -r .github /path/to/your/repo/
cp scripts/aggregate-claude-logs.sh /path/to/your/repo/scripts/
chmod +x /path/to/your/repo/.claude/hooks/*.sh

# SQLite の初期化 (初回のみ)
sqlite3 ~/.claude/usage.db "CREATE TABLE IF NOT EXISTS usage (
  month TEXT, user TEXT, input_tokens INTEGER, output_tokens INTEGER
);"

# 月次集計 (毎月 1 日に手動 or cron で)
bash scripts/aggregate-claude-logs.sh
```

### Slack 通知を有効化する場合

`.claude/hooks/track-tokens.sh` の `SLACK_WEBHOOK_URL` を環境変数で設定。閾値は `THRESHOLD_USD=200` を編集。

## トピック

- ROI = (削減工数 × 人件費単価 − 導入コスト) / 導入コスト × 100
- secrets は permissions.deny で物理ブロック、git push は permissions.ask で人間ゲート
- AI 生成コードは PR テンプレで自己申告、branch protection で必ず 1 レビュー
- セッションログ jsonl は監査証跡として S3 (STANDARD_IA) に保管
- 月次トークンコストが閾値超過したら Slack で先回り通知

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
