@echo off
chcp 65001 >nul
echo ========================================
echo 检查服务状态
echo ========================================
echo.

echo 检查后端服务 (http://localhost:8000)...
curl -s http://localhost:8000/api/ >nul 2>&1
if errorlevel 1 (
    echo [错误] 后端服务未运行
    echo 请运行"启动后端.bat"启动后端服务器
) else (
    echo [成功] 后端服务正在运行
)

echo.
echo 检查前端服务 (http://localhost:8080)...
curl -s http://localhost:8080 >nul 2>&1
if errorlevel 1 (
    echo [错误] 前端服务未运行
    echo 请运行"启动前端.bat"启动前端服务器
) else (
    echo [成功] 前端服务正在运行
)

echo.
echo ========================================
echo 检查完成
echo ========================================
pause
