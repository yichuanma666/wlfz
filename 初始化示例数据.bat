@echo off
chcp 65001 >nul
echo ========================================
echo 初始化系统示例数据
echo ========================================
echo.

cd /d "%~dp0backend"

python init_sample_data.py

if %errorlevel% neq 0 (
    echo.
    echo 初始化失败，请检查错误信息
    pause
    exit /b %errorlevel%
)

echo.
echo 示例数据初始化完成！
echo 现在可以登录系统查看数据了
echo.
pause
