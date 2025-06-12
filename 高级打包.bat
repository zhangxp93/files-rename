@echo off
chcp 65001 >nul
title 文件重命名工具 - 高级打包脚本

echo.
echo ╔══════════════════════════════════════╗
echo ║        文件重命名工具 v2.1           ║
echo ║         高级打包脚本                 ║
echo ╚══════════════════════════════════════╝
echo.

REM 检查Python环境
echo 🔍 检查Python环境...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误: 未找到Python环境
    echo 请先安装Python并添加到PATH环境变量
    pause
    exit /b 1
)

echo ✅ Python环境检查通过
python --version
echo.

REM 安装依赖
echo 📦 安装打包依赖...
pip install pyinstaller
if errorlevel 1 (
    echo ⚠️ PyInstaller安装可能失败，尝试继续...
)
echo.

REM 选择打包模式
echo 🎯 选择打包模式:
echo    1. 快速打包 (单文件，无优化)
echo    2. 优化打包 (单文件，体积优化)
echo    3. 调试打包 (保留控制台)
echo    4. 使用现有spec文件
echo.
set /p mode_choice=请选择模式 (1-4): 

REM 设置版本号
echo.
echo 📝 设置版本信息:
set /p version_input=请输入版本号 (默认: v2.1_latest): 
if "%version_input%"=="" set version_input=v2.1_latest

REM 清理旧文件
echo.
echo 🧹 清理旧的打包文件...
if exist "build" rmdir /s /q "build" >nul 2>&1
if exist "dist\文件重命名工具_*.exe" del /q "dist\文件重命名工具_*.exe" >nul 2>&1
echo ✅ 清理完成
echo.

REM 根据选择执行打包
echo 🚀 开始打包...
echo 源文件: src/files_renames.py
echo 版本: %version_input%
echo.

if "%mode_choice%"=="1" (
    echo 📦 快速打包模式
    pyinstaller --onefile --windowed --name="文件重命名工具_%version_input%" --distpath="dist" "src/files_renames.py"
) else if "%mode_choice%"=="2" (
    echo 📦 优化打包模式
    pyinstaller ^
        --onefile ^
        --windowed ^
        --name="文件重命名工具_%version_input%" ^
        --distpath="dist" ^
        --optimize=2 ^
        --strip ^
        --exclude-module=PIL ^
        --exclude-module=matplotlib ^
        --exclude-module=numpy ^
        --exclude-module=pandas ^
        --exclude-module=scipy ^
        "src/files_renames.py"
) else if "%mode_choice%"=="3" (
    echo 📦 调试打包模式
    pyinstaller --onefile --name="文件重命名工具_%version_input%_debug" --distpath="dist" "src/files_renames.py"
) else if "%mode_choice%"=="4" (
    if exist "文件重命名工具_v2.1_final.spec" (
        echo 📦 使用现有spec文件
        pyinstaller "文件重命名工具_v2.1_final.spec" --distpath="dist"
    ) else (
        echo ❌ 未找到spec文件，使用默认模式
        pyinstaller --onefile --windowed --name="文件重命名工具_%version_input%" --distpath="dist" "src/files_renames.py"
    )
) else (
    echo ❌ 无效选择，使用默认模式
    pyinstaller --onefile --windowed --name="文件重命名工具_%version_input%" --distpath="dist" "src/files_renames.py"
)

if errorlevel 1 (
    echo.
    echo ❌ 打包失败！
    echo 请检查上面的错误信息
    pause
    exit /b 1
)

REM 检查结果
echo.
echo 🔍 检查打包结果...
set "exe_file=dist\文件重命名工具_%version_input%.exe"
if "%mode_choice%"=="3" set "exe_file=dist\文件重命名工具_%version_input%_debug.exe"

if exist "%exe_file%" (
    echo.
    echo ╔══════════════════════════════════════╗
    echo ║            打包成功！                ║
    echo ╚══════════════════════════════════════╝
    echo.
    echo 📁 文件位置: %exe_file%
    
    for %%i in ("%exe_file%") do (
        echo 📊 文件大小: %%~zi 字节
        set /a size_mb=%%~zi/1024/1024
    )
    echo 📊 文件大小: %size_mb% MB
    echo ⏰ 创建时间: 
    dir "%exe_file%" | find "文件重命名工具"
    echo.
    
    echo 🎯 功能特性:
    echo    ✓ 批量文件重命名
    echo    ✓ 实时预览功能
    echo    ✓ 自动备份系统
    echo    ✓ 多线程处理
    echo    ✓ 可取消操作
    echo    ✓ 图形化界面
    echo.
    
    echo 🖥️ 系统兼容性:
    echo    ✓ Windows 7/8/10/11
    echo    ✓ 无需Python环境
    echo    ✓ 独立可执行文件
    echo.
    
    echo 是否立即测试运行? (Y/N)
    set /p test=
    if /i "%test%"=="Y" (
        echo 🚀 启动程序...
        start "" "%exe_file%"
    )
    
    echo.
    echo 是否打开文件夹? (Y/N)
    set /p open=
    if /i "%open%"=="Y" (
        explorer dist
    )
    
    echo.
    echo 是否生成发布说明? (Y/N)
    set /p release_notes=
    if /i "%release_notes%"=="Y" (
        echo 正在生成发布说明...
        echo 文件重命名工具 %version_input% > "dist\发布说明.txt"
        echo. >> "dist\发布说明.txt"
        echo 版本: %version_input% >> "dist\发布说明.txt"
        echo 文件: 文件重命名工具_%version_input%.exe >> "dist\发布说明.txt"
        echo 大小: %size_mb% MB >> "dist\发布说明.txt"
        echo 打包时间: %date% %time% >> "dist\发布说明.txt"
        echo. >> "dist\发布说明.txt"
        echo 功能特性: >> "dist\发布说明.txt"
        echo - 批量文件重命名 >> "dist\发布说明.txt"
        echo - 实时预览功能 >> "dist\发布说明.txt"
        echo - 自动备份系统 >> "dist\发布说明.txt"
        echo - 多线程处理 >> "dist\发布说明.txt"
        echo - 可取消操作 >> "dist\发布说明.txt"
        echo ✅ 发布说明已生成
    )
    
) else (
    echo.
    echo ❌ 打包失败！
    echo 未找到生成的可执行文件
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
echo ╔══════════════════════════════════════╗
echo ║          打包脚本执行完成            ║
echo ╚══════════════════════════════════════╝
echo 按任意键退出...
pause >nul
