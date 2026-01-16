@echo off
chcp 65001 >nul
echo ========================================
echo 启动Django后端服务器
echo ========================================
echo.

cd /d "%~dp0backend"
if errorlevel 1 (
    echo 错误：无法进入backend目录
    pause
    exit /b 1
)

echo 检查Python环境...
python --version >nul 2>&1
if errorlevel 1 (
    echo 错误：未找到Python，请先安装Python
    pause
    exit /b 1
)

echo 检查Django是否已安装...
python -c "import django" >nul 2>&1
if errorlevel 1 (
    echo Django未安装，正在安装依赖...
    python -m pip install -r requirements.txt
    if errorlevel 1 (
        echo 错误：依赖安装失败
        pause
        exit /b 1
    )
)

echo 创建数据库迁移...
python manage.py makemigrations
if errorlevel 1 (
    echo 警告：makemigrations执行失败，继续尝试migrate...
)

echo 执行数据库迁移...
python manage.py migrate
if errorlevel 1 (
    echo 错误：数据库迁移失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo 启动开发服务器...
echo 访问地址: http://localhost:8000
echo 按 Ctrl+C 停止服务器
echo ========================================
echo.

python manage.py runserver
pause
