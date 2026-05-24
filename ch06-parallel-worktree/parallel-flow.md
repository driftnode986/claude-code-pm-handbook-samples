# 並列実行フロー (PR 作成から worktree 削除までの 10 ステップ)

本書 6.14 の図を再掲。

```
1. PM が GitHub で Epic Issue を立てる (第 5 章 /pm:epic-sync)
   → Epic Issue #1230、Task Sub-issue #1231-#1234 が自動生成

2. PM または Claude Code が次の Task Issue を選択
   → Task Issue #1234 を着手対象に

3. claude --worktree issue-1234 を起動
   → .claude/worktrees/issue-1234/ が作られる
   → worktree-issue-1234 ブランチが自動作成
   → .worktreeinclude のファイルがコピーされる

4. worktree 内で Claude Code が Task を実装
   → Edit / Write / Bash でコード変更、テスト追加

5. git commit && git push origin worktree-issue-1234
   → リモートにブランチを push

6. gh pr create --title "..." --body "Closes #1234"
   → PR 作成、Closes #1234 で Issue 自動 close を予約

7. PR レビュー (Subagent / 人間 / CI)
   → Approve

8. gh pr merge --squash --delete-branch
   → main にマージ
   → リモートブランチ削除
   → Issue #1234 が自動 close

9. claude セッション終了
   → 変更がマージ済なので worktree 自動削除
   → または git worktree remove .claude/worktrees/issue-1234

10. 全 sub-issue が close すると Epic Issue #1230 にバッジ表示
    → PM が Epic の受入確認、手動 close
```

## ROI 計算 (本書 6.10 より)

```
削減人件費      = 削減時間 × 時給 (例: 3 時間/日 × ¥5,000 = ¥15,000/日)
追加 LLM コスト = 並列 4 × token 増 × 単価 (例: ¥800/日 程度)
ROI             = (15,000 - 800) / 800 ≈ 18 倍
```
