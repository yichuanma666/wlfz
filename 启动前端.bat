@echo off
chcp 65001 >nul
echo ========================================
echo 启动Vue前端开发服务器
echo ========================================
echo.

cd /d "%~dp0frontend"
if errorlevel 1 (
    echo 错误：无法进入frontend目录
    pause
    exit /b 1
)

echo 检查Node.js环境...
node --version >nul 2>&1
if errorlevel 1 (
    echo 错误：未找到Node.js，请先安装Node.js
    echo 下载地址: https://nodejs.org/
    pause
    exit /b 1
)

if not exist node_modules (
    echo node_modules目录不存在，正在安装依赖...
    echo 这可能需要几分钟时间，请耐心等待...
    call npm install
    if errorlevel 1 (
        echo 错误：依赖安装失败
        pause
        exit /b 1
    )
    echo 依赖安装完成！
    echo.
)

echo ========================================
echo 启动开发服务器...
echo 访问地址: http://localhost:8080
echo 按 Ctrl+C 停止服务器
echo ========================================
echo.

call npm run serve
pause
