# claude-code-pm-handbook-samples

『Claude Code プロジェクトマネジメント — チーム開発の進捗・タスク・仕様を AI に任せる実践ガイド』(牧野 誠) のサンプルコード集。

書籍内のすべての YAML / JSON / Bash / Markdown コード片はこのリポジトリで動作確認できます。各章ディレクトリの `README.md` に沿って読み進めてください。

## 動作環境

- Claude Code (本書執筆時点の最新版)
- ccpm (automazeio/ccpm, MIT License) — 第 3 章以降で使用
- gh CLI 2.40 以上 — 第 5 章以降で使用
- GitHub アカウント (Issues / Actions / API 利用)
- Git 2.40 以上 (worktree.baseRef を使うため、第 6 章)
- jq 1.6 以上 — 第 8 章の Hook スクリプトで使用

## 構成

各章は独立したディレクトリです。本書の章番号と 1:1 で対応します。

```
ch03-ccpm-intro/           第3章  ccpm 入門
ch04-prd-epic-task/        第4章  PRD から Epic と Task へ
ch05-github-issues-sot/    第5章  GitHub Issues = Source of Truth
ch06-parallel-worktree/    第6章  並列 worktree
ch07-subagent-pm/          第7章  Subagent で PM 業務を分担
ch08-pm-skills-hooks/      第8章  PM Skills と Hooks
ch09-pm-mcp-integration/   第9章  PM 業務に効く MCP サーバー連携
ch10-roi-governance/       第10章 ROI 測定とガバナンス
appendix-a-prd-templates/  付録A  PRD テンプレ集 (4 種類)
```

第 1 章・第 2 章・序章・巻末コラム・奥付はコードを含まないため、ディレクトリは用意していません。

## 使い方

サンプルコードは大きく 2 つに分かれます。

**A. 自分の repo に組み込むもの** (Ch5 stale workflow / Ch8 Hooks / Ch9 MCP 設定など)
  - 各章 README の「組み込み手順」に従って、対象ファイルを自分のプロジェクトの該当パスに配置します。

**B. 単独で動作確認するもの** (Ch3 ccpm コマンド例 / Ch6 worktree 操作 / Ch7 Subagent 起動など)
  - 各章ディレクトリで指定の手順を実行すれば動作確認できます。

章ごとの詳しい構成・実行方法は各ディレクトリの `README.md` を参照してください。

## ccpm のセットアップ

第 3 章以降のサンプルは ccpm (automazeio/ccpm) に依存します。本書のプロジェクトに ccpm を導入するには、公式 README に従ってください。

- ccpm 本家: https://github.com/automazeio/ccpm

## 書籍の購入

書籍版 (Kindle / ペーパーバック) は Amazon にて発売中です。出版後に下記 URL を更新します。

- Amazon: https://www.amazon.co.jp/dp/(ASIN 出版後追記)

## ライセンス

MIT License ([LICENSE](./LICENSE) 参照)

著者: 牧野 誠
