@echo off
set "BUILD_DIR=build"

:: 1. 检查build目录是否存在，存在则清空所有内容
if exist "%BUILD_DIR%" (
    echo 清空build目录旧内容...
    rd /s /q "%BUILD_DIR%" > nul 2>&1
)

:: 2. 确保build目录存在（不存在则新建，存在则重建为空目录）
mkdir "%BUILD_DIR%" > nul 2>&1

:: 3. 进入build目录并执行cmake构建（覆盖式构建）
cd /d "%BUILD_DIR%" && cmake ..

pause