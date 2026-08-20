@echo off
echo ============================================
echo   Wallet+ - Push to GitHub (one-time setup)
echo ============================================
echo.

cd /d "%~dp0"

echo Checking for Git...
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Git is not installed or not in PATH.
    echo.
    echo Please install Git for Windows:
    echo   https://git-scm.com/download/win
    echo.
    echo After installing, close and reopen this terminal / VS Code, then run this file again.
    pause
    exit /b 1
)

echo Git found.
echo.

if not exist ".git" (
    echo Initializing new Git repository...
    git init
    git branch -M main
) else (
    echo Git repository already exists.
)

echo.
echo Adding all files...
git add .

echo.
echo Creating commit...
git commit -m "Initial Wallet+ commit - ready for deployment" 2>nul || echo (Nothing new to commit or commit already exists)

echo.
echo ============================================
echo NEXT STEPS (you must do these manually):
echo ============================================
echo.
echo 1. Go to https://github.com and create a NEW empty repository.
echo    - Do NOT initialize it with README, .gitignore, or license.
echo    - Name it something like "wallet-plus"
echo.
echo 2. Copy the commands below and run them in this folder:
echo.
echo    git remote add origin https://github.com/YOUR_USERNAME/wallet-plus.git
echo    git push -u origin main
echo.
echo 3. After pushing, go to Render.com or Railway.app and deploy from that GitHub repo.
echo.
echo See DEPLOYMENT.md for full details.
echo.
pause
echo Done.
