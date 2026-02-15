# MCP サーバー セットアップガイド

## 1. Google Calendar MCP（@cocal/google-calendar-mcp）

### 前提条件
- Node.js 18 以上
- Google アカウント

### 手順

#### 1-1. Google Cloud プロジェクトの作成
1. https://console.cloud.google.com にアクセス
2. 「プロジェクトを選択」→「新しいプロジェクト」
3. プロジェクト名: `claude-mcp`（任意）→ 作成

#### 1-2. Google Calendar API を有効化
1. 左メニュー「APIとサービス」→「ライブラリ」
2. 「Google Calendar API」を検索 → 有効にする

#### 1-3. OAuth 同意画面の設定
1. 「APIとサービス」→「OAuth 同意画面」
2. ユーザータイプ: **外部** → 作成
3. アプリ情報を入力:
   - アプリ名: `Claude MCP`
   - ユーザーサポートメール: 自分のメールアドレス
   - デベロッパーの連絡先: 自分のメールアドレス
4. スコープを追加:
   - `https://www.googleapis.com/auth/calendar`
   - `https://www.googleapis.com/auth/calendar.events`
5. テストユーザーに**自分の Gmail アドレス**を追加

#### 1-4. OAuth クライアント ID の作成
1. 「認証情報」→「認証情報を作成」→「OAuth クライアント ID」
2. アプリケーションの種類: **デスクトップアプリ**
3. 名前: `Claude MCP Calendar`
4. 「作成」→ **JSON をダウンロード**

#### 1-5. 認証情報ファイルを配置
```bash
mkdir -p ~/.config/claude-mcp
mv ~/Downloads/client_secret_*.json ~/.config/claude-mcp/gcp-oauth.keys.json
```

#### 1-6. 動作確認
```bash
# MCP サーバーを単体テスト
npx @cocal/google-calendar-mcp
# ブラウザが開いて OAuth 認証を求められる → 許可する
# 「Authorization successful」が表示されれば OK
```

#### 注意事項
- テストモードではトークンが **7日で失効** します
- 本番公開（未検証でOK）すれば失効しなくなります:
  - OAuth 同意画面 →「アプリを公開」

---

## 2. Notion MCP（@notionhq/notion-mcp-server）

### 手順

#### 2-1. Notion インテグレーションを作成
1. https://www.notion.so/my-integrations にアクセス
2. 「新しいインテグレーション」を作成
3. 名前: `Claude MCP`
4. 関連付けるワークスペースを選択
5. **内部インテグレーショントークン** をコピー

#### 2-2. ページにインテグレーションを接続
1. 連携したい Notion ページを開く
2. 右上「...」→「コネクト」→「Claude MCP」を選択

#### 2-3. 設定ファイルを更新
`.claude/settings.json` の `<YOUR_NOTION_API_KEY>` を取得したトークンに置き換え:
```json
"OPENAPI_MCP_HEADERS": "{\"Authorization\": \"Bearer ntn_xxxxxxxxxxxx\", \"Notion-Version\": \"2022-06-28\"}"
```

---

## 3. Google Sheets MCP

Google Calendar と同じ OAuth 認証情報を共有できます。
`gcp-oauth.keys.json` を設定済みなら追加設定は不要です。

ただし Google Cloud Console で追加の API を有効にしてください:
1. 「APIとサービス」→「ライブラリ」
2. 「Google Sheets API」を検索 → 有効にする

---

## トラブルシューティング

| 症状 | 対処 |
|------|------|
| `Error: invalid_client` | `gcp-oauth.keys.json` のパスを確認 |
| `Error: access_denied` | テストユーザーに自分のメールが追加されているか確認 |
| 7日でトークン失効 | OAuth 同意画面でアプリを公開する |
| MCP ツールが表示されない | Claude Code を再起動する |
