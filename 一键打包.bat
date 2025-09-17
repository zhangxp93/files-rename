@echo off
chcp 65001 >nul
title 文件重命名工具 - 一键打包

echo.
echo ╔══════════════════════════════════════╗
echo ║        文件重命名工具 v2.2           ║
echo ║           一键打包脚本               ║
echo ╚══════════════════════════════════════╝
echo.

REM 检查Python环境
echo 🔍 检查Python环境...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误: 未找到Python环境
    echo 请先安装Python并添加到PATH环境变量
    echo.
    pause
    exit /b 1
)

echo ✅ Python环境检查通过
python --version
echo.

REM 安装PyInstaller
echo 📦 检查并安装PyInstaller...
pip show pyinstaller >nul 2>&1
if errorlevel 1 (
    echo 正在安装PyInstaller...
    pip install pyinstaller
    if errorlevel 1 (
        echo ❌ PyInstaller安装失败
        pause
        exit /b 1
    )
) else (
    echo ✅ PyInstaller已安装
)
echo.

REM 清理旧的打包文件（可选）
echo 🧹 是否清理旧的打包文件? (Y/N)
set /p clean_choice=
if /i "%clean_choice%"=="Y" (
    echo 正在清理旧文件...
    if exist "build" rmdir /s /q "build" >nul 2>&1
    if exist "dist\文件重命名工具_*.exe" del /q "dist\文件重命名工具_*.exe" >nul 2>&1
    echo ✅ 清理完成
)
echo.

REM 开始打包
echo 🚀 开始打包程序...
echo    源文件: src/files_renames.py
echo    目标: 文件重命名工具_v2.2_latest.exe
echo.

REM 使用PyInstaller打包
pyinstaller --onefile --windowed --name="文件重命名工具_v2.2_latest" --distpath="dist" --clean "src/files_renames.py"

if errorlevel 1 (
    echo.
    echo ❌ 打包失败！
    echo 请检查上面的错误信息
    echo.
    pause
    exit /b 1
)

REM 检查结果
if exist "dist\文件重命名工具_v2.2_latest.exe" (
    echo.
    echo ╔══════════════════════════════════════╗
    echo ║            打包成功！                ║
    echo ╚══════════════════════════════════════╝
    echo.
    echo 📁 文件位置: dist\文件重命名工具_v2.2_latest.exe
    
    for %%i in ("dist\文件重命名工具_v2.2_latest.exe") do (
        set /a size_mb=%%~zi/1024/1024
    )
    echo 📊 文件大小: %size_mb% MB
    echo.
    echo 🎯 使用说明:
    echo    • 可以在任何Windows电脑上运行
    echo    • 无需安装Python环境
    echo    • 支持Windows 7/8/10/11
    echo    • 包含多线程处理和备份功能
    echo.
    
    echo 是否立即测试运行? (Y/N)
    set /p test=
    if /i "%test%"=="Y" (
        echo 🚀 启动程序...
        start "" "dist\文件重命名工具_v2.2_latest.exe"
    )
    
    echo.
    echo 是否打开文件夹? (Y/N)
    set /p open=
    if /i "%open%"=="Y" (
        explorer dist
    )
    
) else (
    echo.
    echo ❌ 打包失败！
    echo 未找到生成的可执行文件
    echo 请检查错误信息或手动运行打包命令
)

echo.
echo 🧹 是否清理临时文件? (Y/N)
set /p clean_temp=
if /i "%clean_temp%"=="Y" (
    echo 正在清理临时文件...
    if exist "build" rmdir /s /q "build" >nul 2>&1
    if exist "*.spec" del /q "*.spec" >nul 2>&1
    echo ✅ 临时文件清理完成
)

echo.
echo 打包完成！按任意键退出...
pause >nul
