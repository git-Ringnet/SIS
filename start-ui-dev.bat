@echo off
chcp 65001 >nul
setlocal

set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo ==================================================
echo   SIS - Khoi chay moi truong test-UI
echo ==================================================
echo.

:: Neu may cai bang scripts\setup_windows.bat thi tu dong them SIS-runtime vao PATH
if exist "C:\SIS-runtime\php\php.exe" (
    set "PATH=C:\SIS-runtime\php;C:\SIS-runtime\nodejs;%PATH%"
)

:: Kiem tra PHP
where php >nul 2>&1
if errorlevel 1 (
    echo [LOI] Khong tim thay PHP. Vui long cai PHP 8.4 hoac Laravel Herd / Laragon.
    pause
    exit /b 1
)

:: Kiem tra Node.js / npm
where npm >nul 2>&1
if errorlevel 1 (
    echo [LOI] Khong tim thay Node.js / npm. Vui long cai Node.js LTS.
    pause
    exit /b 1
)

:: Kiem tra thu vien backend & frontend
if not exist "%ROOT%\backend\vendor" (
    echo [LOI] Chua co thu muc backend\vendor. Hay chay "composer install" trong thu muc backend.
    pause
    exit /b 1
)

if not exist "%ROOT%\frontend\node_modules" (
    echo [LOI] Chua co thu muc frontend\node_modules. Hay chay "npm install" trong thu muc frontend.
    pause
    exit /b 1
)

if not exist "%ROOT%\backend\.env" (
    echo [LOI] Chua co file backend\.env.
    echo Hay copy backend\.env.example thanh backend\.env roi chay:
    echo   php artisan key:generate
    echo   php artisan migrate --seed
    pause
    exit /b 1
)

echo [1/2] Dang bat Backend Laravel tai http://127.0.0.1:8081 ...
start "SIS Backend (8081)" cmd /k "cd /d ""%ROOT%\backend"" && php artisan serve --host=127.0.0.1 --port=8081"

echo [2/2] Dang bat Frontend Vite tai http://localhost:5173 ...
start "SIS Frontend (5173)" cmd /k "cd /d ""%ROOT%\frontend"" && npm run dev"

echo.
echo Dang cho server khoi dong (3 giay)...
timeout /t 3 /nobreak >nul

echo Mo trinh duyet tai http://localhost:5173 ...
start "" "http://localhost:5173"

echo.
echo Hoan tat! De tat server, hay dong 2 cua so "SIS Backend (8081)" va "SIS Frontend (5173)".
echo.
pause
