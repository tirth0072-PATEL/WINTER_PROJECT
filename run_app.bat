@echo off
title Waste2Worth AI Launcher
echo =======================================================
echo          Starting Waste2Worth AI Marketplace          
echo =======================================================
echo.

cd /d "%~dp0"

echo [1/3] Launching FastAPI Backend on http://127.0.0.1:8000...
start "Waste2Worth AI - Backend (Port 8000)" cmd /k "cd /d %~dp0 && call .venv\Scripts\activate.bat && set PYTHONPATH=. && python -m uvicorn backend.app.main:app --reload --port 8000"

timeout /t 3 /nobreak >nul

echo [2/3] Launching Vite Frontend on http://localhost:5173...
start "Waste2Worth AI - Frontend (Port 5173)" cmd /k "cd /d %~dp0frontend && npm run dev"

timeout /t 3 /nobreak >nul

echo [3/3] Opening Browser...
start http://localhost:5173

echo.
echo =======================================================
echo Waste2Worth AI is now running!
echo - Web Application: http://localhost:5173
echo - API Documentation: http://127.0.0.1:8000/docs
echo =======================================================
pause
