# 第 4 章: PRD から Epic と Task へ

『Claude Code プロジェクトマネジメント』第 4 章のサンプル。通知システム改修を題材に PRD → Epic 3 つ → Task 15 個の完全分解例を収録。

## 本書の該当節

- 4.6 Epic ファイル frontmatter — `.claude/epics/notification-system/epic.md`
- 4.10 Task ファイル frontmatter (depends_on / parallel / conflicts_with) — `.claude/epics/notification-system/004.md`
- 4.18 分解の全体マップ (PRD → Epic 3 → Task 15) — `decomposition-map.md`

## 動作環境

- ccpm (`.claude/epics/<name>/` の配置規約に従う)
- 不要: 動作確認には Claude Code 起動も Git も不要、Markdown を読むだけ

## 構成

- `.claude/epics/notification-system/epic.md` — Epic A「通知データモデル + 配信キュー基盤」
- `.claude/epics/notification-system/004.md` — Task 「メール経路の Worker 実装」
- `decomposition-map.md` — PRD → Epic 3 → Task 15 の全体マップ (mermaid)

## 使い方

### 自分の repo に組み込む場合

このディレクトリの `.claude/epics/notification-system/` をそのまま自分のプロジェクトの `.claude/epics/` 配下にコピーすれば、ccpm の `/pm:epic-sync` で GitHub Issues に同期できます。

```bash
cp -r .claude/epics/notification-system /your-project/.claude/epics/
cd /your-project
# Claude Code で
# 「notification-system Epic を GitHub に同期して」
```

### 単独で動作確認する場合

frontmatter + Markdown 本文の構造を読むだけ。テキストエディタで開いて、本書 4.6 / 4.10 と対応させて読む。

## トピック

- Epic は PRD と Task の中間レイヤー、1 PRD = 1-3 Epic、1 Epic = 1-2 sprints
- Task の `depends_on` で順序、`parallel: true` で並列実行可、`conflicts_with` で同時編集禁止
- Effort Estimate は XS / S / M / L / XL の 5 段階、上限 8 時間で粒度を揃える
- 「Out-of-scope を必ず書く」を Epic / Task 両方で徹底

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
