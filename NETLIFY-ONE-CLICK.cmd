@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title BizBoost SA - Safe Production Deployment

echo ============================================================
echo       BIZBOOST SA - SAFE PRODUCTION DEPLOYMENT
echo ============================================================
echo This updates the EXISTING Netlify site. It will NOT log out,
echo switch accounts, create another site, or change your login.
echo.
call npm run check || goto failed
call npm run build || goto failed
if not exist "dist\index.html" goto failed
call npx --yes netlify-cli@latest status
if errorlevel 1 goto failed
echo.
echo Existing production site: https://bizboost-sa.online
echo Site ID: 9ff8b833-6227-4341-9939-8895d65a65ad
echo.
choice /C YN /M "Deploy this build to the existing BizBoost SA production site"
if errorlevel 2 goto cancelled
call npx --yes netlify-cli@latest deploy --prod --site 9ff8b833-6227-4341-9939-8895d65a65ad --dir=dist --open
if errorlevel 1 goto failed
echo.
echo Deployment command completed. Verify the live site and API health.
pause
exit /b 0
:cancelled
echo Cancelled. No deployment performed.
pause
exit /b 0
:failed
echo Deployment stopped. Review the error above.
pause
exit /b 1
