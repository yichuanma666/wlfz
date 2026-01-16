@echo off
chcp 65001 >nul
echo ========================================
echo 检查服务状态
echo ========================================
echo.

echo 检查后端服务 (http://localhost:8000)...
curl -s http://localhost:8000/api/ >nul 2>&1
if errorlevel 1 (
    echo [❌] 后端服务未运行
    echo.
    echo 请执行以下步骤：
    echo 1. 打开新的命令提示符窗口
    echo 2. 运行"启动后端.bat"
    echo 3. 等待看到"Starting development server at http://127.0.0.1:8000/"
    echo.
) else (
    echo [✓] 后端服务正在运行
)

echo.
echo 检查前端服务 (http://localhost:8080)...
curl -s http://localhost:8080 >nul 2>&1
if errorlevel 1 (
    echo [❌] 前端服务未运行
    echo.
    echo 请运行"启动前端.bat"
    echo.
) else (
    echo [✓] 前端服务正在运行
)

echo.
echo ========================================
pause
