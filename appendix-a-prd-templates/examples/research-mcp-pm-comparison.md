---
name: research-mcp-pm-comparison
description: Linear MCP と Jira MCP の採用検証
created: 2026-05-01
status: ready
type: research
---

# リサーチ PRD: PM ツール MCP 採用検証

## リサーチクエスチョン

GitHub Issues を SoT とした上で、表示用 PM ツールとして Linear と Jira のどちらが当社の運用に適合するか。

## 仮説

- 仮説 1: 4-6 人チームでは Linear の方が UI と運用負荷の面で適合する
- 仮説 2: クライアント案件 (複数チーム共用) では Jira の柔軟な権限制御が必要

## 検証方法

1. Linear MCP / Jira MCP を 1 つずつチームの GitHub サンプル repo に接続
2. 同一 Issue を双方向同期させ、Linear と Jira それぞれで運用感を確認
3. チームメンバー 5 名にアンケート (UI 満足度 / 同期遅延 / 設定難易度の 3 観点で 5 段階評価)

## 期間

- 開始: 2026-05-10
- 終了予定: 2026-05-31 (3 週間)
- 投入工数: 桜井 (TL) 0.5 人日 × 15 日 = 7.5 人日

## 成果物

- 比較レポート (Markdown 形式、20-30 ページ目安)
- 推奨案の提案書 (1 ページ、社内向け)
- 検証用 MCP 設定ファイル (`samples/mcp-comparison/`)

## Go/No-Go 判定基準

- Linear 採用条件: アンケート平均 4.0 以上 + 同期遅延 5 秒以内
- Jira 採用条件: アンケート平均 3.5 以上 + クライアント要望ありの場合に限定採用
- 両者不採用条件: どちらもアンケート平均 3.5 未満 (この場合は GitHub Projects のみで運用継続)
- 判定保留条件: 評価が拮抗した場合、Notion MCP も追加検証 (1 週間延長)

## レビュー欄

- レビュアー: 田崎健介 (EM)
- レビュー日: 2026-05-03
- コメント: 評価基準にコストの観点も追加してほしい。Linear / Jira の年額ライセンス費用も判定材料に
