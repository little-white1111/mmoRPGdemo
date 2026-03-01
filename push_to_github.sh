#!/bin/bash
# 推送3DMMORPG项目到GitHub
# 使用方法：在GitHub创建仓库后，修改下面的仓库URL，然后运行此脚本

# 请将下面的URL替换为你的GitHub仓库URL
GITHUB_REPO_URL="https://github.com/little-white1111/3DMMORPG.git"

# 添加远程仓库
git remote add origin "$GITHUB_REPO_URL" 2>/dev/null || git remote set-url origin "$GITHUB_REPO_URL"

# 推送代码
git branch -M main
git push -u origin main

echo "推送完成！"

