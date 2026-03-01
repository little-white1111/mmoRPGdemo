# Unity Project窗口资源显示修复脚本
# 使用方法：在PowerShell中右键"以管理员身份运行"，然后执行此脚本

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Unity资源显示修复脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 获取当前脚本所在目录（项目根目录）
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$libraryPath = Join-Path $projectRoot "Library"

Write-Host "项目路径: $projectRoot" -ForegroundColor Yellow
Write-Host ""

# 检查Unity是否正在运行
$unityProcess = Get-Process -Name "Unity" -ErrorAction SilentlyContinue
if ($unityProcess) {
    Write-Host "⚠️  警告：检测到Unity编辑器正在运行！" -ForegroundColor Red
    Write-Host "请先关闭Unity编辑器，然后重新运行此脚本。" -ForegroundColor Yellow
    Write-Host ""
    $response = Read-Host "是否要强制关闭Unity编辑器？(Y/N)"
    if ($response -eq "Y" -or $response -eq "y") {
        Stop-Process -Name "Unity" -Force
        Write-Host "Unity编辑器已关闭。" -ForegroundColor Green
        Start-Sleep -Seconds 2
    } else {
        Write-Host "脚本已取消。" -ForegroundColor Yellow
        exit
    }
}

Write-Host "开始清理Unity缓存..." -ForegroundColor Green
Write-Host ""

# 要删除的文件夹列表
$foldersToDelete = @(
    "Library\AssetDatabase",
    "Library\ArtifactDB",
    "Library\ScriptAssemblies",
    "Library\ShaderCache",
    "Temp",
    "obj"
)

$deletedCount = 0
$skippedCount = 0

foreach ($folder in $foldersToDelete) {
    $fullPath = Join-Path $projectRoot $folder
    if (Test-Path $fullPath) {
        try {
            Write-Host "正在删除: $folder" -ForegroundColor Yellow
            Remove-Item -Path $fullPath -Recurse -Force -ErrorAction Stop
            Write-Host "  ✓ 已删除" -ForegroundColor Green
            $deletedCount++
        } catch {
            Write-Host "  ✗ 删除失败: $_" -ForegroundColor Red
            $skippedCount++
        }
    } else {
        Write-Host "跳过（不存在）: $folder" -ForegroundColor Gray
        $skippedCount++
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "清理完成！" -ForegroundColor Green
Write-Host "已删除: $deletedCount 个文件夹" -ForegroundColor Green
Write-Host "跳过: $skippedCount 个文件夹" -ForegroundColor Gray
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查Assets文件夹结构
Write-Host "检查Assets文件夹结构..." -ForegroundColor Cyan
$assetsPath = Join-Path $projectRoot "Assets"
if (Test-Path $assetsPath) {
    $folders = Get-ChildItem -Path $assetsPath -Directory | Select-Object -ExpandProperty Name
    Write-Host "发现的文件夹:" -ForegroundColor Yellow
    foreach ($folder in $folders) {
        $metaFile = Join-Path $assetsPath "$folder.meta"
        if (Test-Path $metaFile) {
            Write-Host "  ✓ $folder (有.meta文件)" -ForegroundColor Green
        } else {
            Write-Host "  ⚠ $folder (缺少.meta文件)" -ForegroundColor Yellow
        }
    }
} else {
    Write-Host "⚠️  错误：找不到Assets文件夹！" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "下一步操作：" -ForegroundColor Cyan
Write-Host "1. 打开Unity编辑器" -ForegroundColor White
Write-Host "2. Unity会自动重新导入所有资源" -ForegroundColor White
Write-Host "3. 等待导入完成（查看底部进度条）" -ForegroundColor White
Write-Host "4. 检查Project窗口，所有文件夹应该重新显示" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "按任意键退出..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")


