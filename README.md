# PRD自動生成システム

スマートフォン（Working Copy）からPDFと要望を送信するだけで、Claude Codeが自動でPRD（製品要件定義書）を生成します。

## 🚀 特徴

- 📱 **スマホ完結**: Working Copy + iOSショートカットで完全自動化
- 📄 **PDF対応**: 参考資料をPDFで添付可能
- 🔄 **修正対応**: 追加依頼・修正も簡単
- 🔒 **プロジェクト分離**: 各プロジェクトは完全に独立

---

## 📁 ディレクトリ構造

```
projects/
├── {プロジェクト名}/
│   ├── request.md          # 最初の要望
│   ├── references/         # 参考資料（PDF等）
│   ├── updates/            # 修正依頼
│   │   ├── 20250106-143022.md
│   │   └── additional.pdf
│   └── prd.md             # 生成されたPRD ★
│
shared/                     # 全プロジェクト共通
├── style-guide.md         # 文書スタイルガイド
├── tech-constraints.md    # 技術制約
└── glossary.md            # 用語集
```

---

## 🔧 セットアップ

### 1. リポジトリをフォーク or クローン

```bash
git clone https://github.com/YOUR_USERNAME/prd-generator.git
```

### 2. GitHub Secretsを設定

リポジトリの Settings → Secrets and variables → Actions で以下を設定:

| Secret名 | 値 |
|----------|-----|
| `CLAUDE_CODE_OAUTH_TOKEN` | Claude Code MAXプランのOAuthトークン |

**トークン取得方法:**
```bash
# Claude Codeで実行
claude setup-token
```

### 3. Working Copyでクローン

1. Working Copyアプリをインストール
2. GitHubアカウント連携
3. このリポジトリをクローン

### 4. iOSショートカットをインポート

下記の「iOSショートカット」セクションを参照

---

## 📱 使い方

### 新規PRD作成

```
1. ショートカット「PRD新規作成」を起動
2. プロジェクト名を入力（例: payment-feature）
3. 概要・やりたいことを入力
4. 参考PDFを選択（オプション）
5. 自動でCommit & Push
6. 数分後、PRDが生成される
```

### 修正・追加依頼

```
1. ショートカット「PRD修正依頼」を起動
2. 修正するプロジェクト名を入力
3. 修正内容を入力
4. 追加PDFを選択（オプション）
5. 自動でCommit & Push
6. PRDが更新される
```

### PRDの確認

Working Copyアプリで:
```
projects/{プロジェクト名}/prd.md
```

---

## 📲 iOSショートカット

### ショートカット1: PRD新規作成

以下のアクションを順に追加:

```
1. [テキスト] 
   内容: projects/
   → 変数「base_path」

2. [入力を要求]
   質問: プロジェクト名（英語、ハイフン区切り）
   例: payment-feature
   → 変数「project」

3. [入力を要求]
   質問: 概要・やりたいこと
   → 変数「body」

4. [ファイルを選択]
   複数選択: オン
   → 変数「files」

5. [現在の日付]
   フォーマット: yyyy-MM-dd HH:mm
   → 変数「date」

6. [テキスト]
   内容:
   # [project]
   
   作成日: [date]
   
   ## 概要
   [body]
   
   ## 参考資料
   references/ 内のファイルを参照してください。
   → 変数「content」

7. [ファイルを保存]
   サービス: Working Copy
   保存先: リポジトリ/[base_path][project]/request.md
   内容: [content]
   上書き: する

8. [各項目を繰り返す] files
   [ファイルを保存]
   サービス: Working Copy
   保存先: リポジトリ/[base_path][project]/references/[繰り返し項目のファイル名]

9. [Working Copyでコミット]
   リポジトリ: （選択）
   メッセージ: [NEW] [project]: 新規PRD依頼

10. [Working Copyでプッシュ]
    リポジトリ: （選択）

11. [通知を表示]
    タイトル: PRD生成開始
    本文: [project] のPRD生成を開始しました
```

### ショートカット2: PRD修正依頼

```
1. [入力を要求]
   質問: 修正するプロジェクト名
   → 変数「project」

2. [入力を要求]
   質問: 修正・追加内容
   → 変数「update_body」

3. [ファイルを選択]（オプション）
   → 変数「new_files」

4. [現在の日付]
   フォーマット: yyyyMMdd-HHmmss
   → 変数「timestamp」

5. [テキスト]
   内容:
   # 修正依頼: [timestamp]
   
   ## 修正内容
   [update_body]
   
   ## 追加資料
   このディレクトリ内のファイルを参照
   → 変数「update_content」

6. [ファイルを保存]
   保存先: リポジトリ/projects/[project]/updates/[timestamp].md

7. [各項目を繰り返す] new_files
   [ファイルを保存]
   保存先: リポジトリ/projects/[project]/updates/[ファイル名]

8. [Working Copyでコミット]
   メッセージ: [UPDATE] [project]: 修正依頼

9. [Working Copyでプッシュ]

10. [通知を表示]
    本文: [project] の修正依頼を送信しました
```

---

## 🔔 通知設定（オプション）

### LINE通知

1. LINE Notifyでトークン取得: https://notify-bot.line.me/
2. GitHub Secretsに `LINE_NOTIFY_TOKEN` を追加
3. ワークフローの通知設定を有効化

### Slack通知

1. Slack Webhookを作成
2. GitHub Secretsに `SLACK_WEBHOOK_URL` を追加

---

## 📝 カスタマイズ

### PRDテンプレートを変更

`CLAUDE.md` の「PRD形式」セクションを編集

### 共通ルールを追加

`shared/` ディレクトリにファイルを追加:
- `style-guide.md` - 文書スタイル
- `tech-constraints.md` - 技術制約
- `glossary.md` - 用語集

---

## ❓ トラブルシューティング

### PRDが生成されない

1. GitHub Actionsが有効か確認
2. `CLAUDE_CODE_OAUTH_TOKEN` が正しく設定されているか確認
3. Actionsのログを確認

### PDFが読み込まれない

- ファイルサイズが25MB以下か確認
- ファイル名に日本語や特殊文字がないか確認

### Working Copyでプッシュできない

- GitHubアカウントの認証を再確認
- リポジトリへの書き込み権限を確認

---

## 📄 ライセンス

MIT License
