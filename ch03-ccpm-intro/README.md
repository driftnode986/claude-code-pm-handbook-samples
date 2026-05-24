# 第 3 章: ccpm 入門

『Claude Code プロジェクトマネジメント』第 3 章のサンプル。ccpm (automazeio/ccpm) を導入して 5-Phase Discipline を回す最小手順を再現します。

## 本書の該当節

- 3.16 ハンズオン: ccpm を 10 分で動かす — `commands.sh`
- 3.5-3.9 各 Phase で Claude Code に投げるプロンプト — `prompts.md`
- 3.11 ccpm 導入後の `.claude/` ディレクトリ構造 — README 末尾の構成図

## 動作環境

- Claude Code (最新版)
- gh CLI 2.40 以上
- GitHub アカウント
- ccpm 本家 (`git clone https://github.com/automazeio/ccpm.git ~/tools/ccpm` 済)

## 構成

- `commands.sh` — ccpm セットアップとハンズオンで使う bash コマンド集
- `prompts.md` — 各 Phase で Claude Code に投げるプロンプトのテンプレ

## 使い方

### 単独で動作確認する場合

```bash
# 新規プロジェクトを切って試す (本書 3.16 ハンズオンと同等)
mkdir ccpm-test && cd ccpm-test
bash ../commands.sh   # ccpm clone + symlink + gh-sub-issue インストール
claude                # Claude Code を起動
# 起動後、prompts.md の Phase 1-5 を順に投入
```

### 自分の repo に組み込む場合

`commands.sh` の最後 2 行 (ccpm clone + symlink + gh-sub-issue) を自分のプロジェクトで実行すれば、`.claude/skills/ccpm` 経由で ccpm が有効になります。

## トピック

- ccpm = Claude Code + GitHub Issues + Git worktree を統合する Skill パッケージ
- 5-Phase Discipline: Brainstorm / Document / Plan / Execute / Track
- 14 個の bash スクリプトは決定論的で LLM を呼ばないため応答が秒未満
- 各 Phase の成果物がファイル化されるため git 履歴で全工程を追跡できる

## ccpm の `.claude/` 構造 (PRD 着手後)

```
.claude/
├── prds/
│   ├── billing-month-boundary.md
│   └── ... (PRD ファイル群)
└── epics/
    ├── billing-month-boundary/
    │   ├── epic.md
    │   ├── 1234.md
    │   ├── 1235.md
    │   ├── 1234-analysis.md
    │   └── updates/
    │       └── 1234.md
    └── ...
```

## ライセンス

MIT License (ルート [LICENSE](../LICENSE) 参照)
