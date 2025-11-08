@echo off
echo =================================
echo   校园表白墙 - 一键启动所有服务
echo =================================
echo.
echo 正在启动用户前台服务器和管理员后台...
echo.

:: 启动用户前台服务器
echo 启动用户前台服务器 (端口8000)...
start "用户前台" cmd /k "cd /d %~dp0用户前台 && node ..\..\用户前台\server.js"

:: 等待一下确保第一个服务器启动
timeout /t 2 /nobreak >nul

:: 启动管理员后台服务器
echo 启动管理员后台服务器 (端口8001)...
start "管理员后台" cmd /k "cd /d %~dp0管理员后台 && node ..\..\管理员后台\server.js"

:: 等待一下确保服务器启动
timeout /t 3 /nobreak >nul

:: 打开浏览器
echo 打开浏览器...
start http://localhost:8000
start http://localhost:8001

echo.
echo =================================
echo 服务已启动！
echo.
echo 用户前台: http://localhost:8000
echo 管理员后台: http://localhost:8001
echo.
echo 管理员默认登录信息:
echo 用户名: admin
echo 密码: 123456
echo.
echo 按任意键关闭此窗口...
pause >nul