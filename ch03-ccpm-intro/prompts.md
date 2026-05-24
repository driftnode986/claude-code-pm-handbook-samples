# 各 Phase で Claude Code に投げるプロンプト

本書 3.5-3.9 で使うプロンプトのテンプレ集。`claude` 起動後、対話に貼り付けて使う。

## Phase 0: ccpm の初期化

```
ccpm を初期化してください
```

`.claude/` 配下の初期ディレクトリと設定ファイルが生成される。

## Phase 1: Brainstorm

```
新しい機能を作りたいです。ユーザーへのメール通知機能を実装したい
```

Claude Code が要件を深掘りする質問を返すので、対話で答える。
このフェーズの成果物はファイルではなくチャット履歴。

## Phase 2: Document

```
ここまでの内容を PRD にしてください
```

`.claude/prds/<feature-name>.md` が生成される。

## Phase 3: Plan

```
PRD を Epic に分解して、Task まで切り出してください
```

`.claude/epics/<feature-name>/epic.md` + `001.md` 〜 `00N.md` が生成される。

## Phase 4: Execute

```
Epic を GitHub に同期してください
```

`gh-sub-issue` 拡張経由で親 Issue + 子 Issue が作成され、ローカルファイル名が
`001.md` → `{issue-id}.md` (例: `1234.md`) にリネームされる。

```
Issue 1234 を始めてください
```

ccpm が worktree を作成して、その中で Task を進める。

## Phase 5: Track

```
standup
```

`standup.sh` が即座に「昨日完了 / 今日着手 / ブロッカー」を返す (LLM 呼び出しなし)。

## その他の Track コマンド

```
status        # プロジェクト全体の進捗ダッシュボード
blocked       # ブロックされている Task の一覧
in-progress   # 進行中の Task の一覧
search <keyword>  # PRD/Epic/Task の全文検索
validate      # PRD と Issue と Code の整合性検証
```
