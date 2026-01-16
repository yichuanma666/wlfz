@echo off
chcp 65001 >nul
echo ========================================
echo 生成测试数据集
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

echo 检查依赖包...
python -c "import faker" >nul 2>&1
if errorlevel 1 (
    echo Faker未安装，正在安装...
    python -m pip install Faker==20.1.0
    if errorlevel 1 (
        echo [错误] Faker安装失败
        pause
        exit /b 1
    )
)

echo.
echo 开始生成测试数据...
echo.

python generate_test_data.py

echo.
pause
