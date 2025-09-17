@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM تحديد مجلد المشروع والـ venv
set "ROOT=%~dp0"
set "VENV_DIR=%ROOT%.venv"
set "PYTHON=%VENV_DIR%\Scripts\python.exe"

echo ==============================================
echo Django Arabic Food Menu - Auto Run Script
echo ==============================================

REM 1) التأكد من وجود venv
if exist "%PYTHON%" (
  echo [1/5] Found virtual environment at "%VENV_DIR%"
) else (
  echo [1/5] Creating virtual environment at "%VENV_DIR%" ...
  py -3 -m venv "%VENV_DIR%" 2>nul
  if errorlevel 1 (
    echo "py" launcher not found, trying "python"...
    python -m venv "%VENV_DIR%"
  )
)

REM تفعيل venv
call "%VENV_DIR%\Scripts\activate.bat"

REM 2) تثبيت المكتبات
echo [2/5] Installing dependencies...
"%PYTHON%" -m pip install --upgrade pip setuptools wheel >nul
"%PYTHON%" -m pip install "Django>=5.0,<6.0" django-allauth cloudinary django-cloudinary-storage django-environ whitenoise pillow django-browser-reload >nul

REM 3) عمل migrations
echo [3/5] Applying database migrations...
"%PYTHON%" "%ROOT%manage.py" migrate

REM 4) إنشاء أو تحديث superuser تلقائيًا
if not defined DJANGO_SUPERUSER_USERNAME set DJANGO_SUPERUSER_USERNAME=admin
if not defined DJANGO_SUPERUSER_EMAIL set DJANGO_SUPERUSER_EMAIL=orkidah9@gmail.com
if not defined DJANGO_SUPERUSER_PASSWORD set DJANGO_SUPERUSER_PASSWORD=mohamed266

echo [4/5] Ensuring superuser exists...
"%PYTHON%" "%ROOT%manage.py" shell -c "import os; from django.contrib.auth import get_user_model; User=get_user_model(); u=os.environ.get('DJANGO_SUPERUSER_USERNAME','admin'); e=os.environ.get('DJANGO_SUPERUSER_EMAIL','orkidah9@gmail.com'); p=os.environ.get('DJANGO_SUPERUSER_PASSWORD','mohamed266'); x=User.objects.filter(username=u).first(); user=x if x else User.objects.create_superuser(u, e, p); user.email=e; user.is_superuser=True; user.is_staff=True; user.is_active=True; user.set_password(p); user.save();"

REM 5) تشغيل السيرفر مباشرة
echo [5/5] Starting Django development server on http://127.0.0.1:8000 ...
"%PYTHON%" "%ROOT%manage.py" runserver 127.0.0.1:8000
