@echo off
echo ====================================
echo   3D Multiplayer Game Server
echo ====================================
echo.
echo Installing dependencies...
call npm install
echo.
echo Starting server...
echo.
echo Server will be accessible at:
echo - Local: http://localhost:3000
echo - Network: http://YOUR_LOCAL_IP:3000
echo.
echo To play online with friends:
echo 1. Forward port 3000 on your router
echo 2. Share your public IP address
echo 3. Friends connect to: http://YOUR_PUBLIC_IP:3000
echo.
node server.js
pause
