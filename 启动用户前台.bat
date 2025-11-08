@echo off
echo =================================
echo   校园表白墙 - 用户前台
echo =================================
echo.
echo 正在启动用户前台服务器...
echo.

cd /d "%~dp0用户前台"

:: 检查Node.js是否已安装
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未检测到Node.js，请先安装Node.js
    echo 下载地址: https://nodejs.org/
    pause
    exit /b 1
)

:: 创建简单的HTTP服务器
echo 创建HTTP服务器...
echo server.js 文件内容...

echo const http = require('http'); > server.js
echo const fs = require('fs'); >> server.js
echo const path = require('path'); >> server.js
echo. >> server.js
echo const PORT = 8000; >> server.js
echo. >> server.js
echo const MIME_TYPES = { >> server.js
echo   '.html': 'text/html', >> server.js
echo   '.js': 'text/javascript', >> server.js
echo   '.css': 'text/css', >> server.js
echo   '.json': 'application/json', >> server.js
echo   '.png': 'image/png', >> server.js
echo   '.jpg': 'image/jpg', >> server.js
echo   '.gif': 'image/gif', >> server.js
echo   '.svg': 'image/svg+xml', >> server.js
echo   '.wav': 'audio/wav', >> server.js
echo   '.mp4': 'video/mp4', >> server.js
echo   '.woff': 'application/font-woff', >> server.js
echo   '.ttf': 'application/font-ttf', >> server.js
echo   '.eot': 'application/vnd.ms-fontobject', >> server.js
echo   '.otf': 'application/font-otf', >> server.js
echo   '.wasm': 'application/wasm' >> server.js
echo }; >> server.js
echo. >> server.js
echo const server = http.createServer((req, res) => { >> server.js
echo   // 解析URL >> server.js
echo   let filePath = '.' + req.url; >> server.js
echo   if (filePath === './') { >> server.js
echo     filePath = './index.html'; >> server.js
echo   } >> server.js
echo. >> server.js
echo   // 获取文件扩展名 >> server.js
echo   const extname = String(path.extname(filePath)).toLowerCase(); >> server.js
echo   const mimeType = MIME_TYPES[extname] || 'application/octet-stream'; >> server.js
echo. >> server.js
echo   // 读取文件 >> server.js
echo   fs.readFile(filePath, (error, content) => { >> server.js
echo     if (error) { >> server.js
echo       if (error.code === 'ENOENT') { >> server.js
echo         res.writeHead(404, { 'Content-Type': 'text/html' }); >> server.js
echo         res.end('<h1>404 Not Found</h1>', 'utf-8'); >> server.js
echo       } else { >> server.js
echo         res.writeHead(500); >> server.js
echo         res.end('Server Error: ' + error.code, 'utf-8'); >> server.js
echo       } >> server.js
echo     } else { >> server.js
echo       res.writeHead(200, { 'Content-Type': mimeType }); >> server.js
echo       res.end(content, 'utf-8'); >> server.js
echo     } >> server.js
echo   }); >> server.js
echo }); >> server.js
echo. >> server.js
echo server.listen(PORT, () => { >> server.js
echo   console.log('服务器运行在 http://localhost:' + PORT); >> server.js
echo   console.log('按 Ctrl+C 停止服务器'); >> server.js
echo }); >> server.js

:: 启动服务器
echo 启动服务器...
echo.
node server.js

pause