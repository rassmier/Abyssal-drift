@echo off
setlocal
cd /d "%~dp0"
set PORT=3001
set URL=http://localhost:%PORT%/

echo ============================================================
echo   ABYSSAL DRIFT - Local Server
echo   URL: %URL%  (Press Ctrl+C to stop)
echo ============================================================

where node >nul 2>&1
if %errorlevel%==0 (
  start "" "%URL%"
  node -e "const h=require('http'),f=require('fs'),p=require('path');const m={'.html':'text/html; charset=utf-8','.js':'text/javascript','.css':'text/css','.png':'image/png'};h.createServer((req,res)=>{const u=(req.url||'/').split('?')[0];const fp=path.join(process.cwd(),u==='/'?'index.html':u);if(f.existsSync(fp)&&f.statSync(fp).isFile()){res.writeHead(200,{'Content-Type':m[p.extname(fp)]||'application/octet-stream','Cache-Control':'no-store'});f.createReadStream(fp).pipe(res);}else{res.writeHead(404);res.end('Not Found');}}).listen(%PORT%,'127.0.0.1',()=>console.log('Listening on http://localhost:%PORT%/'));"
  goto :eof
)

where python >nul 2>&1
if %errorlevel%==0 (
  start "" "%URL%"
  python -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

start "" "%CD%\index.html"
endlocal
