@echo off
chcp 65001 >nul
echo ========================================
echo 初始化数据库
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
echo 步骤1: 创建迁移文件...
python manage.py makemigrations
if errorlevel 1 (
    echo [错误] 创建迁移文件失败
    pause
    exit /b 1
)

echo.
echo 步骤2: 执行数据库迁移...
python manage.py migrate
if errorlevel 1 (
    echo [错误] 数据库迁移失败
    pause
    exit /b 1
)

echo.
echo ========================================
echo [成功] 数据库初始化完成！
echo ========================================
echo.
echo 数据库表已创建，现在可以：
echo 1. 运行"启动后端.bat"启动服务器
echo 2. 运行"创建管理员.bat"创建管理员账号
echo.
pause
