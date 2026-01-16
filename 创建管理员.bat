@echo off
chcp 65001 >nul
echo ========================================
echo 创建Django管理员账号
echo ========================================
echo.

cd /d "%~dp0backend"
if errorlevel 1 (
    echo [错误] 无法进入backend目录
    pause
    exit /b 1
)

echo 检查Python环境...
python --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到Python，请先安装Python
    pause
    exit /b 1
)

echo 检查Django是否已安装...
python -c "import django" >nul 2>&1
if errorlevel 1 (
    echo [错误] Django未安装，请先运行"安装依赖.bat"
    pause
    exit /b 1
)

echo.
echo 请按照提示输入管理员信息：
echo - 用户名（建议使用英文，如：admin）
echo - 邮箱（可选，直接回车跳过）
echo - 密码（至少8个字符，输入时不会显示）
echo.
echo ========================================
echo.

python manage.py createsuperuser

if errorlevel 1 (
    echo.
    echo [错误] 创建管理员账号失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo [成功] 管理员账号创建完成！
echo ========================================
echo.
echo 现在您可以：
echo 1. 访问 http://localhost:8000/admin/ 登录管理后台
echo 2. 使用刚才创建的用户名和密码登录
echo.
pause
