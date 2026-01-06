#!/bin/bash

# PRD Generator セットアップスクリプト
# 使用方法: ./setup.sh

echo "🚀 PRD Generator セットアップ"
echo "================================"
echo ""

# Git初期化確認
if [ ! -d ".git" ]; then
    echo "📁 Gitリポジトリを初期化..."
    git init
    git add .
    git commit -m "Initial commit: PRD Generator setup"
fi

echo ""
echo "✅ セットアップ完了！"
echo ""
echo "📋 次のステップ:"
echo ""
echo "1. GitHubにリポジトリを作成"
echo "   https://github.com/new"
echo ""
echo "2. リモートを追加してプッシュ:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. GitHub Secretsを設定:"
echo "   Settings → Secrets and variables → Actions"
echo "   - CLAUDE_CODE_OAUTH_TOKEN: Claude Codeのトークン"
echo "   - LINE_NOTIFY_TOKEN: (オプション) LINE通知用"
echo "   - SLACK_WEBHOOK_URL: (オプション) Slack通知用"
echo ""
echo "4. Working Copyでクローン:"
echo "   アプリでGitHubアカウント連携 → リポジトリをクローン"
echo ""
echo "5. iOSショートカットをインポート:"
echo "   README.md の手順を参照"
echo ""
echo "================================"
echo "🎉 準備完了！"
