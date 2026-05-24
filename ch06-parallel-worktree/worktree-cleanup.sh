#!/bin/bash
# 第 6 章 6.18: worktree が散らかった時のクリーンアップ
# 自分の main checkout 以外の全 worktree を強制削除する
# 注意: 未コミットの worktree も消えるので、git status で確認してから実行
set -euo pipefail

# 全 worktree を確認
git worktree list

# 不要 worktree を全削除 (慎重に)
git worktree list --porcelain | grep '^worktree ' | grep -v "^worktree $(pwd)$" | \
  cut -d' ' -f2 | xargs -I {} git worktree remove --force {}

# stale なメタディレクトリも掃除
git worktree prune

# 状態確認
git worktree list   # 自分の main checkout だけになるはず
