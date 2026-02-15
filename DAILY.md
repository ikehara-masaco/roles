# デイリーレポート — 2026-02-15（日）

## 今日の予定
<!-- Google Calendar MCP 未接続のため手動管理 -->
| 時間 | 予定 | カレンダー |
|------|------|-----------|
| — | カレンダー未接続（MCP 設定途中） | — |

## 進行中タスク（GitHub Issues）
<!-- gh CLI 未インストール。ISSUES.md でバックアップ管理 -->
| # | タイトル | ステータス | 期限 |
|---|---------|-----------|------|
| 1 | Google Calendar MCP 認証情報の設定 | In Progress | 2/15 |
| 2 | GitHub Issues / Projects セットアップ | Backlog | — |
| 3 | Notion MCP の設定 | Backlog | — |

## 昨日からの引き継ぎ
- [x] DAILY.md テンプレート作成 → 完了済み
- [ ] Google Calendar MCP の設定 → **OAuth 設定ファイルの取得が残り**
- [ ] GitHub Issues / Projects の活用開始 → gh CLI 未インストール

## 今日のタスク（緊急度 × 重要度）

### 緊急 & 重要
- [ ] Google Cloud Console で OAuth 認証情報（JSON）を取得・配置する
- [ ] MCP 接続の動作確認（Claude Code 再起動後）

### 重要（非緊急）
- [ ] gh CLI のインストール（GitHub Issues 管理に必要）
- [ ] Notion MCP のインテグレーション作成

### 緊急（非重要）
- （なし）

### その他
- [ ] Google Sheets API の有効化（経理データ連携用）

## 認知負荷の分類
| レベル | タスク |
|--------|-------|
| 高（集中が必要） | — |
| 中 | Google Cloud Console での OAuth 設定 |
| 低（ルーティン） | gh CLI インストール、Notion インテグレーション作成 |

## 本日の工程表（15分刻み）
| 時間 | タスク | 認知負荷 |
|------|-------|---------|
| 09:00–09:15 | デイリーレポート確認・今日の計画 | 低 |
| 09:15–09:45 | Google Cloud Console で OAuth 認証情報を作成 | 中 |
| 09:45–10:00 | JSON ダウンロード → `~/.config/claude-mcp/` に配置 | 低 |
| 10:00–10:15 | Claude Code 再起動 → MCP 接続テスト | 低 |
| 10:15–10:30 | 「おはよう」ワークフロー動作確認 | 低 |
| 10:30–10:45 | gh CLI インストール | 低 |
| 10:45–11:00 | GitHub Issues の初期登録 | 低 |
| 11:00–11:30 | Notion インテグレーション作成・MCP 設定 | 中 |
| 11:30– | 通常業務 or 空いたタスクに着手 | — |

## 今日の最優先アクション
**Google Cloud Console で OAuth の JSON をダウンロードして `~/.config/claude-mcp/gcp-oauth.keys.json` に置く**
→ これが完了すれば、カレンダー連携・おはようワークフローが自動化される

## メモ
- 日曜日なので、セットアップ系のタスクを集中して片付けるのに良いタイミング
- gh CLI が使えないため、Issue 管理は一時的に ISSUES.md で代替

## 振り返り（EOD記入）
- 完了したこと:
- 未完了・翌日持ち越し:
- 気づき・改善点:
