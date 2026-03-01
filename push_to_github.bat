@echo off
echo ========================================
echo 推送 3DMMORPG 项目到 GitHub
echo ========================================
echo.

cd /d "%~dp0"

echo 检查远程仓库配置...
git remote -v
echo.

echo 推送代码到 GitHub...
git push -u origin main

if %errorlevel% == 0 (
    echo.
    echo ========================================
    echo 推送成功！
    echo 仓库地址: https://github.com/little-white1111/mmoRPGdemo
    echo ========================================
) else (
    echo.
    echo ========================================
    echo 推送失败，请检查：
    echo 1. 网络连接是否正常
    echo 2. GitHub 凭据是否正确
    echo 3. 仓库权限是否正确
    echo ========================================
)

pause

