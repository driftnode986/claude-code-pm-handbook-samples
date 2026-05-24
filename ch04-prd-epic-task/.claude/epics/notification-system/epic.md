---
name: notification-data-model
status: planning
prd: .claude/prds/notification-system.md
---

# Epic: 通知データモデル + 配信キュー基盤

## Goal
通知イベントを永続化し、3 経路 (メール / アプリ内 / Slack) のワーカーが
非同期に取り出して配信できる基盤を構築する。

## Definition of Done
- [ ] notification_events テーブルが本番 DB に存在する
- [ ] 配信キュー (Redis Streams) が動作する
- [ ] Worker が空イベントを処理して 200ms 以内に空応答を返す

## Dependencies
- Epic 「Auth リフレッシュ」完了 (user_id を含むため)
- Redis 6.2 以上が運用環境にデプロイ済

## Risks
- リスク: Redis Streams の運用知見がチームにない
  回避策: Ch9 の Datadog MCP でメトリクスを最初から張る

## Estimate
- Size: S
- Hours: 8

## Owner
桜井亮 (TL)
