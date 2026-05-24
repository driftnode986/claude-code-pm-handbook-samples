#!/bin/bash
# 第 3 章: ccpm 入門 — セットアップコマンド集
# 本書 3.16 ハンズオン「ccpm を 10 分で動かす」と同等
set -euo pipefail

# 1) ccpm を ~/tools/ccpm に clone
git clone https://github.com/automazeio/ccpm.git ~/tools/ccpm

# 2) 現在のプロジェクトの .claude/skills/ に symlink で配置
cd /path/to/your/project   # ← 自分のプロジェクトパスに置き換える
mkdir -p .claude/skills/
ln -s ~/tools/ccpm/skill/ccpm .claude/skills/ccpm

# 3) GitHub CLI の sub-issue 拡張をインストール (Phase 4 同期で使用)
gh extension install yahsan2/gh-sub-issue

echo "ccpm セットアップ完了。Claude Code を起動して 'ccpm を初期化してください' と入力してください。"
