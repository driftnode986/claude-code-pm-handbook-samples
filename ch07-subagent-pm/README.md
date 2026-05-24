# 第 7 章: Subagent で PM 業務を分担する

『Claude Code プロジェクトマネジメント』第 7 章のサンプル。7 種類の PM 専用 Subagent を `.claude/agents/` 配下に配置するだけで、Claude Code が自動委譲できる状態にします。

## 本書の該当節

- 7.5 PRD 起票 — `.claude/agents/prd-drafter.md`
- 7.6 Epic 分解 — `.claude/agents/epic-decomposer.md`
- 7.7 Standup 集計 — `.claude/agents/standup-reporter.md`
- 7.8 ブロッカー検出 — `.claude/agents/blocker-detector.md`
- 7.9 PR レビュー要約 — `.claude/agents/pr-reviewer.md`
- 7.10 リスク評価 — `.claude/agents/risk-assessor.md`
- 7.11 ステークホルダー報告書作成 — `.claude/agents/stakeholder-reporter.md`
- 7.14 汎用テンプレート — `templates/subagent-template.md`
- 7.21 章末ハンズオン — `setup.sh`

## 動作環境

- Claude Code (最新版、Subagent 機能対応)
- gh CLI 2.40 以上 (`standup-reporter` / `blocker-detector` / `pr-reviewer` / `risk-assessor` / `stakeholder-reporter` で使用)
- 自分のプロジェクトリポジトリ (Subagent はプロジェクトに紐づいて動く)

## 構成

- `.claude/agents/*.md` — 7 種類の PM 専用 Subagent 定義ファイル
- `templates/subagent-template.md` — 新規 Subagent を書く時の汎用骨格
- `setup.sh` — 自分の repo に Subagent をまとめてインストールするスクリプト

## 使い方

### 自分の repo に組み込む場合 (推奨ルート)

```bash
# 全 7 Subagent を一度に自分の repo にコピー
cd /path/to/your/repo
mkdir -p .claude/agents
cp /path/to/this-repo/ch07-subagent-pm/.claude/agents/*.md .claude/agents/

# git にコミットしてチーム共有
git add .claude/agents/
git commit -m "chore(agents): add 7 PM subagents from claude-code-pm-handbook"

# Claude Code 起動して /agents で表示確認
claude
# プロンプトに「Standup 出して」「今週の進捗まとめて」など
```

### 1 つだけ試す場合 (本書 7.21 ハンズオン)

`standup-reporter.md` だけコピーして「Standup 出して」と話しかけるのが最速。

## トピック

- 各 Subagent は `tools` を最小権限に絞っている (例: `pr-reviewer` は `gh pr view / gh pr diff` のみで、approve / merge 不可)
- `description` の最後に日本語トリガー (「Standup」「今日の進捗」「止まってるものある?」) を入れて自動委譲を安定化
- Standup / blocker-detector は Haiku で 1 回 $0.006、月 ¥30 以下
- 7 Subagent 合計の 1 日コストは約 ¥40 (PM 1 人あたり)、人間 PM 1 時間の 1/200
- 失敗パターン 4 種 (権限過多 / コンテキスト膨張 / 重複呼び出し / 沈黙) は本書 7.20 参照

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
