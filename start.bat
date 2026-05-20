@echo off
chcp 65001 >nul 2>&1
echo ========================================
echo   Java Learning Platform - Frontend
echo ========================================
echo.
echo [1/2] npm install...
call npm install
if %errorlevel% neq 0 (
    echo npm install failed
    pause
    exit /b 1
)
echo.
echo [2/2] npm run dev...
echo Open: http://localhost:3000
echo.
call npm run dev
