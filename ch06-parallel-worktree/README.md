# 第 6 章: 並列 worktree

『Claude Code プロジェクトマネジメント』第 6 章のサンプル。`claude --worktree` で複数 Issue を物理的に分離して並列実行する仕組み。

## 本書の該当節

- 6.4 `git worktree` の基本 — `worktree-cli-cheatsheet.sh`
- 6.7 `.claude/settings.json` の `worktree.baseRef` 設定 — `.claude/settings.json`
- 6.10 `.worktreeinclude` で secrets をコピー対象に — `.worktreeinclude`
- 6.13 並列実行で触られたファイルを集計 — `find-overlapping-files.sh`
- 6.14 PR 作成から worktree 削除までの 10 ステップフロー — `parallel-flow.md`
- 6.15 セッション終了時の token ログ Hook — `.claude/hooks/post-session-summary.sh`
- 6.16 Subagent + worktree で大規模リファクタリングを試す — `.claude/agents/refactor-experimenter.md`
- 6.18 worktree が散らかった時のクリーンアップ — `worktree-cleanup.sh`

## 動作環境

- Claude Code (`--worktree` フラグ対応版)
- Git 2.40 以上 (`worktree.baseRef` を使うため)
- ccpm 導入済 (Epic Issue → Sub-issue → worktree の流れに従う場合)

## 構成

- `.claude/settings.json` — `worktree.baseRef: "head"` 設定
- `.claude/hooks/post-session-summary.sh` — セッション終了時に token 使用量を記録
- `.claude/agents/refactor-experimenter.md` — `isolation: worktree` の Subagent 例
- `.worktreeinclude` — worktree にコピーすべき secrets ファイル一覧
- `worktree-cli-cheatsheet.sh` — `git worktree` と `claude --worktree` の操作集
- `find-overlapping-files.sh` — 複数 worktree が同じファイルを触っていないかチェック
- `worktree-cleanup.sh` — 不要 worktree の一括削除
- `parallel-flow.md` — PR 作成から worktree 削除までの 10 ステップフロー

## 使い方

### 自分の repo に組み込む場合

```bash
# .claude/settings.json と .worktreeinclude を自分の repo にコピー
cp .claude/settings.json /your-project/.claude/settings.json
cp .worktreeinclude /your-project/.worktreeinclude

# Hook を有効化
mkdir -p /your-project/.claude/hooks
cp .claude/hooks/post-session-summary.sh /your-project/.claude/hooks/
chmod +x /your-project/.claude/hooks/post-session-summary.sh
```

### 単独で動作確認する場合

```bash
# 既存 repo で 1 つの Issue を worktree で動かしてみる
cd /your-project
claude --worktree issue-1234
# Claude Code が .claude/worktrees/issue-1234/ で起動
```

## トピック

- 1 Issue = 1 worktree = 1 ブランチ で物理的に作業を分離
- `claude --worktree "#1234"` で PR 番号からも起動可
- `.worktreeinclude` の secrets は git 管理外なので worktree 作成時に明示コピー
- 衝突しがちなのは migration ファイル / lock file / shared config (`find-overlapping-files.sh` で事前検出)
- セッション終了で変更がマージ済なら worktree 自動削除

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
