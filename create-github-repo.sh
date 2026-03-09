#!/bin/bash
# 自动化创建 GitHub 仓库并推送

set -e

echo "🤖 GitHub 仓库自动化创建脚本"
echo "========================================"
echo "项目: qwen-portal-auth-helper"
echo "用户: jazzqi"
echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo

# 检查 GitHub CLI
if command -v gh &> /dev/null; then
    echo "✅ 检测到 GitHub CLI (gh)"
    echo "检查登录状态..."
    if gh auth status &> /dev/null; then
        echo "✅ 已登录 GitHub"
        USE_GH_CLI=true
    else
        echo "⚠️  未登录 GitHub CLI"
        echo "运行: gh auth login"
        USE_GH_CLI=false
    fi
else
    echo "❌ 未安装 GitHub CLI"
    echo "安装: brew install gh 或 https://cli.github.com/"
    USE_GH_CLI=false
fi

# 检查当前目录
if [ ! -f "SKILL.md" ] || [ ! -f "package.json" ]; then
    echo "❌ 错误: 不在 qwen-portal-auth-helper 目录中"
    exit 1
fi

# 检查 Git
echo "📊 Git 状态:"
git status --short
echo "当前分支: $(git branch --show-current)"
echo "最新提交: $(git log --oneline -1)"
echo

# 选项1: 使用 GitHub CLI 创建仓库
if [ "$USE_GH_CLI" = true ]; then
    echo "🚀 使用 GitHub CLI 创建仓库..."
    echo
    read -p "创建仓库 'jazzqi/qwen-portal-auth-helper'？(y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ 取消创建"
        exit 1
    fi
    
    # 创建仓库
    echo "创建 GitHub 仓库..."
    gh repo create jazzqi/qwen-portal-auth-helper \
        --public \
        --description "Automate qwen-portal OAuth authentication - solves interactive TTY problem with tmux" \
        --disable-wiki \
        --disable-issues=false \
        --disable-projects \
        --source=. \
        --remote=origin \
        --push
    
    if [ $? -eq 0 ]; then
        echo "✅ GitHub 仓库创建并推送成功！"
        echo "地址: https://github.com/jazzqi/qwen-portal-auth-helper"
        exit 0
    else
        echo "❌ GitHub CLI 创建失败，尝试手动方法"
    fi
fi

# 选项2: 手动方法
echo "📝 手动创建 GitHub 仓库:"
echo "========================================"
echo "1. 打开浏览器访问: https://github.com/new"
echo "2. 填写信息:"
echo "   - Repository name: qwen-portal-auth-helper"
echo "   - Description: Automate qwen-portal OAuth authentication"
echo "   - Public"
echo "   - 不要初始化 README, .gitignore, license"
echo "3. 点击 'Create repository'"
echo
echo "完成后，你会看到推送命令:"
echo "  git remote add origin git@github.com:jazzqi/qwen-portal-auth-helper.git"
echo "  git push -u origin main"
echo
echo "⚡ 或者运行以下命令:"

cat << 'EOM'

# 添加远程仓库
git remote add origin git@github.com:jazzqi/qwen-portal-auth-helper.git

# 检查远程
git remote -v

# 推送代码
git push -u origin main

# 如果遇到错误，尝试强制推送
git push -u origin main --force
EOM

echo
echo "🔗 仓库将创建在: https://github.com/jazzqi/qwen-portal-auth-helper"
echo
echo "💡 提示: 确保 SSH 密钥已添加到 GitHub:"
echo "  cat ~/.ssh/id_ed25519.pub | pbcopy"
echo "  然后添加到: https://github.com/settings/keys"
