# 通知システム改修: PRD → Epic 3 → Task 15 全体マップ

本書 4.18 の分解結果を mermaid 図で再掲。

```mermaid
graph TD
    PRD[PRD: 通知システム改修] --> EpicA[Epic A: データモデル<br/>S, 8h]
    PRD --> EpicB[Epic B: 3 経路実装<br/>M, 24h]
    PRD --> EpicC[Epic C: リトライ + 監視<br/>S, 8h]
    EpicA --> T001[Task 001: DB マイグレーション]
    EpicA --> T002[Task 002: Redis キュー]
    EpicA --> T003[Task 003: Worker 雛形]
    EpicB --> T004[Task 004-006: メール経路]
    EpicB --> T007[Task 007-009: アプリ内通知]
    EpicB --> T010[Task 010-012: Slack 経路]
    EpicC --> T013[Task 013: リトライ]
    EpicC --> T014[Task 014: Datadog 連携]
    EpicC --> T015[Task 015: Runbook]
```

## Epic 単位の見積り

- Epic A (データモデル): Size S, 8 hours
- Epic B (3 経路実装): Size M, 24 hours (各経路 8 時間 × 3)
- Epic C (リトライ + 監視): Size S, 8 hours

合計 40 hours = 約 1 sprint (2 週間)。

## 並列性

- Epic A 完了後、Epic B の Task 004-006 / 007-009 / 010-012 は並列実行可能 (`parallel: true`)
- Epic C は Epic B 完了後 (`depends_on: [Epic B]`)
