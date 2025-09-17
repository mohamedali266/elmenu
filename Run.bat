@echo off
setlocal

REM تأكد إنك في نفس مسار المشروع
cd /d %~dp0

REM شغل السيرفر
start "Django Server" cmd /k ".venv\Scripts\python.exe manage.py runserver"

REM استنى ثانيتين وبعدين افتح المتصفح
timeout /t 2 >nul
start "" http://127.0.0.1:8000/

endlocal
exit /b 0
