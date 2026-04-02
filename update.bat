@echo off
REM Peter Lynch Tracker - Auto Update Script
REM Run this via Windows Task Scheduler for auto-updates
cd /d "%~dp0"
python tracker.py update
pause
