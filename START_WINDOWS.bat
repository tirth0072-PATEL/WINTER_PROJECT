@echo off
title Waste2Worth AI - Starting...
cd /d "%~dp0"
echo ==== Waste2Worth AI : first-time setup can take 3-5 minutes ====

where python >nul 2>nul || (echo Python is not installed. Install Python 3.10+ from python.org and tick "Add to PATH". & pause & exit /b)
where npm >nul 2>nul || (echo Node.js is not installed. Install Node.js 18+ from nodejs.org. & pause & exit /b)

if not exist .venv (python -m venv .venv)
call .venv\Scripts\activate.bat
pip install -r requirements.txt
start "Waste2Worth BACKEND (keep open)" cmd /k "cd /d %~dp0 && call .venv\Scripts\activate.bat && uvicorn backend.app.main:app --port 8000"

cd frontend
if not exist node_modules (call npm install)
start "Waste2Worth FRONTEND (keep open)" cmd /k "cd /d %~dp0frontend && npm run dev"

timeout /t 10 >nul
start http://localhost:5173
echo.
echo Website opened at http://localhost:5173   (close the two black windows to stop)
pause
