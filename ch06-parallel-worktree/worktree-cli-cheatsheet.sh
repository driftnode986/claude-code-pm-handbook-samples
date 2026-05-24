#!/bin/bash
# 第 6 章 6.18: git worktree と claude --worktree の操作集
# 単体で実行するのではなく、必要なコマンドを部分的に使うチートシート
set -euo pipefail

# === 作成 ===
git worktree add ../<repo>-issue-<N> -b issue-<N>      # ccpm 規約
claude --worktree issue-<N>                            # Claude Code 公式
claude --worktree "#1234"                              # PR 番号から

# === 一覧 ===
git worktree list                                      # 全 worktree (人間向け)
git worktree list --porcelain                          # スクリプト向け

# === 削除 ===
git worktree remove ../<repo>-issue-<N>                # 個別削除
git worktree prune                                     # stale なメタディレクトリ掃除

# === 内部メタの確認 (トラブル時) ===
ls -la .git/worktrees/
cat .git/worktrees/<name>/gitdir
