@echo off
echo ====================================
echo   Upload to GitHub
echo ====================================
echo.
echo BEFORE RUNNING: Edit this file and replace the URL on line 8!
echo.
set GITHUB_URL=https://github.com/YOUR_USERNAME/YOUR_REPO.git
echo.
echo Your GitHub URL is set to: %GITHUB_URL%
echo.
echo If this is wrong, press Ctrl+C to cancel and edit this file!
echo.
pause
echo.

echo Step 1: Initializing git repository...
git init
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    echo Then restart your computer and try again.
    pause
    exit /b 1
)
echo ✓ Done
echo.

echo Step 2: Adding all files...
git add .
echo ✓ Done
echo.

echo Step 3: Creating first commit...
git commit -m "Initial commit - 3D multiplayer game"
echo ✓ Done
echo.

echo Step 4: Renaming branch to main...
git branch -M main
echo ✓ Done
echo.

echo Step 5: Connecting to GitHub...
git remote add origin %GITHUB_URL%
echo ✓ Done
echo.

echo Step 6: Pushing to GitHub...
echo.
echo You may be asked for credentials:
echo - Username: Your GitHub username
echo - Password: Use a Personal Access Token (NOT your password!)
echo   Get one at: https://github.com/settings/tokens
echo.
git push -u origin main
echo.

if %errorlevel% equ 0 (
    echo ====================================
    echo   SUCCESS! 🎉
    echo ====================================
    echo.
    echo Your game is now on GitHub!
    echo Visit: %GITHUB_URL:~0,-4%
    echo.
    echo Next step: Deploy to Render.com to get a real domain!
    echo See DEPLOYMENT.md for instructions.
) else (
    echo ====================================
    echo   ERROR
    echo ====================================
    echo.
    echo Something went wrong. Common issues:
    echo 1. Make sure you created the repository on GitHub first
    echo 2. Check that the URL is correct in this file
    echo 3. Use a Personal Access Token, not your password
    echo.
    echo See GITHUB-SETUP.md for detailed help!
)
echo.
pause
