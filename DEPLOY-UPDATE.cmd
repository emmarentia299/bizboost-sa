@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title BizBoost SA - Production Update
call npm run check || goto failed
call npm run build || goto failed
call npx --yes netlify-cli@latest deploy --prod --site 9ff8b833-6227-4341-9939-8895d65a65ad --dir=dist --open || goto failed
echo Production frontend update submitted.
pause
exit /b 0
:failed
echo Update failed. No success is claimed.
pause
exit /b 1
