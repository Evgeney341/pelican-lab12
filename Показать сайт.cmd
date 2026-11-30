@echo off
setlocal
cd /d "%~dp0"
set "PYTHONUTF8=1"

".venv\Scripts\pelican.exe" content -s pelicanconf.py
if errorlevel 1 goto failed

".venv\Scripts\python.exe" -c "from functools import partial; from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer; import webbrowser; handler = partial(SimpleHTTPRequestHandler, directory='output'); server = ThreadingHTTPServer(('127.0.0.1', 8000), handler); print('http://localhost:8000/  (Ctrl+C to stop)', flush=True); webbrowser.open('http://localhost:8000/'); server.serve_forever()"
if errorlevel 1 goto failed
exit /b 0

:failed
echo.
echo Startup failed. See the error above.
pause
exit /b 1
