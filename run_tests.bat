@echo off
title Waste2Worth AI - Test Runner
cd /d "%~dp0"
echo =======================================================
echo          Running Waste2Worth AI Pytest Suite          
echo =======================================================
echo.
call .venv\Scripts\activate.bat
set PYTHONPATH=.
pytest tests/ -v
echo.
echo =======================================================
pause
