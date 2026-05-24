# 第 9 章: PM 業務に効く MCP サーバー連携 — Linear / Jira / Notion / Backlog

『Claude Code プロジェクトマネジメント』第 9 章のサンプル。PM 業務でよく使う 4 つの SaaS と Claude Code を MCP 経由で繋ぐ設定とワークフロー。

## 本書の該当節

- 9.2 MCP サーバーの基本コマンド — `commands.sh` (Section 1)
- 9.3 Linear MCP 設定 — `mcp-configs/linear.json`
- 9.4 GitHub Issues ↔ Linear 双方向同期 — `.github/workflows/sync-linear-on-merge.yml` + `.github/workflows/sync-github-from-linear.yml`
- 9.5 Sprint / Cycle マッピング — `cycles.yml`
- 9.7 Atlassian MCP (Jira / Confluence) 設定 — `commands.sh` (Section 2)
- 9.10 Notion MCP 設定 + PRD 自動同期 Hook — `mcp-configs/notion.json` + `.claude/hooks/sync-prd-to-notion.sh` + `.claude/settings.json`
- 9.12 Backlog MCP 設定 (stdio) — `mcp-configs/backlog.json` + `.env.example`
- 9.15 secrets 漏洩防止 Hook — `.claude/settings.json` (PreToolUse)

## 動作環境

- Claude Code (`claude mcp` サブコマンド対応版)
- 各 SaaS のアカウント (Linear / Atlassian / Notion / Backlog のいずれか)
- Backlog のみ API Key 必要 (他は OAuth)
- Node.js (Backlog の stdio MCP `backlog-mcp-server` を npx で起動)

## 構成

- `commands.sh` — `claude mcp add` のコマンド集 (Linear / Atlassian / Notion / Backlog)
- `mcp-configs/linear.json` — Linear MCP の設定例
- `mcp-configs/notion.json` — Notion MCP の設定例
- `mcp-configs/backlog.json` — Backlog MCP の設定例 (stdio + env vars)
- `cycles.yml` — Linear Cycle と GitHub Milestone のマッピング
- `.env.example` — Backlog 用環境変数のテンプレ
- `.github/workflows/sync-linear-on-merge.yml` — PR マージで Linear Issue を Done に
- `.github/workflows/sync-github-from-linear.yml` — Linear Issue 作成で GitHub Issue を起こす
- `.claude/hooks/sync-prd-to-notion.sh` — PRD 編集で Notion に自動同期
- `.claude/settings.json` — Notion 同期 Hook + secrets 漏洩防止 Hook を統合

## 使い方

### 1. MCP サーバーを追加 (本書 9.3 / 9.7 / 9.10 / 9.12)

```bash
# Linear (OAuth)
claude mcp add --transport http linear https://mcp.linear.app/mcp

# Atlassian (Jira / Confluence、OAuth)
claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/mcp

# Notion (OAuth)
claude mcp add --transport http notion https://mcp.notion.com/mcp

# Backlog (API Key、stdio)
cp .env.example .claude/.env
# .claude/.env の BACKLOG_DOMAIN と BACKLOG_API_KEY を埋める
claude mcp add --transport stdio backlog \
  -e BACKLOG_DOMAIN=$BACKLOG_DOMAIN \
  -e BACKLOG_API_KEY=$BACKLOG_API_KEY \
  -- npx -y backlog-mcp-server
```

### 2. 接続確認

```bash
claude mcp list
claude mcp get linear
```

### 3. 動作確認 (本書 9.3 / 9.8 / 9.13)

Claude Code 起動後、自然言語で:

- 「Linear で今 sprint の自分の Issue を取得して」
- 「project = 'ENG' AND status = 'In Progress' AND assignee = currentUser() の Jira Issue を JQL で取得」
- 「Backlog の最近 7 日間に更新された課題を 5 件取得」

### 4. 双方向同期を有効化 (任意)

- GitHub Actions の YAML 2 本を `.github/workflows/` にコピー
- リポジトリ Secrets に `ANTHROPIC_API_KEY` / `LINEAR_API_KEY` / `GH_TOKEN` 設定
- Linear 側で webhook を設定して `repository_dispatch` を発火

## トピック

- HTTP MCP (Linear / Atlassian / Notion) は OAuth で API Key 不要、最小設定
- stdio MCP (Backlog) は env vars 経由で API Key を渡す、`.env` は git commit 禁止
- `.claude/.env` を `.gitignore` に必ず追加、PreToolUse Hook で commit を物理ブロック
- 出力が大きい時は `MAX_MCP_OUTPUT_TOKENS=50000 claude` で引き上げ

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
