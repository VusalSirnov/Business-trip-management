@echo off
rem Terminal menyusu: sayt kimi eyni bazani oxuyur ve ona yazir
title Terminal menyusu
chcp 65001 >nul
cd /d "%~dp0"
.venv\Scripts\python app.py
pause
