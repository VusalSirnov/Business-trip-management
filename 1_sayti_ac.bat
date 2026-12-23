@echo off
rem Sayti bu komputerde acir: http://localhost:5000
title Sayt - bu pencereni baglamayin
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe py -m venv .venv
.venv\Scripts\python -c "import flask, oracledb, dotenv, waitress, matplotlib" 2>nul || .venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python setup.py
if errorlevel 1 goto end
start "" /min cmd /c "timeout /t 4 >nul & start http://localhost:5000"
.venv\Scripts\python web.py
:end
echo.
echo Sayt dayandi. Yuxarida xeta varsa, README.md faylina baxin.
pause
