# 第 5 章: GitHub Issues = Source of Truth

『Claude Code プロジェクトマネジメント』第 5 章のサンプル。GitHub Issues をチームの SoT として運用するための GitHub Actions / Issue Template / gh CLI コマンド集。

## 本書の該当節

- 5.6 7 種類のラベル設計 — `commands.sh` (Section 2)
- 5.10 Milestone でスプリント可視化 — `commands.sh` (Section 4)
- 5.13 Stale Issue 自動 close — `.github/workflows/stale.yml`
- 5.14 Issue Template 4 種類 — `.github/ISSUE_TEMPLATE/*.yml`
- 5.16 進捗集計の gh CLI + jq one-liner — `analytics.sh`
- 5.18 ハンズオン: 既存 repo に SoT を 30 分で実装 — `setup.sh`

## 動作環境

- gh CLI 2.40 以上
- gh-sub-issue extension (`gh extension install yahsan2/gh-sub-issue`)
- GitHub アカウント + 対象 repo の write 権限
- jq 1.6 以上 (`analytics.sh` で使用)

## 構成

- `.github/workflows/stale.yml` — Stale Issue 自動 close (60 日 stale + 14 日 close)
- `.github/ISSUE_TEMPLATE/bug.yml` — バグ報告 Issue Form (再現手順 / 期待 / 実際 / 環境)
- `setup.sh` — 既存 repo に SoT 運用を 30 分で導入する全手順
- `commands.sh` — Sub-issue 作成、ラベル作成、Milestone 作成等の gh CLI コマンド集
- `analytics.sh` — `gh issue list --json` + jq で集計する例 (close 数 / 担当者別 / リードタイム)

## 使い方

### 自分の repo に組み込む場合 (推奨ルート、本書 5.18 ハンズオン)

```bash
# 1. 既存 repo に移動
cd /path/to/your/repo

# 2. setup.sh を実行 (gh-sub-issue + 7 ラベル + workflow + Issue Template が一気に入る)
bash /path/to/this-repo/ch05-github-issues-sot/setup.sh

# 3. 動作確認
gh issue list --label "pm:epic"
```

### 単独で動作確認する場合

`commands.sh` の各コマンドを repo 内で 1 つずつ実行する (本書 5.5-5.7 の手順)。

## トピック

- gh-sub-issue で親 Epic + 子 Task の階層を作る
- 7 種類のラベル (pm:epic / pm:task / pm:blocked / pm:in-progress / pm:review / pm:done / pm:stale)
- Milestone でスプリントを区切り、`due_on` で締切を可視化
- Stale Issue は 60 日放置で `pm:stale`、14 日コメントなしで自動 close
- Issue Forms YAML (Issue Template の新形式) で必須フィールドを強制
- 外部クライアントの参加権限は `triage` まで (write を出さない設計)

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
