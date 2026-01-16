@echo off
chcp 65001 >nul
echo ========================================
echo 生成溯源追踪示例数据
echo ========================================
echo.

cd /d "%~dp0backend"

python generate_traceability_data.py

if %errorlevel% neq 0 (
    echo.
    echo 生成失败，请检查错误信息
    pause
    exit /b %errorlevel%
)

echo.
echo 数据生成完成！
pause
