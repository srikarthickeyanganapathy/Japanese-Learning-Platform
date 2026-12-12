@echo off
cd /d "%~dp0"
python -B serve_kanji_tutor.py
if errorlevel 1 pause
