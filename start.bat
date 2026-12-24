@echo off
chcp 65001 >nul
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo [ERROR] Virtual environment .venv is missing.
    echo Please run:  python -m venv .venv
    echo Then:        .venv\Scripts\python.exe -m pip install -r requirements.txt
    pause
    exit /b 1
)

echo Starting InsightDesk... browser will open automatically.
".venv\Scripts\python.exe" run.py
pause
