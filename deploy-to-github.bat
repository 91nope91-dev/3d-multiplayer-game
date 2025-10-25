@echo off
echo ====================================
echo   Deploy to GitHub
echo ====================================
echo.
echo This will initialize a git repository and prepare for deployment.
echo.
echo Before running this, make sure you have:
echo 1. Created a GitHub account at https://github.com
echo 2. Created a new repository on GitHub
echo 3. Installed Git from https://git-scm.com/download/win
echo.
pause
echo.
echo Initializing git repository...
git init
echo.
echo Adding files...
git add .
echo.
echo Creating first commit...
git commit -m "Initial commit - 3D multiplayer game"
echo.
echo Renaming branch to main...
git branch -M main
echo.
echo ====================================
echo Next steps:
echo ====================================
echo.
echo 1. Copy your GitHub repository URL
echo    (looks like: https://github.com/USERNAME/REPO.git)
echo.
echo 2. Run this command (replace with your URL):
echo    git remote add origin https://github.com/USERNAME/REPO.git
echo.
echo 3. Push to GitHub:
echo    git push -u origin main
echo.
echo 4. Go to https://render.com and deploy from your GitHub repo!
echo.
pause
