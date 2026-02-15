#!/bin/bash
# GitHub Issues & Projects 一括セットアップスクリプト
# 使い方: gh auth login してから ./scripts/setup-github-issues.sh を実行

set -euo pipefail

REPO="ikehara-masaco/roles"

echo "=== ラベル作成 ==="
gh label create "優先度:高" --color "d73a4a" --description "緊急かつ重要" --repo "$REPO" 2>/dev/null || echo "  ラベル '優先度:高' は既に存在"
gh label create "優先度:中" --color "fbca04" --description "重要だが非緊急" --repo "$REPO" 2>/dev/null || echo "  ラベル '優先度:中' は既に存在"
gh label create "優先度:低" --color "0e8a16" --description "余裕があれば" --repo "$REPO" 2>/dev/null || echo "  ラベル '優先度:低' は既に存在"
gh label create "セットアップ" --color "1d76db" --description "環境構築・初期設定" --repo "$REPO" 2>/dev/null || echo "  ラベル 'セットアップ' は既に存在"
gh label create "ワークフロー" --color "5319e7" --description "自動化・ワークフロー関連" --repo "$REPO" 2>/dev/null || echo "  ラベル 'ワークフロー' は既に存在"

echo ""
echo "=== Issue 作成 ==="

gh issue create --repo "$REPO" \
  --title "DAILY.md テンプレートの運用開始" \
  --label "セットアップ,優先度:高" \
  --body "$(cat <<'BODY'
## 概要
日報テンプレート（DAILY.md）を作成し、運用を開始する。

## タスク
- [x] DAILY.md テンプレート作成
- [ ] 毎朝の「おはよう」ワークフローで自動更新される仕組みの実装
- [ ] 振り返り（EOD）の記入を習慣化

## 関連
- `roles` ファイルのワークフロー定義
BODY
)"
echo "  Issue #1 作成完了"

gh issue create --repo "$REPO" \
  --title "GitHub Projects カンバンボードの設計・構築" \
  --label "セットアップ,優先度:高" \
  --body "$(cat <<'BODY'
## 概要
roles ファイルに定義された「カンバンボード、WIP上限、ラベル体系」を実装する。

## タスク
- [x] ラベル体系の作成（優先度:高/中/低、セットアップ、ワークフロー）
- [ ] GitHub Projects ボードの作成
- [ ] WIP上限のルール策定（進行中は最大3件）
- [ ] Issue テンプレートの作成

## カンバン列
| 列 | 説明 |
|----|------|
| Backlog | 未着手タスク |
| In Progress | 進行中（WIP上限: 3） |
| Review | レビュー待ち |
| Done | 完了 |
BODY
)"
echo "  Issue #2 作成完了"

gh issue create --repo "$REPO" \
  --title "Google Calendar MCP サーバーの設定" \
  --label "セットアップ,優先度:中" \
  --body "$(cat <<'BODY'
## 概要
Google Calendar と Claude Code を MCP 経由で連携し、デイリーレポートに予定を自動取得する。

## タスク
- [ ] Google Calendar MCP サーバーの選定・インストール
- [ ] OAuth 認証の設定（メインカレンダー + ルーティンカレンダー）
- [ ] Claude Code の MCP 設定ファイルに追加
- [ ] 「おはよう」ワークフローとの統合テスト

## 対象カレンダー
- メインカレンダー
- ルーティンカレンダー
BODY
)"
echo "  Issue #3 作成完了"

gh issue create --repo "$REPO" \
  --title "Notion MCP 連携の設定" \
  --label "セットアップ,優先度:低" \
  --body "$(cat <<'BODY'
## 概要
Notion と Claude Code を MCP 経由で連携する。

## タスク
- [ ] Notion MCP サーバーの選定・インストール
- [ ] Notion API キーの取得・設定
- [ ] Claude Code の MCP 設定ファイルに追加
- [ ] 連携テスト
BODY
)"
echo "  Issue #4 作成完了"

gh issue create --repo "$REPO" \
  --title "Google Sheets MCP 連携の設定" \
  --label "セットアップ,優先度:低" \
  --body "$(cat <<'BODY'
## 概要
Google Sheets と Claude Code を MCP 経由で連携し、経理データの読み書きを可能にする。

## タスク
- [ ] Google Sheets MCP サーバーの選定・インストール
- [ ] OAuth 認証の設定
- [ ] Claude Code の MCP 設定ファイルに追加
- [ ] 経理テンプレートとの連携テスト
BODY
)"
echo "  Issue #5 作成完了"

echo ""
echo "=== Projects ボード作成 ==="
PROJECT_ID=$(gh project create --owner "ikehara-masaco" --title "経営パートナー カンバン" --format json 2>/dev/null | jq -r '.number' || echo "")

if [ -n "$PROJECT_ID" ]; then
  echo "  Project #$PROJECT_ID 作成完了"
  echo "  GitHub Web UI から以下の列を追加してください:"
  echo "    - Backlog / In Progress (WIP: 3) / Review / Done"
else
  echo "  Projects の作成には GitHub Web UI を使用してください"
  echo "  https://github.com/ikehara-masaco/roles/projects"
fi

echo ""
echo "=== セットアップ完了 ==="
echo "Issues: https://github.com/ikehara-masaco/roles/issues"
echo "Projects: https://github.com/orgs/ikehara-masaco/projects"
