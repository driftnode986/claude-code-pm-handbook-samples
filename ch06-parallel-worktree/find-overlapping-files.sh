#!/bin/bash
# 第 6 章 6.13: 全 worktree が touch しているファイル一覧を集約
# 同じファイルが複数 worktree で編集されていたら衝突リスク
set -euo pipefail

for wt in $(git worktree list --porcelain | grep '^worktree ' | cut -d' ' -f2); do
  cd "$wt"
  git diff main --name-only | while read f; do
    echo "$f|$wt"
  done
done | sort | awk -F'|' '{print $1}' | uniq -c | sort -rn | head -20
