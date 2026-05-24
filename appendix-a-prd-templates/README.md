# 付録 A: PRD テンプレ集

『Claude Code プロジェクトマネジメント』付録 A のサンプル。新機能 / 改修 / バグ修正 / 調査 の 4 種類の PRD テンプレートと、それぞれの記入例。

## 本書の該当節

- A.1 新機能テンプレ — `templates/feat.md` / 記入例 `examples/feat-internal-notify.md`
- A.2 改修テンプレ — `templates/improve.md` / 記入例 `examples/improve-notify-retry.md`
- A.3 バグ修正テンプレ — `templates/bugfix.md` / 記入例 `examples/bugfix-slack-duplicate.md`
- A.4 調査テンプレ — `templates/research.md` / 記入例 `examples/research-mcp-pm-comparison.md`

## 動作環境

- 不要 (Markdown を読むだけ)
- ccpm の `.claude/prds/` 配下に置くことを想定

## 構成

```
templates/
├── feat.md                          # 新機能 PRD テンプレ
├── improve.md                       # 改修 PRD テンプレ
├── bugfix.md                        # バグ修正 PRD テンプレ
└── research.md                      # 調査 PRD テンプレ

examples/
├── feat-internal-notify.md          # 社内通知システム (本書 A.1 記入例)
├── improve-notify-retry.md          # 通知配信リトライ (本書 A.2 記入例)
├── bugfix-slack-duplicate.md        # Slack 重複送信 (本書 A.3 記入例)
└── research-mcp-pm-comparison.md    # Linear vs Jira MCP 比較 (本書 A.4 記入例)
```

## 使い方

### 自分の repo に組み込む場合

```bash
# ccpm 配下に PRD ディレクトリを作成
mkdir -p .claude/prds

# 新しい PRD を書き始める時、対応するテンプレをコピー
cp /path/to/this-repo/appendix-a-prd-templates/templates/feat.md \
   .claude/prds/feat-<your-feature>.md

# <slug> や <一行で...> 等のプレースホルダを埋める
```

### Issue Template と連動させる場合 (本書 5.14)

第 5 章サンプルの `.github/ISSUE_TEMPLATE/{bug,research}.yml` と組み合わせると、
GitHub Issue 起票時のフォームと PRD テンプレが対応します。

## トピック

- **Why と What と Out-of-scope を必ず分けて書く**
- Success Criteria は数値で書く (「使いやすくする」ではなく「初回ログインから 30 秒以内」)
- バグ修正 PRD は「根本原因仮説」を 3 つ並べて確度を明示
- 調査 PRD は「期間上限」と「完了条件」を必ず置き、開放系の調査を防ぐ
- ファイル名は `feat-<slug>` / `improve-<slug>` / `bugfix-<slug>` / `research-<slug>` で統一

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
