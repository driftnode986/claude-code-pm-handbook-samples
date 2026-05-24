#!/bin/bash
# 第 9 章: PM 業務に効く MCP サーバー連携 — コマンド集
# 必要な MCP サーバーだけを選んで実行する
set -euo pipefail

# === 1. Linear MCP (OAuth、本書 9.3) ===
claude mcp add --transport http linear https://mcp.linear.app/mcp

# === 2. Atlassian MCP (Jira / Confluence、OAuth、本書 9.7) ===
claude mcp add --transport http atlassian https://mcp.atlassian.com/v1/mcp

# === 3. Notion MCP (OAuth、本書 9.10) ===
claude mcp add --transport http notion https://mcp.notion.com/mcp

# === 4. Backlog MCP (API Key、stdio、本書 9.12) ===
# 事前に .env.example をコピーして .claude/.env を作成し、API Key を埋める
# source .claude/.env
claude mcp add --transport stdio backlog \
  -e BACKLOG_DOMAIN=mycompany.backlog.com \
  -e BACKLOG_API_KEY=$BACKLOG_API_KEY \
  -- npx -y backlog-mcp-server

# === 接続確認 ===
claude mcp list
claude mcp get linear

# === 大きな出力を扱う時 (本書 9.16) ===
# export MAX_MCP_OUTPUT_TOKENS=50000
# claude
