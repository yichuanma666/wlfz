@echo off
chcp 65001 >nul
echo ========================================
echo 安装项目依赖
echo ========================================
echo.

REM 检查Python
echo 检查Python环境...
python --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到Python，请先安装Python 3.8或更高版本
    echo 下载地址: https://www.python.org/downloads/
    pause
    exit /b 1
)
python --version

REM 检查Node.js
echo.
echo 检查Node.js环境...
node --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到Node.js，请先安装Node.js 14或更高版本
    echo 下载地址: https://nodejs.org/
    pause
    exit /b 1
)
node --version

echo.
echo ========================================
echo 正在安装后端Python依赖...
echo ========================================
echo.

cd /d "%~dp0backend"
if errorlevel 1 (
    echo [错误] 无法进入backend目录
    pause
    exit /b 1
)

echo 升级pip...
python -m pip install --upgrade pip

echo.
echo 安装后端依赖包（这可能需要几分钟）...
python -m pip install -r requirements.txt
if errorlevel 1 (
    echo [错误] 后端依赖安装失败
    echo 提示：可以尝试使用国内镜像源：
    echo python -m pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
    pause
    exit /b 1
)

echo.
echo [成功] 后端依赖安装完成！
echo.

echo ========================================
echo 正在安装前端Node.js依赖...
echo ========================================
echo.

cd /d "%~dp0frontend"
if errorlevel 1 (
    echo [错误] 无法进入frontend目录
    pause
    exit /b 1
)

echo 安装前端依赖包（这可能需要几分钟）...
call npm install
if errorlevel 1 (
    echo [错误] 前端依赖安装失败
    echo 提示：可以尝试使用国内镜像源：
    echo npm install --registry=https://registry.npmmirror.com
    pause
    exit /b 1
)

echo.
echo [成功] 前端依赖安装完成！
echo.
echo ========================================
echo 所有依赖安装完成！
echo ========================================
echo.
echo 下一步：
echo 1. 运行"启动后端.bat"启动后端服务器
echo 2. 运行"启动前端.bat"启动前端服务器（新开窗口）
echo.
pause
