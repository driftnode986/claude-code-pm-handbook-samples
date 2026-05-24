#!/bin/bash
# 第 7 章 7.21 ハンズオン: 全 7 PM Subagent を自分の repo にインストール
# 想定: cd /path/to/your/repo で実行
set -euo pipefail

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

mkdir -p .claude/agents
cp "${SCRIPT_DIR}/.claude/agents/"*.md .claude/agents/

echo "7 Subagents installed:"
ls .claude/agents/

echo ""
echo "次のステップ:"
echo "1. git add .claude/agents/ && git commit -m 'chore(agents): add PM subagents'"
echo "2. claude を起動して /agents で Library タブを確認"
echo "3. 「Standup 出して」と入力して standup-reporter が動くか確認"
