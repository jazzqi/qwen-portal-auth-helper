#!/bin/bash
# 一键推送 qwen-portal-auth-helper 到 GitHub

set -e

echo "🚀 qwen-portal-auth-helper GitHub 推送脚本"
echo "========================================"
echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo

# 检查是否在正确的目录
if [ ! -f "SKILL.md" ] || [ ! -f "package.json" ]; then
    echo "❌ 错误: 不在 qwen-portal-auth-helper 目录中"
    echo "请运行: cd ~/.openclaw/skills/qwen-portal-auth-helper"
    exit 1
fi

# 检查 Git 状态
echo "📊 检查 Git 状态:"
git status --short
echo

# 检查远程仓库
if git remote get-url origin 2>/dev/null; then
    echo "✅ 已配置远程仓库:"
    git remote -v
    echo
else
    echo "⚠️  未配置远程仓库"
    echo
    echo "请先在 GitHub 创建仓库:"
    echo "1. 访问: https://github.com/new"
    echo "2. 仓库名: qwen-portal-auth-helper"
    echo "3. 描述: Automate qwen-portal OAuth authentication"
    echo "4. Public, 不初始化 README"
    echo "5. 点击 Create repository"
    echo
    echo "然后运行:"
    echo "git remote add origin git@github.com:jazzqi/qwen-portal-auth-helper.git"
    echo
    read -p "已创建仓库？(y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "❌ 取消推送"
        exit 1
    fi
    
    # 添加远程仓库
    echo "🔗 添加远程仓库..."
    git remote add origin git@github.com:jazzqi/qwen-portal-auth-helper.git
fi

# 推送代码
echo "📤 推送到 GitHub..."
echo
echo "提交信息:"
git log --oneline -1
echo

read -p "确认推送？(y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ 取消推送"
    exit 1
fi

# 执行推送
echo "🚀 开始推送..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo
    echo "🎉 推送成功！"
    echo "GitHub 地址: https://github.com/jazzqi/qwen-portal-auth-helper"
    echo "查看提交: https://github.com/jazzqi/qwen-portal-auth-helper/commit/$(git rev-parse HEAD)"
    echo
    echo "📋 下一步:"
    echo "1. 验证仓库: https://github.com/jazzqi/qwen-portal-auth-helper"
    echo "2. 发布到 ClawHub: clawhub publish . --slug qwen-portal-auth-helper --version 1.0.0"
    echo "3. 在社区分享: OpenClaw Discord #skills 频道"
else
    echo "❌ 推送失败"
    echo "可能的原因:"
    echo "1. SSH 密钥未配置"
    echo "2. 仓库不存在"
    echo "3. 网络问题"
    echo
    echo "💡 解决方案:"
    echo "1. 检查 SSH 密钥: ssh -T git@github.com"
    echo "2. 确认仓库已创建: https://github.com/jazzqi"
    echo "3. 手动推送命令: git push -u origin main --force"
fi
