@echo off
chcp 65001 >nul
python -X utf8 "%~dp0..\..\scripts\serve_controller.py" --open
pause
