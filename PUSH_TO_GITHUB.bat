@echo off
echo ========================================
echo  CozyBlankets - Push to GitHub
echo ========================================
echo.

REM Check if git is configured (check if empty too)
git config --global user.name >nul 2>&1
if errorlevel 1 (
    set GIT_NOT_CONFIGURED=1
) else (
    git config --global user.name | findstr /R "." >nul 2>&1
    if errorlevel 1 set GIT_NOT_CONFIGURED=1
)
if defined GIT_NOT_CONFIGURED (
    echo Git user information not configured.
    echo.
    set /p GIT_NAME="Enter your name (for Git commits): "
    set /p GIT_EMAIL="Enter your email (for Git commits): "
    git config --global user.name "%GIT_NAME%"
    git config --global user.email "%GIT_EMAIL%"
    echo Git configured!
    echo.
    set GIT_NOT_CONFIGURED=
)

echo.
echo IMPORTANT: First create a repository on GitHub!
echo 1. Go to https://github.com
echo 2. Click "+" ^> "New repository"
echo 3. Name it (e.g., cozyblankets)
echo 4. DO NOT initialize with README
echo 5. Click "Create repository"
echo.
set /p REPO_URL="Enter your GitHub repository URL (e.g., https://github.com/username/repo.git): "

if "%REPO_URL%"=="" (
    echo No URL provided. Exiting.
    pause
    exit /b
)

echo.
echo Setting up and pushing...

REM Initialize git repo if needed
if not exist ".git" (
    echo Initializing Git repository...
    git init
)

REM Add all files
echo Adding all files...
git add .

REM Check if we have commits
git log --oneline >nul 2>&1
if errorlevel 1 (
    echo Creating initial commit...
    git commit -m "Initial commit: CozyBlankets e-commerce website"
    if errorlevel 1 (
        echo ERROR: Failed to create commit. Make sure Git user name and email are configured.
        pause
        exit /b 1
    )
)

REM Set up remote
git remote remove origin >nul 2>&1
git remote add origin "%REPO_URL%"

REM Rename branch to main (only if we have commits)
git log --oneline >nul 2>&1
if not errorlevel 1 (
    git branch -M main >nul 2>&1
)

REM Push to GitHub
echo.
echo Pushing to GitHub...
git push -u origin main

if errorlevel 1 (
    echo.
    echo ERROR: Failed to push. Please check:
    echo - Repository URL is correct
    echo - You have access to the repository
    echo - Repository exists on GitHub
    echo.
    echo If you get authentication errors, you may need to use a Personal Access Token.
    echo See GITHUB_SETUP.md for details.
) else (
    echo.
    echo ========================================
    echo  SUCCESS! Your code is on GitHub!
    echo ========================================
    echo.
    echo Next steps:
    echo 1. Go to your repository on GitHub
    echo 2. Settings ^> Pages
    echo 3. Select "main" branch
    echo 4. Your site will be live in 1-2 minutes!
    echo.
)

pause

